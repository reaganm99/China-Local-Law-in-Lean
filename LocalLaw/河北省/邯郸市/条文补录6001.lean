import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第四条（节选）　城乡规划的编制应当依据国民经济和社会发展规划，并与土地利用总体规划相衔接。
同案两步履行核对
-/
def check_9bed9089730c_4 : Rule :=
  ⟨"城乡规划的编制应当", "依据国民经济和社会发展规划", "并", "与土地利用总体规划相衔接", .must⟩
theorem rule_9bed9089730c_4 (e : Evidence) :
    review check_9bed9089730c_4 e = .met ↔ complete check_9bed9089730c_4 e :=
  met_iff check_9bed9089730c_4 e
example : tests check_9bed9089730c_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第十三条（节选）　城市供水工程的新建、扩建、改建应当按照城市供水发展规划和年度建设计划进行，并按法定的审批权限和程序办理相关的手续。
同案两步履行核对
-/
def check_fa176c358cbc_13 : Rule :=
  ⟨"城市供水工程的新建、扩建、改建应当", "按照城市供水发展规划和年度建设计划进行", "并", "按法定的审批权限和程序办理相关的手续", .must⟩
theorem rule_fa176c358cbc_13 (e : Evidence) :
    review check_fa176c358cbc_13 e = .met ↔ complete check_fa176c358cbc_13 e :=
  met_iff check_fa176c358cbc_13 e
example : tests check_fa176c358cbc_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十条（节选）　进入城镇的机动车辆应当保持车身整洁，不得带泥行驶。
同案履行及禁止核对
-/
def check_2b7615f24642_50 : Rule :=
  ⟨"进入城镇的机动车辆应当", "保持车身整洁", "不得", "带泥行驶", .mustNot⟩
theorem rule_2b7615f24642_50 (e : Evidence) :
    review check_2b7615f24642_50 e = .met ↔ complete check_2b7615f24642_50 e :=
  met_iff check_2b7615f24642_50 e
example : tests check_2b7615f24642_50 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第十五条（节选）　建筑施工应当符合有关技术规定，并且使用符合工程质量要求的建筑材料和建筑构件。
同案两步履行核对
-/
def check_77217e2e99d3_15 : Rule :=
  ⟨"建筑施工应当", "符合有关技术规定", "并且", "使用符合工程质量要求的建筑材料和建筑构件", .must⟩
theorem rule_77217e2e99d3_15 (e : Evidence) :
    review check_77217e2e99d3_15 e = .met ↔ complete check_77217e2e99d3_15 e :=
  met_iff check_77217e2e99d3_15 e
example : tests check_77217e2e99d3_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第二十九条（节选）　村域内的古树名木，应当建设围护栏或者砌石等保护设施，并且设置标识牌。
同案两步履行核对
-/
def check_77217e2e99d3_29 : Rule :=
  ⟨"村域内的古树名木，应当", "建设围护栏或者砌石等保护设施", "并且", "设置标识牌", .must⟩
theorem rule_77217e2e99d3_29 (e : Evidence) :
    review check_77217e2e99d3_29 e = .met ↔ complete check_77217e2e99d3_29 e :=
  met_iff check_77217e2e99d3_29 e
example : tests check_77217e2e99d3_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十三条（节选）　编制河道治理规划，应当充分考虑洪涝规律和上下游、左右岸的关系以及国民经济对防洪的要求，并与国土规划、城乡建设规划和土地利用总体规划相协调。
同案两步履行核对
-/
def check_5c1e708df34f_13 : Rule :=
  ⟨"编制河道治理规划，应当", "充分考虑洪涝规律和上下游、左右岸的关系以及国民经济对防洪的要求", "并", "与国土规划、城乡建设规划和土地利用总体规划相协调", .must⟩
theorem rule_5c1e708df34f_13 (e : Evidence) :
    review check_5c1e708df34f_13 e = .met ↔ complete check_5c1e708df34f_13 e :=
  met_iff check_5c1e708df34f_13 e
example : tests check_5c1e708df34f_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第五条（节选）　预防职务犯罪工作，应当遵守国家的法律、法规，保障预防单位正常的工作秩序和生产、经营活动。
并列行动分别核对
-/
def check_a6cfcb8bb40d_5 : Rule :=
  ⟨"预防职务犯罪工作，应当", "遵守国家的法律、法规", "", "保障预防单位正常的工作秩序和生产、经营活动", .must⟩
theorem rule_a6cfcb8bb40d_5 (e : Evidence) :
    review check_a6cfcb8bb40d_5 e = .met ↔ complete check_a6cfcb8bb40d_5 e :=
  met_iff check_a6cfcb8bb40d_5 e
example : tests check_a6cfcb8bb40d_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《邯郸市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb
原文节选
第十一条（节选）　新闻媒体应当宣传国家关于预防和打击职务犯罪的法律、法规和政策，开展预防职务犯罪的舆论监督。
并列行动分别核对
-/
def check_a6cfcb8bb40d_11 : Rule :=
  ⟨"新闻媒体应当", "宣传国家关于预防和打击职务犯罪的法律、法规和政策", "", "开展预防职务犯罪的舆论监督", .must⟩
theorem rule_a6cfcb8bb40d_11 (e : Evidence) :
    review check_a6cfcb8bb40d_11 e = .met ↔ complete check_a6cfcb8bb40d_11 e :=
  met_iff check_a6cfcb8bb40d_11 e
example : tests check_a6cfcb8bb40d_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
