import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第七条（节选）　提倡业主大会通过统一的招标投标平台选聘物业服务企业。
单项政策用词核对
-/
def check_fce4f4cb8ec2_7 : Rule :=
  ⟨"", "业主大会通过统一的招标投标平台选聘物业服务企业", .promote, none⟩
theorem rule_fce4f4cb8ec2_7 (e : Evidence) (t : Term) :
    review check_fce4f4cb8ec2_7 e t = .stated ↔
    e.applies check_fce4f4cb8ec2_7 = .yes ∧ e.matchesTopic check_fce4f4cb8ec2_7 = .yes ∧
    (t = check_fce4f4cb8ec2_7.main ∨ check_fce4f4cb8ec2_7.paired = some t) :=
  stated_iff check_fce4f4cb8ec2_7 e t
example : tests check_fce4f4cb8ec2_7 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第十八条（节选）　鼓励和支持非物质文化遗产代表性项目传承人自行招收学徒、开展技艺交流和研究。
两项政策用词核对
-/
def check_3a9cfdb4771e_18 : Rule :=
  ⟨"", "非物质文化遗产代表性项目传承人自行招收学徒、开展技艺交流和研究", .encourage, (some .support)⟩
theorem rule_3a9cfdb4771e_18 (e : Evidence) (t : Term) :
    review check_3a9cfdb4771e_18 e t = .stated ↔
    e.applies check_3a9cfdb4771e_18 = .yes ∧ e.matchesTopic check_3a9cfdb4771e_18 = .yes ∧
    (t = check_3a9cfdb4771e_18.main ∨ check_3a9cfdb4771e_18.paired = some t) :=
  stated_iff check_3a9cfdb4771e_18 e t
example : tests check_3a9cfdb4771e_18 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
