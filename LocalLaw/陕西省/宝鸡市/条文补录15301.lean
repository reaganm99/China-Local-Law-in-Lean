import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b74a5cc24ea3_46 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、市人民代表大会常务委员会各工作委员会以及县（区）人民代表大会常务委员会，", "本分句依上下文确定的适用主体", "", "向市人民代表大会常务委员会提出市地方性法规解释的要求，或者依法提出相关法规案", .choice⟩
theorem rule_b74a5cc24ea3_46 (e : Evidence) :
    review check_b74a5cc24ea3_46 e = outcome check_b74a5cc24ea3_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_b74a5cc24ea3_46.context = .yes ∧ e.party check_b74a5cc24ea3_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b74a5cc24ea3_46.action = .yes ∧ qualification check_b74a5cc24ea3_46 e = .yes :=
  review_iff check_b74a5cc24ea3_46 e
example : tests check_b74a5cc24ea3_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第二十一条（节选）　市、县（区）人民政府应当采取措施限制高硫分、高灰分煤炭的开采。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0af3265117b0_21 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "采取措施限制高硫分、高灰分煤炭的开采", .duty⟩
theorem rule_0af3265117b0_21 (e : Evidence) :
    review check_0af3265117b0_21 e = outcome check_0af3265117b0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0af3265117b0_21.context = .yes ∧ e.party check_0af3265117b0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0af3265117b0_21.action = .yes ∧ qualification check_0af3265117b0_21 e = .yes :=
  review_iff check_0af3265117b0_21 e
example : tests check_0af3265117b0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三十四条（节选）　工程渣土等建筑垃圾应当进行资源化处理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0af3265117b0_34 : Rule :=
  ⟨"工程渣土等建筑垃圾", "本分句依上下文确定的适用主体", "", "进行资源化处理", .duty⟩
theorem rule_0af3265117b0_34 (e : Evidence) :
    review check_0af3265117b0_34 e = outcome check_0af3265117b0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0af3265117b0_34.context = .yes ∧ e.party check_0af3265117b0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0af3265117b0_34.action = .yes ∧ qualification check_0af3265117b0_34 e = .yes :=
  review_iff check_0af3265117b0_34 e
example : tests check_0af3265117b0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
