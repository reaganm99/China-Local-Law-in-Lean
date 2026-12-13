import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第二十一条（节选）　受委托方应当依法或者按照双方约定对委托处理的原始数据、过程数据、衍生数据、结果数据等予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7eb3b047e78_21 : Rule :=
  ⟨"受委托方", "本分句依上下文确定的适用主体", "", "依法或者按照双方约定对委托处理的原始数据、过程数据、衍生数据、结果数据等予以保密", .duty⟩
theorem rule_b7eb3b047e78_21 (e : Evidence) :
    review check_b7eb3b047e78_21 e = outcome check_b7eb3b047e78_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7eb3b047e78_21.context = .yes ∧ e.party check_b7eb3b047e78_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7eb3b047e78_21.action = .yes ∧ qualification check_b7eb3b047e78_21 e = .yes :=
  review_iff check_b7eb3b047e78_21 e
example : tests check_b7eb3b047e78_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十二条（节选）　发生突发事件时，市、县（区）人民政府及其有关部门可以依法要求自然人、法人和非法人组织提供突发事件应对工作所必需的数据，并明确告知数据使用的目的、范围、方式、期限。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7eb3b047e78_42 : Rule :=
  ⟨"发生突发事件时", "市、县（区）人民政府及其有关部门", "依法", "要求自然人、法人和非法人组织提供突发事件应对工作所必需的数据，并明确告知数据使用的目的、范围、方式、期限", .choice⟩
theorem rule_b7eb3b047e78_42 (e : Evidence) :
    review check_b7eb3b047e78_42 e = outcome check_b7eb3b047e78_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7eb3b047e78_42.context = .yes ∧ e.party check_b7eb3b047e78_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7eb3b047e78_42.action = .yes ∧ qualification check_b7eb3b047e78_42 e = .yes :=
  review_iff check_b7eb3b047e78_42 e
example : tests check_b7eb3b047e78_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十七条（节选）　市自然资源部门应当会同城市管理、住房和城乡建设、公安机关交通管理、交通运输、消防救援、人防等部门，按照国家和省有关规定，根据本市的城市发展和停车需求状况，制定建设项目停车设施配建标准，报市人民政府批准后公布实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca3aba27e2bb_17 : Rule :=
  ⟨"市自然资源部门", "市自然资源部门", "", "会同城市管理、住房和城乡建设、公安机关交通管理、交通运输、消防救援、人防等部门，按照国家和省有关规定，根据本市的城市发展和停车需求状况，制定建设项目停车设施配建标准，报市人民政府批准后公布实施", .duty⟩
theorem rule_ca3aba27e2bb_17 (e : Evidence) :
    review check_ca3aba27e2bb_17 e = outcome check_ca3aba27e2bb_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3aba27e2bb_17.context = .yes ∧ e.party check_ca3aba27e2bb_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3aba27e2bb_17.action = .yes ∧ qualification check_ca3aba27e2bb_17 e = .yes :=
  review_iff check_ca3aba27e2bb_17 e
example : tests check_ca3aba27e2bb_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第二十条（节选）　市、县城市管理部门会同自然资源、住房和城乡建设、公安机关交通管理等部门，在征得相关权利人同意后，可以利用待建土地、桥下空间、边角空地等闲置场所，依法设置临时停车场。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca3aba27e2bb_20 : Rule :=
  ⟨"市、县城市管理部门会同自然资源、住房和城乡建设、公安机关交通管理等部门，在征得相关权利人同意后，", "本分句依上下文确定的适用主体", "", "利用待建土地、桥下空间、边角空地等闲置场所，依法设置临时停车场", .choice⟩
theorem rule_ca3aba27e2bb_20 (e : Evidence) :
    review check_ca3aba27e2bb_20 e = outcome check_ca3aba27e2bb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca3aba27e2bb_20.context = .yes ∧ e.party check_ca3aba27e2bb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca3aba27e2bb_20.action = .yes ∧ qualification check_ca3aba27e2bb_20 e = .yes :=
  review_iff check_ca3aba27e2bb_20 e
example : tests check_ca3aba27e2bb_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第十条（节选）　交通运输主管部门在查处道路非法客运时，对没有车辆营运证又无法当场提供其他有效证明的车辆可以予以暂扣。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c099da75f33_10 : Rule :=
  ⟨"交通运输主管部门在查处道路非法客运时，对没有车辆营运证又无法当场提供其他有效证明的车辆", "本分句依上下文确定的适用主体", "", "予以暂扣", .choice⟩
theorem rule_5c099da75f33_10 (e : Evidence) :
    review check_5c099da75f33_10 e = outcome check_5c099da75f33_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c099da75f33_10.context = .yes ∧ e.party check_5c099da75f33_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c099da75f33_10.action = .yes ∧ qualification check_5c099da75f33_10 e = .yes :=
  review_iff check_5c099da75f33_10 e
example : tests check_5c099da75f33_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第六条（节选）　其他国家机关、红十字会以及工会、共产主义青年团、妇女联合会等人民团体，应当做好所属范围内的残疾人社会保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4df25df5a7c3_6 : Rule :=
  ⟨"其他国家机关、红十字会以及工会、共产主义青年团、妇女联合会等人民团体，", "本分句依上下文确定的适用主体", "", "做好所属范围内的残疾人社会保障工作", .duty⟩
theorem rule_4df25df5a7c3_6 (e : Evidence) :
    review check_4df25df5a7c3_6 e = outcome check_4df25df5a7c3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_4df25df5a7c3_6.context = .yes ∧ e.party check_4df25df5a7c3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4df25df5a7c3_6.action = .yes ∧ qualification check_4df25df5a7c3_6 e = .yes :=
  review_iff check_4df25df5a7c3_6 e
example : tests check_4df25df5a7c3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十三条（节选）　发生本条第一款第七项、第十四项、第十七项情形的，公安机关接到报警后，应当及时调查并依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbae8a51b995_53 : Rule :=
  ⟨"发生本条第一款第七项、第十四项、第十七项情形的，公安机关接到报警后，", "本分句依上下文确定的适用主体", "及时", "调查并依法处理", .duty⟩
theorem rule_cbae8a51b995_53 (e : Evidence) :
    review check_cbae8a51b995_53 e = outcome check_cbae8a51b995_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbae8a51b995_53.context = .yes ∧ e.party check_cbae8a51b995_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbae8a51b995_53.action = .yes ∧ qualification check_cbae8a51b995_53 e = .yes :=
  review_iff check_cbae8a51b995_53 e
example : tests check_cbae8a51b995_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十九条（节选）　市、县（区）人民政府应当在本条例施行之日起一年内制定物业管理区域内行政执法事项清单，明确行政执法事项和责任部门，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbae8a51b995_59 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "在本条例施行之日起一年内制定物业管理区域内行政执法事项清单，明确行政执法事项和责任部门，并向社会公布", .duty⟩
theorem rule_cbae8a51b995_59 (e : Evidence) :
    review check_cbae8a51b995_59 e = outcome check_cbae8a51b995_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbae8a51b995_59.context = .yes ∧ e.party check_cbae8a51b995_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbae8a51b995_59.action = .yes ∧ qualification check_cbae8a51b995_59 e = .yes :=
  review_iff check_cbae8a51b995_59 e
example : tests check_cbae8a51b995_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第七条（节选）　市场监管、生态环境、文化广电和旅游、公安等行政管理部门应当对露天市场开展监督检查，依法查处违法行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c74c73cc40bd_7 : Rule :=
  ⟨"市场监管、生态环境、文化广电和旅游、公安等行政管理部门", "市场监管、生态环境、文化广电和旅游、公安等行政管理部门", "", "对露天市场开展监督检查，依法查处违法行为", .duty⟩
theorem rule_c74c73cc40bd_7 (e : Evidence) :
    review check_c74c73cc40bd_7 e = outcome check_c74c73cc40bd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c74c73cc40bd_7.context = .yes ∧ e.party check_c74c73cc40bd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c74c73cc40bd_7.action = .yes ∧ qualification check_c74c73cc40bd_7 e = .yes :=
  review_iff check_c74c73cc40bd_7 e
example : tests check_c74c73cc40bd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
