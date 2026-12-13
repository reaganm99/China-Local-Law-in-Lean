import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第八条（节选）　市、县（市、区）人民政府及其相关部门应当利用广播、电视、报刊、互联网、新媒体和户外广告等媒体，采取推介会、报告会、展览会和专栏等形式，开展宣传活动，提升“景德镇制”陶瓷的公众认知度。
同一义务下的连续要求记录
-/
def check_efecfacbb795_8 : Rule :=
  ⟨"市、县（市、区）人民政府及其相关部门", ["利用广播、电视、报刊、互联网、新媒体和户外广告等媒体", "采取推介会、报告会、展览会和专栏等形式", "开展宣传活动", "提升“景德镇制”陶瓷的公众认知度"]⟩
theorem rule_efecfacbb795_8 (e : Evidence) :
    complete check_efecfacbb795_8 e = true ↔ e.sameCase = true ∧ e.context check_efecfacbb795_8.subject = .yes ∧
      (∃ a ∈ check_efecfacbb795_8.actions, documented check_efecfacbb795_8 e a = true) ∧
      ∀ a ∈ check_efecfacbb795_8.actions, e.applicable a = .no ∨ documented check_efecfacbb795_8 e a = true :=
  complete_iff check_efecfacbb795_8 e
set_option maxRecDepth 4096 in
example : tests check_efecfacbb795_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
