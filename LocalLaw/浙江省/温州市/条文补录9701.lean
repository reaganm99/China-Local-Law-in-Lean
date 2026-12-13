import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第八条（节选）　组织国土空间详细规划编制应当就规划涉及的全民健身设施用地安排征求体育行政部门意见。
应为事项正反记录核对
-/
def check_3a8e44e9d056_8 : Rule :=
  ⟨"组织国土空间详细规划编制", .duty, "就规划涉及的全民健身设施用地安排征求体育行政部门意见"⟩
theorem rule_3a8e44e9d056_8 (e : Evidence) :
    (review check_3a8e44e9d056_8 e = present check_3a8e44e9d056_8.mode ↔ eligible check_3a8e44e9d056_8 e ∧
      e.confirms check_3a8e44e9d056_8.conduct = .yes ∧ e.refutes check_3a8e44e9d056_8.conduct = .no) ∧
    (review check_3a8e44e9d056_8 e = absent check_3a8e44e9d056_8.mode ↔ eligible check_3a8e44e9d056_8 e ∧
      e.confirms check_3a8e44e9d056_8.conduct = .no ∧ e.refutes check_3a8e44e9d056_8.conduct = .yes) ∧
    (review check_3a8e44e9d056_8 e = .conflict ↔ eligible check_3a8e44e9d056_8 e ∧
      e.confirms check_3a8e44e9d056_8.conduct = .yes ∧ e.refutes check_3a8e44e9d056_8.conduct = .yes) :=
  outcomes check_3a8e44e9d056_8 e
example : tests check_3a8e44e9d056_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十四条（节选）　编制或者修改国土空间详细规划、村庄规划涉及预留或者调整教育设施规划用地的，应当征求编制教育设施布局专项规划的教育主管部门的意见，并在规划报批时说明相关意见采纳情况。
应为事项正反记录核对
-/
def check_3a601538e98a_14 : Rule :=
  ⟨"编制或者修改国土空间详细规划、村庄规划涉及预留或者调整教育设施规划用地的，", .duty, "征求编制教育设施布局专项规划的教育主管部门的意见，并在规划报批时说明相关意见采纳情况"⟩
theorem rule_3a601538e98a_14 (e : Evidence) :
    (review check_3a601538e98a_14 e = present check_3a601538e98a_14.mode ↔ eligible check_3a601538e98a_14 e ∧
      e.confirms check_3a601538e98a_14.conduct = .yes ∧ e.refutes check_3a601538e98a_14.conduct = .no) ∧
    (review check_3a601538e98a_14 e = absent check_3a601538e98a_14.mode ↔ eligible check_3a601538e98a_14 e ∧
      e.confirms check_3a601538e98a_14.conduct = .no ∧ e.refutes check_3a601538e98a_14.conduct = .yes) ∧
    (review check_3a601538e98a_14 e = .conflict ↔ eligible check_3a601538e98a_14 e ∧
      e.confirms check_3a601538e98a_14.conduct = .yes ∧ e.refutes check_3a601538e98a_14.conduct = .yes) :=
  outcomes check_3a601538e98a_14 e
example : tests check_3a601538e98a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第十条（节选）　业主组织、物业服务人、建设单位以及街道办事处、乡镇人民政府等依照本条例的规定向业主负有信息公开义务的，应当以书面形式在物业管理区域主要出入口、公示栏、物业服务用房等显著位置公示，或者按照业主大会议事规则、管理规约规定的其他方式公开。
应为事项正反记录核对
-/
def check_a02c5e47175c_10 : Rule :=
  ⟨"业主组织、物业服务人、建设单位以及街道办事处、乡镇人民政府等依照本条例的规定向业主负有信息公开义务的，", .duty, "以书面形式在物业管理区域主要出入口、公示栏、物业服务用房等显著位置公示，或者按照业主大会议事规则、管理规约规定的其他方式公开"⟩
theorem rule_a02c5e47175c_10 (e : Evidence) :
    (review check_a02c5e47175c_10 e = present check_a02c5e47175c_10.mode ↔ eligible check_a02c5e47175c_10 e ∧
      e.confirms check_a02c5e47175c_10.conduct = .yes ∧ e.refutes check_a02c5e47175c_10.conduct = .no) ∧
    (review check_a02c5e47175c_10 e = absent check_a02c5e47175c_10.mode ↔ eligible check_a02c5e47175c_10 e ∧
      e.confirms check_a02c5e47175c_10.conduct = .no ∧ e.refutes check_a02c5e47175c_10.conduct = .yes) ∧
    (review check_a02c5e47175c_10 e = .conflict ↔ eligible check_a02c5e47175c_10 e ∧
      e.confirms check_a02c5e47175c_10.conduct = .yes ∧ e.refutes check_a02c5e47175c_10.conduct = .yes) :=
  outcomes check_a02c5e47175c_10 e
example : tests check_a02c5e47175c_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第四十九条（节选）　其设置应当相对独立、布局合理，具备通风、采光条件和水、电使用功能。
应为事项正反记录核对
-/
def check_a02c5e47175c_49 : Rule :=
  ⟨"其设置", .duty, "相对独立、布局合理，具备通风、采光条件和水、电使用功能"⟩
theorem rule_a02c5e47175c_49 (e : Evidence) :
    (review check_a02c5e47175c_49 e = present check_a02c5e47175c_49.mode ↔ eligible check_a02c5e47175c_49 e ∧
      e.confirms check_a02c5e47175c_49.conduct = .yes ∧ e.refutes check_a02c5e47175c_49.conduct = .no) ∧
    (review check_a02c5e47175c_49 e = absent check_a02c5e47175c_49.mode ↔ eligible check_a02c5e47175c_49 e ∧
      e.confirms check_a02c5e47175c_49.conduct = .no ∧ e.refutes check_a02c5e47175c_49.conduct = .yes) ∧
    (review check_a02c5e47175c_49 e = .conflict ↔ eligible check_a02c5e47175c_49 e ∧
      e.confirms check_a02c5e47175c_49.conduct = .yes ∧ e.refutes check_a02c5e47175c_49.conduct = .yes) :=
  outcomes check_a02c5e47175c_49 e
example : tests check_a02c5e47175c_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十六条（节选）　物业专项维修资金可以由物业专项维修资金管理机构代行管理或者根据业主共同决定实施自主管理。
可选事项正反记录核对
-/
def check_a02c5e47175c_56 : Rule :=
  ⟨"物业专项维修资金", .choice, "由物业专项维修资金管理机构代行管理或者根据业主共同决定实施自主管理"⟩
theorem rule_a02c5e47175c_56 (e : Evidence) :
    (review check_a02c5e47175c_56 e = present check_a02c5e47175c_56.mode ↔ eligible check_a02c5e47175c_56 e ∧
      e.confirms check_a02c5e47175c_56.conduct = .yes ∧ e.refutes check_a02c5e47175c_56.conduct = .no) ∧
    (review check_a02c5e47175c_56 e = absent check_a02c5e47175c_56.mode ↔ eligible check_a02c5e47175c_56 e ∧
      e.confirms check_a02c5e47175c_56.conduct = .no ∧ e.refutes check_a02c5e47175c_56.conduct = .yes) ∧
    (review check_a02c5e47175c_56 e = .conflict ↔ eligible check_a02c5e47175c_56 e ∧
      e.confirms check_a02c5e47175c_56.conduct = .yes ∧ e.refutes check_a02c5e47175c_56.conduct = .yes) :=
  outcomes check_a02c5e47175c_56 e
example : tests check_a02c5e47175c_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
