import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，协同制定地方性法规，在本市或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a4070e826e5_13 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会，建立区域协同立法工作机制，协同制定地方性法规，在本市或者有关区域内实施", .choice⟩
theorem rule_6a4070e826e5_13 (e : Evidence) :
    review check_6a4070e826e5_13 e = outcome check_6a4070e826e5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a4070e826e5_13.context = .yes ∧ e.party check_6a4070e826e5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a4070e826e5_13.action = .yes ∧ qualification check_6a4070e826e5_13 e = .yes :=
  review_iff check_6a4070e826e5_13 e
example : tests check_6a4070e826e5_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第十四条（节选）　规定本市特别重大事项的地方性法规，以及法律规定由市人民代表大会制定的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a4070e826e5_14 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，以及法律规定由市人民代表大会制定的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_6a4070e826e5_14 (e : Evidence) :
    review check_6a4070e826e5_14 e = outcome check_6a4070e826e5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a4070e826e5_14.context = .yes ∧ e.party check_6a4070e826e5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a4070e826e5_14.action = .yes ∧ qualification check_6a4070e826e5_14 e = .yes :=
  review_iff check_6a4070e826e5_14 e
example : tests check_6a4070e826e5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第十条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4644d65bf309_10 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组，代表小组会议推选小组召集人", .choice⟩
theorem rule_4644d65bf309_10 (e : Evidence) :
    review check_4644d65bf309_10 e = outcome check_4644d65bf309_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4644d65bf309_10.context = .yes ∧ e.party check_4644d65bf309_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4644d65bf309_10.action = .yes ∧ qualification check_4644d65bf309_10 e = .yes :=
  review_iff check_4644d65bf309_10 e
example : tests check_4644d65bf309_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十八条（节选）　使用化肥和农药对镜泊湖湖体和入湖水体造成严重污染的，牡丹江市、宁安市人民政府可以划定一定区域，限制使用化肥和农药。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7621443fc67e_18 : Rule :=
  ⟨"使用化肥和农药对镜泊湖湖体和入湖水体造成严重污染的", "牡丹江市、宁安市人民政府", "", "划定一定区域，限制使用化肥和农药", .choice⟩
theorem rule_7621443fc67e_18 (e : Evidence) :
    review check_7621443fc67e_18 e = outcome check_7621443fc67e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7621443fc67e_18.context = .yes ∧ e.party check_7621443fc67e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7621443fc67e_18.action = .yes ∧ qualification check_7621443fc67e_18 e = .yes :=
  review_iff check_7621443fc67e_18 e
example : tests check_7621443fc67e_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十一条（节选）　水产养殖企业应当合理开发渔业资源，优化水产养殖结构，推广生态养殖，按照有关规定制定人工增殖放流计划和生产计划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7621443fc67e_21 : Rule :=
  ⟨"水产养殖企业", "水产养殖企业", "", "合理开发渔业资源，优化水产养殖结构，推广生态养殖，按照有关规定制定人工增殖放流计划和生产计划", .duty⟩
theorem rule_7621443fc67e_21 (e : Evidence) :
    review check_7621443fc67e_21 e = outcome check_7621443fc67e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7621443fc67e_21.context = .yes ∧ e.party check_7621443fc67e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7621443fc67e_21.action = .yes ∧ qualification check_7621443fc67e_21 e = .yes :=
  review_iff check_7621443fc67e_21 e
example : tests check_7621443fc67e_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第二十七条（节选）　牡丹江市、宁安市人民政府农业农村等主管部门应当加强镜泊湖水生生物资源养护，科学规范开展水生生物增殖放流，加强水生外来入侵物种防控管理，保护镜泊湖水生生物多样性和生态平衡。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7621443fc67e_27 : Rule :=
  ⟨"牡丹江市、宁安市人民政府农业农村等主管部门", "牡丹江市、宁安市人民政府农业农村等主管部门", "", "加强镜泊湖水生生物资源养护，科学规范开展水生生物增殖放流，加强水生外来入侵物种防控管理，保护镜泊湖水生生物多样性和生态平衡", .duty⟩
theorem rule_7621443fc67e_27 (e : Evidence) :
    review check_7621443fc67e_27 e = outcome check_7621443fc67e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7621443fc67e_27.context = .yes ∧ e.party check_7621443fc67e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7621443fc67e_27.action = .yes ∧ qualification check_7621443fc67e_27 e = .yes :=
  review_iff check_7621443fc67e_27 e
example : tests check_7621443fc67e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
