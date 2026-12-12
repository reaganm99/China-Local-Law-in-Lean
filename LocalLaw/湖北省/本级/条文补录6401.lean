import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《湖北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddc23494f2372
原文节选
第十七条（节选）　鼓励和支持饲养动物的单位和个人开展动物疫病净化。
两项政策用词核对
-/
def check_9375f55d4569_17 : Rule :=
  ⟨"", "饲养动物的单位和个人开展动物疫病净化", .encourage, (some .support)⟩
theorem rule_9375f55d4569_17 (e : Evidence) (t : Term) :
    review check_9375f55d4569_17 e t = .stated ↔
    e.applies check_9375f55d4569_17 = .yes ∧ e.matchesTopic check_9375f55d4569_17 = .yes ∧
    (t = check_9375f55d4569_17.main ∨ check_9375f55d4569_17.paired = some t) :=
  stated_iff check_9375f55d4569_17 e t
example : tests check_9375f55d4569_17 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第八条（节选）　鼓励企业独立组建或者与高等院校、科研机构共同组建企业技术中心，经国家或者省人民政府有关部门认定的企业技术中心，享受国家或者省人民政府规定的有关优惠政策。
单项政策用词核对
-/
def check_3c92c55ac398_8 : Rule :=
  ⟨"", "企业独立组建或者与高等院校、科研机构共同组建企业技术中心，经国家或者省人民政府有关部门认定的企业技术中心，享受国家或者省人民政府规定的有关优惠政策", .encourage, none⟩
theorem rule_3c92c55ac398_8 (e : Evidence) (t : Term) :
    review check_3c92c55ac398_8 e t = .stated ↔
    e.applies check_3c92c55ac398_8 = .yes ∧ e.matchesTopic check_3c92c55ac398_8 = .yes ∧
    (t = check_3c92c55ac398_8.main ∨ check_3c92c55ac398_8.paired = some t) :=
  stated_iff check_3c92c55ac398_8 e t
example : tests check_3c92c55ac398_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第七条（节选）　鼓励宜林荒山、荒沟、荒丘、荒滩依法流转，开展林业生产经营活动。
单项政策用词核对
-/
def check_e2a8a2e390c8_7 : Rule :=
  ⟨"", "宜林荒山、荒沟、荒丘、荒滩依法流转，开展林业生产经营活动", .encourage, none⟩
theorem rule_e2a8a2e390c8_7 (e : Evidence) (t : Term) :
    review check_e2a8a2e390c8_7 e t = .stated ↔
    e.applies check_e2a8a2e390c8_7 = .yes ∧ e.matchesTopic check_e2a8a2e390c8_7 = .yes ∧
    (t = check_e2a8a2e390c8_7.main ∨ check_e2a8a2e390c8_7.paired = some t) :=
  stated_iff check_e2a8a2e390c8_7 e t
example : tests check_e2a8a2e390c8_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第二十四条（节选）　鼓励自然人、法人和其他组织在开展市场交易、企业治理、行业管理、融资信贷、社会公益等活动中，依法查询信用信息、使用信用报告。
单项政策用词核对
-/
def check_6b9207781be9_24 : Rule :=
  ⟨"", "自然人、法人和其他组织在开展市场交易、企业治理、行业管理、融资信贷、社会公益等活动中，依法查询信用信息、使用信用报告", .encourage, none⟩
theorem rule_6b9207781be9_24 (e : Evidence) (t : Term) :
    review check_6b9207781be9_24 e t = .stated ↔
    e.applies check_6b9207781be9_24 = .yes ∧ e.matchesTopic check_6b9207781be9_24 = .yes ∧
    (t = check_6b9207781be9_24.main ∨ check_6b9207781be9_24.paired = some t) :=
  stated_iff check_6b9207781be9_24 e t
example : tests check_6b9207781be9_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第十五条（节选）　支持科研院所、高等院校和第三方专业机构等开展种子检验技术研发和特异性、一致性、稳定性测试等品种测试，提供品种真实性和纯度分子鉴定等技术服务。
单项政策用词核对
-/
def check_359a14a5b043_15 : Rule :=
  ⟨"", "科研院所、高等院校和第三方专业机构等开展种子检验技术研发和特异性、一致性、稳定性测试等品种测试，提供品种真实性和纯度分子鉴定等技术服务", .support, none⟩
theorem rule_359a14a5b043_15 (e : Evidence) (t : Term) :
    review check_359a14a5b043_15 e t = .stated ↔
    e.applies check_359a14a5b043_15 = .yes ∧ e.matchesTopic check_359a14a5b043_15 = .yes ∧
    (t = check_359a14a5b043_15.main ∨ check_359a14a5b043_15.paired = some t) :=
  stated_iff check_359a14a5b043_15 e t
example : tests check_359a14a5b043_15 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第八条（节选）　鼓励在铁路安全监测、安全防护、风险预警、应急处置等方面应用现代科学技术，提高铁路安全管理的信息化、智能化水平。
单项政策用词核对
-/
def check_de1fa597a792_8 : Rule :=
  ⟨"", "在铁路安全监测、安全防护、风险预警、应急处置等方面应用现代科学技术，提高铁路安全管理的信息化、智能化水平", .encourage, none⟩
theorem rule_de1fa597a792_8 (e : Evidence) (t : Term) :
    review check_de1fa597a792_8 e t = .stated ↔
    e.applies check_de1fa597a792_8 = .yes ∧ e.matchesTopic check_de1fa597a792_8 = .yes ∧
    (t = check_de1fa597a792_8.main ∨ check_de1fa597a792_8.paired = some t) :=
  stated_iff check_de1fa597a792_8 e t
example : tests check_de1fa597a792_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
