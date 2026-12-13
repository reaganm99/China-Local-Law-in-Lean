import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文节选
第二十六条（节选）　倡导文明健康绿色环保生活方式，鼓励和支持下列行为：（一）节约粮食和水、电、油、气等资源，减少塑料袋、一次性用品的使用；（二）讲究饮食卫生，使用公勺公筷；适度点餐取餐，践行光盘行动；遵守餐桌礼仪，不强行劝酒，猜拳行令不能影响他人就餐；（三）节俭办婚事，不搞恶俗婚闹；从简办丧事，节地生态安葬，文明祭祀；（四）优先选择步行、骑自行车、乘坐公共交通工具等方式出行；（五）培养运动、音乐、阅读等良好的兴趣爱好，不吸烟、不酗酒；（六）其他文明健康绿色环保生活的行为。
列举事项的分项归属
-/
def check_ca1911cce052_26 : Rule :=
  ⟨"倡导文明健康绿色环保生活方式，鼓励和支持下列行为：", .candidate, ["节约粮食和水、电、油、气等资源，减少塑料袋、一次性用品的使用", "讲究饮食卫生，使用公勺公筷；适度点餐取餐，践行光盘行动；遵守餐桌礼仪，不强行劝酒，猜拳行令不能影响他人就餐", "节俭办婚事，不搞恶俗婚闹；从简办丧事，节地生态安葬，文明祭祀", "优先选择步行、骑自行车、乘坐公共交通工具等方式出行", "培养运动、音乐、阅读等良好的兴趣爱好，不吸烟、不酗酒", "其他文明健康绿色环保生活的行为"]⟩
theorem rule_ca1911cce052_26 (e : Evidence) :
    confirmed check_ca1911cce052_26 e = true ↔ e.sameCase = true ∧ e.common check_ca1911cce052_26.head = .yes ∧
      (∃ s ∈ check_ca1911cce052_26.items, matched check_ca1911cce052_26 e s = true) ∧
      (requiresAll check_ca1911cce052_26.mode = true → ∀ s ∈ check_ca1911cce052_26.items, accounted check_ca1911cce052_26 e s = true) :=
  confirmed_iff check_ca1911cce052_26 e
set_option maxRecDepth 4096 in
example : tests check_ca1911cce052_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
