import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十八条（节选）　鼓励、支持项目保护单位、代表性传承人与高等院校、研究机构、企业等建立产学研合作平台，推动黄河文化遗产与教育、科技、文化创意、康养、旅游等产业融合发展。
两项政策用词核对
-/
def check_0ad06c494d1c_48 : Rule :=
  ⟨"", "项目保护单位、代表性传承人与高等院校、研究机构、企业等建立产学研合作平台，推动黄河文化遗产与教育、科技、文化创意、康养、旅游等产业融合发展", .encourage, (some .support)⟩
theorem rule_0ad06c494d1c_48 (e : Evidence) (t : Term) :
    review check_0ad06c494d1c_48 e t = .stated ↔
    e.applies check_0ad06c494d1c_48 = .yes ∧ e.matchesTopic check_0ad06c494d1c_48 = .yes ∧
    (t = check_0ad06c494d1c_48.main ∨ check_0ad06c494d1c_48.paired = some t) :=
  stated_iff check_0ad06c494d1c_48 e t
example : tests check_0ad06c494d1c_48 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
