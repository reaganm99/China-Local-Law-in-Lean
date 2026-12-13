import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第十八条（节选）　在大运河物质文化遗产保护范围和建设控制地带内进行建设活动，应当符合保护规划要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cf5176a3d232_18 : Rule :=
  ⟨"在大运河物质文化遗产保护范围和建设控制地带内进行建设活动，", "本分句依上下文确定的适用主体", "", "符合保护规划要求", .duty⟩
theorem rule_cf5176a3d232_18 (e : Evidence) :
    review check_cf5176a3d232_18 e = outcome check_cf5176a3d232_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf5176a3d232_18.context = .yes ∧ e.party check_cf5176a3d232_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf5176a3d232_18.action = .yes ∧ qualification check_cf5176a3d232_18 e = .yes :=
  review_iff check_cf5176a3d232_18 e
example : tests check_cf5176a3d232_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十五条（节选）　人员密集场所营业使用期间禁止施工动火作业；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7479e7864e22_15 : Rule :=
  ⟨"人员密集场所营业使用期间", "本分句依上下文确定的适用主体", "", "施工动火作业", .ban⟩
theorem rule_7479e7864e22_15 (e : Evidence) :
    review check_7479e7864e22_15 e = outcome check_7479e7864e22_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7479e7864e22_15.context = .yes ∧ e.party check_7479e7864e22_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7479e7864e22_15.action = .yes ∧ qualification check_7479e7864e22_15 e = .yes :=
  review_iff check_7479e7864e22_15 e
example : tests check_7479e7864e22_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十七条（节选）　绿化养护过程中产生的枝条、树叶、枯树等绿化作业垃圾以及装饰装修产生的建筑垃圾，应当投放至指定的收集点，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_de53272b50a8_27 : Rule :=
  ⟨"绿化养护过程中产生的枝条、树叶、枯树等绿化作业垃圾以及装饰装修产生的建筑垃圾，", "本分句依上下文确定的适用主体", "", "投放至指定的收集点", .duty⟩
theorem rule_de53272b50a8_27 (e : Evidence) :
    review check_de53272b50a8_27 e = outcome check_de53272b50a8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_de53272b50a8_27.context = .yes ∧ e.party check_de53272b50a8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de53272b50a8_27.action = .yes ∧ qualification check_de53272b50a8_27 e = .yes :=
  review_iff check_de53272b50a8_27 e
example : tests check_de53272b50a8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第二十条（节选）　各级人民政府应当按照有关规定做好无害化处理的宣传引导和推动落实。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_71acaa7a4db3_20 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "按照有关规定做好无害化处理的宣传引导和推动落实", .duty⟩
theorem rule_71acaa7a4db3_20 (e : Evidence) :
    review check_71acaa7a4db3_20 e = outcome check_71acaa7a4db3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_71acaa7a4db3_20.context = .yes ∧ e.party check_71acaa7a4db3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71acaa7a4db3_20.action = .yes ∧ qualification check_71acaa7a4db3_20 e = .yes :=
  review_iff check_71acaa7a4db3_20 e
example : tests check_71acaa7a4db3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
