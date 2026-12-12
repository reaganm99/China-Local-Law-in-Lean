import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十四条（节选）　鼓励整理、研究和利用历史文化资源，加强对莆仙戏、莆仙方言、传统节日、特色民俗、传统工艺、名人故居、地名文化等的研究记录工作，传承和弘扬优秀传统文化。
单项政策用词核对
-/
def check_13d559671429_24 : Rule :=
  ⟨"", "整理、研究和利用历史文化资源，加强对莆仙戏、莆仙方言、传统节日、特色民俗、传统工艺、名人故居、地名文化等的研究记录工作，传承和弘扬优秀传统文化", .encourage, none⟩
theorem rule_13d559671429_24 (e : Evidence) (t : Term) :
    review check_13d559671429_24 e t = .stated ↔
    e.applies check_13d559671429_24 = .yes ∧ e.matchesTopic check_13d559671429_24 = .yes ∧
    (t = check_13d559671429_24.main ∨ check_13d559671429_24.paired = some t) :=
  stated_iff check_13d559671429_24 e t
example : tests check_13d559671429_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第六条（节选）　鼓励开展园林式居住区、园林式单位等创建活动。
单项政策用词核对
-/
def check_11ff289ebeb2_6 : Rule :=
  ⟨"", "开展园林式居住区、园林式单位等创建活动", .encourage, none⟩
theorem rule_11ff289ebeb2_6 (e : Evidence) (t : Term) :
    review check_11ff289ebeb2_6 e t = .stated ↔
    e.applies check_11ff289ebeb2_6 = .yes ∧ e.matchesTopic check_11ff289ebeb2_6 = .yes ∧
    (t = check_11ff289ebeb2_6.main ∨ check_11ff289ebeb2_6.paired = some t) :=
  stated_iff check_11ff289ebeb2_6 e t
example : tests check_11ff289ebeb2_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
