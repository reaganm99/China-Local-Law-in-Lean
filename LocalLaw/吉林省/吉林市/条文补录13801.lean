import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十七条（节选）　提请市人民代表大会及其常务委员会制定地方性法规的议案必须签署。
适用语境与履行义务
-/
def check_e18200e5f990_57 : Rule :=
  ⟨"提请市人民代表大会及其常务委员会制定地方性法规的议案", "提请市人民代表大会及其常务委员会制定地方性法规的议案", "", "签署", .duty⟩
theorem rule_e18200e5f990_57 (e : Evidence) :
    review check_e18200e5f990_57 e = outcome check_e18200e5f990_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18200e5f990_57.context = .yes ∧ e.party check_e18200e5f990_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18200e5f990_57.action = .yes ∧ qualification check_e18200e5f990_57 e = .yes :=
  review_iff check_e18200e5f990_57 e
example : tests check_e18200e5f990_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第十条（节选）　建设项目中的园林绿化工程须同主体工程同时规划、同时设计，完成园林绿化工程的时间不得迟于主体工程投入使用后翌年的第一个绿化季节。
适用语境与禁止行为
-/
def check_64316005f936_10 : Rule :=
  ⟨"建设项目中的园林绿化工程须同主体工程同时规划、同时设计", "完成园林绿化工程的时间", "", "迟于主体工程投入使用后翌年的第一个绿化季节", .ban⟩
theorem rule_64316005f936_10 (e : Evidence) :
    review check_64316005f936_10 e = outcome check_64316005f936_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_64316005f936_10.context = .yes ∧ e.party check_64316005f936_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64316005f936_10.action = .yes ∧ qualification check_64316005f936_10 e = .yes :=
  review_iff check_64316005f936_10 e
example : tests check_64316005f936_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十三条（节选）　客运出租汽车驾驶员发生违反本条例行为或者被投诉后，其所在经营企业应当在规定期限内到客运出租汽车管理机构接受调查。
适用语境与履行义务
-/
def check_0c7313950453_33 : Rule :=
  ⟨"客运出租汽车驾驶员发生违反本条例行为或者被投诉后", "其所在经营企业", "", "在规定期限内到客运出租汽车管理机构接受调查", .duty⟩
theorem rule_0c7313950453_33 (e : Evidence) :
    review check_0c7313950453_33 e = outcome check_0c7313950453_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c7313950453_33.context = .yes ∧ e.party check_0c7313950453_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c7313950453_33.action = .yes ∧ qualification check_0c7313950453_33 e = .yes :=
  review_iff check_0c7313950453_33 e
example : tests check_0c7313950453_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十四条（节选）　房屋所有权人、使用人应当按照房屋设计的结构和用途使用房屋，保障房屋安全。
适用语境与履行义务
-/
def check_2b4bde82e44b_14 : Rule :=
  ⟨"房屋所有权人、使用人", "房屋所有权人、使用人", "", "按照房屋设计的结构和用途使用房屋，保障房屋安全", .duty⟩
theorem rule_2b4bde82e44b_14 (e : Evidence) :
    review check_2b4bde82e44b_14 e = outcome check_2b4bde82e44b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4bde82e44b_14.context = .yes ∧ e.party check_2b4bde82e44b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4bde82e44b_14.action = .yes ∧ qualification check_2b4bde82e44b_14 e = .yes :=
  review_iff check_2b4bde82e44b_14 e
example : tests check_2b4bde82e44b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第三十八条（节选）　房屋所有权人、使用人及各相关部门应当配合房屋安全行政主管部门进行房屋安全管理。
适用语境与履行义务
-/
def check_2b4bde82e44b_38 : Rule :=
  ⟨"房屋所有权人、使用人及各相关部门", "房屋所有权人、使用人及各相关部门", "", "配合房屋安全行政主管部门进行房屋安全管理", .duty⟩
theorem rule_2b4bde82e44b_38 (e : Evidence) :
    review check_2b4bde82e44b_38 e = outcome check_2b4bde82e44b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4bde82e44b_38.context = .yes ∧ e.party check_2b4bde82e44b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4bde82e44b_38.action = .yes ∧ qualification check_2b4bde82e44b_38 e = .yes :=
  review_iff check_2b4bde82e44b_38 e
example : tests check_2b4bde82e44b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十六条（节选）　土地使用者未按期支付全部出让金的，出让土地使用权的自然资源主管部门有权解除合同，并可请求违约赔偿。
适用语境与行使权利
-/
def check_a7efacf4f037_16 : Rule :=
  ⟨"土地使用者未按期支付全部出让金的", "出让土地使用权的自然资源主管部门", "", "解除合同，并可请求违约赔偿", .right⟩
theorem rule_a7efacf4f037_16 (e : Evidence) :
    review check_a7efacf4f037_16 e = outcome check_a7efacf4f037_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7efacf4f037_16.context = .yes ∧ e.party check_a7efacf4f037_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7efacf4f037_16.action = .yes ∧ qualification check_a7efacf4f037_16 e = .yes :=
  review_iff check_a7efacf4f037_16 e
example : tests check_a7efacf4f037_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第九条（节选）　综合档案馆、专业档案馆和各单位档案管理机构应当配置档案存放专用库房。
适用语境与履行义务
-/
def check_b19f1ba95a1e_9 : Rule :=
  ⟨"综合档案馆、专业档案馆和各单位档案管理机构", "综合档案馆、专业档案馆和各单位档案管理机构", "", "配置档案存放专用库房", .duty⟩
theorem rule_b19f1ba95a1e_9 (e : Evidence) :
    review check_b19f1ba95a1e_9 e = outcome check_b19f1ba95a1e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b19f1ba95a1e_9.context = .yes ∧ e.party check_b19f1ba95a1e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b19f1ba95a1e_9.action = .yes ∧ qualification check_b19f1ba95a1e_9 e = .yes :=
  review_iff check_b19f1ba95a1e_9 e
example : tests check_b19f1ba95a1e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十三条（节选）　因保管条件恶劣或者其他原因可能导致档案损毁的列入综合档案馆接收范围的档案，经档案行政主管部门同意，可以由综合档案馆提前接收进馆。
适用语境与选择办理
-/
def check_b19f1ba95a1e_23 : Rule :=
  ⟨"因保管条件恶劣或者其他原因可能导致档案损毁的列入综合档案馆接收范围的档案，经档案行政主管部门同意", "因保管条件恶劣或者其他原因可能导致档案损毁的列入综合档案馆接收范围的档案，经档案行政主管部门同意", "", "由综合档案馆提前接收进馆", .choice⟩
theorem rule_b19f1ba95a1e_23 (e : Evidence) :
    review check_b19f1ba95a1e_23 e = outcome check_b19f1ba95a1e_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b19f1ba95a1e_23.context = .yes ∧ e.party check_b19f1ba95a1e_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b19f1ba95a1e_23.action = .yes ∧ qualification check_b19f1ba95a1e_23 e = .yes :=
  review_iff check_b19f1ba95a1e_23 e
example : tests check_b19f1ba95a1e_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第七条（节选）　森林、林木、林地的所有权人和使用权人的合法权益受法律保护，任何单位和个人不得侵犯。
适用语境与禁止行为
-/
def check_ccb04b3dc651_7 : Rule :=
  ⟨"森林、林木、林地的所有权人和使用权人的合法权益受法律保护", "任何单位和个人", "", "侵犯", .ban⟩
theorem rule_ccb04b3dc651_7 (e : Evidence) :
    review check_ccb04b3dc651_7 e = outcome check_ccb04b3dc651_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccb04b3dc651_7.context = .yes ∧ e.party check_ccb04b3dc651_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccb04b3dc651_7.action = .yes ∧ qualification check_ccb04b3dc651_7 e = .yes :=
  review_iff check_ccb04b3dc651_7 e
example : tests check_ccb04b3dc651_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第十八条（节选）　各级人民政府每年对科学技术普及经费的投入应当不低于本行政区域总人口每人平均0.10元。
适用语境与履行义务
-/
def check_5f03ad9ae78d_18 : Rule :=
  ⟨"各级人民政府每年对科学技术普及经费的投入", "各级人民政府每年对科学技术普及经费的投入", "", "不低于本行政区域总人口每人平均0.10元", .duty⟩
theorem rule_5f03ad9ae78d_18 (e : Evidence) :
    review check_5f03ad9ae78d_18 e = outcome check_5f03ad9ae78d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f03ad9ae78d_18.context = .yes ∧ e.party check_5f03ad9ae78d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f03ad9ae78d_18.action = .yes ∧ qualification check_5f03ad9ae78d_18 e = .yes :=
  review_iff check_5f03ad9ae78d_18 e
example : tests check_5f03ad9ae78d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
