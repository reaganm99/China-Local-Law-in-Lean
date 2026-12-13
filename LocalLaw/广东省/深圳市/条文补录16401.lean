import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十五条（节选）　装载危险品的机动车，应当停放在公安机关指定的专用停车场，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e77d893e5646_25 : Rule :=
  ⟨"装载危险品的机动车，", "本分句依上下文确定的适用主体", "", "停放在公安机关指定的专用停车场", .duty⟩
theorem rule_e77d893e5646_25 (e : Evidence) :
    review check_e77d893e5646_25 e = outcome check_e77d893e5646_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77d893e5646_25.context = .yes ∧ e.party check_e77d893e5646_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77d893e5646_25.action = .yes ∧ qualification check_e77d893e5646_25 e = .yes :=
  review_iff check_e77d893e5646_25 e
example : tests check_e77d893e5646_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四十七条（节选）　逾期不改正的，可以自责令改正之日起至改正之日止，对责任单位或者个人按照改变功能或者挪作他用的停车位数，每一停车位每日一百元的标准处以罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e77d893e5646_47 : Rule :=
  ⟨"逾期不改正的，", "本分句依上下文确定的适用主体", "", "自责令改正之日起至改正之日止，对责任单位或者个人按照改变功能或者挪作他用的停车位数，每一停车位每日一百元的标准处以罚款", .choice⟩
theorem rule_e77d893e5646_47 (e : Evidence) :
    review check_e77d893e5646_47 e = outcome check_e77d893e5646_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77d893e5646_47.context = .yes ∧ e.party check_e77d893e5646_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77d893e5646_47.action = .yes ∧ qualification check_e77d893e5646_47 e = .yes :=
  review_iff check_e77d893e5646_47 e
example : tests check_e77d893e5646_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三十六条（节选）　逾期不改正的，可以没收犬只。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34e6d804f432_36 : Rule :=
  ⟨"逾期不改正的，", "本分句依上下文确定的适用主体", "", "没收犬只", .choice⟩
theorem rule_34e6d804f432_36 (e : Evidence) :
    review check_34e6d804f432_36 e = outcome check_34e6d804f432_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e6d804f432_36.context = .yes ∧ e.party check_34e6d804f432_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e6d804f432_36.action = .yes ∧ qualification check_34e6d804f432_36 e = .yes :=
  review_iff check_34e6d804f432_36 e
example : tests check_34e6d804f432_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第十七条（节选）　有关部门应当指导和协助城管和综合执法部门依法履行职责。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_622b7411ad0a_17 : Rule :=
  ⟨"本条适用范围与共同条件", "有关部门", "", "指导和协助城管和综合执法部门依法履行职责", .duty⟩
theorem rule_622b7411ad0a_17 (e : Evidence) :
    review check_622b7411ad0a_17 e = outcome check_622b7411ad0a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_622b7411ad0a_17.context = .yes ∧ e.party check_622b7411ad0a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_622b7411ad0a_17.action = .yes ∧ qualification check_622b7411ad0a_17 e = .yes :=
  review_iff check_622b7411ad0a_17 e
example : tests check_622b7411ad0a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第三十三条（节选）　经检验不符合技术标准或者设计要求的建筑材料、建筑构配件和设备，施工单位应当就地封存、做好记录，及时通知监理单位，并报告质监机构、住房建设部门或者有关专业工程主管部门处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0fff5969e256_33 : Rule :=
  ⟨"经检验不符合技术标准或者设计要求的建筑材料、建筑构配件和设备", "施工单位", "", "就地封存、做好记录，及时通知监理单位，并报告质监机构、住房建设部门或者有关专业工程主管部门处理", .duty⟩
theorem rule_0fff5969e256_33 (e : Evidence) :
    review check_0fff5969e256_33 e = outcome check_0fff5969e256_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fff5969e256_33.context = .yes ∧ e.party check_0fff5969e256_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fff5969e256_33.action = .yes ∧ qualification check_0fff5969e256_33 e = .yes :=
  review_iff check_0fff5969e256_33 e
example : tests check_0fff5969e256_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第三十五条（节选）　不能就地处理的餐厨垃圾应当全量交由餐厨垃圾特许经营企业收集、运输、处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9757f2a337c_35 : Rule :=
  ⟨"不能就地处理的餐厨垃圾", "本分句依上下文确定的适用主体", "", "全量交由餐厨垃圾特许经营企业收集、运输、处理", .duty⟩
theorem rule_c9757f2a337c_35 (e : Evidence) :
    review check_c9757f2a337c_35 e = outcome check_c9757f2a337c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9757f2a337c_35.context = .yes ∧ e.party check_c9757f2a337c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9757f2a337c_35.action = .yes ∧ qualification check_c9757f2a337c_35 e = .yes :=
  review_iff check_c9757f2a337c_35 e
example : tests check_c9757f2a337c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
