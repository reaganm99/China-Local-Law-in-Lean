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

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第九条（节选）　任何单位和个人都应当遵守城乡规划，服从规划管理。
普遍义务
-/
def check_e661935c6fa3_9 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守城乡规划，服从规划管理", false⟩
theorem rule_e661935c6fa3_9 (xs : List Entry) :
    review check_e661935c6fa3_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e661935c6fa3_9 x :=
  witness _ _
example : tests check_e661935c6fa3_9 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当在上级人民政府及其有关部门的指导下，组织、协调、配合本辖区内废弃食用菌包污染环境防治工作。
乡镇和街道职责
-/
def check_104cfee60a20_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在上级人民政府及其有关部门的指导下，组织、协调、配合本辖区内废弃食用菌包污染环境防治工作", false⟩
theorem rule_104cfee60a20_5 (xs : List Entry) :
    review check_104cfee60a20_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_104cfee60a20_5 x :=
  witness _ _
example : tests check_104cfee60a20_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_4fdea2e1b9e2_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的文明行为促进工作", false⟩
theorem rule_4fdea2e1b9e2_5 (xs : List Entry) :
    review check_4fdea2e1b9e2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fdea2e1b9e2_5 x :=
  witness _ _
example : tests check_4fdea2e1b9e2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
