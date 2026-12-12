import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十二条（节选）　乡、镇人民代表大会主席团的职责是：（一）在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会决议的遵守和执行；（二）决定本级人民代表大会会议召开日期和列席本级人民代表大会会议人员名单；
列举前两项归类核对
-/
def check_645dd113abd4_22 : Rule :=
  ⟨"乡、镇人民代表大会主席团的职责是", .member, "在本行政区域内，保证宪法、法律、法规和上级人民代表大会及其常务委员会、本级人民代表大会决议的遵守和执行", "决定本级人民代表大会会议召开日期和列席本级人民代表大会会议人员名单"⟩
theorem rule_645dd113abd4_22 (e : Evidence) (i : Position) :
    review check_645dd113abd4_22 e i = .listed ↔
    e.applies check_645dd113abd4_22 i (words check_645dd113abd4_22 i) = .yes ∧
    e.fact check_645dd113abd4_22 i (words check_645dd113abd4_22 i) = .yes :=
  positive_iff check_645dd113abd4_22 e i
example : tests check_645dd113abd4_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb
原文节选
第二十四条（节选）　乡、镇人民代表大会闭会期间，主席、副主席的职责是：（一）宣传国家法律、法规，检查上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定在本行政区域内的贯彻执行情况，对本行政区域内的重大问题进行调查研究；（二）召集和主持本级人民代表大会主席团会议；
列举前两项归类核对
-/
def check_645dd113abd4_24 : Rule :=
  ⟨"乡、镇人民代表大会闭会期间，主席、副主席的职责是", .member, "宣传国家法律、法规，检查上级人民代表大会及其常务委员会和本级人民代表大会的决议、决定在本行政区域内的贯彻执行情况，对本行政区域内的重大问题进行调查研究", "召集和主持本级人民代表大会主席团会议"⟩
theorem rule_645dd113abd4_24 (e : Evidence) (i : Position) :
    review check_645dd113abd4_24 e i = .listed ↔
    e.applies check_645dd113abd4_24 i (words check_645dd113abd4_24 i) = .yes ∧
    e.fact check_645dd113abd4_24 i (words check_645dd113abd4_24 i) = .yes :=
  positive_iff check_645dd113abd4_24 e i
example : tests check_645dd113abd4_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十二条（节选）　行业主管部门、有关行政主管部门、企事业单位，应当按照下列要求做好本行业、本系统、本单位的价格监督检查工作：（一）组织本行业、本系统、本单位的价格自查，发现价格违法行为及时纠正；（二）建立健全价格台账和定价、调价等内部的价格管理制度；
列举前两项分别核对
-/
def check_74eb9f6ab263_12 : Rule :=
  ⟨"行业主管部门、有关行政主管部门、企事业单位，应当按照下列要求做好本行业、本系统、本单位的价格监督检查工作", .must, "组织本行业、本系统、本单位的价格自查，发现价格违法行为及时纠正", "建立健全价格台账和定价、调价等内部的价格管理制度"⟩
theorem rule_74eb9f6ab263_12 (e : Evidence) (i : Position) :
    review check_74eb9f6ab263_12 e i = .fulfilled ↔
    e.applies check_74eb9f6ab263_12 i (words check_74eb9f6ab263_12 i) = .yes ∧
    e.fact check_74eb9f6ab263_12 i (words check_74eb9f6ab263_12 i) = .yes :=
  positive_iff check_74eb9f6ab263_12 e i
example : tests check_74eb9f6ab263_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十七条（节选）　国有资本经营预算收入包括：（一）从国家出资企业分得的利润或者股利、股息；（二）国有资产转让收入；
列举前两项归类核对
-/
def check_67cfe99e8bb9_27 : Rule :=
  ⟨"国有资本经营预算收入包括", .member, "从国家出资企业分得的利润或者股利、股息", "国有资产转让收入"⟩
theorem rule_67cfe99e8bb9_27 (e : Evidence) (i : Position) :
    review check_67cfe99e8bb9_27 e i = .listed ↔
    e.applies check_67cfe99e8bb9_27 i (words check_67cfe99e8bb9_27 i) = .yes ∧
    e.fact check_67cfe99e8bb9_27 i (words check_67cfe99e8bb9_27 i) = .yes :=
  positive_iff check_67cfe99e8bb9_27 e i
example : tests check_67cfe99e8bb9_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十八条（节选）　国有资本经营预算支出包括：（一）资本性支出，即对国家出资企业和重点产业的资本性投入等；（二）费用性支出，即用于国家出资企业改革成本支出等；
列举前两项归类核对
-/
def check_67cfe99e8bb9_28 : Rule :=
  ⟨"国有资本经营预算支出包括", .member, "资本性支出，即对国家出资企业和重点产业的资本性投入等", "费用性支出，即用于国家出资企业改革成本支出等"⟩
theorem rule_67cfe99e8bb9_28 (e : Evidence) (i : Position) :
    review check_67cfe99e8bb9_28 e i = .listed ↔
    e.applies check_67cfe99e8bb9_28 i (words check_67cfe99e8bb9_28 i) = .yes ∧
    e.fact check_67cfe99e8bb9_28 i (words check_67cfe99e8bb9_28 i) = .yes :=
  positive_iff check_67cfe99e8bb9_28 e i
example : tests check_67cfe99e8bb9_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二条（节选）　包括：（一）省、市、县（含县级市、区，下同）、乡（镇）等行政区划名称，街道办事处和居民委员会、村民委员会名称；（二）自然村（屯）、地片名称，城镇、城镇内的居民区、区片名称；
列举前两项归类核对
-/
def check_30a7c90e68c7_2 : Rule :=
  ⟨"包括", .member, "省、市、县（含县级市、区，下同）、乡（镇）等行政区划名称，街道办事处和居民委员会、村民委员会名称", "自然村（屯）、地片名称，城镇、城镇内的居民区、区片名称"⟩
theorem rule_30a7c90e68c7_2 (e : Evidence) (i : Position) :
    review check_30a7c90e68c7_2 e i = .listed ↔
    e.applies check_30a7c90e68c7_2 i (words check_30a7c90e68c7_2 i) = .yes ∧
    e.fact check_30a7c90e68c7_2 i (words check_30a7c90e68c7_2 i) = .yes :=
  positive_iff check_30a7c90e68c7_2 e i
example : tests check_30a7c90e68c7_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第二十四条（节选）　绿地保护和管理单位，应当按照下列方式落实目标责任制：（一）建立健全绿地保护和管理责任制度，明确岗位保护和管理责任，确定责任人；（二）签订绿地保护和管理责任书，制定奖惩措施，并由责任人签字；
列举前两项分别核对
-/
def check_6dc80aa549da_24 : Rule :=
  ⟨"绿地保护和管理单位，应当按照下列方式落实目标责任制", .must, "建立健全绿地保护和管理责任制度，明确岗位保护和管理责任，确定责任人", "签订绿地保护和管理责任书，制定奖惩措施，并由责任人签字"⟩
theorem rule_6dc80aa549da_24 (e : Evidence) (i : Position) :
    review check_6dc80aa549da_24 e i = .fulfilled ↔
    e.applies check_6dc80aa549da_24 i (words check_6dc80aa549da_24 i) = .yes ∧
    e.fact check_6dc80aa549da_24 i (words check_6dc80aa549da_24 i) = .yes :=
  positive_iff check_6dc80aa549da_24 e i
example : tests check_6dc80aa549da_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第三十一条（节选）　见义勇为基金来源包括：（一）本级人民政府财政拨款；（二）捐赠收入；
列举前两项归类核对
-/
def check_d780a4c143d3_31 : Rule :=
  ⟨"见义勇为基金来源包括", .member, "本级人民政府财政拨款", "捐赠收入"⟩
theorem rule_d780a4c143d3_31 (e : Evidence) (i : Position) :
    review check_d780a4c143d3_31 e i = .listed ↔
    e.applies check_d780a4c143d3_31 i (words check_d780a4c143d3_31 i) = .yes ∧
    e.fact check_d780a4c143d3_31 i (words check_d780a4c143d3_31 i) = .yes :=
  positive_iff check_d780a4c143d3_31 e i
example : tests check_d780a4c143d3_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十七条（节选）　代表小组活动的主要内容：（一）学习宣传宪法、法律、法规、政策以及上级和本级人民代表大会及其常务委员会的决议、决定；（二）围绕法律、法规、本级人民代表大会及其常务委员会的决议、决定贯彻实施情况，进行视察、调查研究；
列举前两项归类核对
-/
def check_fb49ccef8641_17 : Rule :=
  ⟨"代表小组活动的主要内容", .member, "学习宣传宪法、法律、法规、政策以及上级和本级人民代表大会及其常务委员会的决议、决定", "围绕法律、法规、本级人民代表大会及其常务委员会的决议、决定贯彻实施情况，进行视察、调查研究"⟩
theorem rule_fb49ccef8641_17 (e : Evidence) (i : Position) :
    review check_fb49ccef8641_17 e i = .listed ↔
    e.applies check_fb49ccef8641_17 i (words check_fb49ccef8641_17 i) = .yes ∧
    e.fact check_fb49ccef8641_17 i (words check_fb49ccef8641_17 i) = .yes :=
  positive_iff check_fb49ccef8641_17 e i
example : tests check_fb49ccef8641_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第二条（节选）　县级以上人民政府教育行政部门主管国家通用语言文字工作，其职责是：（一）贯彻执行国家通用语言文字的法律、法规、规章；（二）制定国家通用语言文字推广、使用工作的规划；
列举前两项归类核对
-/
def check_0473f72108c5_2 : Rule :=
  ⟨"县级以上人民政府教育行政部门主管国家通用语言文字工作，其职责是", .member, "贯彻执行国家通用语言文字的法律、法规、规章", "制定国家通用语言文字推广、使用工作的规划"⟩
theorem rule_0473f72108c5_2 (e : Evidence) (i : Position) :
    review check_0473f72108c5_2 e i = .listed ↔
    e.applies check_0473f72108c5_2 i (words check_0473f72108c5_2 i) = .yes ∧
    e.fact check_0473f72108c5_2 i (words check_0473f72108c5_2 i) = .yes :=
  positive_iff check_0473f72108c5_2 e i
example : tests check_0473f72108c5_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十四条（节选）　检查的主要内容包括：（一）建设用地和建设工程是否已办理规划许可；（二）城乡规划许可的执行情况；
列举前两项归类核对
-/
def check_13dc0411ae5a_44 : Rule :=
  ⟨"检查的主要内容包括", .member, "建设用地和建设工程是否已办理规划许可", "城乡规划许可的执行情况"⟩
theorem rule_13dc0411ae5a_44 (e : Evidence) (i : Position) :
    review check_13dc0411ae5a_44 e i = .listed ↔
    e.applies check_13dc0411ae5a_44 i (words check_13dc0411ae5a_44 i) = .yes ∧
    e.fact check_13dc0411ae5a_44 i (words check_13dc0411ae5a_44 i) = .yes :=
  positive_iff check_13dc0411ae5a_44 e i
example : tests check_13dc0411ae5a_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第三条（节选）　具体职责是：（一）制定教师管理工作方案；（二）认定中小学、幼儿园教师资格，会同有关部门认定中等职业学校教师资格；
列举前两项归类核对
-/
def check_1f943f699e04_3 : Rule :=
  ⟨"具体职责是", .member, "制定教师管理工作方案", "认定中小学、幼儿园教师资格，会同有关部门认定中等职业学校教师资格"⟩
theorem rule_1f943f699e04_3 (e : Evidence) (i : Position) :
    review check_1f943f699e04_3 e i = .listed ↔
    e.applies check_1f943f699e04_3 i (words check_1f943f699e04_3 i) = .yes ∧
    e.fact check_1f943f699e04_3 i (words check_1f943f699e04_3 i) = .yes :=
  positive_iff check_1f943f699e04_3 e i
example : tests check_1f943f699e04_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第六条（节选）　地方气象事业包括：（一）为经济建设和人民生活服务的气象探测、预报和气象灾害的监测预警系统建设及其基础设施建设；（二）工农业生产、城市建设、环境保护、农村科技网、气候资源开发利用等服务；
列举前两项归类核对
-/
def check_65e28550e7d9_6 : Rule :=
  ⟨"地方气象事业包括", .member, "为经济建设和人民生活服务的气象探测、预报和气象灾害的监测预警系统建设及其基础设施建设", "工农业生产、城市建设、环境保护、农村科技网、气候资源开发利用等服务"⟩
theorem rule_65e28550e7d9_6 (e : Evidence) (i : Position) :
    review check_65e28550e7d9_6 e i = .listed ↔
    e.applies check_65e28550e7d9_6 i (words check_65e28550e7d9_6 i) = .yes ∧
    e.fact check_65e28550e7d9_6 i (words check_65e28550e7d9_6 i) = .yes :=
  positive_iff check_65e28550e7d9_6 e i
example : tests check_65e28550e7d9_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第四条（节选）　县（含县级市、区，下同）以上人民政府水行政主管部门负责本行政区域内水资源的统一管理、保护和防治水害工作，其主要职责是：（一）贯彻并监督执行《水法》和有关法律、法规、规章及方针、政策；（二）会同有关部门对水资源进行调查评价和综合科学考察，编制水资源开发利用、保护和防治水害的综合规划；
列举前两项归类核对
-/
def check_4f3523a4c652_4 : Rule :=
  ⟨"县（含县级市、区，下同）以上人民政府水行政主管部门负责本行政区域内水资源的统一管理、保护和防治水害工作，其主要职责是", .member, "贯彻并监督执行《水法》和有关法律、法规、规章及方针、政策", "会同有关部门对水资源进行调查评价和综合科学考察，编制水资源开发利用、保护和防治水害的综合规划"⟩
theorem rule_4f3523a4c652_4 (e : Evidence) (i : Position) :
    review check_4f3523a4c652_4 e i = .listed ↔
    e.applies check_4f3523a4c652_4 i (words check_4f3523a4c652_4 i) = .yes ∧
    e.fact check_4f3523a4c652_4 i (words check_4f3523a4c652_4 i) = .yes :=
  positive_iff check_4f3523a4c652_4 e i
example : tests check_4f3523a4c652_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十一条（节选）　建设项目的初步设计应当编制安全专篇，其主要内容：（一）安全与职业危害因素分析；（二）主要防范措施；
列举前两项归类核对
-/
def check_8b7aaf407bf8_11 : Rule :=
  ⟨"建设项目的初步设计应当编制安全专篇，其主要内容", .member, "安全与职业危害因素分析", "主要防范措施"⟩
theorem rule_8b7aaf407bf8_11 (e : Evidence) (i : Position) :
    review check_8b7aaf407bf8_11 e i = .listed ↔
    e.applies check_8b7aaf407bf8_11 i (words check_8b7aaf407bf8_11 i) = .yes ∧
    e.fact check_8b7aaf407bf8_11 i (words check_8b7aaf407bf8_11 i) = .yes :=
  positive_iff check_8b7aaf407bf8_11 e i
example : tests check_8b7aaf407bf8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第二十九条（节选）　矿山企业作业场所的下列项目，必须符合矿山安全规程和行业技术规范：（一）矿井的通风系统和供风量、风质、风速；（二）露天矿的边坡角和台阶的宽度、高度；
列举前两项分别核对
-/
def check_8b7aaf407bf8_29 : Rule :=
  ⟨"矿山企业作业场所的下列项目，必须符合矿山安全规程和行业技术规范", .must, "矿井的通风系统和供风量、风质、风速", "露天矿的边坡角和台阶的宽度、高度"⟩
theorem rule_8b7aaf407bf8_29 (e : Evidence) (i : Position) :
    review check_8b7aaf407bf8_29 e i = .fulfilled ↔
    e.applies check_8b7aaf407bf8_29 i (words check_8b7aaf407bf8_29 i) = .yes ∧
    e.fact check_8b7aaf407bf8_29 i (words check_8b7aaf407bf8_29 i) = .yes :=
  positive_iff check_8b7aaf407bf8_29 e i
example : tests check_8b7aaf407bf8_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十四条（节选）　矿山企业关闭坑口，必须在闭坑前三个月提出闭坑报告，内容包括：（一）采掘范围及采空区处理情况；（二）矿井报废的施工方案；
列举前两项归类核对
-/
def check_8b7aaf407bf8_34 : Rule :=
  ⟨"矿山企业关闭坑口，必须在闭坑前三个月提出闭坑报告，内容包括", .member, "采掘范围及采空区处理情况", "矿井报废的施工方案"⟩
theorem rule_8b7aaf407bf8_34 (e : Evidence) (i : Position) :
    review check_8b7aaf407bf8_34 e i = .listed ↔
    e.applies check_8b7aaf407bf8_34 i (words check_8b7aaf407bf8_34 i) = .yes ∧
    e.fact check_8b7aaf407bf8_34 i (words check_8b7aaf407bf8_34 i) = .yes :=
  positive_iff check_8b7aaf407bf8_34 e i
example : tests check_8b7aaf407bf8_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第三十五条（节选）　汽车租赁服务经营者在出租车辆时，应当核对并如实登记承租人的下列资料信息：（一）个人承租的，个人身份证明和拟驾车人员的机动车驾驶证；（二）法人或者其他组织承租的，营业执照、拟驾车人员的机动车驾驶证、经办人员的身份证明、所在单位的工作证明以及授权委托书。
列举前两项分别核对
-/
def check_88b55be550a7_35 : Rule :=
  ⟨"汽车租赁服务经营者在出租车辆时，应当核对并如实登记承租人的下列资料信息", .must, "个人承租的，个人身份证明和拟驾车人员的机动车驾驶证", "法人或者其他组织承租的，营业执照、拟驾车人员的机动车驾驶证、经办人员的身份证明、所在单位的工作证明以及授权委托书"⟩
theorem rule_88b55be550a7_35 (e : Evidence) (i : Position) :
    review check_88b55be550a7_35 e i = .fulfilled ↔
    e.applies check_88b55be550a7_35 i (words check_88b55be550a7_35 i) = .yes ∧
    e.fact check_88b55be550a7_35 i (words check_88b55be550a7_35 i) = .yes :=
  positive_iff check_88b55be550a7_35 e i
example : tests check_88b55be550a7_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十六条（节选）　下列岗位应当优先用于安置符合岗位要求的就业困难人员：（一）机关、事业单位的工勤服务岗位；（二）政府投资建设的公共设施管护岗位；
列举前两项分别核对
-/
def check_baf4a6cf44c1_36 : Rule :=
  ⟨"下列岗位应当优先用于安置符合岗位要求的就业困难人员", .must, "机关、事业单位的工勤服务岗位", "政府投资建设的公共设施管护岗位"⟩
theorem rule_baf4a6cf44c1_36 (e : Evidence) (i : Position) :
    review check_baf4a6cf44c1_36 e i = .fulfilled ↔
    e.applies check_baf4a6cf44c1_36 i (words check_baf4a6cf44c1_36 i) = .yes ∧
    e.fact check_baf4a6cf44c1_36 i (words check_baf4a6cf44c1_36 i) = .yes :=
  positive_iff check_baf4a6cf44c1_36 e i
example : tests check_baf4a6cf44c1_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十四条（节选）　省、市、县档案主管部门应当对下列档案进行重点监督检查：（一）具有永久保存价值的档案；（二）重点领域、重大项目以及举办重大活动和应对突发事件过程中形成的档案；
列举前两项分别核对
-/
def check_d721387f8041_34 : Rule :=
  ⟨"省、市、县档案主管部门应当对下列档案进行重点监督检查", .must, "具有永久保存价值的档案", "重点领域、重大项目以及举办重大活动和应对突发事件过程中形成的档案"⟩
theorem rule_d721387f8041_34 (e : Evidence) (i : Position) :
    review check_d721387f8041_34 e i = .fulfilled ↔
    e.applies check_d721387f8041_34 i (words check_d721387f8041_34 i) = .yes ∧
    e.fact check_d721387f8041_34 i (words check_d721387f8041_34 i) = .yes :=
  positive_iff check_d721387f8041_34 e i
example : tests check_d721387f8041_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第十五条（节选）　水土保持设施包括：（一）水平阶（带）、梯田、鱼鳞坑、竹节壕、塘坝、蓄水池、截（排）水沟、沉沙池、沟头防护、跌水等设施；（二）拦沙坝、挡土墙、护坡、护堤、谷坊等设施；
列举前两项归类核对
-/
def check_f7223c0aa50d_15 : Rule :=
  ⟨"水土保持设施包括", .member, "水平阶（带）、梯田、鱼鳞坑、竹节壕、塘坝、蓄水池、截（排）水沟、沉沙池、沟头防护、跌水等设施", "拦沙坝、挡土墙、护坡、护堤、谷坊等设施"⟩
theorem rule_f7223c0aa50d_15 (e : Evidence) (i : Position) :
    review check_f7223c0aa50d_15 e i = .listed ↔
    e.applies check_f7223c0aa50d_15 i (words check_f7223c0aa50d_15 i) = .yes ∧
    e.fact check_f7223c0aa50d_15 i (words check_f7223c0aa50d_15 i) = .yes :=
  positive_iff check_f7223c0aa50d_15 e i
example : tests check_f7223c0aa50d_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十八条（节选）　物业服务企业享有以下权利：（一）根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）依照国家、省有关规定和物业服务合同约定收取服务费用；
列举前两项归类核对
-/
def check_c717c743a0b1_48 : Rule :=
  ⟨"物业服务企业享有以下权利", .member, "根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "依照国家、省有关规定和物业服务合同约定收取服务费用"⟩
theorem rule_c717c743a0b1_48 (e : Evidence) (i : Position) :
    review check_c717c743a0b1_48 e i = .listed ↔
    e.applies check_c717c743a0b1_48 i (words check_c717c743a0b1_48 i) = .yes ∧
    e.fact check_c717c743a0b1_48 i (words check_c717c743a0b1_48 i) = .yes :=
  positive_iff check_c717c743a0b1_48 e i
example : tests check_c717c743a0b1_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第十一条（节选）　公共信用信息补充目录包括下列信息：（一）公共管理和服务中客观反映信用主体基本情况的登记类信息；（二）在接受公共管理和服务过程中作出的信用承诺信息以及信用承诺履行情况信息；
列举前两项归类核对
-/
def check_3605e77d032a_11 : Rule :=
  ⟨"公共信用信息补充目录包括下列信息", .member, "公共管理和服务中客观反映信用主体基本情况的登记类信息", "在接受公共管理和服务过程中作出的信用承诺信息以及信用承诺履行情况信息"⟩
theorem rule_3605e77d032a_11 (e : Evidence) (i : Position) :
    review check_3605e77d032a_11 e i = .listed ↔
    e.applies check_3605e77d032a_11 i (words check_3605e77d032a_11 i) = .yes ∧
    e.fact check_3605e77d032a_11 i (words check_3605e77d032a_11 i) = .yes :=
  positive_iff check_3605e77d032a_11 e i
example : tests check_3605e77d032a_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第六条（节选）　罢免案、罢免要求要以书面形式提出，内容包括：（一）被罢免代表的姓名，原选举单位或者原选区；（二）罢免理由；
列举前两项归类核对
-/
def check_9fd599223f74_6 : Rule :=
  ⟨"罢免案、罢免要求要以书面形式提出，内容包括", .member, "被罢免代表的姓名，原选举单位或者原选区", "罢免理由"⟩
theorem rule_9fd599223f74_6 (e : Evidence) (i : Position) :
    review check_9fd599223f74_6 e i = .listed ↔
    e.applies check_9fd599223f74_6 i (words check_9fd599223f74_6 i) = .yes ∧
    e.fact check_9fd599223f74_6 i (words check_9fd599223f74_6 i) = .yes :=
  positive_iff check_9fd599223f74_6 e i
example : tests check_9fd599223f74_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十一条（节选）　风景名胜区规划必须遵循如下原则：（一）开发利用风景名胜资源，要坚持环境效益、社会效益和经济效益的统一；（二）按照国家有关法令和规定，正确处理保护与开发、远期与近期、整体与局部的关系，对风景名胜区各项事业做出全面合理的安排；
列举前两项分别核对
-/
def check_0fb4fa168b77_11 : Rule :=
  ⟨"风景名胜区规划必须遵循如下原则", .must, "开发利用风景名胜资源，要坚持环境效益、社会效益和经济效益的统一", "按照国家有关法令和规定，正确处理保护与开发、远期与近期、整体与局部的关系，对风景名胜区各项事业做出全面合理的安排"⟩
theorem rule_0fb4fa168b77_11 (e : Evidence) (i : Position) :
    review check_0fb4fa168b77_11 e i = .fulfilled ↔
    e.applies check_0fb4fa168b77_11 i (words check_0fb4fa168b77_11 i) = .yes ∧
    e.fact check_0fb4fa168b77_11 i (words check_0fb4fa168b77_11 i) = .yes :=
  positive_iff check_0fb4fa168b77_11 e i
example : tests check_0fb4fa168b77_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
