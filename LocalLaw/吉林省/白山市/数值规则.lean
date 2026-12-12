import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文
第二十八条　常务委员会通过的地方性法规，经省人民代表大会常务委员会批准，由市人民代表大会常务委员会发布公告予以公布，并于十日内在《长白山日报》等媒体上刊载。
期限余量 · 「十日内」
-/
def left_4028abcc612777930161282bcc2d6ed4 := remaining .day 10
theorem rule_4028abcc612777930161282bcc2d6ed4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bcc2d6ed4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc612777930161282bcc2d6ed4 .day 9, left_4028abcc612777930161282bcc2d6ed4 .day 10, left_4028abcc612777930161282bcc2d6ed4 .day 11, left_4028abcc612777930161282bcc2d6ed4 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文
第十六条　已登记的犬只繁育幼犬的，养犬人应当自幼犬出生之日起六十日内将超过限养数量的犬只自行处理。
期限余量 · 「自幼犬出生之日起六十日内」
-/
def left_ff80808172b5f6e30172dfac878c1577 := remaining .day 60
theorem rule_ff80808172b5f6e30172dfac878c1577 (used : Nat) :
    (∃ r : Int, left_ff80808172b5f6e30172dfac878c1577 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80808172b5f6e30172dfac878c1577 .day 59, left_ff80808172b5f6e30172dfac878c1577 .day 60, left_ff80808172b5f6e30172dfac878c1577 .day 61, left_ff80808172b5f6e30172dfac878c1577 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文
第三十七条　违反本条例规定，随处张贴和喷涂广告的，由乡（镇）人民政府或者街道办事处责令改正，处以一百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081818a1cb546018a2bbe53af3a18 := inBand 10000 50000
theorem rule_ff8081818a1cb546018a2bbe53af3a18 (fen : Nat) :
    fine_ff8081818a1cb546018a2bbe53af3a18 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081818a1cb546018a2bbe53af3a18 9999, fine_ff8081818a1cb546018a2bbe53af3a18 10000, fine_ff8081818a1cb546018a2bbe53af3a18 50000, fine_ff8081818a1cb546018a2bbe53af3a18 50001) =
    (false, true, true, false) := by decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文
第二十八条　城市供水企业违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令改正，可以处以二千元以上一万元以下罚款；情节严重的，依照有关规定给予处理：
（一）城市供水管网压力不符合国家规定标准的；
（二）擅自停止供水或者未履行停水通知义务的；
（三）未按照规定检修供水设施或者在供水设施发生故障后未及时抢修的。
城市供水水质不符合国家规定的饮用水卫生标准的，依照《吉林省生活饮用水卫生监督管理条例》等相关规定处理。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_2c90e5b96c128b4c016c6b127885057a := inBand 200000 1000000
theorem rule_2c90e5b96c128b4c016c6b127885057a (fen : Nat) :
    fine_2c90e5b96c128b4c016c6b127885057a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c6b127885057a 199999, fine_2c90e5b96c128b4c016c6b127885057a 200000, fine_2c90e5b96c128b4c016c6b127885057a 1000000, fine_2c90e5b96c128b4c016c6b127885057a 1000001) =
    (false, true, true, false) := by decide

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文
第十六条　违反本条例第十三条规定,由城市市容和环境卫生行政主管部门责令改正,处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5b96214c5010163713866d42f3e := inBand 5000 20000
theorem rule_2c90e5b96214c5010163713866d42f3e (fen : Nat) :
    fine_2c90e5b96214c5010163713866d42f3e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5b96214c5010163713866d42f3e 4999, fine_2c90e5b96214c5010163713866d42f3e 5000, fine_2c90e5b96214c5010163713866d42f3e 20000, fine_2c90e5b96214c5010163713866d42f3e 20001) =
    (false, true, true, false) := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文
第二十四条　违反本条例第十七条规定的，由城市管理行政主管部门责令限期修复、清洗或者拆除；拒不修复、清洗或者拆除的，由城市管理行政主管部门处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_2c90e5bb65c68cfd0166c40168f30bf5 := inBand 50000 200000
theorem rule_2c90e5bb65c68cfd0166c40168f30bf5 (fen : Nat) :
    fine_2c90e5bb65c68cfd0166c40168f30bf5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166c40168f30bf5 49999, fine_2c90e5bb65c68cfd0166c40168f30bf5 50000, fine_2c90e5bb65c68cfd0166c40168f30bf5 200000, fine_2c90e5bb65c68cfd0166c40168f30bf5 200001) =
    (false, true, true, false) := by decide

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文
第二十三条　违反本条例规定，责任人未按要求履行清扫保洁义务，使责任区内的环境卫生质量不符合市人民政府环境卫生质量标准的，由城市市容和环境卫生行政主管部门予以警告、责令改正；逾期不改正的，处以二百元以上八百元以下罚款。
违反本条例规定，责任人不履行本责任区清扫保洁义务的，由城市市容和环境卫生行政主管部门予以警告、责令限期履行；逾期不履行的，处以五百元以上一千元以下罚款。
罚款区间 · 「二百元以上八百元以下罚款」
-/
def fine_4028abcc6127779301612829ab276c88 := inBand 20000 80000
theorem rule_4028abcc6127779301612829ab276c88 (fen : Nat) :
    fine_4028abcc6127779301612829ab276c88 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 60000 :=
  offset_iff 20000 80000 fen (by decide)
example : (fine_4028abcc6127779301612829ab276c88 19999, fine_4028abcc6127779301612829ab276c88 20000, fine_4028abcc6127779301612829ab276c88 80000, fine_4028abcc6127779301612829ab276c88 80001) =
    (false, true, true, false) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文
第二十五条　违反本条例第十九条规定，擅自占用城市绿化用地的，由城市绿化主管部门责令限期返还绿化用地，恢复原状，可以处以每平方米一百元以上三百元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def fine_ff80818198a7eafa0198f067e32c5f2b := inBand 10000 30000
theorem rule_ff80818198a7eafa0198f067e32c5f2b (fen : Nat) :
    fine_ff80818198a7eafa0198f067e32c5f2b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (fine_ff80818198a7eafa0198f067e32c5f2b 9999, fine_ff80818198a7eafa0198f067e32c5f2b 10000, fine_ff80818198a7eafa0198f067e32c5f2b 30000, fine_ff80818198a7eafa0198f067e32c5f2b 30001) =
    (false, true, true, false) := by decide

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文
第十条　室外公共体育设施自竣工验收合格之日起三十日内，设施维护管理单位应当将设施、器材的名称、地址、服务项目、质检合格证明等相关数据信息向县（市、区）体育主管部门备案。
期限余量 · 「自竣工验收合格之日起三十日内」
-/
def left_ff80818199e72c4f019a04656f015af0 := remaining .day 30
theorem rule_ff80818199e72c4f019a04656f015af0 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a04656f015af0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a04656f015af0 .day 29, left_ff80818199e72c4f019a04656f015af0 .day 30, left_ff80818199e72c4f019a04656f015af0 .day 31, left_ff80818199e72c4f019a04656f015af0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文
第三十六条　违反本条例第十九条规定，由市政设施行政主管部门责令限期改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5bb681ce12801684b2abbfa0ae9 := inBand 100000 500000
theorem rule_2c90e5bb681ce12801684b2abbfa0ae9 (fen : Nat) :
    fine_2c90e5bb681ce12801684b2abbfa0ae9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5bb681ce12801684b2abbfa0ae9 99999, fine_2c90e5bb681ce12801684b2abbfa0ae9 100000, fine_2c90e5bb681ce12801684b2abbfa0ae9 500000, fine_2c90e5bb681ce12801684b2abbfa0ae9 500001) =
    (false, true, true, false) := by decide

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文
第九条　违反本条例第八条规定，制造、销售封建迷信祭祀用品的，由民政部门会同市场监督管理部门予以没收，可以并处制造、销售金额一倍以上三倍以下罚款。焚烧、抛撒封建迷信祭祀用品的，由城市管理行政执法部门责令改正；拒不改正的，处以一百元以上五百元以下罚款。
森林防火期内，在森林防火区焚烧祭祀用品的，由林业主管部门依法查处。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080817703add2017739819c684475 := inBand 10000 50000
theorem rule_ff8080817703add2017739819c684475 (fen : Nat) :
    fine_ff8080817703add2017739819c684475 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080817703add2017739819c684475 9999, fine_ff8080817703add2017739819c684475 10000, fine_ff8080817703add2017739819c684475 50000, fine_ff8080817703add2017739819c684475 50001) =
    (false, true, true, false) := by decide

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文
第二十四条　违反本条例第九条第二款规定，由公安机关或者文物保护主管部门给予警告，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808081752b7d43017688b1ff6b15b6 := inBand 5000 20000
theorem rule_ff808081752b7d43017688b1ff6b15b6 (fen : Nat) :
    fine_ff808081752b7d43017688b1ff6b15b6 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808081752b7d43017688b1ff6b15b6 4999, fine_ff808081752b7d43017688b1ff6b15b6 5000, fine_ff808081752b7d43017688b1ff6b15b6 20000, fine_ff808081752b7d43017688b1ff6b15b6 20001) =
    (false, true, true, false) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文
第三十七条　违反本条例第二十三条第二款规定，工业集中区内向污水集中处理设施排放未按照国家有关规定进行预处理的工业废水的，由市生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff80818180adc6080180d0a190bf62ee := inBand 10000000 100000000
theorem rule_ff80818180adc6080180d0a190bf62ee (fen : Nat) :
    fine_ff80818180adc6080180d0a190bf62ee fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff80818180adc6080180d0a190bf62ee 9999999, fine_ff80818180adc6080180d0a190bf62ee 10000000, fine_ff80818180adc6080180d0a190bf62ee 100000000, fine_ff80818180adc6080180d0a190bf62ee 100000001) =
    (false, true, true, false) := by decide

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文
第十四条　有下列行为之一的，由公安机关责令停止燃放烟花爆竹，处以一百元以上五百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第六条、第七条第二款规定，在禁止的区域、地点和时间段燃放烟花爆竹的；
（二）违反本条例第八条规定，燃放不符合本条例规定种类烟花爆竹的；
（三）违反本条例第十一条规定，以危害公共安全和人身、财产安全的方式燃放烟花爆竹的。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff80818181a9352f0181b355d76a1156 := inBand 10000 50000
theorem rule_ff80818181a9352f0181b355d76a1156 (fen : Nat) :
    fine_ff80818181a9352f0181b355d76a1156 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff80818181a9352f0181b355d76a1156 9999, fine_ff80818181a9352f0181b355d76a1156 10000, fine_ff80818181a9352f0181b355d76a1156 50000, fine_ff80818181a9352f0181b355d76a1156 50001) =
    (false, true, true, false) := by decide

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文
第二十五条　违反本条例第十五条规定，刻划、涂污或者损坏文物尚不严重的，由公安机关或者文物主管部门给予警告，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818e750883018ef46272986d20 := inBand 5000 20000
theorem rule_ff8081818e750883018ef46272986d20 (fen : Nat) :
    fine_ff8081818e750883018ef46272986d20 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818e750883018ef46272986d20 4999, fine_ff8081818e750883018ef46272986d20 5000, fine_ff8081818e750883018ef46272986d20 20000, fine_ff8081818e750883018ef46272986d20 20001) =
    (false, true, true, false) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文
第二十九条　违反本条例规定，在水源保护区内建设畜禽养殖场、养殖小区的，由市或者江源区人民政府环境保护部门责令停止违法行为，处以十万元以上五十万元以下的罚款，并报同级人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_4028abcc612777930161282dcd13711f := inBand 10000000 50000000
theorem rule_4028abcc612777930161282dcd13711f (fen : Nat) :
    fine_4028abcc612777930161282dcd13711f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_4028abcc612777930161282dcd13711f 9999999, fine_4028abcc612777930161282dcd13711f 10000000, fine_4028abcc612777930161282dcd13711f 50000000, fine_4028abcc612777930161282dcd13711f 50000001) =
    (false, true, true, false) := by decide

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文
第十六条　违反本条例第六条第二款规定，擅自从事餐厨垃圾收运、处理的，由城市管理行政执法部门责令限期改正；逾期不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081817e7ac344017e7b7478740816 := inBand 1000000 3000000
theorem rule_ff8081817e7ac344017e7b7478740816 (fen : Nat) :
    fine_ff8081817e7ac344017e7b7478740816 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817e7ac344017e7b7478740816 999999, fine_ff8081817e7ac344017e7b7478740816 1000000, fine_ff8081817e7ac344017e7b7478740816 3000000, fine_ff8081817e7ac344017e7b7478740816 3000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
