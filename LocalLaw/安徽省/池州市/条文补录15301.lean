import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二十条（节选）　确需在农村供水工程设施保护范围内从事工程建设的，建设单位应当提前与供水单位协商一致，并采取相应安全保护措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ff258f3d1be_20 : Rule :=
  ⟨"确需在农村供水工程设施保护范围内从事工程建设的", "建设单位", "", "提前与供水单位协商一致，并采取相应安全保护措施", .duty⟩
theorem rule_6ff258f3d1be_20 (e : Evidence) :
    review check_6ff258f3d1be_20 e = outcome check_6ff258f3d1be_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ff258f3d1be_20.context = .yes ∧ e.party check_6ff258f3d1be_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ff258f3d1be_20.action = .yes ∧ qualification check_6ff258f3d1be_20 e = .yes :=
  review_iff check_6ff258f3d1be_20 e
example : tests check_6ff258f3d1be_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第二十九条（节选）　建设、施工单位应当制定保护方案，报经文化旅游主管部门审核同意后严格按照方案实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8df5b731ae0_29 : Rule :=
  ⟨"建设、施工单位", "建设、施工单位", "", "制定保护方案，报经文化旅游主管部门审核同意后严格按照方案实施", .duty⟩
theorem rule_d8df5b731ae0_29 (e : Evidence) :
    review check_d8df5b731ae0_29 e = outcome check_d8df5b731ae0_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8df5b731ae0_29.context = .yes ∧ e.party check_d8df5b731ae0_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8df5b731ae0_29.action = .yes ∧ qualification check_d8df5b731ae0_29 e = .yes :=
  review_iff check_d8df5b731ae0_29 e
example : tests check_d8df5b731ae0_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十一条（节选）　旅游者在旅游活动中应当爱护旅游资源，保护生态环境，减少使用产生旅游垃圾的用品，优先选用可循环、易回收的替代产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_258bd5866c6b_11 : Rule :=
  ⟨"旅游者在旅游活动中", "本分句依上下文确定的适用主体", "", "爱护旅游资源，保护生态环境，减少使用产生旅游垃圾的用品，优先选用可循环、易回收的替代产品", .duty⟩
theorem rule_258bd5866c6b_11 (e : Evidence) :
    review check_258bd5866c6b_11 e = outcome check_258bd5866c6b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_258bd5866c6b_11.context = .yes ∧ e.party check_258bd5866c6b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_258bd5866c6b_11.action = .yes ∧ qualification check_258bd5866c6b_11 e = .yes :=
  review_iff check_258bd5866c6b_11 e
example : tests check_258bd5866c6b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
