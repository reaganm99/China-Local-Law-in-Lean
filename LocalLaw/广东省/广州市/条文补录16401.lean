import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十五条（节选）　不动产登记机构完成登记，应当依法向申请人核发电子介质或者纸质介质的不动产权属证书或者登记证明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7def60b050f4_15 : Rule :=
  ⟨"不动产登记机构完成登记，", "本分句依上下文确定的适用主体", "", "依法向申请人核发电子介质或者纸质介质的不动产权属证书或者登记证明", .duty⟩
theorem rule_7def60b050f4_15 (e : Evidence) :
    review check_7def60b050f4_15 e = outcome check_7def60b050f4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7def60b050f4_15.context = .yes ∧ e.party check_7def60b050f4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7def60b050f4_15.action = .yes ∧ qualification check_7def60b050f4_15 e = .yes :=
  review_iff check_7def60b050f4_15 e
example : tests check_7def60b050f4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第三十八条（节选）　不动产登记可以实行证明事项告知承诺制。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7def60b050f4_38 : Rule :=
  ⟨"本条适用范围与共同条件", "不动产登记", "", "实行证明事项告知承诺制", .choice⟩
theorem rule_7def60b050f4_38 (e : Evidence) :
    review check_7def60b050f4_38 e = outcome check_7def60b050f4_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7def60b050f4_38.context = .yes ∧ e.party check_7def60b050f4_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7def60b050f4_38.action = .yes ∧ qualification check_7def60b050f4_38 e = .yes :=
  review_iff check_7def60b050f4_38 e
example : tests check_7def60b050f4_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第三十五条（节选）　不得以隐瞒真相、欺骗或者其他构成违法犯罪的销售方法，诱导老年人购买养老公寓、预售卡、优惠卡、理财产品、保健品等养老服务产品或者开展赌博、封建迷信、色情等违法违规活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9082bdd79955_35 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以隐瞒真相、欺骗或者其他构成违法犯罪的销售方法，诱导老年人购买养老公寓、预售卡、优惠卡、理财产品、保健品等养老服务产品或者开展赌博、封建迷信、色情等违法违规活动", .ban⟩
theorem rule_9082bdd79955_35 (e : Evidence) :
    review check_9082bdd79955_35 e = outcome check_9082bdd79955_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9082bdd79955_35.context = .yes ∧ e.party check_9082bdd79955_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9082bdd79955_35.action = .yes ∧ qualification check_9082bdd79955_35 e = .yes :=
  review_iff check_9082bdd79955_35 e
example : tests check_9082bdd79955_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第十六条（节选）　南沙新区管理机构在编制南沙新区城乡规划时应当借鉴国内外先进的规划理念和建设标准，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2779f59e98d6_16 : Rule :=
  ⟨"南沙新区管理机构在编制南沙新区城乡规划时", "本分句依上下文确定的适用主体", "", "借鉴国内外先进的规划理念和建设标准", .duty⟩
theorem rule_2779f59e98d6_16 (e : Evidence) :
    review check_2779f59e98d6_16 e = outcome check_2779f59e98d6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2779f59e98d6_16.context = .yes ∧ e.party check_2779f59e98d6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2779f59e98d6_16.action = .yes ∧ qualification check_2779f59e98d6_16 e = .yes :=
  review_iff check_2779f59e98d6_16 e
example : tests check_2779f59e98d6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十五条（节选）　未取得《旅行社业务经营许可证》的机构和个人，不得从事法律、行政法规规定只能由旅行社经营的业务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f7b9a5611aae_35 : Rule :=
  ⟨"未取得《旅行社业务经营许可证》的机构和个人，", "本分句依上下文确定的适用主体", "", "从事法律、行政法规规定只能由旅行社经营的业务", .ban⟩
theorem rule_f7b9a5611aae_35 (e : Evidence) :
    review check_f7b9a5611aae_35 e = outcome check_f7b9a5611aae_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7b9a5611aae_35.context = .yes ∧ e.party check_f7b9a5611aae_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7b9a5611aae_35.action = .yes ∧ qualification check_f7b9a5611aae_35 e = .yes :=
  review_iff check_f7b9a5611aae_35 e
example : tests check_f7b9a5611aae_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第三十八条（节选）　禁止在流溪河干支流河道、水库进行投放饵料的水产养殖。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d74ff28c1361_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在流溪河干支流河道、水库进行投放饵料的水产养殖", .ban⟩
theorem rule_d74ff28c1361_38 (e : Evidence) :
    review check_d74ff28c1361_38 e = outcome check_d74ff28c1361_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d74ff28c1361_38.context = .yes ∧ e.party check_d74ff28c1361_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d74ff28c1361_38.action = .yes ∧ qualification check_d74ff28c1361_38 e = .yes :=
  review_iff check_d74ff28c1361_38 e
example : tests check_d74ff28c1361_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第二条（节选）　禁止食用国家重点保护野生动物的制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a5b581ffc8d_2 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "食用国家重点保护野生动物的制品", .ban⟩
theorem rule_3a5b581ffc8d_2 (e : Evidence) :
    review check_3a5b581ffc8d_2 e = outcome check_3a5b581ffc8d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a5b581ffc8d_2.context = .yes ∧ e.party check_3a5b581ffc8d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a5b581ffc8d_2.action = .yes ∧ qualification check_3a5b581ffc8d_2 e = .yes :=
  review_iff check_3a5b581ffc8d_2 e
example : tests check_3a5b581ffc8d_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第十条（节选）　林业、农业农村行政管理部门应当公布咨询电话或者互联网咨询方式，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3a5b581ffc8d_10 : Rule :=
  ⟨"本条适用范围与共同条件", "林业、农业农村行政管理部门", "", "公布咨询电话或者互联网咨询方式", .duty⟩
theorem rule_3a5b581ffc8d_10 (e : Evidence) :
    review check_3a5b581ffc8d_10 e = outcome check_3a5b581ffc8d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a5b581ffc8d_10.context = .yes ∧ e.party check_3a5b581ffc8d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a5b581ffc8d_10.action = .yes ∧ qualification check_3a5b581ffc8d_10 e = .yes :=
  review_iff check_3a5b581ffc8d_10 e
example : tests check_3a5b581ffc8d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十六条（节选）　邮政企业及其工作人员对用户交寄的邮件、汇款，负有保密和保护的责任，除法律另有规定外，不得向任何单位或个人提供用户使用邮政业务情况。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34af9452b85c_16 : Rule :=
  ⟨"邮政企业及其工作人员对用户交寄的邮件、汇款，负有保密和保护的责任，除法律另有规定外，", "本分句依上下文确定的适用主体", "", "向任何单位或个人提供用户使用邮政业务情况", .ban⟩
theorem rule_34af9452b85c_16 (e : Evidence) :
    review check_34af9452b85c_16 e = outcome check_34af9452b85c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_34af9452b85c_16.context = .yes ∧ e.party check_34af9452b85c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34af9452b85c_16.action = .yes ∧ qualification check_34af9452b85c_16 e = .yes :=
  review_iff check_34af9452b85c_16 e
example : tests check_34af9452b85c_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
