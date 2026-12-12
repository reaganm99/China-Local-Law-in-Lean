import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十三条（节选）　有关单位进行专业技术职务任职资格评审时，可以将申请人获得专利权的情况作为评审的依据之一。
当时授权分支核对
-/
def check_a1bbd7e17e95_13 : Rule := ⟨"有关单位进行专业技术职务任职资格评审时", .atEvent, "", .permission, "将申请人获得专利权的情况作为评审的依据之一"⟩
theorem rule_a1bbd7e17e95_13 (e : Evidence) :
    favorable (review check_a1bbd7e17e95_13 e) ↔ supported check_a1bbd7e17e95_13 e :=
  review_iff check_a1bbd7e17e95_13 e
example : tests check_a1bbd7e17e95_13 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第二十四条（节选）　学校未尽职责范围内的相关义务致使学生遭受人身伤害，或者导致学生致他人人身伤害的，应当承担与其过错相应的赔偿责任。
条件履责分支核对
-/
def check_86f0be16c33f_24 : Rule := ⟨"学校未尽职责范围内的相关义务致使学生遭受人身伤害，或者导致学生致他人人身伤害的", .caseFact, "", .duty, "承担与其过错相应的赔偿责任"⟩
theorem rule_86f0be16c33f_24 (e : Evidence) :
    favorable (review check_86f0be16c33f_24 e) ↔ supported check_86f0be16c33f_24 e :=
  review_iff check_86f0be16c33f_24 e
example : tests check_86f0be16c33f_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第二十九条（节选）　学校教职员工在履行职务中造成伤害事故的，学校承担赔偿责任后，可以向有故意或者重大过失的责任人追偿。
事后授权分支核对
-/
def check_86f0be16c33f_29 : Rule := ⟨"学校教职员工在履行职务中造成伤害事故的，学校承担赔偿责任后", .after, "", .permission, "向有故意或者重大过失的责任人追偿"⟩
theorem rule_86f0be16c33f_29 (e : Evidence) :
    favorable (review check_86f0be16c33f_29 e) ↔ supported check_86f0be16c33f_29 e :=
  review_iff check_86f0be16c33f_29 e
example : tests check_86f0be16c33f_29 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十条（节选）　业主委员会任期届满前，街道办事处、乡镇人民政府应当督促、指导业主委员会提前做好换届准备，及时按照有关规定组织换届选举。
事前履责分支核对
-/
def check_f5f9713e0230_20 : Rule := ⟨"业主委员会任期届满前", .before, "街道办事处、乡镇人民政府", .duty, "督促、指导业主委员会提前做好换届准备，及时按照有关规定组织换届选举"⟩
theorem rule_f5f9713e0230_20 (e : Evidence) :
    favorable (review check_f5f9713e0230_20 e) ↔ supported check_f5f9713e0230_20 e :=
  review_iff check_f5f9713e0230_20 e
example : tests check_f5f9713e0230_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第三十二条（节选）　未纳入近期建设或改造计划，确需进行企业、公益事业、公共服务设施、住宅建设的，必须依法办理建设工程规划许可证。
条件履责分支核对
-/
def check_a3a759068a4b_32 : Rule := ⟨"未纳入近期建设或改造计划，确需进行企业、公益事业、公共服务设施、住宅建设的", .caseFact, "", .duty, "依法办理建设工程规划许可证"⟩
theorem rule_a3a759068a4b_32 (e : Evidence) :
    favorable (review check_a3a759068a4b_32 e) ↔ supported check_a3a759068a4b_32 e :=
  review_iff check_a3a759068a4b_32 e
example : tests check_a3a759068a4b_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十四条（节选）　城乡规划主管部门、有关执法部门或者机构、乡镇人民政府对违法建设的举报或者控告，属于本部门职责范围的，应当及时受理，依法进行核实、处理，并公开核查处理结果；
条件履责分支核对
-/
def check_a3a759068a4b_54 : Rule := ⟨"城乡规划主管部门、有关执法部门或者机构、乡镇人民政府对违法建设的举报或者控告，属于本部门职责范围的", .caseFact, "", .duty, "及时受理，依法进行核实、处理，并公开核查处理结果"⟩
theorem rule_a3a759068a4b_54 (e : Evidence) :
    favorable (review check_a3a759068a4b_54 e) ↔ supported check_a3a759068a4b_54 e :=
  review_iff check_a3a759068a4b_54 e
example : tests check_a3a759068a4b_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十八条（节选）　因城市建设确需迁移、拆除、占用公交设施的，建设单位必须报经公交主管部门同意，并按照规划补建或者依据有关规定给予经济补偿。
条件履责分支核对
-/
def check_f26ccb379476_18 : Rule := ⟨"因城市建设确需迁移、拆除、占用公交设施的", .caseFact, "建设单位", .duty, "报经公交主管部门同意，并按照规划补建或者依据有关规定给予经济补偿"⟩
theorem rule_f26ccb379476_18 (e : Evidence) :
    favorable (review check_f26ccb379476_18 e) ↔ supported check_f26ccb379476_18 e :=
  review_iff check_f26ccb379476_18 e
example : tests check_f26ccb379476_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十七条（节选）　在城市主要街道的临街建筑进行外部装修、搭建以及在城市街道两侧或者公共场所设置商亭、固定摊点、电话亭的，有关部门在办理相关手续前，应当征求市容环境卫生行政主管部门的意见。
事前履责分支核对
-/
def check_093afb1bf54f_17 : Rule := ⟨"在城市主要街道的临街建筑进行外部装修、搭建以及在城市街道两侧或者公共场所设置商亭、固定摊点、电话亭的，有关部门在办理相关手续前", .before, "", .duty, "征求市容环境卫生行政主管部门的意见"⟩
theorem rule_093afb1bf54f_17 (e : Evidence) :
    favorable (review check_093afb1bf54f_17 e) ↔ supported check_093afb1bf54f_17 e :=
  review_iff check_093afb1bf54f_17 e
example : tests check_093afb1bf54f_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十五条（节选）　项目预算超过批复概算百分之十以上的，建设单位应当重新编制初步设计和概算，报市发展改革行政主管部门批准。
条件履责分支核对
-/
def check_7af87f512e5e_15 : Rule := ⟨"项目预算超过批复概算百分之十以上的", .caseFact, "建设单位", .duty, "重新编制初步设计和概算，报市发展改革行政主管部门批准"⟩
theorem rule_7af87f512e5e_15 (e : Evidence) :
    favorable (review check_7af87f512e5e_15 e) ↔ supported check_7af87f512e5e_15 e :=
  review_iff check_7af87f512e5e_15 e
example : tests check_7af87f512e5e_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十一条（节选）　新建、改建、扩建建设项目，需要取水或者取水事项发生较大变更的，建设单位应当自行或者委托有关单位对其建设项目进行水资源论证，编制建设项目水资源论证报告书或者填写水资源论证表。
条件履责分支核对
-/
def check_a9d4d3f23301_21 : Rule := ⟨"新建、改建、扩建建设项目，需要取水或者取水事项发生较大变更的", .caseFact, "建设单位", .duty, "自行或者委托有关单位对其建设项目进行水资源论证，编制建设项目水资源论证报告书或者填写水资源论证表"⟩
theorem rule_a9d4d3f23301_21 (e : Evidence) :
    favorable (review check_a9d4d3f23301_21 e) ↔ supported check_a9d4d3f23301_21 e :=
  review_iff check_a9d4d3f23301_21 e
example : tests check_a9d4d3f23301_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十二条（节选）　需由国家审批、核准的建设项目，未取得取水申请批准文件的，项目主管部门不得审批、核准该建设项目。
条件禁令分支核对
-/
def check_a9d4d3f23301_22 : Rule := ⟨"需由国家审批、核准的建设项目，未取得取水申请批准文件的", .caseFact, "项目主管部门", .ban, "审批、核准该建设项目"⟩
theorem rule_a9d4d3f23301_22 (e : Evidence) :
    favorable (review check_a9d4d3f23301_22 e) ↔ supported check_a9d4d3f23301_22 e :=
  review_iff check_a9d4d3f23301_22 e
example : tests check_a9d4d3f23301_22 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十五条（节选）　经批准征收、占用湿地并转为其他用途的，用地单位应当按照先补后占、占补平衡的原则，负责恢复或者重建与所占湿地面积和质量相当的湿地，确保湿地面积不减少。
条件履责分支核对
-/
def check_feaebb307d06_25 : Rule := ⟨"经批准征收、占用湿地并转为其他用途的", .caseFact, "用地单位", .duty, "按照先补后占、占补平衡的原则，负责恢复或者重建与所占湿地面积和质量相当的湿地，确保湿地面积不减少"⟩
theorem rule_feaebb307d06_25 (e : Evidence) :
    favorable (review check_feaebb307d06_25 e) ↔ supported check_feaebb307d06_25 e :=
  review_iff check_feaebb307d06_25 e
example : tests check_feaebb307d06_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十七条（节选）　因历史原因、公共利益或者重大自然灾害等，导致湿地面积减少、生态功能退化，经科学论证确需恢复的，湿地所在地市、县（区）人民政府应当及时采取措施予以修复。
条件履责分支核对
-/
def check_feaebb307d06_27 : Rule := ⟨"因历史原因、公共利益或者重大自然灾害等，导致湿地面积减少、生态功能退化，经科学论证确需恢复的", .caseFact, "湿地所在地市、县（区）人民政府", .duty, "及时采取措施予以修复"⟩
theorem rule_feaebb307d06_27 (e : Evidence) :
    favorable (review check_feaebb307d06_27 e) ↔ supported check_feaebb307d06_27 e :=
  review_iff check_feaebb307d06_27 e
example : tests check_feaebb307d06_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第六条（节选）　燃气发展规划批准后，涉及空间布局和用地需求的，应当纳入城市控制性详细规划。
条件履责分支核对
-/
def check_615ac503356b_6 : Rule := ⟨"燃气发展规划批准后，涉及空间布局和用地需求的", .caseFact, "", .duty, "纳入城市控制性详细规划"⟩
theorem rule_615ac503356b_6 (e : Evidence) :
    favorable (review check_615ac503356b_6 e) ↔ supported check_615ac503356b_6 e :=
  review_iff check_615ac503356b_6 e
example : tests check_615ac503356b_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十一条（节选）　管道燃气用户改装、拆除燃气经营企业维护范围内的管道燃气设施的，应当征得燃气经营企业的同意，委托具有相应资质的企业实施，费用标准由物价部门核定。
条件履责分支核对
-/
def check_615ac503356b_31 : Rule := ⟨"管道燃气用户改装、拆除燃气经营企业维护范围内的管道燃气设施的", .caseFact, "", .duty, "征得燃气经营企业的同意，委托具有相应资质的企业实施，费用标准由物价部门核定"⟩
theorem rule_615ac503356b_31 (e : Evidence) :
    favorable (review check_615ac503356b_31 e) ↔ supported check_615ac503356b_31 e :=
  review_iff check_615ac503356b_31 e
example : tests check_615ac503356b_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十五条（节选）　在燃气管道设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，应当与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件履责分支核对
-/
def check_615ac503356b_35 : Rule := ⟨"在燃气管道设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的", .caseFact, "", .duty, "与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施"⟩
theorem rule_615ac503356b_35 (e : Evidence) :
    favorable (review check_615ac503356b_35 e) ↔ supported check_615ac503356b_35 e :=
  review_iff check_615ac503356b_35 e
example : tests check_615ac503356b_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第十六条（节选）　用水单位新建、改建、扩建建设项目，需要临时用水的，应当持建设项目规划许可证及相关手续到节约用水管理机构办理临时用水计划指标。
条件履责分支核对
-/
def check_e0e9044255aa_16 : Rule := ⟨"用水单位新建、改建、扩建建设项目，需要临时用水的", .caseFact, "", .duty, "持建设项目规划许可证及相关手续到节约用水管理机构办理临时用水计划指标"⟩
theorem rule_e0e9044255aa_16 (e : Evidence) :
    favorable (review check_e0e9044255aa_16 e) ↔ supported check_e0e9044255aa_16 e :=
  review_iff check_e0e9044255aa_16 e
example : tests check_e0e9044255aa_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
