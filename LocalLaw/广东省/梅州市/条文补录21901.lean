import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十条（节选）　市、县（市、区）人民政府以及有关部门、单位探索推动与粤港澳大湾区的法治合作，为创新创业主体融湾发展提供法治保障：（一）支持粤港澳大湾区内地九市的律师事务所在梅州设立分所，吸引香港、澳门特别行政区律师事务所驻内地代表机构落户梅州，支持本地律师事务所与香港、澳门特别行政区律师事务所联营；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca920355f6b8_40 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门、单位探索推动与粤港澳大湾区的法治合作，为创新创业主体融湾发展提供法治保障", .includeItem, ["支持粤港澳大湾区内地九市的律师事务所在梅州设立分所，吸引香港、澳门特别行政区律师事务所驻内地代表机构落户梅州，支持本地律师事务所与香港、澳门特别行政区律师事务所联营"]⟩
theorem rule_ca920355f6b8_40 (e : Evidence) :
    review check_ca920355f6b8_40 1 e = positive check_ca920355f6b8_40.mode ↔
    e.scope check_ca920355f6b8_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca920355f6b8_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca920355f6b8_40 1 e
set_option maxRecDepth 4096 in
example : tests check_ca920355f6b8_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca920355f6b8_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
