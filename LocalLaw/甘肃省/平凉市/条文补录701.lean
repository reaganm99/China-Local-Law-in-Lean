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

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十三条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护标牌以及其他保护设施。
普遍禁止
-/
def check_a498fa4a2b5b_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护标牌以及其他保护设施", true⟩
theorem rule_a498fa4a2b5b_23 (xs : List Entry) :
    review check_a498fa4a2b5b_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a498fa4a2b5b_23 x :=
  witness _ _
example : tests check_a498fa4a2b5b_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照各自职责做好文明行为的宣传、落实等工作。
乡镇和街道职责
-/
def check_b9227ab85a19_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自职责做好文明行为的宣传、落实等工作", false⟩
theorem rule_b9227ab85a19_6 (xs : List Entry) :
    review check_b9227ab85a19_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9227ab85a19_6 x :=
  witness _ _
example : tests check_b9227ab85a19_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合并指导协调村（居）民委员会，做好本辖区内机动车停车相关工作。
乡镇和街道职责
-/
def check_32af51031136_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合并指导协调村（居）民委员会，做好本辖区内机动车停车相关工作", false⟩
theorem rule_32af51031136_4 (xs : List Entry) :
    review check_32af51031136_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32af51031136_4 x :=
  witness _ _
example : tests check_32af51031136_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第六条（节选）　居（村）民委员会应当协助、配合街道办事处（城市社区管理委员会）或者乡（镇）人民政府开展物业管理的相关工作。
村居委员会职责
-/
def check_a9ee6ca36ba4_6 : Rule := ⟨.committees, "居（村）民委员会", "协助、配合街道办事处（城市社区管理委员会）或者乡（镇）人民政府开展物业管理的相关工作", false⟩
theorem rule_a9ee6ca36ba4_6 (xs : List Entry) :
    review check_a9ee6ca36ba4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9ee6ca36ba4_6 x :=
  witness _ _
example : tests check_a9ee6ca36ba4_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
