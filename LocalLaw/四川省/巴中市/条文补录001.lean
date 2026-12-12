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

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文
第五十九条　市人民代表大会及其常务委员会通过的地方性法规应当自通过之日起十五日内，报请省人民代表大会常务委员会批准。
日数余量 · 「自通过之日起十五日内」
-/
def check_a86a5b2b49ea_59 := remaining .day 15
theorem rule_a86a5b2b49ea_59 (used : Nat) :
    (∃ r : Int, check_a86a5b2b49ea_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a86a5b2b49ea_59 .day 14, check_a86a5b2b49ea_59 .day 15, check_a86a5b2b49ea_59 .day 16, check_a86a5b2b49ea_59 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文
第六十三条　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起六个月内作出规定并在配套制度通过后三十日内报常务委员会备案。地方性法规对配套规定制定期限另有规定的，从其规定。有关机关未能在期限内作出配套规定的，应当向常务委员会说明情况。
日数余量 · 「三十日内」
-/
def check_a86a5b2b49ea_63 := remaining .day 30
theorem rule_a86a5b2b49ea_63 (used : Nat) :
    (∃ r : Int, check_a86a5b2b49ea_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a86a5b2b49ea_63 .day 29, check_a86a5b2b49ea_63 .day 30, check_a86a5b2b49ea_63 .day 31, check_a86a5b2b49ea_63 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文
第七条　市、县（区）人民政府应当建立惠企政策直达快享机制。对于无需提供申报材料即能够确定符合享受政策条件的，应当即时足额兑现到企业；对于需要经过审核申报材料才能确定是否符合享受政策条件的，应当实行集成审批、联合验收。企业申报后，主管部门应当在十五日内牵头组织开展审批、验收工作，并在审批、验收通过后六十日内完成政策兑现，法律法规另有规定的除外。
日数余量 · 「十五日内」
-/
def check_d43d648e1cc1_7 := remaining .day 15
theorem rule_d43d648e1cc1_7 (used : Nat) :
    (∃ r : Int, check_d43d648e1cc1_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d43d648e1cc1_7 .day 14, check_d43d648e1cc1_7 .day 15, check_d43d648e1cc1_7 .day 16, check_d43d648e1cc1_7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十四条　负有监督管理职责的国家机关及其工作人员违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）擅自变更经依法批准并公布实施的污水处理规划；
（二）擅自改变污水处理设施规划用地用途；
（三）发现违法行为和接到举报后不及时查处；
（四）发现重大环境污染事故或者重大环境隐患，不按照规定报告或者不依法采取必要措施；
（五）篡改、伪造或者指使篡改、伪造监测数据；
（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
任一情形 · 「负有监督管理职责的国家机关及其工作人员违反本条例规定，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_fde7b61664bb_44 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_fde7b61664bb_44 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_fde7b61664bb_44 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_fde7b61664bb_44, and_assoc]
example : (check_fde7b61664bb_44 false false false false false false, check_fde7b61664bb_44 false false false false false true, check_fde7b61664bb_44 true false false false false false) =
    (false, true, true) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十六条　违反本条例第十八条第一款规定，在已经实行雨水、污水分流的区域，将雨水管网、污水管网相互混接的，由市、县级人民政府确定的行政执法部门责令改正，对单位处五万元以上十万元以下罚款，对个人可以处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_fde7b61664bb_46 := inBand 5000000 10000000
theorem rule_fde7b61664bb_46 (fen : Nat) :
    check_fde7b61664bb_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fde7b61664bb_46 4999999, check_fde7b61664bb_46 5000000, check_fde7b61664bb_46 10000000, check_fde7b61664bb_46 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十七条　违反本条例第十八条第二款规定，在污水管网覆盖范围内的污水排放单位和个人，未按照规定将污水排入污水管网的，由市、县级人民政府确定的行政执法部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下罚款，对个人处两万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_fde7b61664bb_47 := inBand 10000000 20000000
theorem rule_fde7b61664bb_47 (fen : Nat) :
    check_fde7b61664bb_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_fde7b61664bb_47 9999999, check_fde7b61664bb_47 10000000, check_fde7b61664bb_47 20000000, check_fde7b61664bb_47 20000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十八条　违反本条例第二十四条规定，城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位或者其他处理处置污泥的单位，未建立污泥管理台账或者污泥管理台账未真实记录相关内容的，或者未执行污泥转运联单制度，造成污泥去向不明的，由市、县级人民政府确定的行政执法部门责令改正，给予警告；拒不改正的，处一万元以上十万元以下罚款；造成严重后果的，处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_fde7b61664bb_48 := inBand 1000000 10000000
theorem rule_fde7b61664bb_48 (fen : Nat) :
    check_fde7b61664bb_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_fde7b61664bb_48 999999, check_fde7b61664bb_48 1000000, check_fde7b61664bb_48 10000000, check_fde7b61664bb_48 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第四十九条　违反本条例第二十六条第一款规定，在城市、县城、乡镇、工业集聚区污水处理设施保护范围内，建设单位或者施工单位未与设施维护运营单位共同制定设施保护方案并采取相应的安全防护措施的，由市、县级人民政府确定的行政执法部门责令改正，处两万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「两万元以上五万元以下罚款」
-/
def check_fde7b61664bb_49 := inBand 2000000 5000000
theorem rule_fde7b61664bb_49 (fen : Nat) :
    check_fde7b61664bb_49 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_fde7b61664bb_49 1999999, check_fde7b61664bb_49 2000000, check_fde7b61664bb_49 5000000, check_fde7b61664bb_49 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第五十条　违反本条例第三十条规定，从事危及城乡污水处理设施安全活动的，由市、县级人民政府确定的行政执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_fde7b61664bb_50 := inBand 10000000 30000000
theorem rule_fde7b61664bb_50 (fen : Nat) :
    check_fde7b61664bb_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_fde7b61664bb_50 9999999, check_fde7b61664bb_50 10000000, check_fde7b61664bb_50 30000000, check_fde7b61664bb_50 30000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第五十一条　违反本条例第三十五条规定，城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位未按照规定事先报告或者采取应急处理措施，擅自停运或者部分停运污水处理设施的，由市、县级人民政府确定的行政执法部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_fde7b61664bb_51 := inBand 10000000 50000000
theorem rule_fde7b61664bb_51 (fen : Nat) :
    check_fde7b61664bb_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_fde7b61664bb_51 9999999, check_fde7b61664bb_51 10000000, check_fde7b61664bb_51 50000000, check_fde7b61664bb_51 50000001) =
    (false, true, true, false) := by decide

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文
第五十二条　违反本条例第三十六条规定，城市、县城、乡镇、工业集聚区污水集中处理设施维护运营单位向污水处理主管部门或者生态环境主管部门虚报、瞒报、拒报、迟报、漏报污水处理相关信息的，由市、县级人民政府确定的行政执法部门责令改正，可以处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fde7b61664bb_52 := inBand 1000000 5000000
theorem rule_fde7b61664bb_52 (fen : Nat) :
    check_fde7b61664bb_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fde7b61664bb_52 999999, check_fde7b61664bb_52 1000000, check_fde7b61664bb_52 5000000, check_fde7b61664bb_52 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文
第三十条　驾驶非机动车除应当遵守法律法规的规定外，还不得有下列行为：
（一）超速行驶；
（二）逆向行驶；
（三）在机动车道穿插通行；
（四）在机动车道滞留。
禁止行为 · 「驾驶非机动车除应当遵守法律法规的规定外，还不得有下列行为：」
-/
def check_489506208185_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_489506208185_30 (x1 x2 x3 x4 : Bool) :
    check_489506208185_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_489506208185_30, and_assoc]
example : (check_489506208185_30 false false false false, check_489506208185_30 false false false true, check_489506208185_30 true false false false) =
    (false, true, true) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文
第三十二条　行人通行不得有下列行为：
（一）在人行过街设施上兜售物品、摆摊设点、散发宣传品；
（二）在机动车道或者非机动车道兜售物品、散发宣传品，或者放任携带的宠物以及其他动物占用机动车道或者非机动车道；
（三）随意穿插机动车道或者非机动车道；
（四）钻爬、跨越、倚坐道路交通隔离设施，故意移动、涂改、损毁道路交通安全设施；
（五）其他影响交通安全和秩序的行为。
禁止行为 · 「行人通行不得有下列行为：」
-/
def check_489506208185_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_489506208185_32 (x1 x2 x3 x4 x5 : Bool) :
    check_489506208185_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_489506208185_32, and_assoc]
example : (check_489506208185_32 false false false false false, check_489506208185_32 false false false false true, check_489506208185_32 true false false false false) =
    (false, true, true) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文
第四十七条　市、县级人民政府公安机关交通管理部门应当设置交通违法行为举报平台，并向社会公布。
社会公众可以通过电话、手机信息、互联网络、信件等方式举报道路交通违法行为，公安机关交通管理部门应当依法及时查处；举报人要求答复的，应当在十个工作日内答复。
工作日数余量 · 「十个工作日内」
-/
def check_489506208185_47 := remaining .workday 10
theorem rule_489506208185_47 (used : Nat) :
    (∃ r : Int, check_489506208185_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_489506208185_47 .workday 9, check_489506208185_47 .workday 10, check_489506208185_47 .workday 11, check_489506208185_47 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文
第五十三条　违反本条例第三十条规定，驾驶非机动车有下列行为之一的，由公安机关交通管理部门责令改正，处三十元的罚款：
（一）超速行驶；
（二）逆向行驶；
（三）在机动车道穿插通行；
（四）在机动车道滞留。
任一情形 · 「违反本条例第三十条规定，驾驶非机动车有下列行为之一的，由公安机关交通管理部门责令改正，处三十元的罚款：」
-/
def check_489506208185_53 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_489506208185_53 (x1 x2 x3 x4 : Bool) :
    check_489506208185_53 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_489506208185_53, and_assoc]
example : (check_489506208185_53 false false false false, check_489506208185_53 false false false true, check_489506208185_53 true false false false) =
    (false, true, true) := by decide

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文
第三十九条　违反本条例规定，有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人员依法给予处理：
（一）未依法划定或者调整城市饮用水水源保护区的；
（二）对城市饮用水水源保护区内的不能确定责任人的污染源，不采取措施及时处理的；
（三）对城市饮用水水源受到严重污染、供水安全受到威胁等紧急情况，未立即启动应急预案，造成供水短缺的；
（四）对发生事故或者突发事件造成或者可能造成城市饮用水水源水质污染，未及时按照国家和省、市有关规定采取应急措施的；
（五）未及时处理投诉举报的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人员依法给予处理：」
-/
def check_c5f5dd99b720_39 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c5f5dd99b720_39 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c5f5dd99b720_39 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c5f5dd99b720_39, and_assoc]
example : (check_c5f5dd99b720_39 false false false false false false, check_c5f5dd99b720_39 false false false false false true, check_c5f5dd99b720_39 true false false false false false) =
    (false, true, true) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第十五条　负有扬尘污染防治监督管理职责的部门应当公布举报、投诉方式。市、县级人民政府可以公布统一的举报、投诉方式。
监督管理部门接到举报、投诉，属于本部门职责的，应当在二十四小时内核查，并及时处理；不属于本部门职责的，应当立即转送或者转告有权处理的部门，并同时告知举报人、投诉人。实名举报的，应当在处理完毕后五个工作日内向举报人、投诉人反馈处理结果。
接到和处理举报、投诉的部门应当对举报人、投诉人的相关信息予以保密。
工作日数余量 · 「五个工作日内」
-/
def check_8e7a61b3b04c_15 := remaining .workday 5
theorem rule_8e7a61b3b04c_15 (used : Nat) :
    (∃ r : Int, check_8e7a61b3b04c_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8e7a61b3b04c_15 .workday 4, check_8e7a61b3b04c_15 .workday 5, check_8e7a61b3b04c_15 .workday 6, check_8e7a61b3b04c_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第三十六条　违反本条例第十九条第一款第一项、第二项、第五项规定，施工单位未采取扬尘污染防治措施或者采取的措施不符合防治要求的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处三万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
违反本条例第十九条第一款第四项、第六项、第七项规定，施工单位未采取扬尘污染防治措施或者采取的措施不符合防治要求的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处二万元以上五万元以下罚款，情节严重的，处五万元以上八万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_8e7a61b3b04c_36 := inBand 3000000 5000000
theorem rule_8e7a61b3b04c_36 (fen : Nat) :
    check_8e7a61b3b04c_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_8e7a61b3b04c_36 2999999, check_8e7a61b3b04c_36 3000000, check_8e7a61b3b04c_36 5000000, check_8e7a61b3b04c_36 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第三十七条　违反本条例第二十条规定，施工单位未对工程主体作业层有效封闭或者未采取密闭方式清运高空建筑垃圾的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处三万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_8e7a61b3b04c_37 := inBand 3000000 5000000
theorem rule_8e7a61b3b04c_37 (fen : Nat) :
    check_8e7a61b3b04c_37 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_8e7a61b3b04c_37 2999999, check_8e7a61b3b04c_37 3000000, check_8e7a61b3b04c_37 5000000, check_8e7a61b3b04c_37 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第三十八条　违反本条例第二十一条第一项、第二项、第三项规定，施工单位未采取扬尘污染防治措施或者采取的措施不符合防治要求的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处二万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_8e7a61b3b04c_38 := inBand 2000000 5000000
theorem rule_8e7a61b3b04c_38 (fen : Nat) :
    check_8e7a61b3b04c_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8e7a61b3b04c_38 1999999, check_8e7a61b3b04c_38 2000000, check_8e7a61b3b04c_38 5000000, check_8e7a61b3b04c_38 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第三十九条　违反本条例第二十二条第一款规定，施工单位实施建（构）筑物拆除工程施工，有下列情形之一的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处三万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）对施工工地未进行规范围挡；
（二）未按照规定采取湿法作业；
（三）在人口密集区和临街区域拆除作业，未设置防护排架、外挂密目防尘网。
违反本条例第二十二条第一款规定，施工单位实施建（构）筑物拆除工程施工，未及时清运建筑垃圾或者未有效覆盖的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处二万元以上五万元以下罚款，情节严重的，处五万元以上八万元以下罚款；拒不改正的，责令停工整治。
违反本条例第二十二条第二款规定，未完全拆除或者需要停止拆除超过一个月的建（构）筑物未有效围挡的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令建（构）筑物所有人改正，处三万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_8e7a61b3b04c_39 := inBand 5000000 10000000
theorem rule_8e7a61b3b04c_39 (fen : Nat) :
    check_8e7a61b3b04c_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_8e7a61b3b04c_39 4999999, check_8e7a61b3b04c_39 5000000, check_8e7a61b3b04c_39 10000000, check_8e7a61b3b04c_39 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第四十条　违反本条例第二十三条规定，施工单位实施建（构）物外部装饰装修工程，有下列情形之一的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处三万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治：
（一）未对施工现场进行规范围挡；
（二）高空作业未设置立体防尘网采取全封闭方式；
（三）高空抛掷、扬撒装饰装修物料、垃圾；
违反本条例第二十三条规定，施工单位实施建（构）物外部装饰装修工程，未及时清运装饰装修垃圾或者未有效覆盖的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，处二万元以上五万元以下罚款，情节严重的，处五万元以上八万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_8e7a61b3b04c_40 := inBand 3000000 5000000
theorem rule_8e7a61b3b04c_40 (fen : Nat) :
    check_8e7a61b3b04c_40 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_8e7a61b3b04c_40 2999999, check_8e7a61b3b04c_40 3000000, check_8e7a61b3b04c_40 5000000, check_8e7a61b3b04c_40 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第四十二条　违反本条例第二十八条第三款规定，在禁止区域从事石材、砂石、石灰石加工经营活动的，由市、县级人民政府城市管理行政执法部门或者市、县级人民政府确定的监督管理部门责令改正，对单位处二万元以上十万元以下罚款，对个人处一万元以上三万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_8e7a61b3b04c_42 := inBand 2000000 10000000
theorem rule_8e7a61b3b04c_42 (fen : Nat) :
    check_8e7a61b3b04c_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8e7a61b3b04c_42 1999999, check_8e7a61b3b04c_42 2000000, check_8e7a61b3b04c_42 10000000, check_8e7a61b3b04c_42 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第四十三条　违反本条例第二十九条规定，物料堆放未采取扬尘污染防治措施或者采取的措施不符合要求的，由市、县级人民政府城市管理行政执法部门或者市、县级生态环境主管部门责令改正，处二万元以上五万元以下罚款，情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停业整治或者停工整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_8e7a61b3b04c_43 := inBand 2000000 5000000
theorem rule_8e7a61b3b04c_43 (fen : Nat) :
    check_8e7a61b3b04c_43 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_8e7a61b3b04c_43 1999999, check_8e7a61b3b04c_43 2000000, check_8e7a61b3b04c_43 5000000, check_8e7a61b3b04c_43 5000001) =
    (false, true, true, false) := by decide

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文
第四十四条　违反本条例第三十一条规定，预拌混凝土（砂浆）生产企业有下列情形之一的，由市、县级生态环境主管部门责令改正，处二万元以上十万元以下的罚款，情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）预拌混凝土（砂浆）搅拌站出入口及场区地面未硬化，生产区域未设置排水沟、沉淀池；
（二）生产过程未实行封闭运行并采取洒水、喷淋等防尘措施。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_8e7a61b3b04c_44 := inBand 2000000 10000000
theorem rule_8e7a61b3b04c_44 (fen : Nat) :
    check_8e7a61b3b04c_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_8e7a61b3b04c_44 1999999, check_8e7a61b3b04c_44 2000000, check_8e7a61b3b04c_44 10000000, check_8e7a61b3b04c_44 10000001) =
    (false, true, true, false) := by decide

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文
第十三条　违反本条例第四条、第五条、第六条的规定，在禁止燃放烟花爆竹的时段或者区域、地点、场所燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上三百元以下罚款；情节严重的，处三百元以上五百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_7226f18ca2a7_13 := inBand 10000 30000
theorem rule_7226f18ca2a7_13 (fen : Nat) :
    check_7226f18ca2a7_13 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_7226f18ca2a7_13 9999, check_7226f18ca2a7_13 10000, check_7226f18ca2a7_13 30000, check_7226f18ca2a7_13 30001) =
    (false, true, true, false) := by decide

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文
第十五条　违反本条例第九条第一款第一项、第二项规定方式燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上三百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
违反本条例第九条第一款第三项、第四项规定方式燃放烟花爆竹的，或者燃放烟花爆竹妨碍行人、车辆、航空器安全通行的，由公安机关责令停止燃放，并处三百元以上五百元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_7226f18ca2a7_15 := inBand 10000 30000
theorem rule_7226f18ca2a7_15 (fen : Nat) :
    check_7226f18ca2a7_15 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_7226f18ca2a7_15 9999, check_7226f18ca2a7_15 10000, check_7226f18ca2a7_15 30000, check_7226f18ca2a7_15 30001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第十条　经依法批准的石窟保护规划，市、县级人民政府文物行政主管部门应当自批准之日起三十个工作日内分送本级自然资源和规划、城乡建设、生态环境、交通运输、林业、应急管理、宗教等主管部门。
测绘地理信息管理部门应当将石窟保护规划相关信息纳入地理信息共享平台。
工作日数余量 · 「自批准之日起三十个工作日内」
-/
def check_8a715ae5fc2c_10 := remaining .workday 30
theorem rule_8a715ae5fc2c_10 (used : Nat) :
    (∃ r : Int, check_8a715ae5fc2c_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_8a715ae5fc2c_10 .workday 29, check_8a715ae5fc2c_10 .workday 30, check_8a715ae5fc2c_10 .workday 31, check_8a715ae5fc2c_10 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第十六条　在石窟保护建设控制地带内，禁止下列可能危及石窟安全及其环境的行为：
（一）实施排放粉尘、腐蚀性物质，产生较强震动的建设项目或者施工作业；
（二）实施焚烧秸秆、草木、垃圾等产生烟尘污染的行为；
（三）开山、采石、采砂、采矿、取土、取水、葬坟、建窑、毁林；
（四）其他可能危及石窟安全及其环境的活动。
禁止行为 · 「在石窟保护建设控制地带内，禁止下列可能危及石窟安全及其环境的行为：」
-/
def check_8a715ae5fc2c_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8a715ae5fc2c_16 (x1 x2 x3 x4 : Bool) :
    check_8a715ae5fc2c_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8a715ae5fc2c_16, and_assoc]
example : (check_8a715ae5fc2c_16 false false false false, check_8a715ae5fc2c_16 false false false true, check_8a715ae5fc2c_16 true false false false) =
    (false, true, true) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第十七条　在石窟保护范围内，除禁止本条例第十六条规定的行为以外，还禁止下列行为：
（一）未经批准进行建设工程；
（二）擅自进行爆破、钻探、挖掘等作业；
（三）触摸、涂抹、攀爬、冲刷、污染、刻划石窟；
（四）擅自翻拓石窟；
（五）不按规定地点或者方式燃放烟花爆竹、焚烧香蜡纸烛；
（六）使用、储存和经营易燃、易爆、易腐蚀物品；
（七）攀爬、污染、刻划石窟保护标识；
（八）故意损坏或者擅自移动、拆除石窟保护设施设备；
（九）开办餐饮、娱乐等经营项目；
（十）其他损害或者破坏石窟及其历史风貌、自然环境、保护设施设备的行为。
禁止行为 · 「在石窟保护范围内，除禁止本条例第十六条规定的行为以外，还禁止下列行为：」
-/
def check_8a715ae5fc2c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_8a715ae5fc2c_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_8a715ae5fc2c_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_8a715ae5fc2c_17, and_assoc]
example : (check_8a715ae5fc2c_17 false false false false false false false false false false, check_8a715ae5fc2c_17 false false false false false false false false false true, check_8a715ae5fc2c_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十一条　违反本条例第十六条第一项规定的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门责令改正；造成严重后果的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_8a715ae5fc2c_31 := inBand 5000000 50000000
theorem rule_8a715ae5fc2c_31 (fen : Nat) :
    check_8a715ae5fc2c_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_8a715ae5fc2c_31 4999999, check_8a715ae5fc2c_31 5000000, check_8a715ae5fc2c_31 50000000, check_8a715ae5fc2c_31 50000001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十二条　违反本条例第十六条第二项规定的，由市人民政府生态环境行政主管部门或者县级人民政府生态环境行政主管部门责令改正；情节严重的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_8a715ae5fc2c_32 := inBand 50000 200000
theorem rule_8a715ae5fc2c_32 (fen : Nat) :
    check_8a715ae5fc2c_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8a715ae5fc2c_32 49999, check_8a715ae5fc2c_32 50000, check_8a715ae5fc2c_32 200000, check_8a715ae5fc2c_32 200001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十四条　违反本条例第十七条第三项、第五项、第七项、第八项规定的，由石窟保护管理机构或者石窟所在单位责令停止违法行为；情节严重的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门给予警告，并处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_8a715ae5fc2c_34 := inBand 10000 50000
theorem rule_8a715ae5fc2c_34 (fen : Nat) :
    check_8a715ae5fc2c_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8a715ae5fc2c_34 9999, check_8a715ae5fc2c_34 10000, check_8a715ae5fc2c_34 50000, check_8a715ae5fc2c_34 50001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十五条　违反本条例第十七条第四项规定的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门给予警告，并处五百元以上二千元以下的罚款，没收拓片以及拓印工具；造成严重后果的，处二千元以上二万元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_8a715ae5fc2c_35 := inBand 50000 200000
theorem rule_8a715ae5fc2c_35 (fen : Nat) :
    check_8a715ae5fc2c_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_8a715ae5fc2c_35 49999, check_8a715ae5fc2c_35 50000, check_8a715ae5fc2c_35 200000, check_8a715ae5fc2c_35 200001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十六条　违反本条例第十七条第九项规定的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门责令改正；情节严重的，并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_8a715ae5fc2c_36 := inBand 50000 500000
theorem rule_8a715ae5fc2c_36 (fen : Nat) :
    check_8a715ae5fc2c_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8a715ae5fc2c_36 49999, check_8a715ae5fc2c_36 50000, check_8a715ae5fc2c_36 500000, check_8a715ae5fc2c_36 500001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十七条　违反本条例第二十一条规定，石窟所在宗教活动场所未按照文物行政主管部门或者石窟保护管理机构的要求规范设置烟花爆竹燃放点和香蜡纸烛焚烧点的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门责令改正；情节严重的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_8a715ae5fc2c_37 := inBand 50000 100000
theorem rule_8a715ae5fc2c_37 (fen : Nat) :
    check_8a715ae5fc2c_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_8a715ae5fc2c_37 49999, check_8a715ae5fc2c_37 50000, check_8a715ae5fc2c_37 100000, check_8a715ae5fc2c_37 100001) =
    (false, true, true, false) := by decide

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文
第三十八条　违反本条例第二十八条第二款规定，未经同意在石窟保护范围举办大型群众活动的，由市人民政府文物行政主管部门或者县级人民政府文物行政主管部门责令改正；情节严重的，对个人处五百元以上五千元以下的罚款，对单位处五千元以上五万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_8a715ae5fc2c_38 := inBand 50000 500000
theorem rule_8a715ae5fc2c_38 (fen : Nat) :
    check_8a715ae5fc2c_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_8a715ae5fc2c_38 49999, check_8a715ae5fc2c_38 50000, check_8a715ae5fc2c_38 500000, check_8a715ae5fc2c_38 500001) =
    (false, true, true, false) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第十七条　红军文物保护单位的建设控制地带内，禁止下列行为：
（一）建设污染红军文物保护单位及其环境的设施；
（二）设置户外广告；
（三）法律法规禁止的其他行为。
禁止行为 · 「红军文物保护单位的建设控制地带内，禁止下列行为：」
-/
def check_05d6aa0fa83f_17 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_05d6aa0fa83f_17 (x1 x2 x3 : Bool) :
    check_05d6aa0fa83f_17 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_05d6aa0fa83f_17, and_assoc]
example : (check_05d6aa0fa83f_17 false false false, check_05d6aa0fa83f_17 false false true, check_05d6aa0fa83f_17 true false false) =
    (false, true, true) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第十八条　在红军文物保护单位的保护范围内，除本条例第十七条禁止的行为外，还禁止下列行为：
（一）刻划、涂污、损坏红军文物；
（二）刻划、涂污、损毁或者擅自移动红军文物保护单位标识和保护界桩；
（三）存放易燃、易爆、易腐蚀等危及红军文物安全的物品；
（四）葬坟、建窑、取土、采石、捞沙、开矿、毁林；
（五）损坏红军文物保护设施；
（六）翻爬、骑坐等亵渎、损害红军文物形象；
（七）红军文物保护单位的建筑物内设立娱乐场所；
（八）法律、法规禁止的其他行为。
禁止行为 · 「在红军文物保护单位的保护范围内，除本条例第十七条禁止的行为外，还禁止下列行为：」
-/
def check_05d6aa0fa83f_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_05d6aa0fa83f_18 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_05d6aa0fa83f_18 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_05d6aa0fa83f_18, and_assoc]
example : (check_05d6aa0fa83f_18 false false false false false false false false, check_05d6aa0fa83f_18 false false false false false false false true, check_05d6aa0fa83f_18 true false false false false false false false) =
    (false, true, true) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第二十九条　在进行建设工程或者在农业生产中，任何单位或者个人发现红军文物，应当立即停止建设或者生产，保护现场，立即报告当地县级人民政府文物行政主管部门。文物行政主管部门接到报告后，如无特殊情况，应当在二十四小时内赶赴现场，并在七日内提出处理意见。文物行政主管部门可以报请当地人民政府通知公安机关协助保护现场；发现重要文物的，应当立即上报国务院文物行政主管部门。
依照前款规定发现的红军文物属于国家所有，任何单位和个人不得哄抢、私分、藏匿。
日数余量 · 「七日内」
-/
def check_05d6aa0fa83f_29 := remaining .day 7
theorem rule_05d6aa0fa83f_29 (used : Nat) :
    (∃ r : Int, check_05d6aa0fa83f_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_05d6aa0fa83f_29 .day 6, check_05d6aa0fa83f_29 .day 7, check_05d6aa0fa83f_29 .day 8, check_05d6aa0fa83f_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第四十九条　违反本条例规定，擅自在红军文物保护单位的保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由市或者县级人民政府文物行政主管部门责令改正，并按照下列规定处罚：
（一）对全国重点文物保护单位造成严重后果的，处三十万元以上五十万元以下的罚款；
（二）对省级文物保护单位造成严重后果的，处二十万元以上三十万元以下的罚款；
（三）对市、县级文物保护单位造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_05d6aa0fa83f_49 := inBand 30000000 50000000
theorem rule_05d6aa0fa83f_49 (fen : Nat) :
    check_05d6aa0fa83f_49 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_05d6aa0fa83f_49 29999999, check_05d6aa0fa83f_49 30000000, check_05d6aa0fa83f_49 50000000, check_05d6aa0fa83f_49 50000001) =
    (false, true, true, false) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第五十条　违反本条例规定，工程设计方案未经批准在红军文物保护单位的建设控制地带内进行建设工程，破坏历史风貌的，由市或者县级人民政府文物行政主管部门责令改正，并按照下列规定处罚：
（一）对全国重点文物保护单位造成严重后果的，处三十万元以上五十万元以下的罚款；
（二）对省级文物保护单位造成严重后果的，处二十万元以上三十万元以下的罚款；
（三）对市、县级文物保护单位造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「三十万元以上五十万元以下的罚款」
-/
def check_05d6aa0fa83f_50 := inBand 30000000 50000000
theorem rule_05d6aa0fa83f_50 (fen : Nat) :
    check_05d6aa0fa83f_50 fen = true ↔ 30000000 ≤ fen ∧ fen - 30000000 ≤ 20000000 :=
  offset_iff 30000000 50000000 fen (by decide)
example : (check_05d6aa0fa83f_50 29999999, check_05d6aa0fa83f_50 30000000, check_05d6aa0fa83f_50 50000000, check_05d6aa0fa83f_50 50000001) =
    (false, true, true, false) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第五十二条　违反本条例规定，红军文物收藏单位未按照国家有关规定配备防火、防盗、防腐蚀、防自然损坏等保护设施，尚不构成犯罪的，由市或者县级人民政府文物行政主管部门责令改正，可以并处一万元以下的罚款；经责令改正后，仍不按照规定配备防火、防盗、防腐蚀、防自然损坏等保护设施的，处一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def check_05d6aa0fa83f_52 := inBand 1000000 2000000
theorem rule_05d6aa0fa83f_52 (fen : Nat) :
    check_05d6aa0fa83f_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_05d6aa0fa83f_52 999999, check_05d6aa0fa83f_52 1000000, check_05d6aa0fa83f_52 2000000, check_05d6aa0fa83f_52 2000001) =
    (false, true, true, false) := by decide

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文
第五十三条　本市各级人民政府和有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）挪用红军文物保护管理经费的；
（二）擅自修改红军文物保护规划的；
（三）未履行监督管理责任，造成严重后果的；
（四）发现违法行为不予查处的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「本市各级人民政府和有关部门违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_05d6aa0fa83f_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_05d6aa0fa83f_53 (x1 x2 x3 x4 x5 : Bool) :
    check_05d6aa0fa83f_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_05d6aa0fa83f_53, and_assoc]
example : (check_05d6aa0fa83f_53 false false false false false, check_05d6aa0fa83f_53 false false false false true, check_05d6aa0fa83f_53 true false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
