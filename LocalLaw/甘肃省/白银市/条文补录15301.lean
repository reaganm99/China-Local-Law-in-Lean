import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4ca6d605263_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_e4ca6d605263_5 (e : Evidence) :
    review check_e4ca6d605263_5 e = outcome check_e4ca6d605263_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4ca6d605263_5.context = .yes ∧ e.party check_e4ca6d605263_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4ca6d605263_5.action = .yes ∧ qualification check_e4ca6d605263_5 e = .yes :=
  review_iff check_e4ca6d605263_5 e
example : tests check_e4ca6d605263_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十五条（节选）　城市管理综合执法部门对查封、扣押的工具和其他物品，应当依法妥善保管和处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8915c30b0427_25 : Rule :=
  ⟨"城市管理综合执法部门对查封、扣押的工具和其他物品，", "本分句依上下文确定的适用主体", "依法", "妥善保管和处置", .duty⟩
theorem rule_8915c30b0427_25 (e : Evidence) :
    review check_8915c30b0427_25 e = outcome check_8915c30b0427_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8915c30b0427_25.context = .yes ∧ e.party check_8915c30b0427_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8915c30b0427_25.action = .yes ∧ qualification check_8915c30b0427_25 e = .yes :=
  review_iff check_8915c30b0427_25 e
example : tests check_8915c30b0427_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十五条（节选）　再生水不得用于饮用、游泳、洗浴、生活洗涤以及食品、药品与饲料生产等不适宜的领域。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb37517ae2c8_15 : Rule :=
  ⟨"再生水", "本分句依上下文确定的适用主体", "", "用于饮用、游泳、洗浴、生活洗涤以及食品、药品与饲料生产等不适宜的领域", .ban⟩
theorem rule_fb37517ae2c8_15 (e : Evidence) :
    review check_fb37517ae2c8_15 e = outcome check_fb37517ae2c8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb37517ae2c8_15.context = .yes ∧ e.party check_fb37517ae2c8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb37517ae2c8_15.action = .yes ∧ qualification check_fb37517ae2c8_15 e = .yes :=
  review_iff check_fb37517ae2c8_15 e
example : tests check_fb37517ae2c8_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十四条（节选）　市、县（区）人民政府住房城乡建设主管部门应当会同同级有关行政主管部门，按照国家有关规定划定城镇再生水利用设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb37517ae2c8_24 : Rule :=
  ⟨"市、县（区）人民政府住房城乡建设主管部门", "市、县（区）人民政府住房城乡建设主管部门", "", "会同同级有关行政主管部门，按照国家有关规定划定城镇再生水利用设施保护范围，并向社会公布", .duty⟩
theorem rule_fb37517ae2c8_24 (e : Evidence) :
    review check_fb37517ae2c8_24 e = outcome check_fb37517ae2c8_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb37517ae2c8_24.context = .yes ∧ e.party check_fb37517ae2c8_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb37517ae2c8_24.action = .yes ∧ qualification check_fb37517ae2c8_24 e = .yes :=
  review_iff check_fb37517ae2c8_24 e
example : tests check_fb37517ae2c8_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f6fbe856662_18 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "建立健全红色文化资源分级分类保护制度，系统挖掘、整理红色文化物质资源和精神资源，建设革命传统教育、爱国主义教育基地", .duty⟩
theorem rule_4f6fbe856662_18 (e : Evidence) :
    review check_4f6fbe856662_18 e = outcome check_4f6fbe856662_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f6fbe856662_18.context = .yes ∧ e.party check_4f6fbe856662_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f6fbe856662_18.action = .yes ∧ qualification check_4f6fbe856662_18 e = .yes :=
  review_iff check_4f6fbe856662_18 e
example : tests check_4f6fbe856662_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
