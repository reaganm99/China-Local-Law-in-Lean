import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第十八条（节选）　鼓励本市金融机构与德阳市、眉山市、资阳市金融机构加强跨区域合作，创新开发适应同城化发展需求的金融产品。
单项政策用词核对
-/
def check_aafa900937ca_18 : Rule :=
  ⟨"", "本市金融机构与德阳市、眉山市、资阳市金融机构加强跨区域合作，创新开发适应同城化发展需求的金融产品", .encourage, none⟩
theorem rule_aafa900937ca_18 (e : Evidence) (t : Term) :
    review check_aafa900937ca_18 e t = .stated ↔
    e.applies check_aafa900937ca_18 = .yes ∧ e.matchesTopic check_aafa900937ca_18 = .yes ∧
    (t = check_aafa900937ca_18.main ∨ check_aafa900937ca_18.paired = some t) :=
  stated_iff check_aafa900937ca_18 e t
example : tests check_aafa900937ca_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第三十二条（节选）　鼓励建立志愿者服务队伍，引导社会公众参与历史文化名镇、名村和传统村落保护、利用工作。
单项政策用词核对
-/
def check_9df9ff1376d5_32 : Rule :=
  ⟨"", "建立志愿者服务队伍，引导社会公众参与历史文化名镇、名村和传统村落保护、利用工作", .encourage, none⟩
theorem rule_9df9ff1376d5_32 (e : Evidence) (t : Term) :
    review check_9df9ff1376d5_32 e t = .stated ↔
    e.applies check_9df9ff1376d5_32 = .yes ∧ e.matchesTopic check_9df9ff1376d5_32 = .yes ∧
    (t = check_9df9ff1376d5_32.main ∨ check_9df9ff1376d5_32.paired = some t) :=
  stated_iff check_9df9ff1376d5_32 e t
example : tests check_9df9ff1376d5_32 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第八条（节选）　提倡和鼓励单位、个人为发展妇女事业提供捐赠和参与妇女权益保障工作。
两项政策用词核对
-/
def check_02a158a1f9fd_8 : Rule :=
  ⟨"", "单位、个人为发展妇女事业提供捐赠和参与妇女权益保障工作", .promote, (some .encourage)⟩
theorem rule_02a158a1f9fd_8 (e : Evidence) (t : Term) :
    review check_02a158a1f9fd_8 e t = .stated ↔
    e.applies check_02a158a1f9fd_8 = .yes ∧ e.matchesTopic check_02a158a1f9fd_8 = .yes ∧
    (t = check_02a158a1f9fd_8.main ∨ check_02a158a1f9fd_8.paired = some t) :=
  stated_iff check_02a158a1f9fd_8 e t
example : tests check_02a158a1f9fd_8 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文节选
第七条（节选）　支持市、县（市、区）、镇（街道）三级城市运行管理平台有关功能延伸至村（社区），形成全覆盖的应用架构。
单项政策用词核对
-/
def check_ebf144c54044_7 : Rule :=
  ⟨"", "市、县（市、区）、镇（街道）三级城市运行管理平台有关功能延伸至村（社区），形成全覆盖的应用架构", .support, none⟩
theorem rule_ebf144c54044_7 (e : Evidence) (t : Term) :
    review check_ebf144c54044_7 e t = .stated ↔
    e.applies check_ebf144c54044_7 = .yes ∧ e.matchesTopic check_ebf144c54044_7 = .yes ∧
    (t = check_ebf144c54044_7.main ∨ check_ebf144c54044_7.paired = some t) :=
  stated_iff check_ebf144c54044_7 e t
example : tests check_ebf144c54044_7 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
