import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十一条（节选）　鼓励社会力量参与低空基础设施建设、运营。
单项政策用词核对
-/
def check_5960372a926a_21 : Rule :=
  ⟨"", "社会力量参与低空基础设施建设、运营", .encourage, none⟩
theorem rule_5960372a926a_21 (e : Evidence) (t : Term) :
    review check_5960372a926a_21 e t = .stated ↔
    e.applies check_5960372a926a_21 = .yes ∧ e.matchesTopic check_5960372a926a_21 = .yes ∧
    (t = check_5960372a926a_21.main ∨ check_5960372a926a_21.paired = some t) :=
  stated_iff check_5960372a926a_21 e t
example : tests check_5960372a926a_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十九条（节选）　鼓励建立古村落保护专业志愿者服务队伍，引导公众参与古村落保护和宣传工作。
单项政策用词核对
-/
def check_4b4dd3722bfd_29 : Rule :=
  ⟨"", "建立古村落保护专业志愿者服务队伍，引导公众参与古村落保护和宣传工作", .encourage, none⟩
theorem rule_4b4dd3722bfd_29 (e : Evidence) (t : Term) :
    review check_4b4dd3722bfd_29 e t = .stated ↔
    e.applies check_4b4dd3722bfd_29 = .yes ∧ e.matchesTopic check_4b4dd3722bfd_29 = .yes ∧
    (t = check_4b4dd3722bfd_29.main ∨ check_4b4dd3722bfd_29.paired = some t) :=
  stated_iff check_4b4dd3722bfd_29 e t
example : tests check_4b4dd3722bfd_29 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第六条（节选）　鼓励物业权利人实施自主更新，改善生产生活环境。
单项政策用词核对
-/
def check_58fa8103b34b_6 : Rule :=
  ⟨"", "物业权利人实施自主更新，改善生产生活环境", .encourage, none⟩
theorem rule_58fa8103b34b_6 (e : Evidence) (t : Term) :
    review check_58fa8103b34b_6 e t = .stated ↔
    e.applies check_58fa8103b34b_6 = .yes ∧ e.matchesTopic check_58fa8103b34b_6 = .yes ∧
    (t = check_58fa8103b34b_6.main ∨ check_58fa8103b34b_6.paired = some t) :=
  stated_iff check_58fa8103b34b_6 e t
example : tests check_58fa8103b34b_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第二十六条（节选）　鼓励在连片更新区域内集中规划建设、统筹使用社区服务、养老托幼、物流快递、垃圾分类等配套设施。
单项政策用词核对
-/
def check_58fa8103b34b_26 : Rule :=
  ⟨"", "在连片更新区域内集中规划建设、统筹使用社区服务、养老托幼、物流快递、垃圾分类等配套设施", .encourage, none⟩
theorem rule_58fa8103b34b_26 (e : Evidence) (t : Term) :
    review check_58fa8103b34b_26 e t = .stated ↔
    e.applies check_58fa8103b34b_26 = .yes ∧ e.matchesTopic check_58fa8103b34b_26 = .yes ∧
    (t = check_58fa8103b34b_26.main ∨ check_58fa8103b34b_26.paired = some t) :=
  stated_iff check_58fa8103b34b_26 e t
example : tests check_58fa8103b34b_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第十二条（节选）　鼓励境内外社会资本参与旅游业发展，引导社会力量参与旅游资源开发运营、基础设施建设运营和旅游服务。
单项政策用词核对
-/
def check_9154d71e5356_12 : Rule :=
  ⟨"", "境内外社会资本参与旅游业发展，引导社会力量参与旅游资源开发运营、基础设施建设运营和旅游服务", .encourage, none⟩
theorem rule_9154d71e5356_12 (e : Evidence) (t : Term) :
    review check_9154d71e5356_12 e t = .stated ↔
    e.applies check_9154d71e5356_12 = .yes ∧ e.matchesTopic check_9154d71e5356_12 = .yes ∧
    (t = check_9154d71e5356_12.main ∨ check_9154d71e5356_12.paired = some t) :=
  stated_iff check_9154d71e5356_12 e t
example : tests check_9154d71e5356_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第二十二条（节选）　鼓励被建立人物档案的人员捐赠其具有重要价值的档案。
单项政策用词核对
-/
def check_3bcc3d766935_22 : Rule :=
  ⟨"", "被建立人物档案的人员捐赠其具有重要价值的档案", .encourage, none⟩
theorem rule_3bcc3d766935_22 (e : Evidence) (t : Term) :
    review check_3bcc3d766935_22 e t = .stated ↔
    e.applies check_3bcc3d766935_22 = .yes ∧ e.matchesTopic check_3bcc3d766935_22 = .yes ∧
    (t = check_3bcc3d766935_22.main ∨ check_3bcc3d766935_22.paired = some t) :=
  stated_iff check_3bcc3d766935_22 e t
example : tests check_3bcc3d766935_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十四条（节选）　鼓励其他单位建立志愿消防队。
单项政策用词核对
-/
def check_cc9c866624d6_34 : Rule :=
  ⟨"", "其他单位建立志愿消防队", .encourage, none⟩
theorem rule_cc9c866624d6_34 (e : Evidence) (t : Term) :
    review check_cc9c866624d6_34 e t = .stated ↔
    e.applies check_cc9c866624d6_34 = .yes ∧ e.matchesTopic check_cc9c866624d6_34 = .yes ∧
    (t = check_cc9c866624d6_34.main ∨ check_cc9c866624d6_34.paired = some t) :=
  stated_iff check_cc9c866624d6_34 e t
example : tests check_cc9c866624d6_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
