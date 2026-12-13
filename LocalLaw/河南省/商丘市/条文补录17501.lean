import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十八条（节选）　禁止从事下列危害农田机井沟渠的行为：（一）侵占、损毁机井沟渠；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_436f31576348_18 : Rule :=
  ⟨"禁止从事下列危害农田机井沟渠的行为", .ban, ["侵占、损毁机井沟渠"]⟩
theorem rule_436f31576348_18 (e : Evidence) :
    review check_436f31576348_18 1 e = positive check_436f31576348_18.mode ↔
    e.scope check_436f31576348_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_436f31576348_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_436f31576348_18 1 e
set_option maxRecDepth 4096 in
example : tests check_436f31576348_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_436f31576348_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文节选
第十四条（节选）　在市区饮用水地下水源保护区内，除本条例第十二条、第十三条规定的禁止行为以外，还禁止以下行为：（一）利用渗井、渗坑、裂隙、溶洞等排放水污染物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_da10778a139f_14 : Rule :=
  ⟨"在市区饮用水地下水源保护区内，除本条例第十二条、第十三条规定的禁止行为以外，还禁止以下行为", .ban, ["利用渗井、渗坑、裂隙、溶洞等排放水污染物"]⟩
theorem rule_da10778a139f_14 (e : Evidence) :
    review check_da10778a139f_14 1 e = positive check_da10778a139f_14.mode ↔
    e.scope check_da10778a139f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da10778a139f_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_da10778a139f_14 1 e
set_option maxRecDepth 4096 in
example : tests check_da10778a139f_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_da10778a139f_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
