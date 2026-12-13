import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第七条（节选）　任何单位和个人有权对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报，对城市市容和环境卫生行政执法行为进行监督。
适用语境与行使权利
-/
def check_95c5dd905a4d_7 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "对损害、破坏城市市容和环境卫生的行为进行劝阻、投诉和举报，对城市市容和环境卫生行政执法行为进行监督", .right⟩
theorem rule_95c5dd905a4d_7 (e : Evidence) :
    review check_95c5dd905a4d_7 e = outcome check_95c5dd905a4d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c5dd905a4d_7.context = .yes ∧ e.party check_95c5dd905a4d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c5dd905a4d_7.action = .yes ∧ qualification check_95c5dd905a4d_7 e = .yes :=
  review_iff check_95c5dd905a4d_7 e
example : tests check_95c5dd905a4d_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释要求。
限定方式与选择办理
-/
def check_905f717b5231_58 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会", "县（区）人民代表大会常务委员会", "书面", "向市人民代表大会常务委员会提出地方性法规解释要求", .choice⟩
theorem rule_905f717b5231_58 (e : Evidence) :
    review check_905f717b5231_58 e = outcome check_905f717b5231_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_905f717b5231_58.context = .yes ∧ e.party check_905f717b5231_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_905f717b5231_58.action = .yes ∧ qualification check_905f717b5231_58 e = .yes :=
  review_iff check_905f717b5231_58 e
example : tests check_905f717b5231_58 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第四条（节选）　市、县（区）人民政府应当加强对红色文化遗址保护工作的组织领导和统筹协调，建立红色文化遗址保护管理联席会议制度和协调工作机制，研究解决遗址保护管理中的重大问题，并将红色文化遗址保护工作纳入本级国民经济和社会发展规划，保护经费列入本级预算，建立与经济社会发展相适应的经费保障机制。
适用语境与履行义务
-/
def check_53e49207fe77_4 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强对红色文化遗址保护工作的组织领导和统筹协调，建立红色文化遗址保护管理联席会议制度和协调工作机制，研究解决遗址保护管理中的重大问题，并将红色文化遗址保护工作纳入本级国民经济和社会发展规划，保护经费列入本级预算，建立与经济社会发展相适应的经费保障机制", .duty⟩
theorem rule_53e49207fe77_4 (e : Evidence) :
    review check_53e49207fe77_4 e = outcome check_53e49207fe77_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e49207fe77_4.context = .yes ∧ e.party check_53e49207fe77_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e49207fe77_4.action = .yes ∧ qualification check_53e49207fe77_4 e = .yes :=
  review_iff check_53e49207fe77_4 e
example : tests check_53e49207fe77_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十八条（节选）　市人民政府对列入市级非物质文化遗产代表性项目传承人给予每人每年不低于3000元的传承工作补助，县（区）人民政府对列入县级非物质文化遗产代表性项目传承人给予每人每年不低于1500元传承工作补助，市、县级传承工作补助金额应当逐年递增，递增后的金额不超过上一级项目补助标准。
适用语境与履行义务
-/
def check_7554250bfca3_18 : Rule :=
  ⟨"市人民政府对列入市级非物质文化遗产代表性项目传承人给予每人每年不低于3000元的传承工作补助，县（区）人民政府对列入县级非物质文化遗产代表性项目传承人给予每人每年不低于1500元传承工作补助", "市、县级传承工作补助金额", "", "逐年递增，递增后的金额不超过上一级项目补助标准", .duty⟩
theorem rule_7554250bfca3_18 (e : Evidence) :
    review check_7554250bfca3_18 e = outcome check_7554250bfca3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7554250bfca3_18.context = .yes ∧ e.party check_7554250bfca3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7554250bfca3_18.action = .yes ∧ qualification check_7554250bfca3_18 e = .yes :=
  review_iff check_7554250bfca3_18 e
example : tests check_7554250bfca3_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
