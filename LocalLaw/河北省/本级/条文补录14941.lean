import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十二条（节选）　常务委员会开展监督司法机关工作的情况，依法向社会公开，接受社会监督。
明示公共机构与工作事项核对
-/
def check_65abac0ec069_22 : Rule :=
  ⟨"常务委员会", "开展监督司法机关工作的情况，依法向社会公开，接受社会监督", .responsible⟩
theorem rule_65abac0ec069_22 (e : Evidence) :
    review check_65abac0ec069_22 e = finding check_65abac0ec069_22.role true ↔ e.sameCase = true ∧
    e.identity check_65abac0ec069_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65abac0ec069_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65abac0ec069_22.office check_65abac0ec069_22.remit = .yes :=
  seen_iff check_65abac0ec069_22 e
example : tests check_65abac0ec069_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五条（节选）　省、设区的市的人民代表大会常务委员会指导本行政区域内县乡两级人民代表大会的选举工作。
明示公共机构与工作事项核对
-/
def check_8cc259167bfe_5 : Rule :=
  ⟨"省、设区的市的人民代表大会常务委员会", "指导本行政区域内县乡两级人民代表大会的选举工作", .responsible⟩
theorem rule_8cc259167bfe_5 (e : Evidence) :
    review check_8cc259167bfe_5 e = finding check_8cc259167bfe_5.role true ↔ e.sameCase = true ∧
    e.identity check_8cc259167bfe_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8cc259167bfe_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8cc259167bfe_5.office check_8cc259167bfe_5.remit = .yes :=
  seen_iff check_8cc259167bfe_5 e
example : tests check_8cc259167bfe_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六十八条（节选）　县级以上人民代表大会及其常务委员会依法对本级人民政府、人民法院、人民检察院履行多元化解纠纷工作职责情况进行监督。
明示公共机构与工作事项核对
-/
def check_e8c1c5396bf2_68 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "依法对本级人民政府、人民法院、人民检察院履行多元化解纠纷工作职责情况进行监督", .responsible⟩
theorem rule_e8c1c5396bf2_68 (e : Evidence) :
    review check_e8c1c5396bf2_68 e = finding check_e8c1c5396bf2_68.role true ↔ e.sameCase = true ∧
    e.identity check_e8c1c5396bf2_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8c1c5396bf2_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8c1c5396bf2_68.office check_e8c1c5396bf2_68.remit = .yes :=
  seen_iff check_e8c1c5396bf2_68 e
example : tests check_e8c1c5396bf2_68 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡镇的人民代表大会主席团按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求。
明示公共机构与工作事项核对
-/
def check_ba99343dfed8_24 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡镇的人民代表大会主席团", "按照就地就近的原则，定期组织和协助本行政区域内的代表开展联系人民群众的活动，听取和反映人民群众的意见和要求", .responsible⟩
theorem rule_ba99343dfed8_24 (e : Evidence) :
    review check_ba99343dfed8_24 e = finding check_ba99343dfed8_24.role true ↔ e.sameCase = true ∧
    e.identity check_ba99343dfed8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ba99343dfed8_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ba99343dfed8_24.office check_ba99343dfed8_24.remit = .yes :=
  seen_iff check_ba99343dfed8_24 e
example : tests check_ba99343dfed8_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第三十二条（节选）　各级国家机关保障散居少数民族有保持或者改革自己的风俗习惯的自由。
明示公共机构与工作事项核对
-/
def check_3a2385d78f22_32 : Rule :=
  ⟨"各级国家机关", "保障散居少数民族有保持或者改革自己的风俗习惯的自由", .responsible⟩
theorem rule_3a2385d78f22_32 (e : Evidence) :
    review check_3a2385d78f22_32 e = finding check_3a2385d78f22_32.role true ↔ e.sameCase = true ∧
    e.identity check_3a2385d78f22_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a2385d78f22_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a2385d78f22_32.office check_3a2385d78f22_32.remit = .yes :=
  seen_iff check_3a2385d78f22_32 e
example : tests check_3a2385d78f22_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第五条（节选）　县级以上人民政府生态环境主管部门对本行政区域内机动车和非道路移动机械排放污染防治工作实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_a72f1bb9e6b2_5 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "对本行政区域内机动车和非道路移动机械排放污染防治工作实施统一监督管理", .responsible⟩
theorem rule_a72f1bb9e6b2_5 (e : Evidence) :
    review check_a72f1bb9e6b2_5 e = finding check_a72f1bb9e6b2_5.role true ↔ e.sameCase = true ∧
    e.identity check_a72f1bb9e6b2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a72f1bb9e6b2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a72f1bb9e6b2_5.office check_a72f1bb9e6b2_5.remit = .yes :=
  seen_iff check_a72f1bb9e6b2_5 e
example : tests check_a72f1bb9e6b2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第七条（节选）　各级人民政府财政部门对村集体财务工作进行指导和监督，审计等有关部门和金融机构，依照有关的法律、法规，按照各自的职责，做好与村集体财务管理有关的工作。
明示公共机构与工作事项核对
-/
def check_59bcded3f42a_7 : Rule :=
  ⟨"各级人民政府财政部门", "对村集体财务工作进行指导和监督，审计等有关部门和金融机构，依照有关的法律、法规，按照各自的职责，做好与村集体财务管理有关的工作", .responsible⟩
theorem rule_59bcded3f42a_7 (e : Evidence) :
    review check_59bcded3f42a_7 e = finding check_59bcded3f42a_7.role true ↔ e.sameCase = true ∧
    e.identity check_59bcded3f42a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_59bcded3f42a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_59bcded3f42a_7.office check_59bcded3f42a_7.remit = .yes :=
  seen_iff check_59bcded3f42a_7 e
example : tests check_59bcded3f42a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处负责对燃气经营企业、燃气燃烧器具生产和销售企业在本行政区域内经营服务机构的监管，指导村（居）民委员会开展燃气安全知识宣传教育，督导燃气经营者排查整治燃气安全隐患，保障燃气设施安全运行。
明示公共机构与工作事项核对
-/
def check_b321c6bf1871_46 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "负责对燃气经营企业、燃气燃烧器具生产和销售企业在本行政区域内经营服务机构的监管，指导村（居）民委员会开展燃气安全知识宣传教育，督导燃气经营者排查整治燃气安全隐患，保障燃气设施安全运行", .responsible⟩
theorem rule_b321c6bf1871_46 (e : Evidence) :
    review check_b321c6bf1871_46 e = finding check_b321c6bf1871_46.role true ↔ e.sameCase = true ∧
    e.identity check_b321c6bf1871_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b321c6bf1871_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b321c6bf1871_46.office check_b321c6bf1871_46.remit = .yes :=
  seen_iff check_b321c6bf1871_46 e
example : tests check_b321c6bf1871_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
