import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第八条（节选）　鼓励、支持市容环境卫生科学技术的研究和推广，推进市容环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营。
两项政策用词核对
-/
def check_d944cdefc289_8 : Rule :=
  ⟨"", "市容环境卫生科学技术的研究和推广，推进市容环境卫生服务市场化和社会化，引导社会资本参与环境卫生设施的建设和经营", .encourage, (some .support)⟩
theorem rule_d944cdefc289_8 (e : Evidence) (t : Term) :
    review check_d944cdefc289_8 e t = .stated ↔
    e.applies check_d944cdefc289_8 = .yes ∧ e.matchesTopic check_d944cdefc289_8 = .yes ∧
    (t = check_d944cdefc289_8.main ∨ check_d944cdefc289_8.paired = some t) :=
  stated_iff check_d944cdefc289_8 e t
example : tests check_d944cdefc289_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
