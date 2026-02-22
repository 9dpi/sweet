$images = @{
    'p1_hero.jpg'      = 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&q=80&w=1000';
    'p1_botanical.jpg' = 'https://images.unsplash.com/photo-1596003906949-67221c37965c?auto=format&fit=crop&q=80&w=300';
    'p1_secondary.jpg' = 'https://images.unsplash.com/photo-1615486511484-92e172cc4fe0?auto=format&fit=crop&q=80&w=200';
    'p1_preview.jpg'   = 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&q=80&w=300';
    'p2_hero.jpg'      = 'https://images.unsplash.com/photo-1584589167171-541ce45f1eea?auto=format&fit=crop&q=80&w=1000';
    'p2_botanical.jpg' = 'https://images.unsplash.com/photo-1528667853871-3f140bcb7fae?auto=format&fit=crop&q=80&w=300';
    'p2_secondary.jpg' = 'https://images.unsplash.com/photo-1620982961913-5835691cfad4?auto=format&fit=crop&q=80&w=200';
    'p2_preview.jpg'   = 'https://images.unsplash.com/photo-1600121848594-d8644e57abab?auto=format&fit=crop&q=80&w=300';
    'p3_hero.jpg'      = 'https://images.unsplash.com/photo-1541443131876-05633519323f?auto=format&fit=crop&q=80&w=1000';
    'p3_botanical.jpg' = 'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&q=80&w=300';
    'p3_secondary.jpg' = 'https://images.unsplash.com/photo-1516594798947-e65505dbb29d?auto=format&fit=crop&q=80&w=200';
    'p3_preview.jpg'   = 'https://images.unsplash.com/photo-1544207667-28564a938883?auto=format&fit=crop&q=80&w=300';
    'p4_hero.jpg'      = 'https://images.unsplash.com/photo-1615103029830-ecda46dd3885?auto=format&fit=crop&q=80&w=1000';
    'p4_botanical.jpg' = 'https://images.unsplash.com/photo-1496062031456-07b8f162a322?auto=format&fit=crop&q=80&w=300';
    'p4_secondary.jpg' = 'https://images.unsplash.com/photo-1602928321679-560bb453f190?auto=format&fit=crop&q=80&w=200';
    'p4_preview.jpg'   = 'https://images.unsplash.com/photo-1616486029423-aaa47a9e8e9a?auto=format&fit=crop&q=80&w=300';
    'p5_hero.jpg'      = 'https://images.unsplash.com/photo-1471910603310-44c6dec3036e?auto=format&fit=crop&q=80&w=1000';
    'p5_botanical.jpg' = 'https://images.unsplash.com/photo-1505118380757-91f5f5832de0?auto=format&fit=crop&q=80&w=300';
    'p5_secondary.jpg' = 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&q=80&w=200';
    'p5_preview.jpg'   = 'https://images.unsplash.com/photo-1540518614846-7eded433c457?auto=format&fit=crop&q=80&w=300'
}

if (!(Test-Path 'images')) { New-Item -ItemType Directory -Path 'images' }

foreach ($name in $images.Keys) {
    $path = "images/$name"
    if (!(Test-Path $path) -or (Get-Item $path).Length -eq 0) {
        Write-Host "Downloading $name ..."
        try {
            Invoke-WebRequest -Uri $images[$name] -OutFile $path -TimeoutSec 60
        }
        catch {
            Write-Host "Failed to download $name"
        }
    }
    else {
        Write-Host "$name already exists."
    }
}
