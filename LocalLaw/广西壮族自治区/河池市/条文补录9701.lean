import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第十一条（节选）　携犬乘坐小型出租车的，应当征得驾驶人同意。
应为事项正反记录核对
-/
def check_02590ca1111b_11 : Rule :=
  ⟨"携犬乘坐小型出租车的，", .duty, "征得驾驶人同意"⟩
theorem rule_02590ca1111b_11 (e : Evidence) :
    (review check_02590ca1111b_11 e = present check_02590ca1111b_11.mode ↔ eligible check_02590ca1111b_11 e ∧
      e.confirms check_02590ca1111b_11.conduct = .yes ∧ e.refutes check_02590ca1111b_11.conduct = .no) ∧
    (review check_02590ca1111b_11 e = absent check_02590ca1111b_11.mode ↔ eligible check_02590ca1111b_11 e ∧
      e.confirms check_02590ca1111b_11.conduct = .no ∧ e.refutes check_02590ca1111b_11.conduct = .yes) ∧
    (review check_02590ca1111b_11 e = .conflict ↔ eligible check_02590ca1111b_11 e ∧
      e.confirms check_02590ca1111b_11.conduct = .yes ∧ e.refutes check_02590ca1111b_11.conduct = .yes) :=
  outcomes check_02590ca1111b_11 e
example : tests check_02590ca1111b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第十三条（节选）　闲置或者待建用地的使用人、管理人应当在临街一侧设置外观与周边环境相协调的围墙、围挡，并定期进行管护，确保安全、整洁，不影响行人的正常通行。
应为事项正反记录核对
-/
def check_95c5dd905a4d_13 : Rule :=
  ⟨"闲置或者待建用地的使用人、管理人", .duty, "在临街一侧设置外观与周边环境相协调的围墙、围挡，并定期进行管护，确保安全、整洁，不影响行人的正常通行"⟩
theorem rule_95c5dd905a4d_13 (e : Evidence) :
    (review check_95c5dd905a4d_13 e = present check_95c5dd905a4d_13.mode ↔ eligible check_95c5dd905a4d_13 e ∧
      e.confirms check_95c5dd905a4d_13.conduct = .yes ∧ e.refutes check_95c5dd905a4d_13.conduct = .no) ∧
    (review check_95c5dd905a4d_13 e = absent check_95c5dd905a4d_13.mode ↔ eligible check_95c5dd905a4d_13 e ∧
      e.confirms check_95c5dd905a4d_13.conduct = .no ∧ e.refutes check_95c5dd905a4d_13.conduct = .yes) ∧
    (review check_95c5dd905a4d_13 e = .conflict ↔ eligible check_95c5dd905a4d_13 e ∧
      e.confirms check_95c5dd905a4d_13.conduct = .yes ∧ e.refutes check_95c5dd905a4d_13.conduct = .yes) :=
  outcomes check_95c5dd905a4d_13 e
example : tests check_95c5dd905a4d_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第十九条（节选）　运输企业或者个人应当在施工场地出入口配备管理人员，监督运输车辆的冲洗和密闭装置的使用，督促驾驶员规范使用运输车辆行驶记录、卫星定位等电子装置，安全文明行驶。
应为事项正反记录核对
-/
def check_409349986b61_19 : Rule :=
  ⟨"运输企业或者个人", .duty, "在施工场地出入口配备管理人员，监督运输车辆的冲洗和密闭装置的使用，督促驾驶员规范使用运输车辆行驶记录、卫星定位等电子装置，安全文明行驶"⟩
theorem rule_409349986b61_19 (e : Evidence) :
    (review check_409349986b61_19 e = present check_409349986b61_19.mode ↔ eligible check_409349986b61_19 e ∧
      e.confirms check_409349986b61_19.conduct = .yes ∧ e.refutes check_409349986b61_19.conduct = .no) ∧
    (review check_409349986b61_19 e = absent check_409349986b61_19.mode ↔ eligible check_409349986b61_19 e ∧
      e.confirms check_409349986b61_19.conduct = .no ∧ e.refutes check_409349986b61_19.conduct = .yes) ∧
    (review check_409349986b61_19 e = .conflict ↔ eligible check_409349986b61_19 e ∧
      e.confirms check_409349986b61_19.conduct = .yes ∧ e.refutes check_409349986b61_19.conduct = .yes) :=
  outcomes check_409349986b61_19 e
example : tests check_409349986b61_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第三条（节选）　文明行为促进工作应当以提升人民群众获得感、幸福感、安全感为目标，以铸牢中华民族共同体意识为主线，贯穿本市经济、政治、文化、社会和生态文明建设各方面和全过程，实行全面、协调、常态和长效的推动机制。
应为事项正反记录核对
-/
def check_7d17ccbfc9fd_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "以提升人民群众获得感、幸福感、安全感为目标，以铸牢中华民族共同体意识为主线，贯穿本市经济、政治、文化、社会和生态文明建设各方面和全过程，实行全面、协调、常态和长效的推动机制"⟩
theorem rule_7d17ccbfc9fd_3 (e : Evidence) :
    (review check_7d17ccbfc9fd_3 e = present check_7d17ccbfc9fd_3.mode ↔ eligible check_7d17ccbfc9fd_3 e ∧
      e.confirms check_7d17ccbfc9fd_3.conduct = .yes ∧ e.refutes check_7d17ccbfc9fd_3.conduct = .no) ∧
    (review check_7d17ccbfc9fd_3 e = absent check_7d17ccbfc9fd_3.mode ↔ eligible check_7d17ccbfc9fd_3 e ∧
      e.confirms check_7d17ccbfc9fd_3.conduct = .no ∧ e.refutes check_7d17ccbfc9fd_3.conduct = .yes) ∧
    (review check_7d17ccbfc9fd_3 e = .conflict ↔ eligible check_7d17ccbfc9fd_3 e ∧
      e.confirms check_7d17ccbfc9fd_3.conduct = .yes ∧ e.refutes check_7d17ccbfc9fd_3.conduct = .yes) :=
  outcomes check_7d17ccbfc9fd_3 e
example : tests check_7d17ccbfc9fd_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六十四条（节选）　地方性法规部分条文修改的，应当公布新的文本。
应为事项正反记录核对
-/
def check_905f717b5231_64 : Rule :=
  ⟨"地方性法规部分条文修改的，", .duty, "公布新的文本"⟩
theorem rule_905f717b5231_64 (e : Evidence) :
    (review check_905f717b5231_64 e = present check_905f717b5231_64.mode ↔ eligible check_905f717b5231_64 e ∧
      e.confirms check_905f717b5231_64.conduct = .yes ∧ e.refutes check_905f717b5231_64.conduct = .no) ∧
    (review check_905f717b5231_64 e = absent check_905f717b5231_64.mode ↔ eligible check_905f717b5231_64 e ∧
      e.confirms check_905f717b5231_64.conduct = .no ∧ e.refutes check_905f717b5231_64.conduct = .yes) ∧
    (review check_905f717b5231_64 e = .conflict ↔ eligible check_905f717b5231_64 e ∧
      e.confirms check_905f717b5231_64.conduct = .yes ∧ e.refutes check_905f717b5231_64.conduct = .yes) :=
  outcomes check_905f717b5231_64 e
example : tests check_905f717b5231_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
