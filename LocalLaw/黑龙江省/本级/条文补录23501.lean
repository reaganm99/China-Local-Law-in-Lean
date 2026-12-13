import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十四条（节选）　公安部门应当向加害人当场宣读告诫书，并由加害人在告诫书上签名；
同一事项的主体范围与履行义务
-/
def check_b1f945b5241f_24 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公安部门", "", "向加害人当场宣读告诫书，并由加害人在告诫书上签名", .duty⟩
theorem rule_b1f945b5241f_24 (e : Evidence) :
    review check_b1f945b5241f_24 e = outcome check_b1f945b5241f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f945b5241f_24.context = .yes ∧ e.party check_b1f945b5241f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f945b5241f_24.action = .yes ∧ qualification check_b1f945b5241f_24 e = .yes :=
  review_iff check_b1f945b5241f_24 e
example : tests check_b1f945b5241f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十七条（节选）　但因建设单位、监理单位明示或者暗示施工单位使用不符合国家标准和设计文件要求的建筑材料、建筑构配件和设备，导致建设工程质量隐患或者事故的，建设单位应当承担相应的质量责任。
同一事项的主体范围与履行义务
-/
def check_751d72f078e2_17 : Rule :=
  ⟨"但因建设单位、监理单位明示或者暗示施工单位使用不符合国家标准和设计文件要求的建筑材料、建筑构配件和设备，导致建设工程质量隐患或者事故的", "建设单位", "", "承担相应的质量责任", .duty⟩
theorem rule_751d72f078e2_17 (e : Evidence) :
    review check_751d72f078e2_17 e = outcome check_751d72f078e2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_751d72f078e2_17.context = .yes ∧ e.party check_751d72f078e2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_751d72f078e2_17.action = .yes ∧ qualification check_751d72f078e2_17 e = .yes :=
  review_iff check_751d72f078e2_17 e
example : tests check_751d72f078e2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第六十二条（节选）　禁止利用行政或者刑事手段违法干预经济纠纷，对民营经济组织和有关人员财产依法实施强制措施时，严禁超权限、超范围、超数额、超时限查封、扣押、冻结财产；
同一事项的主体范围与禁止行为
-/
def check_ed5cd00fb3b2_62 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "利用行政或者刑事手段违法干预经济纠纷，对民营经济组织和有关人员财产依法实施强制措施时，严禁超权限、超范围、超数额、超时限查封、扣押、冻结财产", .ban⟩
theorem rule_ed5cd00fb3b2_62 (e : Evidence) :
    review check_ed5cd00fb3b2_62 e = outcome check_ed5cd00fb3b2_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed5cd00fb3b2_62.context = .yes ∧ e.party check_ed5cd00fb3b2_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed5cd00fb3b2_62.action = .yes ∧ qualification check_ed5cd00fb3b2_62 e = .yes :=
  review_iff check_ed5cd00fb3b2_62 e
example : tests check_ed5cd00fb3b2_62 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十五条（节选）　（三）对建筑消防设施每年至少进行一次全面检测，确保完好有效，检测记录应当完整准确，存档备查；
同一事项的主体范围与履行义务
-/
def check_b3b514684164_15 : Rule :=
  ⟨"（三）对建筑消防设施每年至少进行一次全面检测，确保完好有效", "检测记录", "", "完整准确，存档备查", .duty⟩
theorem rule_b3b514684164_15 (e : Evidence) :
    review check_b3b514684164_15 e = outcome check_b3b514684164_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_15.context = .yes ∧ e.party check_b3b514684164_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_15.action = .yes ∧ qualification check_b3b514684164_15 e = .yes :=
  review_iff check_b3b514684164_15 e
example : tests check_b3b514684164_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十一条（节选）　改造老旧小区，应当统筹推进消防设施、可燃易燃外墙外保温系统改造。
同一事项的主体范围与履行义务
-/
def check_b3b514684164_21 : Rule :=
  ⟨"改造老旧小区", "依原条核实的行为主体或事项", "", "统筹推进消防设施、可燃易燃外墙外保温系统改造", .duty⟩
theorem rule_b3b514684164_21 (e : Evidence) :
    review check_b3b514684164_21 e = outcome check_b3b514684164_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b3b514684164_21.context = .yes ∧ e.party check_b3b514684164_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b3b514684164_21.action = .yes ∧ qualification check_b3b514684164_21 e = .yes :=
  review_iff check_b3b514684164_21 e
example : tests check_b3b514684164_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第十八条（节选）　（七）未能及时销售或者及时出厂（场）的畜禽产品应当采取冷冻或者冷藏等必要措施储存；
同一事项的主体范围与履行义务
-/
def check_3ad135230c5a_18 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（七）未能及时销售或者及时出厂（场）的畜禽产品", "", "采取冷冻或者冷藏等必要措施储存", .duty⟩
theorem rule_3ad135230c5a_18 (e : Evidence) :
    review check_3ad135230c5a_18 e = outcome check_3ad135230c5a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ad135230c5a_18.context = .yes ∧ e.party check_3ad135230c5a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ad135230c5a_18.action = .yes ∧ qualification check_3ad135230c5a_18 e = .yes :=
  review_iff check_3ad135230c5a_18 e
example : tests check_3ad135230c5a_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
