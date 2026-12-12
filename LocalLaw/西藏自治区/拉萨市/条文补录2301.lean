import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第二十九条（节选）　代表提出法规案，应当同时提出法规草案文本及其说明，并提供必要的相关资料。
并列行为核对
-/
def check_fc288d91b5cd_29 : Rule := ⟨"代表提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的相关资料"⟩
theorem rule_fc288d91b5cd_29 (e : Evidence) :
    review check_fc288d91b5cd_29 e = .met ↔ fulfilled check_fc288d91b5cd_29 e :=
  met_iff check_fc288d91b5cd_29 e
example : tests check_fc288d91b5cd_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十一条（节选）　市人民代表大会换届后，市人民政府应当在两个月内将新一届政府组成部门机构设置情况报市人大常委会备案，并提出新一届政府秘书长、局长、委（办）主任的任命案，
并列行为核对
-/
def check_bf5276af94bf_21 : Rule := ⟨"市人民代表大会换届后，市人民政府", "在两个月内将新一届政府组成部门机构设置情况报市人大常委会备案", .none, "提出新一届政府秘书长、局长、委（办）主任的任命案"⟩
theorem rule_bf5276af94bf_21 (e : Evidence) :
    review check_bf5276af94bf_21 e = .met ↔ fulfilled check_bf5276af94bf_21 e :=
  met_iff check_bf5276af94bf_21 e
example : tests check_bf5276af94bf_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十三条（节选）　常务委员会审议通过的地方性法规，应当依法报西藏自治区人民代表大会常务委员会批准，并按照《拉萨市制定地方性法规条例》的有关规定进行公布。
并列行为核对
-/
def check_53f650789672_43 : Rule := ⟨"常务委员会审议通过的地方性法规，", "依法报西藏自治区人民代表大会常务委员会批准", .none, "按照《拉萨市制定地方性法规条例》的有关规定进行公布"⟩
theorem rule_53f650789672_43 (e : Evidence) :
    review check_53f650789672_43 e = .met ↔ fulfilled check_53f650789672_43 e :=
  met_iff check_53f650789672_43 e
example : tests check_53f650789672_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十八条（节选）　列入会议议程的议案，提案人应当向大会作议案的说明，并提供有关的资料。
并列行为核对
-/
def check_ebd26707a46a_28 : Rule := ⟨"列入会议议程的议案，提案人", "向大会作议案的说明", .none, "提供有关的资料"⟩
theorem rule_ebd26707a46a_28 (e : Evidence) :
    review check_ebd26707a46a_28 e = .met ↔ fulfilled check_ebd26707a46a_28 e :=
  met_iff check_ebd26707a46a_28 e
example : tests check_ebd26707a46a_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十三条（节选）　从事旅游资源开发，应当编制相关专项规划并依法进行环境影响评价，
并列依据核对
-/
def check_f15b0f499e32_13 : Rule := ⟨"从事旅游资源开发，", "编制相关专项规划", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_f15b0f499e32_13 (e : Evidence) :
    review check_f15b0f499e32_13 e = .met ↔ fulfilled check_f15b0f499e32_13 e :=
  met_iff check_f15b0f499e32_13 e
example : tests check_f15b0f499e32_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十七条（节选）　地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的，提案人应当在提请审议前做好协调工作，并作出明确规定。
并列行为核对
-/
def check_44fe35306cd6_17 : Rule := ⟨"地方性法规草案中的执法主体、职责划分、经费保障等重要内容存在较大分歧意见的，提案人", "在提请审议前做好协调工作", .none, "作出明确规定"⟩
theorem rule_44fe35306cd6_17 (e : Evidence) :
    review check_44fe35306cd6_17 e = .met ↔ fulfilled check_44fe35306cd6_17 e :=
  met_iff check_44fe35306cd6_17 e
example : tests check_44fe35306cd6_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十条（节选）　新建、改建、扩建城市公共供水工程应当符合城市供水专项规划和年度建设改造计划，并依法履行基本建设程序。
并列依据核对
-/
def check_5dca7e863091_10 : Rule := ⟨"新建、改建、扩建城市公共供水工程", "符合城市供水专项规划和年度建设改造计划", .legalBasis "依法", "履行基本建设程序"⟩
theorem rule_5dca7e863091_10 (e : Evidence) :
    review check_5dca7e863091_10 e = .met ↔ fulfilled check_5dca7e863091_10 e :=
  met_iff check_5dca7e863091_10 e
example : tests check_5dca7e863091_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十一条（节选）　城市绿化规划，应当确定各类绿地的控制线（以下简称绿线），安排与城市性质、规模和发展需要相适应的绿地面积，合理设置公共绿地、居住区绿地、防护绿地、生产绿地和风景林地等，并实行绿线制度管理。
并列行为核对
-/
def check_e4e2300e5ea0_11 : Rule := ⟨"城市绿化规划，", "确定各类绿地的控制线（以下简称绿线），安排与城市性质、规模和发展需要相适应的绿地面积，合理设置公共绿地、居住区绿地、防护绿地、生产绿地和风景林地等", .none, "实行绿线制度管理"⟩
theorem rule_e4e2300e5ea0_11 (e : Evidence) :
    review check_e4e2300e5ea0_11 e = .met ↔ fulfilled check_e4e2300e5ea0_11 e :=
  met_iff check_e4e2300e5ea0_11 e
example : tests check_e4e2300e5ea0_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十三条（节选）　对于纳入网格化服务管理事项清单的事项，有关业务主管部门应当落实业务指导、提供信息技术支持，并加强工作监督。
并列行为核对
-/
def check_03d3aea62d63_23 : Rule := ⟨"对于纳入网格化服务管理事项清单的事项，有关业务主管部门", "落实业务指导、提供信息技术支持", .none, "加强工作监督"⟩
theorem rule_03d3aea62d63_23 (e : Evidence) :
    review check_03d3aea62d63_23 e = .met ↔ fulfilled check_03d3aea62d63_23 e :=
  met_iff check_03d3aea62d63_23 e
example : tests check_03d3aea62d63_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
