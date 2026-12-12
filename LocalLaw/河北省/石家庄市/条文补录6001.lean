import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十四条（节选）　新建、改建、扩建医院、车站以及其他客流集中的公共场所，应当在项目用地范围内规划停车落客区，并与主体工程同时交付使用。
同案两步履行核对
-/
def check_b966712276a8_14 : Rule :=
  ⟨"新建、改建、扩建医院、车站以及其他客流集中的公共场所，应当", "在项目用地范围内规划停车落客区", "并", "与主体工程同时交付使用", .must⟩
theorem rule_b966712276a8_14 (e : Evidence) :
    review check_b966712276a8_14 e = .met ↔ complete check_b966712276a8_14 e :=
  met_iff check_b966712276a8_14 e
example : tests check_b966712276a8_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十八条（节选）　档案内容的记载应当及时、完整和准确，不得随意更改。
同案履行及禁止核对
-/
def check_4f130a964b2d_28 : Rule :=
  ⟨"档案内容的记载应当", "及时、完整和准确", "不得", "随意更改", .mustNot⟩
theorem rule_4f130a964b2d_28 (e : Evidence) :
    review check_4f130a964b2d_28 e = .met ↔ complete check_4f130a964b2d_28 e :=
  met_iff check_4f130a964b2d_28 e
example : tests check_4f130a964b2d_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二十九条（节选）　跨越、穿越城市排水沟渠等防洪设施架设、埋设管线或者修建构筑物的，建设单位组织施工前应当依法经有关部门审查同意，并符合国家和本省有关规定和技术要求。
同案两步履行核对
-/
def check_58a254635a00_29 : Rule :=
  ⟨"跨越、穿越城市排水沟渠等防洪设施架设、埋设管线或者修建构筑物的，建设单位组织施工前应当", "依法经有关部门审查同意", "并", "符合国家和本省有关规定和技术要求", .must⟩
theorem rule_58a254635a00_29 (e : Evidence) :
    review check_58a254635a00_29 e = .met ↔ complete check_58a254635a00_29 e :=
  met_iff check_58a254635a00_29 e
example : tests check_58a254635a00_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十四条（节选）　有关单位或者个人对水行政监督检查人员的监督检查工作应当给予配合，不得拒绝或者阻碍水行政监督检查人员依法执行职务。
同案履行及禁止核对
-/
def check_c434f227a4e4_44 : Rule :=
  ⟨"有关单位或者个人对水行政监督检查人员的监督检查工作应当", "给予配合", "不得", "拒绝或者阻碍水行政监督检查人员依法执行职务", .mustNot⟩
theorem rule_c434f227a4e4_44 (e : Evidence) :
    review check_c434f227a4e4_44 e = .met ↔ complete check_c434f227a4e4_44 e :=
  met_iff check_c434f227a4e4_44 e
example : tests check_c434f227a4e4_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第三十一条（节选）　在跨行政区域的河道左右岸或者上下游十公里范围内单方面进行引水、阻水、蓄水、排水、河道整治等工程建设，有关各方应当达成协议并经共同的上一级水行政主管部门批准，不得单方面改变河道水流的现状。
同案履行及禁止核对
-/
def check_9f9076951686_31 : Rule :=
  ⟨"在跨行政区域的河道左右岸或者上下游十公里范围内单方面进行引水、阻水、蓄水、排水、河道整治等工程建设，有关各方应当", "达成协议并经共同的上一级水行政主管部门批准", "不得", "单方面改变河道水流的现状", .mustNot⟩
theorem rule_9f9076951686_31 (e : Evidence) :
    review check_9f9076951686_31 e = .met ↔ complete check_9f9076951686_31 e :=
  met_iff check_9f9076951686_31 e
example : tests check_9f9076951686_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十五条（节选）　外埠（含进口）肉品在本市销售，应当符合国家法律、法规和本条例的有关规定，并纳入本市肉品质量安全追溯系统管理。
同案两步履行核对
-/
def check_05399d7e0318_25 : Rule :=
  ⟨"外埠（含进口）肉品在本市销售，应当", "符合国家法律、法规和本条例的有关规定", "并", "纳入本市肉品质量安全追溯系统管理", .must⟩
theorem rule_05399d7e0318_25 (e : Evidence) :
    review check_05399d7e0318_25 e = .met ↔ complete check_05399d7e0318_25 e :=
  met_iff check_05399d7e0318_25 e
example : tests check_05399d7e0318_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第九条（节选）　市人民政府有关部门、市轨道交通管理机构及轨道交通经营单位应当利用广播电视、新闻出版、网络等媒体，做好轨道交通的宣传和教育工作。
并列行动分别核对
-/
def check_a4c2352d23d0_9 : Rule :=
  ⟨"市人民政府有关部门、市轨道交通管理机构及轨道交通经营单位应当", "利用广播电视、新闻出版、网络等媒体", "", "做好轨道交通的宣传和教育工作", .must⟩
theorem rule_a4c2352d23d0_9 (e : Evidence) :
    review check_a4c2352d23d0_9 e = .met ↔ complete check_a4c2352d23d0_9 e :=
  met_iff check_a4c2352d23d0_9 e
example : tests check_a4c2352d23d0_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
