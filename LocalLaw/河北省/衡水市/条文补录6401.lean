import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十条（节选）　鼓励海绵城市设施运行维护管理单位利用数字化、智慧化手段加强对海绵城市设施的运行维护。
单项政策用词核对
-/
def check_a9f786702985_20 : Rule :=
  ⟨"", "海绵城市设施运行维护管理单位利用数字化、智慧化手段加强对海绵城市设施的运行维护", .encourage, none⟩
theorem rule_a9f786702985_20 (e : Evidence) (t : Term) :
    review check_a9f786702985_20 e t = .stated ↔
    e.applies check_a9f786702985_20 = .yes ∧ e.matchesTopic check_a9f786702985_20 = .yes ∧
    (t = check_a9f786702985_20.main ∨ check_a9f786702985_20.paired = some t) :=
  stated_iff check_a9f786702985_20 e t
example : tests check_a9f786702985_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
