import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十五条（节选）　鼓励和支持单位和个人采取下列有利于防沙治沙的措施：（一）修建水平梯田、鱼鳞坑、竹节壕等；（二）进行土壤改良；（三）实行乔灌草、多树种混合栽种；（四）其他有利于防沙治沙的措施。
按项核对政策支持
-/
def check_b8d03d69c54a_25 : Rule :=
  ⟨"鼓励和支持单位和个人采取下列有利于防沙治沙的措施：", .support, ["修建水平梯田、鱼鳞坑、竹节壕等", "进行土壤改良", "实行乔灌草、多树种混合栽种", "其他有利于防沙治沙的措施"]⟩
theorem rule_b8d03d69c54a_25 (i : Nat) (e : Evidence) :
    review check_b8d03d69c54a_25 i e = positive check_b8d03d69c54a_25.mode ↔
    e.scope check_b8d03d69c54a_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8d03d69c54a_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b8d03d69c54a_25 i e
example : tests check_b8d03d69c54a_25 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
