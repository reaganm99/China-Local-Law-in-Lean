import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十九条（节选）　鼓励公民崇尚文明健康生活方式，倡导下列行为：（一）节约水、电、气等资源，减少使用一次性塑料用品；（二）文明就餐，实行分餐制、使用公筷公勺，不强行劝酒、酗酒；（三）优先选择步行、骑车或者乘坐公共交通工具出行；（四）积极参与全民健身、全民阅读活动；（五）文明节俭操办喜丧事宜，抵制人情攀比、厚葬薄养、大操大办等陋习；（六）其他文明健康生活方式的行为。
按项核对政策支持
-/
def check_33408a3b4faf_19 : Rule :=
  ⟨"鼓励公民崇尚文明健康生活方式，倡导下列行为：", .support, ["节约水、电、气等资源，减少使用一次性塑料用品", "文明就餐，实行分餐制、使用公筷公勺，不强行劝酒、酗酒", "优先选择步行、骑车或者乘坐公共交通工具出行", "积极参与全民健身、全民阅读活动", "文明节俭操办喜丧事宜，抵制人情攀比、厚葬薄养、大操大办等陋习", "其他文明健康生活方式的行为"]⟩
theorem rule_33408a3b4faf_19 (i : Nat) (e : Evidence) :
    review check_33408a3b4faf_19 i e = positive check_33408a3b4faf_19.mode ↔
    e.scope check_33408a3b4faf_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33408a3b4faf_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33408a3b4faf_19 i e
example : tests check_33408a3b4faf_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第九条（节选）　曾随文化遗址名录中的遗址保护范围及建设控制地带，按下列规定执行：（一）列入省级以上文物保护单位的遗址，按照省人民政府划定并公布的区域执行；（二）列入市级和县级文物保护单位的遗址，分别按照市和县级人民政府划定并公布的区域执行；（三）尚未划定保护等级的遗址，按照所在地县级人民政府划定并公布的区域执行。
按项核对办理规定
-/
def check_8fa10b9555eb_9 : Rule :=
  ⟨"曾随文化遗址名录中的遗址保护范围及建设控制地带，按下列规定执行：", .standard, ["列入省级以上文物保护单位的遗址，按照省人民政府划定并公布的区域执行", "列入市级和县级文物保护单位的遗址，分别按照市和县级人民政府划定并公布的区域执行", "尚未划定保护等级的遗址，按照所在地县级人民政府划定并公布的区域执行"]⟩
theorem rule_8fa10b9555eb_9 (i : Nat) (e : Evidence) :
    review check_8fa10b9555eb_9 i e = positive check_8fa10b9555eb_9.mode ↔
    e.scope check_8fa10b9555eb_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fa10b9555eb_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8fa10b9555eb_9 i e
example : tests check_8fa10b9555eb_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
