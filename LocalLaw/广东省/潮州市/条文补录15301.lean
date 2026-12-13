import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第四十一条（节选）　市、县（区）文化和旅游、公安、应急管理、卫生、税务、交通运输、市场监督管理、城管执法等有关主管部门，应当加强对文化旅游经营者的教育培训，定期或者不定期组织开展文明经商、依法纳税、应急管理、交通安全、公共卫生、食品安全、城市环境卫生的免费培训，提高文化旅游从业人员的综合素质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b4f352f131a_41 : Rule :=
  ⟨"市、县（区）文化和旅游、公安、应急管理、卫生、税务、交通运输、市场监督管理、城管执法等有关主管部门，", "本分句依上下文确定的适用主体", "", "加强对文化旅游经营者的教育培训，定期或者不定期组织开展文明经商、依法纳税、应急管理、交通安全、公共卫生、食品安全、城市环境卫生的免费培训，提高文化旅游从业人员的综合素质", .duty⟩
theorem rule_2b4f352f131a_41 (e : Evidence) :
    review check_2b4f352f131a_41 e = outcome check_2b4f352f131a_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4f352f131a_41.context = .yes ∧ e.party check_2b4f352f131a_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4f352f131a_41.action = .yes ∧ qualification check_2b4f352f131a_41 e = .yes :=
  review_iff check_2b4f352f131a_41 e
example : tests check_2b4f352f131a_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十条（节选）　市、县（区）人民政府应当通过开展多种形式的生物多样性保护宣传教育活动，引导公众积极参与生物多样性保护，充分发挥民间公益性组织和慈善机构的作用，共同推进生物多样性保护和可持续利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de722df97af_10 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "通过开展多种形式的生物多样性保护宣传教育活动，引导公众积极参与生物多样性保护，充分发挥民间公益性组织和慈善机构的作用，共同推进生物多样性保护和可持续利用", .duty⟩
theorem rule_6de722df97af_10 (e : Evidence) :
    review check_6de722df97af_10 e = outcome check_6de722df97af_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_10.context = .yes ∧ e.party check_6de722df97af_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_10.action = .yes ∧ qualification check_6de722df97af_10 e = .yes :=
  review_iff check_6de722df97af_10 e
example : tests check_6de722df97af_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十二条（节选）　市、县（区）人民政府可以根据资源调查的情况，综合生态系统类型的代表性、特殊生态功能，以及物种的丰富程度、珍稀濒危程度、地区代表性、科学研究价值等因素，对国家和省划定的生物多样性保护优先区域进行细化，并向社会公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de722df97af_12 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "根据资源调查的情况，综合生态系统类型的代表性、特殊生态功能，以及物种的丰富程度、珍稀濒危程度、地区代表性、科学研究价值等因素，对国家和省划定的生物多样性保护优先区域进行细化，并向社会公布", .choice⟩
theorem rule_6de722df97af_12 (e : Evidence) :
    review check_6de722df97af_12 e = outcome check_6de722df97af_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_12.context = .yes ∧ e.party check_6de722df97af_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_12.action = .yes ∧ qualification check_6de722df97af_12 e = .yes :=
  review_iff check_6de722df97af_12 e
example : tests check_6de722df97af_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十三条（节选）　生物多样性保护名录应当根据生物多样性的调查、监测、评估情况适时更新和调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de722df97af_13 : Rule :=
  ⟨"生物多样性保护名录", "生物多样性保护名录", "", "根据生物多样性的调查、监测、评估情况适时更新和调整", .duty⟩
theorem rule_6de722df97af_13 (e : Evidence) :
    review check_6de722df97af_13 e = outcome check_6de722df97af_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_13.context = .yes ∧ e.party check_6de722df97af_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_13.action = .yes ∧ qualification check_6de722df97af_13 e = .yes :=
  review_iff check_6de722df97af_13 e
example : tests check_6de722df97af_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第十五条（节选）　市、县（区）人民政府及相关部门应当按照职责分工，对中华穿山甲、鼋（韩江鼋）、黄嘴白鹭、黑嘴鸥等国家一级保护野生动物，花鳗鲡、中华鬣羚、白鹇、栗喉蜂虎、高山棘螈、紫水鸡等国家二级保护野生动物及潮州莸、潮州堇菜、潮州越橘等特有珍稀野生物种、物种生存生态环境空间及其生物链实施重点保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de722df97af_15 : Rule :=
  ⟨"市、县（区）人民政府及相关部门", "市、县（区）人民政府及相关部门", "", "按照职责分工，对中华穿山甲、鼋（韩江鼋）、黄嘴白鹭、黑嘴鸥等国家一级保护野生动物，花鳗鲡、中华鬣羚、白鹇、栗喉蜂虎、高山棘螈、紫水鸡等国家二级保护野生动物及潮州莸、潮州堇菜、潮州越橘等特有珍稀野生物种、物种生存生态环境空间及其生物链实施重点保护", .duty⟩
theorem rule_6de722df97af_15 (e : Evidence) :
    review check_6de722df97af_15 e = outcome check_6de722df97af_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_15.context = .yes ∧ e.party check_6de722df97af_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_15.action = .yes ∧ qualification check_6de722df97af_15 e = .yes :=
  review_iff check_6de722df97af_15 e
example : tests check_6de722df97af_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
原文节选
第二十三条（节选）　市、县（区）人民政府对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及特有的生态系统，应当优先制定修复方案，进行治理和恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6de722df97af_23 : Rule :=
  ⟨"市、县（区）人民政府对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及特有的生态系统，", "本分句依上下文确定的适用主体", "优先", "制定修复方案，进行治理和恢复", .duty⟩
theorem rule_6de722df97af_23 (e : Evidence) :
    review check_6de722df97af_23 e = outcome check_6de722df97af_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6de722df97af_23.context = .yes ∧ e.party check_6de722df97af_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6de722df97af_23.action = .yes ∧ qualification check_6de722df97af_23 e = .yes :=
  review_iff check_6de722df97af_23 e
example : tests check_6de722df97af_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十八条（节选）　韩江流域水环境保护应当注重水生态环境安全，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2c098f55f5e7_28 : Rule :=
  ⟨"韩江流域水环境保护", "韩江流域水环境保护", "", "注重水生态环境安全，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施", .duty⟩
theorem rule_2c098f55f5e7_28 (e : Evidence) :
    review check_2c098f55f5e7_28 e = outcome check_2c098f55f5e7_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c098f55f5e7_28.context = .yes ∧ e.party check_2c098f55f5e7_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c098f55f5e7_28.action = .yes ∧ qualification check_2c098f55f5e7_28 e = .yes :=
  review_iff check_2c098f55f5e7_28 e
example : tests check_2c098f55f5e7_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第三十四条（节选）　黄冈河流域水环境保护应当注重水生态环境安全，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2c06bf84c40_34 : Rule :=
  ⟨"黄冈河流域水环境保护", "黄冈河流域水环境保护", "", "注重水生态环境安全，保持河流自然流向和河道自然形态，采取生态护岸、保护河道洲滩和河流生态系统修复等措施", .duty⟩
theorem rule_e2c06bf84c40_34 (e : Evidence) :
    review check_e2c06bf84c40_34 e = outcome check_e2c06bf84c40_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2c06bf84c40_34.context = .yes ∧ e.party check_e2c06bf84c40_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2c06bf84c40_34.action = .yes ∧ qualification check_e2c06bf84c40_34 e = .yes :=
  review_iff check_e2c06bf84c40_34 e
example : tests check_e2c06bf84c40_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
