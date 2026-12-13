import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湘西土家族苗族自治州农村村民住房建设若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a443da571eb
原文节选
第十一条（节选）　农村村民申请住房建设，有下列情形之一的不予批准：(一)不是本集体经济组织成员的;(二)不符合国土空间规划和村庄规划的;
按引导语核对前两项的归属
-/
def check_26d9d4c6c0ea_11 : Rule :=
  ⟨"农村村民申请住房建设，有下列情形之一的不予批准", .member, "不是本集体经济组织成员的", "不符合国土空间规划和村庄规划的"⟩
theorem rule_26d9d4c6c0ea_11 (e : Evidence) (i : Position) :
    review check_26d9d4c6c0ea_11 e i = .listed ↔
    e.applies check_26d9d4c6c0ea_11 i (words check_26d9d4c6c0ea_11 i) = .yes ∧
    e.fact check_26d9d4c6c0ea_11 i (words check_26d9d4c6c0ea_11 i) = .yes :=
  positive_iff check_26d9d4c6c0ea_11 e i
example : tests check_26d9d4c6c0ea_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第九条（节选）　倡导公民践行下列文明行为：（一）遵守公共礼仪，衣着整洁，用语礼貌，举止得体；（二）绿色出行，绿色办公，低碳生活，垃圾分类；
按引导语核对前两项的归属
-/
def check_41ac4967feaa_9 : Rule :=
  ⟨"倡导公民践行下列文明行为", .member, "遵守公共礼仪，衣着整洁，用语礼貌，举止得体", "绿色出行，绿色办公，低碳生活，垃圾分类"⟩
theorem rule_41ac4967feaa_9 (e : Evidence) (i : Position) :
    review check_41ac4967feaa_9 e i = .listed ↔
    e.applies check_41ac4967feaa_9 i (words check_41ac4967feaa_9 i) = .yes ∧
    e.fact check_41ac4967feaa_9 i (words check_41ac4967feaa_9 i) = .yes :=
  positive_iff check_41ac4967feaa_9 e i
example : tests check_41ac4967feaa_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十二条（节选）　禁止下列影响交通安全的不文明行为：（一）驾驶摩托车、非机动车逆行、闯红灯、不按规定穿行马路；（二）摩托车、电动自行车驾乘人员不按规定佩戴安全头盔；
按引导语核对前两项禁止事项
-/
def check_41ac4967feaa_12 : Rule :=
  ⟨"禁止下列影响交通安全的不文明行为", .ban, "驾驶摩托车、非机动车逆行、闯红灯、不按规定穿行马路", "摩托车、电动自行车驾乘人员不按规定佩戴安全头盔"⟩
theorem rule_41ac4967feaa_12 (e : Evidence) (i : Position) :
    review check_41ac4967feaa_12 e i = .prohibited ↔
    e.applies check_41ac4967feaa_12 i (words check_41ac4967feaa_12 i) = .yes ∧
    e.fact check_41ac4967feaa_12 i (words check_41ac4967feaa_12 i) = .yes :=
  positive_iff check_41ac4967feaa_12 e i
example : tests check_41ac4967feaa_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第三十一条（节选）　【政府及其部门、气象主管机构法律责任】违反本条例规定，州、县（市）人民政府、气象主管机构和其他有关部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制气象灾害防御规划或者气象灾害应急预案的；（二）未按照规定采取气象灾害预防措施的；
按引导语核对前两项的归属
-/
def check_3245bf218c37_31 : Rule :=
  ⟨"【政府及其部门、气象主管机构法律责任】违反本条例规定，州、县（市）人民政府、气象主管机构和其他有关部门及其工作人员，有下列行为之一的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制气象灾害防御规划或者气象灾害应急预案的", "未按照规定采取气象灾害预防措施的"⟩
theorem rule_3245bf218c37_31 (e : Evidence) (i : Position) :
    review check_3245bf218c37_31 e i = .listed ↔
    e.applies check_3245bf218c37_31 i (words check_3245bf218c37_31 i) = .yes ∧
    e.fact check_3245bf218c37_31 i (words check_3245bf218c37_31 i) = .yes :=
  positive_iff check_3245bf218c37_31 e i
example : tests check_3245bf218c37_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十条（节选）　在浦市历史文化名镇保护范围内禁止进行下列活动：（一）开山、采石、采砂、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_e88c8f675ce4_20 : Rule :=
  ⟨"在浦市历史文化名镇保护范围内禁止进行下列活动", .ban, "开山、采石、采砂、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_e88c8f675ce4_20 (e : Evidence) (i : Position) :
    review check_e88c8f675ce4_20 e i = .prohibited ↔
    e.applies check_e88c8f675ce4_20 i (words check_e88c8f675ce4_20 i) = .yes ∧
    e.fact check_e88c8f675ce4_20 i (words check_e88c8f675ce4_20 i) = .yes :=
  positive_iff check_e88c8f675ce4_20 e i
example : tests check_e88c8f675ce4_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第三十条（节选）　在浦市历史文化名镇保护范围内不得从事下列有损环境和影响市容的行为：（一）擅自搭建、堆放、吊挂等；（二）放养家畜、家禽；
按引导语核对前两项禁止事项
-/
def check_e88c8f675ce4_30 : Rule :=
  ⟨"在浦市历史文化名镇保护范围内不得从事下列有损环境和影响市容的行为", .ban, "擅自搭建、堆放、吊挂等", "放养家畜、家禽"⟩
theorem rule_e88c8f675ce4_30 (e : Evidence) (i : Position) :
    review check_e88c8f675ce4_30 e i = .prohibited ↔
    e.applies check_e88c8f675ce4_30 i (words check_e88c8f675ce4_30 i) = .yes ∧
    e.fact check_e88c8f675ce4_30 i (words check_e88c8f675ce4_30 i) = .yes :=
  positive_iff check_e88c8f675ce4_30 e i
example : tests check_e88c8f675ce4_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第六条（节选）　白云山保护区管理机构具体负责白云山保护区的保护管理工作，主要履行下列职责：（一）贯彻执行国家有关自然保护区法律、法规；（二）调查自然资源并建立档案和数据库，组织环境监测；
按引导语核对前两项义务
-/
def check_2b25ea31b048_6 : Rule :=
  ⟨"白云山保护区管理机构具体负责白云山保护区的保护管理工作，主要履行下列职责", .must, "贯彻执行国家有关自然保护区法律、法规", "调查自然资源并建立档案和数据库，组织环境监测"⟩
theorem rule_2b25ea31b048_6 (e : Evidence) (i : Position) :
    review check_2b25ea31b048_6 e i = .fulfilled ↔
    e.applies check_2b25ea31b048_6 i (words check_2b25ea31b048_6 i) = .yes ∧
    e.fact check_2b25ea31b048_6 i (words check_2b25ea31b048_6 i) = .yes :=
  positive_iff check_2b25ea31b048_6 e i
example : tests check_2b25ea31b048_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湘西土家族苗族自治州芙蓉镇历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a96211437452f
原文节选
第十三条（节选）　在芙蓉镇历史文化名镇保护范围内不得从事下列有损环境和影响市容的行为：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、水系、道路等；
按引导语核对前两项禁止事项
-/
def check_b671976286e9_13 : Rule :=
  ⟨"在芙蓉镇历史文化名镇保护范围内不得从事下列有损环境和影响市容的行为", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、水系、道路等"⟩
theorem rule_b671976286e9_13 (e : Evidence) (i : Position) :
    review check_b671976286e9_13 e i = .prohibited ↔
    e.applies check_b671976286e9_13 i (words check_b671976286e9_13 i) = .yes ∧
    e.fact check_b671976286e9_13 i (words check_b671976286e9_13 i) = .yes :=
  positive_iff check_b671976286e9_13 e i
example : tests check_b671976286e9_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
