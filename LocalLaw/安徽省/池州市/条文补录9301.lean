import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十三条（节选）　饮食服务业的经营者应当依法安装和使用下列与其经营规模相匹配的餐饮油烟污染防治设施：（一）油烟、废气净化装置；（二）专门的油烟、废气排放通道；（三）异味处理设施。
按项核对办理要求
-/
def check_9ddf1a8e5ec8_33 : Rule :=
  ⟨"饮食服务业的经营者应当依法安装和使用下列与其经营规模相匹配的餐饮油烟污染防治设施：", .duty, ["油烟、废气净化装置", "专门的油烟、废气排放通道", "异味处理设施"]⟩
theorem rule_9ddf1a8e5ec8_33 (i : Nat) (e : Evidence) :
    review check_9ddf1a8e5ec8_33 i e = positive check_9ddf1a8e5ec8_33.mode ↔
    e.scope check_9ddf1a8e5ec8_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ddf1a8e5ec8_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ddf1a8e5ec8_33 i e
example : tests check_9ddf1a8e5ec8_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
