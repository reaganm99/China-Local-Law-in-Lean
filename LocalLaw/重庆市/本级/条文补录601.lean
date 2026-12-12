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

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十条（节选）　创新措施涉及市人民政府及其部门权限的，市人民政府及其有关部门应当支持区域管理机构先行先试；
分句条件义务
-/
def check_13bb0ee18277_10 : Branch := ⟨.d, "创新措施涉及市人民政府及其部门权限的", "市人民政府及其有关部门", "支持区域管理机构先行先试", ""⟩
theorem rule_13bb0ee18277_10 (e) :
    evaluate check_13bb0ee18277_10 e = .opposed ↔ Violated check_13bb0ee18277_10 e :=
  conflict_iff _ _
example : tests check_13bb0ee18277_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十一条（节选）　自贸试验区改革创新需要暂时调整或者停止适用本市地方性法规的，市人民政府应当及时提请市人民代表大会或者其常务委员会作出决定；
分句条件义务
-/
def check_13bb0ee18277_11 : Branch := ⟨.d, "自贸试验区改革创新需要暂时调整或者停止适用本市地方性法规的", "市人民政府", "及时提请市人民代表大会或者其常务委员会作出决定", ""⟩
theorem rule_13bb0ee18277_11 (e) :
    evaluate check_13bb0ee18277_11 e = .opposed ↔ Violated check_13bb0ee18277_11 e :=
  conflict_iff _ _
example : tests check_13bb0ee18277_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十二条（节选）　国家药品标准没有规定的，应当符合地方中药饮片炮制规范。
分句条件义务
-/
def check_d630eb2dfddc_32 : Branch := ⟨.d, "国家药品标准没有规定的", "", "符合地方中药饮片炮制规范", ""⟩
theorem rule_d630eb2dfddc_32 (e) :
    evaluate check_d630eb2dfddc_32 e = .opposed ↔ Violated check_d630eb2dfddc_32 e :=
  conflict_iff _ _
example : tests check_d630eb2dfddc_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十六条（节选）　医疗机构提供或者委托中药饮片生产经营企业提供中药饮片调剂、煎煮、配送服务的，应当加强对调剂、煎煮、配送服务的全流程监管，并对质量负责。
条件下的两项义务
-/
def check_d630eb2dfddc_36 : Branch := ⟨.dd, "医疗机构提供或者委托中药饮片生产经营企业提供中药饮片调剂、煎煮、配送服务的", "", "加强对调剂、煎煮、配送服务的全流程监管", "对质量负责"⟩
theorem rule_d630eb2dfddc_36 (e) :
    evaluate check_d630eb2dfddc_36 e = .opposed ↔ Violated check_d630eb2dfddc_36 e :=
  conflict_iff _ _
example : tests check_d630eb2dfddc_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十条（节选）　市、区县（自治县）人民政府及有关部门应当履行依法作出的政策承诺以及依法签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违约。
义务与禁止
-/
def check_01a011b1d5d0_50 : Branch := ⟨.db, "", "市、区县（自治县）人民政府及有关部门", "履行依法作出的政策承诺以及依法签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违约"⟩
theorem rule_01a011b1d5d0_50 (e) :
    evaluate check_01a011b1d5d0_50 e = .opposed ↔ Violated check_01a011b1d5d0_50 e :=
  conflict_iff _ _
example : tests check_01a011b1d5d0_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十二条（节选）　未领取的，学校应当及时通知到适龄儿童、少年的父母或者其他法定监护人。
分句条件义务
-/
def check_309203bf7c3a_12 : Branch := ⟨.d, "未领取的", "学校", "及时通知到适龄儿童、少年的父母或者其他法定监护人", ""⟩
theorem rule_309203bf7c3a_12 (e) :
    evaluate check_309203bf7c3a_12 e = .opposed ↔ Violated check_309203bf7c3a_12 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十四条（节选）　自行实施义务教育的，应当按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报所在地区县（自治县）教育行政部门批准。
分句条件义务
-/
def check_309203bf7c3a_14 : Branch := ⟨.d, "自行实施义务教育的", "", "按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报所在地区县（自治县）教育行政部门批准", ""⟩
theorem rule_309203bf7c3a_14 (e) :
    evaluate check_309203bf7c3a_14 e = .opposed ↔ Violated check_309203bf7c3a_14 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第十八条（节选）　因城乡建设需要拆迁学校的，区县（自治县）人民政府应当根据规划进行调整，确保学生就学。
分句条件义务
-/
def check_309203bf7c3a_18 : Branch := ⟨.d, "因城乡建设需要拆迁学校的", "区县（自治县）人民政府", "根据规划进行调整，确保学生就学", ""⟩
theorem rule_309203bf7c3a_18 (e) :
    evaluate check_309203bf7c3a_18 e = .opposed ↔ Violated check_309203bf7c3a_18 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十三条（节选）　市、区县（自治县）人民政府及其教育行政部门应当均衡配置教育教学资源，不得将学校分为或者变相分为重点学校和非重点学校。
义务与禁止
-/
def check_309203bf7c3a_23 : Branch := ⟨.db, "", "市、区县（自治县）人民政府及其教育行政部门", "均衡配置教育教学资源", "将学校分为或者变相分为重点学校和非重点学校"⟩
theorem rule_309203bf7c3a_23 (e) :
    evaluate check_309203bf7c3a_23 e = .opposed ↔ Violated check_309203bf7c3a_23 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第二十九条（节选）　需要维修、改造的，应当及时维修、改造。
分句条件义务
-/
def check_309203bf7c3a_29 : Branch := ⟨.d, "需要维修、改造的", "", "及时维修、改造", ""⟩
theorem rule_309203bf7c3a_29 (e) :
    evaluate check_309203bf7c3a_29 e = .opposed ↔ Violated check_309203bf7c3a_29 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十条（节选）　学校按照国家和本市有关规定收费的，应当在开学前将收费项目、标准、依据、范围等向社会公布；
分句条件义务
-/
def check_309203bf7c3a_30 : Branch := ⟨.d, "学校按照国家和本市有关规定收费的", "", "在开学前将收费项目、标准、依据、范围等向社会公布", ""⟩
theorem rule_309203bf7c3a_30 (e) :
    evaluate check_309203bf7c3a_30 e = .opposed ↔ Violated check_309203bf7c3a_30 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十八条（节选）　经培训仍不能胜任教育教学工作的，应当调离教师岗位。
分句条件义务
-/
def check_309203bf7c3a_38 : Branch := ⟨.d, "经培训仍不能胜任教育教学工作的", "", "调离教师岗位", ""⟩
theorem rule_309203bf7c3a_38 (e) :
    evaluate check_309203bf7c3a_38 e = .opposed ↔ Violated check_309203bf7c3a_38 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第四十九条（节选）　教育行政部门应当建立健全以素质教育为主要指标的学校教育教学评价体系和以学生综合素质为主要指标的学生评价体系，不得以升学率、学科考试成绩作为评价教育教学和学生的单一标准。
义务与禁止
-/
def check_309203bf7c3a_49 : Branch := ⟨.db, "", "教育行政部门", "建立健全以素质教育为主要指标的学校教育教学评价体系和以学生综合素质为主要指标的学生评价体系", "以升学率、学科考试成绩作为评价教育教学和学生的单一标准"⟩
theorem rule_309203bf7c3a_49 (e) :
    evaluate check_309203bf7c3a_49 e = .opposed ↔ Violated check_309203bf7c3a_49 e :=
  conflict_iff _ _
example : tests check_309203bf7c3a_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十八条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_2469a33f4d6e_18 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_2469a33f4d6e_18 (e) :
    evaluate check_2469a33f4d6e_18 e = .opposed ↔ Violated check_2469a33f4d6e_18 e :=
  conflict_iff _ _
example : tests check_2469a33f4d6e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第十八条（节选）　销售者、服务业经营者获知其销售、经营的产品存在缺陷的，应当立即停止销售、经营该缺陷产品，并配合生产者采取相应的补救措施。
条件下的两项义务
-/
def check_0dd2d8b7571c_18 : Branch := ⟨.dd, "销售者、服务业经营者获知其销售、经营的产品存在缺陷的", "", "立即停止销售、经营该缺陷产品", "配合生产者采取相应的补救措施"⟩
theorem rule_0dd2d8b7571c_18 (e) :
    evaluate check_0dd2d8b7571c_18 e = .opposed ↔ Violated check_0dd2d8b7571c_18 e :=
  conflict_iff _ _
example : tests check_0dd2d8b7571c_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十七条（节选）　样品数量没有规定的，市质量技术监督部门、工商行政管理部门应当根据检验的合理需要确定。
分句条件义务
-/
def check_0dd2d8b7571c_27 : Branch := ⟨.d, "样品数量没有规定的", "市质量技术监督部门、工商行政管理部门", "根据检验的合理需要确定", ""⟩
theorem rule_0dd2d8b7571c_27 (e) :
    evaluate check_0dd2d8b7571c_27 e = .opposed ↔ Violated check_0dd2d8b7571c_27 e :=
  conflict_iff _ _
example : tests check_0dd2d8b7571c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十八条（节选）　样品非因正常检验破损的，检验机构应当依法赔偿。
分句条件义务
-/
def check_0dd2d8b7571c_28 : Branch := ⟨.d, "样品非因正常检验破损的", "检验机构", "依法赔偿", ""⟩
theorem rule_0dd2d8b7571c_28 (e) :
    evaluate check_0dd2d8b7571c_28 e = .opposed ↔ Violated check_0dd2d8b7571c_28 e :=
  conflict_iff _ _
example : tests check_0dd2d8b7571c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第二十二条（节选）　经营性人力资源服务机构从事职业中介活动的，应当依法向市、区县（自治县）人力资源社会保障行政部门申请行政许可，取得人力资源服务许可证。
分句条件义务
-/
def check_36aa6ed1d30c_22 : Branch := ⟨.d, "经营性人力资源服务机构从事职业中介活动的", "", "依法向市、区县（自治县）人力资源社会保障行政部门申请行政许可，取得人力资源服务许可证", ""⟩
theorem rule_36aa6ed1d30c_22 (e) :
    evaluate check_36aa6ed1d30c_22 e = .opposed ↔ Violated check_36aa6ed1d30c_22 e :=
  conflict_iff _ _
example : tests check_36aa6ed1d30c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第二十七条（节选）　个人求职时，应当如实提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况，并配合核实信息的真实性。
条件下的两项义务
-/
def check_36aa6ed1d30c_27 : Branch := ⟨.dd, "个人求职时", "", "如实提供本人基本信息以及与应聘岗位相关的知识、技能、工作经历等情况", "配合核实信息的真实性"⟩
theorem rule_36aa6ed1d30c_27 (e) :
    evaluate check_36aa6ed1d30c_27 e = .opposed ↔ Violated check_36aa6ed1d30c_27 e :=
  conflict_iff _ _
example : tests check_36aa6ed1d30c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十二条（节选）　人力资源服务机构接受用人单位委托提供人力资源服务外包的，不得改变用人单位与个人的劳动关系，不得与用人单位串通侵害个人的合法权益。
条件下的两项禁止
-/
def check_36aa6ed1d30c_32 : Branch := ⟨.bb, "人力资源服务机构接受用人单位委托提供人力资源服务外包的", "", "改变用人单位与个人的劳动关系", "与用人单位串通侵害个人的合法权益"⟩
theorem rule_36aa6ed1d30c_32 (e) :
    evaluate check_36aa6ed1d30c_32 e = .opposed ↔ Violated check_36aa6ed1d30c_32 e :=
  conflict_iff _ _
example : tests check_36aa6ed1d30c_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三十六条（节选）　人力资源社会保障行政部门应当加强与市场监督管理、公安等部门的信息共享，不得要求经营性人力资源服务机构重复提供相关信息。
义务与禁止
-/
def check_36aa6ed1d30c_36 : Branch := ⟨.db, "", "人力资源社会保障行政部门", "加强与市场监督管理、公安等部门的信息共享", "要求经营性人力资源服务机构重复提供相关信息"⟩
theorem rule_36aa6ed1d30c_36 (e) :
    evaluate check_36aa6ed1d30c_36 e = .opposed ↔ Violated check_36aa6ed1d30c_36 e :=
  conflict_iff _ _
example : tests check_36aa6ed1d30c_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第十二条（节选）　市、区县（自治县）人民政府有关部门制定与人口有关的经济和社会发展政策时，应当有利于人口与计划生育工作，并征求卫生健康主管部门的意见。
条件下的两项义务
-/
def check_300e74380f35_12 : Branch := ⟨.dd, "市、区县（自治县）人民政府有关部门制定与人口有关的经济和社会发展政策时", "", "有利于人口与计划生育工作", "征求卫生健康主管部门的意见"⟩
theorem rule_300e74380f35_12 (e) :
    evaluate check_300e74380f35_12 e = .opposed ↔ Violated check_300e74380f35_12 e :=
  conflict_iff _ _
example : tests check_300e74380f35_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第八条（节选）　代表联名提出建议、批评和意见的，领衔代表应当向参加联名的代表介绍建议、批评和意见的内容；
分句条件义务
-/
def check_4dde4c1cf394_8 : Branch := ⟨.d, "代表联名提出建议、批评和意见的", "领衔代表", "向参加联名的代表介绍建议、批评和意见的内容", ""⟩
theorem rule_4dde4c1cf394_8 (e) :
    evaluate check_4dde4c1cf394_8 e = .opposed ↔ Violated check_4dde4c1cf394_8 e :=
  conflict_iff _ _
example : tests check_4dde4c1cf394_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十五条（节选）　需要分别办理的，应当分别交有关单位办理。
分句条件义务
-/
def check_4dde4c1cf394_15 : Branch := ⟨.d, "需要分别办理的", "", "分别交有关单位办理", ""⟩
theorem rule_4dde4c1cf394_15 (e) :
    evaluate check_4dde4c1cf394_15 e = .opposed ↔ Violated check_4dde4c1cf394_15 e :=
  conflict_iff _ _
example : tests check_4dde4c1cf394_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第七条（节选）　不附法规草案的，应当有需要规范的主要内容、依据和说明。
分句条件义务
-/
def check_60e5784da9e6_7 : Branch := ⟨.d, "不附法规草案的", "", "有需要规范的主要内容、依据和说明", ""⟩
theorem rule_60e5784da9e6_7 (e) :
    evaluate check_60e5784da9e6_7 e = .opposed ↔ Violated check_60e5784da9e6_7 e :=
  conflict_iff _ _
example : tests check_60e5784da9e6_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十条（节选）　质询案在有关专门委员会会议上口头答复的，该委员会应当向常委会或主任会议汇报；
分句条件义务
-/
def check_e4757f3902c2_40 : Branch := ⟨.d, "质询案在有关专门委员会会议上口头答复的", "该委员会", "向常委会或主任会议汇报", ""⟩
theorem rule_e4757f3902c2_40 (e) :
    evaluate check_e4757f3902c2_40 e = .opposed ↔ Violated check_e4757f3902c2_40 e :=
  conflict_iff _ _
example : tests check_e4757f3902c2_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十六条（节选）　主任因故不能出席的，应当委托一名副主任召集并主持推选主席团常务主席。
分句条件义务
-/
def check_d51fe30272d4_16 : Branch := ⟨.d, "主任因故不能出席的", "", "委托一名副主任召集并主持推选主席团常务主席", ""⟩
theorem rule_d51fe30272d4_16 (e) :
    evaluate check_d51fe30272d4_16 e = .opposed ↔ Violated check_d51fe30272d4_16 e :=
  conflict_iff _ _
example : tests check_d51fe30272d4_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十条（节选）　在大会全体会议上临时要求发言的，必须获得大会执行主席许可。
分句条件义务
-/
def check_d51fe30272d4_70 : Branch := ⟨.d, "在大会全体会议上临时要求发言的", "", "获得大会执行主席许可", ""⟩
theorem rule_d51fe30272d4_70 (e) :
    evaluate check_d51fe30272d4_70 e = .opposed ↔ Violated check_d51fe30272d4_70 e :=
  conflict_iff _ _
example : tests check_d51fe30272d4_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十二条（节选）　不符合受理条件的，应当及时告知当事人解决纠纷的其他途径。
分句条件义务
-/
def check_d7c2c61d3d90_22 : Branch := ⟨.d, "不符合受理条件的", "", "及时告知当事人解决纠纷的其他途径", ""⟩
theorem rule_d7c2c61d3d90_22 (e) :
    evaluate check_d7c2c61d3d90_22 e = .opposed ↔ Violated check_d7c2c61d3d90_22 e :=
  conflict_iff _ _
example : tests check_d7c2c61d3d90_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第三十一条（节选）　人民防空建（构）筑物灭失时，应当向人民防空主管部门办理注销备案登记。
分句条件义务
-/
def check_5bd3ef40f0e4_31 : Branch := ⟨.d, "人民防空建（构）筑物灭失时", "", "向人民防空主管部门办理注销备案登记", ""⟩
theorem rule_5bd3ef40f0e4_31 (e) :
    evaluate check_5bd3ef40f0e4_31 e = .opposed ↔ Violated check_5bd3ef40f0e4_31 e :=
  conflict_iff _ _
example : tests check_5bd3ef40f0e4_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十四条（节选）　各级人民政府及有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_f5a18c8da102_34 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_f5a18c8da102_34 (e) :
    evaluate check_f5a18c8da102_34 e = .opposed ↔ Violated check_f5a18c8da102_34 e :=
  conflict_iff _ _
example : tests check_f5a18c8da102_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十二条（节选）　已在线上收取规范化电子材料的，不得要求申请人重复提供纸质材料；
分句条件禁止
-/
def check_f5a18c8da102_42 : Branch := ⟨.b, "已在线上收取规范化电子材料的", "", "要求申请人重复提供纸质材料", ""⟩
theorem rule_f5a18c8da102_42 (e) :
    evaluate check_f5a18c8da102_42 e = .opposed ↔ Violated check_f5a18c8da102_42 e :=
  conflict_iff _ _
example : tests check_f5a18c8da102_42 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十二条（节选）　对采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_f5a18c8da102_62 : Branch := ⟨.b, "对采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_f5a18c8da102_62 (e) :
    evaluate check_f5a18c8da102_62 e = .opposed ↔ Violated check_f5a18c8da102_62 e :=
  conflict_iff _ _
example : tests check_f5a18c8da102_62 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第十三条（节选）　新建220千伏及以下架空电力线路确需跨越或穿越建筑物、构筑物的，电力企业应当按照国家有关技术规范采取安全措施，确保安全距离。
分句条件义务
-/
def check_9b38fdc929af_13 : Branch := ⟨.d, "新建220千伏及以下架空电力线路确需跨越或穿越建筑物、构筑物的", "电力企业", "按照国家有关技术规范采取安全措施，确保安全距离", ""⟩
theorem rule_9b38fdc929af_13 (e) :
    evaluate check_9b38fdc929af_13 e = .opposed ↔ Violated check_9b38fdc929af_13 e :=
  conflict_iff _ _
example : tests check_9b38fdc929af_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十一条（节选）　车辆或机械通过架空电力线路可能危及电力设施安全的，应当采取安全措施，并告知电力设施产权人或管理人；
条件下的两项义务
-/
def check_9b38fdc929af_21 : Branch := ⟨.dd, "车辆或机械通过架空电力线路可能危及电力设施安全的", "", "采取安全措施", "告知电力设施产权人或管理人"⟩
theorem rule_9b38fdc929af_21 (e) :
    evaluate check_9b38fdc929af_21 e = .opposed ↔ Violated check_9b38fdc929af_21 e :=
  conflict_iff _ _
example : tests check_9b38fdc929af_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第二十三条（节选）　出售人为个人的，应当出示本人居民身份证。
分句条件义务
-/
def check_9b38fdc929af_23 : Branch := ⟨.d, "出售人为个人的", "", "出示本人居民身份证", ""⟩
theorem rule_9b38fdc929af_23 (e) :
    evaluate check_9b38fdc929af_23 e = .opposed ↔ Violated check_9b38fdc929af_23 e :=
  conflict_iff _ _
example : tests check_9b38fdc929af_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第五十五条（节选）　造成用电人损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_9b38fdc929af_55 : Branch := ⟨.d, "造成用电人损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_9b38fdc929af_55 (e) :
    evaluate check_9b38fdc929af_55 e = .opposed ↔ Violated check_9b38fdc929af_55 e :=
  conflict_iff _ _
example : tests check_9b38fdc929af_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十四条（节选）　代理人代理信访事项时，应当提交授权委托书及本人有效身份证件，并在授权范围内依法行使代理权。
条件下的两项义务
-/
def check_1c2cf33144fc_24 : Branch := ⟨.dd, "代理人代理信访事项时", "", "提交授权委托书及本人有效身份证件", "在授权范围内依法行使代理权"⟩
theorem rule_1c2cf33144fc_24 (e) :
    evaluate check_1c2cf33144fc_24 e = .opposed ↔ Violated check_1c2cf33144fc_24 e :=
  conflict_iff _ _
example : tests check_1c2cf33144fc_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十四条（节选）　停车收费实行市场调节价的，应当依据生产经营成本和市场供求状况，按照价格法律法规规定自主制定收费标准。
分句条件义务
-/
def check_6771ebc2688f_24 : Branch := ⟨.d, "停车收费实行市场调节价的", "", "依据生产经营成本和市场供求状况，按照价格法律法规规定自主制定收费标准", ""⟩
theorem rule_6771ebc2688f_24 (e) :
    evaluate check_6771ebc2688f_24 e = .opposed ↔ Violated check_6771ebc2688f_24 e :=
  conflict_iff _ _
example : tests check_6771ebc2688f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十六条（节选）　建设停车场时，应当同步配建停车场信息管理系统，并接入智慧停车应用。
条件下的两项义务
-/
def check_6771ebc2688f_26 : Branch := ⟨.dd, "建设停车场时", "", "同步配建停车场信息管理系统", "接入智慧停车应用"⟩
theorem rule_6771ebc2688f_26 (e) :
    evaluate check_6771ebc2688f_26 e = .opposed ↔ Violated check_6771ebc2688f_26 e :=
  conflict_iff _ _
example : tests check_6771ebc2688f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第二十一条（节选）　经批准后，应当依照有关法律、法规的规定择地重建，并坚持先建设后拆除的原则。
条件下的两项义务
-/
def check_324ff434fc20_21 : Branch := ⟨.dd, "经批准后", "", "依照有关法律、法规的规定择地重建", "坚持先建设后拆除的原则"⟩
theorem rule_324ff434fc20_21 (e) :
    evaluate check_324ff434fc20_21 e = .opposed ↔ Violated check_324ff434fc20_21 e :=
  conflict_iff _ _
example : tests check_324ff434fc20_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十七条（节选）　新建、改建城市道路时，建设单位应当按照公共汽车客运专业规划，优先新建、改建影响公共汽车通行的路段和道路交叉口。
分句条件义务
-/
def check_e8bbcef12b25_17 : Branch := ⟨.d, "新建、改建城市道路时", "建设单位", "按照公共汽车客运专业规划，优先新建、改建影响公共汽车通行的路段和道路交叉口", ""⟩
theorem rule_e8bbcef12b25_17 (e) :
    evaluate check_e8bbcef12b25_17 e = .opposed ↔ Violated check_e8bbcef12b25_17 e :=
  conflict_iff _ _
example : tests check_e8bbcef12b25_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第三十条（节选）　不符合线路特许经营条件的，道路运输管理机构应当重新选择取得该线路经营权的经营企业。
分句条件义务
-/
def check_e8bbcef12b25_30 : Branch := ⟨.d, "不符合线路特许经营条件的", "道路运输管理机构", "重新选择取得该线路经营权的经营企业", ""⟩
theorem rule_e8bbcef12b25_30 (e) :
    evaluate check_e8bbcef12b25_30 e = .opposed ↔ Violated check_e8bbcef12b25_30 e :=
  conflict_iff _ _
example : tests check_e8bbcef12b25_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第四十五条（节选）　制止无效的，应当及时报告道路运输管理机构或者公安机关依法处理。
分句条件义务
-/
def check_e8bbcef12b25_45 : Branch := ⟨.d, "制止无效的", "", "及时报告道路运输管理机构或者公安机关依法处理", ""⟩
theorem rule_e8bbcef12b25_45 (e) :
    evaluate check_e8bbcef12b25_45 e = .opposed ↔ Violated check_e8bbcef12b25_45 e :=
  conflict_iff _ _
example : tests check_e8bbcef12b25_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十九条（节选）　任何单位和个人不得向公园排放烟尘、有毒有害气体及不符合排放标准的污水，不得破坏和擅自开采、利用公园保护范围内的水资源和矿产资源等自然资源。
两项禁止
-/
def check_52d3e02b61e6_19 : Branch := ⟨.bb, "", "任何单位和个人", "向公园排放烟尘、有毒有害气体及不符合排放标准的污水", "破坏和擅自开采、利用公园保护范围内的水资源和矿产资源等自然资源"⟩
theorem rule_52d3e02b61e6_19 (e) :
    evaluate check_52d3e02b61e6_19 e = .opposed ↔ Violated check_52d3e02b61e6_19 e :=
  conflict_iff _ _
example : tests check_52d3e02b61e6_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第三十九条（节选）　辅警违反有关法律、法规、公安机关工作规定和纪律要求的，公安机关应当给予相应处理；
分句条件义务
-/
def check_bbf1aaed97cc_39 : Branch := ⟨.d, "辅警违反有关法律、法规、公安机关工作规定和纪律要求的", "公安机关", "给予相应处理", ""⟩
theorem rule_bbf1aaed97cc_39 (e) :
    evaluate check_bbf1aaed97cc_39 e = .opposed ↔ Violated check_bbf1aaed97cc_39 e :=
  conflict_iff _ _
example : tests check_bbf1aaed97cc_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第六十一条（节选）　发现涉嫌非法集资、诈骗、遗弃、虐待等违法犯罪行为的，应当及时处置或者移送有关机关处理。
分句条件义务
-/
def check_d1e863f783fb_61 : Branch := ⟨.d, "发现涉嫌非法集资、诈骗、遗弃、虐待等违法犯罪行为的", "", "及时处置或者移送有关机关处理", ""⟩
theorem rule_d1e863f783fb_61 (e) :
    evaluate check_d1e863f783fb_61 e = .opposed ↔ Violated check_d1e863f783fb_61 e :=
  conflict_iff _ _
example : tests check_d1e863f783fb_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第二十一条（节选）　给农业机械使用者造成农业生产损失或者其他损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_546193f402a3_21 : Branch := ⟨.d, "给农业机械使用者造成农业生产损失或者其他损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_546193f402a3_21 (e) :
    evaluate check_546193f402a3_21 e = .opposed ↔ Violated check_546193f402a3_21 e :=
  conflict_iff _ _
example : tests check_546193f402a3_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第二十二条（节选）　发现公路坍塌或者有坑槽、隆起等影响安全通行情形的，应当及时设置警示标志并组织修复。
分句条件义务
-/
def check_ad3359e67892_22 : Branch := ⟨.d, "发现公路坍塌或者有坑槽、隆起等影响安全通行情形的", "", "及时设置警示标志并组织修复", ""⟩
theorem rule_ad3359e67892_22 (e) :
    evaluate check_ad3359e67892_22 e = .opposed ↔ Violated check_ad3359e67892_22 e :=
  conflict_iff _ _
example : tests check_ad3359e67892_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第二十七条（节选）　涉及乡道、村道的，应当及时通知乡（镇）人民政府、街道办事处。
分句条件义务
-/
def check_ad3359e67892_27 : Branch := ⟨.d, "涉及乡道、村道的", "", "及时通知乡（镇）人民政府、街道办事处", ""⟩
theorem rule_ad3359e67892_27 (e) :
    evaluate check_ad3359e67892_27 e = .opposed ↔ Violated check_ad3359e67892_27 e :=
  conflict_iff _ _
example : tests check_ad3359e67892_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十七条（节选）　需要吊销许可证的，应当提请核发许可证的人力资源社会保障主管部门处理。
分句条件义务
-/
def check_4a656ddb1a62_17 : Branch := ⟨.d, "需要吊销许可证的", "", "提请核发许可证的人力资源社会保障主管部门处理", ""⟩
theorem rule_4a656ddb1a62_17 (e) :
    evaluate check_4a656ddb1a62_17 e = .opposed ↔ Violated check_4a656ddb1a62_17 e :=
  conflict_iff _ _
example : tests check_4a656ddb1a62_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第十五条（节选）　确有需要使用两个或者两个以上名称的，应当经卫生健康主管部门核准，并确定第一名称。
条件下的两项义务
-/
def check_7f757487f8e1_15 : Branch := ⟨.dd, "确有需要使用两个或者两个以上名称的", "", "经卫生健康主管部门核准", "确定第一名称"⟩
theorem rule_7f757487f8e1_15 (e) :
    evaluate check_7f757487f8e1_15 e = .opposed ↔ Violated check_7f757487f8e1_15 e :=
  conflict_iff _ _
example : tests check_7f757487f8e1_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第三十条（节选）　《医疗机构执业许可证》遗失的，应当及时申明，并向原许可机关申请补发。
条件下的两项义务
-/
def check_7f757487f8e1_30 : Branch := ⟨.dd, "《医疗机构执业许可证》遗失的", "", "及时申明", "向原许可机关申请补发"⟩
theorem rule_7f757487f8e1_30 (e) :
    evaluate check_7f757487f8e1_30 e = .opposed ↔ Violated check_7f757487f8e1_30 e :=
  conflict_iff _ _
example : tests check_7f757487f8e1_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第三十八条（节选）　医疗机构不得安排卫生技术人员超执业范围从事医疗卫生技术工作，不得使用非卫生技术人员从事医疗卫生技术工作。
两项禁止
-/
def check_7f757487f8e1_38 : Branch := ⟨.bb, "", "医疗机构", "安排卫生技术人员超执业范围从事医疗卫生技术工作", "使用非卫生技术人员从事医疗卫生技术工作"⟩
theorem rule_7f757487f8e1_38 (e) :
    evaluate check_7f757487f8e1_38 e = .opposed ↔ Violated check_7f757487f8e1_38 e :=
  conflict_iff _ _
example : tests check_7f757487f8e1_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第十四条（节选）　因公致残或者牺牲的，所在单位应当给予优待和抚恤。
分句条件义务
-/
def check_3a84a58ef79c_14 : Branch := ⟨.d, "因公致残或者牺牲的", "所在单位", "给予优待和抚恤", ""⟩
theorem rule_3a84a58ef79c_14 (e) :
    evaluate check_3a84a58ef79c_14 e = .opposed ↔ Violated check_3a84a58ef79c_14 e :=
  conflict_iff _ _
example : tests check_3a84a58ef79c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第十七条（节选）　未获批准的，应当立即解除。
分句条件义务
-/
def check_1e0c451093a7_17 : Branch := ⟨.d, "未获批准的", "", "立即解除", ""⟩
theorem rule_1e0c451093a7_17 (e) :
    evaluate check_1e0c451093a7_17 e = .opposed ↔ Violated check_1e0c451093a7_17 e :=
  conflict_iff _ _
example : tests check_1e0c451093a7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第七条（节选）　向公安机关等其他国家机关、村（居）民委员会等组织举报的，相关国家机关、组织应当立即移送国家安全机关处理。
分句条件义务
-/
def check_60242b3cbdaf_7 : Branch := ⟨.d, "向公安机关等其他国家机关、村（居）民委员会等组织举报的", "相关国家机关、组织", "立即移送国家安全机关处理", ""⟩
theorem rule_60242b3cbdaf_7 (e) :
    evaluate check_60242b3cbdaf_7 e = .opposed ↔ Violated check_60242b3cbdaf_7 e :=
  conflict_iff _ _
example : tests check_60242b3cbdaf_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十三条（节选）　涉及其他备案审查机关的，应当由各制定机关分别向相关备案审查机关报送备案。
分句条件义务
-/
def check_db50c4654fe3_13 : Branch := ⟨.d, "涉及其他备案审查机关的", "", "由各制定机关分别向相关备案审查机关报送备案", ""⟩
theorem rule_db50c4654fe3_13 (e) :
    evaluate check_db50c4654fe3_13 e = .opposed ↔ Violated check_db50c4654fe3_13 e :=
  conflict_iff _ _
example : tests check_db50c4654fe3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第十条（节选）　区县（自治县）人民政府认为符合公共利益的，应当合理确定房屋征收项目和征收范围，并予以公布。
条件下的两项义务
-/
def check_5ece454ddfa6_10 : Branch := ⟨.dd, "区县（自治县）人民政府认为符合公共利益的", "", "合理确定房屋征收项目和征收范围", "予以公布"⟩
theorem rule_5ece454ddfa6_10 (e) :
    evaluate check_5ece454ddfa6_10 e = .opposed ↔ Violated check_5ece454ddfa6_10 e :=
  conflict_iff _ _
example : tests check_5ece454ddfa6_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十六条（节选）　被征收人选择房屋产权调换的，区县（自治县）人民政府应当提供用于产权调换的房屋，并与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价。
条件下的两项义务
-/
def check_5ece454ddfa6_36 : Branch := ⟨.dd, "被征收人选择房屋产权调换的", "区县（自治县）人民政府", "提供用于产权调换的房屋", "与被征收人计算、结清被征收房屋价值与用于产权调换房屋价值的差价"⟩
theorem rule_5ece454ddfa6_36 (e) :
    evaluate check_5ece454ddfa6_36 e = .opposed ↔ Violated check_5ece454ddfa6_36 e :=
  conflict_iff _ _
example : tests check_5ece454ddfa6_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十八条（节选）　征收直管公房和自管公房的，区县（自治县）房屋征收部门应当与产权单位签订补偿协议，并告知公房承租人。
条件下的两项义务
-/
def check_5ece454ddfa6_38 : Branch := ⟨.dd, "征收直管公房和自管公房的", "区县（自治县）房屋征收部门", "与产权单位签订补偿协议", "告知公房承租人"⟩
theorem rule_5ece454ddfa6_38 (e) :
    evaluate check_5ece454ddfa6_38 e = .opposed ↔ Violated check_5ece454ddfa6_38 e :=
  conflict_iff _ _
example : tests check_5ece454ddfa6_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十三条（节选）　征收补偿协议订立后，区县（自治县）房屋征收部门应当按照协议约定及时履行补偿义务；
分句条件义务
-/
def check_5ece454ddfa6_43 : Branch := ⟨.d, "征收补偿协议订立后", "区县（自治县）房屋征收部门", "按照协议约定及时履行补偿义务", ""⟩
theorem rule_5ece454ddfa6_43 (e) :
    evaluate check_5ece454ddfa6_43 e = .opposed ↔ Violated check_5ece454ddfa6_43 e :=
  conflict_iff _ _
example : tests check_5ece454ddfa6_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第三十六条（节选）　用人单位不得在预备役人员训练期间和国防勤务人员执行勤务期间降低待遇，不得以执行预备役任务和国防勤务为由与预备役人员和国防勤务人员解除劳动关系。
两项禁止
-/
def check_b2f111a027c4_36 : Branch := ⟨.bb, "", "用人单位", "在预备役人员训练期间和国防勤务人员执行勤务期间降低待遇", "以执行预备役任务和国防勤务为由与预备役人员和国防勤务人员解除劳动关系"⟩
theorem rule_b2f111a027c4_36 (e) :
    evaluate check_b2f111a027c4_36 e = .opposed ↔ Violated check_b2f111a027c4_36 e :=
  conflict_iff _ _
example : tests check_b2f111a027c4_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第二十三条（节选）　登记申请符合条件的，登记机构应当予以登记，并将登记事项记载于不动产登记簿。
条件下的两项义务
-/
def check_093e81c0475a_23 : Branch := ⟨.dd, "登记申请符合条件的", "登记机构", "予以登记", "将登记事项记载于不动产登记簿"⟩
theorem rule_093e81c0475a_23 (e) :
    evaluate check_093e81c0475a_23 e = .opposed ↔ Violated check_093e81c0475a_23 e :=
  conflict_iff _ _
example : tests check_093e81c0475a_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十条（节选）　申请注销异议登记的，权利人应当提交人民法院、仲裁委员会、行政机关生效法律文书及相关证明材料；
分句条件义务
-/
def check_093e81c0475a_90 : Branch := ⟨.d, "申请注销异议登记的", "权利人", "提交人民法院、仲裁委员会、行政机关生效法律文书及相关证明材料", ""⟩
theorem rule_093e81c0475a_90 (e) :
    evaluate check_093e81c0475a_90 e = .opposed ↔ Violated check_093e81c0475a_90 e :=
  conflict_iff _ _
example : tests check_093e81c0475a_90 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十二条（节选）　确实无法收回或者当事人拒不交回的，登记机构应当在不动产登记簿上注明，并公告作废。
条件下的两项义务
-/
def check_093e81c0475a_92 : Branch := ⟨.dd, "确实无法收回或者当事人拒不交回的", "登记机构", "在不动产登记簿上注明", "公告作废"⟩
theorem rule_093e81c0475a_92 (e) :
    evaluate check_093e81c0475a_92 e = .opposed ↔ Violated check_093e81c0475a_92 e :=
  conflict_iff _ _
example : tests check_093e81c0475a_92 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十三条（节选）　确需占用耕地的，应当依法落实补充耕地责任，补充与所占用耕地数量相等、质量相当的耕地。
分句条件义务
-/
def check_22e4e7aa1373_23 : Branch := ⟨.d, "确需占用耕地的", "", "依法落实补充耕地责任，补充与所占用耕地数量相等、质量相当的耕地", ""⟩
theorem rule_22e4e7aa1373_23 (e) :
    evaluate check_22e4e7aa1373_23 e = .opposed ↔ Violated check_22e4e7aa1373_23 e :=
  conflict_iff _ _
example : tests check_22e4e7aa1373_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十九条（节选）　适宜开发为农用地的，应当优先开发成农用地。
分句条件义务
-/
def check_22e4e7aa1373_29 : Branch := ⟨.d, "适宜开发为农用地的", "", "优先开发成农用地", ""⟩
theorem rule_22e4e7aa1373_29 (e) :
    evaluate check_22e4e7aa1373_29 e = .opposed ↔ Violated check_22e4e7aa1373_29 e :=
  conflict_iff _ _
example : tests check_22e4e7aa1373_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十二条（节选）　没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请，依法经农村村民集体讨论通过后在本集体范围内公示七日。
分句条件义务
-/
def check_22e4e7aa1373_62 : Branch := ⟨.d, "没有设立农村集体经济组织的", "", "向所在的村民小组或者村民委员会提出申请，依法经农村村民集体讨论通过后在本集体范围内公示七日", ""⟩
theorem rule_22e4e7aa1373_62 (e) :
    evaluate check_22e4e7aa1373_62 e = .opposed ↔ Violated check_22e4e7aa1373_62 e :=
  conflict_iff _ _
example : tests check_22e4e7aa1373_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十四条（节选）　属于建新拆旧的，应当自行拆除原地上建筑物。
分句条件义务
-/
def check_22e4e7aa1373_64 : Branch := ⟨.d, "属于建新拆旧的", "", "自行拆除原地上建筑物", ""⟩
theorem rule_22e4e7aa1373_64 (e) :
    evaluate check_22e4e7aa1373_64 e = .opposed ↔ Violated check_22e4e7aa1373_64 e :=
  conflict_iff _ _
example : tests check_22e4e7aa1373_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十六条（节选）　由市人民政府提案的，起草单位应当在下一年度立法计划编制前完成起草，并按程序报送市人民政府立法工作部门；
条件下的两项义务
-/
def check_6e1533977beb_16 : Branch := ⟨.dd, "由市人民政府提案的", "起草单位", "在下一年度立法计划编制前完成起草", "按程序报送市人民政府立法工作部门"⟩
theorem rule_6e1533977beb_16 (e) :
    evaluate check_6e1533977beb_16 e = .opposed ↔ Violated check_6e1533977beb_16 e :=
  conflict_iff _ _
example : tests check_6e1533977beb_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十二条（节选）　涉及其他事项的，应当征求有关机关、组织和社会公众的意见。
分句条件义务
-/
def check_6e1533977beb_22 : Branch := ⟨.d, "涉及其他事项的", "", "征求有关机关、组织和社会公众的意见", ""⟩
theorem rule_6e1533977beb_22 (e) :
    evaluate check_6e1533977beb_22 e = .opposed ↔ Violated check_6e1533977beb_22 e :=
  conflict_iff _ _
example : tests check_6e1533977beb_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十六条（节选）　市人民代表大会专门委员会审议法规案时，应当召开全体会议；
分句条件义务
-/
def check_6e1533977beb_46 : Branch := ⟨.d, "市人民代表大会专门委员会审议法规案时", "", "召开全体会议", ""⟩
theorem rule_6e1533977beb_46 (e) :
    evaluate check_6e1533977beb_46 e = .opposed ↔ Violated check_6e1533977beb_46 e :=
  conflict_iff _ _
example : tests check_6e1533977beb_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十条（节选）　地方金融管理部门在收到地方金融组织的报告后，应当立即开展风险研判、评估，并按照规定向本级人民政府和上级有关部门报告。
条件下的两项义务
-/
def check_c676c9272f7e_30 : Branch := ⟨.dd, "地方金融管理部门在收到地方金融组织的报告后", "", "立即开展风险研判、评估", "按照规定向本级人民政府和上级有关部门报告"⟩
theorem rule_c676c9272f7e_30 (e) :
    evaluate check_c676c9272f7e_30 e = .opposed ↔ Violated check_c676c9272f7e_30 e :=
  conflict_iff _ _
example : tests check_c676c9272f7e_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第三十八条（节选）　无法归还或者造成损失的，应当依法给予相应的补偿。
分句条件义务
-/
def check_f7dc296989df_38 : Branch := ⟨.d, "无法归还或者造成损失的", "", "依法给予相应的补偿", ""⟩
theorem rule_f7dc296989df_38 (e) :
    evaluate check_f7dc296989df_38 e = .opposed ↔ Violated check_f7dc296989df_38 e :=
  conflict_iff _ _
example : tests check_f7dc296989df_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十七条（节选）　实行集中受理的，应当公布集中受理时间。
分句条件义务
-/
def check_5d91112b9b8a_17 : Branch := ⟨.d, "实行集中受理的", "", "公布集中受理时间", ""⟩
theorem rule_5d91112b9b8a_17 (e) :
    evaluate check_5d91112b9b8a_17 e = .opposed ↔ Violated check_5d91112b9b8a_17 e :=
  conflict_iff _ _
example : tests check_5d91112b9b8a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第二十二条（节选）　发放最低生活保障金时，不得直接抵扣贷款、欠款等款项，不得代替其他救助款项。
条件下的两项禁止
-/
def check_5d91112b9b8a_22 : Branch := ⟨.bb, "发放最低生活保障金时", "", "直接抵扣贷款、欠款等款项", "代替其他救助款项"⟩
theorem rule_5d91112b9b8a_22 (e) :
    evaluate check_5d91112b9b8a_22 e = .opposed ↔ Violated check_5d91112b9b8a_22 e :=
  conflict_iff _ _
example : tests check_5d91112b9b8a_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十五条（节选）　确需修改的，应当按照有关法律、法规规定进行。
分句条件义务
-/
def check_be7bfb6ca5d0_25 : Branch := ⟨.d, "确需修改的", "", "按照有关法律、法规规定进行", ""⟩
theorem rule_be7bfb6ca5d0_25 (e) :
    evaluate check_be7bfb6ca5d0_25 e = .opposed ↔ Violated check_be7bfb6ca5d0_25 e :=
  conflict_iff _ _
example : tests check_be7bfb6ca5d0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十二条（节选）　建设单位应当按照审定的设计方案进行建设，不得修改设计方案中的强制性内容。
义务与禁止
-/
def check_be7bfb6ca5d0_52 : Branch := ⟨.db, "", "建设单位", "按照审定的设计方案进行建设", "修改设计方案中的强制性内容"⟩
theorem rule_be7bfb6ca5d0_52 (e) :
    evaluate check_be7bfb6ca5d0_52 e = .opposed ↔ Violated check_be7bfb6ca5d0_52 e :=
  conflict_iff _ _
example : tests check_be7bfb6ca5d0_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第二十一条（节选）　新建、改建、扩建的建筑物对供水水压要求超过规定水压标准的，建设单位应当配套建设二次供水设施，并与主体工程同时设计、同时施工、同时投入使用。
条件下的两项义务
-/
def check_53c41b5a7915_21 : Branch := ⟨.dd, "新建、改建、扩建的建筑物对供水水压要求超过规定水压标准的", "建设单位", "配套建设二次供水设施", "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_53c41b5a7915_21 (e) :
    evaluate check_53c41b5a7915_21 e = .opposed ↔ Violated check_53c41b5a7915_21 e :=
  conflict_iff _ _
example : tests check_53c41b5a7915_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十二条（节选）　房地产开发企业分立、合并、终止的，应当在办理变更手续后三十日内，向原资质审批部门重新申请核定资质等级或者办理资质证书注销手续。
分句条件义务
-/
def check_3f74a22250d8_12 : Branch := ⟨.d, "房地产开发企业分立、合并、终止的", "", "在办理变更手续后三十日内，向原资质审批部门重新申请核定资质等级或者办理资质证书注销手续", ""⟩
theorem rule_3f74a22250d8_12 (e) :
    evaluate check_3f74a22250d8_12 e = .opposed ↔ Violated check_3f74a22250d8_12 e :=
  conflict_iff _ _
example : tests check_3f74a22250d8_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十条（节选）　需要占用、挖掘城市道路的，管线建设单位应当依法办理城市道路占用、挖掘许可手续；
分句条件义务
-/
def check_7b5d1b11c9b6_20 : Branch := ⟨.d, "需要占用、挖掘城市道路的", "管线建设单位", "依法办理城市道路占用、挖掘许可手续", ""⟩
theorem rule_7b5d1b11c9b6_20 (e) :
    evaluate check_7b5d1b11c9b6_20 e = .opposed ↔ Violated check_7b5d1b11c9b6_20 e :=
  conflict_iff _ _
example : tests check_7b5d1b11c9b6_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第二十七条（节选）　在既有管线区域内进行作业时，勘察、施工等作业单位或者个人应当在作业前将作业信息告知相关管线权属、管理单位，并制定管线保护方案。
条件下的两项义务
-/
def check_7b5d1b11c9b6_27 : Branch := ⟨.dd, "在既有管线区域内进行作业时", "勘察、施工等作业单位或者个人", "在作业前将作业信息告知相关管线权属、管理单位", "制定管线保护方案"⟩
theorem rule_7b5d1b11c9b6_27 (e) :
    evaluate check_7b5d1b11c9b6_27 e = .opposed ↔ Violated check_7b5d1b11c9b6_27 e :=
  conflict_iff _ _
example : tests check_7b5d1b11c9b6_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十四条（节选）　公民、法人和其他组织查阅、利用管线数据和档案资料的，应当遵守国家有关保密规定，并依法办理相关手续。
条件下的两项义务
-/
def check_7b5d1b11c9b6_44 : Branch := ⟨.dd, "公民、法人和其他组织查阅、利用管线数据和档案资料的", "", "遵守国家有关保密规定", "依法办理相关手续"⟩
theorem rule_7b5d1b11c9b6_44 (e) :
    evaluate check_7b5d1b11c9b6_44 e = .opposed ↔ Violated check_7b5d1b11c9b6_44 e :=
  conflict_iff _ _
example : tests check_7b5d1b11c9b6_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第三十五条（节选）　发现承租房屋有安全隐患的，应当及时告知并配合出租人予以消除；
分句条件义务
-/
def check_5ac1555f3637_35 : Branch := ⟨.d, "发现承租房屋有安全隐患的", "", "及时告知并配合出租人予以消除", ""⟩
theorem rule_5ac1555f3637_35 (e) :
    evaluate check_5ac1555f3637_35 e = .opposed ↔ Violated check_5ac1555f3637_35 e :=
  conflict_iff _ _
example : tests check_5ac1555f3637_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十三条（节选）　改正后，应当及时解除限制措施。
分句条件义务
-/
def check_5ac1555f3637_53 : Branch := ⟨.d, "改正后", "", "及时解除限制措施", ""⟩
theorem rule_5ac1555f3637_53 (e) :
    evaluate check_5ac1555f3637_53 e = .opposed ↔ Violated check_5ac1555f3637_53 e :=
  conflict_iff _ _
example : tests check_5ac1555f3637_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十六条（节选）　基层法律服务工作者接受委托办理基层法律服务业务的，应当在受委托的权限内忠实履行职责，维护委托人的合法权益。
分句条件义务
-/
def check_6ddbca4bca15_16 : Branch := ⟨.d, "基层法律服务工作者接受委托办理基层法律服务业务的", "", "在受委托的权限内忠实履行职责，维护委托人的合法权益", ""⟩
theorem rule_6ddbca4bca15_16 (e) :
    evaluate check_6ddbca4bca15_16 e = .opposed ↔ Violated check_6ddbca4bca15_16 e :=
  conflict_iff _ _
example : tests check_6ddbca4bca15_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十七条（节选）　机动车、非道路移动机械排放检验机构不得擅自终止检验活动，不得经营或者参与经营机动车、非道路移动机械维修业务。
两项禁止
-/
def check_01c5111672d9_37 : Branch := ⟨.bb, "", "机动车、非道路移动机械排放检验机构", "擅自终止检验活动", "经营或者参与经营机动车、非道路移动机械维修业务"⟩
theorem rule_01c5111672d9_37 (e) :
    evaluate check_01c5111672d9_37 e = .opposed ↔ Violated check_01c5111672d9_37 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_01c5111672d9_40 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_01c5111672d9_40 (e) :
    evaluate check_01c5111672d9_40 e = .opposed ↔ Violated check_01c5111672d9_40 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十六条（节选）　在本市使用非道路移动机械的，应当向生态环境主管部门申请编码，并报送非道路移动机械种类、数量、作业时段、排放标准等信息。
条件下的两项义务
-/
def check_01c5111672d9_46 : Branch := ⟨.dd, "在本市使用非道路移动机械的", "", "向生态环境主管部门申请编码", "报送非道路移动机械种类、数量、作业时段、排放标准等信息"⟩
theorem rule_01c5111672d9_46 (e) :
    evaluate check_01c5111672d9_46 e = .opposed ↔ Violated check_01c5111672d9_46 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十四条（节选）　当日不能清运完毕的，应当设置硬质围挡进行遮盖或者覆盖。
分句条件义务
-/
def check_01c5111672d9_54 : Branch := ⟨.d, "当日不能清运完毕的", "", "设置硬质围挡进行遮盖或者覆盖", ""⟩
theorem rule_01c5111672d9_54 (e) :
    evaluate check_01c5111672d9_54 e = .opposed ↔ Violated check_01c5111672d9_54 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十八条（节选）　超过三个月仍未开工或者恢复建设的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_01c5111672d9_58 : Branch := ⟨.d, "超过三个月仍未开工或者恢复建设的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_01c5111672d9_58 (e) :
    evaluate check_01c5111672d9_58 e = .opposed ↔ Violated check_01c5111672d9_58 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第六十条（节选）　对临时建设的，应当在其许可到期时自行关闭。
分句条件义务
-/
def check_01c5111672d9_60 : Branch := ⟨.d, "对临时建设的", "", "在其许可到期时自行关闭", ""⟩
theorem rule_01c5111672d9_60 (e) :
    evaluate check_01c5111672d9_60 e = .opposed ↔ Violated check_01c5111672d9_60 e :=
  conflict_iff _ _
example : tests check_01c5111672d9_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十三条（节选）　行政执法机关之间存在行政执法争议的，应当协商解决；
分句条件义务
-/
def check_e4b13ef22c8d_13 : Branch := ⟨.d, "行政执法机关之间存在行政执法争议的", "", "协商解决", ""⟩
theorem rule_e4b13ef22c8d_13 (e) :
    evaluate check_e4b13ef22c8d_13 e = .opposed ↔ Violated check_e4b13ef22c8d_13 e :=
  conflict_iff _ _
example : tests check_e4b13ef22c8d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十九条（节选）　已经建成的，应当按照有关规定进行整合。
分句条件义务
-/
def check_e4b13ef22c8d_19 : Branch := ⟨.d, "已经建成的", "", "按照有关规定进行整合", ""⟩
theorem rule_e4b13ef22c8d_19 (e) :
    evaluate check_e4b13ef22c8d_19 e = .opposed ↔ Violated check_e4b13ef22c8d_19 e :=
  conflict_iff _ _
example : tests check_e4b13ef22c8d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十四条（节选）　天然气经营企业名称、注册登记地址、法定代表人变更的，应当向天然气管理部门申请变更天然气经营许可证，许可证编号及有效期限不变。
分句条件义务
-/
def check_bb459f0b56b4_24 : Branch := ⟨.d, "天然气经营企业名称、注册登记地址、法定代表人变更的", "", "向天然气管理部门申请变更天然气经营许可证，许可证编号及有效期限不变", ""⟩
theorem rule_bb459f0b56b4_24 (e) :
    evaluate check_bb459f0b56b4_24 e = .opposed ↔ Violated check_bb459f0b56b4_24 e :=
  conflict_iff _ _
example : tests check_bb459f0b56b4_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第二十七条（节选）　天然气经营企业应当按照特许经营协议要求提供连续服务，不得擅自暂停、终止经营；
义务与禁止
-/
def check_bb459f0b56b4_27 : Branch := ⟨.db, "", "天然气经营企业", "按照特许经营协议要求提供连续服务", "擅自暂停、终止经营"⟩
theorem rule_bb459f0b56b4_27 (e) :
    evaluate check_bb459f0b56b4_27 e = .opposed ↔ Violated check_bb459f0b56b4_27 e :=
  conflict_iff _ _
example : tests check_bb459f0b56b4_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第四十七条（节选）　因施工作业不当造成天然气设施损坏的，建设单位应当组织施工单位协助天然气经营企业进行抢修；
分句条件义务
-/
def check_bb459f0b56b4_47 : Branch := ⟨.d, "因施工作业不当造成天然气设施损坏的", "建设单位", "组织施工单位协助天然气经营企业进行抢修", ""⟩
theorem rule_bb459f0b56b4_47 (e) :
    evaluate check_bb459f0b56b4_47 e = .opposed ↔ Violated check_bb459f0b56b4_47 e :=
  conflict_iff _ _
example : tests check_bb459f0b56b4_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第十五条（节选）　不具备安全生产条件的，不得从事生产经营活动。
分句条件禁止
-/
def check_a76a38920ba6_15 : Branch := ⟨.b, "不具备安全生产条件的", "", "从事生产经营活动", ""⟩
theorem rule_a76a38920ba6_15 (e) :
    evaluate check_a76a38920ba6_15 e = .opposed ↔ Violated check_a76a38920ba6_15 e :=
  conflict_iff _ _
example : tests check_a76a38920ba6_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第十八条（节选）　从业人员一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_a76a38920ba6_18 : Branch := ⟨.d, "从业人员一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_a76a38920ba6_18 (e) :
    evaluate check_a76a38920ba6_18 e = .opposed ↔ Violated check_a76a38920ba6_18 e :=
  conflict_iff _ _
example : tests check_a76a38920ba6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第二十七条（节选）　需要设置临时性建（构）筑物、设施设备的，应当对其安全性进行检测、检验，保障建（构）筑物以及设施设备的安全。
分句条件义务
-/
def check_a76a38920ba6_27 : Branch := ⟨.d, "需要设置临时性建（构）筑物、设施设备的", "", "对其安全性进行检测、检验，保障建（构）筑物以及设施设备的安全", ""⟩
theorem rule_a76a38920ba6_27 (e) :
    evaluate check_a76a38920ba6_27 e = .opposed ↔ Violated check_a76a38920ba6_27 e :=
  conflict_iff _ _
example : tests check_a76a38920ba6_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第二十八条（节选）　生产经营单位不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，不得篡改、隐瞒、销毁其相关数据、信息。
两项禁止
-/
def check_a76a38920ba6_28 : Branch := ⟨.bb, "", "生产经营单位", "关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施", "篡改、隐瞒、销毁其相关数据、信息"⟩
theorem rule_a76a38920ba6_28 (e) :
    evaluate check_a76a38920ba6_28 e = .opposed ↔ Violated check_a76a38920ba6_28 e :=
  conflict_iff _ _
example : tests check_a76a38920ba6_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第二十四条（节选）　若其在选举日前返回的，应当予以补办登记手续。
分句条件义务
-/
def check_2a1150c521ab_24 : Branch := ⟨.d, "若其在选举日前返回的", "", "予以补办登记手续", ""⟩
theorem rule_2a1150c521ab_24 (e) :
    evaluate check_2a1150c521ab_24 e = .opposed ↔ Violated check_2a1150c521ab_24 e :=
  conflict_iff _ _
example : tests check_2a1150c521ab_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十九条（节选）　建设项目对资质条件有要求的，应当具备相应的资质条件。
分句条件义务
-/
def check_e7d876fb22de_19 : Branch := ⟨.d, "建设项目对资质条件有要求的", "", "具备相应的资质条件", ""⟩
theorem rule_e7d876fb22de_19 (e) :
    evaluate check_e7d876fb22de_19 e = .opposed ↔ Violated check_e7d876fb22de_19 e :=
  conflict_iff _ _
example : tests check_e7d876fb22de_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四条（节选）　发现当事人面临人身安全威胁的，应当立即向公安机关报案。
分句条件义务
-/
def check_dc0456dfb0b0_4 : Branch := ⟨.d, "发现当事人面临人身安全威胁的", "", "立即向公安机关报案", ""⟩
theorem rule_dc0456dfb0b0_4 (e) :
    evaluate check_dc0456dfb0b0_4 e = .opposed ↔ Violated check_dc0456dfb0b0_4 e :=
  conflict_iff _ _
example : tests check_dc0456dfb0b0_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第十九条（节选）　家庭暴力受害人要求查处家庭暴力行为的，有关单位应当依法处理，不得推诿。
条件下的义务与禁止
-/
def check_dc0456dfb0b0_19 : Branch := ⟨.db, "家庭暴力受害人要求查处家庭暴力行为的", "有关单位", "依法处理", "推诿"⟩
theorem rule_dc0456dfb0b0_19 (e) :
    evaluate check_dc0456dfb0b0_19 e = .opposed ↔ Violated check_dc0456dfb0b0_19 e :=
  conflict_iff _ _
example : tests check_dc0456dfb0b0_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十三条（节选）　人民法院受理申请后，应当在七十二小时内及时作出人身安全保护令或者驳回申请；
分句条件义务
-/
def check_dc0456dfb0b0_33 : Branch := ⟨.d, "人民法院受理申请后", "", "在七十二小时内及时作出人身安全保护令或者驳回申请", ""⟩
theorem rule_dc0456dfb0b0_33 (e) :
    evaluate check_dc0456dfb0b0_33 e = .opposed ↔ Violated check_dc0456dfb0b0_33 e :=
  conflict_iff _ _
example : tests check_dc0456dfb0b0_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第三十五条（节选）　人民法院作出人身安全保护令后，应当在二十四小时内送达申请人、被申请人，同时送达相关公安派出所、村（居）民委员会。
分句条件义务
-/
def check_dc0456dfb0b0_35 : Branch := ⟨.d, "人民法院作出人身安全保护令后", "", "在二十四小时内送达申请人、被申请人，同时送达相关公安派出所、村（居）民委员会", ""⟩
theorem rule_dc0456dfb0b0_35 (e) :
    evaluate check_dc0456dfb0b0_35 e = .opposed ↔ Violated check_dc0456dfb0b0_35 e :=
  conflict_iff _ _
example : tests check_dc0456dfb0b0_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第十三条（节选）　需要在下一年度进行报告的，应当于每年十一月底前向人大常委会提出监督议题的建议。
分句条件义务
-/
def check_5da8a2c44507_13 : Branch := ⟨.d, "需要在下一年度进行报告的", "", "于每年十一月底前向人大常委会提出监督议题的建议", ""⟩
theorem rule_5da8a2c44507_13 (e) :
    evaluate check_5da8a2c44507_13 e = .opposed ↔ Violated check_5da8a2c44507_13 e :=
  conflict_iff _ _
example : tests check_5da8a2c44507_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十条（节选）　不宜修改的，应当说明理由。
分句条件义务
-/
def check_5da8a2c44507_20 : Branch := ⟨.d, "不宜修改的", "", "说明理由", ""⟩
theorem rule_5da8a2c44507_20 (e) :
    evaluate check_5da8a2c44507_20 e = .opposed ↔ Violated check_5da8a2c44507_20 e :=
  conflict_iff _ _
example : tests check_5da8a2c44507_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十一条（节选）　质询案以口头方式答复的，受质询机关的主要负责人应当在人大常委会会议或者人大有关专门委员会会议上答复；
分句条件义务
-/
def check_5da8a2c44507_51 : Branch := ⟨.d, "质询案以口头方式答复的", "受质询机关的主要负责人", "在人大常委会会议或者人大有关专门委员会会议上答复", ""⟩
theorem rule_5da8a2c44507_51 (e) :
    evaluate check_5da8a2c44507_51 e = .opposed ↔ Violated check_5da8a2c44507_51 e :=
  conflict_iff _ _
example : tests check_5da8a2c44507_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十八条（节选）　未经特定问题调查委员会主任委员同意，不得擅自与被调查对象联系。
分句条件禁止
-/
def check_5da8a2c44507_58 : Branch := ⟨.b, "未经特定问题调查委员会主任委员同意", "", "擅自与被调查对象联系", ""⟩
theorem rule_5da8a2c44507_58 (e) :
    evaluate check_5da8a2c44507_58 e = .opposed ↔ Violated check_5da8a2c44507_58 e :=
  conflict_iff _ _
example : tests check_5da8a2c44507_58 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第八十四条（节选）　通过公报、其他公开发行的刊物和网站公布的，应当公布全文内容；
分句条件义务
-/
def check_5da8a2c44507_84 : Branch := ⟨.d, "通过公报、其他公开发行的刊物和网站公布的", "", "公布全文内容", ""⟩
theorem rule_5da8a2c44507_84 (e) :
    evaluate check_5da8a2c44507_84 e = .opposed ↔ Violated check_5da8a2c44507_84 e :=
  conflict_iff _ _
example : tests check_5da8a2c44507_84 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十七条（节选）　赔偿请求人与赔偿义务机关在复议程序中达成和解协议的，复议机关应当对和解协议进行审查并作出复议决定，并在该复议决定中同时撤销赔偿义务机关作出的赔偿决定。
条件下的两项义务
-/
def check_c9128369c006_27 : Branch := ⟨.dd, "赔偿请求人与赔偿义务机关在复议程序中达成和解协议的", "复议机关", "对和解协议进行审查并作出复议决定", "在该复议决定中同时撤销赔偿义务机关作出的赔偿决定"⟩
theorem rule_c9128369c006_27 (e) :
    evaluate check_c9128369c006_27 e = .opposed ↔ Violated check_c9128369c006_27 e :=
  conflict_iff _ _
example : tests check_c9128369c006_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十八条（节选）　认为不符合申请条件的，应当在七日内作出不予受理的决定。
分句条件义务
-/
def check_c9128369c006_38 : Branch := ⟨.d, "认为不符合申请条件的", "", "在七日内作出不予受理的决定", ""⟩
theorem rule_c9128369c006_38 (e) :
    evaluate check_c9128369c006_38 e = .opposed ↔ Violated check_c9128369c006_38 e :=
  conflict_iff _ _
example : tests check_c9128369c006_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第八条（节选）　升起时，必须将国旗升至杆顶；
分句条件义务
-/
def check_493407d72339_8 : Branch := ⟨.d, "升起时", "", "将国旗升至杆顶", ""⟩
theorem rule_493407d72339_8 (e) :
    evaluate check_493407d72339_8 e = .opposed ↔ Violated check_493407d72339_8 e :=
  conflict_iff _ _
example : tests check_493407d72339_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十八条（节选）　国旗破损、污损、褪色或者不合规格的，区县（自治县）国旗主管部门应当组织收回；
分句条件义务
-/
def check_493407d72339_18 : Branch := ⟨.d, "国旗破损、污损、褪色或者不合规格的", "区县（自治县）国旗主管部门", "组织收回", ""⟩
theorem rule_493407d72339_18 (e) :
    evaluate check_493407d72339_18 e = .opposed ↔ Violated check_493407d72339_18 e :=
  conflict_iff _ _
example : tests check_493407d72339_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第五条（节选）　属于本市紧缺人才的，有关部门应当优先办理。
分句条件义务
-/
def check_9c2f813d52fd_5 : Branch := ⟨.d, "属于本市紧缺人才的", "有关部门", "优先办理", ""⟩
theorem rule_9c2f813d52fd_5 (e) :
    evaluate check_9c2f813d52fd_5 e = .opposed ↔ Violated check_9c2f813d52fd_5 e :=
  conflict_iff _ _
example : tests check_9c2f813d52fd_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第三十九条（节选）　侵害村民合法权益的，应当依法给予赔偿。
分句条件义务
-/
def check_ec5f7c1f0bbc_39 : Branch := ⟨.d, "侵害村民合法权益的", "", "依法给予赔偿", ""⟩
theorem rule_ec5f7c1f0bbc_39 (e) :
    evaluate check_ec5f7c1f0bbc_39 e = .opposed ↔ Violated check_ec5f7c1f0bbc_39 e :=
  conflict_iff _ _
example : tests check_ec5f7c1f0bbc_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第十二条（节选）　市级有关行政主管部门在安排相关专项资金时，应当优先支持民族自治地方的优势产业项目；
分句条件义务
-/
def check_637354c87c7d_12 : Branch := ⟨.d, "市级有关行政主管部门在安排相关专项资金时", "", "优先支持民族自治地方的优势产业项目", ""⟩
theorem rule_637354c87c7d_12 (e) :
    evaluate check_637354c87c7d_12 e = .opposed ↔ Violated check_637354c87c7d_12 e :=
  conflict_iff _ _
example : tests check_637354c87c7d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十七条（节选）　因养殖或者其他特殊需要在天然水域采卵捞苗的，必须经区县（自治县）人民政府渔业行政主管部门批准；
分句条件义务
-/
def check_d8770e9b5b00_17 : Branch := ⟨.d, "因养殖或者其他特殊需要在天然水域采卵捞苗的", "", "经区县（自治县）人民政府渔业行政主管部门批准", ""⟩
theorem rule_d8770e9b5b00_17 (e) :
    evaluate check_d8770e9b5b00_17 e = .opposed ↔ Violated check_d8770e9b5b00_17 e :=
  conflict_iff _ _
example : tests check_d8770e9b5b00_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第十八条（节选）　开展公开募捐的，应当取得公开募捐资格。
分句条件义务
-/
def check_19c49ad7ff09_18 : Branch := ⟨.d, "开展公开募捐的", "", "取得公开募捐资格", ""⟩
theorem rule_19c49ad7ff09_18 (e) :
    evaluate check_19c49ad7ff09_18 e = .opposed ↔ Violated check_19c49ad7ff09_18 e :=
  conflict_iff _ _
example : tests check_19c49ad7ff09_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第三十二条（节选）　已经搬迁的，必须限期治理。
分句条件义务
-/
def check_540e00300e52_32 : Branch := ⟨.d, "已经搬迁的", "", "限期治理", ""⟩
theorem rule_540e00300e52_32 (e) :
    evaluate check_540e00300e52_32 e = .opposed ↔ Violated check_540e00300e52_32 e :=
  conflict_iff _ _
example : tests check_540e00300e52_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十五条（节选）　确需调整的，应当报原审批机关批准。
分句条件义务
-/
def check_540e00300e52_45 : Branch := ⟨.d, "确需调整的", "", "报原审批机关批准", ""⟩
theorem rule_540e00300e52_45 (e) :
    evaluate check_540e00300e52_45 e = .opposed ↔ Violated check_540e00300e52_45 e :=
  conflict_iff _ _
example : tests check_540e00300e52_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十六条（节选）　造成设施毁损或其他损失的，应当依法赔偿，并追究直接负责的主管人员和直接责任人员的相应责任。
条件下的两项义务
-/
def check_540e00300e52_66 : Branch := ⟨.dd, "造成设施毁损或其他损失的", "", "依法赔偿", "追究直接负责的主管人员和直接责任人员的相应责任"⟩
theorem rule_540e00300e52_66 (e) :
    evaluate check_540e00300e52_66 e = .opposed ↔ Violated check_540e00300e52_66 e :=
  conflict_iff _ _
example : tests check_540e00300e52_66 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十五条（节选）　任何组织和个人不得拒绝、阻碍审计人员依法执行职务，不得打击报复审计人员。
两项禁止
-/
def check_81c1be8200d1_15 : Branch := ⟨.bb, "", "任何组织和个人", "拒绝、阻碍审计人员依法执行职务", "打击报复审计人员"⟩
theorem rule_81c1be8200d1_15 (e) :
    evaluate check_81c1be8200d1_15 e = .opposed ↔ Violated check_81c1be8200d1_15 e :=
  conflict_iff _ _
example : tests check_81c1be8200d1_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十六条（节选）　不能取得提供者签名或者盖章的，审计人员应当注明原因。
分句条件义务
-/
def check_81c1be8200d1_26 : Branch := ⟨.d, "不能取得提供者签名或者盖章的", "审计人员", "注明原因", ""⟩
theorem rule_81c1be8200d1_26 (e) :
    evaluate check_81c1be8200d1_26 e = .opposed ↔ Violated check_81c1be8200d1_26 e :=
  conflict_iff _ _
example : tests check_81c1be8200d1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十三条（节选）　需要移送有关主管机关或者单位处理、处罚的，审计机关应当依法移送。
分句条件义务
-/
def check_81c1be8200d1_33 : Branch := ⟨.d, "需要移送有关主管机关或者单位处理、处罚的", "审计机关", "依法移送", ""⟩
theorem rule_81c1be8200d1_33 (e) :
    evaluate check_81c1be8200d1_33 e = .opposed ↔ Violated check_81c1be8200d1_33 e :=
  conflict_iff _ _
example : tests check_81c1be8200d1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第三十九条（节选）　没有居民代表当选的，应当将得票数最多的两人作为居民小组组长候选人，实行差额选举。
分句条件义务
-/
def check_5dc78122069b_39 : Branch := ⟨.d, "没有居民代表当选的", "", "将得票数最多的两人作为居民小组组长候选人，实行差额选举", ""⟩
theorem rule_5dc78122069b_39 (e) :
    evaluate check_5dc78122069b_39 e = .opposed ↔ Violated check_5dc78122069b_39 e :=
  conflict_iff _ _
example : tests check_5dc78122069b_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第九条（节选）　单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_bbaa37f8d789_9 : Branch := ⟨.d, "单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_bbaa37f8d789_9 (e) :
    evaluate check_bbaa37f8d789_9 e = .opposed ↔ Violated check_bbaa37f8d789_9 e :=
  conflict_iff _ _
example : tests check_bbaa37f8d789_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十三条（节选）　有管网建设需要的，应当同步实施。
分句条件义务
-/
def check_c13323a40263_23 : Branch := ⟨.d, "有管网建设需要的", "", "同步实施", ""⟩
theorem rule_c13323a40263_23 (e) :
    evaluate check_c13323a40263_23 e = .opposed ↔ Violated check_c13323a40263_23 e :=
  conflict_iff _ _
example : tests check_c13323a40263_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十八条（节选）　运载不可解体的超限物品的，应当按照公安机关交通管理部门指定的时间、路线、时速行驶、停车，并悬挂明显标志。
条件下的两项义务
-/
def check_c13323a40263_28 : Branch := ⟨.dd, "运载不可解体的超限物品的", "", "按照公安机关交通管理部门指定的时间、路线、时速行驶、停车", "悬挂明显标志"⟩
theorem rule_c13323a40263_28 (e) :
    evaluate check_c13323a40263_28 e = .opposed ↔ Violated check_c13323a40263_28 e :=
  conflict_iff _ _
example : tests check_c13323a40263_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十一条（节选）　占用或者因工程建设施工需要迁移、拆除城市照明设施的，应当报经城市管理主管部门同意，并承担拆迁、还建费用。
条件下的两项义务
-/
def check_c13323a40263_51 : Branch := ⟨.dd, "占用或者因工程建设施工需要迁移、拆除城市照明设施的", "", "报经城市管理主管部门同意", "承担拆迁、还建费用"⟩
theorem rule_c13323a40263_51 (e) :
    evaluate check_c13323a40263_51 e = .opposed ↔ Violated check_c13323a40263_51 e :=
  conflict_iff _ _
example : tests check_c13323a40263_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第三十二条（节选）　交通运输、公安、住房城乡建设、城市管理等部门应当提高道路通行能力和安全水平，应当在急弯、陡坡、临崖、临水等危险路段规范设置交通指示、警告标志和安全防护设施。
两项明确义务
-/
def check_0efdf1de99bd_32 : Branch := ⟨.dd, "", "交通运输、公安、住房城乡建设、城市管理等部门", "提高道路通行能力和安全水平", "在急弯、陡坡、临崖、临水等危险路段规范设置交通指示、警告标志和安全防护设施"⟩
theorem rule_0efdf1de99bd_32 (e) :
    evaluate check_0efdf1de99bd_32 e = .opposed ↔ Violated check_0efdf1de99bd_32 e :=
  conflict_iff _ _
example : tests check_0efdf1de99bd_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十条（节选）　建筑工程恢复施工时，应当向原发证部门报告；
分句条件义务
-/
def check_9502480e74c6_10 : Branch := ⟨.d, "建筑工程恢复施工时", "", "向原发证部门报告", ""⟩
theorem rule_9502480e74c6_10 (e) :
    evaluate check_9502480e74c6_10 e = .opposed ↔ Violated check_9502480e74c6_10 e :=
  conflict_iff _ _
example : tests check_9502480e74c6_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第二十二条（节选）　房地产开发企业在销售商品房时，应当向购买人明示所销售房屋的能效水平、节能措施及保护要求、节能工程质量保修期等基本信息，并在房屋买卖合同和商品房质量保证书、商品房使用说明书中予以载明。
条件下的两项义务
-/
def check_16d9b2888cc0_22 : Branch := ⟨.dd, "房地产开发企业在销售商品房时", "", "向购买人明示所销售房屋的能效水平、节能措施及保护要求、节能工程质量保修期等基本信息", "在房屋买卖合同和商品房质量保证书、商品房使用说明书中予以载明"⟩
theorem rule_16d9b2888cc0_22 (e) :
    evaluate check_16d9b2888cc0_22 e = .opposed ↔ Violated check_16d9b2888cc0_22 e :=
  conflict_iff _ _
example : tests check_16d9b2888cc0_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十条（节选）　任何组织和个人不得强行指派志愿服务组织提供志愿服务，不得强迫他人参与志愿服务活动。
两项禁止
-/
def check_b0e86174e2ee_20 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿服务组织提供志愿服务", "强迫他人参与志愿服务活动"⟩
theorem rule_b0e86174e2ee_20 (e) :
    evaluate check_b0e86174e2ee_20 e = .opposed ↔ Violated check_b0e86174e2ee_20 e :=
  conflict_iff _ _
example : tests check_b0e86174e2ee_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第十八条（节选）　未经捐赠人、受益人、志愿者同意，不得公开或者泄露其有关信息，不得向其收取或者变相收取报酬。
条件下的两项禁止
-/
def check_ebebb7db639a_18 : Branch := ⟨.bb, "未经捐赠人、受益人、志愿者同意", "", "公开或者泄露其有关信息", "向其收取或者变相收取报酬"⟩
theorem rule_ebebb7db639a_18 (e) :
    evaluate check_ebebb7db639a_18 e = .opposed ↔ Violated check_ebebb7db639a_18 e :=
  conflict_iff _ _
example : tests check_ebebb7db639a_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十四条（节选）　投标文件报价低于招标文件确定的异常低价警戒线的，投标人应当在投标文件中对报价合理性作出说明，并提供必要的证明材料。
条件下的两项义务
-/
def check_52e643524797_24 : Branch := ⟨.dd, "投标文件报价低于招标文件确定的异常低价警戒线的", "投标人", "在投标文件中对报价合理性作出说明", "提供必要的证明材料"⟩
theorem rule_52e643524797_24 (e) :
    evaluate check_52e643524797_24 e = .opposed ↔ Violated check_52e643524797_24 e :=
  conflict_iff _ _
example : tests check_52e643524797_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第二十五条（节选）　召开教师座谈会时，学校管理人员应当回避。
分句条件义务
-/
def check_c2f43f6bf354_25 : Branch := ⟨.d, "召开教师座谈会时", "学校管理人员", "回避", ""⟩
theorem rule_c2f43f6bf354_25 (e) :
    evaluate check_c2f43f6bf354_25 e = .opposed ↔ Violated check_c2f43f6bf354_25 e :=
  conflict_iff _ _
example : tests check_c2f43f6bf354_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
