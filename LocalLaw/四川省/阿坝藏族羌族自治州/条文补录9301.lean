import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十八条（节选）　自治州人民政府在法定权限内，可以就城乡建设与管理、环境保护、历史文化保护等方面的下列事项制定规章：(一)为执行法律、行政法规、地方性法规的规定需要制定规章的事项；(二)属于本行政区域的具体行政管理事项。
按项核对可选方式
-/
def check_73c48b1aaf1b_48 : Rule :=
  ⟨"自治州人民政府在法定权限内，可以就城乡建设与管理、环境保护、历史文化保护等方面的下列事项制定规章：", .option, ["为执行法律、行政法规、地方性法规的规定需要制定规章的事项", "属于本行政区域的具体行政管理事项"]⟩
theorem rule_73c48b1aaf1b_48 (i : Nat) (e : Evidence) :
    review check_73c48b1aaf1b_48 i e = positive check_73c48b1aaf1b_48.mode ↔
    e.scope check_73c48b1aaf1b_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73c48b1aaf1b_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_73c48b1aaf1b_48 i e
example : tests check_73c48b1aaf1b_48 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
