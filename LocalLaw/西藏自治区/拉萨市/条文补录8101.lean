import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四条（节选）　本市国家机关和社会应当为代表依法执行代表职务提供保障。
为字限定与同案行为核对
-/
def check_fc288d91b5cd_4 : Rule :=
  ⟨"本市国家机关和社会", false, .forParty, "代表依法执行代表职务", "提供", "保障"⟩
theorem rule_fc288d91b5cd_4 (e : Evidence) :
    review check_fc288d91b5cd_4 e = .matched ↔ confirmed check_fc288d91b5cd_4 e :=
  matched_iff check_fc288d91b5cd_4 e
example : tests check_fc288d91b5cd_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十四条（节选）　提请市人大常委会任免、决定任免、批准任免的国家机关工作人员，提请机关应当在市人大常委会会议举行十天前提出任免案，
在字限定与同案行为核对
-/
def check_bf5276af94bf_14 : Rule :=
  ⟨"提请市人大常委会任免、决定任免、批准任免的国家机关工作人员，提请机关", false, .setting, "市人大常委会会议举行十天前", "提出", "任免案"⟩
theorem rule_bf5276af94bf_14 (e : Evidence) :
    review check_bf5276af94bf_14 e = .matched ↔ confirmed check_bf5276af94bf_14 e :=
  matched_iff check_bf5276af94bf_14 e
example : tests check_bf5276af94bf_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十二条（节选）　合并、撤销、改变名称或者不再列为市人民政府组成部门的原机构国家机关工作人员的职务，提请机关应当在一个月内提请市人大常委会免除。
在字限定与同案行为核对
-/
def check_bf5276af94bf_22 : Rule :=
  ⟨"合并、撤销、改变名称或者不再列为市人民政府组成部门的原机构国家机关工作人员的职务，提请机关", false, .setting, "一个月内", "提请", "市人大常委会免除"⟩
theorem rule_bf5276af94bf_22 (e : Evidence) :
    review check_bf5276af94bf_22 e = .matched ↔ confirmed check_bf5276af94bf_22 e :=
  matched_iff check_bf5276af94bf_22 e
example : tests check_bf5276af94bf_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十六条（节选）　市、县（区）人民政府应当与人民法院建立企业破产工作协调联动机制，
与字限定与同案行为核对
-/
def check_d487ee24f5d7_36 : Rule :=
  ⟨"市、县（区）人民政府", false, .withParty, "人民法院", "建立", "企业破产工作协调联动机制"⟩
theorem rule_d487ee24f5d7_36 (e : Evidence) :
    review check_d487ee24f5d7_36 e = .matched ↔ confirmed check_d487ee24f5d7_36 e :=
  matched_iff check_d487ee24f5d7_36 e
example : tests check_d487ee24f5d7_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十二条（节选）　市、县（区）文化和旅游主管部门应当对本行政区域内的旅游资源进行普查、评估，
对字限定与同案行为核对
-/
def check_f15b0f499e32_12 : Rule :=
  ⟨"市、县（区）文化和旅游主管部门", false, .regarding, "本行政区域内的旅游资源", "进行", "普查、评估"⟩
theorem rule_f15b0f499e32_12 (e : Evidence) :
    review check_f15b0f499e32_12 e = .matched ↔ confirmed check_f15b0f499e32_12 e :=
  matched_iff check_f15b0f499e32_12 e
example : tests check_f15b0f499e32_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作委员会可以对有关地方性法规具体工作性问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_44fe35306cd6_61 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "有关地方性法规具体工作性问题的询问", "进行", "研究予以答复"⟩
theorem rule_44fe35306cd6_61 (e : Evidence) :
    review check_44fe35306cd6_61 e = .matched ↔ confirmed check_44fe35306cd6_61 e :=
  matched_iff check_44fe35306cd6_61 e
example : tests check_44fe35306cd6_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十一条（节选）　城市绿化、环境卫生等公共事业用水应当与城市公共供水单位协商，
与字限定与同案行为核对
-/
def check_5dca7e863091_31 : Rule :=
  ⟨"城市绿化、环境卫生等公共事业用水", false, .withParty, "城市公共供水单位", "协商", ""⟩
theorem rule_5dca7e863091_31 (e : Evidence) :
    review check_5dca7e863091_31 e = .matched ↔ confirmed check_5dca7e863091_31 e :=
  matched_iff check_5dca7e863091_31 e
example : tests check_5dca7e863091_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第十条（节选）　因教学科研需要进入缓冲区从事非破坏性的科学研究、教学实习和标本采集活动的，应当向管理机构提交书面申请和活动计划，
向字限定与同案行为核对
-/
def check_49b6eea29375_10 : Rule :=
  ⟨"因教学科研需要进入缓冲区从事非破坏性的科学研究、教学实习和标本采集活动的，", false, .toward, "管理机构", "提交", "书面申请和活动计划"⟩
theorem rule_49b6eea29375_10 (e : Evidence) :
    review check_49b6eea29375_10 e = .matched ↔ confirmed check_49b6eea29375_10 e :=
  matched_iff check_49b6eea29375_10 e
example : tests check_49b6eea29375_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十五条（节选）　拉萨市人民政府应当对老城区的经营活动进行指导和监督，
对字限定与同案行为核对
-/
def check_f03be32c6508_25 : Rule :=
  ⟨"拉萨市人民政府", false, .regarding, "老城区的经营活动", "进行", "指导和监督"⟩
theorem rule_f03be32c6508_25 (e : Evidence) :
    review check_f03be32c6508_25 e = .matched ↔ confirmed check_f03be32c6508_25 e :=
  matched_iff check_f03be32c6508_25 e
example : tests check_f03be32c6508_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
