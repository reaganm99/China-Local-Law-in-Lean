import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第三十二条（节选）　旗县级以上人民政府及其有关部门应当保护和合理开发利用地方中药药材资源，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee63266b09b3_32 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府及其有关部门", "", "保护和合理开发利用地方中药药材资源", .duty⟩
theorem rule_ee63266b09b3_32 (e : Evidence) :
    review check_ee63266b09b3_32 e = outcome check_ee63266b09b3_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee63266b09b3_32.context = .yes ∧ e.party check_ee63266b09b3_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee63266b09b3_32.action = .yes ∧ qualification check_ee63266b09b3_32 e = .yes :=
  review_iff check_ee63266b09b3_32 e
example : tests check_ee63266b09b3_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第二条（节选）　本条例适用于自治区行政区域内依法应当设立职工董事、职工监事的有限责任公司和股份有限公司。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_71d722be9832_2 : Rule :=
  ⟨"本条例适用于自治区行政区域内依法", "本分句依上下文确定的适用主体", "", "设立职工董事、职工监事的有限责任公司和股份有限公司", .duty⟩
theorem rule_71d722be9832_2 (e : Evidence) :
    review check_71d722be9832_2 e = outcome check_71d722be9832_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_71d722be9832_2.context = .yes ∧ e.party check_71d722be9832_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71d722be9832_2.action = .yes ∧ qualification check_71d722be9832_2 e = .yes :=
  review_iff check_71d722be9832_2 e
example : tests check_71d722be9832_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第十六条（节选）　经营、推广通过审定、登记和认定的农作物品种，应当使用审定、登记和认定公告确定的品种名称。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5708e579131_16 : Rule :=
  ⟨"经营、推广通过审定、登记和认定的农作物品种，", "本分句依上下文确定的适用主体", "", "使用审定、登记和认定公告确定的品种名称", .duty⟩
theorem rule_f5708e579131_16 (e : Evidence) :
    review check_f5708e579131_16 e = outcome check_f5708e579131_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5708e579131_16.context = .yes ∧ e.party check_f5708e579131_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5708e579131_16.action = .yes ∧ qualification check_f5708e579131_16 e = .yes :=
  review_iff check_f5708e579131_16 e
example : tests check_f5708e579131_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第三十九条（节选）　跨统筹地区流动的，其职工基本医疗保险关系可以随本人转移接续，职工基本医疗保险缴费年限累计计算。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0900a18a86fb_39 : Rule :=
  ⟨"跨统筹地区流动的，其职工基本医疗保险关系", "本分句依上下文确定的适用主体", "", "随本人转移接续，职工基本医疗保险缴费年限累计计算", .choice⟩
theorem rule_0900a18a86fb_39 (e : Evidence) :
    review check_0900a18a86fb_39 e = outcome check_0900a18a86fb_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0900a18a86fb_39.context = .yes ∧ e.party check_0900a18a86fb_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0900a18a86fb_39.action = .yes ∧ qualification check_0900a18a86fb_39 e = .yes :=
  review_iff check_0900a18a86fb_39 e
example : tests check_0900a18a86fb_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二十七条（节选）　禁止乳制品生产者、生鲜乳收购者等实施达成垄断协议或者滥用市场支配地位，以及具有或者可能具有排除、限制竞争效果的经营者集中等垄断行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2c16d4a8301a_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "乳制品生产者、生鲜乳收购者等实施达成垄断协议或者滥用市场支配地位，以及具有或者可能具有排除、限制竞争效果的经营者集中等垄断行为", .ban⟩
theorem rule_2c16d4a8301a_27 (e : Evidence) :
    review check_2c16d4a8301a_27 e = outcome check_2c16d4a8301a_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c16d4a8301a_27.context = .yes ∧ e.party check_2c16d4a8301a_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c16d4a8301a_27.action = .yes ∧ qualification check_2c16d4a8301a_27 e = .yes :=
  review_iff check_2c16d4a8301a_27 e
example : tests check_2c16d4a8301a_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第五十条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2e018201071f_50 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_2e018201071f_50 (e : Evidence) :
    review check_2e018201071f_50 e = outcome check_2e018201071f_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e018201071f_50.context = .yes ∧ e.party check_2e018201071f_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e018201071f_50.action = .yes ∧ qualification check_2e018201071f_50 e = .yes :=
  review_iff check_2e018201071f_50 e
example : tests check_2e018201071f_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十条（节选）　不得以风俗习惯、婚姻状况等为由，非法剥夺妇女依法享有的继承权。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f4b089e6a679_50 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以风俗习惯、婚姻状况等为由，非法剥夺妇女依法享有的继承权", .ban⟩
theorem rule_f4b089e6a679_50 (e : Evidence) :
    review check_f4b089e6a679_50 e = outcome check_f4b089e6a679_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4b089e6a679_50.context = .yes ∧ e.party check_f4b089e6a679_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4b089e6a679_50.action = .yes ∧ qualification check_f4b089e6a679_50 e = .yes :=
  review_iff check_f4b089e6a679_50 e
example : tests check_f4b089e6a679_50 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十八条（节选）　医疗机构调配药品的工具、包装材料、容器和工作环境，应当符合卫生要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a3bd5ca8520a_18 : Rule :=
  ⟨"医疗机构调配药品的工具、包装材料、容器和工作环境，", "本分句依上下文确定的适用主体", "", "符合卫生要求", .duty⟩
theorem rule_a3bd5ca8520a_18 (e : Evidence) :
    review check_a3bd5ca8520a_18 e = outcome check_a3bd5ca8520a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3bd5ca8520a_18.context = .yes ∧ e.party check_a3bd5ca8520a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3bd5ca8520a_18.action = .yes ∧ qualification check_a3bd5ca8520a_18 e = .yes :=
  review_iff check_a3bd5ca8520a_18 e
example : tests check_a3bd5ca8520a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五十四条（节选）　未经许可，占用道路从事摆摊设点、堆物作业等妨碍通行的活动，公安机关交通管理部门应当责令其消除道路交通安全违法行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01492ff1935c_54 : Rule :=
  ⟨"未经许可，占用道路从事摆摊设点、堆物作业等妨碍通行的活动", "公安机关交通管理部门", "", "责令其消除道路交通安全违法行为", .duty⟩
theorem rule_01492ff1935c_54 (e : Evidence) :
    review check_01492ff1935c_54 e = outcome check_01492ff1935c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_01492ff1935c_54.context = .yes ∧ e.party check_01492ff1935c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01492ff1935c_54.action = .yes ∧ qualification check_01492ff1935c_54 e = .yes :=
  review_iff check_01492ff1935c_54 e
example : tests check_01492ff1935c_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当教育引导未成年人践行社会主义核心价值观，深化爱国主义、集体主义、社会主义教育，着力培养担当民族复兴大任的时代新人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育引导未成年人践行社会主义核心价值观，深化爱国主义、集体主义、社会主义教育，着力培养担当民族复兴大任的时代新人", .duty⟩
theorem rule_96cd3e3aa08c_10 (e : Evidence) :
    review check_96cd3e3aa08c_10 e = outcome check_96cd3e3aa08c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_10.context = .yes ∧ e.party check_96cd3e3aa08c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_10.action = .yes ∧ qualification check_96cd3e3aa08c_10 e = .yes :=
  review_iff check_96cd3e3aa08c_10 e
example : tests check_96cd3e3aa08c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当教育引导未成年人传承中华民族优秀传统文化，弘扬自强不息、厚德载物、讲信修睦、亲仁善邻等精神，坚定历史自信、文化自信。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育引导未成年人传承中华民族优秀传统文化，弘扬自强不息、厚德载物、讲信修睦、亲仁善邻等精神，坚定历史自信、文化自信", .duty⟩
theorem rule_96cd3e3aa08c_11 (e : Evidence) :
    review check_96cd3e3aa08c_11 e = outcome check_96cd3e3aa08c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_11.context = .yes ∧ e.party check_96cd3e3aa08c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_11.action = .yes ∧ qualification check_96cd3e3aa08c_11 e = .yes :=
  review_iff check_96cd3e3aa08c_11 e
example : tests check_96cd3e3aa08c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当树立良好家风，教育未成年人尊老爱幼、男女平等、夫妻和睦、勤俭节约、热爱劳动、睦邻友好，引导未成年人传承仁爱孝悌、谦和好礼、诚信知报、笃实宽厚等中华民族传统美德。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立良好家风，教育未成年人尊老爱幼、男女平等、夫妻和睦、勤俭节约、热爱劳动、睦邻友好，引导未成年人传承仁爱孝悌、谦和好礼、诚信知报、笃实宽厚等中华民族传统美德", .duty⟩
theorem rule_96cd3e3aa08c_12 (e : Evidence) :
    review check_96cd3e3aa08c_12 e = outcome check_96cd3e3aa08c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_12.context = .yes ∧ e.party check_96cd3e3aa08c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_12.action = .yes ∧ qualification check_96cd3e3aa08c_12 e = .yes :=
  review_iff check_96cd3e3aa08c_12 e
example : tests check_96cd3e3aa08c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当营造良好家庭环境，构建文明、和睦的家庭关系，践行忠诚相爱、亲情陪伴、终身学习、绿色生态等现代家庭理念,满足未成年人身心发展需要，培养未成年人良好行为习惯和健康生活方式，提高未成年人的安全意识和自救自护能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "营造良好家庭环境，构建文明、和睦的家庭关系，践行忠诚相爱、亲情陪伴、终身学习、绿色生态等现代家庭理念,满足未成年人身心发展需要，培养未成年人良好行为习惯和健康生活方式，提高未成年人的安全意识和自救自护能力", .duty⟩
theorem rule_96cd3e3aa08c_13 (e : Evidence) :
    review check_96cd3e3aa08c_13 e = outcome check_96cd3e3aa08c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_13.context = .yes ∧ e.party check_96cd3e3aa08c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_13.action = .yes ∧ qualification check_96cd3e3aa08c_13 e = .yes :=
  review_iff check_96cd3e3aa08c_13 e
example : tests check_96cd3e3aa08c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十四条（节选）　未成年人的父母或者其他监护人应当发挥榜样和示范作用，加强自身道德修养,增强法治观念,提升文明素养，培养健康良好的兴趣爱好，推动形成爱国爱家、相亲相爱、向上向善、共建共享的社会主义家庭文明新风尚。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_14 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "发挥榜样和示范作用，加强自身道德修养,增强法治观念,提升文明素养，培养健康良好的兴趣爱好，推动形成爱国爱家、相亲相爱、向上向善、共建共享的社会主义家庭文明新风尚", .duty⟩
theorem rule_96cd3e3aa08c_14 (e : Evidence) :
    review check_96cd3e3aa08c_14 e = outcome check_96cd3e3aa08c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_14.context = .yes ∧ e.party check_96cd3e3aa08c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_14.action = .yes ∧ qualification check_96cd3e3aa08c_14 e = .yes :=
  review_iff check_96cd3e3aa08c_14 e
example : tests check_96cd3e3aa08c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当培养未成年人生态文明意识，树立珍惜资源、保护自然、与自然和谐相处的观念，自觉养成健康文明、绿色低碳的良好生活习惯。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "培养未成年人生态文明意识，树立珍惜资源、保护自然、与自然和谐相处的观念，自觉养成健康文明、绿色低碳的良好生活习惯", .duty⟩
theorem rule_96cd3e3aa08c_15 (e : Evidence) :
    review check_96cd3e3aa08c_15 e = outcome check_96cd3e3aa08c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_15.context = .yes ∧ e.party check_96cd3e3aa08c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_15.action = .yes ∧ qualification check_96cd3e3aa08c_15 e = .yes :=
  review_iff check_96cd3e3aa08c_15 e
example : tests check_96cd3e3aa08c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十六条（节选）　未成年人的父母或者其他监护人应当培养未成年人良好运动习惯，合理安排作息，引导未成年人科学用眼护眼,增强未成年人身体素质。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_16 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "培养未成年人良好运动习惯，合理安排作息，引导未成年人科学用眼护眼,增强未成年人身体素质", .duty⟩
theorem rule_96cd3e3aa08c_16 (e : Evidence) :
    review check_96cd3e3aa08c_16 e = outcome check_96cd3e3aa08c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_16.context = .yes ∧ e.party check_96cd3e3aa08c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_16.action = .yes ∧ qualification check_96cd3e3aa08c_16 e = .yes :=
  review_iff check_96cd3e3aa08c_16 e
example : tests check_96cd3e3aa08c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十七条（节选）　未成年人的父母或者其他监护人应当关注未成年人心理健康，教导其珍爱生命，引导其正确对待挫折与压力，提高心理调适能力和社会交往能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_17 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "关注未成年人心理健康，教导其珍爱生命，引导其正确对待挫折与压力，提高心理调适能力和社会交往能力", .duty⟩
theorem rule_96cd3e3aa08c_17 (e : Evidence) :
    review check_96cd3e3aa08c_17 e = outcome check_96cd3e3aa08c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_17.context = .yes ∧ e.party check_96cd3e3aa08c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_17.action = .yes ∧ qualification check_96cd3e3aa08c_17 e = .yes :=
  review_iff check_96cd3e3aa08c_17 e
example : tests check_96cd3e3aa08c_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十八条（节选）　未成年人的父母或者其他监护人应当帮助未成年人增强网上信息识别和自我防范意识，提高网络学习交流能力，引导其养成良好用网习惯，预防沉迷网络，自觉抵制网络不文明行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_18 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "帮助未成年人增强网上信息识别和自我防范意识，提高网络学习交流能力，引导其养成良好用网习惯，预防沉迷网络，自觉抵制网络不文明行为", .duty⟩
theorem rule_96cd3e3aa08c_18 (e : Evidence) :
    review check_96cd3e3aa08c_18 e = outcome check_96cd3e3aa08c_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_18.context = .yes ∧ e.party check_96cd3e3aa08c_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_18.action = .yes ∧ qualification check_96cd3e3aa08c_18 e = .yes :=
  review_iff check_96cd3e3aa08c_18 e
example : tests check_96cd3e3aa08c_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第十九条（节选）　未成年人的父母或者其他监护人应当尊重未成年人的身心发展规律和个体差异，帮助未成年人树立正确的成才观，引导其培养广泛兴趣爱好、健康审美追求和良好学习习惯，增强科学探索精神、创新意识和能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_19 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "尊重未成年人的身心发展规律和个体差异，帮助未成年人树立正确的成才观，引导其培养广泛兴趣爱好、健康审美追求和良好学习习惯，增强科学探索精神、创新意识和能力", .duty⟩
theorem rule_96cd3e3aa08c_19 (e : Evidence) :
    review check_96cd3e3aa08c_19 e = outcome check_96cd3e3aa08c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_19.context = .yes ∧ e.party check_96cd3e3aa08c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_19.action = .yes ∧ qualification check_96cd3e3aa08c_19 e = .yes :=
  review_iff check_96cd3e3aa08c_19 e
example : tests check_96cd3e3aa08c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第二十一条（节选）　未成年人的父母或者其他监护人应当增加陪伴时间、提高陪伴质量，参与亲子阅读、体育锻炼、劳动实践、志愿服务等亲子陪伴活动，通过家庭会议、谈心交心、通信通讯等方式加强与未成年人的思想沟通和情感交流。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_96cd3e3aa08c_21 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "增加陪伴时间、提高陪伴质量，参与亲子阅读、体育锻炼、劳动实践、志愿服务等亲子陪伴活动，通过家庭会议、谈心交心、通信通讯等方式加强与未成年人的思想沟通和情感交流", .duty⟩
theorem rule_96cd3e3aa08c_21 (e : Evidence) :
    review check_96cd3e3aa08c_21 e = outcome check_96cd3e3aa08c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_96cd3e3aa08c_21.context = .yes ∧ e.party check_96cd3e3aa08c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96cd3e3aa08c_21.action = .yes ∧ qualification check_96cd3e3aa08c_21 e = .yes :=
  review_iff check_96cd3e3aa08c_21 e
example : tests check_96cd3e3aa08c_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十一条（节选）　符合条件的，可以认定为产教融合型企业，按照国家有关规定给予支持。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3f9693070ff_71 : Rule :=
  ⟨"符合条件的，", "本分句依上下文确定的适用主体", "", "认定为产教融合型企业，按照国家有关规定给予支持", .choice⟩
theorem rule_b3f9693070ff_71 (e : Evidence) :
    review check_b3f9693070ff_71 e = outcome check_b3f9693070ff_71.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3f9693070ff_71.context = .yes ∧ e.party check_b3f9693070ff_71.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3f9693070ff_71.action = .yes ∧ qualification check_b3f9693070ff_71 e = .yes :=
  review_iff check_b3f9693070ff_71 e
example : tests check_b3f9693070ff_71 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第七十三条（节选）　地方各级人民政府可以采取购买服务、助学贷款贴息和风险补偿、奖助学金等措施对民办职业学校和职业培训机构予以扶持;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b3f9693070ff_73 : Rule :=
  ⟨"本条适用范围与共同条件", "地方各级人民政府", "", "采取购买服务、助学贷款贴息和风险补偿、奖助学金等措施对民办职业学校和职业培训机构予以扶持", .choice⟩
theorem rule_b3f9693070ff_73 (e : Evidence) :
    review check_b3f9693070ff_73 e = outcome check_b3f9693070ff_73.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3f9693070ff_73.context = .yes ∧ e.party check_b3f9693070ff_73.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3f9693070ff_73.action = .yes ∧ qualification check_b3f9693070ff_73 e = .yes :=
  review_iff check_b3f9693070ff_73 e
example : tests check_b3f9693070ff_73 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当对未成年人进行防触电、防溺水、防火灾、防欺凌、防诈骗、防拐卖、防动物伤害、防性侵、安全出行等方面的教育和指导，帮助其掌握安全知识和应对危险技能，增强其自我保护的意识和能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_061993441a02_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "对未成年人进行防触电、防溺水、防火灾、防欺凌、防诈骗、防拐卖、防动物伤害、防性侵、安全出行等方面的教育和指导，帮助其掌握安全知识和应对危险技能，增强其自我保护的意识和能力", .duty⟩
theorem rule_061993441a02_15 (e : Evidence) :
    review check_061993441a02_15 e = outcome check_061993441a02_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_15.context = .yes ∧ e.party check_061993441a02_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_15.action = .yes ∧ qualification check_061993441a02_15 e = .yes :=
  review_iff check_061993441a02_15 e
example : tests check_061993441a02_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第四十四条（节选）　未成年人的父母或者其他监护人应当严格管理网络支付账户、网络游戏注册账号，避免未成年人使用成年人网络支付账户、网络游戏注册账号进行网络消费或者娱乐。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_061993441a02_44 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "严格管理网络支付账户、网络游戏注册账号，避免未成年人使用成年人网络支付账户、网络游戏注册账号进行网络消费或者娱乐", .duty⟩
theorem rule_061993441a02_44 (e : Evidence) :
    review check_061993441a02_44 e = outcome check_061993441a02_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_061993441a02_44.context = .yes ∧ e.party check_061993441a02_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_061993441a02_44.action = .yes ∧ qualification check_061993441a02_44 e = .yes :=
  review_iff check_061993441a02_44 e
example : tests check_061993441a02_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十七条（节选）　禁止在非林木种子生产基地和劣质林内及劣质母树上采集林木种子。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_740fc5c5dd7d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在非林木种子生产基地和劣质林内及劣质母树上采集林木种子", .ban⟩
theorem rule_740fc5c5dd7d_17 (e : Evidence) :
    review check_740fc5c5dd7d_17 e = outcome check_740fc5c5dd7d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_740fc5c5dd7d_17.context = .yes ∧ e.party check_740fc5c5dd7d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_740fc5c5dd7d_17.action = .yes ∧ qualification check_740fc5c5dd7d_17 e = .yes :=
  review_iff check_740fc5c5dd7d_17 e
example : tests check_740fc5c5dd7d_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第四十五条（节选）　执行跨盟市森林草原火灾扑救任务的，应当服从自治区森林草原防火指挥机构的统一指挥和调动。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_462d6246078b_45 : Rule :=
  ⟨"执行跨盟市森林草原火灾扑救任务的，", "本分句依上下文确定的适用主体", "", "服从自治区森林草原防火指挥机构的统一指挥和调动", .duty⟩
theorem rule_462d6246078b_45 (e : Evidence) :
    review check_462d6246078b_45 e = outcome check_462d6246078b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_462d6246078b_45.context = .yes ∧ e.party check_462d6246078b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_462d6246078b_45.action = .yes ∧ qualification check_462d6246078b_45 e = .yes :=
  review_iff check_462d6246078b_45 e
example : tests check_462d6246078b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第二十七条（节选）　旗县级以上人民政府及农牧主管部门应当推广先进适用的农业技术，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a1bf5b9fc344_27 : Rule :=
  ⟨"本条适用范围与共同条件", "旗县级以上人民政府及农牧主管部门", "", "推广先进适用的农业技术", .duty⟩
theorem rule_a1bf5b9fc344_27 (e : Evidence) :
    review check_a1bf5b9fc344_27 e = outcome check_a1bf5b9fc344_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1bf5b9fc344_27.context = .yes ∧ e.party check_a1bf5b9fc344_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1bf5b9fc344_27.action = .yes ∧ qualification check_a1bf5b9fc344_27 e = .yes :=
  review_iff check_a1bf5b9fc344_27 e
example : tests check_a1bf5b9fc344_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十条（节选）　维护国家政治安全应当坚决抵制和依法追究一切否定、反对中国共产党的领导、国家的根本政治制度、基本政治制度的言论和行为。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18b607b76238_10 : Rule :=
  ⟨"维护国家政治安全", "本分句依上下文确定的适用主体", "", "坚决抵制和依法追究一切否定、反对中国共产党的领导、国家的根本政治制度、基本政治制度的言论和行为", .duty⟩
theorem rule_18b607b76238_10 (e : Evidence) :
    review check_18b607b76238_10 e = outcome check_18b607b76238_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_10.context = .yes ∧ e.party check_18b607b76238_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_10.action = .yes ∧ qualification check_18b607b76238_10 e = .yes :=
  review_iff check_18b607b76238_10 e
example : tests check_18b607b76238_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
原文节选
第十九条（节选）　任何组织和个人使用网络应当遵守宪法法律，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18b607b76238_19 : Rule :=
  ⟨"任何组织和个人使用网络", "本分句依上下文确定的适用主体", "", "遵守宪法法律", .duty⟩
theorem rule_18b607b76238_19 (e : Evidence) :
    review check_18b607b76238_19 e = outcome check_18b607b76238_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b607b76238_19.context = .yes ∧ e.party check_18b607b76238_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b607b76238_19.action = .yes ∧ qualification check_18b607b76238_19 e = .yes :=
  review_iff check_18b607b76238_19 e
example : tests check_18b607b76238_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三十九条（节选）　食品安全监督管理、卫生健康、城市管理行政执法部门等有关部门在履行监督管理职责时，应当严格、规范、公正、文明执法，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c1b0e5c5225_39 : Rule :=
  ⟨"食品安全监督管理、卫生健康、城市管理行政执法部门等有关部门在履行监督管理职责时，", "本分句依上下文确定的适用主体", "", "严格、规范、公正、文明执法", .duty⟩
theorem rule_0c1b0e5c5225_39 (e : Evidence) :
    review check_0c1b0e5c5225_39 e = outcome check_0c1b0e5c5225_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1b0e5c5225_39.context = .yes ∧ e.party check_0c1b0e5c5225_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1b0e5c5225_39.action = .yes ∧ qualification check_0c1b0e5c5225_39 e = .yes :=
  review_iff check_0c1b0e5c5225_39 e
example : tests check_0c1b0e5c5225_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
