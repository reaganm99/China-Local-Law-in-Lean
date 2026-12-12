import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第二十六条（节选）　鼓励机关、社会团体、企业事业单位和其他组织办公场所的停车设施在非工作时间向社会开放。
单项政策用词核对
-/
def check_cf3157517ad5_26 : Rule :=
  ⟨"", "机关、社会团体、企业事业单位和其他组织办公场所的停车设施在非工作时间向社会开放", .encourage, none⟩
theorem rule_cf3157517ad5_26 (e : Evidence) (t : Term) :
    review check_cf3157517ad5_26 e t = .stated ↔
    e.applies check_cf3157517ad5_26 = .yes ∧ e.matchesTopic check_cf3157517ad5_26 = .yes ∧
    (t = check_cf3157517ad5_26.main ∨ check_cf3157517ad5_26.paired = some t) :=
  stated_iff check_cf3157517ad5_26 e t
example : tests check_cf3157517ad5_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第五十八条（节选）　提倡商业服务窗口单位、宾馆饭店以及机关、团体、企业、事业单位等附设的内部厕所在工作（营业）时间对外开放。
单项政策用词核对
-/
def check_76429ab315e3_58 : Rule :=
  ⟨"", "商业服务窗口单位、宾馆饭店以及机关、团体、企业、事业单位等附设的内部厕所在工作（营业）时间对外开放", .promote, none⟩
theorem rule_76429ab315e3_58 (e : Evidence) (t : Term) :
    review check_76429ab315e3_58 e t = .stated ↔
    e.applies check_76429ab315e3_58 = .yes ∧ e.matchesTopic check_76429ab315e3_58 = .yes ∧
    (t = check_76429ab315e3_58.main ∨ check_76429ab315e3_58.paired = some t) :=
  stated_iff check_76429ab315e3_58 e t
example : tests check_76429ab315e3_58 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十条（节选）　鼓励通过慈善捐赠、设立社区基金等方式，引导社会资金有序参与社区服务。
单项政策用词核对
-/
def check_e431ec3760cc_20 : Rule :=
  ⟨"", "通过慈善捐赠、设立社区基金等方式，引导社会资金有序参与社区服务", .encourage, none⟩
theorem rule_e431ec3760cc_20 (e : Evidence) (t : Term) :
    review check_e431ec3760cc_20 e t = .stated ↔
    e.applies check_e431ec3760cc_20 = .yes ∧ e.matchesTopic check_e431ec3760cc_20 = .yes ∧
    (t = check_e431ec3760cc_20.main ∨ check_e431ec3760cc_20.paired = some t) :=
  stated_iff check_e431ec3760cc_20 e t
example : tests check_e431ec3760cc_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
