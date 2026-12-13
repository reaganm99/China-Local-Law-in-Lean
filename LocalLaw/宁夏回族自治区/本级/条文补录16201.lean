import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第三十三条（节选）　卫生健康主管部门负责对免费避孕药具的供应、发放和管理工作进行监督。
分句明示机构与承办事项
-/
def check_d5e54530b5b8_33 : Rule :=
  ⟨"卫生健康主管部门", "负责对免费避孕药具的供应、发放和管理工作进行监督", .responsible⟩
theorem rule_d5e54530b5b8_33 (e : Evidence) :
    review check_d5e54530b5b8_33 e = finding check_d5e54530b5b8_33.role true ↔ e.sameCase = true ∧
    e.identity check_d5e54530b5b8_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5e54530b5b8_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5e54530b5b8_33.office check_d5e54530b5b8_33.remit = .yes :=
  seen_iff check_d5e54530b5b8_33 e
example : tests check_d5e54530b5b8_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第十条（节选）　行政村和农业集体经济组织建立的农业技术推广综合服务组织或配备的农民技术员，属民办公助性质，在农业技术推广方面接受乡（镇）农业技术推广机构的业务指导。
分句明示机构与承办事项
-/
def check_70da0b228b39_10 : Rule :=
  ⟨"行政村和农业集体经济组织", "建立的农业技术推广综合服务组织或配备的农民技术员，属民办公助性质，在农业技术推广方面接受乡（镇）农业技术推广机构的业务指导", .responsible⟩
theorem rule_70da0b228b39_10 (e : Evidence) :
    review check_70da0b228b39_10 e = finding check_70da0b228b39_10.role true ↔ e.sameCase = true ∧
    e.identity check_70da0b228b39_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_70da0b228b39_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_70da0b228b39_10.office check_70da0b228b39_10.remit = .yes :=
  seen_iff check_70da0b228b39_10 e
example : tests check_70da0b228b39_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d94b32b763b
原文节选
第五条（节选）　村民委员会协助乡镇人民政府开展工作。
分句明示机构与承办事项
-/
def check_9726ff218fbc_5 : Rule :=
  ⟨"村民委员会", "协助乡镇人民政府开展工作", .responsible⟩
theorem rule_9726ff218fbc_5 (e : Evidence) :
    review check_9726ff218fbc_5 e = finding check_9726ff218fbc_5.role true ↔ e.sameCase = true ∧
    e.identity check_9726ff218fbc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9726ff218fbc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9726ff218fbc_5.office check_9726ff218fbc_5.remit = .yes :=
  seen_iff check_9726ff218fbc_5 e
example : tests check_9726ff218fbc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二十八条（节选）　消防救援机构根据火灾现场勘验、调查情况和有关检验、鉴定意见，及时制作火灾事故认定书，为处理火灾事故提供依据。
分句明示机构与承办事项
-/
def check_c603a37ff111_28 : Rule :=
  ⟨"消防救援机构", "根据火灾现场勘验、调查情况和有关检验、鉴定意见，及时制作火灾事故认定书，为处理火灾事故提供依据", .responsible⟩
theorem rule_c603a37ff111_28 (e : Evidence) :
    review check_c603a37ff111_28 e = finding check_c603a37ff111_28.role true ↔ e.sameCase = true ∧
    e.identity check_c603a37ff111_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c603a37ff111_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c603a37ff111_28.office check_c603a37ff111_28.remit = .yes :=
  seen_iff check_c603a37ff111_28 e
example : tests check_c603a37ff111_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十四条（节选）　县级以上人民政府公安、卫生健康、教育等部门按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查。
分句明示机构与承办事项
-/
def check_2e6d9f9fe35d_14 : Rule :=
  ⟨"县级以上人民政府公安、卫生健康、教育等部门", "按照职责分工，对应征公民的思想政治、健康状况和文化程度等信息进行初步核查", .responsible⟩
theorem rule_2e6d9f9fe35d_14 (e : Evidence) :
    review check_2e6d9f9fe35d_14 e = finding check_2e6d9f9fe35d_14.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_14.office check_2e6d9f9fe35d_14.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_14 e
example : tests check_2e6d9f9fe35d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十七条（节选）　县级以上人民政府征兵办公室会同本级卫生健康部门成立征兵体检指导小组，考察遴选符合设站要求的医院或者体检机构设立征兵体检站，抽调人员组成征兵体检组开展体检工作。
分句明示机构与承办事项
-/
def check_2e6d9f9fe35d_17 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "会同本级卫生健康部门成立征兵体检指导小组，考察遴选符合设站要求的医院或者体检机构设立征兵体检站，抽调人员组成征兵体检组开展体检工作", .responsible⟩
theorem rule_2e6d9f9fe35d_17 (e : Evidence) :
    review check_2e6d9f9fe35d_17 e = finding check_2e6d9f9fe35d_17.role true ↔ e.sameCase = true ∧
    e.identity check_2e6d9f9fe35d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2e6d9f9fe35d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2e6d9f9fe35d_17.office check_2e6d9f9fe35d_17.remit = .yes :=
  seen_iff check_2e6d9f9fe35d_17 e
example : tests check_2e6d9f9fe35d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十一条（节选）　各机关各部门在职责范围内开展铸牢中华民族共同体意识、促进民族团结进步工作，对在本单位内发生的破坏民族团结进步的行为予以及时制止。
分句明示机构与承办事项
-/
def check_486237c3273b_41 : Rule :=
  ⟨"各机关各部门", "在职责范围内开展铸牢中华民族共同体意识、促进民族团结进步工作，对在本单位内发生的破坏民族团结进步的行为予以及时制止", .responsible⟩
theorem rule_486237c3273b_41 (e : Evidence) :
    review check_486237c3273b_41 e = finding check_486237c3273b_41.role true ↔ e.sameCase = true ∧
    e.identity check_486237c3273b_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_486237c3273b_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_486237c3273b_41.office check_486237c3273b_41.remit = .yes :=
  seen_iff check_486237c3273b_41 e
example : tests check_486237c3273b_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门按照规定的权限，负责本行政区域内矿产资源勘查登记管理工作，依法颁发探矿权证书、勘查许可证。
分句明示机构与承办事项
-/
def check_c3bf56cf6a9a_10 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "按照规定的权限，负责本行政区域内矿产资源勘查登记管理工作，依法颁发探矿权证书、勘查许可证", .responsible⟩
theorem rule_c3bf56cf6a9a_10 (e : Evidence) :
    review check_c3bf56cf6a9a_10 e = finding check_c3bf56cf6a9a_10.role true ↔ e.sameCase = true ∧
    e.identity check_c3bf56cf6a9a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3bf56cf6a9a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3bf56cf6a9a_10.office check_c3bf56cf6a9a_10.remit = .yes :=
  seen_iff check_c3bf56cf6a9a_10 e
example : tests check_c3bf56cf6a9a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第十七条（节选）　县级以上人民政府自然资源主管部门按照规定的权限，负责本行政区域内矿产资源开采登记管理工作，依法颁发采矿权证书、采矿许可证。
分句明示机构与承办事项
-/
def check_c3bf56cf6a9a_17 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "按照规定的权限，负责本行政区域内矿产资源开采登记管理工作，依法颁发采矿权证书、采矿许可证", .responsible⟩
theorem rule_c3bf56cf6a9a_17 (e : Evidence) :
    review check_c3bf56cf6a9a_17 e = finding check_c3bf56cf6a9a_17.role true ↔ e.sameCase = true ∧
    e.identity check_c3bf56cf6a9a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3bf56cf6a9a_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3bf56cf6a9a_17.office check_c3bf56cf6a9a_17.remit = .yes :=
  seen_iff check_c3bf56cf6a9a_17 e
example : tests check_c3bf56cf6a9a_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二十八条（节选）　县级以上人民政府医疗保障部门负责完善精神障碍患者门诊慢特病和住院报销等政策，将符合规定的精神治疗类药品和医疗服务项目纳入基本医疗保险支付范围，并根据实际情况动态调整。
分句明示机构与承办事项
-/
def check_375cf2a653a3_28 : Rule :=
  ⟨"县级以上人民政府医疗保障部门", "负责完善精神障碍患者门诊慢特病和住院报销等政策，将符合规定的精神治疗类药品和医疗服务项目纳入基本医疗保险支付范围，并根据实际情况动态调整", .responsible⟩
theorem rule_375cf2a653a3_28 (e : Evidence) :
    review check_375cf2a653a3_28 e = finding check_375cf2a653a3_28.role true ↔ e.sameCase = true ∧
    e.identity check_375cf2a653a3_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_375cf2a653a3_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_375cf2a653a3_28.office check_375cf2a653a3_28.remit = .yes :=
  seen_iff check_375cf2a653a3_28 e
example : tests check_375cf2a653a3_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第十四条（节选）　县级以上人民政府水行政主管部门会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，制定本行政区域年度用水计划，对年度用水实行总量控制。
分句明示机构与承办事项
-/
def check_fb7cbc8ec7c5_14 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本行政区域使用的水量，制定本行政区域年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_fb7cbc8ec7c5_14 (e : Evidence) :
    review check_fb7cbc8ec7c5_14 e = finding check_fb7cbc8ec7c5_14.role true ↔ e.sameCase = true ∧
    e.identity check_fb7cbc8ec7c5_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb7cbc8ec7c5_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb7cbc8ec7c5_14.office check_fb7cbc8ec7c5_14.remit = .yes :=
  seen_iff check_fb7cbc8ec7c5_14 e
example : tests check_fb7cbc8ec7c5_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第三十条（节选）　宁夏商检机构根据需要，对检验合格的进出口商品加施商检标志；
分句明示机构与承办事项
-/
def check_f48e19602511_30 : Rule :=
  ⟨"宁夏商检机构", "根据需要，对检验合格的进出口商品加施商检标志", .responsible⟩
theorem rule_f48e19602511_30 (e : Evidence) :
    review check_f48e19602511_30 e = finding check_f48e19602511_30.role true ↔ e.sameCase = true ∧
    e.identity check_f48e19602511_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f48e19602511_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f48e19602511_30.office check_f48e19602511_30.remit = .yes :=
  seen_iff check_f48e19602511_30 e
example : tests check_f48e19602511_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第六条（节选）　市、县（区）林业行政主管部门主管本行政区域内野生动物保护管理工作。
分句明示机构与承办事项
-/
def check_0df778fd1941_6 : Rule :=
  ⟨"市、县（区）林业行政主管部门", "主管本行政区域内野生动物保护管理工作", .responsible⟩
theorem rule_0df778fd1941_6 (e : Evidence) :
    review check_0df778fd1941_6 e = finding check_0df778fd1941_6.role true ↔ e.sameCase = true ∧
    e.identity check_0df778fd1941_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0df778fd1941_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0df778fd1941_6.office check_0df778fd1941_6.remit = .yes :=
  seen_iff check_0df778fd1941_6 e
example : tests check_0df778fd1941_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第十条（节选）　各级人民政府应适时组织开展保护野生动物的宣传教育活动。
分句明示机构与承办事项
-/
def check_0df778fd1941_10 : Rule :=
  ⟨"各级人民政府应适时组织", "开展保护野生动物的宣传教育活动", .responsible⟩
theorem rule_0df778fd1941_10 (e : Evidence) :
    review check_0df778fd1941_10 e = finding check_0df778fd1941_10.role true ↔ e.sameCase = true ∧
    e.identity check_0df778fd1941_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0df778fd1941_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0df778fd1941_10.office check_0df778fd1941_10.remit = .yes :=
  seen_iff check_0df778fd1941_10 e
example : tests check_0df778fd1941_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第四条（节选）　县级以上各级人民代表大会审查本级总预算草案及本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_8df3b1e7bbc7_4 : Rule :=
  ⟨"县级以上各级人民代表大会", "审查本级总预算草案及本级总预算执行情况的报告", .responsible⟩
theorem rule_8df3b1e7bbc7_4 (e : Evidence) :
    review check_8df3b1e7bbc7_4 e = finding check_8df3b1e7bbc7_4.role true ↔ e.sameCase = true ∧
    e.identity check_8df3b1e7bbc7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8df3b1e7bbc7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8df3b1e7bbc7_4.office check_8df3b1e7bbc7_4.remit = .yes :=
  seen_iff check_8df3b1e7bbc7_4 e
example : tests check_8df3b1e7bbc7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
