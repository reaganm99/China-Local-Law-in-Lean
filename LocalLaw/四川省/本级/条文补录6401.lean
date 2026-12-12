import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十八条（节选）　鼓励单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动。
单项政策用词核对
-/
def check_5b0557a60770_18 : Rule :=
  ⟨"", "单位和个人在自愿的前提下，捐资或者以其他形式开展公益性的治沙活动", .encourage, none⟩
theorem rule_5b0557a60770_18 (e : Evidence) (t : Term) :
    review check_5b0557a60770_18 e t = .stated ↔
    e.applies check_5b0557a60770_18 = .yes ∧ e.matchesTopic check_5b0557a60770_18 = .yes ∧
    (t = check_5b0557a60770_18.main ∨ check_5b0557a60770_18.paired = some t) :=
  stated_iff check_5b0557a60770_18 e t
example : tests check_5b0557a60770_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十条（节选）　提倡和鼓励专业技术人员利用业余时间开展自学。
两项政策用词核对
-/
def check_0330694142d5_10 : Rule :=
  ⟨"", "专业技术人员利用业余时间开展自学", .promote, (some .encourage)⟩
theorem rule_0330694142d5_10 (e : Evidence) (t : Term) :
    review check_0330694142d5_10 e t = .stated ↔
    e.applies check_0330694142d5_10 = .yes ∧ e.matchesTopic check_0330694142d5_10 = .yes ∧
    (t = check_0330694142d5_10.main ∨ check_0330694142d5_10.paired = some t) :=
  stated_iff check_0330694142d5_10 e t
example : tests check_0330694142d5_10 =
    [.stated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第二十条（节选）　鼓励中介服务机构加强专利服务，促进专利实施。
单项政策用词核对
-/
def check_f1f6318e690d_20 : Rule :=
  ⟨"", "中介服务机构加强专利服务，促进专利实施", .encourage, none⟩
theorem rule_f1f6318e690d_20 (e : Evidence) (t : Term) :
    review check_f1f6318e690d_20 e t = .stated ↔
    e.applies check_f1f6318e690d_20 = .yes ∧ e.matchesTopic check_f1f6318e690d_20 = .yes ∧
    (t = check_f1f6318e690d_20.main ∨ check_f1f6318e690d_20.paired = some t) :=
  stated_iff check_f1f6318e690d_20 e t
example : tests check_f1f6318e690d_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织依法参与传统村落保护发展工作，引导社会资本通过捐赠、捐助、租赁、提供技术服务等方式参与保护。
两项政策用词核对
-/
def check_2faf9ab3acd2_8 : Rule :=
  ⟨"", "公民、法人和其他组织依法参与传统村落保护发展工作，引导社会资本通过捐赠、捐助、租赁、提供技术服务等方式参与保护", .encourage, (some .support)⟩
theorem rule_2faf9ab3acd2_8 (e : Evidence) (t : Term) :
    review check_2faf9ab3acd2_8 e t = .stated ↔
    e.applies check_2faf9ab3acd2_8 = .yes ∧ e.matchesTopic check_2faf9ab3acd2_8 = .yes ∧
    (t = check_2faf9ab3acd2_8.main ∨ check_2faf9ab3acd2_8.paired = some t) :=
  stated_iff check_2faf9ab3acd2_8 e t
example : tests check_2faf9ab3acd2_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第二条（节选）　提倡十八周岁至五十五周岁的健康公民自愿献血。
单项政策用词核对
-/
def check_ca6aba71fa52_2 : Rule :=
  ⟨"", "十八周岁至五十五周岁的健康公民自愿献血", .promote, none⟩
theorem rule_ca6aba71fa52_2 (e : Evidence) (t : Term) :
    review check_ca6aba71fa52_2 e t = .stated ↔
    e.applies check_ca6aba71fa52_2 = .yes ∧ e.matchesTopic check_ca6aba71fa52_2 = .yes ∧
    (t = check_ca6aba71fa52_2.main ∨ check_ca6aba71fa52_2.paired = some t) :=
  stated_iff check_ca6aba71fa52_2 e t
example : tests check_ca6aba71fa52_2 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省古籍保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24d140007c4d
原文节选
第十八条（节选）　鼓励不具备安全保管条件的古籍收藏单位或者其他单位、个人，将古籍寄存于具备安全保管条件的古籍收藏单位。
单项政策用词核对
-/
def check_6e8a1f28d88d_18 : Rule :=
  ⟨"", "不具备安全保管条件的古籍收藏单位或者其他单位、个人，将古籍寄存于具备安全保管条件的古籍收藏单位", .encourage, none⟩
theorem rule_6e8a1f28d88d_18 (e : Evidence) (t : Term) :
    review check_6e8a1f28d88d_18 e t = .stated ↔
    e.applies check_6e8a1f28d88d_18 = .yes ∧ e.matchesTopic check_6e8a1f28d88d_18 = .yes ∧
    (t = check_6e8a1f28d88d_18.main ∨ check_6e8a1f28d88d_18.paired = some t) :=
  stated_iff check_6e8a1f28d88d_18 e t
example : tests check_6e8a1f28d88d_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十条（节选）　提倡农户配建卫生厨房、农具堆放间、农产品晾晒场地和仓房，营造优美整洁、和谐文明的人居环境。
单项政策用词核对
-/
def check_3b3cf57934b0_30 : Rule :=
  ⟨"", "农户配建卫生厨房、农具堆放间、农产品晾晒场地和仓房，营造优美整洁、和谐文明的人居环境", .promote, none⟩
theorem rule_3b3cf57934b0_30 (e : Evidence) (t : Term) :
    review check_3b3cf57934b0_30 e t = .stated ↔
    e.applies check_3b3cf57934b0_30 = .yes ∧ e.matchesTopic check_3b3cf57934b0_30 = .yes ∧
    (t = check_3b3cf57934b0_30.main ∨ check_3b3cf57934b0_30.paired = some t) :=
  stated_iff check_3b3cf57934b0_30 e t
example : tests check_3b3cf57934b0_30 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十五条（节选）　支持将常态化消防公益培训深入开展到乡镇（街道）、村（社区）。
单项政策用词核对
-/
def check_f0d06874fe7c_45 : Rule :=
  ⟨"", "将常态化消防公益培训深入开展到乡镇（街道）、村（社区）", .support, none⟩
theorem rule_f0d06874fe7c_45 (e : Evidence) (t : Term) :
    review check_f0d06874fe7c_45 e t = .stated ↔
    e.applies check_f0d06874fe7c_45 = .yes ∧ e.matchesTopic check_f0d06874fe7c_45 = .yes ∧
    (t = check_f0d06874fe7c_45.main ∨ check_f0d06874fe7c_45.paired = some t) :=
  stated_iff check_f0d06874fe7c_45 e t
example : tests check_f0d06874fe7c_45 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十一条（节选）　鼓励投保电梯安全责任保险。
单项政策用词核对
-/
def check_435a94e3f23a_11 : Rule :=
  ⟨"", "投保电梯安全责任保险", .encourage, none⟩
theorem rule_435a94e3f23a_11 (e : Evidence) (t : Term) :
    review check_435a94e3f23a_11 e t = .stated ↔
    e.applies check_435a94e3f23a_11 = .yes ∧ e.matchesTopic check_435a94e3f23a_11 = .yes ∧
    (t = check_435a94e3f23a_11.main ∨ check_435a94e3f23a_11.paired = some t) :=
  stated_iff check_435a94e3f23a_11 e t
example : tests check_435a94e3f23a_11 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第七条（节选）　鼓励国内外投资者依照法律、法规，在本省合资、合作或者独资进行矿产资源勘查、开发。
单项政策用词核对
-/
def check_0f49f4e0d995_7 : Rule :=
  ⟨"", "国内外投资者依照法律、法规，在本省合资、合作或者独资进行矿产资源勘查、开发", .encourage, none⟩
theorem rule_0f49f4e0d995_7 (e : Evidence) (t : Term) :
    review check_0f49f4e0d995_7 e t = .stated ↔
    e.applies check_0f49f4e0d995_7 = .yes ∧ e.matchesTopic check_0f49f4e0d995_7 = .yes ∧
    (t = check_0f49f4e0d995_7.main ∨ check_0f49f4e0d995_7.paired = some t) :=
  stated_iff check_0f49f4e0d995_7 e t
example : tests check_0f49f4e0d995_7 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第十七条（节选）　支持利用财政性资金设立的科学技术研究开发机构和高等学校对持有的科技成果实行单列管理。
单项政策用词核对
-/
def check_f741a7a60715_17 : Rule :=
  ⟨"", "利用财政性资金设立的科学技术研究开发机构和高等学校对持有的科技成果实行单列管理", .support, none⟩
theorem rule_f741a7a60715_17 (e : Evidence) (t : Term) :
    review check_f741a7a60715_17 e t = .stated ↔
    e.applies check_f741a7a60715_17 = .yes ∧ e.matchesTopic check_f741a7a60715_17 = .yes ∧
    (t = check_f741a7a60715_17.main ∨ check_f741a7a60715_17.paired = some t) :=
  stated_iff check_f741a7a60715_17 e t
example : tests check_f741a7a60715_17 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五十条（节选）　鼓励和支持通过政府引导、市场运作等方式设立科技创新类投资引导基金，投资高新技术产业、战略性新兴产业、未来产业等科技创新类项目，促进企业开展技术创新和成果转化。
两项政策用词核对
-/
def check_f741a7a60715_50 : Rule :=
  ⟨"", "通过政府引导、市场运作等方式设立科技创新类投资引导基金，投资高新技术产业、战略性新兴产业、未来产业等科技创新类项目，促进企业开展技术创新和成果转化", .encourage, (some .support)⟩
theorem rule_f741a7a60715_50 (e : Evidence) (t : Term) :
    review check_f741a7a60715_50 e t = .stated ↔
    e.applies check_f741a7a60715_50 = .yes ∧ e.matchesTopic check_f741a7a60715_50 = .yes ∧
    (t = check_f741a7a60715_50.main ∨ check_f741a7a60715_50.paired = some t) :=
  stated_iff check_f741a7a60715_50 e t
example : tests check_f741a7a60715_50 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第七条（节选）　支持乡镇（街道办事处）、村（社区）公开本辖区养老服务信息。
单项政策用词核对
-/
def check_8a406e4094cf_7 : Rule :=
  ⟨"", "乡镇（街道办事处）、村（社区）公开本辖区养老服务信息", .support, none⟩
theorem rule_8a406e4094cf_7 (e : Evidence) (t : Term) :
    review check_8a406e4094cf_7 e t = .stated ↔
    e.applies check_8a406e4094cf_7 = .yes ∧ e.matchesTopic check_8a406e4094cf_7 = .yes ∧
    (t = check_8a406e4094cf_7.main ∨ check_8a406e4094cf_7.paired = some t) :=
  stated_iff check_8a406e4094cf_7 e t
example : tests check_8a406e4094cf_7 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十六条（节选）　鼓励依法建立职务科技成果混合权属和利益分配机制。
单项政策用词核对
-/
def check_98d30541d00d_16 : Rule :=
  ⟨"", "依法建立职务科技成果混合权属和利益分配机制", .encourage, none⟩
theorem rule_98d30541d00d_16 (e : Evidence) (t : Term) :
    review check_98d30541d00d_16 e t = .stated ↔
    e.applies check_98d30541d00d_16 = .yes ∧ e.matchesTopic check_98d30541d00d_16 = .yes ∧
    (t = check_98d30541d00d_16.main ∨ check_98d30541d00d_16.paired = some t) :=
  stated_iff check_98d30541d00d_16 e t
example : tests check_98d30541d00d_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
