import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第十二条（节选）　支持高等学校、科研机构等事业单位的科研人员创业创新。
单项政策用词核对
-/
def check_a7b60cb15b17_12 : Rule :=
  ⟨"", "高等学校、科研机构等事业单位的科研人员创业创新", .support, none⟩
theorem rule_a7b60cb15b17_12 (e : Evidence) (t : Term) :
    review check_a7b60cb15b17_12 e t = .stated ↔
    e.applies check_a7b60cb15b17_12 = .yes ∧ e.matchesTopic check_a7b60cb15b17_12 = .yes ∧
    (t = check_a7b60cb15b17_12.main ∨ check_a7b60cb15b17_12.paired = some t) :=
  stated_iff check_a7b60cb15b17_12 e t
example : tests check_a7b60cb15b17_12 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第十二条（节选）　鼓励其他社会团体、企业和组织，安排妇女担任领导成员。
单项政策用词核对
-/
def check_aecad8dee743_12 : Rule :=
  ⟨"", "其他社会团体、企业和组织，安排妇女担任领导成员", .encourage, none⟩
theorem rule_aecad8dee743_12 (e : Evidence) (t : Term) :
    review check_aecad8dee743_12 e t = .stated ↔
    e.applies check_aecad8dee743_12 = .yes ∧ e.matchesTopic check_aecad8dee743_12 = .yes ∧
    (t = check_aecad8dee743_12.main ∨ check_aecad8dee743_12.paired = some t) :=
  stated_iff check_aecad8dee743_12 e t
example : tests check_aecad8dee743_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第二十四条（节选）　提倡建立风险互助保障机制，增强营运安全保障。
单项政策用词核对
-/
def check_ad6801cd932a_24 : Rule :=
  ⟨"", "建立风险互助保障机制，增强营运安全保障", .promote, none⟩
theorem rule_ad6801cd932a_24 (e : Evidence) (t : Term) :
    review check_ad6801cd932a_24 e t = .stated ↔
    e.applies check_ad6801cd932a_24 = .yes ∧ e.matchesTopic check_ad6801cd932a_24 = .yes ∧
    (t = check_ad6801cd932a_24.main ∨ check_ad6801cd932a_24.paired = some t) :=
  stated_iff check_ad6801cd932a_24 e t
example : tests check_ad6801cd932a_24 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十三条（节选）　提倡具有相同服务意向和志趣爱好的志愿者在志愿服务组织的指导下,组成志愿服务团队开展服务。
单项政策用词核对
-/
def check_7c01f934b1eb_13 : Rule :=
  ⟨"", "具有相同服务意向和志趣爱好的志愿者在志愿服务组织的指导下,组成志愿服务团队开展服务", .promote, none⟩
theorem rule_7c01f934b1eb_13 (e : Evidence) (t : Term) :
    review check_7c01f934b1eb_13 e t = .stated ↔
    e.applies check_7c01f934b1eb_13 = .yes ∧ e.matchesTopic check_7c01f934b1eb_13 = .yes ∧
    (t = check_7c01f934b1eb_13.main ∨ check_7c01f934b1eb_13.paired = some t) :=
  stated_iff check_7c01f934b1eb_13 e t
example : tests check_7c01f934b1eb_13 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第十五条（节选）　支持开展潮流能、波浪能等海洋能和海水制氢关键技术攻关、应用示范，推进海洋能规模化开发利用。
单项政策用词核对
-/
def check_911482436ee2_15 : Rule :=
  ⟨"", "开展潮流能、波浪能等海洋能和海水制氢关键技术攻关、应用示范，推进海洋能规模化开发利用", .support, none⟩
theorem rule_911482436ee2_15 (e : Evidence) (t : Term) :
    review check_911482436ee2_15 e t = .stated ↔
    e.applies check_911482436ee2_15 = .yes ∧ e.matchesTopic check_911482436ee2_15 = .yes ∧
    (t = check_911482436ee2_15.main ∨ check_911482436ee2_15.paired = some t) :=
  stated_iff check_911482436ee2_15 e t
example : tests check_911482436ee2_15 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四十七条（节选）　支持国家规定的机关或者法律规定的组织对破坏生态、污染饮用水水源的行为，依法提起诉讼。
单项政策用词核对
-/
def check_018cd44129b4_47 : Rule :=
  ⟨"", "国家规定的机关或者法律规定的组织对破坏生态、污染饮用水水源的行为，依法提起诉讼", .support, none⟩
theorem rule_018cd44129b4_47 (e : Evidence) (t : Term) :
    review check_018cd44129b4_47 e t = .stated ↔
    e.applies check_018cd44129b4_47 = .yes ∧ e.matchesTopic check_018cd44129b4_47 = .yes ∧
    (t = check_018cd44129b4_47.main ∨ check_018cd44129b4_47.paired = some t) :=
  stated_iff check_018cd44129b4_47 e t
example : tests check_018cd44129b4_47 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
