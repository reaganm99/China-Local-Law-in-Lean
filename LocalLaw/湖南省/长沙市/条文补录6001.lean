import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第六条（节选）　公路建设必须统一规划、合理布局，并与土地利用规划、城市规划相协调。
同案两步履行核对
-/
def check_6a80de6dc6a8_6 : Rule :=
  ⟨"公路建设必须", "统一规划、合理布局", "并", "与土地利用规划、城市规划相协调", .must⟩
theorem rule_6a80de6dc6a8_6 (e : Evidence) :
    review check_6a80de6dc6a8_6 e = .met ↔ complete check_6a80de6dc6a8_6 e :=
  met_iff check_6a80de6dc6a8_6 e
example : tests check_6a80de6dc6a8_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第十一条（节选）　相关部门接到举报、投诉后应当及时处理，并将处理情况告知举报人、投诉人。
同案两步履行核对
-/
def check_ec363f4c69fb_11 : Rule :=
  ⟨"相关部门接到举报、投诉后应当", "及时处理", "并", "将处理情况告知举报人、投诉人", .must⟩
theorem rule_ec363f4c69fb_11 (e : Evidence) :
    review check_ec363f4c69fb_11 e = .met ↔ complete check_ec363f4c69fb_11 e :=
  met_iff check_ec363f4c69fb_11 e
example : tests check_ec363f4c69fb_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第二十八条（节选）　区县（市）人民政府及有关主管部门，乡镇人民政府和村民委员会，应当开展村民住宅建设申请资格、批准条件、审批程序、建设要求、责任追究等知识宣传教育，指导村民依法建设住宅。
并列行动分别核对
-/
def check_3b7e8ad42dc8_28 : Rule :=
  ⟨"区县（市）人民政府及有关主管部门，乡镇人民政府和村民委员会，应当", "开展村民住宅建设申请资格、批准条件、审批程序、建设要求、责任追究等知识宣传教育", "", "指导村民依法建设住宅", .must⟩
theorem rule_3b7e8ad42dc8_28 (e : Evidence) :
    review check_3b7e8ad42dc8_28 e = .met ↔ complete check_3b7e8ad42dc8_28 e :=
  met_iff check_3b7e8ad42dc8_28 e
example : tests check_3b7e8ad42dc8_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第九条（节选）　历史文化名城保护专项规划应当注重保护历史文化名城的风貌、格局和环境，并为合理利用创造条件；
同案两步履行核对
-/
def check_8cd18d6a2722_9 : Rule :=
  ⟨"历史文化名城保护专项规划应当", "注重保护历史文化名城的风貌、格局和环境", "并", "为合理利用创造条件", .must⟩
theorem rule_8cd18d6a2722_9 (e : Evidence) :
    review check_8cd18d6a2722_9 e = .met ↔ complete check_8cd18d6a2722_9 e :=
  met_iff check_8cd18d6a2722_9 e
example : tests check_8cd18d6a2722_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第十一条（节选）　规划、建设、文化等行政管理部门应当严格实施历史文化名城保护专项规划，加强对与历史文化名城保护有关的建设项目的审查、监督和对违法建设的查处。
并列行动分别核对
-/
def check_8cd18d6a2722_11 : Rule :=
  ⟨"规划、建设、文化等行政管理部门应当", "严格实施历史文化名城保护专项规划", "", "加强对与历史文化名城保护有关的建设项目的审查、监督和对违法建设的查处", .must⟩
theorem rule_8cd18d6a2722_11 (e : Evidence) :
    review check_8cd18d6a2722_11 e = .met ↔ complete check_8cd18d6a2722_11 e :=
  met_iff check_8cd18d6a2722_11 e
example : tests check_8cd18d6a2722_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第十三条（节选）　新区开发和旧区改造时，配套新建或者改建、扩建的小学校、幼儿园，应当与主体工程同时设计、同时施工，同时验收。
同案两步履行核对
-/
def check_d68ae3c5c176_13 : Rule :=
  ⟨"新区开发和旧区改造时，配套新建或者改建、扩建的小学校、幼儿园，应当", "与主体工程同时设计、同时施工", "同时", "验收", .must⟩
theorem rule_d68ae3c5c176_13 (e : Evidence) :
    review check_d68ae3c5c176_13 e = .met ↔ complete check_d68ae3c5c176_13 e :=
  met_iff check_d68ae3c5c176_13 e
example : tests check_d68ae3c5c176_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十条（节选）　地下管线工程档案必须完整、准确、真实，不得涂改和伪造。
同案履行及禁止核对
-/
def check_d5d0d0730aab_10 : Rule :=
  ⟨"地下管线工程档案必须", "完整、准确、真实", "不得", "涂改和伪造", .mustNot⟩
theorem rule_d5d0d0730aab_10 (e : Evidence) :
    review check_d5d0d0730aab_10 e = .met ↔ complete check_d5d0d0730aab_10 e :=
  met_iff check_d5d0d0730aab_10 e
example : tests check_d5d0d0730aab_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十七条（节选）　城市管理部门应当建立和完善城市管理违法行为举报、投诉制度，向社会公布统一受理举报、投诉的电话、信箱和电子邮箱。
并列行动分别核对
-/
def check_936d43f730bf_37 : Rule :=
  ⟨"城市管理部门应当", "建立和完善城市管理违法行为举报、投诉制度", "", "向社会公布统一受理举报、投诉的电话、信箱和电子邮箱", .must⟩
theorem rule_936d43f730bf_37 (e : Evidence) :
    review check_936d43f730bf_37 e = .met ↔ complete check_936d43f730bf_37 e :=
  met_iff check_936d43f730bf_37 e
example : tests check_936d43f730bf_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第三十一条（节选）　对大围山区域内以宗教活动场所为主要游览内容的景点，浏阳市人民政府应当协调、处理宗教活动场所与环保、文化、旅游等方面的利益关系，保障宗教活动场所正常宗教活动的开展。
并列行动分别核对
-/
def check_23dc8af0ed94_31 : Rule :=
  ⟨"对大围山区域内以宗教活动场所为主要游览内容的景点，浏阳市人民政府应当", "协调、处理宗教活动场所与环保、文化、旅游等方面的利益关系", "", "保障宗教活动场所正常宗教活动的开展", .must⟩
theorem rule_23dc8af0ed94_31 (e : Evidence) :
    review check_23dc8af0ed94_31 e = .met ↔ complete check_23dc8af0ed94_31 e :=
  met_iff check_23dc8af0ed94_31 e
example : tests check_23dc8af0ed94_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十二条（节选）　在用重型柴油车应当按照有关规定逐步安装远程排放监控系统，并与市生态环境主管部门联网。
同案两步履行核对
-/
def check_007f4facfc71_12 : Rule :=
  ⟨"在用重型柴油车应当", "按照有关规定逐步安装远程排放监控系统", "并", "与市生态环境主管部门联网", .must⟩
theorem rule_007f4facfc71_12 (e : Evidence) :
    review check_007f4facfc71_12 e = .met ↔ complete check_007f4facfc71_12 e :=
  met_iff check_007f4facfc71_12 e
example : tests check_007f4facfc71_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十八条（节选）　灰汤地热资源采矿权人应当按照批准的开采方案和保护利用规划进行开采，不得变更井位、热储层和开采限量进行开采。
同案履行及禁止核对
-/
def check_6e79316bbad8_18 : Rule :=
  ⟨"灰汤地热资源采矿权人应当", "按照批准的开采方案和保护利用规划进行开采", "不得", "变更井位、热储层和开采限量进行开采", .mustNot⟩
theorem rule_6e79316bbad8_18 (e : Evidence) :
    review check_6e79316bbad8_18 e = .met ↔ complete check_6e79316bbad8_18 e :=
  met_iff check_6e79316bbad8_18 e
example : tests check_6e79316bbad8_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第二十条（节选）　灰汤地热资源采矿权人应当采用先进设备和工艺进行开采，不得破坏地热资源和有观赏价值的地热地质景观。
同案履行及禁止核对
-/
def check_6e79316bbad8_20 : Rule :=
  ⟨"灰汤地热资源采矿权人应当", "采用先进设备和工艺进行开采", "不得", "破坏地热资源和有观赏价值的地热地质景观", .mustNot⟩
theorem rule_6e79316bbad8_20 (e : Evidence) :
    review check_6e79316bbad8_20 e = .met ↔ complete check_6e79316bbad8_20 e :=
  met_iff check_6e79316bbad8_20 e
example : tests check_6e79316bbad8_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十一条（节选）　在炭河里遗址保护范围及建设控制地带内从事旅游或者其他经营活动，应当符合炭河里遗址保护总体规划，并遵守炭河里遗址保护管理机构的相关规定。
同案两步履行核对
-/
def check_fe561022b93d_31 : Rule :=
  ⟨"在炭河里遗址保护范围及建设控制地带内从事旅游或者其他经营活动，应当", "符合炭河里遗址保护总体规划", "并", "遵守炭河里遗址保护管理机构的相关规定", .must⟩
theorem rule_fe561022b93d_31 (e : Evidence) :
    review check_fe561022b93d_31 e = .met ↔ complete check_fe561022b93d_31 e :=
  met_iff check_fe561022b93d_31 e
example : tests check_fe561022b93d_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第七条（节选）　车站、广场、公园、农贸市场、居民小区等公共场所，应当设置健康教育宣传栏，开展健康知识宣传。
并列行动分别核对
-/
def check_372cb2d91895_7 : Rule :=
  ⟨"车站、广场、公园、农贸市场、居民小区等公共场所，应当", "设置健康教育宣传栏", "", "开展健康知识宣传", .must⟩
theorem rule_372cb2d91895_7 (e : Evidence) :
    review check_372cb2d91895_7 e = .met ↔ complete check_372cb2d91895_7 e :=
  met_iff check_372cb2d91895_7 e
example : tests check_372cb2d91895_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十二条（节选）　新建、改建或者扩建住宅、公共建筑、公共设施等建设项目，应当按照国家有关环境卫生的规定和本市生活垃圾收集设施设计规范配套建设生活垃圾收集设施，并与主体工程同步设计、同步施工、同步交付使用。
同案两步履行核对
-/
def check_9a13eacbc090_12 : Rule :=
  ⟨"新建、改建或者扩建住宅、公共建筑、公共设施等建设项目，应当", "按照国家有关环境卫生的规定和本市生活垃圾收集设施设计规范配套建设生活垃圾收集设施", "并", "与主体工程同步设计、同步施工、同步交付使用", .must⟩
theorem rule_9a13eacbc090_12 (e : Evidence) :
    review check_9a13eacbc090_12 e = .met ↔ complete check_9a13eacbc090_12 e :=
  met_iff check_9a13eacbc090_12 e
example : tests check_9a13eacbc090_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第七条（节选）　轨道交通线网专项规划应当以国土空间总体规划为依据，并与其他专项规划相衔接。
同案两步履行核对
-/
def check_22e2bec29548_7 : Rule :=
  ⟨"轨道交通线网专项规划应当", "以国土空间总体规划为依据", "并", "与其他专项规划相衔接", .must⟩
theorem rule_22e2bec29548_7 (e : Evidence) :
    review check_22e2bec29548_7 e = .met ↔ complete check_22e2bec29548_7 e :=
  met_iff check_22e2bec29548_7 e
example : tests check_22e2bec29548_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第六十四条（节选）　轨道交通建设单位、运营单位对可能危害轨道交通设施及安全运营的行为应当及时制止，并报告有关行政主管部门及时处置。
同案两步履行核对
-/
def check_22e2bec29548_64 : Rule :=
  ⟨"轨道交通建设单位、运营单位对可能危害轨道交通设施及安全运营的行为应当", "及时制止", "并", "报告有关行政主管部门及时处置", .must⟩
theorem rule_22e2bec29548_64 (e : Evidence) :
    review check_22e2bec29548_64 e = .met ↔ complete check_22e2bec29548_64 e :=
  met_iff check_22e2bec29548_64 e
example : tests check_22e2bec29548_64 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第三十条（节选）　在长沙铜官窑遗址保护范围和建设控制地带内从事旅游或者其他经营活动，应当符合长沙铜官窑遗址保护总体规划，并遵守长沙铜官窑遗址保护管理机构的相关规定。
同案两步履行核对
-/
def check_ccf8c61819f7_30 : Rule :=
  ⟨"在长沙铜官窑遗址保护范围和建设控制地带内从事旅游或者其他经营活动，应当", "符合长沙铜官窑遗址保护总体规划", "并", "遵守长沙铜官窑遗址保护管理机构的相关规定", .must⟩
theorem rule_ccf8c61819f7_30 (e : Evidence) :
    review check_ccf8c61819f7_30 e = .met ↔ complete check_ccf8c61819f7_30 e :=
  met_iff check_ccf8c61819f7_30 e
example : tests check_ccf8c61819f7_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
