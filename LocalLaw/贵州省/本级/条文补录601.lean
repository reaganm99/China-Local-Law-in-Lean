import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十条（节选）　县级以上人民政府人力资源和社会保障等有关部门进行专业技术职务评审时，应当将专利发明人、设计人的相关专利作为综合评价的重要内容，将发明专利列入业绩和学术成果评价条件。
分句条件义务
-/
def check_51601a62dbff_10 : Branch := ⟨.d, "县级以上人民政府人力资源和社会保障等有关部门进行专业技术职务评审时", "", "将专利发明人、设计人的相关专利作为综合评价的重要内容，将发明专利列入业绩和学术成果评价条件", ""⟩
theorem rule_51601a62dbff_10 (e) :
    evaluate check_51601a62dbff_10 e = .opposed ↔ Violated check_51601a62dbff_10 e :=
  conflict_iff _ _
example : tests check_51601a62dbff_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第二十七条（节选）　医疗机构提供或者委托中药饮片生产经营企业提供中药饮片代煎、配送服务的，应当加强对代煎、配送服务的监督管理，并对代煎中药的质量负责。
条件下的两项义务
-/
def check_4702428dd60a_27 : Branch := ⟨.dd, "医疗机构提供或者委托中药饮片生产经营企业提供中药饮片代煎、配送服务的", "", "加强对代煎、配送服务的监督管理", "对代煎中药的质量负责"⟩
theorem rule_4702428dd60a_27 (e) :
    evaluate check_4702428dd60a_27 e = .opposed ↔ Violated check_4702428dd60a_27 e :=
  conflict_iff _ _
example : tests check_4702428dd60a_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十一条（节选）　各级人民政府及其有关部门应当履行向中小企业依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人调整等为由违约毁约。
义务与禁止
-/
def check_65b7053ef4fc_41 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行向中小企业依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人调整等为由违约毁约"⟩
theorem rule_65b7053ef4fc_41 (e) :
    evaluate check_65b7053ef4fc_41 e = .opposed ↔ Violated check_65b7053ef4fc_41 e :=
  conflict_iff _ _
example : tests check_65b7053ef4fc_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十七条（节选）　收到投诉、举报的相关部门应当在规定的时间内予以调查处理并反馈结果，不得拖延、推诿或者不予处理。
义务与禁止
-/
def check_65b7053ef4fc_47 : Branch := ⟨.db, "", "收到投诉、举报的相关部门", "在规定的时间内予以调查处理并反馈结果", "拖延、推诿或者不予处理"⟩
theorem rule_65b7053ef4fc_47 (e) :
    evaluate check_65b7053ef4fc_47 e = .opposed ↔ Violated check_65b7053ef4fc_47 e :=
  conflict_iff _ _
example : tests check_65b7053ef4fc_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十九条（节选）　因建设确需拆迁学校的，房屋征收部门应当与县级人民政府教育行政部门协商，并报上级人民政府批准执行。
条件下的两项义务
-/
def check_a3325c4dc336_29 : Branch := ⟨.dd, "因建设确需拆迁学校的", "房屋征收部门", "与县级人民政府教育行政部门协商", "报上级人民政府批准执行"⟩
theorem rule_a3325c4dc336_29 (e) :
    evaluate check_a3325c4dc336_29 e = .opposed ↔ Violated check_a3325c4dc336_29 e :=
  conflict_iff _ _
example : tests check_a3325c4dc336_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四十一条（节选）　未经县级以上人民政府教育行政部门批准，学校不得擅自停课、补课、放假，不得组织教师或者学生到校外参加其他非教育教学活动。
条件下的两项禁止
-/
def check_a3325c4dc336_41 : Branch := ⟨.bb, "未经县级以上人民政府教育行政部门批准", "学校", "擅自停课、补课、放假", "组织教师或者学生到校外参加其他非教育教学活动"⟩
theorem rule_a3325c4dc336_41 (e) :
    evaluate check_a3325c4dc336_41 e = .opposed ↔ Violated check_a3325c4dc336_41 e :=
  conflict_iff _ _
example : tests check_a3325c4dc336_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四十四条（节选）　经培训仍不能胜任教育教学工作的，应当调离教师岗位或者予以辞退。
分句条件义务
-/
def check_a3325c4dc336_44 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教师岗位或者予以辞退", ""⟩
theorem rule_a3325c4dc336_44 (e) :
    evaluate check_a3325c4dc336_44 e = .opposed ↔ Violated check_a3325c4dc336_44 e :=
  conflict_iff _ _
example : tests check_a3325c4dc336_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四十七条（节选）　在工作岗位上遇到紧急情况时，应当保护学生人身安全，不得擅离职守。
条件下的义务与禁止
-/
def check_a3325c4dc336_47 : Branch := ⟨.db, "在工作岗位上遇到紧急情况时", "", "保护学生人身安全", "擅离职守"⟩
theorem rule_a3325c4dc336_47 (e) :
    evaluate check_a3325c4dc336_47 e = .opposed ↔ Violated check_a3325c4dc336_47 e :=
  conflict_iff _ _
example : tests check_a3325c4dc336_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五十八条（节选）　县级以上人民政府应当足额编制义务教育经费财政预算，并不得将上级政府安排的各项义务教育经费和所收取的教育费附加、地方教育附加等扣减或者抵顶正常的年度财政义务教育经费预算。
义务与禁止
-/
def check_a3325c4dc336_58 : Branch := ⟨.db, "", "县级以上人民政府", "足额编制义务教育经费财政预算", "将上级政府安排的各项义务教育经费和所收取的教育费附加、地方教育附加等扣减或者抵顶正常的年度财政义务教育经费预算"⟩
theorem rule_a3325c4dc336_58 (e) :
    evaluate check_a3325c4dc336_58 e = .opposed ↔ Violated check_a3325c4dc336_58 e :=
  conflict_iff _ _
example : tests check_a3325c4dc336_58 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第五十四条（节选）　确因国家发展战略和国计民生需要建设的，应当经科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_560d0390d2af_54 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "经科学论证", "依法办理审批手续"⟩
theorem rule_560d0390d2af_54 (e) :
    evaluate check_560d0390d2af_54 e = .opposed ↔ Violated check_560d0390d2af_54 e :=
  conflict_iff _ _
example : tests check_560d0390d2af_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得投入使用。
分句条件禁止
-/
def check_847767d81c15_17 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入使用", ""⟩
theorem rule_847767d81c15_17 (e) :
    evaluate check_847767d81c15_17 e = .opposed ↔ Violated check_847767d81c15_17 e :=
  conflict_iff _ _
example : tests check_847767d81c15_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十条（节选）　对拒不整改或者不停止施工的，应当及时报告交通建设工程质量监督机构及其他相关部门。
分句条件义务
-/
def check_847767d81c15_30 : Branch := ⟨.d, "对拒不整改或者不停止施工的", "", "及时报告交通建设工程质量监督机构及其他相关部门", ""⟩
theorem rule_847767d81c15_30 (e) :
    evaluate check_847767d81c15_30 e = .opposed ↔ Violated check_847767d81c15_30 e :=
  conflict_iff _ _
example : tests check_847767d81c15_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第三十五条（节选）　施工总承包单位依法将建设工程分包给其他施工单位的，分包施工单位应当按照分包合同的约定对其分包工程的施工质量安全向施工总承包单位负责，施工总承包单位对分包工程的施工质量安全承担连带责任。
分句条件义务
-/
def check_847767d81c15_35 : Branch := ⟨.d, "施工总承包单位依法将建设工程分包给其他施工单位的", "分包施工单位", "按照分包合同的约定对其分包工程的施工质量安全向施工总承包单位负责，施工总承包单位对分包工程的施工质量安全承担连带责任", ""⟩
theorem rule_847767d81c15_35 (e) :
    evaluate check_847767d81c15_35 e = .opposed ↔ Violated check_847767d81c15_35 e :=
  conflict_iff _ _
example : tests check_847767d81c15_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十二条（节选）　未经求职者本人同意，用人单位或者人力资源服务机构不得向第三方透露求职者的个人资料、信息，也不得使用求职者为求职而提供的技术、智力成果。
条件下的两项禁止
-/
def check_2b19ec6605ac_22 : Branch := ⟨.bb, "未经求职者本人同意", "用人单位或者人力资源服务机构", "向第三方透露求职者的个人资料、信息", "使用求职者为求职而提供的技术、智力成果"⟩
theorem rule_2b19ec6605ac_22 (e) :
    evaluate check_2b19ec6605ac_22 e = .opposed ↔ Violated check_2b19ec6605ac_22 e :=
  conflict_iff _ _
example : tests check_2b19ec6605ac_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十三条（节选）　用人单位不得发布虚假的人员招聘信息，不得以诋毁其他用人单位名誉或者采取商业贿赂等不正当手段招聘人员。
两项禁止
-/
def check_2b19ec6605ac_23 : Branch := ⟨.bb, "", "用人单位", "发布虚假的人员招聘信息", "以诋毁其他用人单位名誉或者采取商业贿赂等不正当手段招聘人员"⟩
theorem rule_2b19ec6605ac_23 (e) :
    evaluate check_2b19ec6605ac_23 e = .opposed ↔ Violated check_2b19ec6605ac_23 e :=
  conflict_iff _ _
example : tests check_2b19ec6605ac_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十七条（节选）　用人单位确定聘用求职者的，应当与求职者签订劳动合同，并按照国家有关规定办理社会保险等相关手续。
条件下的两项义务
-/
def check_2b19ec6605ac_27 : Branch := ⟨.dd, "用人单位确定聘用求职者的", "", "与求职者签订劳动合同", "按照国家有关规定办理社会保险等相关手续"⟩
theorem rule_2b19ec6605ac_27 (e) :
    evaluate check_2b19ec6605ac_27 e = .opposed ↔ Violated check_2b19ec6605ac_27 e :=
  conflict_iff _ _
example : tests check_2b19ec6605ac_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四条（节选）　在代表议案和建议选题、酝酿、提出过程中，相关部门应当按照代表和选举单位的要求，积极主动向代表提供本部门工作重点和主要安排及代表所需资料和数据。
分句条件义务
-/
def check_50fde4d989b9_4 : Branch := ⟨.d, "在代表议案和建议选题、酝酿、提出过程中", "相关部门", "按照代表和选举单位的要求，积极主动向代表提供本部门工作重点和主要安排及代表所需资料和数据", ""⟩
theorem rule_50fde4d989b9_4 (e) :
    evaluate check_50fde4d989b9_4 e = .opposed ↔ Violated check_50fde4d989b9_4 e :=
  conflict_iff _ _
example : tests check_50fde4d989b9_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第三十五条（节选）　对所提问题已经列入工作计划、规划的，应当将解决问题的方案、路线图和时间表明确答复代表；
分句条件义务
-/
def check_50fde4d989b9_35 : Branch := ⟨.d, "对所提问题已经列入工作计划、规划的", "", "将解决问题的方案、路线图和时间表明确答复代表", ""⟩
theorem rule_50fde4d989b9_35 (e) :
    evaluate check_50fde4d989b9_35 e = .opposed ↔ Violated check_50fde4d989b9_35 e :=
  conflict_iff _ _
example : tests check_50fde4d989b9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第十八条（节选）　决议、决定对执行期限有规定的，执行机关应当在规定期限内办结；
分句条件义务
-/
def check_a4ac14d3c07d_18 : Branch := ⟨.d, "决议、决定对执行期限有规定的", "执行机关", "在规定期限内办结", ""⟩
theorem rule_a4ac14d3c07d_18 (e) :
    evaluate check_a4ac14d3c07d_18 e = .opposed ↔ Violated check_a4ac14d3c07d_18 e :=
  conflict_iff _ _
example : tests check_a4ac14d3c07d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第七十一条（节选）　要求在大会全体会议上发言的，应当在会前向大会秘书处报名；
分句条件义务
-/
def check_98c09cfc92aa_71 : Branch := ⟨.d, "要求在大会全体会议上发言的", "", "在会前向大会秘书处报名", ""⟩
theorem rule_98c09cfc92aa_71 (e) :
    evaluate check_98c09cfc92aa_71 e = .opposed ↔ Violated check_98c09cfc92aa_71 e :=
  conflict_iff _ _
example : tests check_98c09cfc92aa_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第七条（节选）　紧急情况消除后，应当及时解除。
分句条件义务
-/
def check_8eee5ecba6a4_7 : Branch := ⟨.d, "紧急情况消除后", "", "及时解除", ""⟩
theorem rule_8eee5ecba6a4_7 (e) :
    evaluate check_8eee5ecba6a4_7 e = .opposed ↔ Violated check_8eee5ecba6a4_7 e :=
  conflict_iff _ _
example : tests check_8eee5ecba6a4_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第三十条（节选）　对职工造成损害的，企业应当依法承担赔偿责任。
分句条件义务
-/
def check_6b718a41a3f5_30 : Branch := ⟨.d, "对职工造成损害的", "企业", "依法承担赔偿责任", ""⟩
theorem rule_6b718a41a3f5_30 (e) :
    evaluate check_6b718a41a3f5_30 e = .opposed ↔ Violated check_6b718a41a3f5_30 e :=
  conflict_iff _ _
example : tests check_6b718a41a3f5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十九条（节选）　各级人民政府及其有关部门应当实行全国统一的市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
义务与禁止
-/
def check_dfdc5c01499e_19 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "实行全国统一的市场准入负面清单制度", "另行制定市场准入性质的负面清单"⟩
theorem rule_dfdc5c01499e_19 (e) :
    evaluate check_dfdc5c01499e_19 e = .opposed ↔ Violated check_dfdc5c01499e_19 e :=
  conflict_iff _ _
example : tests check_dfdc5c01499e_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十四条（节选）　各级人民政府及其有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人调整等为由违约毁约。
义务与禁止
-/
def check_dfdc5c01499e_34 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人调整等为由违约毁约"⟩
theorem rule_dfdc5c01499e_34 (e) :
    evaluate check_dfdc5c01499e_34 e = .opposed ↔ Violated check_dfdc5c01499e_34 e :=
  conflict_iff _ _
example : tests check_dfdc5c01499e_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门应当加强事中事后监管，不得以罚代管。
义务与禁止
-/
def check_dfdc5c01499e_63 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "加强事中事后监管", "以罚代管"⟩
theorem rule_dfdc5c01499e_63 (e) :
    evaluate check_dfdc5c01499e_63 e = .opposed ↔ Violated check_dfdc5c01499e_63 e :=
  conflict_iff _ _
example : tests check_dfdc5c01499e_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第十四条（节选）　情况复杂处理不了的，应当向上级人民政府有关部门报告。
分句条件义务
-/
def check_e4d9db9a20ae_14 : Branch := ⟨.d, "情况复杂处理不了的", "", "向上级人民政府有关部门报告", ""⟩
theorem rule_e4d9db9a20ae_14 (e) :
    evaluate check_e4d9db9a20ae_14 e = .opposed ↔ Violated check_e4d9db9a20ae_14 e :=
  conflict_iff _ _
example : tests check_e4d9db9a20ae_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十二条（节选）　各级人民政府在安排经济社会发展项目时，应当向民族地区和优秀民族文化资源富集的地方倾斜，推动优秀民族文化与经济社会协调发展。
分句条件义务
-/
def check_e4d9db9a20ae_32 : Branch := ⟨.d, "各级人民政府在安排经济社会发展项目时", "", "向民族地区和优秀民族文化资源富集的地方倾斜，推动优秀民族文化与经济社会协调发展", ""⟩
theorem rule_e4d9db9a20ae_32 (e) :
    evaluate check_e4d9db9a20ae_32 e = .opposed ↔ Violated check_e4d9db9a20ae_32 e :=
  conflict_iff _ _
example : tests check_e4d9db9a20ae_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十六条（节选）　利用传统村落资源从事经营活动的，应当尊重村民意愿，并依法对权益分配等事项作出约定。
条件下的两项义务
-/
def check_bc7c48a1e45f_46 : Branch := ⟨.dd, "利用传统村落资源从事经营活动的", "", "尊重村民意愿", "依法对权益分配等事项作出约定"⟩
theorem rule_bc7c48a1e45f_46 (e) :
    evaluate check_bc7c48a1e45f_46 e = .opposed ↔ Violated check_bc7c48a1e45f_46 e :=
  conflict_iff _ _
example : tests check_bc7c48a1e45f_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第五十四条（节选）　未中止的，县级以上人民政府应当责令其中止。
分句条件义务
-/
def check_c455b91e5b79_54 : Branch := ⟨.d, "未中止的", "县级以上人民政府", "责令其中止", ""⟩
theorem rule_c455b91e5b79_54 (e) :
    evaluate check_c455b91e5b79_54 e = .opposed ↔ Violated check_c455b91e5b79_54 e :=
  conflict_iff _ _
example : tests check_c455b91e5b79_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第五十九条（节选）　任何组织和个人不得组织、强迫、欺骗、教唆、引诱体育运动参加者在体育运动中使用兴奋剂，不得向体育运动参加者提供或者变相提供兴奋剂。
两项禁止
-/
def check_c455b91e5b79_59 : Branch := ⟨.bb, "", "任何组织和个人", "组织、强迫、欺骗、教唆、引诱体育运动参加者在体育运动中使用兴奋剂", "向体育运动参加者提供或者变相提供兴奋剂"⟩
theorem rule_c455b91e5b79_59 (e) :
    evaluate check_c455b91e5b79_59 e = .opposed ↔ Violated check_c455b91e5b79_59 e :=
  conflict_iff _ _
example : tests check_c455b91e5b79_59 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第三十一条（节选）　各级人民政府应当维护供销合作社组织体系的完整性，不得擅自改变供销合作社及所属单位的隶属关系。
义务与禁止
-/
def check_8cb4a4378733_31 : Branch := ⟨.db, "", "各级人民政府", "维护供销合作社组织体系的完整性", "擅自改变供销合作社及所属单位的隶属关系"⟩
theorem rule_8cb4a4378733_31 (e) :
    evaluate check_8cb4a4378733_31 e = .opposed ↔ Violated check_8cb4a4378733_31 e :=
  conflict_iff _ _
example : tests check_8cb4a4378733_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十条（节选）　保健用品销售者购进保健用品时，应当索取保健用品许可证件原件的复印件，并加盖持有者印章。
条件下的两项义务
-/
def check_a61d605622df_20 : Branch := ⟨.dd, "保健用品销售者购进保健用品时", "", "索取保健用品许可证件原件的复印件", "加盖持有者印章"⟩
theorem rule_a61d605622df_20 (e) :
    evaluate check_a61d605622df_20 e = .opposed ↔ Violated check_a61d605622df_20 e :=
  conflict_iff _ _
example : tests check_a61d605622df_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十四条（节选）　监督检查人员监督检查时，应当出示合法有效的行政执法证件，不得妨碍有关单位或者个人正常的生产经营活动。
条件下的义务与禁止
-/
def check_a61d605622df_24 : Branch := ⟨.db, "监督检查人员监督检查时", "", "出示合法有效的行政执法证件", "妨碍有关单位或者个人正常的生产经营活动"⟩
theorem rule_a61d605622df_24 (e) :
    evaluate check_a61d605622df_24 e = .opposed ↔ Violated check_a61d605622df_24 e :=
  conflict_iff _ _
example : tests check_a61d605622df_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十一条（节选）　信息化发展规划生效后，任何单位和个人不得擅自变更；
分句条件禁止
-/
def check_ad01ba2e01b0_11 : Branch := ⟨.b, "信息化发展规划生效后", "任何单位和个人", "擅自变更", ""⟩
theorem rule_ad01ba2e01b0_11 (e) :
    evaluate check_ad01ba2e01b0_11 e = .opposed ↔ Violated check_ad01ba2e01b0_11 e :=
  conflict_iff _ _
example : tests check_ad01ba2e01b0_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十一条（节选）　信息化工程建设竣工后，建设单位应当组织有资质的单位按照国家标准或者行业标准进行性能测试；
分句条件义务
-/
def check_ad01ba2e01b0_21 : Branch := ⟨.d, "信息化工程建设竣工后", "建设单位", "组织有资质的单位按照国家标准或者行业标准进行性能测试", ""⟩
theorem rule_ad01ba2e01b0_21 (e) :
    evaluate check_ad01ba2e01b0_21 e = .opposed ↔ Violated check_ad01ba2e01b0_21 e :=
  conflict_iff _ _
example : tests check_ad01ba2e01b0_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三十七条（节选）　信息基础设施运营者在信息基础设施的设计、建设和运行过程中，应当按照国家网络安全的有关要求，同步规划、同步建设、同步运行安全防护设施。
分句条件义务
-/
def check_ab2b47c563df_37 : Branch := ⟨.d, "信息基础设施运营者在信息基础设施的设计、建设和运行过程中", "", "按照国家网络安全的有关要求，同步规划、同步建设、同步运行安全防护设施", ""⟩
theorem rule_ab2b47c563df_37 (e) :
    evaluate check_ab2b47c563df_37 e = .opposed ↔ Violated check_ab2b47c563df_37 e :=
  conflict_iff _ _
example : tests check_ab2b47c563df_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第十六条（节选）　法定节假日、公休日期间，应当适当延长开放时间。
分句条件义务
-/
def check_7fc973665ef2_16 : Branch := ⟨.d, "法定节假日、公休日期间", "", "适当延长开放时间", ""⟩
theorem rule_7fc973665ef2_16 (e) :
    evaluate check_7fc973665ef2_16 e = .opposed ↔ Violated check_7fc973665ef2_16 e :=
  conflict_iff _ _
example : tests check_7fc973665ef2_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第三十七条（节选）　任何个人、企业事业单位和社会组织在使用全民阅读设施时，应当遵守全民阅读设施管理单位制定的相关规范，不得影响其他单位或者个人对全民阅读设施的正常使用。
条件下的义务与禁止
-/
def check_7fc973665ef2_37 : Branch := ⟨.db, "任何个人、企业事业单位和社会组织在使用全民阅读设施时", "", "遵守全民阅读设施管理单位制定的相关规范", "影响其他单位或者个人对全民阅读设施的正常使用"⟩
theorem rule_7fc973665ef2_37 (e) :
    evaluate check_7fc973665ef2_37 e = .opposed ↔ Violated check_7fc973665ef2_37 e :=
  conflict_iff _ _
example : tests check_7fc973665ef2_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十一条（节选）　公证债权文书确有错误人民法院裁定不予执行的，应当将裁定文书送达双方当事人和公证机构。
分句条件义务
-/
def check_a9b8c7ab3dbf_31 : Branch := ⟨.d, "公证债权文书确有错误人民法院裁定不予执行的", "", "将裁定文书送达双方当事人和公证机构", ""⟩
theorem rule_a9b8c7ab3dbf_31 (e) :
    evaluate check_a9b8c7ab3dbf_31 e = .opposed ↔ Violated check_a9b8c7ab3dbf_31 e :=
  conflict_iff _ _
example : tests check_a9b8c7ab3dbf_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十条（节选）　因投资协议的原因致使特许权协议丧失效力、以及特许权协议被依法解除或者撤销后，项目法人应当停止特许经营相关活动；
分句条件义务
-/
def check_fe13ece2359a_10 : Branch := ⟨.d, "因投资协议的原因致使特许权协议丧失效力、以及特许权协议被依法解除或者撤销后", "项目法人", "停止特许经营相关活动", ""⟩
theorem rule_fe13ece2359a_10 (e) :
    evaluate check_fe13ece2359a_10 e = .opposed ↔ Violated check_fe13ece2359a_10 e :=
  conflict_iff _ _
example : tests check_fe13ece2359a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第十七条（节选）　公路改建或者改线的，应当科学论证、广泛征求意见，并向社会公示。
条件下的两项义务
-/
def check_fe13ece2359a_17 : Branch := ⟨.dd, "公路改建或者改线的", "", "科学论证、广泛征求意见", "向社会公示"⟩
theorem rule_fe13ece2359a_17 (e) :
    evaluate check_fe13ece2359a_17 e = .opposed ↔ Violated check_fe13ece2359a_17 e :=
  conflict_iff _ _
example : tests check_fe13ece2359a_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十九条（节选）　公路管理机构之间意见不一致的，应当报请共同的上一级管理部门决定。
分句条件义务
-/
def check_fe13ece2359a_29 : Branch := ⟨.d, "公路管理机构之间意见不一致的", "", "报请共同的上一级管理部门决定", ""⟩
theorem rule_fe13ece2359a_29 (e) :
    evaluate check_fe13ece2359a_29 e = .opposed ↔ Violated check_fe13ece2359a_29 e :=
  conflict_iff _ _
example : tests check_fe13ece2359a_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十二条（节选）　乡镇人民政府组织编制乡镇、村庄规划时，应当根据本地实际情况，落实农村养老服务设施用地布局、建设要求等具体安排。
分句条件义务
-/
def check_452161a4cf5b_12 : Branch := ⟨.d, "乡镇人民政府组织编制乡镇、村庄规划时", "", "根据本地实际情况，落实农村养老服务设施用地布局、建设要求等具体安排", ""⟩
theorem rule_452161a4cf5b_12 (e) :
    evaluate check_452161a4cf5b_12 e = .opposed ↔ Violated check_452161a4cf5b_12 e :=
  conflict_iff _ _
example : tests check_452161a4cf5b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十三条（节选）　各级人民政府编制土地利用年度计划时，应当根据国土空间规划，保障养老服务设施建设用地。
分句条件义务
-/
def check_452161a4cf5b_13 : Branch := ⟨.d, "各级人民政府编制土地利用年度计划时", "", "根据国土空间规划，保障养老服务设施建设用地", ""⟩
theorem rule_452161a4cf5b_13 (e) :
    evaluate check_452161a4cf5b_13 e = .opposed ↔ Violated check_452161a4cf5b_13 e :=
  conflict_iff _ _
example : tests check_452161a4cf5b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十四条（节选）　已建成的城镇居住区无养老服务设施或者养老服务设施未达到规划要求和建设标准的，所在地县级人民政府应当按照每百户不低于15平方米的标准，通过新建、改建、购置、置换、租赁等方式配置。
分句条件义务
-/
def check_452161a4cf5b_14 : Branch := ⟨.d, "已建成的城镇居住区无养老服务设施或者养老服务设施未达到规划要求和建设标准的", "所在地县级人民政府", "按照每百户不低于15平方米的标准，通过新建、改建、购置、置换、租赁等方式配置", ""⟩
theorem rule_452161a4cf5b_14 (e) :
    evaluate check_452161a4cf5b_14 e = .opposed ↔ Violated check_452161a4cf5b_14 e :=
  conflict_iff _ _
example : tests check_452161a4cf5b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十条（节选）　任何组织和个人不得擅自改变养老服务设施用地用途和政府投资、资助建设配置的养老服务设施使用性质，不得侵占、损害或者擅自拆除养老服务设施。
两项禁止
-/
def check_452161a4cf5b_20 : Branch := ⟨.bb, "", "任何组织和个人", "擅自改变养老服务设施用地用途和政府投资、资助建设配置的养老服务设施使用性质", "侵占、损害或者擅自拆除养老服务设施"⟩
theorem rule_452161a4cf5b_20 (e) :
    evaluate check_452161a4cf5b_20 e = .opposed ↔ Violated check_452161a4cf5b_20 e :=
  conflict_iff _ _
example : tests check_452161a4cf5b_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十九条（节选）　未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
条件下的两项禁止
-/
def check_b2202d0dd9e2_19 : Branch := ⟨.bb, "未经登记的", "", "发布广告、推广", "以登记品种的名义销售"⟩
theorem rule_b2202d0dd9e2_19 (e) :
    evaluate check_b2202d0dd9e2_19 e = .opposed ↔ Violated check_b2202d0dd9e2_19 e :=
  conflict_iff _ _
example : tests check_b2202d0dd9e2_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十六条（节选）　县级以上人民政府农业农村主管部门进行监督检查时，当事人应当协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_b2202d0dd9e2_36 : Branch := ⟨.db, "县级以上人民政府农业农村主管部门进行监督检查时", "当事人", "协助、配合", "拒绝、阻挠"⟩
theorem rule_b2202d0dd9e2_36 (e) :
    evaluate check_b2202d0dd9e2_36 e = .opposed ↔ Violated check_b2202d0dd9e2_36 e :=
  conflict_iff _ _
example : tests check_b2202d0dd9e2_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第四条（节选）　任何单位和个人不得劝募或者摊派，不得以捐赠为名从事营利活动。
两项禁止
-/
def check_003ff34e21d9_4 : Branch := ⟨.bb, "", "任何单位和个人", "劝募或者摊派", "以捐赠为名从事营利活动"⟩
theorem rule_003ff34e21d9_4 (e) :
    evaluate check_003ff34e21d9_4 e = .opposed ↔ Violated check_003ff34e21d9_4 e :=
  conflict_iff _ _
example : tests check_003ff34e21d9_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第八条（节选）　确需转让或者改变用途的，应当事先征得捐赠人同意，并报侨务行政主管部门。
条件下的两项义务
-/
def check_003ff34e21d9_8 : Branch := ⟨.dd, "确需转让或者改变用途的", "", "事先征得捐赠人同意", "报侨务行政主管部门"⟩
theorem rule_003ff34e21d9_8 (e) :
    evaluate check_003ff34e21d9_8 e = .opposed ↔ Violated check_003ff34e21d9_8 e :=
  conflict_iff _ _
example : tests check_003ff34e21d9_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十四条（节选）　4.无民事行为能力人、限制民事行为能力人因家庭暴力致使身体受到严重伤害、面临人身安全威胁、处于无人照料或者生活无着落状态的，应当通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构；
分句条件义务
-/
def check_3bca8d2c5830_24 : Branch := ⟨.d, "4.无民事行为能力人、限制民事行为能力人因家庭暴力致使身体受到严重伤害、面临人身安全威胁、处于无人照料或者生活无着落状态的", "", "通知并协助民政部门将其安置到临时庇护场所、救助管理机构或者福利机构", ""⟩
theorem rule_3bca8d2c5830_24 (e) :
    evaluate check_3bca8d2c5830_24 e = .opposed ↔ Violated check_3bca8d2c5830_24 e :=
  conflict_iff _ _
example : tests check_3bca8d2c5830_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第九条（节选）　电力行政执法人员现场检查发现有窃电嫌疑的，应当制止，并依法调查确认；
条件下的两项义务
-/
def check_2774958a63df_9 : Branch := ⟨.dd, "电力行政执法人员现场检查发现有窃电嫌疑的", "", "制止", "依法调查确认"⟩
theorem rule_2774958a63df_9 (e) :
    evaluate check_2774958a63df_9 e = .opposed ↔ Violated check_2774958a63df_9 e :=
  conflict_iff _ _
example : tests check_2774958a63df_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第二十四条（节选）　县级以上人民政府规划主管部门制定国土空间规划时，应当在古树名木大树保护范围及相邻区域划出建设控制地带，保护古树名木大树的生长环境和风貌。
分句条件义务
-/
def check_e79eae5b1b8a_24 : Branch := ⟨.d, "县级以上人民政府规划主管部门制定国土空间规划时", "", "在古树名木大树保护范围及相邻区域划出建设控制地带，保护古树名木大树的生长环境和风貌", ""⟩
theorem rule_e79eae5b1b8a_24 (e) :
    evaluate check_e79eae5b1b8a_24 e = .opposed ↔ Violated check_e79eae5b1b8a_24 e :=
  conflict_iff _ _
example : tests check_e79eae5b1b8a_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十六条（节选）　工程项目建设可能影响古树名木大树及其生长环境的，工程建设单位应当在开工前征求县级人民政府古树名木大树主管部门意见，并根据意见采取防护措施。
条件下的两项义务
-/
def check_e79eae5b1b8a_36 : Branch := ⟨.dd, "工程项目建设可能影响古树名木大树及其生长环境的", "工程建设单位", "在开工前征求县级人民政府古树名木大树主管部门意见", "根据意见采取防护措施"⟩
theorem rule_e79eae5b1b8a_36 (e) :
    evaluate check_e79eae5b1b8a_36 e = .opposed ↔ Violated check_e79eae5b1b8a_36 e :=
  conflict_iff _ _
example : tests check_e79eae5b1b8a_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十二条（节选）　个人申请兼职从事司法鉴定业务的，应当符合法律、法规、规章的规定，并提供所在单位同意其兼职从事司法鉴定业务的书面意见。
条件下的两项义务
-/
def check_7c4598d5db53_12 : Branch := ⟨.dd, "个人申请兼职从事司法鉴定业务的", "", "符合法律、法规、规章的规定", "提供所在单位同意其兼职从事司法鉴定业务的书面意见"⟩
theorem rule_7c4598d5db53_12 (e) :
    evaluate check_7c4598d5db53_12 e = .opposed ↔ Violated check_7c4598d5db53_12 e :=
  conflict_iff _ _
example : tests check_7c4598d5db53_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十三条（节选）　司法鉴定人及其近亲属因司法鉴定执业活动受到人身安全威胁的，办案机关应当根据具体情况及时采取相关措施，保护司法鉴定人及其近亲属不受伤害。
分句条件义务
-/
def check_7c4598d5db53_23 : Branch := ⟨.d, "司法鉴定人及其近亲属因司法鉴定执业活动受到人身安全威胁的", "办案机关", "根据具体情况及时采取相关措施，保护司法鉴定人及其近亲属不受伤害", ""⟩
theorem rule_7c4598d5db53_23 (e) :
    evaluate check_7c4598d5db53_23 e = .opposed ↔ Violated check_7c4598d5db53_23 e :=
  conflict_iff _ _
example : tests check_7c4598d5db53_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十七条（节选）　发现错登、漏登、重登的，应当予以纠正。
分句条件义务
-/
def check_e5d95655f0a8_27 : Branch := ⟨.d, "发现错登、漏登、重登的", "", "予以纠正", ""⟩
theorem rule_e5d95655f0a8_27 (e) :
    evaluate check_e5d95655f0a8_27 e = .opposed ↔ Violated check_e5d95655f0a8_27 e :=
  conflict_iff _ _
example : tests check_e5d95655f0a8_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十一条（节选）　在代表大会闭会期间，必须经该级人民代表大会常务委员会组成人员的过半数通过。
分句条件义务
-/
def check_e5d95655f0a8_51 : Branch := ⟨.d, "在代表大会闭会期间", "", "经该级人民代表大会常务委员会组成人员的过半数通过", ""⟩
theorem rule_e5d95655f0a8_51 (e) :
    evaluate check_e5d95655f0a8_51 e = .opposed ↔ Violated check_e5d95655f0a8_51 e :=
  conflict_iff _ _
example : tests check_e5d95655f0a8_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第二十条（节选）　县级以上人民代表大会换届后，人民政府秘书长（办公室主任）、委员会主任、厅长、局长等组成人员应当在两个月内由本级人大常委会重新任命；
分句条件义务
-/
def check_9cd7689d1c35_20 : Branch := ⟨.d, "县级以上人民代表大会换届后", "人民政府秘书长（办公室主任）、委员会主任、厅长、局长等组成人员", "在两个月内由本级人大常委会重新任命", ""⟩
theorem rule_9cd7689d1c35_20 (e) :
    evaluate check_9cd7689d1c35_20 e = .opposed ↔ Violated check_9cd7689d1c35_20 e :=
  conflict_iff _ _
example : tests check_9cd7689d1c35_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十二条（节选）　常务委员会听取和审议专项工作报告前，常务委员会办事机构应当将各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_dd21c7ed0347_12 : Branch := ⟨.d, "常务委员会听取和审议专项工作报告前", "常务委员会办事机构", "将各方面对该项工作的意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_dd21c7ed0347_12 (e) :
    evaluate check_dd21c7ed0347_12 e = .opposed ↔ Violated check_dd21c7ed0347_12 e :=
  conflict_iff _ _
example : tests check_dd21c7ed0347_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十三条（节选）　专门委员会、常委会其他工作机构提出书面审查意见前，应当征求备案审查工作机构的意见；
分句条件义务
-/
def check_934a29169caa_33 : Branch := ⟨.d, "专门委员会、常委会其他工作机构提出书面审查意见前", "", "征求备案审查工作机构的意见", ""⟩
theorem rule_934a29169caa_33 (e) :
    evaluate check_934a29169caa_33 e = .opposed ↔ Violated check_934a29169caa_33 e :=
  conflict_iff _ _
example : tests check_934a29169caa_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十三条（节选）　商业经营场所和营业性文化娱乐场所安装使用产生噪声的设备、设施的，应当按照规定配置有效的噪声污染防治设施，防止噪声污染。
分句条件义务
-/
def check_b581e6e7ef0b_23 : Branch := ⟨.d, "商业经营场所和营业性文化娱乐场所安装使用产生噪声的设备、设施的", "", "按照规定配置有效的噪声污染防治设施，防止噪声污染", ""⟩
theorem rule_b581e6e7ef0b_23 (e) :
    evaluate check_b581e6e7ef0b_23 e = .opposed ↔ Violated check_b581e6e7ef0b_23 e :=
  conflict_iff _ _
example : tests check_b581e6e7ef0b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十九条（节选）　确需设置的，应当经住房和城乡建设、公安、交通运输等部门共同论证，并在实施前7日向社会公告。
条件下的两项义务
-/
def check_b581e6e7ef0b_29 : Branch := ⟨.dd, "确需设置的", "", "经住房和城乡建设、公安、交通运输等部门共同论证", "在实施前7日向社会公告"⟩
theorem rule_b581e6e7ef0b_29 (e) :
    evaluate check_b581e6e7ef0b_29 e = .opposed ↔ Violated check_b581e6e7ef0b_29 e :=
  conflict_iff _ _
example : tests check_b581e6e7ef0b_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二十一条（节选）　因原料、工艺改变导致固体废物属性发生变化的，固体废物产生单位应当及时予以鉴别，并向所在地生态环境主管部门报告。
条件下的两项义务
-/
def check_8be41f09ca4b_21 : Branch := ⟨.dd, "因原料、工艺改变导致固体废物属性发生变化的", "固体废物产生单位", "及时予以鉴别", "向所在地生态环境主管部门报告"⟩
theorem rule_8be41f09ca4b_21 (e) :
    evaluate check_8be41f09ca4b_21 e = .opposed ↔ Violated check_8be41f09ca4b_21 e :=
  conflict_iff _ _
example : tests check_8be41f09ca4b_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二十三条（节选）　矿业固体废物贮存设施停止使用后，矿山企业应当依法封场，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_8be41f09ca4b_23 : Branch := ⟨.d, "矿业固体废物贮存设施停止使用后", "矿山企业", "依法封场，防止造成环境污染和生态破坏", ""⟩
theorem rule_8be41f09ca4b_23 (e) :
    evaluate check_8be41f09ca4b_23 e = .opposed ↔ Violated check_8be41f09ca4b_23 e :=
  conflict_iff _ _
example : tests check_8be41f09ca4b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十四条（节选）　因挖损、塌陷、压占、堆放固体废弃物等造成土地破坏的，用地单位和个人应当负责复垦；
分句条件义务
-/
def check_8fb18be3bb51_24 : Branch := ⟨.d, "因挖损、塌陷、压占、堆放固体废弃物等造成土地破坏的", "用地单位和个人", "负责复垦", ""⟩
theorem rule_8fb18be3bb51_24 (e) :
    evaluate check_8fb18be3bb51_24 e = .opposed ↔ Violated check_8fb18be3bb51_24 e :=
  conflict_iff _ _
example : tests check_8fb18be3bb51_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十五条（节选）　设施农用地不再使用的，应当及时组织恢复种植条件。
分句条件义务
-/
def check_8fb18be3bb51_25 : Branch := ⟨.d, "设施农用地不再使用的", "", "及时组织恢复种植条件", ""⟩
theorem rule_8fb18be3bb51_25 (e) :
    evaluate check_8fb18be3bb51_25 e = .opposed ↔ Violated check_8fb18be3bb51_25 e :=
  conflict_iff _ _
example : tests check_8fb18be3bb51_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十一条（节选）　建设单位使用国有土地的，应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地；
分句条件义务
-/
def check_8fb18be3bb51_41 : Branch := ⟨.d, "建设单位使用国有土地的", "", "按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地", ""⟩
theorem rule_8fb18be3bb51_41 (e) :
    evaluate check_8fb18be3bb51_41 e = .opposed ↔ Violated check_8fb18be3bb51_41 e :=
  conflict_iff _ _
example : tests check_8fb18be3bb51_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十四条（节选）　修志工作完成后，应当将形成的地方志文稿以及收集到的文献资料、音像资料、实物等依法移交本级国家档案馆或者方志馆保存、管理。
分句条件义务
-/
def check_351b49f9a7e9_14 : Branch := ⟨.d, "修志工作完成后", "", "将形成的地方志文稿以及收集到的文献资料、音像资料、实物等依法移交本级国家档案馆或者方志馆保存、管理", ""⟩
theorem rule_351b49f9a7e9_14 (e) :
    evaluate check_351b49f9a7e9_14 e = .opposed ↔ Violated check_351b49f9a7e9_14 e :=
  conflict_iff _ _
example : tests check_351b49f9a7e9_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十五条（节选）　涉及行政区划调整或者机构改革的，有关人民政府或者机构应当在行政区划建制撤销或者机构撤销、转隶之前，及时收集、整理地方志资料并向当地负责地方志工作的机构移交。
分句条件义务
-/
def check_351b49f9a7e9_15 : Branch := ⟨.d, "涉及行政区划调整或者机构改革的", "有关人民政府或者机构", "在行政区划建制撤销或者机构撤销、转隶之前，及时收集、整理地方志资料并向当地负责地方志工作的机构移交", ""⟩
theorem rule_351b49f9a7e9_15 (e) :
    evaluate check_351b49f9a7e9_15 e = .opposed ↔ Violated check_351b49f9a7e9_15 e :=
  conflict_iff _ _
example : tests check_351b49f9a7e9_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十一条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当予以反馈。
分句条件义务
-/
def check_3f94a88eb82f_31 : Branch := ⟨.d, "对有关专门委员会的重要审议意见没有采纳的", "", "予以反馈", ""⟩
theorem rule_3f94a88eb82f_31 (e) :
    evaluate check_3f94a88eb82f_31 e = .opposed ↔ Violated check_3f94a88eb82f_31 e :=
  conflict_iff _ _
example : tests check_3f94a88eb82f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十九条（节选）　占用土地的，应当及时退回；
分句条件义务
-/
def check_92bb440979f4_29 : Branch := ⟨.d, "占用土地的", "", "及时退回", ""⟩
theorem rule_92bb440979f4_29 (e) :
    evaluate check_92bb440979f4_29 e = .opposed ↔ Violated check_92bb440979f4_29 e :=
  conflict_iff _ _
example : tests check_92bb440979f4_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十七条（节选）　未取得城市公共交通经营许可的，不得从事城市公共交通经营活动，不得在车辆上使用城市公共交通专用的顶灯、计价器和服务标志等。
条件下的两项禁止
-/
def check_92abd2f60118_27 : Branch := ⟨.bb, "未取得城市公共交通经营许可的", "", "从事城市公共交通经营活动", "在车辆上使用城市公共交通专用的顶灯、计价器和服务标志等"⟩
theorem rule_92abd2f60118_27 (e) :
    evaluate check_92abd2f60118_27 e = .opposed ↔ Violated check_92abd2f60118_27 e :=
  conflict_iff _ _
example : tests check_92abd2f60118_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十三条（节选）　出租汽车客运企业聘用驾驶人的，应当与驾驶人签订劳动合同，并按照规定为其缴纳社会保险；
条件下的两项义务
-/
def check_92abd2f60118_33 : Branch := ⟨.dd, "出租汽车客运企业聘用驾驶人的", "", "与驾驶人签订劳动合同", "按照规定为其缴纳社会保险"⟩
theorem rule_92abd2f60118_33 (e) :
    evaluate check_92abd2f60118_33 e = .opposed ↔ Violated check_92abd2f60118_33 e :=
  conflict_iff _ _
example : tests check_92abd2f60118_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第十一条（节选）　城市主要道路两侧的建筑物、构筑物需要与街道分界的，应当选用透景、半透景的围墙、栅栏、花坛等隔离，并保持整洁、美观。
条件下的两项义务
-/
def check_6e072db017af_11 : Branch := ⟨.dd, "城市主要道路两侧的建筑物、构筑物需要与街道分界的", "", "选用透景、半透景的围墙、栅栏、花坛等隔离", "保持整洁、美观"⟩
theorem rule_6e072db017af_11 (e) :
    evaluate check_6e072db017af_11 e = .opposed ↔ Violated check_6e072db017af_11 e :=
  conflict_iff _ _
example : tests check_6e072db017af_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第二十二条（节选）　抛撒、遗漏的，应当立即清除；
分句条件义务
-/
def check_6e072db017af_22 : Branch := ⟨.d, "抛撒、遗漏的", "", "立即清除", ""⟩
theorem rule_6e072db017af_22 (e) :
    evaluate check_6e072db017af_22 e = .opposed ↔ Violated check_6e072db017af_22 e :=
  conflict_iff _ _
example : tests check_6e072db017af_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第四十四条（节选）　当场收缴罚款的，应当向当事人出具省财政部门统一制发的专用票据。
分句条件义务
-/
def check_6e072db017af_44 : Branch := ⟨.d, "当场收缴罚款的", "", "向当事人出具省财政部门统一制发的专用票据", ""⟩
theorem rule_6e072db017af_44 (e) :
    evaluate check_6e072db017af_44 e = .opposed ↔ Violated check_6e072db017af_44 e :=
  conflict_iff _ _
example : tests check_6e072db017af_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十一条（节选）　房地产开发项目有关设施、设备在保修范围和保修期限内发生质量问题的，房地产开发企业应当履行保修义务，并对造成的损失承担赔偿责任。
条件下的两项义务
-/
def check_ccc6e08697fc_21 : Branch := ⟨.dd, "房地产开发项目有关设施、设备在保修范围和保修期限内发生质量问题的", "房地产开发企业", "履行保修义务", "对造成的损失承担赔偿责任"⟩
theorem rule_ccc6e08697fc_21 (e) :
    evaluate check_ccc6e08697fc_21 e = .opposed ↔ Violated check_ccc6e08697fc_21 e :=
  conflict_iff _ _
example : tests check_ccc6e08697fc_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十四条（节选）　房地产主管部门不得指定房产测绘机构，不得拒绝接收符合测量规范的房产测绘结果。
两项禁止
-/
def check_ccc6e08697fc_34 : Branch := ⟨.bb, "", "房地产主管部门", "指定房产测绘机构", "拒绝接收符合测量规范的房产测绘结果"⟩
theorem rule_ccc6e08697fc_34 (e) :
    evaluate check_ccc6e08697fc_34 e = .opposed ↔ Violated check_ccc6e08697fc_34 e :=
  conflict_iff _ _
example : tests check_ccc6e08697fc_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十二条（节选）　房地产开发企业和房地产经纪机构销售商品房设置样板房的，应当在商品房买卖合同中说明实际交付的商品房质量、设备及装修与样板房是否一致；
分句条件义务
-/
def check_ccc6e08697fc_42 : Branch := ⟨.d, "房地产开发企业和房地产经纪机构销售商品房设置样板房的", "", "在商品房买卖合同中说明实际交付的商品房质量、设备及装修与样板房是否一致", ""⟩
theorem rule_ccc6e08697fc_42 (e) :
    evaluate check_ccc6e08697fc_42 e = .opposed ↔ Violated check_ccc6e08697fc_42 e :=
  conflict_iff _ _
example : tests check_ccc6e08697fc_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第五十二条（节选）　房地产经纪机构或者房地产经纪人员及其近亲属承购、承租委托人委托的房地产的，应当书面告知委托人真实情况，不得假借第三人名义欺诈委托人。
条件下的义务与禁止
-/
def check_ccc6e08697fc_52 : Branch := ⟨.db, "房地产经纪机构或者房地产经纪人员及其近亲属承购、承租委托人委托的房地产的", "", "书面告知委托人真实情况", "假借第三人名义欺诈委托人"⟩
theorem rule_ccc6e08697fc_52 (e) :
    evaluate check_ccc6e08697fc_52 e = .opposed ↔ Violated check_ccc6e08697fc_52 e :=
  conflict_iff _ _
example : tests check_ccc6e08697fc_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十一条（节选）　因尚不具备通气条件未将城镇燃气工程安装费纳入房屋建设成本的，应当在房屋销售合同中进行约定；
分句条件义务
-/
def check_fd9490a6d090_11 : Branch := ⟨.d, "因尚不具备通气条件未将城镇燃气工程安装费纳入房屋建设成本的", "", "在房屋销售合同中进行约定", ""⟩
theorem rule_fd9490a6d090_11 (e) :
    evaluate check_fd9490a6d090_11 e = .opposed ↔ Violated check_fd9490a6d090_11 e :=
  conflict_iff _ _
example : tests check_fd9490a6d090_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六十一条（节选）　财政专项扶贫资金实行先建后补的，应当建立贫困村、贫困户利益联接机制，并主要用于农业生产发展。
条件下的两项义务
-/
def check_fbfe4831ebdb_61 : Branch := ⟨.dd, "财政专项扶贫资金实行先建后补的", "", "建立贫困村、贫困户利益联接机制", "主要用于农业生产发展"⟩
theorem rule_fbfe4831ebdb_61 (e) :
    evaluate check_fbfe4831ebdb_61 e = .opposed ↔ Violated check_fbfe4831ebdb_61 e :=
  conflict_iff _ _
example : tests check_fbfe4831ebdb_61 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第八条（节选）　发生重特大大气污染事件的，应当将相关应急处置情况及时向本级人民代表大会常务委员会报告，依法接受监督。
分句条件义务
-/
def check_af8aece8f9ad_8 : Branch := ⟨.d, "发生重特大大气污染事件的", "", "将相关应急处置情况及时向本级人民代表大会常务委员会报告，依法接受监督", ""⟩
theorem rule_af8aece8f9ad_8 (e) :
    evaluate check_af8aece8f9ad_8 e = .opposed ↔ Violated check_af8aece8f9ad_8 e :=
  conflict_iff _ _
example : tests check_af8aece8f9ad_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十九条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_af8aece8f9ad_19 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_af8aece8f9ad_19 (e) :
    evaluate check_af8aece8f9ad_19 e = .opposed ↔ Violated check_af8aece8f9ad_19 e :=
  conflict_iff _ _
example : tests check_af8aece8f9ad_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十条（节选）　污染防治设施实施第三方运营的，排污单位应当对污染防治设施的正常运行进行监督检查；
分句条件义务
-/
def check_af8aece8f9ad_20 : Branch := ⟨.d, "污染防治设施实施第三方运营的", "排污单位", "对污染防治设施的正常运行进行监督检查", ""⟩
theorem rule_af8aece8f9ad_20 (e) :
    evaluate check_af8aece8f9ad_20 e = .opposed ↔ Violated check_af8aece8f9ad_20 e :=
  conflict_iff _ _
example : tests check_af8aece8f9ad_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第八条（节选）　自然资源部门在提出居住用地规划条件时，应当按照国家有关规定明确幼儿园配建要求；
分句条件义务
-/
def check_6a8eee119388_8 : Branch := ⟨.d, "自然资源部门在提出居住用地规划条件时", "", "按照国家有关规定明确幼儿园配建要求", ""⟩
theorem rule_6a8eee119388_8 (e) :
    evaluate check_6a8eee119388_8 e = .opposed ↔ Violated check_6a8eee119388_8 e :=
  conflict_iff _ _
example : tests check_6a8eee119388_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第十三条（节选）　父母或者其他监护人与幼儿园就残疾儿童入园发生争议的，县级人民政府教育行政部门应当会同卫生健康行政部门、残疾人联合会等单位组织对残疾儿童的身体状况、接受教育和适应幼儿园生活能力等进行全面评估，并妥善解决。
条件下的两项义务
-/
def check_6a8eee119388_13 : Branch := ⟨.dd, "父母或者其他监护人与幼儿园就残疾儿童入园发生争议的", "县级人民政府教育行政部门", "会同卫生健康行政部门、残疾人联合会等单位组织对残疾儿童的身体状况、接受教育和适应幼儿园生活能力等进行全面评估", "妥善解决"⟩
theorem rule_6a8eee119388_13 (e) :
    evaluate check_6a8eee119388_13 e = .opposed ↔ Violated check_6a8eee119388_13 e :=
  conflict_iff _ _
example : tests check_6a8eee119388_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第十六条（节选）　幼儿园聘任（聘用）园长、教师、保育员、卫生保健人员、安全保卫人员和其他工作人员时，应当向教育、公安等有关部门查询应聘者是否具有虐待、性侵害、性骚扰、拐卖、暴力伤害、吸毒、赌博等违法犯罪记录；
分句条件义务
-/
def check_6a8eee119388_16 : Branch := ⟨.d, "幼儿园聘任（聘用）园长、教师、保育员、卫生保健人员、安全保卫人员和其他工作人员时", "", "向教育、公安等有关部门查询应聘者是否具有虐待、性侵害、性骚扰、拐卖、暴力伤害、吸毒、赌博等违法犯罪记录", ""⟩
theorem rule_6a8eee119388_16 (e) :
    evaluate check_6a8eee119388_16 e = .opposed ↔ Violated check_6a8eee119388_16 e :=
  conflict_iff _ _
example : tests check_6a8eee119388_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十一条（节选）　学校教职工对学生人身伤害事故负有责任的，教育行政部门或者学校应当给予批评教育或者处分；
分句条件义务
-/
def check_df810be7c986_41 : Branch := ⟨.d, "学校教职工对学生人身伤害事故负有责任的", "教育行政部门或者学校", "给予批评教育或者处分", ""⟩
theorem rule_df810be7c986_41 (e) :
    evaluate check_df810be7c986_41 e = .opposed ↔ Violated check_df810be7c986_41 e :=
  conflict_iff _ _
example : tests check_df810be7c986_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第四十三条（节选）　造成损失的，应当依法赔偿。
分句条件义务
-/
def check_df810be7c986_43 : Branch := ⟨.d, "造成损失的", "", "依法赔偿", ""⟩
theorem rule_df810be7c986_43 (e) :
    evaluate check_df810be7c986_43 e = .opposed ↔ Violated check_df810be7c986_43 e :=
  conflict_iff _ _
example : tests check_df810be7c986_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十三条（节选）　确需修缮、改造的，应当经相关部门批准，并在其指导下进行。
条件下的两项义务
-/
def check_f0a9db752601_13 : Branch := ⟨.dd, "确需修缮、改造的", "", "经相关部门批准", "在其指导下进行"⟩
theorem rule_f0a9db752601_13 (e) :
    evaluate check_f0a9db752601_13 e = .opposed ↔ Violated check_f0a9db752601_13 e :=
  conflict_iff _ _
example : tests check_f0a9db752601_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十六条（节选）　文化(文物)行政部门接到报告后，应当及时依法处理。
分句条件义务
-/
def check_f0a9db752601_16 : Branch := ⟨.d, "文化(文物)行政部门接到报告后", "", "及时依法处理", ""⟩
theorem rule_f0a9db752601_16 (e) :
    evaluate check_f0a9db752601_16 e = .opposed ↔ Violated check_f0a9db752601_16 e :=
  conflict_iff _ _
example : tests check_f0a9db752601_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十条（节选）　任何单位和个人不得污损、刻划安顺屯堡文化遗产及其标志、保护设施，不得擅自移动拆除标志、保护设施。
两项禁止
-/
def check_f0a9db752601_20 : Branch := ⟨.bb, "", "任何单位和个人", "污损、刻划安顺屯堡文化遗产及其标志、保护设施", "擅自移动拆除标志、保护设施"⟩
theorem rule_f0a9db752601_20 (e) :
    evaluate check_f0a9db752601_20 e = .opposed ↔ Violated check_f0a9db752601_20 e :=
  conflict_iff _ _
example : tests check_f0a9db752601_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十五条（节选）　利用安顺屯堡文化遗产资源拍摄电影、电视或者举办大型活动的，应当报安顺屯堡所在地的县级以上人民政府文化(文物)行政部门批准，并接受其监督管理。
条件下的两项义务
-/
def check_f0a9db752601_35 : Branch := ⟨.dd, "利用安顺屯堡文化遗产资源拍摄电影、电视或者举办大型活动的", "", "报安顺屯堡所在地的县级以上人民政府文化(文物)行政部门批准", "接受其监督管理"⟩
theorem rule_f0a9db752601_35 (e) :
    evaluate check_f0a9db752601_35 e = .opposed ↔ Violated check_f0a9db752601_35 e :=
  conflict_iff _ _
example : tests check_f0a9db752601_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）和不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_5ca8e990f689_2 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）和不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_5ca8e990f689_2 (e) :
    evaluate check_5ca8e990f689_2 e = .opposed ↔ Violated check_5ca8e990f689_2 e :=
  conflict_iff _ _
example : tests check_5ca8e990f689_2 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十四条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所合法占有、使用的文物。
两项禁止
-/
def check_5ca8e990f689_44 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所合法占有、使用的文物"⟩
theorem rule_5ca8e990f689_44 (e) :
    evaluate check_5ca8e990f689_44 e = .opposed ↔ Violated check_5ca8e990f689_44 e :=
  conflict_iff _ _
example : tests check_5ca8e990f689_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十六条（节选）　以书面形式答复的，应当印送提出质询案的代表。
分句条件义务
-/
def check_e614d2d8eabb_16 : Branch := ⟨.d, "以书面形式答复的", "", "印送提出质询案的代表", ""⟩
theorem rule_e614d2d8eabb_16 (e) :
    evaluate check_e614d2d8eabb_16 e = .opposed ↔ Violated check_e614d2d8eabb_16 e :=
  conflict_iff _ _
example : tests check_e614d2d8eabb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第五十一条（节选）　常务委员会决定接受其辞职的，应当予以公告，并通知其原选区。
条件下的两项义务
-/
def check_e614d2d8eabb_51 : Branch := ⟨.dd, "常务委员会决定接受其辞职的", "", "予以公告", "通知其原选区"⟩
theorem rule_e614d2d8eabb_51 (e) :
    evaluate check_e614d2d8eabb_51 e = .opposed ↔ Violated check_e614d2d8eabb_51 e :=
  conflict_iff _ _
example : tests check_e614d2d8eabb_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十八条（节选）　需要提交居民会议或者居民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_39e9a4982da2_18 : Branch := ⟨.d, "需要提交居民会议或者居民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_39e9a4982da2_18 (e) :
    evaluate check_39e9a4982da2_18 e = .opposed ↔ Violated check_39e9a4982da2_18 e :=
  conflict_iff _ _
example : tests check_39e9a4982da2_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第四条（节选）　任何组织和个人不得歧视归侨、侨眷，不得侵犯归侨、侨眷的合法权益。
两项禁止
-/
def check_a0ab15c35129_4 : Branch := ⟨.bb, "", "任何组织和个人", "歧视归侨、侨眷", "侵犯归侨、侨眷的合法权益"⟩
theorem rule_a0ab15c35129_4 (e) :
    evaluate check_a0ab15c35129_4 e = .opposed ↔ Violated check_a0ab15c35129_4 e :=
  conflict_iff _ _
example : tests check_a0ab15c35129_4 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十三条（节选）　在获得前往国家或者地区入境签证后，所在工作单位或者学校应当按照国家有关规定及时为其办理有关手续；
分句条件义务
-/
def check_a0ab15c35129_13 : Branch := ⟨.d, "在获得前往国家或者地区入境签证后", "所在工作单位或者学校", "按照国家有关规定及时为其办理有关手续", ""⟩
theorem rule_a0ab15c35129_13 (e) :
    evaluate check_a0ab15c35129_13 e = .opposed ↔ Violated check_a0ab15c35129_13 e :=
  conflict_iff _ _
example : tests check_a0ab15c35129_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十四条（节选）　在获得前往国家或者地区入境签证后，所在单位应当按照国家有关规定及时为其办理有关手续。
分句条件义务
-/
def check_a0ab15c35129_14 : Branch := ⟨.d, "在获得前往国家或者地区入境签证后", "所在单位", "按照国家有关规定及时为其办理有关手续", ""⟩
theorem rule_a0ab15c35129_14 (e) :
    evaluate check_a0ab15c35129_14 e = .opposed ↔ Violated check_a0ab15c35129_14 e :=
  conflict_iff _ _
example : tests check_a0ab15c35129_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十七条（节选）　离休、退休、退职的归侨、侨眷职工出境定居或者探亲的，原所在单位或者社会保险机构应当按照国家有关规定发给离休金、退休金、退职金或者基本养老保险金；
分句条件义务
-/
def check_a0ab15c35129_17 : Branch := ⟨.d, "离休、退休、退职的归侨、侨眷职工出境定居或者探亲的", "原所在单位或者社会保险机构", "按照国家有关规定发给离休金、退休金、退职金或者基本养老保险金", ""⟩
theorem rule_a0ab15c35129_17 (e) :
    evaluate check_a0ab15c35129_17 e = .opposed ↔ Violated check_a0ab15c35129_17 e :=
  conflict_iff _ _
example : tests check_a0ab15c35129_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十一条（节选）　需要提交村民会议或者村民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_9c33de8baf07_21 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_9c33de8baf07_21 (e) :
    evaluate check_9c33de8baf07_21 e = .opposed ↔ Violated check_9c33de8baf07_21 e :=
  conflict_iff _ _
example : tests check_9c33de8baf07_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十二条（节选）　确需变更的，应当经原批准机关同意。
分句条件义务
-/
def check_76fa98a93921_22 : Branch := ⟨.d, "确需变更的", "", "经原批准机关同意", ""⟩
theorem rule_76fa98a93921_22 (e) :
    evaluate check_76fa98a93921_22 e = .opposed ↔ Violated check_76fa98a93921_22 e :=
  conflict_iff _ _
example : tests check_76fa98a93921_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十四条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_ed63417f03ac_14 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_ed63417f03ac_14 (e) :
    evaluate check_ed63417f03ac_14 e = .opposed ↔ Violated check_ed63417f03ac_14 e :=
  conflict_iff _ _
example : tests check_ed63417f03ac_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第八条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_43176c0f8570_8 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_43176c0f8570_8 (e) :
    evaluate check_43176c0f8570_8 e = .opposed ↔ Violated check_43176c0f8570_8 e :=
  conflict_iff _ _
example : tests check_43176c0f8570_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十五条（节选）　从事非全日制用工的职工与两个或者两个以上用人单位同时建立劳动关系的，用人单位应当分别为其缴纳工伤保险费；
分句条件义务
-/
def check_7494040a8b7c_25 : Branch := ⟨.d, "从事非全日制用工的职工与两个或者两个以上用人单位同时建立劳动关系的", "用人单位", "分别为其缴纳工伤保险费", ""⟩
theorem rule_7494040a8b7c_25 (e) :
    evaluate check_7494040a8b7c_25 e = .opposed ↔ Violated check_7494040a8b7c_25 e :=
  conflict_iff _ _
example : tests check_7494040a8b7c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十七条（节选）　在指定的单位完成接管前，特许经营者应当按照特许经营权授权主体的要求履行职责，维持正常的经营业务。
分句条件义务
-/
def check_68dfe638cb55_27 : Branch := ⟨.d, "在指定的单位完成接管前", "特许经营者", "按照特许经营权授权主体的要求履行职责，维持正常的经营业务", ""⟩
theorem rule_68dfe638cb55_27 (e) :
    evaluate check_68dfe638cb55_27 e = .opposed ↔ Violated check_68dfe638cb55_27 e :=
  conflict_iff _ _
example : tests check_68dfe638cb55_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十一条（节选）　建设工程服务机构和监理单位应当依法设立，不得与行政机关有隶属关系或者其他利益关系。
义务与禁止
-/
def check_314e16b7b217_31 : Branch := ⟨.db, "", "建设工程服务机构和监理单位", "依法设立", "与行政机关有隶属关系或者其他利益关系"⟩
theorem rule_314e16b7b217_31 (e) :
    evaluate check_314e16b7b217_31 e = .opposed ↔ Violated check_314e16b7b217_31 e :=
  conflict_iff _ _
example : tests check_314e16b7b217_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十九条（节选）　设计单位应当根据勘察文件进行建设工程设计，应当就审查合格的施工图设计文件向施工单位作出详细说明。
两项明确义务
-/
def check_314e16b7b217_39 : Branch := ⟨.dd, "", "设计单位", "根据勘察文件进行建设工程设计", "就审查合格的施工图设计文件向施工单位作出详细说明"⟩
theorem rule_314e16b7b217_39 (e) :
    evaluate check_314e16b7b217_39 e = .opposed ↔ Violated check_314e16b7b217_39 e :=
  conflict_iff _ _
example : tests check_314e16b7b217_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十一条（节选）　监理单位发现设计文件不符合工程质量标准或者合同约定的，应当报告建设单位要求设计单位改正；
分句条件义务
-/
def check_314e16b7b217_41 : Branch := ⟨.d, "监理单位发现设计文件不符合工程质量标准或者合同约定的", "", "报告建设单位要求设计单位改正", ""⟩
theorem rule_314e16b7b217_41 (e) :
    evaluate check_314e16b7b217_41 e = .opposed ↔ Violated check_314e16b7b217_41 e :=
  conflict_iff _ _
example : tests check_314e16b7b217_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十一条（节选）　发包人要求工期提前的，应当确保工程质量和施工安全，并向承包人支付工期提前增加的费用。
条件下的两项义务
-/
def check_314e16b7b217_51 : Branch := ⟨.dd, "发包人要求工期提前的", "", "确保工程质量和施工安全", "向承包人支付工期提前增加的费用"⟩
theorem rule_314e16b7b217_51 (e) :
    evaluate check_314e16b7b217_51 e = .opposed ↔ Violated check_314e16b7b217_51 e :=
  conflict_iff _ _
example : tests check_314e16b7b217_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第九条（节选）　征兵工作有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_26decd41d314_9 : Branch := ⟨.db, "", "征兵工作有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_26decd41d314_9 (e) :
    evaluate check_26decd41d314_9 e = .opposed ↔ Violated check_26decd41d314_9 e :=
  conflict_iff _ _
example : tests check_26decd41d314_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第二十四条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职；
分句条件义务
-/
def check_26decd41d314_24 : Branch := ⟨.d, "退回人员原是机关、团体、企业事业组织工作人员的", "原单位", "按照有关规定准予复工、复职", ""⟩
theorem rule_26decd41d314_24 (e) :
    evaluate check_26decd41d314_24 e = .opposed ↔ Violated check_26decd41d314_24 e :=
  conflict_iff _ _
example : tests check_26decd41d314_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第五条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
分句条件义务
-/
def check_d6c709412b76_5 : Branch := ⟨.d, "慈善组织有业务主管单位的", "业务主管单位", "对其进行指导、监督", ""⟩
theorem rule_d6c709412b76_5 (e) :
    evaluate check_d6c709412b76_5 e = .opposed ↔ Violated check_d6c709412b76_5 e :=
  conflict_iff _ _
example : tests check_d6c709412b76_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十四条（节选）　招标人不得组织标前会，不得组织潜在投标人进行现场踏勘。
两项禁止
-/
def check_f3c80488bb5b_24 : Branch := ⟨.bb, "", "招标人", "组织标前会", "组织潜在投标人进行现场踏勘"⟩
theorem rule_f3c80488bb5b_24 (e) :
    evaluate check_f3c80488bb5b_24 e = .opposed ↔ Violated check_f3c80488bb5b_24 e :=
  conflict_iff _ _
example : tests check_f3c80488bb5b_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十二条（节选）　行政机关在开放政府数据前，应当对拟开放的敏感数据进行脱敏处理，防止泄露国家秘密、商业秘密、个人信息和隐私。
分句条件义务
-/
def check_edf5d9e01731_22 : Branch := ⟨.d, "行政机关在开放政府数据前", "", "对拟开放的敏感数据进行脱敏处理，防止泄露国家秘密、商业秘密、个人信息和隐私", ""⟩
theorem rule_edf5d9e01731_22 (e) :
    evaluate check_edf5d9e01731_22 e = .opposed ↔ Violated check_edf5d9e01731_22 e :=
  conflict_iff _ _
example : tests check_edf5d9e01731_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十六条（节选）　数据提供部门认为理由合理的，应当及时向申请人开放。
分句条件义务
-/
def check_edf5d9e01731_26 : Branch := ⟨.d, "数据提供部门认为理由合理的", "", "及时向申请人开放", ""⟩
theorem rule_edf5d9e01731_26 (e) :
    evaluate check_edf5d9e01731_26 e = .opposed ↔ Violated check_edf5d9e01731_26 e :=
  conflict_iff _ _
example : tests check_edf5d9e01731_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十六条（节选）　提供数据服务的法人或者其他组织需要与第三方合作进行政府数据开发利用的，应当按照安全管理要求签订合作开发协议，并报同级人民政府大数据主管部门备案。
条件下的两项义务
-/
def check_edf5d9e01731_36 : Branch := ⟨.dd, "提供数据服务的法人或者其他组织需要与第三方合作进行政府数据开发利用的", "", "按照安全管理要求签订合作开发协议", "报同级人民政府大数据主管部门备案"⟩
theorem rule_edf5d9e01731_36 (e) :
    evaluate check_edf5d9e01731_36 e = .opposed ↔ Violated check_edf5d9e01731_36 e :=
  conflict_iff _ _
example : tests check_edf5d9e01731_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十八条（节选）　公民应当文明上网，不得编造、发布和传播虚假信息、低俗淫秽信息以及损害他人合法权益的信息。
义务与禁止
-/
def check_0b7bbd2bd614_18 : Branch := ⟨.db, "", "公民", "文明上网", "编造、发布和传播虚假信息、低俗淫秽信息以及损害他人合法权益的信息"⟩
theorem rule_0b7bbd2bd614_18 (e) :
    evaluate check_0b7bbd2bd614_18 e = .opposed ↔ Violated check_0b7bbd2bd614_18 e :=
  conflict_iff _ _
example : tests check_0b7bbd2bd614_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十一条（节选）　商场、超市、农贸市场等商品经营者应当保证商品质量，不得从事制假售假、以次充好、以不合格产品冒充合格产品等活动。
义务与禁止
-/
def check_0b7bbd2bd614_21 : Branch := ⟨.db, "", "商场、超市、农贸市场等商品经营者", "保证商品质量", "从事制假售假、以次充好、以不合格产品冒充合格产品等活动"⟩
theorem rule_0b7bbd2bd614_21 (e) :
    evaluate check_0b7bbd2bd614_21 e = .opposed ↔ Violated check_0b7bbd2bd614_21 e :=
  conflict_iff _ _
example : tests check_0b7bbd2bd614_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第十五条（节选）　发生危害文物安全的险情时，不可移动文物的所有人、使用人或者管理人应当立即采取救护措施，并在24小时内向县级以上人民政府文物行政主管部门报告。
条件下的两项义务
-/
def check_75e862d2e613_15 : Branch := ⟨.dd, "发生危害文物安全的险情时", "不可移动文物的所有人、使用人或者管理人", "立即采取救护措施", "在24小时内向县级以上人民政府文物行政主管部门报告"⟩
theorem rule_75e862d2e613_15 (e) :
    evaluate check_75e862d2e613_15 e = .opposed ↔ Violated check_75e862d2e613_15 e :=
  conflict_iff _ _
example : tests check_75e862d2e613_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十四条（节选）　对不符合国家规定的拍卖条件的，应当作出不同意的书面决定，并说明理由。
条件下的两项义务
-/
def check_75e862d2e613_24 : Branch := ⟨.dd, "对不符合国家规定的拍卖条件的", "", "作出不同意的书面决定", "说明理由"⟩
theorem rule_75e862d2e613_24 (e) :
    evaluate check_75e862d2e613_24 e = .opposed ↔ Violated check_75e862d2e613_24 e :=
  conflict_iff _ _
example : tests check_75e862d2e613_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十六条（节选）　旅游景区及周边发生自然灾害、事故灾难、公共卫生事件和社会安全事件以及其他可能危及旅游者人身和财产安全的情形的，旅游主管部门应当依据相关部门发布的通告，及时发布旅游警示信息。
分句条件义务
-/
def check_c368abf7ef45_56 : Branch := ⟨.d, "旅游景区及周边发生自然灾害、事故灾难、公共卫生事件和社会安全事件以及其他可能危及旅游者人身和财产安全的情形的", "旅游主管部门", "依据相关部门发布的通告，及时发布旅游警示信息", ""⟩
theorem rule_c368abf7ef45_56 (e) :
    evaluate check_c368abf7ef45_56 e = .opposed ↔ Violated check_c368abf7ef45_56 e :=
  conflict_iff _ _
example : tests check_c368abf7ef45_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十三条（节选）　中间区内建设对电磁环境产生影响的项目以及设置、使用无线电台（站）或者建设辐射无线电波的设施的，应当符合射电望远镜电磁环境保护要求；
分句条件义务
-/
def check_930d5c4b7697_23 : Branch := ⟨.d, "中间区内建设对电磁环境产生影响的项目以及设置、使用无线电台（站）或者建设辐射无线电波的设施的", "", "符合射电望远镜电磁环境保护要求", ""⟩
theorem rule_930d5c4b7697_23 (e) :
    evaluate check_930d5c4b7697_23 e = .opposed ↔ Violated check_930d5c4b7697_23 e :=
  conflict_iff _ _
example : tests check_930d5c4b7697_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第二十四条（节选）　建设重大项目的，项目建设单位应当征求省人民政府无线电主管部门意见。
分句条件义务
-/
def check_930d5c4b7697_24 : Branch := ⟨.d, "建设重大项目的", "项目建设单位", "征求省人民政府无线电主管部门意见", ""⟩
theorem rule_930d5c4b7697_24 (e) :
    evaluate check_930d5c4b7697_24 e = .opposed ↔ Violated check_930d5c4b7697_24 e :=
  conflict_iff _ _
example : tests check_930d5c4b7697_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第十九条（节选）　劝返无效的，应当及时向乡镇人民政府、街道办事处和县级教育行政部门书面报告。
分句条件义务
-/
def check_89d8fa268aac_19 : Branch := ⟨.d, "劝返无效的", "", "及时向乡镇人民政府、街道办事处和县级教育行政部门书面报告", ""⟩
theorem rule_89d8fa268aac_19 (e) :
    evaluate check_89d8fa268aac_19 e = .opposed ↔ Violated check_89d8fa268aac_19 e :=
  conflict_iff _ _
example : tests check_89d8fa268aac_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第三十九条（节选）　接到保护请求的组织和单位应当及时采取措施，不得拒绝、推诿。
义务与禁止
-/
def check_89d8fa268aac_39 : Branch := ⟨.db, "", "接到保护请求的组织和单位", "及时采取措施", "拒绝、推诿"⟩
theorem rule_89d8fa268aac_39 (e) :
    evaluate check_89d8fa268aac_39 e = .opposed ↔ Violated check_89d8fa268aac_39 e :=
  conflict_iff _ _
example : tests check_89d8fa268aac_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第五十一条（节选）　网络运营服务提供者和个人不得制作、复制、发布、贩卖、传播涉及未成年人性诱惑的文字、图片和视频，不得存储、持有、展示、推送涉及未成年人的色情文字、图片和视频。
两项禁止
-/
def check_89d8fa268aac_51 : Branch := ⟨.bb, "", "网络运营服务提供者和个人", "制作、复制、发布、贩卖、传播涉及未成年人性诱惑的文字、图片和视频", "存储、持有、展示、推送涉及未成年人的色情文字、图片和视频"⟩
theorem rule_89d8fa268aac_51 (e) :
    evaluate check_89d8fa268aac_51 e = .opposed ↔ Violated check_89d8fa268aac_51 e :=
  conflict_iff _ _
example : tests check_89d8fa268aac_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第七十八条（节选）　未成年人的父母或者其他监护人因外出就业等原因在一定期限内不能完全履行监护职责的，应当委托具有照护能力的完全民事行为能力人代为照护，并主动向村（居）民委员会、学校报告并提供联系地址、联系电话等信息。
条件下的两项义务
-/
def check_89d8fa268aac_78 : Branch := ⟨.dd, "未成年人的父母或者其他监护人因外出就业等原因在一定期限内不能完全履行监护职责的", "", "委托具有照护能力的完全民事行为能力人代为照护", "主动向村（居）民委员会、学校报告并提供联系地址、联系电话等信息"⟩
theorem rule_89d8fa268aac_78 (e) :
    evaluate check_89d8fa268aac_78 e = .opposed ↔ Violated check_89d8fa268aac_78 e :=
  conflict_iff _ _
example : tests check_89d8fa268aac_78 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第八十一条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_89d8fa268aac_81 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_89d8fa268aac_81 (e) :
    evaluate check_89d8fa268aac_81 e = .opposed ↔ Violated check_89d8fa268aac_81 e :=
  conflict_iff _ _
example : tests check_89d8fa268aac_81 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十二条（节选）　父母因外出务工或者其他原因不能与未成年人共同生活的，应当委托有监护能力的其他成年人或者组织机构教育未成年人；
分句条件义务
-/
def check_fa3cc8e38677_12 : Branch := ⟨.d, "父母因外出务工或者其他原因不能与未成年人共同生活的", "", "委托有监护能力的其他成年人或者组织机构教育未成年人", ""⟩
theorem rule_fa3cc8e38677_12 (e) :
    evaluate check_fa3cc8e38677_12 e = .opposed ↔ Violated check_fa3cc8e38677_12 e :=
  conflict_iff _ _
example : tests check_fa3cc8e38677_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第二十四条（节选）　确需占用林地的，应当符合乡、镇土地利用总体规划，并不得超过法律、法规规定的标准。
条件下的义务与禁止
-/
def check_8c6fef6b2cdb_24 : Branch := ⟨.db, "确需占用林地的", "", "符合乡、镇土地利用总体规划", "超过法律、法规规定的标准"⟩
theorem rule_8c6fef6b2cdb_24 (e) :
    evaluate check_8c6fef6b2cdb_24 e = .opposed ↔ Violated check_8c6fef6b2cdb_24 e :=
  conflict_iff _ _
example : tests check_8c6fef6b2cdb_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第十九条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_97a7792f7b11_19 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_97a7792f7b11_19 (e) :
    evaluate check_97a7792f7b11_19 e = .opposed ↔ Violated check_97a7792f7b11_19 e :=
  conflict_iff _ _
example : tests check_97a7792f7b11_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十七条（节选）　遇到突发事件和紧急情况时，应当在保证人员安全的基础上，将重要、珍贵档案列入优先抢救范围。
分句条件义务
-/
def check_97a7792f7b11_27 : Branch := ⟨.d, "遇到突发事件和紧急情况时", "", "在保证人员安全的基础上，将重要、珍贵档案列入优先抢救范围", ""⟩
theorem rule_97a7792f7b11_27 (e) :
    evaluate check_97a7792f7b11_27 e = .opposed ↔ Violated check_97a7792f7b11_27 e :=
  conflict_iff _ _
example : tests check_97a7792f7b11_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第九条（节选）　利用集体所有或者个人承包的森林、林木、林地及其他土地设立森林公园的，应当依法办理相关手续。
分句条件义务
-/
def check_3449659e2555_9 : Branch := ⟨.d, "利用集体所有或者个人承包的森林、林木、林地及其他土地设立森林公园的", "", "依法办理相关手续", ""⟩
theorem rule_3449659e2555_9 (e) :
    evaluate check_3449659e2555_9 e = .opposed ↔ Violated check_3449659e2555_9 e :=
  conflict_iff _ _
example : tests check_3449659e2555_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十八条（节选）　森林公园总体规划批准后，应当向社会公布，接受社会监督；
分句条件义务
-/
def check_3449659e2555_18 : Branch := ⟨.d, "森林公园总体规划批准后", "", "向社会公布，接受社会监督", ""⟩
theorem rule_3449659e2555_18 (e) :
    evaluate check_3449659e2555_18 e = .opposed ↔ Violated check_3449659e2555_18 e :=
  conflict_iff _ _
example : tests check_3449659e2555_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十四条（节选）　发现林业有害生物危害严重的，应当采取应急措施，并立即报告当地人民政府和林业行政主管部门。
条件下的两项义务
-/
def check_3449659e2555_24 : Branch := ⟨.dd, "发现林业有害生物危害严重的", "", "采取应急措施", "立即报告当地人民政府和林业行政主管部门"⟩
theorem rule_3449659e2555_24 (e) :
    evaluate check_3449659e2555_24 e = .opposed ↔ Violated check_3449659e2555_24 e :=
  conflict_iff _ _
example : tests check_3449659e2555_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
