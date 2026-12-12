import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第三条（节选）　提倡十八周岁至五十五周岁的健康公民自愿无偿献血。
单项政策用词核对
-/
def check_05b12bb88ba2_3 : Rule :=
  ⟨"", "十八周岁至五十五周岁的健康公民自愿无偿献血", .promote, none⟩
theorem rule_05b12bb88ba2_3 (e : Evidence) (t : Term) :
    review check_05b12bb88ba2_3 e t = .stated ↔
    e.applies check_05b12bb88ba2_3 = .yes ∧ e.matchesTopic check_05b12bb88ba2_3 = .yes ∧
    (t = check_05b12bb88ba2_3.main ∨ check_05b12bb88ba2_3.paired = some t) :=
  stated_iff check_05b12bb88ba2_3 e t
example : tests check_05b12bb88ba2_3 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第十六条（节选）　鼓励和支持新闻媒体对利用餐厨垃圾提炼、加工、销售食用油脂及其他违法回收和处置餐厨垃圾危害食品安全的行为进行舆论监督。
两项政策用词核对
-/
def check_b7b60aeb3e06_16 : Rule :=
  ⟨"", "新闻媒体对利用餐厨垃圾提炼、加工、销售食用油脂及其他违法回收和处置餐厨垃圾危害食品安全的行为进行舆论监督", .encourage, (some .support)⟩
theorem rule_b7b60aeb3e06_16 (e : Evidence) (t : Term) :
    review check_b7b60aeb3e06_16 e t = .stated ↔
    e.applies check_b7b60aeb3e06_16 = .yes ∧ e.matchesTopic check_b7b60aeb3e06_16 = .yes ∧
    (t = check_b7b60aeb3e06_16.main ∨ check_b7b60aeb3e06_16.paired = some t) :=
  stated_iff check_b7b60aeb3e06_16 e t
example : tests check_b7b60aeb3e06_16 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
