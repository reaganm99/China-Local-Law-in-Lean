import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第五十六条（节选）　省人民政府统筹落实全省义务教育经费，根据各地财力状况，确定省、市（州）、县（市、区）人民政府分担义务教育经费的项目和比例。
明示公共机构与工作事项核对
-/
def check_94d3dd12bdde_56 : Rule :=
  ⟨"省人民政府", "统筹落实全省义务教育经费，根据各地财力状况，确定省、市（州）、县（市、区）人民政府分担义务教育经费的项目和比例", .responsible⟩
theorem rule_94d3dd12bdde_56 (e : Evidence) :
    review check_94d3dd12bdde_56 e = finding check_94d3dd12bdde_56.role true ↔ e.sameCase = true ∧
    e.identity check_94d3dd12bdde_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94d3dd12bdde_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94d3dd12bdde_56.office check_94d3dd12bdde_56.remit = .yes :=
  seen_iff check_94d3dd12bdde_56 e
example : tests check_94d3dd12bdde_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第二十二条（节选）　市州人民政府公安机关会同同级财政、人力资源和社会保障部门负责制定具体薪酬标准。
明示公共机构与工作事项核对
-/
def check_0038ef84349d_22 : Rule :=
  ⟨"市州人民政府公安机关", "会同同级财政、人力资源和社会保障部门负责制定具体薪酬标准", .responsible⟩
theorem rule_0038ef84349d_22 (e : Evidence) :
    review check_0038ef84349d_22 e = finding check_0038ef84349d_22.role true ↔ e.sameCase = true ∧
    e.identity check_0038ef84349d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0038ef84349d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0038ef84349d_22.office check_0038ef84349d_22.remit = .yes :=
  seen_iff check_0038ef84349d_22 e
example : tests check_0038ef84349d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十四条（节选）　农村生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
明示公共机构与工作事项核对
-/
def check_fb350007d8fa_14 : Rule :=
  ⟨"农村生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则", .responsible⟩
theorem rule_fb350007d8fa_14 (e : Evidence) :
    review check_fb350007d8fa_14 e = finding check_fb350007d8fa_14.role true ↔ e.sameCase = true ∧
    e.identity check_fb350007d8fa_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb350007d8fa_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb350007d8fa_14.office check_fb350007d8fa_14.remit = .yes :=
  seen_iff check_fb350007d8fa_14 e
example : tests check_fb350007d8fa_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十一条（节选）　工商行政管理部门会同其他有关行政主管部门，对招标投标、拍卖和各类展销会、交易会、订货会等订立、履行合同的情况进行监督管理。
明示公共机构与工作事项核对
-/
def check_997b5354c23e_11 : Rule :=
  ⟨"工商行政管理部门", "会同其他有关行政主管部门，对招标投标、拍卖和各类展销会、交易会、订货会等订立、履行合同的情况进行监督管理", .responsible⟩
theorem rule_997b5354c23e_11 (e : Evidence) :
    review check_997b5354c23e_11 e = finding check_997b5354c23e_11.role true ↔ e.sameCase = true ∧
    e.identity check_997b5354c23e_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_997b5354c23e_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_997b5354c23e_11.office check_997b5354c23e_11.remit = .yes :=
  seen_iff check_997b5354c23e_11 e
example : tests check_997b5354c23e_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十六条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，颁发代表证书。
明示公共机构与工作事项核对
-/
def check_c41837ddbaee_46 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，颁发代表证书", .responsible⟩
theorem rule_c41837ddbaee_46 (e : Evidence) :
    review check_c41837ddbaee_46 e = finding check_c41837ddbaee_46.role true ↔ e.sameCase = true ∧
    e.identity check_c41837ddbaee_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c41837ddbaee_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c41837ddbaee_46.office check_c41837ddbaee_46.remit = .yes :=
  seen_iff check_c41837ddbaee_46 e
example : tests check_c41837ddbaee_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十二条（节选）　各级人民政府及其有关部门对困境未成年人实施分类保障，健全服务体系和救助保护机制，采取措施满足其生活、教育、安全、医疗康复、住房等方面的基本需要。
明示公共机构与工作事项核对
-/
def check_48f5db816f89_72 : Rule :=
  ⟨"各级人民政府及其有关部门", "对困境未成年人实施分类保障，健全服务体系和救助保护机制，采取措施满足其生活、教育、安全、医疗康复、住房等方面的基本需要", .responsible⟩
theorem rule_48f5db816f89_72 (e : Evidence) :
    review check_48f5db816f89_72 e = finding check_48f5db816f89_72.role true ↔ e.sameCase = true ∧
    e.identity check_48f5db816f89_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48f5db816f89_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48f5db816f89_72.office check_48f5db816f89_72.remit = .yes :=
  seen_iff check_48f5db816f89_72 e
example : tests check_48f5db816f89_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十七条（节选）　县级以上人民政府根据经济社会发展和市场需求，制定并实施职业能力开发、教育培训计划，整合职业教育培训资源，统筹协调各类培训机构，大力发展职业教育，促进劳动者提高职业技能，增强就业能力和创业能力。
明示公共机构与工作事项核对
-/
def check_dfe0c77d9a1e_37 : Rule :=
  ⟨"县级以上人民政府", "根据经济社会发展和市场需求，制定并实施职业能力开发、教育培训计划，整合职业教育培训资源，统筹协调各类培训机构，大力发展职业教育，促进劳动者提高职业技能，增强就业能力和创业能力", .responsible⟩
theorem rule_dfe0c77d9a1e_37 (e : Evidence) :
    review check_dfe0c77d9a1e_37 e = finding check_dfe0c77d9a1e_37.role true ↔ e.sameCase = true ∧
    e.identity check_dfe0c77d9a1e_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dfe0c77d9a1e_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dfe0c77d9a1e_37.office check_dfe0c77d9a1e_37.remit = .yes :=
  seen_iff check_dfe0c77d9a1e_37 e
example : tests check_dfe0c77d9a1e_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第六条（节选）　市（州）、县（市、区）人民政府数据主管部门负责本行政区域内数据资源整合共享和开发利用等有关工作，发展改革、公安、国家安全、网信等部门和单位在各自职责范围内做好数据相关工作。
明示公共机构与工作事项核对
-/
def check_178da1c14f8d_6 : Rule :=
  ⟨"市（州）、县（市、区）人民政府数据主管部门", "负责本行政区域内数据资源整合共享和开发利用等有关工作，发展改革、公安、国家安全、网信等部门和单位在各自职责范围内做好数据相关工作", .responsible⟩
theorem rule_178da1c14f8d_6 (e : Evidence) :
    review check_178da1c14f8d_6 e = finding check_178da1c14f8d_6.role true ↔ e.sameCase = true ∧
    e.identity check_178da1c14f8d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_178da1c14f8d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_178da1c14f8d_6.office check_178da1c14f8d_6.remit = .yes :=
  seen_iff check_178da1c14f8d_6 e
example : tests check_178da1c14f8d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第十一条（节选）　县级以上人民政府燃气主管部门按照城乡统筹的原则，有计划、分步骤推进乡镇燃气管网建设，对具备供气条件的农村地区实施管道供气。
明示公共机构与工作事项核对
-/
def check_35cd305b4b5f_11 : Rule :=
  ⟨"县级以上人民政府燃气主管部门", "按照城乡统筹的原则，有计划、分步骤推进乡镇燃气管网建设，对具备供气条件的农村地区实施管道供气", .responsible⟩
theorem rule_35cd305b4b5f_11 (e : Evidence) :
    review check_35cd305b4b5f_11 e = finding check_35cd305b4b5f_11.role true ↔ e.sameCase = true ∧
    e.identity check_35cd305b4b5f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35cd305b4b5f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35cd305b4b5f_11.office check_35cd305b4b5f_11.remit = .yes :=
  seen_iff check_35cd305b4b5f_11 e
example : tests check_35cd305b4b5f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第九条（节选）　县级以上人民政府对共同生活的家庭成员人均收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的家庭，给予最低生活保障。
明示公共机构与工作事项核对
-/
def check_341d47226214_9 : Rule :=
  ⟨"县级以上人民政府", "对共同生活的家庭成员人均收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的家庭，给予最低生活保障", .responsible⟩
theorem rule_341d47226214_9 (e : Evidence) :
    review check_341d47226214_9 e = finding check_341d47226214_9.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_9.office check_341d47226214_9.remit = .yes :=
  seen_iff check_341d47226214_9 e
example : tests check_341d47226214_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十五条（节选）　县级以上人民政府对最低生活保障家庭成员、特困供养人员、低收入家庭中的老年人、未成年人、重度残疾人、重病患者以及其他特殊困难人员给予医疗救助。
明示公共机构与工作事项核对
-/
def check_341d47226214_25 : Rule :=
  ⟨"县级以上人民政府", "对最低生活保障家庭成员、特困供养人员、低收入家庭中的老年人、未成年人、重度残疾人、重病患者以及其他特殊困难人员给予医疗救助", .responsible⟩
theorem rule_341d47226214_25 (e : Evidence) :
    review check_341d47226214_25 e = finding check_341d47226214_25.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_25.office check_341d47226214_25.remit = .yes :=
  seen_iff check_341d47226214_25 e
example : tests check_341d47226214_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十六条（节选）　县级以上人民政府对符合规定标准的住房困难的最低生活保障家庭、分散供养的特困人员，给予住房救助。
明示公共机构与工作事项核对
-/
def check_341d47226214_36 : Rule :=
  ⟨"县级以上人民政府", "对符合规定标准的住房困难的最低生活保障家庭、分散供养的特困人员，给予住房救助", .responsible⟩
theorem rule_341d47226214_36 (e : Evidence) :
    review check_341d47226214_36 e = finding check_341d47226214_36.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_36.office check_341d47226214_36.remit = .yes :=
  seen_iff check_341d47226214_36 e
example : tests check_341d47226214_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十二条（节选）　县级以上人民政府对最低生活保障家庭中法定劳动年龄内有劳动能力并处于失业状态的成员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、职业技能鉴定补贴等办法，给予就业救助。
明示公共机构与工作事项核对
-/
def check_341d47226214_42 : Rule :=
  ⟨"县级以上人民政府", "对最低生活保障家庭中法定劳动年龄内有劳动能力并处于失业状态的成员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、职业技能鉴定补贴等办法，给予就业救助", .responsible⟩
theorem rule_341d47226214_42 (e : Evidence) :
    review check_341d47226214_42 e = finding check_341d47226214_42.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_42.office check_341d47226214_42.remit = .yes :=
  seen_iff check_341d47226214_42 e
example : tests check_341d47226214_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第四条（节选）　县级以上人民政府有关部门在各自职责范围内履行节约能源监督管理工作，并接受本级节能行政主管部门的指导。
明示公共机构与工作事项核对
-/
def check_458f84237c09_4 : Rule :=
  ⟨"县级以上人民政府有关部门", "在各自职责范围内履行节约能源监督管理工作，并接受本级节能行政主管部门的指导", .responsible⟩
theorem rule_458f84237c09_4 (e : Evidence) :
    review check_458f84237c09_4 e = finding check_458f84237c09_4.role true ↔ e.sameCase = true ∧
    e.identity check_458f84237c09_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_458f84237c09_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_458f84237c09_4.office check_458f84237c09_4.remit = .yes :=
  seen_iff check_458f84237c09_4 e
example : tests check_458f84237c09_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八条（节选）　省人民政府生态环境主管部门会同应急管理、自然资源、水行政、气象等有关主管部门和黄河流域市（州）人民政府建立健全黄河流域突发生态环境事件应急联动工作机制，与省突发事件应急体系相衔接，加强对黄河流域突发生态环境事件的应对管理。
明示公共机构与工作事项核对
-/
def check_480693c61ae8_8 : Rule :=
  ⟨"省人民政府生态环境主管部门", "会同应急管理、自然资源、水行政、气象等有关主管部门和黄河流域市（州）人民政府建立健全黄河流域突发生态环境事件应急联动工作机制，与省突发事件应急体系相衔接，加强对黄河流域突发生态环境事件的应对管理", .responsible⟩
theorem rule_480693c61ae8_8 (e : Evidence) :
    review check_480693c61ae8_8 e = finding check_480693c61ae8_8.role true ↔ e.sameCase = true ∧
    e.identity check_480693c61ae8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_480693c61ae8_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_480693c61ae8_8.office check_480693c61ae8_8.remit = .yes :=
  seen_iff check_480693c61ae8_8 e
example : tests check_480693c61ae8_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五十条（节选）　省人民政府加强对刘家峡、九甸峡等干支流骨干水库库区和水源地的规范化管理建设，按照规定合理预留水库库容，强化水土保持、生态保护、污染防治和地质灾害防治工作。
明示公共机构与工作事项核对
-/
def check_480693c61ae8_50 : Rule :=
  ⟨"省人民政府", "加强对刘家峡、九甸峡等干支流骨干水库库区和水源地的规范化管理建设，按照规定合理预留水库库容，强化水土保持、生态保护、污染防治和地质灾害防治工作", .responsible⟩
theorem rule_480693c61ae8_50 (e : Evidence) :
    review check_480693c61ae8_50 e = finding check_480693c61ae8_50.role true ↔ e.sameCase = true ∧
    e.identity check_480693c61ae8_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_480693c61ae8_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_480693c61ae8_50.office check_480693c61ae8_50.remit = .yes :=
  seen_iff check_480693c61ae8_50 e
example : tests check_480693c61ae8_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
