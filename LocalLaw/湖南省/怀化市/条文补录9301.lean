import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十六条（节选）　倡导下列健康生活文明行为：（一）用餐使用公筷公勺，不酗酒，不浪费；（二）绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行；（三）低碳生活，节约水、电、气等资源；（四）养成垃圾分类收集、投放的习惯；（五）参与全民阅读、健身活动；（六）其他健康生活行为。
按项核对政策支持
-/
def check_14cdf8b422bc_16 : Rule :=
  ⟨"倡导下列健康生活文明行为：", .support, ["用餐使用公筷公勺，不酗酒，不浪费", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行", "低碳生活，节约水、电、气等资源", "养成垃圾分类收集、投放的习惯", "参与全民阅读、健身活动", "其他健康生活行为"]⟩
theorem rule_14cdf8b422bc_16 (i : Nat) (e : Evidence) :
    review check_14cdf8b422bc_16 i e = positive check_14cdf8b422bc_16.mode ↔
    e.scope check_14cdf8b422bc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14cdf8b422bc_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14cdf8b422bc_16 i e
example : tests check_14cdf8b422bc_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第十七条（节选）　倡导下列家庭文明行为：（一）培育传承优良家教家风家训，做到互敬互爱、平等相待、和睦相处；（二）孝敬父母长辈，爱幼护幼育幼，弘扬敬老爱幼传统美德；（三）文明节俭办理婚丧喜庆等事宜，摒弃高价彩礼、低俗婚闹等陈规陋习；（四）其他家庭文明行为。
按项核对政策支持
-/
def check_14cdf8b422bc_17 : Rule :=
  ⟨"倡导下列家庭文明行为：", .support, ["培育传承优良家教家风家训，做到互敬互爱、平等相待、和睦相处", "孝敬父母长辈，爱幼护幼育幼，弘扬敬老爱幼传统美德", "文明节俭办理婚丧喜庆等事宜，摒弃高价彩礼、低俗婚闹等陈规陋习", "其他家庭文明行为"]⟩
theorem rule_14cdf8b422bc_17 (i : Nat) (e : Evidence) :
    review check_14cdf8b422bc_17 i e = positive check_14cdf8b422bc_17.mode ↔
    e.scope check_14cdf8b422bc_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14cdf8b422bc_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14cdf8b422bc_17 i e
example : tests check_14cdf8b422bc_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
