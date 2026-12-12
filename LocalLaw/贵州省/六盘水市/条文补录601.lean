import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十二条（节选）　已经建设的，应当按照风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_68ce973a0821_12 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划，逐步迁出", ""⟩
theorem rule_68ce973a0821_12 (e) :
    evaluate check_68ce973a0821_12 e = .opposed ↔ Violated check_68ce973a0821_12 e :=
  conflict_iff _ _
example : tests check_68ce973a0821_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第三十六条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈。
分句条件义务
-/
def check_d653614b330a_36 : Branch := ⟨.d, "对有关专门委员会的重要审议意见没有采纳的", "", "予以反馈", ""⟩
theorem rule_d653614b330a_36 (e) :
    evaluate check_d653614b330a_36 e = .opposed ↔ Violated check_d653614b330a_36 e :=
  conflict_iff _ _
example : tests check_d653614b330a_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第十一条（节选）　集中式饮用水水源保护区划定前，所在地人民政府应当按照有关规定对拟划定的水源保护区进行现场踏勘，确定污染源分布情况后制定污染源整治方案。
分句条件义务
-/
def check_057b76f6d51c_11 : Branch := ⟨.d, "集中式饮用水水源保护区划定前", "所在地人民政府", "按照有关规定对拟划定的水源保护区进行现场踏勘，确定污染源分布情况后制定污染源整治方案", ""⟩
theorem rule_057b76f6d51c_11 (e) :
    evaluate check_057b76f6d51c_11 e = .opposed ↔ Violated check_057b76f6d51c_11 e :=
  conflict_iff _ _
example : tests check_057b76f6d51c_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
