import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第五十一条（节选）　根据区域协调发展的需要，可以会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0230585ca992_51 : Rule :=
  ⟨"根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施", .choice⟩
theorem rule_0230585ca992_51 (e : Evidence) :
    review check_0230585ca992_51 e = outcome check_0230585ca992_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_0230585ca992_51.context = .yes ∧ e.party check_0230585ca992_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0230585ca992_51.action = .yes ∧ qualification check_0230585ca992_51 e = .yes :=
  review_iff check_0230585ca992_51 e
example : tests check_0230585ca992_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第四条（节选）　工业遗产的保护与利用，应当发挥工业遗产所有权人的主体作用，遵循政府引导、社会参与，保护优先、合理利用的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d52a1278cf9_4 : Rule :=
  ⟨"工业遗产的保护与利用，", "本分句依上下文确定的适用主体", "", "发挥工业遗产所有权人的主体作用，遵循政府引导、社会参与，保护优先、合理利用的原则", .duty⟩
theorem rule_5d52a1278cf9_4 (e : Evidence) :
    review check_5d52a1278cf9_4 e = outcome check_5d52a1278cf9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d52a1278cf9_4.context = .yes ∧ e.party check_5d52a1278cf9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d52a1278cf9_4.action = .yes ∧ qualification check_5d52a1278cf9_4 e = .yes :=
  review_iff check_5d52a1278cf9_4 e
example : tests check_5d52a1278cf9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第四十四条（节选）　发生安全事故或者其他突发事件时，物业服务人应当及时采取应急措施并保护现场，按照规定向有关行政主管部门报告并协助处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e18d872fbe8c_44 : Rule :=
  ⟨"发生安全事故或者其他突发事件时，物业服务人", "本分句依上下文确定的适用主体", "及时", "采取应急措施并保护现场，按照规定向有关行政主管部门报告并协助处理", .duty⟩
theorem rule_e18d872fbe8c_44 (e : Evidence) :
    review check_e18d872fbe8c_44 e = outcome check_e18d872fbe8c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18d872fbe8c_44.context = .yes ∧ e.party check_e18d872fbe8c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18d872fbe8c_44.action = .yes ∧ qualification check_e18d872fbe8c_44 e = .yes :=
  review_iff check_e18d872fbe8c_44 e
example : tests check_e18d872fbe8c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十九条（节选）　因突发性事故，造成饮用水水源保护区污染的，或者发生其他可能影响饮用水安全的突发性事件，饮用水供水单位应当采取应急处理措施，向所在地市、县（区）人民政府报告，并向社会公开。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ee218804171f_29 : Rule :=
  ⟨"因突发性事故，造成饮用水水源保护区污染的，或者发生其他可能影响饮用水安全的突发性事件", "饮用水供水单位", "", "采取应急处理措施，向所在地市、县（区）人民政府报告，并向社会公开", .duty⟩
theorem rule_ee218804171f_29 (e : Evidence) :
    review check_ee218804171f_29 e = outcome check_ee218804171f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee218804171f_29.context = .yes ∧ e.party check_ee218804171f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee218804171f_29.action = .yes ∧ qualification check_ee218804171f_29 e = .yes :=
  review_iff check_ee218804171f_29 e
example : tests check_ee218804171f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
