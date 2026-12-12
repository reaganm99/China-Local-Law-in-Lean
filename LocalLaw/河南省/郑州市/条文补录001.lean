import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文
第十三条　遗址保护范围内禁止下列行为：
（一）在内城垣墙体上开挖豁口，或者拓宽现有豁口；
（二）刻划、涂污、攀爬城墙；
（三）种植危害遗址安全的深根系植物；
（四）损毁或者擅自移动、拆除遗址保护标志、界桩；
（五）焚烧、取土、倾倒垃圾；
（六）其他危害遗址安全的行为。
禁止行为 · 「遗址保护范围内禁止下列行为：」
-/
def check_842378fc4b13_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_842378fc4b13_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_842378fc4b13_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_842378fc4b13_13, and_assoc]
example : (check_842378fc4b13_13 false false false false false false, check_842378fc4b13_13 false false false false false true, check_842378fc4b13_13 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文
第三十三条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_842378fc4b13_33 := reached 20260301
theorem rule_842378fc4b13_33 (d : Nat) (h : check_842378fc4b13_33 d) (later : Nat) (le : d ≤ later) :
    check_842378fc4b13_33 later := reached_later h le
example : ¬ check_842378fc4b13_33 20260228 ∧ check_842378fc4b13_33 20260301 := by
  unfold check_842378fc4b13_33 reached
  decide

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文
第九条　不动产登记机构提供登记服务，有下列情形之一的，申请人可以一并申请：
（一）预购商品房预告登记与预购商品房抵押预告登记；
（二）预购商品房预告登记转房屋所有权登记与预购商品房抵押预告登记转抵押权登记；
（三）建筑物所有权首次登记与在建建筑物抵押权登记转建筑物抵押权登记；
（四）不动产变更登记导致抵押权变更的，不动产变更登记与抵押权变更登记；
（五）不动产变更、转移登记致使地役权变更、转移的，不动产变更、转移登记与地役权变更、转移登记；
（六）国有建设用地使用权的抵押权注销登记与在建建筑物抵押权首次登记；
（七）因历史文化、特色风貌保护等需要保留的建筑物、构筑物，在国有建设用地划拨决定书或者出让合同中予以明确的，建设用地使用权首次登记与保留建筑物、构筑物的所有权首次登记；
（八）不动产登记机构认为可以合并办理的其他情形。
任一情形 · 「不动产登记机构提供登记服务，有下列情形之一的，申请人可以一并申请：」
-/
def check_6aed884532a2_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6aed884532a2_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6aed884532a2_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6aed884532a2_9, and_assoc]
example : (check_6aed884532a2_9 false false false false false false false false, check_6aed884532a2_9 false false false false false false false true, check_6aed884532a2_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文
第四十九条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_43a6e3d02a74_49 := reached 20260301
theorem rule_43a6e3d02a74_49 (d : Nat) (h : check_43a6e3d02a74_49 d) (later : Nat) (le : d ≤ later) :
    check_43a6e3d02a74_49 later := reached_later h le
example : ¬ check_43a6e3d02a74_49 20260228 ∧ check_43a6e3d02a74_49 20260301 := by
  unfold check_43a6e3d02a74_49 reached
  decide

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文
第三十二条　学生人身伤害事故的处理，当事人可以依法以协商方式自行解决；不愿协商或协商不成的，可以向教育行政部门申请调解。当事人也可直接向人民法院提起诉讼。
当事人申请调解的，市、县（市、区）教育行政部门应当在受理调解申请之日起三十日内完成调解。
日数余量 · 「三十日内」
-/
def check_5aca8cfa0025_32 := remaining .day 30
theorem rule_5aca8cfa0025_32 (used : Nat) :
    (∃ r : Int, check_5aca8cfa0025_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_5aca8cfa0025_32 .day 29, check_5aca8cfa0025_32 .day 30, check_5aca8cfa0025_32 .day 31, check_5aca8cfa0025_32 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文
第十四条　用人单位违反规定不缴、少缴或迟延缴纳基本养老保险费的，单位或个人有权向社会保险行政部门投诉或举报。社会保险行政部门应当自受理投诉、举报之日起六十个工作日内调查处理完毕，并将处理结果书面告知投诉人或举报人。
社会保险行政部门应当向社会公布举报电话，设立举报信箱，指定专人负责接待投诉、举报。
工作日数余量 · 「自受理投诉、举报之日起六十个工作日内」
-/
def check_4f0a86bc985c_14 := remaining .workday 60
theorem rule_4f0a86bc985c_14 (used : Nat) :
    (∃ r : Int, check_4f0a86bc985c_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (check_4f0a86bc985c_14 .workday 59, check_4f0a86bc985c_14 .workday 60, check_4f0a86bc985c_14 .workday 61, check_4f0a86bc985c_14 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文
第三十六条　用人单位违反本条例规定，有下列行为之一的，由社会保险行政部门责令改正，并按照有关法律、法规的规定进行处理：
（一）未按规定办理基本养老保险登记的；
（二）未按规定申报应缴纳的基本养老保险费数额的；
（三）伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费缴费基数无法确定的。
任一情形 · 「用人单位违反本条例规定，有下列行为之一的，由社会保险行政部门责令改正，并按照有关法律、法规的规定进行处理：」
-/
def check_4f0a86bc985c_36 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_4f0a86bc985c_36 (x1 x2 x3 : Bool) :
    check_4f0a86bc985c_36 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_4f0a86bc985c_36, and_assoc]
example : (check_4f0a86bc985c_36 false false false, check_4f0a86bc985c_36 false false true, check_4f0a86bc985c_36 true false false) =
    (false, true, true) := by decide

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文
第二十九条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_a8758115b564_29 := reached 20221201
theorem rule_a8758115b564_29 (d : Nat) (h : check_a8758115b564_29 d) (later : Nat) (le : d ≤ later) :
    check_a8758115b564_29 later := reached_later h le
example : ¬ check_a8758115b564_29 20221130 ∧ check_a8758115b564_29 20221201 := by
  unfold check_a8758115b564_29 reached
  decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第十二条　出租人应当自住房租赁合同订立之日起三十日内，通过房屋租赁监管服务平台或者到房屋所在地的县（市）、区住房租赁主管部门办理住房租赁合同备案；备案重要内容发生变更的，出租人应当自变更之日起三十日内办理变更手续。
出租人未办理住房租赁合同备案的，承租人可以办理备案。
住房租赁企业租赁住房或者房地产经纪机构促成住房租赁合同的，由住房租赁企业或者房地产经纪机构按照规定办理住房租赁合同备案。
办理住房租赁合同备案应当提交房屋权属证明、住房租赁合同、租赁当事人身份证明等材料。租赁当事人不得隐瞒真实情况，或者提供虚假材料。
鼓励租赁当事人通过房屋租赁监管服务平台完成住房租赁合同网上签约，自动提交合同备案。
日数余量 · 「自住房租赁合同订立之日起三十日内」
-/
def check_607d4feb01b4_12 := remaining .day 30
theorem rule_607d4feb01b4_12 (used : Nat) :
    (∃ r : Int, check_607d4feb01b4_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_607d4feb01b4_12 .day 29, check_607d4feb01b4_12 .day 30, check_607d4feb01b4_12 .day 31, check_607d4feb01b4_12 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第二十五条　住房租赁企业及其从业人员不得有下列行为：
（一）发布虚假房源信息；
（二）隐瞒影响住房租赁的重要信息；
（三）利用承租人或者房屋权利人名义套取信贷资金；
（四）以诱导、隐瞒、欺骗、强迫等方式要求承租人使用住房租赁消费贷款；
（五）侵占或者挪用租金、押金；
（六）泄露或者非法使用住房租赁当事人信息；
（七）法律、法规禁止的其他行为。
禁止行为 · 「住房租赁企业及其从业人员不得有下列行为：」
-/
def check_607d4feb01b4_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_607d4feb01b4_25 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_607d4feb01b4_25 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_607d4feb01b4_25, and_assoc]
example : (check_607d4feb01b4_25 false false false false false false false, check_607d4feb01b4_25 false false false false false false true, check_607d4feb01b4_25 true false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第二十六条　房地产经纪机构及其从业人员不得有下列行为：
（一）发布虚假房源信息；
（二）隐瞒影响住房租赁的重要信息；
（三）为依法不得出租的住房提供经纪服务；
（四）未经当事人同意，以当事人名义签订住房租赁合同；
（五）代收代付住房租金、押金；
（六）强制代办住房公积金提取等服务并收取费用；
（七）赚取租金差价；
（八）泄露或者非法使用住房租赁当事人信息；
（九）法律、法规禁止的其他行为。
禁止行为 · 「房地产经纪机构及其从业人员不得有下列行为：」
-/
def check_607d4feb01b4_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_607d4feb01b4_26 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_607d4feb01b4_26 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_607d4feb01b4_26, and_assoc]
example : (check_607d4feb01b4_26 false false false false false false false false false, check_607d4feb01b4_26 false false false false false false false false true, check_607d4feb01b4_26 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第三十五条　违反本条例第十二条第三款规定，住房租赁企业、房地产经纪机构未按照要求办理住房租赁合同备案的，由县（市）、区住房租赁主管部门责令改正，由县（市）、区城市管理综合执法部门给予警告；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_607d4feb01b4_35 := inBand 2000000 10000000
theorem rule_607d4feb01b4_35 (fen : Nat) :
    check_607d4feb01b4_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_607d4feb01b4_35 1999999, check_607d4feb01b4_35 2000000, check_607d4feb01b4_35 10000000, check_607d4feb01b4_35 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文
第三十六条　违反本条例第二十四条规定，住房租赁企业未按照规定设立住房租赁交易资金监管专用账户并向社会公示，或者未按照规定通过该监管账户办理住房租赁交易资金收付业务的，由县（市）、区住房租赁主管部门责令改正，由县（市）、区城市管理综合执法部门给予警告，处二万元以上十万元以下罚款；拒不改正的，处十万元以上五十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_607d4feb01b4_36 := inBand 2000000 10000000
theorem rule_607d4feb01b4_36 (fen : Nat) :
    check_607d4feb01b4_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_607d4feb01b4_36 1999999, check_607d4feb01b4_36 2000000, check_607d4feb01b4_36 10000000, check_607d4feb01b4_36 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第三十二条　任何单位和个人不得有下列行为：
（一）擅自设置、毁损、撤除城市道路路内停车泊位标识、标线、标牌；
（二）在城市道路路内停车泊位上停放运载易燃、易爆、剧毒、放射性或者其他危险物品的车辆；
（三）在道路停车收费管理设施上涂抹、刻划或者张贴悬挂广告、招牌、标语等物品；
（四）破坏城市道路路内停车泊位设备、设施；
（五）在道路上或者其他公共区域设置地桩、地锁等障碍物；
（六）违规收取停车费用的；
（七）违反法律、法规规定的其他情形。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_35b11c7e1a24_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_35b11c7e1a24_32 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_35b11c7e1a24_32 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_35b11c7e1a24_32, and_assoc]
example : (check_35b11c7e1a24_32 false false false false false false false, check_35b11c7e1a24_32 false false false false false false true, check_35b11c7e1a24_32 true false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十三条　违反本条例第二十条规定，停车场经营者未按照规定进行备案，或者提供虚假备案材料的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_35b11c7e1a24_43 := inBand 100000 300000
theorem rule_35b11c7e1a24_43 (fen : Nat) :
    check_35b11c7e1a24_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_35b11c7e1a24_43 99999, check_35b11c7e1a24_43 100000, check_35b11c7e1a24_43 300000, check_35b11c7e1a24_43 300001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十四条　违反本条例第二十一条第三款、第二十九条第五项规定，未在醒目位置公示收费标准的，由城市管理行政主管部门责令改正，没收违法所得，并处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_35b11c7e1a24_44 := inBand 100000 500000
theorem rule_35b11c7e1a24_44 (fen : Nat) :
    check_35b11c7e1a24_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_35b11c7e1a24_44 99999, check_35b11c7e1a24_44 100000, check_35b11c7e1a24_44 500000, check_35b11c7e1a24_44 500001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十五条　停车场经营者违反本条例第二十六条第一项、第五项、第六项、第七项规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以二千元以上五千元以下罚款。
违反本条例第二十六条第二项规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以五千元罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_35b11c7e1a24_45 := inBand 200000 500000
theorem rule_35b11c7e1a24_45 (fen : Nat) :
    check_35b11c7e1a24_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_35b11c7e1a24_45 199999, check_35b11c7e1a24_45 200000, check_35b11c7e1a24_45 500000, check_35b11c7e1a24_45 500001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十六条　违反本条例第二十六条第四项、第三十二条第六项规定，不按照规定标准收取停车费的，由城市管理行政主管部门责令改正，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，责令停业整顿。
没有收费资格违规收取停车费用的，由城市管理行政主管部门责令改正，并处一万元以上五万元以下的罚款。
应当出具收费票据而未出具的，由城市管理行政主管部门责令改正，并处二千元以上一万元以下的罚款；涉嫌偷税、漏税的，交由税务机关处理。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_35b11c7e1a24_46 := inBand 1000000 5000000
theorem rule_35b11c7e1a24_46 (fen : Nat) :
    check_35b11c7e1a24_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_35b11c7e1a24_46 999999, check_35b11c7e1a24_46 1000000, check_35b11c7e1a24_46 5000000, check_35b11c7e1a24_46 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十七条　违反本条例第三十二条第二项、第三项、第四项规定的，由城市管理行政主管部门责令限期改正，并处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_35b11c7e1a24_47 := inBand 50000 100000
theorem rule_35b11c7e1a24_47 (fen : Nat) :
    check_35b11c7e1a24_47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_35b11c7e1a24_47 49999, check_35b11c7e1a24_47 50000, check_35b11c7e1a24_47 100000, check_35b11c7e1a24_47 100001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第四十九条　非机动车停放者违反本条例第三十五条第二款规定的，由城市管理行政主管部门责令改正，处以警告或者二十元以上五十元以下罚款；拒绝接受罚款处罚的，城市管理行政主管部门可以扣留车辆。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_35b11c7e1a24_49 := inBand 2000 5000
theorem rule_35b11c7e1a24_49 (fen : Nat) :
    check_35b11c7e1a24_49 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_35b11c7e1a24_49 1999, check_35b11c7e1a24_49 2000, check_35b11c7e1a24_49 5000, check_35b11c7e1a24_49 5001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第五十条　违反第三十六条第二款规定，情节严重的，城市管理行政主管部门可以将违法停放的自行车搬离现场，并对互联网租赁自行车经营企业处以五千元以上一万元以下罚款。
城市管理行政主管部门将违法停放的互联网租赁自行车搬离现场后，应当告知互联网租赁自行车经营单位六十日内取回其互联网租赁自行车。互联网租赁自行车经营单位逾期不予领取的，由城市管理行政主管部门依法处理。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_35b11c7e1a24_50 := inBand 500000 1000000
theorem rule_35b11c7e1a24_50 (fen : Nat) :
    check_35b11c7e1a24_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_35b11c7e1a24_50 499999, check_35b11c7e1a24_50 500000, check_35b11c7e1a24_50 1000000, check_35b11c7e1a24_50 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文
第五十三条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_35b11c7e1a24_53 := reached 20191001
theorem rule_35b11c7e1a24_53 (d : Nat) (h : check_35b11c7e1a24_53 d) (later : Nat) (le : d ≤ later) :
    check_35b11c7e1a24_53 later := reached_later h le
example : ¬ check_35b11c7e1a24_53 20190930 ∧ check_35b11c7e1a24_53 20191001 := by
  unfold check_35b11c7e1a24_53 reached
  decide

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文
第九条　在公路、公路用地范围内禁止下列行为：
（一）设置电杆、变压器及其他类似设施；
（二）擅自设棚、摊点、维修场等临时设施；
（三）堆放垃圾、建筑材料及其他物品；
（四）采矿、取土、种植作物、烧窑、制坯、沤肥、任意引水灌溉、排放污水及其他类似作业；
（五）打场、晒粮、燃烧物品；
（六）违章利用、侵占、损坏公路、公路用地及公路设施的其他行为。
禁止行为 · 「在公路、公路用地范围内禁止下列行为：」
-/
def check_af0f8ff53a8a_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_af0f8ff53a8a_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_af0f8ff53a8a_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_af0f8ff53a8a_9, and_assoc]
example : (check_af0f8ff53a8a_9 false false false false false false, check_af0f8ff53a8a_9 false false false false false true, check_af0f8ff53a8a_9 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文
第二十四条　村民委员会、村民小组必须在每季度终了之日起十五日内向全体村民张榜公布财务收支情况；年度终了向村民会议、村民小组会议报告年度财务决算情况并张榜公布。
日数余量 · 「十五日内」
-/
def check_ca8aee5d1914_24 := remaining .day 15
theorem rule_ca8aee5d1914_24 (used : Nat) :
    (∃ r : Int, check_ca8aee5d1914_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_ca8aee5d1914_24 .day 14, check_ca8aee5d1914_24 .day 15, check_ca8aee5d1914_24 .day 16, check_ca8aee5d1914_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文
第三十三条　违反本条例规定，有下列行为之一的，
由乡（镇）人民政府或市、县（市、区）农业行政管理部门责令限期纠正，对单位和有关责任人员给予通报批评：
（一）未按规定配备或者随意撤换财会人员的；
（二）未按规定建立、执行会计制度和财务管理制度的；
（三）对应经村民会议、村民代表会议或村民小组会议决定的事项而未提请讨论擅自决定的；
（四）未建立民主理财组织或者民主理财组织未按规定履行职责的；
（五）未按规定定期公布账目和报告财务决算情况的；
（六）未将财会资料整理归档的；
（七）擅自提高村民委员会、村民小组负责人补贴标准，扩大补贴范围的；
（八）挪用生产性资金用于非生产性支出或将专用基金挪作他用的；
（九）村民委员会平调村民小组集体财产的。
任一情形 · 「违反本条例规定，有下列行为之一的，由乡（镇）人民政府或市、县（市、区）农业行政管理部门责令限期纠正，对单位和有关责任人员给予通报批评：」
-/
def check_ca8aee5d1914_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_ca8aee5d1914_33 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_ca8aee5d1914_33 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_ca8aee5d1914_33, and_assoc]
example : (check_ca8aee5d1914_33 false false false false false false false false false, check_ca8aee5d1914_33 false false false false false false false false true, check_ca8aee5d1914_33 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第八条　设立人力资源中介服务组织，应当具备下列条件：
（一）有明确的章程和管理制度；
（二）在本市市区设立人力资源中介服务组织的，有三名以上具备相应职业资格的专职工作人员，经营场所使用面积八十平方米以上，开办资金三十万元以上；
（三）在县（市）、上街区设立人力资源中介服务组织的，有二名以上具备相应职业资格的专职工作人员，经营场所使用面积五十平方米以上，开办资金二十万元以上；
（四）法律、法规规定的其他条件。
全部条件 · 「设立人力资源中介服务组织，应当具备下列条件：」
-/
def check_2dff372d98cb_8 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_2dff372d98cb_8 (x1 x2 x3 x4 : Bool) :
    check_2dff372d98cb_8 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_2dff372d98cb_8, and_assoc]
example : (check_2dff372d98cb_8 true true true true, check_2dff372d98cb_8 true true true false, check_2dff372d98cb_8 false true true true) =
    (true, false, false) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第十四条　用人单位招用初次就业的劳动者，应当自用工之日起三十日内到市、县（市）、区人力资源社会保障行政部门办理招工备案。
全日制大中专院校、技校毕业生和退伍军人就业的，按照国家有关规定办理。
日数余量 · 「自用工之日起三十日内」
-/
def check_2dff372d98cb_14 := remaining .day 30
theorem rule_2dff372d98cb_14 (used : Nat) :
    (∃ r : Int, check_2dff372d98cb_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_2dff372d98cb_14 .day 29, check_2dff372d98cb_14 .day 30, check_2dff372d98cb_14 .day 31, check_2dff372d98cb_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第十五条　用人单位应当建立健全职工档案管理制度。
用人单位或者劳动者可以委托县级以上人民政府依法设立的公共就业服务机构代为管理职工档案。
劳动者有权查阅本人职工档案。用人单位和公共就业服务机构应当为劳动者查阅档案提供便利。
用人单位应当在解除或者终止劳动合同时出具解除或者终止劳动合同的证明，并在十五日内为劳动者办理档案转移手续。用人单位不得扣押职工档案。
日数余量 · 「十五日内」
-/
def check_2dff372d98cb_15 := remaining .day 15
theorem rule_2dff372d98cb_15 (used : Nat) :
    (∃ r : Int, check_2dff372d98cb_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2dff372d98cb_15 .day 14, check_2dff372d98cb_15 .day 15, check_2dff372d98cb_15 .day 16, check_2dff372d98cb_15 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第十八条　用人单位有下列情形之一的，劳动者的工作年限和订立固定期限劳动合同的次数应当连续计算：
（一）强迫劳动者辞职后再与其订立劳动合同的；
（二）通过关联企业交替与劳动者订立劳动合同，劳动者仍在原单位工作的；
（三）通过注销原单位、设立新单位的方式，将劳动者重新安排到新单位的；
（四）其他违反诚实信用和公平原则，规避与劳动者订立无固定期限劳动合同的情形。
任一情形 · 「用人单位有下列情形之一的，劳动者的工作年限和订立固定期限劳动合同的次数应当连续计算：」
-/
def check_2dff372d98cb_18 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2dff372d98cb_18 (x1 x2 x3 x4 : Bool) :
    check_2dff372d98cb_18 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2dff372d98cb_18, and_assoc]
example : (check_2dff372d98cb_18 false false false false, check_2dff372d98cb_18 false false false true, check_2dff372d98cb_18 true false false false) =
    (false, true, true) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第三十条　用人单位应当自工资专项集体合同签订之日起十日内，将合同文本报送市、县（市）、区人力资源社会保障行政部门审查；人力资源社会保障行政部门自收到合同文本之日起十五日内未提出异议的，工资专项集体合同即行生效。
市、县（市）、区属国有及国有控股企业工资分配办法，应当自制定或者修订之日起十五日内，报同级企业主管部门和人力资源社会保障行政部门备案。
日数余量 · 「自工资专项集体合同签订之日起十日内」
-/
def check_2dff372d98cb_30 := remaining .day 10
theorem rule_2dff372d98cb_30 (used : Nat) :
    (∃ r : Int, check_2dff372d98cb_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_2dff372d98cb_30 .day 9, check_2dff372d98cb_30 .day 10, check_2dff372d98cb_30 .day 11, check_2dff372d98cb_30 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文
第四十五条　用人单位违反本条例规定，有下列行为之一的，由市、县（市）、区人力资源社会保障行政部门责令限期改正，并依照有关法律、法规的规定进行处罚：
（一）违反规定使用年满十六周岁未满十八周岁的未成年工；
（二）未将劳动合同文本交付劳动者；
（三）未按照劳动合同约定及时足额支付工资；
（四）未按照规定建立、保存职工名册；
（五）未按照规定建立、保存、转移职工档案；
（六）其他违反法律、法规规定的行为。
任一情形 · 「用人单位违反本条例规定，有下列行为之一的，由市、县（市）、区人力资源社会保障行政部门责令限期改正，并依照有关法律、法规的规定进行处罚：」
-/
def check_2dff372d98cb_45 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_2dff372d98cb_45 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_2dff372d98cb_45 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_2dff372d98cb_45, and_assoc]
example : (check_2dff372d98cb_45 false false false false false false, check_2dff372d98cb_45 false false false false false true, check_2dff372d98cb_45 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文
第二十五条　违反本条例规定，有下列行为之一的，由有关行政主管部门根据有关法律、法规进行处理：
（一）侵占医疗卫生设施规划用地、擅自改变用地性质的；
（二）在医疗卫生设施规划用地上建设与医疗卫生无关的永久性建筑物、构筑物和其他设施的；
（三）在医疗卫生设施卫生防护距离内建设可能危害医疗卫生设施安全、环境的场所的。
任一情形 · 「违反本条例规定，有下列行为之一的，由有关行政主管部门根据有关法律、法规进行处理：」
-/
def check_2313719bf8cc_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_2313719bf8cc_25 (x1 x2 x3 : Bool) :
    check_2313719bf8cc_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_2313719bf8cc_25, and_assoc]
example : (check_2313719bf8cc_25 false false false, check_2313719bf8cc_25 false false true, check_2313719bf8cc_25 true false false) =
    (false, true, true) := by decide

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文
第十五条　双槐树遗址保护范围内禁止下列行为：
（一）擅自新建、改建、扩建建筑物、构筑物；
（二）擅自进行爆破、钻探、挖掘等作业；
（三）刻划、涂污、损坏文物；
（四）损毁或者擅自移动文物保护单位标志；
（五）损坏文物保护设施；
（六）发现文物后藏匿不报或者拒不上交；
（七）挖砂、取土、采石、新建坟地；
（八）倾倒或者存放易燃、易爆、剧毒、腐蚀性、放射性物品；
（九）放牧、焚烧、堆放垃圾；
（十）种植危害遗址安全的植物；
（十一）在设有禁止拍摄标志的区域内拍摄；
（十二）其他危害或者可能危害遗址安全的行为。
禁止行为 · 「双槐树遗址保护范围内禁止下列行为：」
-/
def check_999762774db8_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_999762774db8_15 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_999762774db8_15 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_999762774db8_15, and_assoc]
example : (check_999762774db8_15 false false false false false false false false false false false false, check_999762774db8_15 false false false false false false false false false false false true, check_999762774db8_15 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文
第十六条　双槐树遗址建设控制地带内的建设工程，应当符合双槐树遗址保护规划要求，依法按照程序报批。
建设控制地带内禁止下列行为：
（一）建设破坏遗址历史风貌的工程；
（二）建设污染遗址及其自然环境的设施；
（三）取土、采石等可能影响遗址安全和自然环境的行为；
（四）建设歪曲、损害遗址真实性的人造景观、景点；
（五）其他可能破坏遗址历史风貌或者污染遗址自然环境的行为。
禁止行为 · 「建设控制地带内禁止下列行为：」
-/
def check_999762774db8_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_999762774db8_16 (x1 x2 x3 x4 x5 : Bool) :
    check_999762774db8_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_999762774db8_16, and_assoc]
example : (check_999762774db8_16 false false false false false, check_999762774db8_16 false false false false true, check_999762774db8_16 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文
第二十七条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_999762774db8_27 := reached 20241001
theorem rule_999762774db8_27 (d : Nat) (h : check_999762774db8_27 d) (later : Nat) (le : d ≤ later) :
    check_999762774db8_27 later := reached_later h le
example : ¬ check_999762774db8_27 20240930 ∧ check_999762774db8_27 20241001 := by
  unfold check_999762774db8_27 reached
  decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第十一条　古树名木由市古树名木主管部门组织鉴定，按照有关规定进行认定登记；古树后备资源由区县（市）古树名木主管部门组织鉴定，报市古树名木主管部门认定登记。
经认定登记的古树名木及古树后备资源，古树名木主管部门应当按照规定向社会公布。
鼓励单位和个人向古树名木主管部门报告未经认定登记的古树名木信息。古树名木主管部门应当自接到报告之日起五个工作日内进行现场查验，并将查验结果及时反馈报告人。
工作日数余量 · 「自接到报告之日起五个工作日内」
-/
def check_c7ab1e3d7b23_11 := remaining .workday 5
theorem rule_c7ab1e3d7b23_11 (used : Nat) :
    (∃ r : Int, check_c7ab1e3d7b23_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_c7ab1e3d7b23_11 .workday 4, check_c7ab1e3d7b23_11 .workday 5, check_c7ab1e3d7b23_11 .workday 6, check_c7ab1e3d7b23_11 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第十八条　区县（市）古树名木主管部门应当与养护责任人签订养护协议，载明日常养护责任、养护技术规范及养护措施、养护费用补助等内容。养护责任人发生变更的，原养护责任人应当自变更之日起三十日内向古树名木主管部门报告，并由变更后的养护责任人与古树名木主管部门重新签订养护协议。
古树名木日常养护费用由养护责任人承担，区县（市）古树名木主管部门应当给予适当补助。具体补助办法由市人民政府另行制定。
日数余量 · 「自变更之日起三十日内」
-/
def check_c7ab1e3d7b23_18 := remaining .day 30
theorem rule_c7ab1e3d7b23_18 (used : Nat) :
    (∃ r : Int, check_c7ab1e3d7b23_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c7ab1e3d7b23_18 .day 29, check_c7ab1e3d7b23_18 .day 30, check_c7ab1e3d7b23_18 .day 31, check_c7ab1e3d7b23_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第二十七条　禁止下列损害古树名木、古树后备资源的行为：
（一）砍伐古树名木或者擅自砍伐古树后备资源；
（二）断干、断根、剥损树皮；
（三）折枝、刻划、钻洞、钉钉子；
（四）悬物、缠绕、搭棚，或者架设电线、拴系物品和牲畜；
（五）在施工等作业时将树木作为支撑物或者固定物；
（六）影响树木生长的地面硬化、固化；
（七）擅自移动或者损毁标识牌、保护设施；
（八）损害古树名木及古树后备资源的其他行为。
禁止行为 · 「禁止下列损害古树名木、古树后备资源的行为：」
-/
def check_c7ab1e3d7b23_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c7ab1e3d7b23_27 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c7ab1e3d7b23_27 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c7ab1e3d7b23_27, and_assoc]
example : (check_c7ab1e3d7b23_27 false false false false false false false false, check_c7ab1e3d7b23_27 false false false false false false false true, check_c7ab1e3d7b23_27 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第三十九条　违反本条例第十九条第一款规定，养护责任人未按照养护技术规范进行养护或者未按规定采取保护措施的，责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_c7ab1e3d7b23_39 := inBand 100000 500000
theorem rule_c7ab1e3d7b23_39 (fen : Nat) :
    check_c7ab1e3d7b23_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_c7ab1e3d7b23_39 99999, check_c7ab1e3d7b23_39 100000, check_c7ab1e3d7b23_39 500000, check_c7ab1e3d7b23_39 500001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十条　有下列情形之一的，按照下列规定予以处罚；造成损失的，应当依法赔偿：
（一）违反本条例第二十七条第二项、第三项规定的，处五千元以上五万元以下罚款；
（二）违反本条例第二十七条第四项至第八项规定，损害古树名木、古树后备资源的，责令停止违法行为，限期恢复原状，并处二百元以上二千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c7ab1e3d7b23_40 := inBand 500000 5000000
theorem rule_c7ab1e3d7b23_40 (fen : Nat) :
    check_c7ab1e3d7b23_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c7ab1e3d7b23_40 499999, check_c7ab1e3d7b23_40 500000, check_c7ab1e3d7b23_40 5000000, check_c7ab1e3d7b23_40 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十一条　违反本条例第二十八条第一款规定的，责令改正，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c7ab1e3d7b23_41 := inBand 500000 5000000
theorem rule_c7ab1e3d7b23_41 (fen : Nat) :
    check_c7ab1e3d7b23_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c7ab1e3d7b23_41 499999, check_c7ab1e3d7b23_41 500000, check_c7ab1e3d7b23_41 5000000, check_c7ab1e3d7b23_41 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十二条　违反本条例第二十九条第三款、第三十条第三款规定，建设单位未按照施工保护方案或者施工保护意见采取保护措施的，责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c7ab1e3d7b23_42 := inBand 5000000 10000000
theorem rule_c7ab1e3d7b23_42 (fen : Nat) :
    check_c7ab1e3d7b23_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c7ab1e3d7b23_42 4999999, check_c7ab1e3d7b23_42 5000000, check_c7ab1e3d7b23_42 10000000, check_c7ab1e3d7b23_42 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十三条　违反本条例第三十一条规定，擅自移植古树名木的，处以每株五万元以上十万元以下罚款；擅自移植古树后备资源的，处以每株五千元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c7ab1e3d7b23_43 := inBand 5000000 10000000
theorem rule_c7ab1e3d7b23_43 (fen : Nat) :
    check_c7ab1e3d7b23_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c7ab1e3d7b23_43 4999999, check_c7ab1e3d7b23_43 5000000, check_c7ab1e3d7b23_43 10000000, check_c7ab1e3d7b23_43 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十四条　违反本条例第二十七条第一项至第三项、第二十八条第一款、第二十九条第三款、第三十条第三款、第三十一条规定，造成古树名木、古树后备资源严重损害的，处以每株五万元以上十万元以下罚款；造成古树后备资源死亡的，处以每株十万元以上二十万元以下罚款；造成古树名木死亡的，处以每株二十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_c7ab1e3d7b23_44 := inBand 5000000 10000000
theorem rule_c7ab1e3d7b23_44 (fen : Nat) :
    check_c7ab1e3d7b23_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c7ab1e3d7b23_44 4999999, check_c7ab1e3d7b23_44 5000000, check_c7ab1e3d7b23_44 10000000, check_c7ab1e3d7b23_44 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十五条　违反本条例第三十六条第一款规定，擅自处理未经注销登记的古树名木的，没收违法所得，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_c7ab1e3d7b23_45 := inBand 200000 1000000
theorem rule_c7ab1e3d7b23_45 (fen : Nat) :
    check_c7ab1e3d7b23_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_c7ab1e3d7b23_45 199999, check_c7ab1e3d7b23_45 200000, check_c7ab1e3d7b23_45 1000000, check_c7ab1e3d7b23_45 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文
第四十八条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_c7ab1e3d7b23_48 := reached 20220101
theorem rule_c7ab1e3d7b23_48 (d : Nat) (h : check_c7ab1e3d7b23_48 d) (later : Nat) (le : d ≤ later) :
    check_c7ab1e3d7b23_48 later := reached_later h le
example : ¬ check_c7ab1e3d7b23_48 20211231 ∧ check_c7ab1e3d7b23_48 20220101 := by
  unfold check_c7ab1e3d7b23_48 reached
  decide

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文
第六十五条　本条例自2025年5月1日起施行。
施行日 · 「本条例自2025年5月1日起施行。」
-/
def check_c00845561029_65 := reached 20250501
theorem rule_c00845561029_65 (d : Nat) (h : check_c00845561029_65 d) (later : Nat) (le : d ≤ later) :
    check_c00845561029_65 later := reached_later h le
example : ¬ check_c00845561029_65 20250430 ∧ check_c00845561029_65 20250501 := by
  unfold check_c00845561029_65 reached
  decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第二十一条　有下列情形之一的，组织编制机关可以对控制性详细规划进行修改：
（一）因总体规划发生变化，对城镇布局和功能产生重大影响的；
（二）基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（三）因实施涉及公共利益的国家、省、市重大建设工程或者重点工程建设需要修改的；
（四）经组织编制机关组织论证，认为确需修改的。
任一情形 · 「有下列情形之一的，组织编制机关可以对控制性详细规划进行修改：」
-/
def check_61601bbe5521_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_61601bbe5521_21 (x1 x2 x3 x4 : Bool) :
    check_61601bbe5521_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_61601bbe5521_21, and_assoc]
example : (check_61601bbe5521_21 false false false false, check_61601bbe5521_21 false false false true, check_61601bbe5521_21 true false false false) =
    (false, true, true) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第三十九条　核发选址意见书、建设用地规划许可证，城乡规划主管部门应当自受理申请之日起三十日内审查完毕。符合条件的，予以核发；不符合条件的，不予核发并书面说明理由。
依照国家、省规定应当公示的建设工程，城乡规划主管部门在核发选址意见书、建设用地规划许可证前应当依照有关规定向社会公示。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_61601bbe5521_39 := remaining .day 30
theorem rule_61601bbe5521_39 (used : Nat) :
    (∃ r : Int, check_61601bbe5521_39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_61601bbe5521_39 .day 29, check_61601bbe5521_39 .day 30, check_61601bbe5521_39 .day 31, check_61601bbe5521_39 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第四十一条　在城市、镇规划区内进行重要建筑工程建设的，建设单位或者个人在办理建设工程规划许可证前，应按照下列程序编制建设工程设计方案：
（一）持建设用地规划许可证、使用土地的有关证明文件以及现状地形图等材料向城乡规划主管部门申请领取建设工程规划设计要点；
（二）城乡规划主管部门应当自收到申请之日起十五日内依据控制性详细规划、技术规范和相关法规、规章等，出具建设工程规划设计要点及其附图；
（三）建设单位或者个人在取得城乡规划主管部门出具的规划设计要点后，应委托具有相应资质等级的设计单位编制建设工程设计方案。设计单位应依照规划设计要点和有关技术标准进行设计。
进行一百一十千伏以上高压输电工程及跨县（市）、区的输油、输水、输气等管线工程和重要的交通工程建设的，建设单位在办理建设工程规划许可证前，应当持建设工程批准、核准、备案文件和现状地形图等材料向市城乡规划主管部门申请领取建设工程规划设计要点及其附图。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_61601bbe5521_41 := remaining .day 15
theorem rule_61601bbe5521_41 (used : Nat) :
    (∃ r : Int, check_61601bbe5521_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_61601bbe5521_41 .day 14, check_61601bbe5521_41 .day 15, check_61601bbe5521_41 .day 16, check_61601bbe5521_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第五十六条　建设工程施工前，建设单位或者个人应委托具有相应测绘资质的单位按照规划许可内容放线。
建筑工程施工至正负零前或者地下管线工程覆土前，建设单位或者个人应当向城乡规划主管部门提出书面验线申请；城乡规划主管部门应当自接到书面申请之日起五日内验线。验线合格的，方可继续施工或覆土；不合格的，责令停止施工并限期改正。
日数余量 · 「自接到书面申请之日起五日内」
-/
def check_61601bbe5521_56 := remaining .day 5
theorem rule_61601bbe5521_56 (used : Nat) :
    (∃ r : Int, check_61601bbe5521_56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_61601bbe5521_56 .day 4, check_61601bbe5521_56 .day 5, check_61601bbe5521_56 .day 6, check_61601bbe5521_56 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第五十七条　在城市、镇规划区内的建设工程竣工验收前，建设单位或者个人应当持下列材料向城乡规划主管部门提出规划核实申请：
（一）现状竣工图及成果报告书；
（二）建设工程规划许可证；
（三）放验线资料；
（四）其他需要提交的材料。
城乡规划主管部门应当自受理申请之日起二十日内，根据建设工程规划许可证的要求进行规划核实，对符合要求的，出具建设工程规划核实意见；对不符合要求的，不予出具核实意见并书面说明理由。
建设工程未经规划核实或者经规划核实不符合规划许可内容的，建设单位不得组织竣工验收，建设行政主管部门不得办理竣工备案手续，房管部门不得办理产权登记手续。
在建设工程竣工验收后六个月内，建设单位或者个人应当向城乡规划主管部门报送竣工验收资料。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_61601bbe5521_57 := remaining .day 20
theorem rule_61601bbe5521_57 (used : Nat) :
    (∃ r : Int, check_61601bbe5521_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_61601bbe5521_57 .day 19, check_61601bbe5521_57 .day 20, check_61601bbe5521_57 .day 21, check_61601bbe5521_57 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第五十九条　乡、镇人民政府应当自受理申请之日起二十日内初审完毕。对符合条件的，报市、县（市）、上街区城乡规划主管部门审批。
城乡规划主管部门在收到乡、镇人民政府的初审意见后，应当在二十日内审查完毕。对符合条件的，核发乡村建设规划许可证；对不符合条件的，不予核发乡村建设规划许可证并书面说明理由。
建设单位或者个人在取得乡村建设规划许可证后，依法办理用地审批手续。
日数余量 · 「自受理申请之日起二十日内」
-/
def check_61601bbe5521_59 := remaining .day 20
theorem rule_61601bbe5521_59 (used : Nat) :
    (∃ r : Int, check_61601bbe5521_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_61601bbe5521_59 .day 19, check_61601bbe5521_59 .day 20, check_61601bbe5521_59 .day 21, check_61601bbe5521_59 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第七十二条　工程设计单位有下列行为之一的，由城乡规划主管部门责令改正，造成严重后果的，没收违法所得，可以并处行业标准收费一倍以上二倍以下的罚款：
（一）对未取得规划条件的建设项目进行设计的；
（二）未按照城乡规划或者规划条件进行设计的；
（三）采取隐瞒真实情况、标注虚假尺寸等手段进行设计的。
任一情形 · 「工程设计单位有下列行为之一的，由城乡规划主管部门责令改正，造成严重后果的，没收违法所得，可以并处行业标准收费一倍以上二倍以下的罚款：」
-/
def check_61601bbe5521_72 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_61601bbe5521_72 (x1 x2 x3 : Bool) :
    check_61601bbe5521_72 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_61601bbe5521_72, and_assoc]
example : (check_61601bbe5521_72 false false false, check_61601bbe5521_72 false false true, check_61601bbe5521_72 true false false) =
    (false, true, true) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第七十六条　未依照本条例规定申请城乡规划主管部门验线的，由城乡规划主管部门责令停止建设，并处以一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_61601bbe5521_76 := inBand 1000000 10000000
theorem rule_61601bbe5521_76 (fen : Nat) :
    check_61601bbe5521_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_61601bbe5521_76 999999, check_61601bbe5521_76 1000000, check_61601bbe5521_76 10000000, check_61601bbe5521_76 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文
第七十七条　建设工程竣工验收后六个月内未向城乡规划主管部门报送有关竣工验收资料或报送资料不实的，由城乡规划主管部门责令限期补报；逾期不补报的，处一万元以上五万元以下罚款。
城乡规划主管部门可根据实际情况组织补测补绘，所需费用由建设单位承担。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_61601bbe5521_77 := inBand 1000000 5000000
theorem rule_61601bbe5521_77 (fen : Nat) :
    check_61601bbe5521_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_61601bbe5521_77 999999, check_61601bbe5521_77 1000000, check_61601bbe5521_77 5000000, check_61601bbe5521_77 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第十五条　使用城市公共供水的供水工程竣工验收时，建设单位应当通知城市公共供水企业参加。未经验收或者验收不合格的，不得交付使用。
使用城市公共供水的供水工程竣工验收合格后，建设单位应当在三十日内将工程档案完整资料复制并加盖印章后交城市供水行政主管部门备案。
日数余量 · 「三十日内」
-/
def check_9ce0e58db64b_15 := remaining .day 30
theorem rule_9ce0e58db64b_15 (used : Nat) :
    (∃ r : Int, check_9ce0e58db64b_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_9ce0e58db64b_15 .day 29, check_9ce0e58db64b_15 .day 30, check_9ce0e58db64b_15 .day 31, check_9ce0e58db64b_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第三十四条　城市公共供水用户需要更名、过户、销户或者改变用水性质的，应当向城市公共供水企业申请办理有关手续，结清所欠水费。城市公共供水企业能够当场办理的，应当当场办理；不能当场办理的，应当自收到用户申请之日起五个工作日内办理完毕；不能办理的，应当书面告知用户理由。
工作日数余量 · 「自收到用户申请之日起五个工作日内」
-/
def check_9ce0e58db64b_34 := remaining .workday 5
theorem rule_9ce0e58db64b_34 (used : Nat) :
    (∃ r : Int, check_9ce0e58db64b_34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_9ce0e58db64b_34 .workday 4, check_9ce0e58db64b_34 .workday 5, check_9ce0e58db64b_34 .workday 6, check_9ce0e58db64b_34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第三十九条　禁止下列盗用城市供水的行为：
（一）擅自在城市供水管道及其附属设施上接管取水；
（二）非因消防演习、灭火擅自动用公共无表消火栓取水；
（三）绕越注册水表取水；
（四）改动注册水表封印取水；
（五）人为致使注册水表停滞、失灵、逆行等，使水表少计量或不计量取水；
（六）通过对磁卡水表非法充值进行取水；
（七）其他盗用城市供水的行为。
禁止行为 · 「禁止下列盗用城市供水的行为：」
-/
def check_9ce0e58db64b_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_9ce0e58db64b_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_9ce0e58db64b_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_9ce0e58db64b_39, and_assoc]
example : (check_9ce0e58db64b_39 false false false false false false false, check_9ce0e58db64b_39 false false false false false false true, check_9ce0e58db64b_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第四十条　城市公共供水企业应当建立供水服务信息系统，合理设置经营服务网点，公示业务受理范围、办事程序、服务承诺和投诉电话。
城市公共供水企业应当接受用户监督。用户对城市公共供水企业服务有异议的，可以向城市供水行政主管部门投诉。城市供水行政主管部门应当自接到投诉之日起十五日内予以处理，并答复用户。
日数余量 · 「自接到投诉之日起十五日内」
-/
def check_9ce0e58db64b_40 := remaining .day 15
theorem rule_9ce0e58db64b_40 (used : Nat) :
    (∃ r : Int, check_9ce0e58db64b_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_9ce0e58db64b_40 .day 14, check_9ce0e58db64b_40 .day 15, check_9ce0e58db64b_40 .day 16, check_9ce0e58db64b_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第五十五条　城市公共供水企业、自建设施供水单位违反本条例规定，未采取应急供水措施的，由城市供水行政主管部门责令改正，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9ce0e58db64b_55 := inBand 300000 1000000
theorem rule_9ce0e58db64b_55 (fen : Nat) :
    check_9ce0e58db64b_55 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9ce0e58db64b_55 299999, check_9ce0e58db64b_55 300000, check_9ce0e58db64b_55 1000000, check_9ce0e58db64b_55 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第五十六条　二次供水管理单位未按要求对二次供水设施采取安全保护措施的，由城市供水行政主管部门责令改正，处以三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_9ce0e58db64b_56 := inBand 300000 1000000
theorem rule_9ce0e58db64b_56 (fen : Nat) :
    check_9ce0e58db64b_56 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_9ce0e58db64b_56 299999, check_9ce0e58db64b_56 300000, check_9ce0e58db64b_56 1000000, check_9ce0e58db64b_56 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第五十七条　违反本条例规定，有下列行为之一的，由城市供水行政主管部门责令限期改正，并可按下列规定处罚；造成损失的，应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）擅自改装、复装、迁移、启闭或者损坏城市公共供水设施的，处以一万元以上三万元以下罚款；
（二）将用水器具、再生水管道、供热管道以及可能污染供水水质的管道和设施与城市公共供水管道直接连接的，处以五千元以上二万元以下罚款；
（三）在城市公共供水管道上直接装泵抽水的，处以三千元以上二万元以下罚款；
（四）城市公共供水用户擅自改变用水性质的，处以一千元以上五千元以下罚款；
（五）城市公共供水用户对外转供水的，没收违法所得，并处以违法所得的一至三倍罚款；
（六）擅自将自建设施供水管网或二次供水设施与城市公共供水管道连通的，处以一万元以上三万元以下罚款；
（七）盗用城市公共供水的，责令补交水费，并处以应交水费的一至三倍罚款；
（八）在城市公共供水设施安全保护范围内实施禁止性行为的，处以一千元以上五千元以下罚款。
有前款第一项至第七项所列行为之一，经责令限期改正逾期不改正的，可以在一定时间内停止供水。
在市城市公共供水管网覆盖的区域，市城市供水行政主管部门可以委托城市公共供水监察机构实施本条前两款规定的行政处罚。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_9ce0e58db64b_57 := inBand 500000 2000000
theorem rule_9ce0e58db64b_57 (fen : Nat) :
    check_9ce0e58db64b_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_9ce0e58db64b_57 499999, check_9ce0e58db64b_57 500000, check_9ce0e58db64b_57 2000000, check_9ce0e58db64b_57 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文
第五十八条　管理单位对缺失、损坏的表（阀）井井盖、公共消火栓未及时补配、修复的，由城市供水行政主管部门责令改正；逾期不改正的，处以二千元以上一万元以下罚款；给他人造成损失的，管理单位应当依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_9ce0e58db64b_58 := inBand 200000 1000000
theorem rule_9ce0e58db64b_58 (fen : Nat) :
    check_9ce0e58db64b_58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_9ce0e58db64b_58 199999, check_9ce0e58db64b_58 200000, check_9ce0e58db64b_58 1000000, check_9ce0e58db64b_58 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第四十一条　城市公共交通主管部门和城市公共汽车客运经营者应当分别建立举报、投诉制度，公开举报、投诉电话。受理举报、投诉后，应当在十日内调查处理完毕，并将调查、处理结果及时反馈举报人、投诉人。
日数余量 · 「十日内」
-/
def check_30f08d120002_41 := remaining .day 10
theorem rule_30f08d120002_41 (used : Nat) :
    (∃ r : Int, check_30f08d120002_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_30f08d120002_41 .day 9, check_30f08d120002_41 .day 10, check_30f08d120002_41 .day 11, check_30f08d120002_41 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第四十七条　禁止下列扰乱乘车秩序、妨害城市公共汽车客运安全的行为：
（一）辱骂、殴打、拉拽驾驶员，抢夺运营车辆方向盘、变速杆等操纵装置，以及其他妨害安全驾驶的行为；
（二）非法拦截、强行上下运营车辆；
（三）携带易燃、易爆、毒害性、放射性、腐蚀性以及其他有可能危及人身和财产安全的物品；
（四）擅自操作有警示标识的车辆按钮、开关装置，非紧急状态下动用紧急或者安全装置；
（五）在城市公共汽车客运场站及其出入口通道擅自停放非城市公共汽车客运车辆、堆放杂物或者摆摊设点等；
（六）违反规定进入公共汽车客运车辆专用道；
（七）擅自进入车辆调度中心、车辆基地或者其他明示禁入的区域；
（八）破坏、损毁城市公共汽车客运设施；
（九）在公交站点前后三十米内停放其他社会车辆；
（十）其他扰乱乘车秩序、妨害客运安全的行为。
禁止行为 · 「禁止下列扰乱乘车秩序、妨害城市公共汽车客运安全的行为：」
-/
def check_30f08d120002_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_30f08d120002_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_30f08d120002_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_30f08d120002_47, and_assoc]
example : (check_30f08d120002_47 false false false false false false false false false false, check_30f08d120002_47 false false false false false false false false false true, check_30f08d120002_47 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第五十一条　违反本条例规定，有下列行为之一的，由城市公共交通主管部门责令改正，并按照下列规定予以处罚：
（一）城市公共汽车客运经营者未按照规定对城市公共汽车客运设施进行定期维护或者及时抢修，造成严重后果的，处以五千元以上二万元以下罚款；
（二）擅自迁移、拆除、占用或者破坏、损毁城市公共汽车客运设施的，责令恢复原状或者赔偿损失，并处以一千元以上五千元以下罚款；
（三）利用站牌、候车亭、公交车辆等发布的广告覆盖站牌标识、车辆运营标识或者妨碍乘客观察进站车辆视线、车辆行驶安全视线的，可处以五百元以上二千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_30f08d120002_51 := inBand 500000 2000000
theorem rule_30f08d120002_51 (fen : Nat) :
    check_30f08d120002_51 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_30f08d120002_51 499999, check_30f08d120002_51 500000, check_30f08d120002_51 2000000, check_30f08d120002_51 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文
第五十三条　城市公共汽车客运经营者违反本条例规定，有下列行为之一的，由城市公共交通主管部门责令改正，并按照下列规定予以处罚：
（一）转让、出租或者变相转让、出租经营权的，没收违法所得，并处以一万元以上三万元以下罚款；
（二）未按照特许经营协议，擅自调整线路的，处以一万元以上三万元以下罚款；
（三）聘用不符合条件的人员担任驾驶员、乘务员的，处以五千元以上一万元以下罚款。
有前款所列情形之一，情节严重的，可以由城市公共交通主管部门报同级人民政府终止特许经营协议。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_30f08d120002_53 := inBand 500000 1000000
theorem rule_30f08d120002_53 (fen : Nat) :
    check_30f08d120002_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_30f08d120002_53 499999, check_30f08d120002_53 500000, check_30f08d120002_53 1000000, check_30f08d120002_53 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文
第二十三条　承租人有下列情形之一的，出租人有权终止租赁合同：
（一）违反本条例第二十二条规定的；
（二）擅自改变房屋租赁用途的；
（三）故意损坏公有房屋的；
（四）除特殊原因外，拖欠房租累计六个月以上的；
（五）无正当理由使公有住宅房屋连续空闲六个月以上的；
（六）利用承租的公有房屋进行违法活动的。
任一情形 · 「承租人有下列情形之一的，出租人有权终止租赁合同：」
-/
def check_412aa4014a8c_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_412aa4014a8c_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_412aa4014a8c_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_412aa4014a8c_23, and_assoc]
example : (check_412aa4014a8c_23 false false false false false false, check_412aa4014a8c_23 false false false false false true, check_412aa4014a8c_23 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文
第四十七条　承租人或者其他非产权人的使用人有下列行为之一的，产权人或出租人可以要求限期纠正、拆除、修复或赔偿损失，收回不正当收入，并可按标准租金的一倍以下或拆除、修复、赔偿费用的百分之五十以下收取违约金：
（一）违反本条例第二十二条规定的；
（二）擅自改变公有房屋租赁用途的；
（三）擅自改变公有房屋结构或移动、损坏、拆除公有房屋及公有房屋附属设施、设备的；
（四）在公有房屋用地范围内建造私房或其他违法建筑的；
（五）损坏公有房屋和损害产权人或出租人合法权益的其他行为。
任一情形 · 「承租人或者其他非产权人的使用人有下列行为之一的，产权人或出租人可以要求限期纠正、拆除、修复或赔偿损失，收回不正当收入，并可按标准租金的一倍以下或拆除、修复、赔偿费用的百分之五十以下收取违约金：」
-/
def check_412aa4014a8c_47 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_412aa4014a8c_47 (x1 x2 x3 x4 x5 : Bool) :
    check_412aa4014a8c_47 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_412aa4014a8c_47, and_assoc]
example : (check_412aa4014a8c_47 false false false false false, check_412aa4014a8c_47 false false false false true, check_412aa4014a8c_47 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第十条　居民申请养犬注册登记应当符合下列条件：
（一）养犬人具有完全民事行为能力；
（二）有固定住所且独户居住；
（三）已按规定对犬只进行免疫；
（四）所养犬只符合本条例第九条有关犬只数量、品种、标准的规定；
（五）法律、法规规定的其他条件。
全部条件 · 「居民申请养犬注册登记应当符合下列条件：」
-/
def check_09c82f26625d_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_09c82f26625d_10 (x1 x2 x3 x4 x5 : Bool) :
    check_09c82f26625d_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_09c82f26625d_10, and_assoc]
example : (check_09c82f26625d_10 true true true true true, check_09c82f26625d_10 true true true true false, check_09c82f26625d_10 false true true true true) =
    (true, false, false) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第十一条　居民养犬，应当携带犬只到所在地的区城市市容环境卫生行政主管部门或者其委托的城市街道办事处申请注册登记，填写养犬登记表，并提供下列材料：
（一）居民户口簿、身份证明；
（二）依法设立的动物防疫机构出具的免疫证明；
（三）犬只照片两张。
区城市市容环境卫生行政主管部门或者其委托的城市街道办事处对经审查符合条件的，予以注册登记，发给养犬证和犬只标识；因特殊情况不能当场办理的，应当自收到材料之日起七个工作日内，予以办理；不予登记的，应当给予书面答复，并说明理由。
工作日数余量 · 「自收到材料之日起七个工作日内」
-/
def check_09c82f26625d_11 := remaining .workday 7
theorem rule_09c82f26625d_11 (used : Nat) :
    (∃ r : Int, check_09c82f26625d_11 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_09c82f26625d_11 .workday 6, check_09c82f26625d_11 .workday 7, check_09c82f26625d_11 .workday 8, check_09c82f26625d_11 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第十五条　养犬人或者犬只发生变更的，应当自变更之日起三十日内到原注册登记地办理变更手续。
依法办理注册登记的犬只繁殖的新生幼犬，除用于本户老犬更新外，养犬人应当在三十日之内自行处理。
养犬人放弃所饲养犬只或者依法办理注册登记的犬只因自然生长致使体高或者体长超过规定标准的，养犬人应当妥善处理，并到原注册登记地办理注销登记。养犬人不得随意丢弃犬只。
犬只丢失或者死亡的，养犬人应当自丢失或者死亡之日起三十日内到原注册登记地办理注销登记。
日数余量 · 「自变更之日起三十日内」
-/
def check_09c82f26625d_15 := remaining .day 30
theorem rule_09c82f26625d_15 (used : Nat) :
    (∃ r : Int, check_09c82f26625d_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_09c82f26625d_15 .day 29, check_09c82f26625d_15 .day 30, check_09c82f26625d_15 .day 31, check_09c82f26625d_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第二十四条　养犬人未按规定办理养犬注册登记或者复检手续的，由城市管理行政执法部门责令限期办理注册登记或者复检，逾期仍未办理注册登记或者复检的，暂扣犬只，并可处以每只三千元罚款；在公共楼道、楼顶、绿地、地下室等公共区域饲养犬只的，由城市管理行政执法部门责令改正，处五百元以上二千元以下罚款，拒不改正的，没收犬只；饲养烈性犬、大型犬的，由城市管理行政执法部门责令改正，处五千元以上一万元以下罚款，拒不改正的，没收犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_09c82f26625d_24 := inBand 50000 200000
theorem rule_09c82f26625d_24 (fen : Nat) :
    check_09c82f26625d_24 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_09c82f26625d_24 49999, check_09c82f26625d_24 50000, check_09c82f26625d_24 200000, check_09c82f26625d_24 200001) =
    (false, true, true, false) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第二十六条　违反本条例第十四条规定的，由城市管理行政执法部门没收犬只和违法所得，并处以一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_09c82f26625d_26 := inBand 1000000 2000000
theorem rule_09c82f26625d_26 (fen : Nat) :
    check_09c82f26625d_26 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_09c82f26625d_26 999999, check_09c82f26625d_26 1000000, check_09c82f26625d_26 2000000, check_09c82f26625d_26 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文
第二十七条　违反本条例第十五条第一款、第二款、第三款或者第十八条除第四项以外的其他规定的，由城市管理行政执法部门责令改正，并处以二百元以上五百元以下罚款；情节严重的，没收其犬只，并可建议城市市容环境卫生行政主管部门注销养犬证。
养犬户违反本条例规定，被注销养犬证的，在三年内不予办理养犬登记。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_09c82f26625d_27 := inBand 20000 50000
theorem rule_09c82f26625d_27 (fen : Nat) :
    check_09c82f26625d_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_09c82f26625d_27 19999, check_09c82f26625d_27 20000, check_09c82f26625d_27 50000, check_09c82f26625d_27 50001) =
    (false, true, true, false) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第三十一条　禁止下列行为：
（一）偷盗、践踏、损毁树木花草；
（二）借用树木作为支撑物或者固定物、在树木上悬挂广告牌；
（三）在树旁和绿地内倾倒垃圾或者有害物质、堆放杂物、取土；
（四）在绿地内擅自设置广告、搭建建筑物、构筑物；
（五）擅自拆除绿篱、花坛、草坪；
（六）在绿地内擅自摆摊设点、停放车辆；
（七）在居住区以外的公园绿地内擅自设置经营性设施和项目；
（八）污染、损坏建筑小品及游艺、休息、浇灌、照明等设施；
（九）其他损坏园林绿化及其设施的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_69f5f8104f3f_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_69f5f8104f3f_31 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_69f5f8104f3f_31 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_69f5f8104f3f_31, and_assoc]
example : (check_69f5f8104f3f_31 false false false false false false false false false, check_69f5f8104f3f_31 false false false false false false false false true, check_69f5f8104f3f_31 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第四十四条　有下列行为之一的，由市、县（市）、上街区城市园林绿化行政主管部门责令停止侵害，并按下列规定处以罚款；造成损失的，应当承担赔偿责任：
（一）擅自占用绿地或改变绿地用途的，责令限期改正，并处以每平方米一千元以上五千元以下罚款；
（二）擅自拆除绿篱、花坛、草坪的，责令限期恢复，并处以每平方米五百元以上一千元以下罚款；
（三）临时占用绿地期满后，未按规定期限恢复绿地的，从逾期之日起，按每日每平方米五十元以上一百元以下处以罚款；
（四）擅自修剪行道树的，处以每株五百元以上一千元以下罚款；
（五）擅自砍伐、移植行道树和第三十六条规定的大树的，处以每株五千元以上二万元以下罚款；擅自砍伐、移植其他树木和损伤致死行道树的，处以每株一千元以上五千元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_69f5f8104f3f_44 := inBand 500000 2000000
theorem rule_69f5f8104f3f_44 (fen : Nat) :
    check_69f5f8104f3f_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_69f5f8104f3f_44 499999, check_69f5f8104f3f_44 500000, check_69f5f8104f3f_44 2000000, check_69f5f8104f3f_44 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第四十五条　新建、改建居住区、单位庭院建设工程项目违反本条例第十一条、第十二条第一款规定的，由市、县（市）、上街区城市园林绿化行政主管部门责令限期改正，并处以每平方米一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_69f5f8104f3f_45 := inBand 1000000 5000000
theorem rule_69f5f8104f3f_45 (fen : Nat) :
    check_69f5f8104f3f_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_69f5f8104f3f_45 999999, check_69f5f8104f3f_45 1000000, check_69f5f8104f3f_45 5000000, check_69f5f8104f3f_45 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第四十七条　有下列行为之一的，由市、县（市）、上街区城市园林绿化行政主管部门责令改正，并按下列规定处以罚款；造成损失的，应当承担赔偿责任：
（一）违反本条例第三十一条第一项、第二项、第三项、第六项、第八项、第九项规定之一的，可以处以每处五十元以上五百元以下罚款；
（二）违反本条例第三十一条第七项规定的，由市、县（市）、上街区城市园林绿化行政主管部门责令限期拆除，并处以每处一千元以上五千元以下罚款；
（三）违反本条例第三十条、第三十一条第四项规定的，处以五千元以上一万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_69f5f8104f3f_47 := inBand 5000 50000
theorem rule_69f5f8104f3f_47 (fen : Nat) :
    check_69f5f8104f3f_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_69f5f8104f3f_47 4999, check_69f5f8104f3f_47 5000, check_69f5f8104f3f_47 50000, check_69f5f8104f3f_47 50001) =
    (false, true, true, false) := by decide

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文
第四十八条　绿地养护责任单位因未履行养护责任或者养护不当造成绿地严重损害的，由市、县（市）、上街区城市园林绿化行政主管部门责令改正，并按损害绿地面积处以每平方米五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_69f5f8104f3f_48 := inBand 5000 10000
theorem rule_69f5f8104f3f_48 (fen : Nat) :
    check_69f5f8104f3f_48 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_69f5f8104f3f_48 4999, check_69f5f8104f3f_48 5000, check_69f5f8104f3f_48 10000, check_69f5f8104f3f_48 10001) =
    (false, true, true, false) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第二十九条　禁止下列影响公共场所环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、塑料袋、口香糖等废弃物；
（三）乱丢废电池等实行单独收集的特殊废弃物；
（四）乱倒垃圾、污水、粪便，乱扔动物尸体；
（五）在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；
（六）占用城市道路、公共场所冲洗车辆；
（七）向花坛、绿化带、窨井扫入、倾倒废弃物；
（八）其他影响公共场所环境卫生的行为。
禁止行为 · 「禁止下列影响公共场所环境卫生的行为：」
-/
def check_6c397e3ba8c3_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_6c397e3ba8c3_29 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_6c397e3ba8c3_29 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_6c397e3ba8c3_29, and_assoc]
example : (check_6c397e3ba8c3_29 false false false false false false false false, check_6c397e3ba8c3_29 false false false false false false false true, check_6c397e3ba8c3_29 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第四十八条　违反本条例规定，有下列行为之一的，责令限期改正；逾期不改正的，按照下列规定处罚：
（一）违反第十五条规定，在主要道路和重点地区公共场所上空新建架空管线设施的，处以五百元以上一千元以下罚款；未及时清除影响市容的废弃杆、管、箱、井等设施的，处以一千元以上五千元以下罚款；
（二）违反第十六条规定，擅自在城市道路和公共场地堆放物料的，处以一百元以上五百元以下罚款；擅自搭建临时建筑物、构筑物或者其他设施影响市容的，处以五百元以上三千元以下罚款；
（三）违反第十七条规定，未公布施工期限、未及时清理泥土、污物的，处以二百元以上二千元以下罚款；
（四）违反第十八条第一款、第二款、第三款，第二十二条第二款规定的，处以五十元以上五百元以下罚款；
（五）违反第十九条规定，未经批准临时占用城市道路及其他公共场所举办节日庆典、商业宣传、文化娱乐等活动的，处以五百元以上二千元以下罚款；
（六）违反第二十二条第一款、第二十四条第二款规定的，处以二十元以上五十元以下罚款；违反第二十九条第六项规定的，处以二百元以上二千元以下罚款；
（七）违反第三十二条规定，未按照规定存放回收物品或者运离回收站（点）的，处以五十元以上二百元以下罚款；
（八）违反第三十三条第一款、第二款规定，影响市容环境卫生的，处以五十元以上五百元以下罚款；严重影响市容环境卫生和周围居民正常生活的，责令拆除鸽舍；
（九）违反第三十九条规定，产生垃圾的单位和个人未按照规定缴纳生活垃圾处理费的，对单位可处以应交费用三倍以下且不超过三万元的罚款，对个人可处以应交费用三倍以下且不超过一千元的罚款；
（十）违反第四十二条、第四十五条第一款规定的，处以一百元以上五百元以下罚款；
（十一）违反第四十三条第三款规定的，处以三千元以上三万元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_6c397e3ba8c3_48 := inBand 50000 100000
theorem rule_6c397e3ba8c3_48 (fen : Nat) :
    check_6c397e3ba8c3_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_6c397e3ba8c3_48 49999, check_6c397e3ba8c3_48 50000, check_6c397e3ba8c3_48 100000, check_6c397e3ba8c3_48 100001) =
    (false, true, true, false) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第四十九条　违反本条例规定，有下列行为之一的，按照下列规定处罚：
（一）违反第十六条第二款规定，施工场地的临街面未按照规定设置不透视的围挡并保持整洁的，由城乡建设主管部门责令改正，处以一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（二）违反第二十九条第二项、第三项规定的，由市容和环境卫生行政主管部门责令改正，处以一百元以上一千元以下罚款；
（三）违反第三十七条第一款规定，未经核准擅自处置建筑垃圾的，由市容和环境卫生行政主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下罚款；
（四）违反第四十六条规定，擅自关闭、闲置、拆除生活垃圾处理设施、场所的，由市容和环境卫生行政主管部门责令改正，没收违法所得，并处以十万元以上一百万元以下罚款；对生活垃圾处理设施以外的其他环境卫生设施，处以三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，有下列行为之一的，按照下列规定处罚：」
-/
def check_6c397e3ba8c3_49 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_6c397e3ba8c3_49 (x1 x2 x3 x4 : Bool) :
    check_6c397e3ba8c3_49 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_6c397e3ba8c3_49, and_assoc]
example : (check_6c397e3ba8c3_49 false false false false, check_6c397e3ba8c3_49 false false false true, check_6c397e3ba8c3_49 true false false false) =
    (false, true, true) := by decide

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文
第五十条　违反本条例第二十一条规定，临街建（构）筑物不符合城市容貌标准的，责令限期改造或者拆除。逾期未改造或者未拆除的，依法强制拆除，并可处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_6c397e3ba8c3_50 := inBand 100000 300000
theorem rule_6c397e3ba8c3_50 (fen : Nat) :
    check_6c397e3ba8c3_50 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_6c397e3ba8c3_50 99999, check_6c397e3ba8c3_50 100000, check_6c397e3ba8c3_50 300000, check_6c397e3ba8c3_50 300001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第九条　有下列情形之一的，房地产不得转让：
（一）无合法房屋所有权证、国有土地使用证的；
（二）房屋所有权或土地使用权有争议的；
（三）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的；
（四）县级以上人民政府依法决定收回土地使用权的；
（五）共有房地产，未经其他共有人书面同意的；
（六）设定抵押的房地产未书面通知抵押权人的；
（七）依法公告拆迁范围内的房地产；
（八）法律、法规、规章规定禁止转让的其他房地产。
任一情形 · 「有下列情形之一的，房地产不得转让：」
-/
def check_1f60d6f30c91_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1f60d6f30c91_9 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1f60d6f30c91_9 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1f60d6f30c91_9, and_assoc]
example : (check_1f60d6f30c91_9 false false false false false false false false, check_1f60d6f30c91_9 false false false false false false false true, check_1f60d6f30c91_9 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第三十三条　有下列情形之一的，当事人可以以拍卖方式转让房地产：
（一）房地产权利人转让房地产；
（二）房地产抵押权人与抵押人协议以拍卖所得价款受偿的房地产；
（三）处理破产企业的房地产；
（四）司法机关、行政机关处理、变卖依法扣押、没收或采取诉讼保全措施的房地产；
（五）其他需要转让、处分的房地产。
任一情形 · 「有下列情形之一的，当事人可以以拍卖方式转让房地产：」
-/
def check_1f60d6f30c91_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_1f60d6f30c91_33 (x1 x2 x3 x4 x5 : Bool) :
    check_1f60d6f30c91_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_1f60d6f30c91_33, and_assoc]
example : (check_1f60d6f30c91_33 false false false false false, check_1f60d6f30c91_33 false false false false true, check_1f60d6f30c91_33 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第四十三条　违反本条例第十一条、第十八条第一款、第二十七条第三款规定未办理登记的，由房地产市场行政主管部门责令限期补办登记手续，补交税、费，可以并处一百元以上一千元以下罚款；逾期仍不登记的，处以五百元以上三千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_1f60d6f30c91_43 := inBand 10000 100000
theorem rule_1f60d6f30c91_43 (fen : Nat) :
    check_1f60d6f30c91_43 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_1f60d6f30c91_43 9999, check_1f60d6f30c91_43 10000, check_1f60d6f30c91_43 100000, check_1f60d6f30c91_43 100001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第四十四条　房地产开发企业在未解除商品房买卖合同前，将作为合同标的物的商品房再行销售给他人的，由房地产市场行政主管部门给予警告，责令限期改正，并处以二万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上三万元以下罚款」
-/
def check_1f60d6f30c91_44 := inBand 2000000 3000000
theorem rule_1f60d6f30c91_44 (fen : Nat) :
    check_1f60d6f30c91_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 1000000 :=
  offset_iff 2000000 3000000 fen (by decide)
example : (check_1f60d6f30c91_44 1999999, check_1f60d6f30c91_44 2000000, check_1f60d6f30c91_44 3000000, check_1f60d6f30c91_44 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文
第四十六条　违反本条例规定未办理商品房预售许可证预售房屋的，由房地产市场行政主管部门责令停止预售，处以已收取预售款百分之一的罚款。
伪造、涂改商品房预售许可证的，由房地产市场行政主管部门处以五千元以上二万元以下罚款；已经预售房屋的，由房地产市场行政主管部门责令停止预售，并处以已收取预售款百分之一的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1f60d6f30c91_46 := inBand 500000 2000000
theorem rule_1f60d6f30c91_46 (fen : Nat) :
    check_1f60d6f30c91_46 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1f60d6f30c91_46 499999, check_1f60d6f30c91_46 500000, check_1f60d6f30c91_46 2000000, check_1f60d6f30c91_46 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第三十三条　实行房地产开发项目手册备案制度。
房地产开发企业应当在取得开发项目之日起五日内，到房地产行政主管部门领取开发项目手册。房地产开发企业应当将项目建设过程中的主要事项如实记录在开发项目手册中，并定期送房地产行政主管部门备案。
日数余量 · 「五日内」
-/
def check_5ff23682b654_33 := remaining .day 5
theorem rule_5ff23682b654_33 (used : Nat) :
    (∃ r : Int, check_5ff23682b654_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_5ff23682b654_33 .day 4, check_5ff23682b654_33 .day 5, check_5ff23682b654_33 .day 6, check_5ff23682b654_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第三十六条　违反本条例第八条规定，未取得资质等级证书或者超越资质等级从事房地产开发的，由市、县（市）、上街区房地产行政主管部门责令限期改正，处以五万元以上十万元以下罚款；逾期不改正的，由工商行政管理部门吊销营业执照。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_5ff23682b654_36 := inBand 5000000 10000000
theorem rule_5ff23682b654_36 (fen : Nat) :
    check_5ff23682b654_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_5ff23682b654_36 4999999, check_5ff23682b654_36 5000000, check_5ff23682b654_36 10000000, check_5ff23682b654_36 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第四十一条　违反本条例第二十五条第一款规定，未向买受人提供质量保证书和使用说明书的，由市、县（市）、上街区房地产行政主管部门责令限期改正；逾期不改正的，可处以一千元以上五千元以下罚款；情节严重的，由原发证机关降低其资质等级或吊销其资质证书。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5ff23682b654_41 := inBand 100000 500000
theorem rule_5ff23682b654_41 (fen : Nat) :
    check_5ff23682b654_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5ff23682b654_41 99999, check_5ff23682b654_41 100000, check_5ff23682b654_41 500000, check_5ff23682b654_41 500001) =
    (false, true, true, false) := by decide

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文
第四十二条　违反本条例第二十九条第一款规定，擅自销售或代售保障性住房的，由市、县（市）、上街区房地产行政主管部门没收违法所得，并处五万元以上二十万元以下罚款；情节严重的，由原发证机关吊销其营业执照和资质证书。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_5ff23682b654_42 := inBand 5000000 20000000
theorem rule_5ff23682b654_42 (fen : Nat) :
    check_5ff23682b654_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_5ff23682b654_42 4999999, check_5ff23682b654_42 5000000, check_5ff23682b654_42 20000000, check_5ff23682b654_42 20000001) =
    (false, true, true, false) := by decide

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文
第三十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_acfc08276f16_39 := reached 20240301
theorem rule_acfc08276f16_39 (d : Nat) (h : check_acfc08276f16_39 d) (later : Nat) (le : d ≤ later) :
    check_acfc08276f16_39 later := reached_later h le
example : ¬ check_acfc08276f16_39 20240229 ∧ check_acfc08276f16_39 20240301 := by
  unfold check_acfc08276f16_39 reached
  decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文
第三十七条　违反本条例规定，有下列行为之一的，由市公安机关交通管理部门责令改正，并按下列规定进行处罚：
（一）专门用于接送幼儿园儿童及中小学生的客车，未按规定喷涂核载人数和校车字样的，处以五百元罚款；
（二）专门用于接送幼儿园儿童及中小学生的客车，驾驶人不具有三年以上安全驾驶经历的，处以三百元罚款；
（三）未按规定悬挂机动车号牌，或者故意倒置、折叠、重叠、遮挡、涂改、污损和有其他影响号牌识别的行为的，处以二百元罚款；
（四）驾驶残疾人机动轮椅车非法从事营运的，处以二百元罚款；驾驶人拒绝接受罚款处罚的，可以扣留其车辆；
（五）驾驶机动车违反交通信号灯指示的，处以二百元罚款；
（六）驾驶机动车在道路上竞逐或故意围堵正常行驶的车辆的，处以二千元罚款，可以并处吊销机动车驾驶证；
（七）机动车驾驶人未按规定使用安全带的，处以五十元罚款；
（八）擅自设置、移动、占用、损毁、涂改交通标志、交通标线、交通信号灯的，责令恢复原状或赔偿损失，并处以二百元以上五百元以下罚款；造成危害后果的，处以五百元以上二千元以下罚款；
（九）伪造、变造、买卖、转借、转让或者使用伪造、变造、转借、转让、作废的由市公安机关交通管理部门核发的通行证件的，收缴证件，并处以五百元罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市公安机关交通管理部门责令改正，并按下列规定进行处罚：」
-/
def check_aa2dbb1b1725_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_aa2dbb1b1725_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_aa2dbb1b1725_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_aa2dbb1b1725_37, and_assoc]
example : (check_aa2dbb1b1725_37 false false false false false false false false false, check_aa2dbb1b1725_37 false false false false false false false false true, check_aa2dbb1b1725_37 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文
第三十八条　违反本条例第二十二条第三款规定，电动自行车驾驶人和乘坐人员不佩戴安全头盔的，责令改正；拒不改正的，可以处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_aa2dbb1b1725_38 := inBand 2000 5000
theorem rule_aa2dbb1b1725_38 (fen : Nat) :
    check_aa2dbb1b1725_38 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_aa2dbb1b1725_38 1999, check_aa2dbb1b1725_38 2000, check_aa2dbb1b1725_38 5000, check_aa2dbb1b1725_38 5001) =
    (false, true, true, false) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文
第五十三条　违反本条例规定，有下列行为之一的，由生态环境主管部门按照下列规定予以处罚：
（一）违反本条例第二十七条第二款规定，在禁燃区内新建、扩建燃用高污染燃料设施的，没收燃用高污染燃料的设施并组织拆除，处二万元以上二十万元以下罚款；
（二）违反本条例第三十四条规定的，责令限期改正，处五千元以上三万元以下罚款；
（三）违反本条例第四十四条规定，未采取措施防治扬尘污染的，责令限期改正，处二万元以上二十万元以下罚款；逾期未改正的，责令停产整治；
（四）违反本条例第四十六条规定的，责令限期改正，处一万元以上十万元以下罚款；逾期不改正的，责令停工整治或者停业整治；
（五）违反本条例第四十八条第一款规定的，责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
任一情形 · 「违反本条例规定，有下列行为之一的，由生态环境主管部门按照下列规定予以处罚：」
-/
def check_9879d3c21ec6_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9879d3c21ec6_53 (x1 x2 x3 x4 x5 : Bool) :
    check_9879d3c21ec6_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9879d3c21ec6_53, and_assoc]
example : (check_9879d3c21ec6_53 false false false false false, check_9879d3c21ec6_53 false false false false true, check_9879d3c21ec6_53 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文
第五十五条　违反本条例规定，有下列行为之一的，按照下列规定处罚：
（一）违反本条例第二十七条第二款规定，在高污染燃料禁燃区内销售高污染燃料的，由市场监管部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上五倍以下罚款；在禁燃区内未停止燃用高污染燃料的，由生态环境主管部门没收燃用高污染燃料的设施并组织拆除，处二万元以上二十万元以下罚款；
（二）违反本条例第二十八条规定的，由生态环境主管部门责令限期改正，逾期不改正的，处一万元以上十万元以下罚款；
（三）违反本条例第四十条第一款规定，堆存、装卸作业单位或者个人未采取扬尘污染防治措施的，由市容和环境卫生行政主管部门、生态环境主管部门、城乡建设行政主管部门按照各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治；
（四）违反本条例第四十七条第一款规定，未采取防范措施储存、运输、装卸有毒有害气体的，由安全生产监督、公安、交通运输行政主管部门按照法定职责责令停止违法行为，限期改正，处二万元以上五万元以下罚款；
（五）违反本条例第四十九条第一款规定的，由县（市）、区人民政府确定的监督管理部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款；违反本条例第四十九条第二款规定的，由市、县（市）、区人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下罚款；
（六）违反本条例第五十条第一款规定的，由市容和环境卫生行政主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下罚款；拒不改正的，处五千元以上二万元以下罚款；
（七）违反本条例第五十一条第二款规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由生态环境主管部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
前款规定的行政处罚，在实行相对集中行政处罚的行政区域，由城市管理行政执法机关行使处罚权。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_9879d3c21ec6_55 := inBand 2000000 20000000
theorem rule_9879d3c21ec6_55 (fen : Nat) :
    check_9879d3c21ec6_55 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_9879d3c21ec6_55 1999999, check_9879d3c21ec6_55 2000000, check_9879d3c21ec6_55 20000000, check_9879d3c21ec6_55 20000001) =
    (false, true, true, false) := by decide

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文
第二十三条　本办法自2022年10月1日起施行。
施行日 · 「本办法自2022年10月1日起施行。」
-/
def check_b447e5185fd3_23 := reached 20221001
theorem rule_b447e5185fd3_23 (d : Nat) (h : check_b447e5185fd3_23 d) (later : Nat) (le : d ≤ later) :
    check_b447e5185fd3_23 later := reached_later h le
example : ¬ check_b447e5185fd3_23 20220930 ∧ check_b447e5185fd3_23 20221001 := by
  unfold check_b447e5185fd3_23 reached
  decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第八条　客运出租汽车企业、个体经营者（以下简称客运出租汽车经营者）取得客运出租汽车经营权后，应当向客运出租汽车管理机构申请办理出租汽车经营资格证。
单位自用客运汽车兼营客运出租汽车业务应当申请办理出租汽车经营资格证。
客运出租汽车管理机构应当在收到申请之日起二十日内作出审核决定。符合条件的，发给出租汽车经营资格证，不符合条件的，予以书面答复。
客运出租汽车经营者取得出租汽车经营资格证后，应到市场监督管理、税务等有关部门办理手续。
日数余量 · 「二十日内」
-/
def check_ab3eb89e0c19_8 := remaining .day 20
theorem rule_ab3eb89e0c19_8 (used : Nat) :
    (∃ r : Int, check_ab3eb89e0c19_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_ab3eb89e0c19_8 .day 19, check_ab3eb89e0c19_8 .day 20, check_ab3eb89e0c19_8 .day 21, check_ab3eb89e0c19_8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第九条　客运出租汽车企业应当具备下列条件：
（一）具备企业法人资格且注册资本达到规定标准；
（二）有符合规定的营运车辆及其配套设施、设备、标志；
（三）有符合规定的固定的停车场所；
（四）有良好的银行资信、财务状况及相应的偿债能力；
（五）有与经营业务相适应的并经培训考核合格的驾驶员，有与经营业务相适应的技术、财务和经营管理人员；
（六）法律、法规、规章规定的其他条件。
全部条件 · 「客运出租汽车企业应当具备下列条件：」
-/
def check_ab3eb89e0c19_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_ab3eb89e0c19_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ab3eb89e0c19_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_ab3eb89e0c19_9, and_assoc]
example : (check_ab3eb89e0c19_9 true true true true true true, check_ab3eb89e0c19_9 true true true true true false, check_ab3eb89e0c19_9 false true true true true true) =
    (true, false, false) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第十条　客运出租汽车个体经营者应当符合下列条件：
（一）经营方式符合有关规定；
（二）有符合规定的营运车辆及其配套设施、设备、标志；
（三）有符合规定的经营场所；
（四）有符合规定的资金、能够独立承担民事责任；
（五）法律、法规、规章规定的其他条件。
全部条件 · 「客运出租汽车个体经营者应当符合下列条件：」
-/
def check_ab3eb89e0c19_10 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ab3eb89e0c19_10 (x1 x2 x3 x4 x5 : Bool) :
    check_ab3eb89e0c19_10 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ab3eb89e0c19_10, and_assoc]
example : (check_ab3eb89e0c19_10 true true true true true, check_ab3eb89e0c19_10 true true true true false, check_ab3eb89e0c19_10 false true true true true) =
    (true, false, false) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第二十五条　客运出租汽车驾驶员有下列行为之一，属拒载乘客行为：
（一）开启空车标志灯后，遇有乘客在停车站点要求乘车而拒绝载客的；
（二）在停车场、站开启空车标志灯而不服从调配的；
（三）在客运集散点或者可停车路段，开启空车标志灯，而拒绝载客的；
（四）载客营运途中，无正当理由中途要求乘客下车的。
任一情形 · 「客运出租汽车驾驶员有下列行为之一，属拒载乘客行为：」
-/
def check_ab3eb89e0c19_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ab3eb89e0c19_25 (x1 x2 x3 x4 : Bool) :
    check_ab3eb89e0c19_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ab3eb89e0c19_25, and_assoc]
example : (check_ab3eb89e0c19_25 false false false false, check_ab3eb89e0c19_25 false false false true, check_ab3eb89e0c19_25 true false false false) =
    (false, true, true) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第三十五条　乘客应当文明乘车，并按里程计价器显示数额支付乘车费用，有下列情形之一的，乘客可拒绝支付乘车费用：
（一）乘坐的车辆无里程计价器或不按规定使用里程计价器计费的；
（二）在起步费里程内车辆发生故障无法完成运送服务的；
（三）不开具客运票据或开具不符合规定票据的。
任一情形 · 「乘客应当文明乘车，并按里程计价器显示数额支付乘车费用，有下列情形之一的，乘客可拒绝支付乘车费用：」
-/
def check_ab3eb89e0c19_35 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ab3eb89e0c19_35 (x1 x2 x3 : Bool) :
    check_ab3eb89e0c19_35 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ab3eb89e0c19_35, and_assoc]
example : (check_ab3eb89e0c19_35 false false false, check_ab3eb89e0c19_35 false false true, check_ab3eb89e0c19_35 true false false) =
    (false, true, true) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第四十二条　违反本条例规定，有下列行为之一的，按下列规定处罚：
（一）无客运出租汽车经营资格证或者车辆运营证以及套用他人出租汽车牌照或者同意他人套用自有出租汽车牌照从事客运出租汽车经营或营运的，没收违法所得，并处以五千元以上三万元以下的罚款；
（二）涂改、转借出租汽车经营资格证或车辆运营证的，没收违法所得，处以二千元罚款；
（三）伪造出租汽车经营资格证或车辆运营证的，没收违法所得，处以五千元罚款；构成犯罪的，依法追究刑事责任。
任一情形 · 「违反本条例规定，有下列行为之一的，按下列规定处罚：」
-/
def check_ab3eb89e0c19_42 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ab3eb89e0c19_42 (x1 x2 x3 : Bool) :
    check_ab3eb89e0c19_42 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ab3eb89e0c19_42, and_assoc]
example : (check_ab3eb89e0c19_42 false false false, check_ab3eb89e0c19_42 false false true, check_ab3eb89e0c19_42 true false false) =
    (false, true, true) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第四十三条　客运出租汽车驾驶员有下列行为之一的，按下列规定处罚：
（一）违反本条例规定拒载乘客的，处以三百元罚款；
（二）客运出租汽车不符合本条例第十八条第一至十项规定之一的，责令限期改正，逾期不改正的，处以五十元罚款；
（三）超过里程计价器显示的数额收费或以多收费为目的绕道行驶的，责令退还多收费用，处以多收费用二十倍罚款；
（四）未使用里程计价器或未正确使用里程计价器的，处以一千元以上二千元以下罚款；
（五）车牌号码污损或不全不停止营运的，处以五十元罚款；
（六）将客运出租汽车转借营运的，处以五百元罚款；
（七）市区以外的客运出租汽车从事起点和终点同在本市市区内的收费载客经营活动的，处以二千元以上五千元以下罚款；
（八）违反本条例第三十三条的，给予警告，责令改正；情节严重的，可以处五百元以下罚款。
有前款所列行为之一，罚款规定在五十元以上的，在作出行政处罚决定之前，可以暂扣车辆运营证，并出具暂扣凭证。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_ab3eb89e0c19_43 := inBand 100000 200000
theorem rule_ab3eb89e0c19_43 (fen : Nat) :
    check_ab3eb89e0c19_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_ab3eb89e0c19_43 99999, check_ab3eb89e0c19_43 100000, check_ab3eb89e0c19_43 200000, check_ab3eb89e0c19_43 200001) =
    (false, true, true, false) := by decide

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文
第四十五条　客运出租汽车经营者有下列行为之一的，可处以一千元以上三千元以下罚款：
（一）未按规定办理出租汽车经营资格证、车辆运营证的注销、变更手续的；
（二）未按本条例第十八条规定接受定期检查的。
任一情形 · 「客运出租汽车经营者有下列行为之一的，可处以一千元以上三千元以下罚款：」
-/
def check_ab3eb89e0c19_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_ab3eb89e0c19_45 (x1 x2 : Bool) :
    check_ab3eb89e0c19_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_ab3eb89e0c19_45]
example : (check_ab3eb89e0c19_45 false false, check_ab3eb89e0c19_45 false true, check_ab3eb89e0c19_45 true false) =
    (false, true, true) := by decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文
第二十条　在嵩山历史建筑保护范围内，禁止下列妨碍文物安全的行为：
（一）破坏防火、防盗、防自然损坏的设施；
（二）堵塞、侵占排水通道；
（三）在设有禁止烟火标志的区域内吸烟、烧纸、焚香；
（四）燃放烟花爆竹；
（五）野炊，焚烧树叶、秸秆、荒草、垃圾等；
（六）存储煤气、液化石油气等易燃易爆物品；
（七）违规安装照明及其他电器设备；
（八）堵塞、侵占消防通道；
（九）妨碍文物安全的其他行为。
禁止行为 · 「在嵩山历史建筑保护范围内，禁止下列妨碍文物安全的行为：」
-/
def check_77057484193a_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_77057484193a_20 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_77057484193a_20 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_77057484193a_20, and_assoc]
example : (check_77057484193a_20 false false false false false false false false false, check_77057484193a_20 false false false false false false false false true, check_77057484193a_20 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文
第二十一条　在嵩山历史建筑保护范围和建设控制地带内，禁止下列损毁、破坏文物及其保护设施或环境的行为：
（一）违禁攀爬文物及其保护设施；
（二）在文物及其保护设施上刻划、涂抹、张贴；
（三）随地吐痰、便溺、乱扔杂物；
（四）乱倒垃圾、排放污水；
（五）设置户外广告；
（六）擅自凿井取水；
（七）修建坟墓；
（八）擅自砍伐树木，破坏植被；
（九）其他损毁、破坏文物及其保护设施或环境的行为。
禁止行为 · 「在嵩山历史建筑保护范围和建设控制地带内，禁止下列损毁、破坏文物及其保护设施或环境的行为：」
-/
def check_77057484193a_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_77057484193a_21 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_77057484193a_21 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_77057484193a_21, and_assoc]
example : (check_77057484193a_21 false false false false false false false false false, check_77057484193a_21 false false false false false false false false true, check_77057484193a_21 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文
第二十八条　违反本条例第二十条规定的，由登封市文物行政部门责令改正，并按照下列规定予以处罚：
（一）有第一项、第二项行为的，责令限期恢复原状或赔偿损失，并处以五十元以上二百元以下罚款；
（二）有第三项行为的，处以二十元以上五十元以下罚款；
（三）有第五项中的野炊行为的，处以五百元以上五千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_77057484193a_28 := inBand 5000 20000
theorem rule_77057484193a_28 (fen : Nat) :
    check_77057484193a_28 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_77057484193a_28 4999, check_77057484193a_28 5000, check_77057484193a_28 20000, check_77057484193a_28 20001) =
    (false, true, true, false) := by decide

/- 《郑州市嵩山历史建筑群保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c43e993f03ab
原文
第二十九条　违反本条例第二十一条规定的，由登封市文物行政部门按下列规定予以处罚：
（一）有第一项、第二项行为的，未造成严重后果的，给予警告，可以并处一百元以上二百元以下罚款；
（二）有第三项行为的，处以警告并责令当场清理，拒不清理的，处以五十元罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_77057484193a_29 := inBand 10000 20000
theorem rule_77057484193a_29 (fen : Nat) :
    check_77057484193a_29 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_77057484193a_29 9999, check_77057484193a_29 10000, check_77057484193a_29 20000, check_77057484193a_29 20001) =
    (false, true, true, false) := by decide

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文
第三十条　禁止下列损坏绿化植物和设施的行为：
（一）折采树枝、花果、剥刮树皮、攀爬树木；
（二）放纵畜禽啃咬树木、花草；
（三）踏踩明示禁止入内的草坪；
（四）损坏草坪、绿篱、花坛、围栏；
（五）在绿地上淋石灰、熬沥青；
（六）污染、损坏建筑小品及其他园林绿地设施；
（七）其他损害绿化植物和设施的行为。
禁止行为 · 「禁止下列损坏绿化植物和设施的行为：」
-/
def check_2e5743afd033_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2e5743afd033_30 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2e5743afd033_30 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2e5743afd033_30, and_assoc]
example : (check_2e5743afd033_30 false false false false false false false, check_2e5743afd033_30 false false false false false false true, check_2e5743afd033_30 true false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文
第三十四条　在滨河公园内禁止下列行为：
（一）倾倒垃圾、随地吐痰、随地便溺、乱扔瓜果皮核、烟蒂等废弃物；
（二）焚烧落叶枯草及其他废弃物；
（三）在园林绿化设施、公共设施上乱贴、乱画、乱刻、乱挂；
（四）擅自堆放物料、搭建临时性建（构）筑物及其他设施。
禁止行为 · 「在滨河公园内禁止下列行为：」
-/
def check_2e5743afd033_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2e5743afd033_34 (x1 x2 x3 x4 : Bool) :
    check_2e5743afd033_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2e5743afd033_34, and_assoc]
example : (check_2e5743afd033_34 false false false false, check_2e5743afd033_34 false false false true, check_2e5743afd033_34 true false false false) =
    (false, true, true) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文
第十八条　每年十一月中旬至第二年三月中旬和法定节日、全市性重大活动的前十五日、后五日内，不准掘动道路。
日数余量 · 「五日内」
-/
def check_dacd27a390c5_18 := remaining .day 5
theorem rule_dacd27a390c5_18 (used : Nat) :
    (∃ r : Int, check_dacd27a390c5_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_dacd27a390c5_18 .day 4, check_dacd27a390c5_18 .day 5, check_dacd27a390c5_18 .day 6, check_dacd27a390c5_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文
第二十六条　在城市排水设施及依照国家有关规定确定的保护范围内禁止下列行为：
（一）破坏、堵塞或者擅自移动、占压排水设施；
（二）排放腐蚀性物质、剧毒物质、易燃、易爆性物质和有害气体；
（三）倾倒垃圾、粪便、废渣、施工废料和排放灰浆及其他杂物；
（四）种植农作物或者挖坑取土；
（五）修建影响排水设施功能发挥和安全的建筑物、构筑物。
禁止行为 · 「在城市排水设施及依照国家有关规定确定的保护范围内禁止下列行为：」
-/
def check_dacd27a390c5_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_dacd27a390c5_26 (x1 x2 x3 x4 x5 : Bool) :
    check_dacd27a390c5_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_dacd27a390c5_26, and_assoc]
example : (check_dacd27a390c5_26 false false false false false, check_dacd27a390c5_26 false false false false true, check_dacd27a390c5_26 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第九条　建设工程有下列情形之一的，可以直接发包：
（一）非国有资金投资工程按照国家、省有关规定可以直接发包的；
（二）建筑企业自建自用的工程，且该企业资质等级符合工程要求的；
（三）在建工程依法追加的附属小型工程或者主体加层工程，由其他人承担将影响施工或者功能配套要求，且原承包单位具有相应资质等级的；
（四）已通过招标方式选定的特许经营项目投资人依法能够自行建设的；
（五）停建或者缓建后恢复施工，发包单位发生变更但承包单位未发生变更的；
（六）法律、法规规定的其他情形。
任一情形 · 「建设工程有下列情形之一的，可以直接发包：」
-/
def check_3cff60a6dfe5_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3cff60a6dfe5_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3cff60a6dfe5_9 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3cff60a6dfe5_9, and_assoc]
example : (check_3cff60a6dfe5_9 false false false false false false, check_3cff60a6dfe5_9 false false false false false true, check_3cff60a6dfe5_9 true false false false false false) =
    (false, true, true) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第十一条　禁止下列发包行为：
（一）建设单位将工程合同范围内的单位工程或者分部分项工程另行发包；
（二）建设单位要求承包单位选择其指定分包单位；
（三）法律、法规禁止的其他发包行为。
禁止行为 · 「禁止下列发包行为：」
-/
def check_3cff60a6dfe5_11 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3cff60a6dfe5_11 (x1 x2 x3 : Bool) :
    check_3cff60a6dfe5_11 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3cff60a6dfe5_11, and_assoc]
example : (check_3cff60a6dfe5_11 false false false, check_3cff60a6dfe5_11 false false true, check_3cff60a6dfe5_11 true false false) =
    (false, true, true) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第十二条　禁止承包单位有下列行为：
（一）将建设工程主体的勘察、设计分包给其他单位，或者未经发包单位书面同意，将建设工程非主体部分的勘察、设计分包给其他单位；
（二）将专业工程中非劳务作业部分再分包；
（三）将全部工程转给其他单位或者个人，或者以合作、联营等形式变相将其承包的全部工程转给其他单位或者个人；
（四）将全部工程肢解以后，以分包的名义转给其他单位或者个人；
（五）将建设工程的主要建筑材料、周转材料和大中型施工机械设备交由施工劳务单位采购或者租赁，并与其进行相关费用结算；
（六）未在施工现场设立项目管理机构或者未派驻项目负责人、技术负责人、质量管理负责人、安全管理负责人等主要管理人员，不履行管理义务；
（七）法律、法规禁止的其他行为。
禁止行为 · 「禁止承包单位有下列行为：」
-/
def check_3cff60a6dfe5_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_3cff60a6dfe5_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_3cff60a6dfe5_12 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_3cff60a6dfe5_12, and_assoc]
example : (check_3cff60a6dfe5_12 false false false false false false false, check_3cff60a6dfe5_12 false false false false false false true, check_3cff60a6dfe5_12 true false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第三十一条　有下列情形之一的，由城乡建设行政主管部门或者其他有关部门记入企业信用档案，并予以公示：
（一）发包单位无正当理由不按照合同约定支付工程进度款或者不进行工程竣工结算，造成用人（工）单位无力支付劳动者报酬的；
（二）用人（工）单位拒不支付劳动报酬，或者欠薪时间超过双方约定期限或者法律规定期限的；
（三）用人（工）单位拒不提供或者提供虚假的职工名册、工资支付记录、考勤记录、工资发放公示等与劳动报酬相关材料的；
（四）建设单位和施工总承包单位未按照规定缴纳工资保证金的。
任一情形 · 「有下列情形之一的，由城乡建设行政主管部门或者其他有关部门记入企业信用档案，并予以公示：」
-/
def check_3cff60a6dfe5_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3cff60a6dfe5_31 (x1 x2 x3 x4 : Bool) :
    check_3cff60a6dfe5_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3cff60a6dfe5_31, and_assoc]
example : (check_3cff60a6dfe5_31 false false false false, check_3cff60a6dfe5_31 false false false true, check_3cff60a6dfe5_31 true false false false) =
    (false, true, true) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第四十条　违反本条例第十一条第（一）项规定的，由城乡建设行政主管部门责令限期改正，处工程合同价款百分之零点五以上百分之一以下罚款；违反本条例第十一条第（二）项规定的，由城乡建设行政主管部门责令限期改正，处十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_3cff60a6dfe5_40 := inBand 10000000 20000000
theorem rule_3cff60a6dfe5_40 (fen : Nat) :
    check_3cff60a6dfe5_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_3cff60a6dfe5_40 9999999, check_3cff60a6dfe5_40 10000000, check_3cff60a6dfe5_40 20000000, check_3cff60a6dfe5_40 20000001) =
    (false, true, true, false) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第四十二条　违反本条例第十六条规定，监理单位未向城乡建设行政主管部门报告的，由城乡建设行政主管部门责令改正，给予警告，并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3cff60a6dfe5_42 := inBand 1000000 3000000
theorem rule_3cff60a6dfe5_42 (fen : Nat) :
    check_3cff60a6dfe5_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3cff60a6dfe5_42 999999, check_3cff60a6dfe5_42 1000000, check_3cff60a6dfe5_42 3000000, check_3cff60a6dfe5_42 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第四十三条　违反本条例第二十一条规定的，由城乡建设行政主管部门按照下列规定处罚：
（一）违反第一款规定，建设单位未依法委托检测机构的，责令改正，处一万元以上三万元以下罚款；
（二）违反第二款规定，施工、建设和监理单位未履行相应义务的，责令改正，处十万元以上二十万元以下罚款；
（三）违反第三款规定，篡改或者伪造检测报告的，处十万元以上二十万元以下罚款。
前款第（二）项、第（三）项行为情节严重的，建议发证机关责令停业整顿、降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_3cff60a6dfe5_43 := inBand 1000000 3000000
theorem rule_3cff60a6dfe5_43 (fen : Nat) :
    check_3cff60a6dfe5_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_3cff60a6dfe5_43 999999, check_3cff60a6dfe5_43 1000000, check_3cff60a6dfe5_43 3000000, check_3cff60a6dfe5_43 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文
第四十六条　有下列情形之一，造成工程质量事故、安全事故或者不良社会影响的，由行为人承担相应责任：
（一）建设工程相关单位或者个人阻碍城乡建设行政主管部门和其他相关部门执法的；
（二）建设工程相关单位或者个人弄虚作假，经监管部门查处拒不改正的；
（三）停工期间，建设工程相关单位未尽管理维护责任的。
任一情形 · 「有下列情形之一，造成工程质量事故、安全事故或者不良社会影响的，由行为人承担相应责任：」
-/
def check_3cff60a6dfe5_46 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3cff60a6dfe5_46 (x1 x2 x3 : Bool) :
    check_3cff60a6dfe5_46 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3cff60a6dfe5_46, and_assoc]
example : (check_3cff60a6dfe5_46 false false false, check_3cff60a6dfe5_46 false false true, check_3cff60a6dfe5_46 true false false) =
    (false, true, true) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第十四条　出租建筑起重机械、整体提升脚手架、模板等自升式架设设施和盾构机械的单位，应当保证出租的产品符合行业规范和要求，在签订租赁协议时，应当出具真实有效的产品合格证明、检测合格证明。
有下列情形之一的建筑起重机械，不得出租、使用：
（一）国家明令淘汰或者禁止使用的；
（二）超过安全技术标准或者制造厂家规定的使用年限的；
（三）经检验达不到安全技术标准规定的；
（四）没有完整安全技术档案的；
（五）没有齐全有效的安全保护及报警装置的。
任一情形 · 「有下列情形之一的建筑起重机械，不得出租、使用：」
-/
def check_679eae8673c3_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_679eae8673c3_14 (x1 x2 x3 x4 x5 : Bool) :
    check_679eae8673c3_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_679eae8673c3_14, and_assoc]
example : (check_679eae8673c3_14 false false false false false, check_679eae8673c3_14 false false false false true, check_679eae8673c3_14 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第四十二条　建设单位违反本条例第十条第三、四项规定的，由城乡建设行政主管部门责令改正，可处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_679eae8673c3_42 := inBand 1000000 3000000
theorem rule_679eae8673c3_42 (fen : Nat) :
    check_679eae8673c3_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_679eae8673c3_42 999999, check_679eae8673c3_42 1000000, check_679eae8673c3_42 3000000, check_679eae8673c3_42 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第四十三条　出租单位违反本条例规定，有下列行为之一的，由城乡建设行政主管部门按照下列规定予以处罚：
（一）违反本条例第十四条第二款第二项、第三项规定的，责令停止使用、限期改正，处以五万元以上十万元以下罚款；
（二）违反本条例第十四条第二款第四项规定的，责令改正，处以五千元以上一万元以下罚款。
任一情形 · 「出租单位违反本条例规定，有下列行为之一的，由城乡建设行政主管部门按照下列规定予以处罚：」
-/
def check_679eae8673c3_43 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_679eae8673c3_43 (x1 x2 : Bool) :
    check_679eae8673c3_43 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_679eae8673c3_43]
example : (check_679eae8673c3_43 false false, check_679eae8673c3_43 false true, check_679eae8673c3_43 true false) =
    (false, true, true) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第四十四条　施工企业违反本条例规定，有下列行为之一的，由城乡建设行政主管部门按照下列规定予以处罚：
（一）违反本条例第十七条规定，未办理变更手续的，责令改正，可处以五千元以上一万元以下罚款；
（二）违反本条例第二十九条第二项规定的，责令改正，予以警告；
（三）违反本条例第二十九条第六项规定的，责令限期改正，处以五万元以上十万元以下罚款；
（四）违反本条例第三十条第二款、第三十二条规定的，责令限期改正，处以五千元以上三万元以下罚款。
施工企业违反本条第一款规定的，城乡建设行政主管部门可以责令停止施工。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_679eae8673c3_44 := inBand 500000 1000000
theorem rule_679eae8673c3_44 (fen : Nat) :
    check_679eae8673c3_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_679eae8673c3_44 499999, check_679eae8673c3_44 500000, check_679eae8673c3_44 1000000, check_679eae8673c3_44 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第四十五条　监理单位违反本条例第二十二条、第二十三条第二款规定的，由城乡建设行政主管部门责令限期改正，处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_679eae8673c3_45 := inBand 500000 3000000
theorem rule_679eae8673c3_45 (fen : Nat) :
    check_679eae8673c3_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_679eae8673c3_45 499999, check_679eae8673c3_45 500000, check_679eae8673c3_45 3000000, check_679eae8673c3_45 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文
第四十七条　有下列情形之一，造成安全事故的，由行为人承担责任：
（一）工程项目中止施工安全监督期间或者施工安全监督终止后，发生安全事故的；
（二）对发现的施工安全违法行为和安全隐患已经依法查处，工程建设责任主体拒不执行安全监管指令发生安全事故的；
（三）工程建设责任主体弄虚作假，致使无法作出正确执法行为的。
任一情形 · 「有下列情形之一，造成安全事故的，由行为人承担责任：」
-/
def check_679eae8673c3_47 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_679eae8673c3_47 (x1 x2 x3 : Bool) :
    check_679eae8673c3_47 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_679eae8673c3_47, and_assoc]
example : (check_679eae8673c3_47 false false false, check_679eae8673c3_47 false false true, check_679eae8673c3_47 true false false) =
    (false, true, true) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第十九条　因举办大型文化、旅游、体育、公益活动或者各类展销会、交易会等活动需设置临时性户外广告的，举办人应当在活动举办十日前向所在地县（市、区）城市管理行政主管部门申请办理行政许可手续，并提交下列材料：
（一）临时性户外广告设置申请表；
（二）营业执照或者其他证明主体资格合法有效的文件；
（三）临时性户外广告设置形式和范围的书面说明；
（四）活动需经有关部门批准的，应当提供批准文件。
跨区设置和市级以上人民政府组织的大型活动需设置临时性户外广告的，举办人应当在活动举办十日前向市城市管理行政主管部门申请办理行政许可手续。
举办人应当于临时性户外广告设置有效期限届满后二日内拆除户外广告设施。
日数余量 · 「二日内」
-/
def check_f317c6cba3f7_19 := remaining .day 2
theorem rule_f317c6cba3f7_19 (used : Nat) :
    (∃ r : Int, check_f317c6cba3f7_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_f317c6cba3f7_19 .day 1, check_f317c6cba3f7_19 .day 2, check_f317c6cba3f7_19 .day 3, check_f317c6cba3f7_19 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第二十一条　临时性户外广告设置有效期不超过三十日，大型户外广告设置有效期不超过五年，其他户外广告设置有效期不超过三年。
户外广告设置期限届满，需要继续设置的，设置人应当于期限届满三十日前向原审批机关申请延期，审批机关应当在期限届满前作出是否准予延续的决定，逾期未作出决定的，视为准予延续；期满后不再设置或者申请延期未获得批准的，设置人应当于设置期限届满之日起七日内自行拆除。临时性户外广告不得申请延期。
日数余量 · 「七日内」
-/
def check_f317c6cba3f7_21 := remaining .day 7
theorem rule_f317c6cba3f7_21 (used : Nat) :
    (∃ r : Int, check_f317c6cba3f7_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_f317c6cba3f7_21 .day 6, check_f317c6cba3f7_21 .day 7, check_f317c6cba3f7_21 .day 8, check_f317c6cba3f7_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十四条　违反本条例第十二条规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款，由城市管理行政主管部门依法组织清理。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f317c6cba3f7_34 := inBand 50000 200000
theorem rule_f317c6cba3f7_34 (fen : Nat) :
    check_f317c6cba3f7_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f317c6cba3f7_34 49999, check_f317c6cba3f7_34 50000, check_f317c6cba3f7_34 200000, check_f317c6cba3f7_34 200001) =
    (false, true, true, false) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十五条　违反本条例第十五条第三款规定的，由城市管理行政主管部门对广告主或者广告发布者处以五千元以上三万元以下罚款；对实施者责令限期改正，逾期不改正的，处以二百元以上五百元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_f317c6cba3f7_35 := inBand 500000 3000000
theorem rule_f317c6cba3f7_35 (fen : Nat) :
    check_f317c6cba3f7_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_f317c6cba3f7_35 499999, check_f317c6cba3f7_35 500000, check_f317c6cba3f7_35 3000000, check_f317c6cba3f7_35 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十六条　违反本条例第十七条、第二十一条第二款规定，未经许可擅自设置户外广告，或者户外广告设置期限届满不自行拆除的，由城市管理行政主管部门责令限期拆除；逾期不拆除的，处以二万元以上十万元以下罚款，由城市管理行政主管部门依法组织清理。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_f317c6cba3f7_36 := inBand 2000000 10000000
theorem rule_f317c6cba3f7_36 (fen : Nat) :
    check_f317c6cba3f7_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_f317c6cba3f7_36 1999999, check_f317c6cba3f7_36 2000000, check_f317c6cba3f7_36 10000000, check_f317c6cba3f7_36 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十七条　违反本条例第二十二条规定的，由城市管理行政主管部门处以一万元以上五万元以下罚款；情节严重的，吊销户外广告设置许可证。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_f317c6cba3f7_37 := inBand 1000000 5000000
theorem rule_f317c6cba3f7_37 (fen : Nat) :
    check_f317c6cba3f7_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f317c6cba3f7_37 999999, check_f317c6cba3f7_37 1000000, check_f317c6cba3f7_37 5000000, check_f317c6cba3f7_37 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十八条　违反本条例第二十七条第一款、第二款规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_f317c6cba3f7_38 := inBand 200000 2000000
theorem rule_f317c6cba3f7_38 (fen : Nat) :
    check_f317c6cba3f7_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_f317c6cba3f7_38 199999, check_f317c6cba3f7_38 200000, check_f317c6cba3f7_38 2000000, check_f317c6cba3f7_38 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文
第三十九条　违反本条例第二十八条规定的，由城市管理行政主管部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_f317c6cba3f7_39 := inBand 50000 200000
theorem rule_f317c6cba3f7_39 (fen : Nat) :
    check_f317c6cba3f7_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f317c6cba3f7_39 49999, check_f317c6cba3f7_39 50000, check_f317c6cba3f7_39 200000, check_f317c6cba3f7_39 200001) =
    (false, true, true, false) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第二十三条　经鉴定属于危险房屋的，房屋安全鉴定单位应当在出具鉴定报告之日起三日内，将鉴定报告报送县（市）、区房屋使用安全管理部门。
日数余量 · 「三日内」
-/
def check_46296775661d_23 := remaining .day 3
theorem rule_46296775661d_23 (used : Nat) :
    (∃ r : Int, check_46296775661d_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_46296775661d_23 .day 2, check_46296775661d_23 .day 3, check_46296775661d_23 .day 4, check_46296775661d_23 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第四十五条　违反本条例第十二条第二项至第五项规定的，由有关管理部门根据职责范围责令改正，并由城市管理综合执法部门对个人处以二千元以上一万元以下罚款，对单位处以五万元以上十万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_46296775661d_45 := inBand 200000 1000000
theorem rule_46296775661d_45 (fen : Nat) :
    check_46296775661d_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_46296775661d_45 199999, check_46296775661d_45 200000, check_46296775661d_45 1000000, check_46296775661d_45 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第四十六条　未按照本条例规定委托房屋安全鉴定的，由有关管理部门根据职责范围责令限期改正；逾期不改正的，由城市管理综合执法部门按照下列规定处罚：
（一）既有建筑幕墙的房屋使用安全责任人违反第二十条规定的，处以一万元以上三万元以下罚款；
（二）建设、施工单位违反第二十一条规定的，处以一万元以上五万元以下罚款，情节严重的，处以五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_46296775661d_46 := inBand 1000000 3000000
theorem rule_46296775661d_46 (fen : Nat) :
    check_46296775661d_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_46296775661d_46 999999, check_46296775661d_46 1000000, check_46296775661d_46 3000000, check_46296775661d_46 3000001) =
    (false, true, true, false) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第四十七条　违反本条例第二十二条第二款规定，房屋安全鉴定单位出具虚假鉴定报告的，由城市管理综合执法部门没收违法所得，并处以十万元以上三十万元以下罚款，情节严重的，处以三十万元以上五十万元以下罚款，对负有直接责任的鉴定人员处以五千元以上一万元以下罚款。
房屋安全鉴定单位和负有直接责任的鉴定人员自受到前款规定的行政处罚之日起，十年内不得从事房屋安全鉴定活动。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_46296775661d_47 := inBand 10000000 30000000
theorem rule_46296775661d_47 (fen : Nat) :
    check_46296775661d_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_46296775661d_47 9999999, check_46296775661d_47 10000000, check_46296775661d_47 30000000, check_46296775661d_47 30000001) =
    (false, true, true, false) := by decide

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文
第四十八条　房屋安全鉴定单位未按照本条例第二十三条规定向县（市）、区房屋使用安全管理部门报送鉴定报告的，由县（市）、区房屋使用安全管理部门责令限期改正；逾期不改正的，由城市管理综合执法部门处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_46296775661d_48 := inBand 500000 2000000
theorem rule_46296775661d_48 (fen : Nat) :
    check_46296775661d_48 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_46296775661d_48 499999, check_46296775661d_48 500000, check_46296775661d_48 2000000, check_46296775661d_48 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文
第九条　督学是履行教育督导职责的人员。督学应当具备下列条件：
（一）坚持宪法确定的基本原则，具有良好的政治素质，热爱教育事业；
（二）熟悉教育及与教育督导工作有关的法律、法规，有较高的理论政策水平；
（三）具有大学本科以上学历或者中小学高级教育职称，熟悉教育、教学业务，具有一定的教育科研能力和相应的管理经验；
（四）遵纪守法，品行端正，坚持原则，办事公道；
（五）身体健康。
全部条件 · 「督学应当具备下列条件：」
-/
def check_e4da6c259e93_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_e4da6c259e93_9 (x1 x2 x3 x4 x5 : Bool) :
    check_e4da6c259e93_9 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_e4da6c259e93_9, and_assoc]
example : (check_e4da6c259e93_9 true true true true true, check_e4da6c259e93_9 true true true true false, check_e4da6c259e93_9 false true true true true) =
    (true, false, false) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第七条　从事机动车维修经营应当具备下列条件：
（一）符合当地机动车维修行业发展规划；
（二）有符合规定并与其维修经营类别相适应的经营场所、厂房和停车场地；
（三）有与其维修经营类别相适应的、合格的维修、检测设备和符合国家规定的计量器具；
（四）有与其从事维修活动相适应的、合格的专业技术人员、技术工人、质量检验人员和管理人员；
（五）有健全的机动车维修管理制度；
（六）法律、法规规定的其他条件。
全部条件 · 「从事机动车维修经营应当具备下列条件：」
-/
def check_cb80a7714523_7 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_cb80a7714523_7 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_cb80a7714523_7 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_cb80a7714523_7, and_assoc]
example : (check_cb80a7714523_7 true true true true true true, check_cb80a7714523_7 true true true true true false, check_cb80a7714523_7 false true true true true true) =
    (true, false, false) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第十七条　机动车维修经营者不得有下列行为：
（一）承修已报废的机动车辆和已列入国家强制报废范围的机动车辆；
（二）拼装机动车辆；
（三）擅自对在用机动车辆改装、改色、更改发动机号码和车架号码；
（四）承修与机动车行驶证、号牌不符及其他无合法证明的机动车辆；
（五）法律、法规、规章禁止的其他行为。
禁止行为 · 「机动车维修经营者不得有下列行为：」
-/
def check_cb80a7714523_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_cb80a7714523_17 (x1 x2 x3 x4 x5 : Bool) :
    check_cb80a7714523_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_cb80a7714523_17, and_assoc]
example : (check_cb80a7714523_17 false false false false false, check_cb80a7714523_17 false false false false true, check_cb80a7714523_17 true false false false false) =
    (false, true, true) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第三十四条　机动车维修管理机构应当建立机动车维修投诉、举报受理制度，对接到的投诉、举报应当在二十日内调查处理完毕，并将结果告知投诉人、举报人。
日数余量 · 「二十日内」
-/
def check_cb80a7714523_34 := remaining .day 20
theorem rule_cb80a7714523_34 (used : Nat) :
    (∃ r : Int, check_cb80a7714523_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_cb80a7714523_34 .day 19, check_cb80a7714523_34 .day 20, check_cb80a7714523_34 .day 21, check_cb80a7714523_34 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第三十七条　机动车维修管理机构在查处违法经营行为时，对可能灭失或者以后难以取得的证据，经机动车维修管理机构负责人批准，可以先行登记保存，并在七日内作出处理决定。
日数余量 · 「七日内」
-/
def check_cb80a7714523_37 := remaining .day 7
theorem rule_cb80a7714523_37 (used : Nat) :
    (∃ r : Int, check_cb80a7714523_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_cb80a7714523_37 .day 6, check_cb80a7714523_37 .day 7, check_cb80a7714523_37 .day 8, check_cb80a7714523_37 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第三十九条　机动车维修经营者超越许可的维修类别进行维修的，由市、县（市）、上街区机动车维修管理机构责令改正，没收违法所得，并处以一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_cb80a7714523_39 := inBand 100000 300000
theorem rule_cb80a7714523_39 (fen : Nat) :
    check_cb80a7714523_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_cb80a7714523_39 99999, check_cb80a7714523_39 100000, check_cb80a7714523_39 300000, check_cb80a7714523_39 300001) =
    (false, true, true, false) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第四十一条　机动车维修经营者违反本条例第十七条第（三）、（四）项规定的，由市、县（市）、上街区机动车维修管理机构责令改正，处以五千元以上一万元以下罚款；情节严重的，吊销机动车维修经营许可证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_cb80a7714523_41 := inBand 500000 1000000
theorem rule_cb80a7714523_41 (fen : Nat) :
    check_cb80a7714523_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_cb80a7714523_41 499999, check_cb80a7714523_41 500000, check_cb80a7714523_41 1000000, check_cb80a7714523_41 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文
第四十二条　机动车辆综合性能检测机构出具虚假检测报告的，由市、县（市）、上街区机动车维修管理机构责令改正，处以三千元以上一万元以下罚款；情节严重的，建议有关部门吊销其资质证书。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_cb80a7714523_42 := inBand 300000 1000000
theorem rule_cb80a7714523_42 (fen : Nat) :
    check_cb80a7714523_42 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_cb80a7714523_42 299999, check_cb80a7714523_42 300000, check_cb80a7714523_42 1000000, check_cb80a7714523_42 1000001) =
    (false, true, true, false) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文
第十四条　城市、农村道路建设应当保证消防车正常通行。城市道路不能满足消防车通行要求的，城市管理部门应当及时组织维修、改造；农村道路不能满足消防车通行要求的，交通运输部门、乡镇人民政府应当依职权及时组织维修、改造。
因施工作业导致道路无法通行的，施工单位应当在获得施工作业许可之日起二日内将道路封闭区域、封闭期限书面告知当地消防救援机构。封闭区域、封闭期限有变化的，应当及时书面告知。
日数余量 · 「二日内」
-/
def check_7c90de807578_14 := remaining .day 2
theorem rule_7c90de807578_14 (used : Nat) :
    (∃ r : Int, check_7c90de807578_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_7c90de807578_14 .day 1, check_7c90de807578_14 .day 2, check_7c90de807578_14 .day 3, check_7c90de807578_14 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文
第三十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_7c90de807578_30 := reached 20240101
theorem rule_7c90de807578_30 (d : Nat) (h : check_7c90de807578_30 d) (later : Nat) (le : d ≤ later) :
    check_7c90de807578_30 later := reached_later h le
example : ¬ check_7c90de807578_30 20231231 ∧ check_7c90de807578_30 20240101 := by
  unfold check_7c90de807578_30 reached
  decide

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文
第十条　涉案物品价格鉴证机构接受委托后，应在五个工作日内对涉案物品作出价格鉴证结论。双方另有约定的，从其约定。
工作日数余量 · 「五个工作日内」
-/
def check_0db41c3d6b38_10 := remaining .workday 5
theorem rule_0db41c3d6b38_10 (used : Nat) :
    (∃ r : Int, check_0db41c3d6b38_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_0db41c3d6b38_10 .workday 4, check_0db41c3d6b38_10 .workday 5, check_0db41c3d6b38_10 .workday 6, check_0db41c3d6b38_10 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文
第十七条　县（市、区）司法机关、行政执法机关对县（市、区）涉案物品价格鉴证机构作出的价格鉴证结论有异议的，可向市涉案物品价格鉴证机构申请复核。
市、县（市、区）司法机关、行政执法机关和市仲裁机构对市涉案物品价格鉴证机构作出的价格鉴证结论有异议的，可向市涉案物品价格鉴证机构申请复核一次。
市、县（市、区）司法机关、行政执法机关和市仲裁机构对市涉案物品价格鉴证机构作出的价格鉴证复核结论仍有异议的，可向上一级涉案物品价格鉴证机构申请鉴证。
市涉案物品价格鉴证机构接受复核申请后，对刑事案件涉案物品鉴证，应当在五个工作日内作出结论书。其他案件的涉案物品鉴证，应当在十五个工作日内作出结论书。双方另有约定的，从其约定。
工作日数余量 · 「十五个工作日内」
-/
def check_0db41c3d6b38_17 := remaining .workday 15
theorem rule_0db41c3d6b38_17 (used : Nat) :
    (∃ r : Int, check_0db41c3d6b38_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_0db41c3d6b38_17 .workday 14, check_0db41c3d6b38_17 .workday 15, check_0db41c3d6b38_17 .workday 16, check_0db41c3d6b38_17 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第三十条　在湿地保护范围内不得有下列行为：
（一）开垦、围垦，填埋湿地；
（二）擅自挖塘、取土、采砂、采石、采矿；
（三）烧烤、野炊或者焚烧湿地植被；
（四）猎捕鸟类，捡拾鸟卵；
（五）采用炸鱼、毒鱼、电鱼等破坏渔业资源方法进行捕捞；
（六）擅自建造建筑物、构筑物；
（七）投放有毒有害物质，倾倒、堆放、丢弃、抛撒、遗撒固体废物，排放不达标生活污水、工业废水及其他污染湿地的废水、污水；
（八）非法采伐林木、采集野生植物；
（九）擅自引进外来物种；
（十）擅自排放湿地水资源，堵截湿地水系与外围水系的通道；
（十一）涂改、移动、掩埋、损毁湿地保护设施或者监测设施设备；
（十二）法律、法规规定的其他破坏湿地的行为。
禁止行为 · 「在湿地保护范围内不得有下列行为：」
-/
def check_2f7b9219ebfa_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_2f7b9219ebfa_30 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_2f7b9219ebfa_30 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_2f7b9219ebfa_30, and_assoc]
example : (check_2f7b9219ebfa_30 false false false false false false false false false false false false, check_2f7b9219ebfa_30 false false false false false false false false false false false true, check_2f7b9219ebfa_30 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第四十一条　违反本条例第二十七条第一款规定，在湿地保护范围内从事不符合湿地保护规划的旅游、餐饮等经营活动的，由市、县（市、区）湿地保护管理部门责令限期改正；逾期未改正的，处以二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_2f7b9219ebfa_41 := inBand 200000 2000000
theorem rule_2f7b9219ebfa_41 (fen : Nat) :
    check_2f7b9219ebfa_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_2f7b9219ebfa_41 199999, check_2f7b9219ebfa_41 200000, check_2f7b9219ebfa_41 2000000, check_2f7b9219ebfa_41 2000001) =
    (false, true, true, false) := by decide

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文
第四十二条　违反本条例第三十条规定，有下列行为之一的，由市、县（市、区）湿地保护管理部门责令停止违法行为，按照下列规定处罚：
（一）擅自挖塘、采石的，处以每立方米五百元以上一千元以下罚款；
（二）野炊或者焚烧湿地植被的，处以五百元以上五千元以下罚款；
（三）捡拾鸟卵的，处以五百元以上一千元以下罚款；
（四）涂改、移动、掩埋、损毁湿地保护设施的，限期恢复原状或者赔偿损失，处以五百元以上二千元以下罚款；造成严重后果的，处以二千元以上二万元以下罚款。
任一情形 · 「违反本条例第三十条规定，有下列行为之一的，由市、县（市、区）湿地保护管理部门责令停止违法行为，按照下列规定处罚：」
-/
def check_2f7b9219ebfa_42 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2f7b9219ebfa_42 (x1 x2 x3 x4 : Bool) :
    check_2f7b9219ebfa_42 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2f7b9219ebfa_42, and_assoc]
example : (check_2f7b9219ebfa_42 false false false false, check_2f7b9219ebfa_42 false false false true, check_2f7b9219ebfa_42 true false false false) =
    (false, true, true) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第三十条　燃气计量装置安装在室内的，燃气企业应与用户约定抄表时间，用户应当配合抄表。抄表后应当告知用户用气量。
半年以上不使用燃气的用户，可以到燃气企业办理暂停用气手续。需重新使用的，应到燃气企业办理启用手续。燃气企业应在二个工作日内恢复供气。
工作日数余量 · 「二个工作日内」
-/
def check_c436ee3d9097_30 := remaining .workday 2
theorem rule_c436ee3d9097_30 (used : Nat) :
    (∃ r : Int, check_c436ee3d9097_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_c436ee3d9097_30 .workday 1, check_c436ee3d9097_30 .workday 2, check_c436ee3d9097_30 .workday 3, check_c436ee3d9097_30 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第三十四条　燃气设施由市或县（市、区）燃气行政主管部门会同有关部门按照国家《城镇燃气设计规范》划定保护范围，并进行公告。对重要的燃气设施保护范围，应当设置界线标志。
在燃气设施保护范围内，禁止下列行为：
（一）修建建筑物；
（二）堆放物料和倾倒、排放腐蚀性液体；
（三）种植乔木；
（四）擅自开挖沟渠、挖坑取土、打桩或者顶进作业；
（五）在管道燃气设施上牵挂电线、绳索；
（六）擅自开启或者关闭燃气管道公共阀门；
（七）擅自从事爆破作业；
（八）其他危及燃气设施安全的行为。
禁止行为 · 「在燃气设施保护范围内，禁止下列行为：」
-/
def check_c436ee3d9097_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c436ee3d9097_34 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c436ee3d9097_34 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c436ee3d9097_34, and_assoc]
example : (check_c436ee3d9097_34 false false false false false false false false, check_c436ee3d9097_34 false false false false false false false true, check_c436ee3d9097_34 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第三十五条　因工程建设需要，在燃气设施保护范围内，确需进行开挖沟渠、挖坑取土、打桩或者顶进作业、爆破等危及燃气设施安全的施工作业的，建设单位应当在建设工程开工前提请燃气企业查明地下燃气设施的相关情况，燃气企业应当在两日内给予书面答复。
建设工程施工可能影响燃气设施安全的，建设单位应当会同施工单位与管道燃气经营者共同制定燃气设施保护方案，并采取相应的安全保护措施。由此发生的燃气设施安全保护和监护费用由建设单位承担。
由于施工不当造成燃气设施损坏的，建设单位应当协助燃气企业采取相应措施进行抢修，并赔偿由此造成的经济损失。
日数余量 · 「两日内」
-/
def check_c436ee3d9097_35 := remaining .day 2
theorem rule_c436ee3d9097_35 (used : Nat) :
    (∃ r : Int, check_c436ee3d9097_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (check_c436ee3d9097_35 .day 1, check_c436ee3d9097_35 .day 2, check_c436ee3d9097_35 .day 3, check_c436ee3d9097_35 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第四十二条　燃气用户应当遵守安全用气管理规定，不得有下列行为：
（一）损坏燃气设施，影响用气安全；
（二）用明火对燃气设施、器具进行试漏；
（三）在不具备安全用气的场所使用燃气；
（四）自行拆卸、安装、改装燃气设施和器具（不包括家庭用燃气灶具）；
（五）加热、砸、摔燃气钢瓶或者在使用时倒卧燃气钢瓶；
（六）自行倾倒燃气钢瓶残液或自行进行燃气钢瓶之间倒罐；
（七）自行改换燃气钢瓶检验标志和漆色；
（八）其他影响用气安全的行为。
禁止行为 · 「燃气用户应当遵守安全用气管理规定，不得有下列行为：」
-/
def check_c436ee3d9097_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c436ee3d9097_42 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c436ee3d9097_42 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c436ee3d9097_42, and_assoc]
example : (check_c436ee3d9097_42 false false false false false false false false, check_c436ee3d9097_42 false false false false false false false true, check_c436ee3d9097_42 true false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第四十六条　有下列行为之一的，由市、县（市、区）燃气行政主管部门按下列规定处理：
（一）未依法取得燃气经营许可证的企业，从事燃气经营的，责令停止违法行为，查封、扣押违法经营的物品，处以五万元以上五十万元以下罚款；有违法所得的，没收违法所得；构成犯罪的，依法追究刑事责任；
（二）燃气供应站（点）经检查不合格而继续从事燃气经营活动的，责令停业，可并处五千元罚款；
（三）未经鉴定合格将新型气体燃料作为民用气体燃料投入经营的，没收违法所得，并处以五千元罚款；
（四）瓶装燃气企业违反本条例第二十三条规定之一的，责令改正，处以一千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款；
（五）在燃气设施保护范围内，倾倒、排放腐蚀性液体，擅自开挖沟渠、挖坑取土、打桩或者顶进作业，擅自从事爆破作业的，责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处以五万元以上十万元以下罚款，对个人处以五千元以上五万元以下罚款；修建建筑物、堆放物料等的，依照有关城乡规划的法律、行政法规的规定进行处罚；
（六）未经燃气企业同意，擅自移动燃气计量装置及计量装置前的燃气设施的，责令限期改正；逾期不改正的，对单位可以处二万元以上十万元以下罚款，对个人可以处二百元以上一千元以下罚款；
（七）转供管道燃气的，责令限期改正；逾期不改正的，对单位可以处二万元以上十万元以下罚款，对个人可以处二百元以上一千元以下罚款；
（八）损坏燃气设施的，责令限期改正，恢复原状或者采取其他补救措施，对单位处以五万元以上十万元以下罚款，对个人处以五千元以上五万元以下罚款；
（九）擅自开启或者关闭燃气公共管道阀门的，责令限期改正；逾期不改正的，对单位可以处二万元以上十万元以下罚款，对个人可以处二百元以上一千元以下罚款；
（十）自行倾倒燃气钢瓶残液或自行进行钢瓶之间倒罐的，责令改正，并处以一千元以上一万元以下罚款；情节严重的，处以一万元以上三万元以下罚款。
任一情形 · 「有下列行为之一的，由市、县（市、区）燃气行政主管部门按下列规定处理：」
-/
def check_c436ee3d9097_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_c436ee3d9097_46 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_c436ee3d9097_46 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_c436ee3d9097_46, and_assoc]
example : (check_c436ee3d9097_46 false false false false false false false false false false, check_c436ee3d9097_46 false false false false false false false false false true, check_c436ee3d9097_46 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文
第四十七条　燃气企业违反本条例规定，有下列行为之一的，由市、县（市、区）燃气行政主管部门责令限期改正，并处以一万元以上十万元以下罚款；给他人造成损害的，依法承担赔偿责任：
（一）燃气设施检修或施工，未按规定设置标志和采取安全措施的：
（二）供应管道燃气没有按规定加嗅的；
（三）燃气设施发生故障，末按规定及时抢修的；
（四）燃气设施故障修复后，未按规定恢复供气的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c436ee3d9097_47 := inBand 1000000 10000000
theorem rule_c436ee3d9097_47 (fen : Nat) :
    check_c436ee3d9097_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c436ee3d9097_47 999999, check_c436ee3d9097_47 1000000, check_c436ee3d9097_47 10000000, check_c436ee3d9097_47 10000001) =
    (false, true, true, false) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第十四条　物业服务区域达到成立业主大会法定条件的，十人以上业主联名或者建设单位可以申请成立首次业主大会筹备组。
街道办事处、乡镇人民政府应当在收到申请后三十日内组织成立首次业主大会筹备组。筹备组由街道办事处、乡镇人民政府和业主、居（村）民委员会、建设单位的代表组成，人数为七至十一人单数，其中业主代表人数比例不得低于二分之一。建设单位经通知未派员参加的，不影响筹备组成立。筹备组组长由街道办事处、乡镇人民政府的代表担任。
筹备组中的业主代表可以由业主自荐或者居（村）民委员会推荐产生，由街道办事处、乡镇人民政府征求业主意见后确定；业主代表资格参照适用本条例第十八条有关业主委员会成员资格的规定。
筹备组应当自成立之日起三日内，将组成人员名单以及与筹备工作相关的个人信息、工作职责在物业服务区域内显著位置公布。
筹备组决定的重大事项应当经筹备组全体成员过半数同意。
日数余量 · 「三十日内」
-/
def check_b41c2e8766ba_14 := remaining .day 30
theorem rule_b41c2e8766ba_14 (used : Nat) :
    (∃ r : Int, check_b41c2e8766ba_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_b41c2e8766ba_14 .day 29, check_b41c2e8766ba_14 .day 30, check_b41c2e8766ba_14 .day 31, check_b41c2e8766ba_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第二十七条　物业管理委员会应当由业主代表和街道办事处、乡镇人民政府、居（村）民委员会的代表组成。
物业管理委员会由七至十一人单数组成。其中业主代表不得少于二分之一，由街道办事处、乡镇人民政府在业主自荐或者推荐的基础上确定。物业管理委员会主任由街道办事处、乡镇人民政府或者居（村）民委员会的代表担任。
街道办事处、乡镇人民政府应当自物业管理委员会成立之日起十日内，将成员名单在物业服务区域内显著位置公布。
物业管理委员会应当组织业主共同决定物业管理事项，推动成立业主大会并选举产生业主委员会。物业管理委员会自业主委员会选举产生之日起停止履行职责，并在与业主委员会办理移交手续后解散。
物业管理委员会具体工作办法，由市人民政府另行制定。
日数余量 · 「自物业管理委员会成立之日起十日内」
-/
def check_b41c2e8766ba_27 := remaining .day 10
theorem rule_b41c2e8766ba_27 (used : Nat) :
    (∃ r : Int, check_b41c2e8766ba_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_b41c2e8766ba_27 .day 9, check_b41c2e8766ba_27 .day 10, check_b41c2e8766ba_27 .day 11, check_b41c2e8766ba_27 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第三十三条　业主可以自行管理物业，也可以委托物业服务人提供物业服务。业主委托服务的，一个物业服务区域由一个物业服务人提供物业服务。
委托物业服务人的，物业服务人应当确定负责该物业服务区域的项目负责人，在项目负责人到岗之日起七日内将其基本信息报送区县（市）物业管理主管部门和街道办事处、乡镇人民政府。物业服务人未按时报送的，由区县（市）物业管理主管部门或者街道办事处、乡镇人民政府责令其限期报送。
暂不具备专业化物业管理条件且不能自行管理的老旧小区，由街道办事处、乡镇人民政府采取分项委托、社区代管等方式开展物业服务。
日数余量 · 「七日内」
-/
def check_b41c2e8766ba_33 := remaining .day 7
theorem rule_b41c2e8766ba_33 (used : Nat) :
    (∃ r : Int, check_b41c2e8766ba_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b41c2e8766ba_33 .day 6, check_b41c2e8766ba_33 .day 7, check_b41c2e8766ba_33 .day 8, check_b41c2e8766ba_33 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第六十六条　违反本条例第十三条第二款规定，建设单位隐匿、篡改、伪造有关文件资料的，由区县（市）物业管理主管部门责令改正，并由城市管理综合执法部门处以十万元以上二十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_b41c2e8766ba_66 := inBand 10000000 20000000
theorem rule_b41c2e8766ba_66 (fen : Nat) :
    check_b41c2e8766ba_66 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_b41c2e8766ba_66 9999999, check_b41c2e8766ba_66 10000000, check_b41c2e8766ba_66 20000000, check_b41c2e8766ba_66 20000001) =
    (false, true, true, false) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第六十七条　违反本条例第四十二条第三款规定，物业服务人采取停止或者限制供电、供水、供热、供气，限制或者变相限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费的，由区县（市）物业管理主管部门责令限期改正；逾期不改正的，由城市管理综合执法部门处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b41c2e8766ba_67 := inBand 1000000 5000000
theorem rule_b41c2e8766ba_67 (fen : Nat) :
    check_b41c2e8766ba_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b41c2e8766ba_67 999999, check_b41c2e8766ba_67 1000000, check_b41c2e8766ba_67 5000000, check_b41c2e8766ba_67 5000001) =
    (false, true, true, false) := by decide

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文
第六十八条　违反本条例第四十三条第一款规定，物业服务人未按照规定妥善保管物业档案的，由区县（市）物业管理主管部门责令限期改正；逾期不改正的，由城市管理综合执法部门处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_b41c2e8766ba_68 := inBand 500000 1000000
theorem rule_b41c2e8766ba_68 (fen : Nat) :
    check_b41c2e8766ba_68 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_b41c2e8766ba_68 499999, check_b41c2e8766ba_68 500000, check_b41c2e8766ba_68 1000000, check_b41c2e8766ba_68 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
