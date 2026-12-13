import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第二十条（节选）　市、县（区）市场监督管理、农业农村、公安、文化和旅游等部门应当依法开展联合监督检查，推动线上线下一体化执法、跨区域执法协作与维权援助，依法查处违法行为，维护茶叶生产和经营秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_804c3d8efeb6_20 : Rule :=
  ⟨"市、县（区）市场监督管理、农业农村、公安、文化和旅游等部门", "市、县（区）市场监督管理、农业农村、公安、文化和旅游等部门", "依法", "开展联合监督检查，推动线上线下一体化执法、跨区域执法协作与维权援助，依法查处违法行为，维护茶叶生产和经营秩序", .duty⟩
theorem rule_804c3d8efeb6_20 (e : Evidence) :
    review check_804c3d8efeb6_20 e = outcome check_804c3d8efeb6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_804c3d8efeb6_20.context = .yes ∧ e.party check_804c3d8efeb6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_804c3d8efeb6_20.action = .yes ∧ qualification check_804c3d8efeb6_20 e = .yes :=
  review_iff check_804c3d8efeb6_20 e
example : tests check_804c3d8efeb6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当配合有关行政管理部门做好养犬管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1697c28ebab5_4 : Rule :=
  ⟨"乡镇人民政府和街道办事处", "乡镇人民政府和街道办事处", "", "配合有关行政管理部门做好养犬管理工作", .duty⟩
theorem rule_1697c28ebab5_4 (e : Evidence) :
    review check_1697c28ebab5_4 e = outcome check_1697c28ebab5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_1697c28ebab5_4.context = .yes ∧ e.party check_1697c28ebab5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1697c28ebab5_4.action = .yes ∧ qualification check_1697c28ebab5_4 e = .yes :=
  review_iff check_1697c28ebab5_4 e
example : tests check_1697c28ebab5_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第十六条（节选）　养犬人应当承担电子标识等费用，具体标准由相关部门依法核定，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1697c28ebab5_16 : Rule :=
  ⟨"养犬人", "本分句依上下文确定的适用主体", "", "承担电子标识等费用，具体标准由相关部门依法核定，并向社会公布", .duty⟩
theorem rule_1697c28ebab5_16 (e : Evidence) :
    review check_1697c28ebab5_16 e = outcome check_1697c28ebab5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1697c28ebab5_16.context = .yes ∧ e.party check_1697c28ebab5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1697c28ebab5_16.action = .yes ∧ qualification check_1697c28ebab5_16 e = .yes :=
  review_iff check_1697c28ebab5_16 e
example : tests check_1697c28ebab5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第八条（节选）　市、县（区）文物主管部门应当会同城乡规划主管部门划定古建筑保护范围并公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fbcb742542d_8 : Rule :=
  ⟨"市、县（区）文物主管部门", "市、县（区）文物主管部门", "", "会同城乡规划主管部门划定古建筑保护范围并公布", .duty⟩
theorem rule_3fbcb742542d_8 (e : Evidence) :
    review check_3fbcb742542d_8 e = outcome check_3fbcb742542d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fbcb742542d_8.context = .yes ∧ e.party check_3fbcb742542d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fbcb742542d_8.action = .yes ∧ qualification check_3fbcb742542d_8 e = .yes :=
  review_iff check_3fbcb742542d_8 e
example : tests check_3fbcb742542d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第九条（节选）　县（区）文物主管部门应当与古建筑保护责任人签订责任书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3fbcb742542d_9 : Rule :=
  ⟨"县（区）文物主管部门", "县（区）文物主管部门", "", "与古建筑保护责任人签订责任书", .duty⟩
theorem rule_3fbcb742542d_9 (e : Evidence) :
    review check_3fbcb742542d_9 e = outcome check_3fbcb742542d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fbcb742542d_9.context = .yes ∧ e.party check_3fbcb742542d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fbcb742542d_9.action = .yes ∧ qualification check_3fbcb742542d_9 e = .yes :=
  review_iff check_3fbcb742542d_9 e
example : tests check_3fbcb742542d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第九条（节选）　市、县（区）各类档案馆、博物馆、图书馆、纪念馆等国家馆藏机构依法收集的徽州文书档案属于国家所有，不得出卖或者非法转让。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29a86f92f04e_9 : Rule :=
  ⟨"市、县（区）各类档案馆、博物馆、图书馆、纪念馆等国家馆藏机构依法收集的徽州文书档案属于国家所有，", "本分句依上下文确定的适用主体", "", "出卖或者非法转让", .ban⟩
theorem rule_29a86f92f04e_9 (e : Evidence) :
    review check_29a86f92f04e_9 e = outcome check_29a86f92f04e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_29a86f92f04e_9.context = .yes ∧ e.party check_29a86f92f04e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29a86f92f04e_9.action = .yes ∧ qualification check_29a86f92f04e_9 e = .yes :=
  review_iff check_29a86f92f04e_9 e
example : tests check_29a86f92f04e_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十九条（节选）　市、县（区）各类档案馆、博物馆、图书馆、纪念馆等馆藏机构开展徽州文书档案利用工作，可以以数字化副本、缩微品、复制品代替原件。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29a86f92f04e_19 : Rule :=
  ⟨"市、县（区）各类档案馆、博物馆、图书馆、纪念馆等馆藏机构开展徽州文书档案利用工作，", "本分句依上下文确定的适用主体", "", "以数字化副本、缩微品、复制品代替原件", .choice⟩
theorem rule_29a86f92f04e_19 (e : Evidence) :
    review check_29a86f92f04e_19 e = outcome check_29a86f92f04e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_29a86f92f04e_19.context = .yes ∧ e.party check_29a86f92f04e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29a86f92f04e_19.action = .yes ∧ qualification check_29a86f92f04e_19 e = .yes :=
  review_iff check_29a86f92f04e_19 e
example : tests check_29a86f92f04e_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第六条（节选）　风景区内的宫观道院、园林、月华街村落、道观遗址、摩崖石刻、碑刻、古道、古亭等文物古迹、人文景物及其所处的环境和地形、地貌、山体、岩石、水体、古树名木、林木植被、野生动植物、地质遗迹等自然景物和道场、道乐等非物质形态，均属风景名胜资源，应当建立档案，依法加强保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd4986b2bce7_6 : Rule :=
  ⟨"风景区内的宫观道院、园林、月华街村落、道观遗址、摩崖石刻、碑刻、古道、古亭等文物古迹、人文景物及其所处的环境和地形、地貌、山体、岩石、水体、古树名木、林木植被、野生动植物、地质遗迹等自然景物和道场、道乐等非物质形态，均属风景名胜资源，", "本分句依上下文确定的适用主体", "", "建立档案，依法加强保护", .duty⟩
theorem rule_cd4986b2bce7_6 (e : Evidence) :
    review check_cd4986b2bce7_6 e = outcome check_cd4986b2bce7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd4986b2bce7_6.context = .yes ∧ e.party check_cd4986b2bce7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd4986b2bce7_6.action = .yes ∧ qualification check_cd4986b2bce7_6 e = .yes :=
  review_iff check_cd4986b2bce7_6 e
example : tests check_cd4986b2bce7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
