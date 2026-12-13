import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第二十三条（节选）　鼓励养老服务机构、社会工作机构或者其他专业机构，为失能老年人家庭提供下列支持服务：（一）家庭照护知识和技能培训；（二）心理健康咨询和健康管理；（三）其他有助于支持家庭承担养老功能的服务。
按项核对政策支持
-/
def check_c051385cd0d4_23 : Rule :=
  ⟨"鼓励养老服务机构、社会工作机构或者其他专业机构，为失能老年人家庭提供下列支持服务：", .support, ["家庭照护知识和技能培训", "心理健康咨询和健康管理", "其他有助于支持家庭承担养老功能的服务"]⟩
theorem rule_c051385cd0d4_23 (i : Nat) (e : Evidence) :
    review check_c051385cd0d4_23 i e = positive check_c051385cd0d4_23.mode ↔
    e.scope check_c051385cd0d4_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c051385cd0d4_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c051385cd0d4_23 i e
example : tests check_c051385cd0d4_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
