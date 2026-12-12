import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第四条（节选）　鼓励和支持高等院校、科研院所、企业进行工业企业大气污染防治科学技术研究，推广先进适用的大气污染防治技术和装备，促进科技成果转化。
两项政策用词核对
-/
def check_cf4631e12b72_4 : Rule :=
  ⟨"", "高等院校、科研院所、企业进行工业企业大气污染防治科学技术研究，推广先进适用的大气污染防治技术和装备，促进科技成果转化", .encourage, (some .support)⟩
theorem rule_cf4631e12b72_4 (e : Evidence) (t : Term) :
    review check_cf4631e12b72_4 e t = .stated ↔
    e.applies check_cf4631e12b72_4 = .yes ∧ e.matchesTopic check_cf4631e12b72_4 = .yes ∧
    (t = check_cf4631e12b72_4.main ∨ check_cf4631e12b72_4.paired = some t) :=
  stated_iff check_cf4631e12b72_4 e t
example : tests check_cf4631e12b72_4 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
