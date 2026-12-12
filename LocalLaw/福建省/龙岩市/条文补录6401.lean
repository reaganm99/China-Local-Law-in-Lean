import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十七条（节选）　鼓励、支持列入保护名录的传统音乐、舞蹈、戏剧、曲艺、体育、游艺等进入剧场、校园、社区等展示展演，并将其中适宜普及推广的纳入基本公共文化服务目录。
两项政策用词核对
-/
def check_c731c0733e39_27 : Rule :=
  ⟨"", "列入保护名录的传统音乐、舞蹈、戏剧、曲艺、体育、游艺等进入剧场、校园、社区等展示展演，并将其中适宜普及推广的纳入基本公共文化服务目录", .encourage, (some .support)⟩
theorem rule_c731c0733e39_27 (e : Evidence) (t : Term) :
    review check_c731c0733e39_27 e t = .stated ↔
    e.applies check_c731c0733e39_27 = .yes ∧ e.matchesTopic check_c731c0733e39_27 = .yes ∧
    (t = check_c731c0733e39_27.main ∨ check_c731c0733e39_27.paired = some t) :=
  stated_iff check_c731c0733e39_27 e t
example : tests check_c731c0733e39_27 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第四十五条（节选）　鼓励支持符合法定条件的机关和组织，依法对破坏汀江流域自然资源、污染汀江流域环境、损害汀江流域生态系统等行为提起环境民事公益诉讼。
两项政策用词核对
-/
def check_e2176cbef33e_45 : Rule :=
  ⟨"", "符合法定条件的机关和组织，依法对破坏汀江流域自然资源、污染汀江流域环境、损害汀江流域生态系统等行为提起环境民事公益诉讼", .encourage, (some .support)⟩
theorem rule_e2176cbef33e_45 (e : Evidence) (t : Term) :
    review check_e2176cbef33e_45 e t = .stated ↔
    e.applies check_e2176cbef33e_45 = .yes ∧ e.matchesTopic check_e2176cbef33e_45 = .yes ∧
    (t = check_e2176cbef33e_45.main ∨ check_e2176cbef33e_45.paired = some t) :=
  stated_iff check_e2176cbef33e_45 e t
example : tests check_e2176cbef33e_45 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
