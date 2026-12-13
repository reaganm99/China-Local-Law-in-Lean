import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第三十条（节选）　乡镇人民政府以及市、县（市、区）人民政府农业农村、自然资源、住房城乡建设等有关主管部门应当按照土地管理、城乡规划、建筑管理等有关法律法规规定，对本条例实施前违法建设的农村住房依法予以整治。
同一义务下的连续要求记录
-/
def check_a48e59a5e5f7_30 : Rule :=
  ⟨"乡镇人民政府以及市、县（市、区）人民政府农业农村、自然资源、住房城乡建设等有关主管部门", ["按照土地管理、城乡规划、建筑管理等有关法律法规规定", "对本条例实施前违法建设的农村住房依法予以整治"]⟩
theorem rule_a48e59a5e5f7_30 (e : Evidence) :
    complete check_a48e59a5e5f7_30 e = true ↔ e.sameCase = true ∧ e.context check_a48e59a5e5f7_30.subject = .yes ∧
      (∃ a ∈ check_a48e59a5e5f7_30.actions, documented check_a48e59a5e5f7_30 e a = true) ∧
      ∀ a ∈ check_a48e59a5e5f7_30.actions, e.applicable a = .no ∨ documented check_a48e59a5e5f7_30 e a = true :=
  complete_iff check_a48e59a5e5f7_30 e
set_option maxRecDepth 4096 in
example : tests check_a48e59a5e5f7_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
