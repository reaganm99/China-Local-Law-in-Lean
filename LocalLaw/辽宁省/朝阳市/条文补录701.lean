import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第二十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志。
普遍禁止
-/
def check_5a7a2972cd09_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志", true⟩
theorem rule_5a7a2972cd09_24 (xs : List Entry) :
    review check_5a7a2972cd09_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a7a2972cd09_24 x :=
  witness _ _
example : tests check_5a7a2972cd09_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文节选
第二十九条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施及供热保护装置和供热安全警示识别标志。
普遍禁止
-/
def check_61d3247671f5_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施及供热保护装置和供热安全警示识别标志", true⟩
theorem rule_61d3247671f5_29 (xs : List Entry) :
    review check_61d3247671f5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61d3247671f5_29 x :=
  witness _ _
example : tests check_61d3247671f5_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第十七条（节选）　任何单位和个人都不得损害古树名木和大树。
普遍禁止
-/
def check_b64c880e607e_17 : Rule := ⟨.publicActors, "任何单位和个人都", "损害古树名木和大树", true⟩
theorem rule_b64c880e607e_17 (xs : List Entry) :
    review check_b64c880e607e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b64c880e607e_17 x :=
  witness _ _
example : tests check_b64c880e607e_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实。
乡镇和街道职责
-/
def check_7584c1216666_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实", false⟩
theorem rule_7584c1216666_5 (xs : List Entry) :
    review check_7584c1216666_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7584c1216666_5 x :=
  witness _ _
example : tests check_7584c1216666_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当确定人员，做好气象灾害监测设施和预警信息传播设施的日常维护，协助气象主管机构和有关部门开展气象灾害防御知识宣传、隐患排查、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_5f9258328499_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员，做好气象灾害监测设施和预警信息传播设施的日常维护，协助气象主管机构和有关部门开展气象灾害防御知识宣传、隐患排查、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_5f9258328499_4 (xs : List Entry) :
    review check_5f9258328499_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f9258328499_4 x :=
  witness _ _
example : tests check_5f9258328499_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十二条（节选）　任何单位和个人不得侵占、损毁和擅自移动气象灾害监测设施。
普遍禁止
-/
def check_5f9258328499_22 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁和擅自移动气象灾害监测设施", true⟩
theorem rule_5f9258328499_22 (xs : List Entry) :
    review check_5f9258328499_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f9258328499_22 x :=
  witness _ _
example : tests check_5f9258328499_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
