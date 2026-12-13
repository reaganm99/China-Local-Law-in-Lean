import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第十九条（节选）　万峰湖保护区除第十八条规定的禁止行为外，还应当禁止下列违法行为：（一）船舶未配备相应的防污设备和器材，或者未持有合法有效的防止水域环境污染的证书与文书；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aa39033faa96_19 : Rule :=
  ⟨"万峰湖保护区除第十八条规定的禁止行为外，还应当禁止下列违法行为", .includeItem, ["船舶未配备相应的防污设备和器材，或者未持有合法有效的防止水域环境污染的证书与文书"]⟩
theorem rule_aa39033faa96_19 (e : Evidence) :
    review check_aa39033faa96_19 1 e = positive check_aa39033faa96_19.mode ↔
    e.scope check_aa39033faa96_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aa39033faa96_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aa39033faa96_19 1 e
set_option maxRecDepth 4096 in
example : tests check_aa39033faa96_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aa39033faa96_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
