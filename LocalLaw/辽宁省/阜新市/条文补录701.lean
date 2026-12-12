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

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将气象灾害防灾减灾纳入基层网格化管理，并确定人员，做好气象灾害监测设施、预警信息传播设施的日常维护，协助气象主管机构和应急管理等主管部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_8191661c3847_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将气象灾害防灾减灾纳入基层网格化管理，并确定人员，做好气象灾害监测设施、预警信息传播设施的日常维护，协助气象主管机构和应急管理等主管部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_8191661c3847_4 (xs : List Entry) :
    review check_8191661c3847_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8191661c3847_4 x :=
  witness _ _
example : tests check_8191661c3847_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第九条（节选）　各级人民政府应当根据本地气象灾害特点，组织开展气象灾害应急演练，提高应急救援能力。
各级职责
-/
def check_8191661c3847_9 : Rule := ⟨.localLevels, "各级人民政府", "根据本地气象灾害特点，组织开展气象灾害应急演练，提高应急救援能力", false⟩
theorem rule_8191661c3847_9 (xs : List Entry) :
    review check_8191661c3847_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8191661c3847_9 x :=
  witness _ _
example : tests check_8191661c3847_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十一条（节选）　任何单位和个人不得损毁、擅自移动防沙治沙管护设施或者标志。
普遍禁止
-/
def check_b8d03d69c54a_11 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动防沙治沙管护设施或者标志", true⟩
theorem rule_b8d03d69c54a_11 (xs : List Entry) :
    review check_b8d03d69c54a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8d03d69c54a_11 x :=
  witness _ _
example : tests check_b8d03d69c54a_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
