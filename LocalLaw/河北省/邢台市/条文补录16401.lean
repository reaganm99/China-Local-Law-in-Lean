import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十三条（节选）　禁止在市、县级人民政府规定的街道的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b29cbe1416e3_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在市、县级人民政府规定的街道的临街建筑物的阳台和窗外，堆放、吊挂有碍市容的物品", .ban⟩
theorem rule_b29cbe1416e3_23 (e : Evidence) :
    review check_b29cbe1416e3_23 e = outcome check_b29cbe1416e3_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b29cbe1416e3_23.context = .yes ∧ e.party check_b29cbe1416e3_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b29cbe1416e3_23.action = .yes ∧ qualification check_b29cbe1416e3_23 e = .yes :=
  review_iff check_b29cbe1416e3_23 e
example : tests check_b29cbe1416e3_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十二条（节选）　未成年人的父母或者其他监护人及其他家庭成员应当注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，共同构建相亲相爱、向上向善、文明和睦的家庭关系，为未成年人健康成长营造良好的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人及其他家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭建设，培育积极健康的家庭文化，树立和传承优良家风，弘扬中华民族家庭美德，共同构建相亲相爱、向上向善、文明和睦的家庭关系，为未成年人健康成长营造良好的家庭环境", .duty⟩
theorem rule_bae0cf870a55_12 (e : Evidence) :
    review check_bae0cf870a55_12 e = outcome check_bae0cf870a55_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_12.context = .yes ∧ e.party check_bae0cf870a55_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_12.action = .yes ∧ qualification check_bae0cf870a55_12 e = .yes :=
  review_iff check_bae0cf870a55_12 e
example : tests check_bae0cf870a55_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当树立正确的家庭教育理念，自觉学习家庭教育知识，在孕期和未成年人进入婴幼儿照护服务机构、幼儿园、中小学校等重要时段进行有针对性的学习，积极参加公益性家庭教育指导和实践活动，掌握科学的家庭教育方法，提高家庭教育能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立正确的家庭教育理念，自觉学习家庭教育知识，在孕期和未成年人进入婴幼儿照护服务机构、幼儿园、中小学校等重要时段进行有针对性的学习，积极参加公益性家庭教育指导和实践活动，掌握科学的家庭教育方法，提高家庭教育能力", .duty⟩
theorem rule_bae0cf870a55_13 (e : Evidence) :
    review check_bae0cf870a55_13 e = outcome check_bae0cf870a55_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_13.context = .yes ∧ e.party check_bae0cf870a55_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_13.action = .yes ∧ qualification check_bae0cf870a55_13 e = .yes :=
  review_iff check_bae0cf870a55_13 e
example : tests check_bae0cf870a55_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十五条（节选）　未成年人的父母或者其他监护人可以通过选择适合未成年人的服务模式和管理功能等方式，防范未成年人接触危害或者可能影响其身心健康的网络信息。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "通过选择适合未成年人的服务模式和管理功能等方式，防范未成年人接触危害或者可能影响其身心健康的网络信息", .choice⟩
theorem rule_bae0cf870a55_15 (e : Evidence) :
    review check_bae0cf870a55_15 e = outcome check_bae0cf870a55_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_15.context = .yes ∧ e.party check_bae0cf870a55_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_15.action = .yes ∧ qualification check_bae0cf870a55_15 e = .yes :=
  review_iff check_bae0cf870a55_15 e
example : tests check_bae0cf870a55_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十六条（节选）　未成年人的父母或者其他监护人应当增加对未成年人的陪伴时间，提高陪伴质量，通过共同参与亲子阅读、红色研学、家校互动、劳动实践、志愿服务、体育锻炼、科技体验等活动，增进亲子沟通和交流。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_16 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "增加对未成年人的陪伴时间，提高陪伴质量，通过共同参与亲子阅读、红色研学、家校互动、劳动实践、志愿服务、体育锻炼、科技体验等活动，增进亲子沟通和交流", .duty⟩
theorem rule_bae0cf870a55_16 (e : Evidence) :
    review check_bae0cf870a55_16 e = outcome check_bae0cf870a55_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_16.context = .yes ∧ e.party check_bae0cf870a55_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_16.action = .yes ∧ qualification check_bae0cf870a55_16 e = .yes :=
  review_iff check_bae0cf870a55_16 e
example : tests check_bae0cf870a55_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十七条（节选）　未成年人的父母或者其他监护人应当合理安排未成年人的学习、休息、娱乐和体育锻炼的时间，避免加重其学习负担，保证其营养均衡、科学运动、睡眠充足、身心愉悦，引导其养成良好生活习惯和行为习惯，促进其身心健康发展。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bae0cf870a55_17 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "合理安排未成年人的学习、休息、娱乐和体育锻炼的时间，避免加重其学习负担，保证其营养均衡、科学运动、睡眠充足、身心愉悦，引导其养成良好生活习惯和行为习惯，促进其身心健康发展", .duty⟩
theorem rule_bae0cf870a55_17 (e : Evidence) :
    review check_bae0cf870a55_17 e = outcome check_bae0cf870a55_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bae0cf870a55_17.context = .yes ∧ e.party check_bae0cf870a55_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bae0cf870a55_17.action = .yes ∧ qualification check_bae0cf870a55_17 e = .yes :=
  review_iff check_bae0cf870a55_17 e
example : tests check_bae0cf870a55_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
