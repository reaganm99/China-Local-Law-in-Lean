import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十三条（节选）　举办集会、庆典、会展、文艺演出、体育赛事等大型群众性活动的，承办单位应当制定落实安全工作方案，按照规定配备安全管理人员以及安全防范设施。
同一主体整组行为的履行义务
-/
def check_4cd48f082797_13 : Rule :=
  ⟨"举办集会、庆典、会展、文艺演出、体育赛事等大型群众性活动的", "承办单位", "", "制定落实安全工作方案，按照规定配备安全管理人员以及安全防范设施", .duty⟩
theorem rule_4cd48f082797_13 (e : Evidence) :
    review check_4cd48f082797_13 e = outcome check_4cd48f082797_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_13.context = .yes ∧ e.party check_4cd48f082797_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_13.action = .yes ∧ qualification check_4cd48f082797_13 e = .yes :=
  review_iff check_4cd48f082797_13 e
example : tests check_4cd48f082797_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十六条（节选）　市、区（市）人民政府应当统筹规划、建设应急避难场所。
同一主体整组行为的履行义务
-/
def check_4cd48f082797_16 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区（市）人民政府", "", "统筹规划、建设应急避难场所", .duty⟩
theorem rule_4cd48f082797_16 (e : Evidence) :
    review check_4cd48f082797_16 e = outcome check_4cd48f082797_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_16.context = .yes ∧ e.party check_4cd48f082797_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_16.action = .yes ∧ qualification check_4cd48f082797_16 e = .yes :=
  review_iff check_4cd48f082797_16 e
example : tests check_4cd48f082797_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十七条（节选）　镇人民政府、街道办事处应当按照规定组建基层应急救援队伍，支持居(村)民委员会以及易受突发事件危害的单位组建基层应急救援队伍。
同一主体整组行为的履行义务
-/
def check_4cd48f082797_17 : Rule :=
  ⟨"本条适用范围与共同条件", "镇人民政府、街道办事处", "", "按照规定组建基层应急救援队伍，支持居(村)民委员会以及易受突发事件危害的单位组建基层应急救援队伍", .duty⟩
theorem rule_4cd48f082797_17 (e : Evidence) :
    review check_4cd48f082797_17 e = outcome check_4cd48f082797_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cd48f082797_17.context = .yes ∧ e.party check_4cd48f082797_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cd48f082797_17.action = .yes ∧ qualification check_4cd48f082797_17 e = .yes :=
  review_iff check_4cd48f082797_17 e
example : tests check_4cd48f082797_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十二条（节选）　市、区（市）人民政府应当组织有关部门、单位，制定公共场所自动体外除颤器等应急救护设备配置方案、明确配置要求，并建立导航和远程管理系统。
同一主体整组行为的履行义务
-/
def check_f178e0000861_12 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区（市）人民政府", "", "组织有关部门、单位，制定公共场所自动体外除颤器等应急救护设备配置方案、明确配置要求，并建立导航和远程管理系统", .duty⟩
theorem rule_f178e0000861_12 (e : Evidence) :
    review check_f178e0000861_12 e = outcome check_f178e0000861_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f178e0000861_12.context = .yes ∧ e.party check_f178e0000861_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f178e0000861_12.action = .yes ∧ qualification check_f178e0000861_12 e = .yes :=
  review_iff check_f178e0000861_12 e
example : tests check_f178e0000861_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十四条（节选）　红十字会基层组织应当发挥博爱家园、博爱卫生站、红十字救护站、红十字应急救护培训基地等红十字基层阵地作用，联系和服务基层群众，参与基层社会治理和精神文明建设。
同一主体整组行为的履行义务
-/
def check_f178e0000861_14 : Rule :=
  ⟨"本条适用范围与共同条件", "红十字会基层组织", "", "发挥博爱家园、博爱卫生站、红十字救护站、红十字应急救护培训基地等红十字基层阵地作用，联系和服务基层群众，参与基层社会治理和精神文明建设", .duty⟩
theorem rule_f178e0000861_14 (e : Evidence) :
    review check_f178e0000861_14 e = outcome check_f178e0000861_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f178e0000861_14.context = .yes ∧ e.party check_f178e0000861_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f178e0000861_14.action = .yes ∧ qualification check_f178e0000861_14 e = .yes :=
  review_iff check_f178e0000861_14 e
example : tests check_f178e0000861_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
