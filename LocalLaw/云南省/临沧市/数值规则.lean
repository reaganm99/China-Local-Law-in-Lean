import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文
第四十三条　市人民代表大会及其常务委员会通过的地方性法规，自通过之日起30日内，由常务委员会报请省人民代表大会常务委员会批准。报请批准时应当提交报请批准的书面报告、地方性法规文本以及草案的说明、审议意见报告、审议结果报告。
期限余量 · 「自通过之日起30日内」
-/
def left_ff808181968021090196cd9be2fb1005 := remaining .day 30
theorem rule_ff808181968021090196cd9be2fb1005 (used : Nat) :
    (∃ r : Int, left_ff808181968021090196cd9be2fb1005 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181968021090196cd9be2fb1005 .day 29, left_ff808181968021090196cd9be2fb1005 .day 30, left_ff808181968021090196cd9be2fb1005 .day 31, left_ff808181968021090196cd9be2fb1005 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文
第四十二条　违反本条例第十七条第二款第一项、第二项规定的，由农业农村行政部门责令停止违法行为，没收捕鱼工具和违法所得，并处以2000元以上1万元以下罚款。
违反本条例第十七条第二款第三项规定的，由水行政部门责令停止违法行为，限期拆除相关设施，恢复原状，并处以20万元以上100万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由违法单位或者个人承担。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff808081752b7d430175733573ad446e := inBand 200000 1000000
theorem rule_ff808081752b7d430175733573ad446e (fen : Nat) :
    fine_ff808081752b7d430175733573ad446e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808081752b7d430175733573ad446e 199999, fine_ff808081752b7d430175733573ad446e 200000, fine_ff808081752b7d430175733573ad446e 1000000, fine_ff808081752b7d430175733573ad446e 1000001) =
    (false, true, true, false) := by decide

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文
第二十二条　违反本条例第十六条第一项规定的，分别由市、县（区）林业行政部门、茶叶管理机构处以每株2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_4028abcc61277793016127d2e6591221 := inBand 200000 1000000
theorem rule_4028abcc61277793016127d2e6591221 (fen : Nat) :
    fine_4028abcc61277793016127d2e6591221 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127d2e6591221 199999, fine_4028abcc61277793016127d2e6591221 200000, fine_4028abcc61277793016127d2e6591221 1000000, fine_4028abcc61277793016127d2e6591221 1000001) =
    (false, true, true, false) := by decide

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文
第四十二条　违反本条例第三十六条规定的，由有关执法机构给予以下处罚：
（一）违反第一项规定的，对行为人给予警告，并责令其立即清除；
（二）违反第二项、第三项、第四项规定的，责令行为人限期清除或者改正，并处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167df4acec0410b := inBand 10000 50000
theorem rule_2c90e5bb65c68cfd0167df4acec0410b (fen : Nat) :
    fine_2c90e5bb65c68cfd0167df4acec0410b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167df4acec0410b 9999, fine_2c90e5bb65c68cfd0167df4acec0410b 10000, fine_2c90e5bb65c68cfd0167df4acec0410b 50000, fine_2c90e5bb65c68cfd0167df4acec0410b 50001) =
    (false, true, true, false) := by decide

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文
第二十八条　违反本条例第十六条规定，项目建设单位未进行简易绿化的，由城市管理综合行政执法机构责令限期改正；逾期不改正的，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8080816e4e1a67016e5abc07f5349c := inBand 1000000 5000000
theorem rule_ff8080816e4e1a67016e5abc07f5349c (fen : Nat) :
    fine_ff8080816e4e1a67016e5abc07f5349c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816e4e1a67016e5abc07f5349c 999999, fine_ff8080816e4e1a67016e5abc07f5349c 1000000, fine_ff8080816e4e1a67016e5abc07f5349c 5000000, fine_ff8080816e4e1a67016e5abc07f5349c 5000001) =
    (false, true, true, false) := by decide

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文
第三十四条　违反本条例第十八条第三项规定，有携犬只外出不束犬链（绳）牵引行为的，由综合行政执法部门予以警告；警告后拒不改正的，处50元以上100元以下罚款。
罚款区间 · 「50元以上100元以下罚款」
-/
def fine_ff808181999a5c1a0199c7b693e03766 := inBand 5000 10000
theorem rule_ff808181999a5c1a0199c7b693e03766 (fen : Nat) :
    fine_ff808181999a5c1a0199c7b693e03766 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff808181999a5c1a0199c7b693e03766 4999, fine_ff808181999a5c1a0199c7b693e03766 5000, fine_ff808181999a5c1a0199c7b693e03766 10000, fine_ff808181999a5c1a0199c7b693e03766 10001) =
    (false, true, true, false) := by decide

/- 《临沧市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9e9a752a5421
原文
第二十条　违反本条例第十七条第二款规定，损坏或者擅自拆除计量准运监控设备，妨碍其正常运行的，由县（区）人民政府水行政主管部门责令停止违法行为、限期恢复原状；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081818c24e05b018c9e9a752a5421 := inBand 1000000 3000000
theorem rule_ff8081818c24e05b018c9e9a752a5421 (fen : Nat) :
    fine_ff8081818c24e05b018c9e9a752a5421 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018c9e9a752a5421 999999, fine_ff8081818c24e05b018c9e9a752a5421 1000000, fine_ff8081818c24e05b018c9e9a752a5421 3000000, fine_ff8081818c24e05b018c9e9a752a5421 3000001) =
    (false, true, true, false) := by decide

/- 《临沧市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a9be2f726a
原文
第二十九条　违反本条例第二十一条第三款规定，未落实环境卫生管理责任的，由市容环境卫生主管部门责令限期改正；逾期未改正的，处200元以上1000元以下罚款。
罚款区间 · 「200元以上1000元以下罚款」
-/
def fine_ff808181927f12760193b8a9be2f726a := inBand 20000 100000
theorem rule_ff808181927f12760193b8a9be2f726a (fen : Nat) :
    fine_ff808181927f12760193b8a9be2f726a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f12760193b8a9be2f726a 19999, fine_ff808181927f12760193b8a9be2f726a 20000, fine_ff808181927f12760193b8a9be2f726a 100000, fine_ff808181927f12760193b8a9be2f726a 100001) =
    (false, true, true, false) := by decide

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文
第二十九条　违反本条例第十九条第二项规定，在一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，处2万元以上10万元以下罚款；个人在一级保护区内游泳、垂钓、放养畜禽或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处500元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff808081752b7d43017664625348789a := inBand 2000000 10000000
theorem rule_ff808081752b7d43017664625348789a (fen : Nat) :
    fine_ff808081752b7d43017664625348789a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808081752b7d43017664625348789a 1999999, fine_ff808081752b7d43017664625348789a 2000000, fine_ff808081752b7d43017664625348789a 10000000, fine_ff808081752b7d43017664625348789a 10000001) =
    (false, true, true, false) := by decide

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文
第二十一条　违反本条例第十九条第二项规定的，由鲁史镇综合行政执法机构责令限期改正，恢复原状；逾期不改正的，依法拆除，所需费用由违法者承担，可以处1万元以上5万元以下罚款。
违反本条例第十九条第四项规定的，由鲁史镇综合行政执法机构责令限期改正；逾期不改正的，处100元以上500元以下罚款。
罚款区间 · 「100元以上500元以下罚款」
-/
def fine_ff808181844232f701857a806bb665c1 := inBand 10000 50000
theorem rule_ff808181844232f701857a806bb665c1 (fen : Nat) :
    fine_ff808181844232f701857a806bb665c1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181844232f701857a806bb665c1 9999, fine_ff808181844232f701857a806bb665c1 10000, fine_ff808181844232f701857a806bb665c1 50000, fine_ff808181844232f701857a806bb665c1 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
