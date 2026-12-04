-- Demetrius Grupo Inmobiliario — fotos del carrusel de la ficha (2026-12-04)
-- Agrega fotos (sacadas de Google Drive) a las 11 propiedades DISPONIBLES escritas a mano.
-- La portada de siempre se queda en primer lugar, así que el catálogo del inicio se ve igual.
-- Las fotos viven en la raíz de la página (sitio/<archivo>), como las portadas.
--
-- Cómo usarlo: Supabase → SQL Editor → pegar todo → Run. Requiere propiedades.sql y catalogo-inicial.sql.
-- Seguro e idempotente: solo cambia una propiedad si todavía tiene SOLO su portada (o si ya tiene
-- exactamente estas fotos). Si alguien ya le cambió las fotos desde el panel, esa propiedad no se toca.
-- No borra nada. Al final muestra cuántas fotos quedó teniendo cada una.

begin;

-- Casa en Venta · Zoi Capital Norte, Río Blanco, Zapopan (13 fotos)
update public.propiedades set fotos = array[
    'sitio/zoicapitalnorte.jpg',
    'sitio/20261022_094317.jpg',
    'sitio/20261022_095734.jpg',
    'sitio/20261022_095505.jpg',
    'sitio/20261022_100050.jpg',
    'sitio/20261022_100531.jpg',
    'sitio/20261022_100624.jpg',
    'sitio/20261022_100815.jpg',
    'sitio/20261022_100828.jpg',
    'sitio/20261022_095715.jpg',
    'sitio/20261022_102256.jpg',
    'sitio/20261022_102335.jpg',
    'sitio/20261022_102441.jpg'
  ]
 where id = '1856b3dc-adb9-52bd-8921-ab5bc0bcf201'
   and (fotos = array['sitio/zoicapitalnorte.jpg'] or fotos = array[
    'sitio/zoicapitalnorte.jpg',
    'sitio/20261022_094317.jpg',
    'sitio/20261022_095734.jpg',
    'sitio/20261022_095505.jpg',
    'sitio/20261022_100050.jpg',
    'sitio/20261022_100531.jpg',
    'sitio/20261022_100624.jpg',
    'sitio/20261022_100815.jpg',
    'sitio/20261022_100828.jpg',
    'sitio/20261022_095715.jpg',
    'sitio/20261022_102256.jpg',
    'sitio/20261022_102335.jpg',
    'sitio/20261022_102441.jpg'
  ]);

-- Casa En Venta · Col. Lomas de Independencia, Guadalajara (8 fotos)
update public.propiedades set fotos = array[
    'sitio/lomasindependenciapreguntan.jpeg',
    'sitio/FB_IMG_1784816208109.jpg',
    'sitio/FB_IMG_1784816210853.jpg',
    'sitio/FB_IMG_1784816197541.jpg',
    'sitio/FB_IMG_1784816200119.jpg',
    'sitio/FB_IMG_1784816202644.jpg',
    'sitio/FB_IMG_1784816213290.jpg',
    'sitio/FB_IMG_1784816215913.jpg'
  ]
 where id = '60d2f40c-208e-5119-9c2e-16380f72d777'
   and (fotos = array['sitio/lomasindependenciapreguntan.jpeg'] or fotos = array[
    'sitio/lomasindependenciapreguntan.jpeg',
    'sitio/FB_IMG_1784816208109.jpg',
    'sitio/FB_IMG_1784816210853.jpg',
    'sitio/FB_IMG_1784816197541.jpg',
    'sitio/FB_IMG_1784816200119.jpg',
    'sitio/FB_IMG_1784816202644.jpg',
    'sitio/FB_IMG_1784816213290.jpg',
    'sitio/FB_IMG_1784816215913.jpg'
  ]);

-- Terraza en Venta · Col. Constitución, Zapopan (9 fotos)
update public.propiedades set fotos = array[
    'sitio/terrza charros.jpeg',
    'sitio/DJI_0168.jpg',
    'sitio/DJI_20260524_111248_266.jpg',
    'sitio/DJI_20260524_111350_283.jpg',
    'sitio/DJI_20260524_111336_279.jpg',
    'sitio/final-asador.jpg',
    'sitio/DJI_20260524_111305_272.jpg',
    'sitio/DJI_20260524_111322_274.jpg',
    'sitio/DJI_20260524_111430_296.jpg'
  ]
 where id = '58a9d805-edb7-55df-b370-299fac90006a'
   and (fotos = array['sitio/terrza charros.jpeg'] or fotos = array[
    'sitio/terrza charros.jpeg',
    'sitio/DJI_0168.jpg',
    'sitio/DJI_20260524_111248_266.jpg',
    'sitio/DJI_20260524_111350_283.jpg',
    'sitio/DJI_20260524_111336_279.jpg',
    'sitio/final-asador.jpg',
    'sitio/DJI_20260524_111305_272.jpg',
    'sitio/DJI_20260524_111322_274.jpg',
    'sitio/DJI_20260524_111430_296.jpg'
  ]);

-- Bodega en Venta · Col. Insurgentes, Guadalajara (6 fotos)
update public.propiedades set fotos = array[
    'sitio/bodega insurgentes gris.jpeg',
    'sitio/20260415_163404(1).jpg',
    'sitio/20260415_163405(1).jpg',
    'sitio/20260415_163356.jpg',
    'sitio/20260415_163350(1).jpg',
    'sitio/20260415_163354.jpg'
  ]
 where id = 'd1f557f9-d6ea-5205-a628-b2ffe26818be'
   and (fotos = array['sitio/bodega insurgentes gris.jpeg'] or fotos = array[
    'sitio/bodega insurgentes gris.jpeg',
    'sitio/20260415_163404(1).jpg',
    'sitio/20260415_163405(1).jpg',
    'sitio/20260415_163356.jpg',
    'sitio/20260415_163350(1).jpg',
    'sitio/20260415_163354.jpg'
  ]);

-- Departamento Punto Norte · Lomas Independencia, Guadalajara (7 fotos)
update public.propiedades set fotos = array[
    'sitio/depapuntonorte.jpeg',
    'sitio/20260818_192317.jpg',
    'sitio/Cocina-puntonorte.jpg',
    'sitio/20260818_192342.jpg',
    'sitio/20260818_192428.jpg',
    'sitio/20260818_192458.jpg',
    'sitio/20260818_192543.jpg'
  ]
 where id = '6a8bb67b-90eb-5178-91ad-fc782c728576'
   and (fotos = array['sitio/depapuntonorte.jpeg'] or fotos = array[
    'sitio/depapuntonorte.jpeg',
    'sitio/20260818_192317.jpg',
    'sitio/Cocina-puntonorte.jpg',
    'sitio/20260818_192342.jpg',
    'sitio/20260818_192428.jpg',
    'sitio/20260818_192458.jpg',
    'sitio/20260818_192543.jpg'
  ]);

-- Casa en Venta · Ciudad Bugambilias, Zapopan (16 fotos)
update public.propiedades set fotos = array[
    'sitio/casabugamorada.jpeg',
    'sitio/DJI_20260627_104730_335.jpg',
    'sitio/DJI_20260627_104805_338.jpg',
    'sitio/DJI_20260627_104827_340.jpg',
    'sitio/DJI_20260627_105023_348.jpg',
    'sitio/DJI_20260627_105526_367.jpg',
    'sitio/DJI_20260627_110205_392.jpg',
    'sitio/DJI_20260627_105914_379.jpg',
    'sitio/DJI_20260627_105048_350.jpg',
    'sitio/DJI_20260627_110240_396.jpg',
    'sitio/DJI_20260627_110516_404.jpg',
    'sitio/DJI_0251.jpg',
    'sitio/DJI_20260627_110752_414.jpg',
    'sitio/DJI_20260627_110914_420.jpg',
    'sitio/DJI_20260627_105246_356.jpg',
    'sitio/DJI_20260627_104844_341.jpg'
  ]
 where id = '1081eea8-4173-5267-a63b-6ffd46371355'
   and (fotos = array['sitio/casabugamorada.jpeg'] or fotos = array[
    'sitio/casabugamorada.jpeg',
    'sitio/DJI_20260627_104730_335.jpg',
    'sitio/DJI_20260627_104805_338.jpg',
    'sitio/DJI_20260627_104827_340.jpg',
    'sitio/DJI_20260627_105023_348.jpg',
    'sitio/DJI_20260627_105526_367.jpg',
    'sitio/DJI_20260627_110205_392.jpg',
    'sitio/DJI_20260627_105914_379.jpg',
    'sitio/DJI_20260627_105048_350.jpg',
    'sitio/DJI_20260627_110240_396.jpg',
    'sitio/DJI_20260627_110516_404.jpg',
    'sitio/DJI_0251.jpg',
    'sitio/DJI_20260627_110752_414.jpg',
    'sitio/DJI_20260627_110914_420.jpg',
    'sitio/DJI_20260627_105246_356.jpg',
    'sitio/DJI_20260627_104844_341.jpg'
  ]);

-- Terreno en Venta · Ciudad Bugambilias 2da Sección, Zapopan (6 fotos)
update public.propiedades set fotos = array[
    'sitio/1.jpeg',
    'sitio/2.jpg',
    'sitio/DJI_0125.jpg',
    'sitio/DJI_0123.jpg',
    'sitio/DJI_0099.jpg',
    'sitio/DJI_0114.jpg'
  ]
 where id = '60190f0d-b192-5e48-9db5-a4256cffde62'
   and (fotos = array['sitio/1.jpeg'] or fotos = array[
    'sitio/1.jpeg',
    'sitio/2.jpg',
    'sitio/DJI_0125.jpg',
    'sitio/DJI_0123.jpg',
    'sitio/DJI_0099.jpg',
    'sitio/DJI_0114.jpg'
  ]);

-- Casa en Venta · Ciudad Bugambilias, Zapopan, Jalisco (16 fotos)
update public.propiedades set fotos = array[
    'sitio/CASA BUGA GRANDE.jpeg',
    'sitio/dji_fly_20251004_043500_1_1762017386840_photo.jpg',
    'sitio/20251001_123459.jpg',
    'sitio/20251001_124017.jpg',
    'sitio/20251001_124157.jpg',
    'sitio/20251001_124215.jpg',
    'sitio/20251001_125618.jpg',
    'sitio/20251001_125417.jpg',
    'sitio/20251001_125349.jpg',
    'sitio/20251001_124105.jpg',
    'sitio/20251001_125027.jpg',
    'sitio/20251001_124749.jpg',
    'sitio/20251001_124756.jpg',
    'sitio/20251001_124803.jpg',
    'sitio/20251001_125034.jpg',
    'sitio/DJI_0011.jpg'
  ]
 where id = '2cfec632-5b9d-56be-ba0b-b72e83334f2f'
   and (fotos = array['sitio/CASA BUGA GRANDE.jpeg'] or fotos = array[
    'sitio/CASA BUGA GRANDE.jpeg',
    'sitio/dji_fly_20251004_043500_1_1762017386840_photo.jpg',
    'sitio/20251001_123459.jpg',
    'sitio/20251001_124017.jpg',
    'sitio/20251001_124157.jpg',
    'sitio/20251001_124215.jpg',
    'sitio/20251001_125618.jpg',
    'sitio/20251001_125417.jpg',
    'sitio/20251001_125349.jpg',
    'sitio/20251001_124105.jpg',
    'sitio/20251001_125027.jpg',
    'sitio/20251001_124749.jpg',
    'sitio/20251001_124756.jpg',
    'sitio/20251001_124803.jpg',
    'sitio/20251001_125034.jpg',
    'sitio/DJI_0011.jpg'
  ]);

-- Casa en Venta · Parques Vallarta, Zapopan (17 fotos)
update public.propiedades set fotos = array[
    'sitio/parquesvallarta.jpeg',
    'sitio/20260109_145712.jpg',
    'sitio/20260109_145611.jpg',
    'sitio/20260109_145620.jpg',
    'sitio/20260109_145640.jpg',
    'sitio/20260109_145724.jpg',
    'sitio/20260109_145721.jpg',
    'sitio/20260109_145512.jpg',
    'sitio/20260109_145400.jpg',
    'sitio/20260109_145454.jpg',
    'sitio/20260109_145501.jpg',
    'sitio/20260109_145505.jpg',
    'sitio/20260109_145545.jpg',
    'sitio/20260109_145535.jpg',
    'sitio/20260109_145523.jpg',
    'sitio/20260109_145339.jpg',
    'sitio/20260109_145410.jpg'
  ]
 where id = 'd55094dd-23c3-551c-95d3-609300e8624f'
   and (fotos = array['sitio/parquesvallarta.jpeg'] or fotos = array[
    'sitio/parquesvallarta.jpeg',
    'sitio/20260109_145712.jpg',
    'sitio/20260109_145611.jpg',
    'sitio/20260109_145620.jpg',
    'sitio/20260109_145640.jpg',
    'sitio/20260109_145724.jpg',
    'sitio/20260109_145721.jpg',
    'sitio/20260109_145512.jpg',
    'sitio/20260109_145400.jpg',
    'sitio/20260109_145454.jpg',
    'sitio/20260109_145501.jpg',
    'sitio/20260109_145505.jpg',
    'sitio/20260109_145545.jpg',
    'sitio/20260109_145535.jpg',
    'sitio/20260109_145523.jpg',
    'sitio/20260109_145339.jpg',
    'sitio/20260109_145410.jpg'
  ]);

-- Departamento en Venta · Zapopan, La Tijera (14 fotos)
update public.propiedades set fotos = array[
    'sitio/depa balenty.jpeg',
    'sitio/20260211_140237.jpg',
    'sitio/20260211_140258.jpg',
    'sitio/20260211_140303.jpg',
    'sitio/FB_IMG_1794454490061.jpg',
    'sitio/FB_IMG_1794454491949.jpg',
    'sitio/FB_IMG_1794454493942.jpg',
    'sitio/FB_IMG_1794454500550.jpg',
    'sitio/FB_IMG_1794454497672.jpg',
    'sitio/20260211_141448.jpg',
    'sitio/20260211_141450.jpg',
    'sitio/20260211_142022.jpg',
    'sitio/FB_IMG_1794454506033.jpg',
    'sitio/FB_IMG_1794454507505.jpg'
  ]
 where id = '331740e9-b451-531e-ba38-50b1a1412de1'
   and (fotos = array['sitio/depa balenty.jpeg'] or fotos = array[
    'sitio/depa balenty.jpeg',
    'sitio/20260211_140237.jpg',
    'sitio/20260211_140258.jpg',
    'sitio/20260211_140303.jpg',
    'sitio/FB_IMG_1794454490061.jpg',
    'sitio/FB_IMG_1794454491949.jpg',
    'sitio/FB_IMG_1794454493942.jpg',
    'sitio/FB_IMG_1794454500550.jpg',
    'sitio/FB_IMG_1794454497672.jpg',
    'sitio/20260211_141448.jpg',
    'sitio/20260211_141450.jpg',
    'sitio/20260211_142022.jpg',
    'sitio/FB_IMG_1794454506033.jpg',
    'sitio/FB_IMG_1794454507505.jpg'
  ]);

-- Casa en Venta · Zapopan, Jalisco (16 fotos)
update public.propiedades set fotos = array[
    'sitio/losalmendros.jpeg',
    'sitio/20251010_113815.jpg',
    'sitio/20251010_113916.jpg',
    'sitio/20251010_113900.jpg',
    'sitio/20251010_113909.jpg',
    'sitio/20251010_113847.jpg',
    'sitio/20251010_113921.jpg',
    'sitio/20251010_113929.jpg',
    'sitio/20251010_114000.jpg',
    'sitio/20251010_114014.jpg',
    'sitio/20251010_114036.jpg',
    'sitio/20251010_114031.jpg',
    'sitio/20251010_114052.jpg',
    'sitio/20251010_114045.jpg',
    'sitio/20251010_114116.jpg',
    'sitio/20251010_114125.jpg'
  ]
 where id = '6e125a49-1da8-57fc-ba0b-f466acff0836'
   and (fotos = array['sitio/losalmendros.jpeg'] or fotos = array[
    'sitio/losalmendros.jpeg',
    'sitio/20251010_113815.jpg',
    'sitio/20251010_113916.jpg',
    'sitio/20251010_113900.jpg',
    'sitio/20251010_113909.jpg',
    'sitio/20251010_113847.jpg',
    'sitio/20251010_113921.jpg',
    'sitio/20251010_113929.jpg',
    'sitio/20251010_114000.jpg',
    'sitio/20251010_114014.jpg',
    'sitio/20251010_114036.jpg',
    'sitio/20251010_114031.jpg',
    'sitio/20251010_114052.jpg',
    'sitio/20251010_114045.jpg',
    'sitio/20251010_114116.jpg',
    'sitio/20251010_114125.jpg'
  ]);

commit;

select titulo, coalesce(zona_texto, colonia) as zona, cardinality(fotos) as fotos
  from public.propiedades
 where id in ('1856b3dc-adb9-52bd-8921-ab5bc0bcf201', '60d2f40c-208e-5119-9c2e-16380f72d777', '58a9d805-edb7-55df-b370-299fac90006a', 'd1f557f9-d6ea-5205-a628-b2ffe26818be', '6a8bb67b-90eb-5178-91ad-fc782c728576', '1081eea8-4173-5267-a63b-6ffd46371355', '60190f0d-b192-5e48-9db5-a4256cffde62', '2cfec632-5b9d-56be-ba0b-b72e83334f2f', 'd55094dd-23c3-551c-95d3-609300e8624f', '331740e9-b451-531e-ba38-50b1a1412de1', '6e125a49-1da8-57fc-ba0b-f466acff0836')
 order by cardinality(fotos) desc;
