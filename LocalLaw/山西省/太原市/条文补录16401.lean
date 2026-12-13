import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十一条（节选）　严禁将中小学校教学用地出租、抵押或者以其他方式改变用途，非法谋利。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_22dbd4157278_11 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "将中小学校教学用地出租、抵押或者以其他方式改变用途，非法谋利", .ban⟩
theorem rule_22dbd4157278_11 (e : Evidence) :
    review check_22dbd4157278_11 e = outcome check_22dbd4157278_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_22dbd4157278_11.context = .yes ∧ e.party check_22dbd4157278_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22dbd4157278_11.action = .yes ∧ qualification check_22dbd4157278_11 e = .yes :=
  review_iff check_22dbd4157278_11 e
example : tests check_22dbd4157278_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十六条（节选）　严禁擅自焚烧、掩埋、外运或者混入其他垃圾中倾倒。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_978e1ca95937_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自焚烧、掩埋、外运或者混入其他垃圾中倾倒", .ban⟩
theorem rule_978e1ca95937_46 (e : Evidence) :
    review check_978e1ca95937_46 e = outcome check_978e1ca95937_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_978e1ca95937_46.context = .yes ∧ e.party check_978e1ca95937_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_978e1ca95937_46.action = .yes ∧ qualification check_978e1ca95937_46 e = .yes :=
  review_iff check_978e1ca95937_46 e
example : tests check_978e1ca95937_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第十一条（节选）　车辆通过时，公安交通部门应当保证其优先通行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7eeae4dcf4f9_11 : Rule :=
  ⟨"车辆通过时", "公安交通部门", "", "保证其优先通行", .duty⟩
theorem rule_7eeae4dcf4f9_11 (e : Evidence) :
    review check_7eeae4dcf4f9_11 e = outcome check_7eeae4dcf4f9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eeae4dcf4f9_11.context = .yes ∧ e.party check_7eeae4dcf4f9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eeae4dcf4f9_11.action = .yes ∧ qualification check_7eeae4dcf4f9_11 e = .yes :=
  review_iff check_7eeae4dcf4f9_11 e
example : tests check_7eeae4dcf4f9_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第四十六条（节选）　尚不构成犯罪的，除依法追究法律责任外，市、县（市、区）人民政府林业主管部门可以责令责任人补种树木。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79e935a19015_46 : Rule :=
  ⟨"尚不构成犯罪的，除依法追究法律责任外", "市、县（市、区）人民政府林业主管部门", "", "责令责任人补种树木", .choice⟩
theorem rule_79e935a19015_46 (e : Evidence) :
    review check_79e935a19015_46 e = outcome check_79e935a19015_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_79e935a19015_46.context = .yes ∧ e.party check_79e935a19015_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79e935a19015_46.action = .yes ∧ qualification check_79e935a19015_46 e = .yes :=
  review_iff check_79e935a19015_46 e
example : tests check_79e935a19015_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十九条（节选）　对多次献血者还应当告知累计献血量。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0d1e46b165a9_19 : Rule :=
  ⟨"对多次献血者还", "本分句依上下文确定的适用主体", "", "告知累计献血量", .duty⟩
theorem rule_0d1e46b165a9_19 (e : Evidence) :
    review check_0d1e46b165a9_19 e = outcome check_0d1e46b165a9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d1e46b165a9_19.context = .yes ∧ e.party check_0d1e46b165a9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d1e46b165a9_19.action = .yes ∧ qualification check_0d1e46b165a9_19 e = .yes :=
  review_iff check_0d1e46b165a9_19 e
example : tests check_0d1e46b165a9_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第二十四条（节选）　对解除监管、羁押时尚未治愈的，在释放前7日内通知市卫生计生行政部门，市卫生计生行政部门应当告知其到指定的医疗卫生机构继续治疗。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dad72953b103_24 : Rule :=
  ⟨"对解除监管、羁押时尚未治愈的，在释放前7日内通知市卫生计生行政部门", "市卫生计生行政部门", "", "告知其到指定的医疗卫生机构继续治疗", .duty⟩
theorem rule_dad72953b103_24 (e : Evidence) :
    review check_dad72953b103_24 e = outcome check_dad72953b103_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_dad72953b103_24.context = .yes ∧ e.party check_dad72953b103_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dad72953b103_24.action = .yes ∧ qualification check_dad72953b103_24 e = .yes :=
  review_iff check_dad72953b103_24 e
example : tests check_dad72953b103_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十三条（节选）　尚未办理登记手续临时上道路行驶的机动车，依法应当向公安机关交通管理部门申领临时牌证，并在规定时间内办理注册登记手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_58a46af76686_13 : Rule :=
  ⟨"尚未办理登记手续临时上道路行驶的机动车，依法", "本分句依上下文确定的适用主体", "", "向公安机关交通管理部门申领临时牌证，并在规定时间内办理注册登记手续", .duty⟩
theorem rule_58a46af76686_13 (e : Evidence) :
    review check_58a46af76686_13 e = outcome check_58a46af76686_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a46af76686_13.context = .yes ∧ e.party check_58a46af76686_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a46af76686_13.action = .yes ∧ qualification check_58a46af76686_13 e = .yes :=
  review_iff check_58a46af76686_13 e
example : tests check_58a46af76686_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十七条（节选）　禁止替代他人记分或者组织、介绍替代他人记分，处理道路交通违法行为，非法牟取利益。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_58a46af76686_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "替代他人记分或者组织、介绍替代他人记分，处理道路交通违法行为，非法牟取利益", .ban⟩
theorem rule_58a46af76686_17 (e : Evidence) :
    review check_58a46af76686_17 e = outcome check_58a46af76686_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_58a46af76686_17.context = .yes ∧ e.party check_58a46af76686_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58a46af76686_17.action = .yes ∧ qualification check_58a46af76686_17 e = .yes :=
  review_iff check_58a46af76686_17 e
example : tests check_58a46af76686_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
