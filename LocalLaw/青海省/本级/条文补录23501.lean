import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十四条（节选）　（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人应当给予适合其年龄、智力、心理的照顾；
同一事项的主体范围与履行义务
-/
def check_a22419e101fd_24 : Rule :=
  ⟨"（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人", "依原条核实的行为主体或事项", "", "给予适合其年龄、智力、心理的照顾", .duty⟩
theorem rule_a22419e101fd_24 (e : Evidence) :
    review check_a22419e101fd_24 e = outcome check_a22419e101fd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a22419e101fd_24.context = .yes ∧ e.party check_a22419e101fd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a22419e101fd_24.action = .yes ∧ qualification check_a22419e101fd_24 e = .yes :=
  review_iff check_a22419e101fd_24 e
example : tests check_a22419e101fd_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十二条（节选）　禁止无证人员猎捕旱獭。
同一事项的主体范围与禁止行为
-/
def check_1a5f89e11c3b_12 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "无证人员猎捕旱獭", .ban⟩
theorem rule_1a5f89e11c3b_12 (e : Evidence) :
    review check_1a5f89e11c3b_12 e = outcome check_1a5f89e11c3b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a5f89e11c3b_12.context = .yes ∧ e.party check_1a5f89e11c3b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a5f89e11c3b_12.action = .yes ∧ qualification check_1a5f89e11c3b_12 e = .yes :=
  review_iff check_1a5f89e11c3b_12 e
example : tests check_1a5f89e11c3b_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三十三条（节选）　电梯经检验不符合安全技术规范和标准的，电梯检验机构应当出具检验意见通知书，明确整改要求和期限，逾期未整改或者整改不合格的，出具检验不合格报告，并向所在地县级以上人民政府市场监督管理部门报告。
同一事项的主体范围与履行义务
-/
def check_f59bb485620d_33 : Rule :=
  ⟨"电梯经检验不符合安全技术规范和标准的", "电梯检验机构", "", "出具检验意见通知书，明确整改要求和期限，逾期未整改或者整改不合格的，出具检验不合格报告，并向所在地县级以上人民政府市场监督管理部门报告", .duty⟩
theorem rule_f59bb485620d_33 (e : Evidence) :
    review check_f59bb485620d_33 e = outcome check_f59bb485620d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f59bb485620d_33.context = .yes ∧ e.party check_f59bb485620d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f59bb485620d_33.action = .yes ∧ qualification check_f59bb485620d_33 e = .yes :=
  review_iff check_f59bb485620d_33 e
example : tests check_f59bb485620d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175545c42492277
原文节选
第十八条（节选）　（二）发现屠宰的畜禽产品不符合肉品质量安全标准的，应当立即停止屠宰和销售，召回已经销售的畜禽产品，并报告所在地县级人民政府农业农村主管部门；
同一事项的主体范围与履行义务
-/
def check_0c10d2f0eeb1_18 : Rule :=
  ⟨"（二）发现屠宰的畜禽产品不符合肉品质量安全标准的", "依原条核实的行为主体或事项", "立即", "停止屠宰和销售，召回已经销售的畜禽产品，并报告所在地县级人民政府农业农村主管部门", .duty⟩
theorem rule_0c10d2f0eeb1_18 (e : Evidence) :
    review check_0c10d2f0eeb1_18 e = outcome check_0c10d2f0eeb1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c10d2f0eeb1_18.context = .yes ∧ e.party check_0c10d2f0eeb1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c10d2f0eeb1_18.action = .yes ∧ qualification check_0c10d2f0eeb1_18 e = .yes :=
  review_iff check_0c10d2f0eeb1_18 e
example : tests check_0c10d2f0eeb1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第三十二条（节选）　新建农牧区基础设施、公共设施、实行统筹统建和惠民政策的农牧民住宅、地震重点监视防御区内的农牧民住宅，应当按照地震动参数区划图确定的抗震设防要求和相应的设计规范进行规划、设计和施工。
同一事项的主体范围与履行义务
-/
def check_53400582515a_32 : Rule :=
  ⟨"新建农牧区基础设施、公共设施、实行统筹统建和惠民政策的农牧民住宅、地震重点监视防御区内的农牧民住宅", "依原条核实的行为主体或事项", "", "按照地震动参数区划图确定的抗震设防要求和相应的设计规范进行规划、设计和施工", .duty⟩
theorem rule_53400582515a_32 (e : Evidence) :
    review check_53400582515a_32 e = outcome check_53400582515a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_53400582515a_32.context = .yes ∧ e.party check_53400582515a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53400582515a_32.action = .yes ∧ qualification check_53400582515a_32 e = .yes :=
  review_iff check_53400582515a_32 e
example : tests check_53400582515a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
