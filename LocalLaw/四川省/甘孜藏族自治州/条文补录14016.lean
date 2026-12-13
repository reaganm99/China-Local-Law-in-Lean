import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十四条（节选）　传统村落保护与利用规划应当符合传统村落实际，具体包括以下内容：（一）保护原则、保护内容和保护范围；（二）传统建筑保护措施，建设控制地带新建、改建、扩建建（构）筑物风貌改造；（三）文化遗产的保护与利用和传承等措施；（四）红色资源保护传承等措施；（五）配套基础设施、公共服务设施、防灾防火措施；（六）分期保护与利用实施方案；（七）村落发展定位及发展途径；（八）其他纳入规划的内容。
按项核对办理要求
-/
def check_1a9fd1a0ccfc_14 : Rule :=
  ⟨"传统村落保护与利用规划应当符合传统村落实际，具体包括以下内容：", .duty, ["保护原则、保护内容和保护范围", "传统建筑保护措施，建设控制地带新建、改建、扩建建（构）筑物风貌改造", "文化遗产的保护与利用和传承等措施", "红色资源保护传承等措施", "配套基础设施、公共服务设施、防灾防火措施", "分期保护与利用实施方案", "村落发展定位及发展途径", "其他纳入规划的内容"]⟩
theorem rule_1a9fd1a0ccfc_14 (i : Nat) (e : Evidence) :
    review check_1a9fd1a0ccfc_14 i e = positive check_1a9fd1a0ccfc_14.mode ↔
    e.scope check_1a9fd1a0ccfc_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a9fd1a0ccfc_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a9fd1a0ccfc_14 i e
example : tests check_1a9fd1a0ccfc_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
