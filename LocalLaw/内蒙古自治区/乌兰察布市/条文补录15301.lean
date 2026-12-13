import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0250b44c6cf1_67 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_0250b44c6cf1_67 (e : Evidence) :
    review check_0250b44c6cf1_67 e = outcome check_0250b44c6cf1_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_0250b44c6cf1_67.context = .yes ∧ e.party check_0250b44c6cf1_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0250b44c6cf1_67.action = .yes ∧ qualification check_0250b44c6cf1_67 e = .yes :=
  review_iff check_0250b44c6cf1_67 e
example : tests check_0250b44c6cf1_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十条（节选）　市以及两湖流域所在地旗县级人民代表大会常务委员会，应当听取和审议本级人民政府关于两湖保护情况的专项工作报告，对本条例实施情况组织执法检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2eef9ef52d6b_30 : Rule :=
  ⟨"市以及两湖流域所在地旗县级人民代表大会常务委员会，", "本分句依上下文确定的适用主体", "", "听取和审议本级人民政府关于两湖保护情况的专项工作报告，对本条例实施情况组织执法检查", .duty⟩
theorem rule_2eef9ef52d6b_30 (e : Evidence) :
    review check_2eef9ef52d6b_30 e = outcome check_2eef9ef52d6b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2eef9ef52d6b_30.context = .yes ∧ e.party check_2eef9ef52d6b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2eef9ef52d6b_30.action = .yes ∧ qualification check_2eef9ef52d6b_30 e = .yes :=
  review_iff check_2eef9ef52d6b_30 e
example : tests check_2eef9ef52d6b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌兰察布市见义勇为人员奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb
原文节选
第二十二条（节选）　对见义勇为人员及其家属，公安等部门应当采取有效措施予以保护，防止遭受打击报复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9905b1f4c055_22 : Rule :=
  ⟨"对见义勇为人员及其家属", "公安等部门", "", "采取有效措施予以保护，防止遭受打击报复", .duty⟩
theorem rule_9905b1f4c055_22 (e : Evidence) :
    review check_9905b1f4c055_22 e = outcome check_9905b1f4c055_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_9905b1f4c055_22.context = .yes ∧ e.party check_9905b1f4c055_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9905b1f4c055_22.action = .yes ∧ qualification check_9905b1f4c055_22 e = .yes :=
  review_iff check_9905b1f4c055_22 e
example : tests check_9905b1f4c055_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十条（节选）　引进的物种应当满足生态安全性和生物多样性保护要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7453f5508b8e_10 : Rule :=
  ⟨"引进的物种", "本分句依上下文确定的适用主体", "", "满足生态安全性和生物多样性保护要求", .duty⟩
theorem rule_7453f5508b8e_10 (e : Evidence) :
    review check_7453f5508b8e_10 e = outcome check_7453f5508b8e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7453f5508b8e_10.context = .yes ∧ e.party check_7453f5508b8e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7453f5508b8e_10.action = .yes ∧ qualification check_7453f5508b8e_10 e = .yes :=
  review_iff check_7453f5508b8e_10 e
example : tests check_7453f5508b8e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第十八条（节选）　市人民代表大会常务委员会以及察右中旗、察右后旗、卓资县人民代表大会常务委员会，应当听取和审议本级人民政府关于辉腾锡勒草原保护情况的专项工作报告，对本条例实施情况组织执法检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7453f5508b8e_18 : Rule :=
  ⟨"市人民代表大会常务委员会以及察右中旗、察右后旗、卓资县人民代表大会常务委员会，", "本分句依上下文确定的适用主体", "", "听取和审议本级人民政府关于辉腾锡勒草原保护情况的专项工作报告，对本条例实施情况组织执法检查", .duty⟩
theorem rule_7453f5508b8e_18 (e : Evidence) :
    review check_7453f5508b8e_18 e = outcome check_7453f5508b8e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7453f5508b8e_18.context = .yes ∧ e.party check_7453f5508b8e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7453f5508b8e_18.action = .yes ∧ qualification check_7453f5508b8e_18 e = .yes :=
  review_iff check_7453f5508b8e_18 e
example : tests check_7453f5508b8e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
