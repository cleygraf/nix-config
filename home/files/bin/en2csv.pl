#!/usr/bin/perl
#!/usr/local/bin/perl
binmode(STDOUT, ":utf8");

# use modules
use XML::Simple;
use Data::Dumper;
use Spreadsheet::WriteExcel;

$fyear = $ARGV[0] || "2021";
$infile = "/Users/cleygraf/iCLoud/Documents/LEYUX/$fyear-Ausgaben/Belege.enex";
$outfile = "/Users/cleygraf/iCLoud/Documents/LEYUX/$fyear-Ausgaben/Ausgaben_$fyear.xls";

# create object
$xml = new XML::Simple (KeyAttr=>[]);

# read XML file
$data = $xml->XMLin("$infile");

#print Dumper($data);

%primary_tags = (
		"Waren"			=> "Für den Weiterverkauf",
		"Arbeitsmittel"	=> "Für den Eigenbedarf",
		"Literatur"		=> "Bücher, , Zeitschriften, eBooks und Audiobücher",
		"Hosting"		=> "Hosting, DNS-Registrierung, gehostete Services",
#		"Auto"			=> "Für den Wagen",
		"Internet"		=> "Verbindungsgebühren",
		"Telefon" 		=> "Telefone",
		"Arbeitszimmer" => "Anteilige Kosten f. Miete, Strom, Wasser, Gas, Müll",
		"Porto"			=> "Post, DHL, ...",
		"Reisekosten" => "Fahrtkosten, Hotel, Taxi, Parken",
		"Software"      => "Software für Mac OS, iOS, Windows",
		"Versicherung"	=> "Div. Versicherungen, außer Auto",
		"Diverses"		=> "Alles, was sonst nirgendwo passt",
		"Steuerberater"	=> "Steuerberater",
		"Gebuehren"		=> "Gebuehren"
);

%tax_tags = (
		"Waren"			=> "Für den Weiterverkauf",
		"Arbeitsmittel"	=> "Für den Eigenbedarf",
		"Literatur"		=> "Bücher, eBooks",
		"Hosting"		=> "Hosting, DNS-Registrierung, gehostete Services",
#		"Auto"			=> "Für den Wagen",
		"Internet"		=> "Verbindungsgebühren",
		"Telefon" 		=> "Telefone",
		"Arbeitszimmer" => "Anteilige Kosten f. Miete, Strom, Wasser, Gas, Müll",
		"Porto"			=> "Post, DHL, ...",
		"Reisekosten" => "Fahrtkosten, Hotel, Taxi, Parken",
		"Software"      => "Software für Mac OS, iOS, Windows",
		"Versicherung"	=> "Div. Versicherungen, außer Auto",
#		"Zeitschriften" => "Zeitschriften",
#		"Steuerberater"	=> "Steuerberater",
		"Diverses"		=> "Alles, was sonst nirgendwo passt",
);


foreach $note (@{$data->{note}})
{
	@extra_tags = ();
	$ptag = "Diverses";
	# I don't use the date create field anymore
	#( $year,$month,$day ) = $note->{created} =~ /^(\d\d\d\d)(\d\d)(\d\d)/g;
	( $year,$month,$day,$shop,$product,$price ) = $note->{title} =~ /^(\d\d\d\d)\-(\d\d)\-(\d\d)\:\s(.*)\s\-\s(.*)\s[^0-9\-]*(\-?[0-9,.]+)$/g;
	# Print not matched titles
	if (!$note->{title} =~ /^(\d\d\d\d)\-(\d\d)\-(\d\d)\:\s(.*)\s\-\s(.*)\s[^0-9\-]*(\-?[0-9,.]+)$/g){ print "No match: $note->{title}\n"; }
	$entags = $note->{tag};
	if(ref($entags) eq 'ARRAY'){
		$ptag = "Diverses";
		foreach $tag ( @{$note->{tag}} ) {
			$tag =~ s/\$//g;
			if ( exists $primary_tags{"$tag"} ){
				$ptag=$tag;
			}
			else {
				push( @extra_tags, "$tag" );
			}
		}
	}
	else {
		$ptag = "Diverses";
		$tag = $note->{tag};
		$tag =~ s/\$//g;
		if ( exists $primary_tags{"$tag"} ) {
			$ptag = $tag;
		}
		else {
			$extra_tags[0] = $tag;
		}
	}
	$price =~ s/\,/\./g;


	#$timestamp = "$year-$month-$day";
	# Fix mutiple bills per same day
	$timestamp = "$note->{title}";
	$bills{"$ptag"}{"$timestamp"}{"Datum"} = "$year-$month-$day";
	$bills{"$ptag"}{"$timestamp"}{"Jahr"} = "$year";
	$bills{"$ptag"}{"$timestamp"}{"Verkaeufer"} = "$shop";
	$bills{"$ptag"}{"$timestamp"}{"Ware"} = "$product";
	$bills{"$ptag"}{"$timestamp"}{"Preis"} = "$price";
	$bills{"$ptag"}{"$timestamp"}{"Tags"} = "@extra_tags";

}


# Create excel-document
my $workbook   = Spreadsheet::WriteExcel->new("$outfile");
my $standard = $workbook->add_format(
											bold    => 0,
											color   => 'black',
											size    => 12,
);

my $heading  = $workbook->add_format(
											bold    => 1,
											color   => 'black',
											size    => 14,
											merge   => 0,
											align   => 'vcenter',
											bottom	=> 1,
);

my $bold = $workbook->add_format(
											bold    => 1,
);

my $sum_text  = $workbook->add_format(
											top     => 6,
											color   => 'black',
											size    => 14,
											bold    => 1,
);

my $sum_euro  = $workbook->add_format(
											top     => 6,
											color   => 'black',
											size    => 14,
											num_format => '0.00',
											bold    => 1,
);


my %top     = ( 'top'    => 6 );
my %bottom  = ( 'bottom' => 6 );
my %left    = ( 'left'   => 6 );
my %right   = ( 'right'  => 6 );


my $euro_format  = $workbook->add_format(
											size    => 12,
											num_format => '0.00'
);

my $date_format  = $workbook->add_format(
											size    => 12,
#											num_format => 'dd.mm.yyyy'
											num_format => 'YYYY-MM-DD'
);

my @headings_steuer = ( "Rubrik","Summe" );
my $worksheet_steuer  = $workbook->add_worksheet("Summe_$fyear");
my $line = 1;
$worksheet_steuer->write_row('A1', \@headings_steuer, $heading);
$worksheet_steuer->set_column(0, 0, 30); $worksheet_steuer->set_column(1, 0, 15);

foreach $ptag ( sort keys %tax_tags ) {
	my @headings = ( "Datum","Verkaeufer","Ware","Preis","Zusaetzliche Tags" );
	my $worksheet  = $workbook->add_worksheet("$ptag");
	$worksheet->write_row('A1', \@headings, $heading);
	$worksheet->set_column(0, 0, 15); $worksheet->set_column(1, 0, 20); $worksheet->set_column(2, 0, 40); $worksheet->set_column(3, 0, 15); $worksheet->set_column(4, 0, 25);  $worksheet->set_column(6, 0, 20); $worksheet->set_column(7, 0, 20);
	my $line = 1;
	foreach $timestamp ( sort keys %{$bills{"$ptag"}} ) {
		if ( $bills{"$ptag"}{"$timestamp"}{"Jahr"} eq $fyear ) {
#			my @dataset = ( $bills{"$ptag"}{"$timestamp"}{"Datum"},$bills{"$ptag"}{"$timestamp"}{"Verkaeufer"},$bills{"$ptag"}{"$timestamp"}{"Ware"},$bills{"$ptag"}{"$timestamp"}{"Preis"},$bills{"$ptag"}{"$timestamp"}{"Tags"} );
#			$worksheet->write_row("A$line", \@dataset);
			$worksheet->write( $line, 0, $bills{"$ptag"}{"$timestamp"}{"Datum"}, $date_format);
			$worksheet->write( $line, 1, $bills{"$ptag"}{"$timestamp"}{"Verkaeufer"}, $standard);
			$worksheet->write( $line, 2, $bills{"$ptag"}{"$timestamp"}{"Ware"}, $standard);
			$worksheet->write( $line, 3, $bills{"$ptag"}{"$timestamp"}{"Preis"}, $euro_format);
			$worksheet->write( $line, 4, $bills{"$ptag"}{"$timestamp"}{"Tags"}, $standard);
			$line += 1;
		}
	}
	my $total = '=SUM(D1:D'
	                . $line
	                . ")";
	$worksheet->write( 0, 6, "Summe:", $bold);
	$worksheet->write( 0, 7, $total, $bold);
}

foreach $ttag ( sort keys %tax_tags ) {
	if ( $ttag ne "Diverses#" ) {
		$worksheet_steuer->write( $line, 0, "$ttag", $standard);
		my $ttagsum = "=\'$ttag\'!H1";
		$worksheet_steuer->write( $line, 1, $ttagsum, $euro_format);
		$line += 1;
	}
}
my $total_steuer = '=SUM(B1:B'
                . $line
                . ")";
$worksheet_steuer->write( $line, 0, "Summe:", $sum_text);
$worksheet_steuer->write( $line, 1, $total_steuer, $sum_euro);

$worksheet_steuer->activate();
