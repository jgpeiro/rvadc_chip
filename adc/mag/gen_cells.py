from rowcell import Cell
L = 0.7
def bpsw():
    c = Cell('bpsw', 23.6, ['VCM', 'CM', 'CMN', 'BP', 'NG', 'PG'], ['VREF', 'BP', 'CMN', 'CM', 'VCM', 'PG'])
    c.mos('n', 2.0, 1, L, 1, S='VSS', D='CMN', G='CM');  c.mos('p', 2.0, 2, L, 1, S='VDD', D='CMN', G='CM')
    c.mos('n', 8.3, 2, L, 1, S='VCM', D='BP', G='CM');   c.mos('p', 8.3, 4, L, 1, S='VCM', D='BP', G='CMN')
    c.mos('n', 15.8, 4, L, 1, S='VSS', D='BP', G='NG');  c.mos('p', 15.8, 4, L, 2, S='VREF', D='BP', G='PG')
    for net, x in [('CM', 0.9), ('CMN', 7.1), ('VCM', 13.4), ('BP', 14.6), ('PG', 22.6)]: c.riser(net, x)
    c.exit('CM', 0.9); c.exit('NG', 19.55); c.exit('PG', 22.6); c.exit('BP', 14.6, 't')
    return c
def sa_comp():
    bt = ['INN', 'CLK', 'tail', 'dip', 'din', 'outn', 'outp', 'COMP_P', 'COMP_N', 'INP']
    tt = ['VREF', 'CLK', 'dip', 'din', 'outn', 'outp', 'COMP_P', 'COMP_N']
    c = Cell('sa_comp', 0, bt, tt, global_nets=('INN', 'VREF'))
    slots = [ (('n',4,'VSS','tail','CLK'), ('p',1,'VDD','outn','CLK')),
              (('n',4,'tail','dip','INP'), ('p',1,'VDD','dip','CLK')),
              (('n',4,'tail','din','INN'), ('p',1,'VDD','din','CLK')),
              (('n',2,'dip','outn','outp'), ('p',2,'VDD','outn','outp')),
              (('n',2,'din','outp','outn'), ('p',2,'VDD','outp','outn')),
              (('n',1,'VSS','COMP_P','outn'), ('p',2,'VDD','COMP_P','outn')),
              (('n',1,'VSS','COMP_N','outp'), ('p',2,'VDD','COMP_N','outp')),
              (None, ('p',1,'VDD','outp','CLK')) ]
    lanes = ['CLK', 'dip', 'din', 'outn', 'outp', 'COMP_P', 'COMP_N']
    x = 1.0; lx = {}
    for k, (nd, pd) in enumerate(slots):
        for d in (nd, pd):
            if d: c.mos(d[0], x, d[1], L, 1, S=d[2], D=d[3], G=d[4])
        x += 4.8
        if k < len(lanes): c.riser(lanes[k], x + 0.4); lx[lanes[k]] = x + 0.4; x += 1.2
    c.W = x + 0.5
    c.exit('CLK', lx['CLK']); c.exit('COMP_P', lx['COMP_P']); c.exit('COMP_N', lx['COMP_N'])
    c.exit('INP', 1.0 + 4.8 + 1.2 + 3.75)      # below M1's gate pad
    return c
def topsw():
    c = Cell('topsw', 0, ['VCM', 'SAMP', 'SAMPN', 'X', 'VIN'], ['VREF', 'SAMP', 'SAMPN', 'X', 'VIN'])
    x = 1.0; lx = {}
    c.mos('n', x, 1, L, 1, S='VSS', D='SAMPN', G='SAMP'); c.mos('p', x, 2, L, 1, S='VDD', D='SAMPN', G='SAMP')
    x += 4.8
    for n in ('SAMP', 'SAMPN'): c.riser(n, x + 0.4); lx[n] = x + 0.4; x += 1.2
    x += 0.4
    c.mos('n', x, 4, L, 1, S='VIN', D='X', G='SAMP'); c.mos('p', x, 4, L, 2, S='VIN', D='X', G='SAMPN')
    x += 6.5
    for n in ('X', 'VIN'): c.riser(n, x + 0.4); lx[n] = x + 0.4; x += 1.2
    c.W = x + 0.5
    c.exit('SAMP', lx['SAMP']); c.exit('VIN', lx['VIN']); c.exit('X', lx['X'], 't')
    return c
if __name__ == '__main__':
    import sys
    cells = {'bpsw': bpsw, 'sa_comp': sa_comp, 'topsw': topsw}
    for n in sys.argv[1:]:
        open(f'{n}_draw.tcl', 'w').write(cells[n]().build())
