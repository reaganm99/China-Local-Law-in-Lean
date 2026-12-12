import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第九条（节选）　倡导通过净菜上市、改进食品加工工艺、适当点餐、光盘行动、剩餐打包等方式引导餐厨垃圾源头减量。
单项政策用词核对
-/
def check_5d81d5b50af1_9 : Rule :=
  ⟨"", "通过净菜上市、改进食品加工工艺、适当点餐、光盘行动、剩餐打包等方式引导餐厨垃圾源头减量", .advocate, none⟩
theorem rule_5d81d5b50af1_9 (e : Evidence) (t : Term) :
    review check_5d81d5b50af1_9 e t = .stated ↔
    e.applies check_5d81d5b50af1_9 = .yes ∧ e.matchesTopic check_5d81d5b50af1_9 = .yes ∧
    (t = check_5d81d5b50af1_9.main ∨ check_5d81d5b50af1_9.paired = some t) :=
  stated_iff check_5d81d5b50af1_9 e t
example : tests check_5d81d5b50af1_9 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
