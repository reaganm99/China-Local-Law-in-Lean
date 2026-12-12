import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第三十条（节选）　支持兰白自创区内符合条件的科技型企业加快上市培育，在境内外证券市场公开发行股票。
单项政策用词核对
-/
def check_32685eeb93e6_30 : Rule :=
  ⟨"", "兰白自创区内符合条件的科技型企业加快上市培育，在境内外证券市场公开发行股票", .support, none⟩
theorem rule_32685eeb93e6_30 (e : Evidence) (t : Term) :
    review check_32685eeb93e6_30 e t = .stated ↔
    e.applies check_32685eeb93e6_30 = .yes ∧ e.matchesTopic check_32685eeb93e6_30 = .yes ∧
    (t = check_32685eeb93e6_30.main ∨ check_32685eeb93e6_30.paired = some t) :=
  stated_iff check_32685eeb93e6_30 e t
example : tests check_32685eeb93e6_30 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十四条（节选）　鼓励消费者购买、使用节水型器具，扶持和引导节水技术、节水设备、节水器材的研究开发和推广应用。
单项政策用词核对
-/
def check_4a43c0af6082_24 : Rule :=
  ⟨"", "消费者购买、使用节水型器具，扶持和引导节水技术、节水设备、节水器材的研究开发和推广应用", .encourage, none⟩
theorem rule_4a43c0af6082_24 (e : Evidence) (t : Term) :
    review check_4a43c0af6082_24 e t = .stated ↔
    e.applies check_4a43c0af6082_24 = .yes ∧ e.matchesTopic check_4a43c0af6082_24 = .yes ∧
    (t = check_4a43c0af6082_24.main ∨ check_4a43c0af6082_24.paired = some t) :=
  stated_iff check_4a43c0af6082_24 e t
example : tests check_4a43c0af6082_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十条（节选）　鼓励企业制定高于推荐性标准相关技术要求的企业标准，引导企业将科技创新成果转化为企业标准；
单项政策用词核对
-/
def check_b3cc62ac21d0_20 : Rule :=
  ⟨"", "企业制定高于推荐性标准相关技术要求的企业标准，引导企业将科技创新成果转化为企业标准", .encourage, none⟩
theorem rule_b3cc62ac21d0_20 (e : Evidence) (t : Term) :
    review check_b3cc62ac21d0_20 e t = .stated ↔
    e.applies check_b3cc62ac21d0_20 = .yes ∧ e.matchesTopic check_b3cc62ac21d0_20 = .yes ∧
    (t = check_b3cc62ac21d0_20.main ∨ check_b3cc62ac21d0_20.paired = some t) :=
  stated_iff check_b3cc62ac21d0_20 e t
example : tests check_b3cc62ac21d0_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第九条（节选）　鼓励社会各界按照风景名胜区规划，参与风景名胜资源的保护和利用，引导社会资本投入风景名胜区的开发和建设。
单项政策用词核对
-/
def check_32153ea0e1b6_9 : Rule :=
  ⟨"", "社会各界按照风景名胜区规划，参与风景名胜资源的保护和利用，引导社会资本投入风景名胜区的开发和建设", .encourage, none⟩
theorem rule_32153ea0e1b6_9 (e : Evidence) (t : Term) :
    review check_32153ea0e1b6_9 e t = .stated ↔
    e.applies check_32153ea0e1b6_9 = .yes ∧ e.matchesTopic check_32153ea0e1b6_9 = .yes ∧
    (t = check_32153ea0e1b6_9.main ∨ check_32153ea0e1b6_9.paired = some t) :=
  stated_iff check_32153ea0e1b6_9 e t
example : tests check_32153ea0e1b6_9 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十三条（节选）　鼓励社会资本参与生态保护与修复，建立健全政府引导、企业为主、社会参与的多元化生态保护投入机制，拓宽黄河流域生态保护和高质量发展资金渠道。
单项政策用词核对
-/
def check_480693c61ae8_83 : Rule :=
  ⟨"", "社会资本参与生态保护与修复，建立健全政府引导、企业为主、社会参与的多元化生态保护投入机制，拓宽黄河流域生态保护和高质量发展资金渠道", .encourage, none⟩
theorem rule_480693c61ae8_83 (e : Evidence) (t : Term) :
    review check_480693c61ae8_83 e t = .stated ↔
    e.applies check_480693c61ae8_83 = .yes ∧ e.matchesTopic check_480693c61ae8_83 = .yes ∧
    (t = check_480693c61ae8_83.main ∨ check_480693c61ae8_83.paired = some t) :=
  stated_iff check_480693c61ae8_83 e t
example : tests check_480693c61ae8_83 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
