import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第十九条（节选）　（二）不得投掷危及人身安全的物品；
同一事项的主体范围与禁止行为
-/
def check_833d1365f39a_19 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "投掷危及人身安全的物品", .ban⟩
theorem rule_833d1365f39a_19 (e : Evidence) :
    review check_833d1365f39a_19 e = outcome check_833d1365f39a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_833d1365f39a_19.context = .yes ∧ e.party check_833d1365f39a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_833d1365f39a_19.action = .yes ∧ qualification check_833d1365f39a_19 e = .yes :=
  review_iff check_833d1365f39a_19 e
example : tests check_833d1365f39a_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第二十四条（节选）　因开发企业（产权单位）被注销、变更等，买受人能够提交相关证明材料的可以由买受人单方申请。
同一事项的主体范围与选择办理
-/
def check_e25811167d23_24 : Rule :=
  ⟨"因开发企业（产权单位）被注销、变更等，买受人能够提交相关证明材料的", "依原条核实的行为主体或事项", "", "由买受人单方申请", .choice⟩
theorem rule_e25811167d23_24 (e : Evidence) :
    review check_e25811167d23_24 e = outcome check_e25811167d23_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e25811167d23_24.context = .yes ∧ e.party check_e25811167d23_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e25811167d23_24.action = .yes ∧ qualification check_e25811167d23_24 e = .yes :=
  review_iff check_e25811167d23_24 e
example : tests check_e25811167d23_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十条（节选）　（二）有符合学前教育设施建设标准的活动室、寝室、卫生间、盥洗室、保健室、办公用房和厨房，有条件的应当单独设音乐室、游戏室、体育活动室和家长接待室；
同一事项的主体范围与履行义务
-/
def check_b700a3725558_10 : Rule :=
  ⟨"（二）有符合学前教育设施建设标准的活动室、寝室、卫生间、盥洗室、保健室、办公用房和厨房，有条件的", "依原条核实的行为主体或事项", "", "单独设音乐室、游戏室、体育活动室和家长接待室", .duty⟩
theorem rule_b700a3725558_10 (e : Evidence) :
    review check_b700a3725558_10 e = outcome check_b700a3725558_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b700a3725558_10.context = .yes ∧ e.party check_b700a3725558_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b700a3725558_10.action = .yes ∧ qualification check_b700a3725558_10 e = .yes :=
  review_iff check_b700a3725558_10 e
example : tests check_b700a3725558_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十八条（节选）　（五）不得经营或者参与经营机动车排气污染治理等维修业务；
同一事项的主体范围与禁止行为
-/
def check_6ba9e0822b7a_18 : Rule :=
  ⟨"（五）", "依原条核实的行为主体或事项", "", "经营或者参与经营机动车排气污染治理等维修业务", .ban⟩
theorem rule_6ba9e0822b7a_18 (e : Evidence) :
    review check_6ba9e0822b7a_18 e = outcome check_6ba9e0822b7a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ba9e0822b7a_18.context = .yes ∧ e.party check_6ba9e0822b7a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ba9e0822b7a_18.action = .yes ∧ qualification check_6ba9e0822b7a_18 e = .yes :=
  review_iff check_6ba9e0822b7a_18 e
example : tests check_6ba9e0822b7a_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第三十条（节选）　（三）不得加装、改装不符合国家标准的外部照明装置；
同一事项的主体范围与禁止行为
-/
def check_58a46af76686_30 : Rule :=
  ⟨"（三）", "依原条核实的行为主体或事项", "", "加装、改装不符合国家标准的外部照明装置", .ban⟩
theorem rule_58a46af76686_30 (e : Evidence) :
    review check_58a46af76686_30 e = outcome check_58a46af76686_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a46af76686_30.context = .yes ∧ e.party check_58a46af76686_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a46af76686_30.action = .yes ∧ qualification check_58a46af76686_30 e = .yes :=
  review_iff check_58a46af76686_30 e
example : tests check_58a46af76686_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
