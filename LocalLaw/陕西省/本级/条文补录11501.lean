import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十一条（节选）　除转产歇业和降价处理鲜活商品、季节性商品、积压商品等情况外，经营者不得为排挤竞争对手或者独占市场，以低于成本的价格倾销商品，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益。
禁止分支的明文例外
-/
def check_1a4f310e09fc_11 : Rule :=
  ⟨"除转产歇业和降价处理鲜活商品、季节性商品、积压商品等情况外，经营者不得为排挤竞争对手或者独占市场，以低于成本的价格倾销商品，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益。", "经营者不得为排挤竞争对手或者独占市场，以低于成本的价格倾销商品，扰乱正常的生产经营秩序，损害国家利益或者其他经营者的合法权益", "转产歇业和降价处理鲜活商品、季节性商品、积压商品等情况", .ban⟩
theorem rule_1a4f310e09fc_11 (e : Evidence) :
    (review check_1a4f310e09fc_11 e = .setAside ↔ e.generalCase check_1a4f310e09fc_11.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1a4f310e09fc_11.exception = .yes) ∧
    (e.generalCase check_1a4f310e09fc_11.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1a4f310e09fc_11.exception = .no → review check_1a4f310e09fc_11 e = active check_1a4f310e09fc_11 e) :=
  ⟨exception_iff check_1a4f310e09fc_11 e, ordinary check_1a4f310e09fc_11 e⟩
example : tests check_1a4f310e09fc_11 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第二十三条（节选）　企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财务状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料，涉及国家秘密、企业商业秘密的除外。
义务分支的明文例外
-/
def check_99a20e2e8c05_23 : Rule :=
  ⟨"企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财务状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料，涉及国家秘密、企业商业秘密的除外。", "企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财务状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料", "涉及国家秘密、企业商业秘密的", .duty⟩
theorem rule_99a20e2e8c05_23 (e : Evidence) :
    (review check_99a20e2e8c05_23 e = .setAside ↔ e.generalCase check_99a20e2e8c05_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_99a20e2e8c05_23.exception = .yes) ∧
    (e.generalCase check_99a20e2e8c05_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_99a20e2e8c05_23.exception = .no → review check_99a20e2e8c05_23 e = active check_99a20e2e8c05_23 e) :=
  ⟨exception_iff check_99a20e2e8c05_23 e, ordinary check_99a20e2e8c05_23 e⟩
example : tests check_99a20e2e8c05_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十四条（节选）　在承包期限内更新车辆的，除法律、法规另有规定外，发包人不得再向承包人收取费用。
禁止分支的明文例外
-/
def check_10a1aa0ae19d_24 : Rule :=
  ⟨"在承包期限内更新车辆的，除法律、法规另有规定外，发包人不得再向承包人收取费用。", "发包人不得再向承包人收取费用", "法律、法规另有规定", .ban⟩
theorem rule_10a1aa0ae19d_24 (e : Evidence) :
    (review check_10a1aa0ae19d_24 e = .setAside ↔ e.generalCase check_10a1aa0ae19d_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_10a1aa0ae19d_24.exception = .yes) ∧
    (e.generalCase check_10a1aa0ae19d_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_10a1aa0ae19d_24.exception = .no → review check_10a1aa0ae19d_24 e = active check_10a1aa0ae19d_24 e) :=
  ⟨exception_iff check_10a1aa0ae19d_24 e, ordinary check_10a1aa0ae19d_24 e⟩
example : tests check_10a1aa0ae19d_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十一条（节选）　采用协议方式出让的，除国家另有规定的外，出让价格不得低于出让底价。
禁止分支的明文例外
-/
def check_550fe6edd2e0_11 : Rule :=
  ⟨"采用协议方式出让的，除国家另有规定的外，出让价格不得低于出让底价。", "出让价格不得低于出让底价", "国家另有规定的", .ban⟩
theorem rule_550fe6edd2e0_11 (e : Evidence) :
    (review check_550fe6edd2e0_11 e = .setAside ↔ e.generalCase check_550fe6edd2e0_11.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_550fe6edd2e0_11.exception = .yes) ∧
    (e.generalCase check_550fe6edd2e0_11.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_550fe6edd2e0_11.exception = .no → review check_550fe6edd2e0_11 e = active check_550fe6edd2e0_11 e) :=
  ⟨exception_iff check_550fe6edd2e0_11 e, ordinary check_550fe6edd2e0_11 e⟩
example : tests check_550fe6edd2e0_11 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十六条（节选）　使用国际组织或者外国政府贷款、援助资金项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序与本办法有不同规定的，可以适用其规定，但违背中华人民共和国社会公共利益的除外。
选择分支的明文例外
-/
def check_cea0dbc5abea_76 : Rule :=
  ⟨"使用国际组织或者外国政府贷款、援助资金项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序与本办法有不同规定的，可以适用其规定，但违背中华人民共和国社会公共利益的除外。", "使用国际组织或者外国政府贷款、援助资金项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序与本办法有不同规定的，可以适用其规定", "违背中华人民共和国社会公共利益的", .option⟩
theorem rule_cea0dbc5abea_76 (e : Evidence) :
    (review check_cea0dbc5abea_76 e = .setAside ↔ e.generalCase check_cea0dbc5abea_76.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_cea0dbc5abea_76.exception = .yes) ∧
    (e.generalCase check_cea0dbc5abea_76.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_cea0dbc5abea_76.exception = .no → review check_cea0dbc5abea_76 e = active check_cea0dbc5abea_76 e) :=
  ⟨exception_iff check_cea0dbc5abea_76 e, ordinary check_cea0dbc5abea_76 e⟩
example : tests check_cea0dbc5abea_76 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第七条（节选）　用户交寄的邮件、快件以及交汇的汇款在运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。
禁止分支的明文例外
-/
def check_1dd78c77459d_7 : Rule :=
  ⟨"用户交寄的邮件、快件以及交汇的汇款在运输、传递以及处理过程中，除法律另有规定外，任何单位或者个人不得阻碍、检查、扣留。", "任何单位或者个人不得阻碍、检查、扣留", "法律另有规定", .ban⟩
theorem rule_1dd78c77459d_7 (e : Evidence) :
    (review check_1dd78c77459d_7 e = .setAside ↔ e.generalCase check_1dd78c77459d_7.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1dd78c77459d_7.exception = .yes) ∧
    (e.generalCase check_1dd78c77459d_7.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1dd78c77459d_7.exception = .no → review check_1dd78c77459d_7 e = active check_1dd78c77459d_7 e) :=
  ⟨exception_iff check_1dd78c77459d_7 e, ordinary check_1dd78c77459d_7 e⟩
example : tests check_1dd78c77459d_7 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
