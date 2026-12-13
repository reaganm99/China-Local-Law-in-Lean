import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第五条（节选）　常务委员会审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_fce6857bffaa_5 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_fce6857bffaa_5 (e : Evidence) :
    completed check_fce6857bffaa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fce6857bffaa_5.scope = .yes ∧
    e.identity check_fce6857bffaa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fce6857bffaa_5.office check_fce6857bffaa_5.task = .yes ∧
    e.recorded check_fce6857bffaa_5.office check_fce6857bffaa_5.task = .yes ∧ routeCheck check_fce6857bffaa_5.route e = .yes :=
  completed_iff check_fce6857bffaa_5 e
example : tests check_fce6857bffaa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第三十五条（节选）　省人民政府筹集和省财政拨款的公路建设、养护资金由省交通运输主管部门根据公路建设、养护项目投资计划和年度预算，综合平衡，统筹安排，专款专用。
指定主体实际经办的核对
-/
def check_fd7c93069473_35 : Rule :=
  ⟨"省人民政府筹集和省财政拨款的公路建设、养护资金由", "省交通运输主管部门", "根据公路建设、养护项目投资计划和年度预算，综合平衡，统筹安排，专款专用", .routine⟩
theorem rule_fd7c93069473_35 (e : Evidence) :
    completed check_fd7c93069473_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd7c93069473_35.scope = .yes ∧
    e.identity check_fd7c93069473_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd7c93069473_35.office check_fd7c93069473_35.task = .yes ∧
    e.recorded check_fd7c93069473_35.office check_fd7c93069473_35.task = .yes ∧ routeCheck check_fd7c93069473_35.route e = .yes :=
  completed_iff check_fd7c93069473_35 e
example : tests check_fd7c93069473_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
原文节选
第二十七条（节选）　对承担水源涵养义务的地区应给予补偿，具体办法由省人民政府另行制定。
指定主体实际经办的核对
-/
def check_fab2807a45f4_27 : Rule :=
  ⟨"对承担水源涵养义务的地区应给予补偿，具体办法由", "省人民政府", "另行制定", .routine⟩
theorem rule_fab2807a45f4_27 (e : Evidence) :
    completed check_fab2807a45f4_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_fab2807a45f4_27.scope = .yes ∧
    e.identity check_fab2807a45f4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fab2807a45f4_27.office check_fab2807a45f4_27.task = .yes ∧
    e.recorded check_fab2807a45f4_27.office check_fab2807a45f4_27.task = .yes ∧ routeCheck check_fab2807a45f4_27.route e = .yes :=
  completed_iff check_fab2807a45f4_27 e
example : tests check_fab2807a45f4_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第十九条（节选）　农业承包合同当事人要求鉴证的，由乡农业承包合同主管机关予以鉴证，按规定收取鉴证费。
指定主体实际经办的核对
-/
def check_77494c24e603_19 : Rule :=
  ⟨"农业承包合同当事人要求鉴证的，由", "乡农业承包合同主管机关", "予以鉴证，按规定收取鉴证费", .routine⟩
theorem rule_77494c24e603_19 (e : Evidence) :
    completed check_77494c24e603_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_77494c24e603_19.scope = .yes ∧
    e.identity check_77494c24e603_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_77494c24e603_19.office check_77494c24e603_19.task = .yes ∧
    e.recorded check_77494c24e603_19.office check_77494c24e603_19.task = .yes ∧ routeCheck check_77494c24e603_19.route e = .yes :=
  completed_iff check_77494c24e603_19 e
example : tests check_77494c24e603_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第五条（节选）　选举委员会设立办公室，负责处理日常工作。
指定主体实际经办的核对
-/
def check_d2e74a1f21c2_5 : Rule :=
  ⟨"选举委员会", "选举委员会", "设立办公室，负责处理日常工作", .routine⟩
theorem rule_d2e74a1f21c2_5 (e : Evidence) :
    completed check_d2e74a1f21c2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2e74a1f21c2_5.scope = .yes ∧
    e.identity check_d2e74a1f21c2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2e74a1f21c2_5.office check_d2e74a1f21c2_5.task = .yes ∧
    e.recorded check_d2e74a1f21c2_5.office check_d2e74a1f21c2_5.task = .yes ∧ routeCheck check_d2e74a1f21c2_5.route e = .yes :=
  completed_iff check_d2e74a1f21c2_5 e
example : tests check_d2e74a1f21c2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第十三条（节选）　县、区和乡、镇人民代表大会代表名额，由本级选举委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_d2e74a1f21c2_13 : Rule :=
  ⟨"县、区和乡、镇人民代表大会代表名额，由", "本级选举委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_d2e74a1f21c2_13 (e : Evidence) :
    completed check_d2e74a1f21c2_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2e74a1f21c2_13.scope = .yes ∧
    e.identity check_d2e74a1f21c2_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2e74a1f21c2_13.office check_d2e74a1f21c2_13.task = .yes ∧
    e.recorded check_d2e74a1f21c2_13.office check_d2e74a1f21c2_13.task = .yes ∧ routeCheck check_d2e74a1f21c2_13.route e = .yes :=
  completed_iff check_d2e74a1f21c2_13 e
example : tests check_d2e74a1f21c2_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第六条（节选）　生态环境主管部门对本行政区域内固体废物污染环境防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_4ccffeecb6d9_6 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内固体废物污染环境防治工作实施统一监督管理", .routine⟩
theorem rule_4ccffeecb6d9_6 (e : Evidence) :
    completed check_4ccffeecb6d9_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_4ccffeecb6d9_6.scope = .yes ∧
    e.identity check_4ccffeecb6d9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4ccffeecb6d9_6.office check_4ccffeecb6d9_6.task = .yes ∧
    e.recorded check_4ccffeecb6d9_6.office check_4ccffeecb6d9_6.task = .yes ∧ routeCheck check_4ccffeecb6d9_6.route e = .yes :=
  completed_iff check_4ccffeecb6d9_6 e
example : tests check_4ccffeecb6d9_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第四十条（节选）　网信部门依照法律、行政法规的规定，负责统筹协调网络数据安全和相关监督管理工作。
指定主体实际经办的核对
-/
def check_7cf02a14d973_40 : Rule :=
  ⟨"网信部门", "网信部门", "依照法律、行政法规的规定，负责统筹协调网络数据安全和相关监督管理工作", .routine⟩
theorem rule_7cf02a14d973_40 (e : Evidence) :
    completed check_7cf02a14d973_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_7cf02a14d973_40.scope = .yes ∧
    e.identity check_7cf02a14d973_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7cf02a14d973_40.office check_7cf02a14d973_40.task = .yes ∧
    e.recorded check_7cf02a14d973_40.office check_7cf02a14d973_40.task = .yes ∧ routeCheck check_7cf02a14d973_40.route e = .yes :=
  completed_iff check_7cf02a14d973_40 e
example : tests check_7cf02a14d973_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五条（节选）　省、市、县人民政府生态环境主管部门依法对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_c35d5f74b45e_5 : Rule :=
  ⟨"省、市、县人民政府生态环境主管部门", "省、市、县人民政府生态环境主管部门", "依法对大气污染防治实施统一监督管理", .routine⟩
theorem rule_c35d5f74b45e_5 (e : Evidence) :
    completed check_c35d5f74b45e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c35d5f74b45e_5.scope = .yes ∧
    e.identity check_c35d5f74b45e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c35d5f74b45e_5.office check_c35d5f74b45e_5.task = .yes ∧
    e.recorded check_c35d5f74b45e_5.office check_c35d5f74b45e_5.task = .yes ∧ routeCheck check_c35d5f74b45e_5.route e = .yes :=
  completed_iff check_c35d5f74b45e_5 e
example : tests check_c35d5f74b45e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第七条（节选）　用人单位按照本单位工资总额的2％缴纳失业保险费，用人单位职工按照本人工资的1％缴纳失业保险费。
指定主体实际经办的核对
-/
def check_3aadb7c6210c_7 : Rule :=
  ⟨"用人单位", "用人单位", "按照本单位工资总额的2％缴纳失业保险费，用人单位职工按照本人工资的1％缴纳失业保险费", .routine⟩
theorem rule_3aadb7c6210c_7 (e : Evidence) :
    completed check_3aadb7c6210c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_3aadb7c6210c_7.scope = .yes ∧
    e.identity check_3aadb7c6210c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3aadb7c6210c_7.office check_3aadb7c6210c_7.task = .yes ∧
    e.recorded check_3aadb7c6210c_7.office check_3aadb7c6210c_7.task = .yes ∧ routeCheck check_3aadb7c6210c_7.route e = .yes :=
  completed_iff check_3aadb7c6210c_7 e
example : tests check_3aadb7c6210c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十二条（节选）　省、市、县人民政府对见义勇为人员，根据其表现和贡献及时给予奖励。
指定主体实际经办的核对
-/
def check_d780a4c143d3_12 : Rule :=
  ⟨"省、市、县人民政府", "省、市、县人民政府", "对见义勇为人员，根据其表现和贡献及时给予奖励", .routine⟩
theorem rule_d780a4c143d3_12 (e : Evidence) :
    completed check_d780a4c143d3_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_d780a4c143d3_12.scope = .yes ∧
    e.identity check_d780a4c143d3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d780a4c143d3_12.office check_d780a4c143d3_12.task = .yes ∧
    e.recorded check_d780a4c143d3_12.office check_d780a4c143d3_12.task = .yes ∧ routeCheck check_d780a4c143d3_12.route e = .yes :=
  completed_iff check_d780a4c143d3_12 e
example : tests check_d780a4c143d3_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第三十三条（节选）　同一建筑物内两个以上生产经营单位共同委托物业服务企业或者其他管理人进行管理的，由物业服务企业或者其他管理人依照委托协议承担其管理范围内的安全生产管理职责。
指定主体实际经办的核对
-/
def check_bc112a34703f_33 : Rule :=
  ⟨"同一建筑物内两个以上生产经营单位共同委托物业服务企业或者其他管理人进行管理的，由", "物业服务企业或者其他管理人", "依照委托协议承担其管理范围内的安全生产管理职责", .routine⟩
theorem rule_bc112a34703f_33 (e : Evidence) :
    completed check_bc112a34703f_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc112a34703f_33.scope = .yes ∧
    e.identity check_bc112a34703f_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc112a34703f_33.office check_bc112a34703f_33.task = .yes ∧
    e.recorded check_bc112a34703f_33.office check_bc112a34703f_33.task = .yes ∧ routeCheck check_bc112a34703f_33.route e = .yes :=
  completed_iff check_bc112a34703f_33 e
example : tests check_bc112a34703f_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第三十四条（节选）　地方各级人民代表大会代表资格的终止，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表原选举单位或者原选区。
指定主体实际经办的核对
-/
def check_fb49ccef8641_34 : Rule :=
  ⟨"地方各级人民代表大会代表资格的终止，由", "本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "通知代表原选举单位或者原选区", .routine⟩
theorem rule_fb49ccef8641_34 (e : Evidence) :
    completed check_fb49ccef8641_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_fb49ccef8641_34.scope = .yes ∧
    e.identity check_fb49ccef8641_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fb49ccef8641_34.office check_fb49ccef8641_34.task = .yes ∧
    e.recorded check_fb49ccef8641_34.office check_fb49ccef8641_34.task = .yes ∧ routeCheck check_fb49ccef8641_34.route e = .yes :=
  completed_iff check_fb49ccef8641_34 e
example : tests check_fb49ccef8641_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第四条（节选）　各级人民政府科学技术行政部门对农业技术推广工作进行指导。
指定主体实际经办的核对
-/
def check_32defba479e6_4 : Rule :=
  ⟨"各级人民政府科学技术行政部门", "各级人民政府科学技术行政部门", "对农业技术推广工作进行指导", .routine⟩
theorem rule_32defba479e6_4 (e : Evidence) :
    completed check_32defba479e6_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_32defba479e6_4.scope = .yes ∧
    e.identity check_32defba479e6_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32defba479e6_4.office check_32defba479e6_4.task = .yes ∧
    e.recorded check_32defba479e6_4.office check_32defba479e6_4.task = .yes ∧ routeCheck check_32defba479e6_4.route e = .yes :=
  completed_iff check_32defba479e6_4 e
example : tests check_32defba479e6_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十八条（节选）　提倡和鼓励农业技术推广机构及有关单位开展产前、产中、产后系列化和科农（工）贸一体化服务，兴办农产品加工、保鲜、储运及其他经济实体。
指定主体实际经办的核对
-/
def check_32defba479e6_18 : Rule :=
  ⟨"提倡和鼓励农业技术推广机构及有关单位", "提倡和鼓励农业技术推广机构及有关单位", "开展产前、产中、产后系列化和科农（工）贸一体化服务，兴办农产品加工、保鲜、储运及其他经济实体", .routine⟩
theorem rule_32defba479e6_18 (e : Evidence) :
    completed check_32defba479e6_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_32defba479e6_18.scope = .yes ∧
    e.identity check_32defba479e6_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32defba479e6_18.office check_32defba479e6_18.task = .yes ∧
    e.recorded check_32defba479e6_18.office check_32defba479e6_18.task = .yes ∧ routeCheck check_32defba479e6_18.route e = .yes :=
  completed_iff check_32defba479e6_18 e
example : tests check_32defba479e6_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第二十九条（节选）　质量技术监督部门对农民专业合作社办理的组织机构代码证，免收年检费。
指定主体实际经办的核对
-/
def check_7ce4974ab7a9_29 : Rule :=
  ⟨"质量技术监督部门", "质量技术监督部门", "对农民专业合作社办理的组织机构代码证，免收年检费", .routine⟩
theorem rule_7ce4974ab7a9_29 (e : Evidence) :
    completed check_7ce4974ab7a9_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ce4974ab7a9_29.scope = .yes ∧
    e.identity check_7ce4974ab7a9_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ce4974ab7a9_29.office check_7ce4974ab7a9_29.task = .yes ∧
    e.recorded check_7ce4974ab7a9_29.office check_7ce4974ab7a9_29.task = .yes ∧ routeCheck check_7ce4974ab7a9_29.route e = .yes :=
  completed_iff check_7ce4974ab7a9_29 e
example : tests check_7ce4974ab7a9_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第三十二条（节选）　电力部门对农民专业合作社的农业生产用电，按照农用电价收取费用。
指定主体实际经办的核对
-/
def check_7ce4974ab7a9_32 : Rule :=
  ⟨"电力部门", "电力部门", "对农民专业合作社的农业生产用电，按照农用电价收取费用", .routine⟩
theorem rule_7ce4974ab7a9_32 (e : Evidence) :
    completed check_7ce4974ab7a9_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ce4974ab7a9_32.scope = .yes ∧
    e.identity check_7ce4974ab7a9_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ce4974ab7a9_32.office check_7ce4974ab7a9_32.task = .yes ∧
    e.recorded check_7ce4974ab7a9_32.office check_7ce4974ab7a9_32.task = .yes ∧ routeCheck check_7ce4974ab7a9_32.route e = .yes :=
  completed_iff check_7ce4974ab7a9_32 e
example : tests check_7ce4974ab7a9_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六条（节选）　常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_2f9819b82902_6 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_2f9819b82902_6 (e : Evidence) :
    completed check_2f9819b82902_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f9819b82902_6.scope = .yes ∧
    e.identity check_2f9819b82902_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f9819b82902_6.office check_2f9819b82902_6.task = .yes ∧
    e.recorded check_2f9819b82902_6.office check_2f9819b82902_6.task = .yes ∧ routeCheck check_2f9819b82902_6.route e = .yes :=
  completed_iff check_2f9819b82902_6 e
example : tests check_2f9819b82902_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第三条（节选）　不设区的市、市辖区人民政府或者它的派出机关对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_db8fea1af39f_3 : Rule :=
  ⟨"不设区的市、市辖区人民政府或者它的派出机关", "不设区的市、市辖区人民政府或者它的派出机关", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_db8fea1af39f_3 (e : Evidence) :
    completed check_db8fea1af39f_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_db8fea1af39f_3.scope = .yes ∧
    e.identity check_db8fea1af39f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db8fea1af39f_3.office check_db8fea1af39f_3.task = .yes ∧
    e.recorded check_db8fea1af39f_3.office check_db8fea1af39f_3.task = .yes ∧ routeCheck check_db8fea1af39f_3.route e = .yes :=
  completed_iff check_db8fea1af39f_3 e
example : tests check_db8fea1af39f_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第十九条（节选）　各级人民政府及其有关部门对有突出贡献的优秀教师应给予表彰和奖励，可授予相应的荣誉称号。
指定主体实际经办的核对
-/
def check_1f943f699e04_19 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "对有突出贡献的优秀教师应给予表彰和奖励，可授予相应的荣誉称号", .routine⟩
theorem rule_1f943f699e04_19 (e : Evidence) :
    completed check_1f943f699e04_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_1f943f699e04_19.scope = .yes ∧
    e.identity check_1f943f699e04_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1f943f699e04_19.office check_1f943f699e04_19.task = .yes ∧
    e.recorded check_1f943f699e04_19.office check_1f943f699e04_19.task = .yes ∧ routeCheck check_1f943f699e04_19.route e = .yes :=
  completed_iff check_1f943f699e04_19 e
example : tests check_1f943f699e04_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第五条（节选）　各级相关行政管理部门依照管理权限和职责分工，做好对中介组织及其从业人员的监督管理工作。
指定主体实际经办的核对
-/
def check_08781e342b86_5 : Rule :=
  ⟨"各级相关行政管理部门", "各级相关行政管理部门", "依照管理权限和职责分工，做好对中介组织及其从业人员的监督管理工作", .routine⟩
theorem rule_08781e342b86_5 (e : Evidence) :
    completed check_08781e342b86_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_08781e342b86_5.scope = .yes ∧
    e.identity check_08781e342b86_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_08781e342b86_5.office check_08781e342b86_5.task = .yes ∧
    e.recorded check_08781e342b86_5.office check_08781e342b86_5.task = .yes ∧ routeCheck check_08781e342b86_5.route e = .yes :=
  completed_iff check_08781e342b86_5 e
example : tests check_08781e342b86_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f
原文节选
第十四条（节选）　省、市科学技术行政部门管理技术合同认定登记工作。
指定主体实际经办的核对
-/
def check_7edd109c8392_14 : Rule :=
  ⟨"省、市科学技术行政部门", "省、市科学技术行政部门", "管理技术合同认定登记工作", .routine⟩
theorem rule_7edd109c8392_14 (e : Evidence) :
    completed check_7edd109c8392_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_7edd109c8392_14.scope = .yes ∧
    e.identity check_7edd109c8392_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7edd109c8392_14.office check_7edd109c8392_14.task = .yes ∧
    e.recorded check_7edd109c8392_14.office check_7edd109c8392_14.task = .yes ∧ routeCheck check_7edd109c8392_14.route e = .yes :=
  completed_iff check_7edd109c8392_14 e
example : tests check_7edd109c8392_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第四十二条（节选）　迁移费用由工程建设单位承担。
指定主体实际经办的核对
-/
def check_a57b32c2d1d4_42 : Rule :=
  ⟨"迁移费用由", "工程建设单位", "承担", .routine⟩
theorem rule_a57b32c2d1d4_42 (e : Evidence) :
    completed check_a57b32c2d1d4_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_a57b32c2d1d4_42.scope = .yes ∧
    e.identity check_a57b32c2d1d4_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a57b32c2d1d4_42.office check_a57b32c2d1d4_42.task = .yes ∧
    e.recorded check_a57b32c2d1d4_42.office check_a57b32c2d1d4_42.task = .yes ∧ routeCheck check_a57b32c2d1d4_42.route e = .yes :=
  completed_iff check_a57b32c2d1d4_42 e
example : tests check_a57b32c2d1d4_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第六条（节选）　本条例由各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_b3c01b660b25_6 : Rule :=
  ⟨"本条例由", "各级人民政府", "组织实施", .routine⟩
theorem rule_b3c01b660b25_6 (e : Evidence) :
    completed check_b3c01b660b25_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b3c01b660b25_6.scope = .yes ∧
    e.identity check_b3c01b660b25_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b3c01b660b25_6.office check_b3c01b660b25_6.task = .yes ∧
    e.recorded check_b3c01b660b25_6.office check_b3c01b660b25_6.task = .yes ∧ routeCheck check_b3c01b660b25_6.route e = .yes :=
  completed_iff check_b3c01b660b25_6 e
example : tests check_b3c01b660b25_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十七条（节选）　业主大会和业主委员会代表和维护全体业主在物业管理活动中的合法权益。
指定主体实际经办的核对
-/
def check_c717c743a0b1_17 : Rule :=
  ⟨"业主大会和业主委员会代表和维护全体业主", "业主大会和业主委员会代表和维护全体业主", "在物业管理活动中的合法权益", .routine⟩
theorem rule_c717c743a0b1_17 (e : Evidence) :
    completed check_c717c743a0b1_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_c717c743a0b1_17.scope = .yes ∧
    e.identity check_c717c743a0b1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c717c743a0b1_17.office check_c717c743a0b1_17.task = .yes ∧
    e.recorded check_c717c743a0b1_17.office check_c717c743a0b1_17.task = .yes ∧ routeCheck check_c717c743a0b1_17.route e = .yes :=
  completed_iff check_c717c743a0b1_17 e
example : tests check_c717c743a0b1_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第七条（节选）　行政执法机关的行政执法经费统一由财政纳入预算予以保障，并实行国库集中支付。
指定主体实际经办的核对
-/
def check_3c0159d4cd24_7 : Rule :=
  ⟨"行政执法机关的行政执法经费统一由", "财政", "纳入预算予以保障，并实行国库集中支付", .routine⟩
theorem rule_3c0159d4cd24_7 (e : Evidence) :
    completed check_3c0159d4cd24_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_3c0159d4cd24_7.scope = .yes ∧
    e.identity check_3c0159d4cd24_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3c0159d4cd24_7.office check_3c0159d4cd24_7.task = .yes ∧
    e.recorded check_3c0159d4cd24_7.office check_3c0159d4cd24_7.task = .yes ∧ routeCheck check_3c0159d4cd24_7.route e = .yes :=
  completed_iff check_3c0159d4cd24_7 e
example : tests check_3c0159d4cd24_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第三条（节选）　有关行政管理部门依照法律、法规规定，按照各自职责做好计量监督管理工作。
指定主体实际经办的核对
-/
def check_f7b27afeea21_3 : Rule :=
  ⟨"有关行政管理部门", "有关行政管理部门", "依照法律、法规规定，按照各自职责做好计量监督管理工作", .routine⟩
theorem rule_f7b27afeea21_3 (e : Evidence) :
    completed check_f7b27afeea21_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_f7b27afeea21_3.scope = .yes ∧
    e.identity check_f7b27afeea21_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f7b27afeea21_3.office check_f7b27afeea21_3.task = .yes ∧
    e.recorded check_f7b27afeea21_3.office check_f7b27afeea21_3.task = .yes ∧ routeCheck check_f7b27afeea21_3.route e = .yes :=
  completed_iff check_f7b27afeea21_3 e
example : tests check_f7b27afeea21_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第五条（节选）　金融机构、地方金融从业机构承担防范化解金融风险的主体责任。
指定主体实际经办的核对
-/
def check_319c27a2b260_5 : Rule :=
  ⟨"金融机构、地方金融从业机构", "金融机构、地方金融从业机构", "承担防范化解金融风险的主体责任", .routine⟩
theorem rule_319c27a2b260_5 (e : Evidence) :
    completed check_319c27a2b260_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_319c27a2b260_5.scope = .yes ∧
    e.identity check_319c27a2b260_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_319c27a2b260_5.office check_319c27a2b260_5.task = .yes ∧
    e.recorded check_319c27a2b260_5.office check_319c27a2b260_5.task = .yes ∧ routeCheck check_319c27a2b260_5.route e = .yes :=
  completed_iff check_319c27a2b260_5 e
example : tests check_319c27a2b260_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
