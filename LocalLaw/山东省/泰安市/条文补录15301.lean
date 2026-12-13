import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_deea71102baa_10 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_deea71102baa_10 (e : Evidence) :
    review check_deea71102baa_10 e = outcome check_deea71102baa_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_deea71102baa_10.context = .yes ∧ e.party check_deea71102baa_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deea71102baa_10.action = .yes ∧ qualification check_deea71102baa_10 e = .yes :=
  review_iff check_deea71102baa_10 e
example : tests check_deea71102baa_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十六条（节选）　专业性较强的地方性法规草案，应当吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等进行起草。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_deea71102baa_16 : Rule :=
  ⟨"专业性较强的地方性法规草案，", "本分句依上下文确定的适用主体", "", "吸收相关领域的专家参与起草工作，或者委托有关专家、教学科研单位、社会组织等进行起草", .duty⟩
theorem rule_deea71102baa_16 (e : Evidence) :
    review check_deea71102baa_16 e = outcome check_deea71102baa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_deea71102baa_16.context = .yes ∧ e.party check_deea71102baa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_deea71102baa_16.action = .yes ∧ qualification check_deea71102baa_16 e = .yes :=
  review_iff check_deea71102baa_16 e
example : tests check_deea71102baa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第三十四条（节选）　林业部门应当采取措施，鼓励和引导种植户种植不易产生飞絮的树木。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e8a7e200f7a_34 : Rule :=
  ⟨"林业部门", "林业部门", "", "采取措施，鼓励和引导种植户种植不易产生飞絮的树木", .duty⟩
theorem rule_0e8a7e200f7a_34 (e : Evidence) :
    review check_0e8a7e200f7a_34 e = outcome check_0e8a7e200f7a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e8a7e200f7a_34.context = .yes ∧ e.party check_0e8a7e200f7a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e8a7e200f7a_34.action = .yes ∧ qualification check_0e8a7e200f7a_34 e = .yes :=
  review_iff check_0e8a7e200f7a_34 e
example : tests check_0e8a7e200f7a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十九条（节选）　二层以上的社区养老服务设施应当设置电梯等无障碍设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_640fdb30557a_19 : Rule :=
  ⟨"二层以上的社区养老服务设施", "二层以上的社区养老服务设施", "", "设置电梯等无障碍设施", .duty⟩
theorem rule_640fdb30557a_19 (e : Evidence) :
    review check_640fdb30557a_19 e = outcome check_640fdb30557a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_640fdb30557a_19.context = .yes ∧ e.party check_640fdb30557a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640fdb30557a_19.action = .yes ∧ qualification check_640fdb30557a_19 e = .yes :=
  review_iff check_640fdb30557a_19 e
example : tests check_640fdb30557a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十二条（节选）　应急管理、民政、卫生健康、市场监管等部门应当按照各自职责做好居家和社区养老服务安全监督管理工作，强化居家和社区养老的安全和应急保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_640fdb30557a_32 : Rule :=
  ⟨"应急管理、民政、卫生健康、市场监管等部门", "应急管理、民政、卫生健康、市场监管等部门", "", "按照各自职责做好居家和社区养老服务安全监督管理工作，强化居家和社区养老的安全和应急保障", .duty⟩
theorem rule_640fdb30557a_32 (e : Evidence) :
    review check_640fdb30557a_32 e = outcome check_640fdb30557a_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_640fdb30557a_32.context = .yes ∧ e.party check_640fdb30557a_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640fdb30557a_32.action = .yes ∧ qualification check_640fdb30557a_32 e = .yes :=
  review_iff check_640fdb30557a_32 e
example : tests check_640fdb30557a_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四十条（节选）　市、县（市、区）人民政府和有关部门单位应当培育养老服务产业，促进医养康养融合发展，完善扶持配套政策，依托本地气候、泰山地产名中药材、温泉浴养、山地避暑等特色资源，发展气候康养、森林康养、温泉康养、中医药康养、旅居康养等新模式新业态。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_640fdb30557a_40 : Rule :=
  ⟨"市、县（市、区）人民政府和有关部门单位", "市、县（市、区）人民政府和有关部门单位", "", "培育养老服务产业，促进医养康养融合发展，完善扶持配套政策，依托本地气候、泰山地产名中药材、温泉浴养、山地避暑等特色资源，发展气候康养、森林康养、温泉康养、中医药康养、旅居康养等新模式新业态", .duty⟩
theorem rule_640fdb30557a_40 (e : Evidence) :
    review check_640fdb30557a_40 e = outcome check_640fdb30557a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_640fdb30557a_40.context = .yes ∧ e.party check_640fdb30557a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640fdb30557a_40.action = .yes ∧ qualification check_640fdb30557a_40 e = .yes :=
  review_iff check_640fdb30557a_40 e
example : tests check_640fdb30557a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十三条（节选）　严格执行军人及其家属优待规定，积极参与“双拥”和军民、警民共建活动，不得以任何形式侮辱、诽谤英雄烈士和军人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b547e52de0d2_23 : Rule :=
  ⟨"严格执行军人及其家属优待规定，积极参与“双拥”和军民、警民共建活动，", "本分句依上下文确定的适用主体", "", "以任何形式侮辱、诽谤英雄烈士和军人", .ban⟩
theorem rule_b547e52de0d2_23 (e : Evidence) :
    review check_b547e52de0d2_23 e = outcome check_b547e52de0d2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_b547e52de0d2_23.context = .yes ∧ e.party check_b547e52de0d2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b547e52de0d2_23.action = .yes ∧ qualification check_b547e52de0d2_23 e = .yes :=
  review_iff check_b547e52de0d2_23 e
example : tests check_b547e52de0d2_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十九条（节选）　市、县（市、区）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，应当根据本单位或者本行业的特点制定优质服务标准和文明行为规范引导措施，完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供文明便捷高效服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b547e52de0d2_39 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门、医疗机构、金融机构、公共服务企业等，", "本分句依上下文确定的适用主体", "", "根据本单位或者本行业的特点制定优质服务标准和文明行为规范引导措施，完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供文明便捷高效服务", .duty⟩
theorem rule_b547e52de0d2_39 (e : Evidence) :
    review check_b547e52de0d2_39 e = outcome check_b547e52de0d2_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b547e52de0d2_39.context = .yes ∧ e.party check_b547e52de0d2_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b547e52de0d2_39.action = .yes ∧ qualification check_b547e52de0d2_39 e = .yes :=
  review_iff check_b547e52de0d2_39 e
example : tests check_b547e52de0d2_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全以企业为主体、市场为导向、产学研用深度融合的产业技术创新、产业上下游协同创新体系，推动创新链和产业链、产业集群深度融合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54774c10cd03_14 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门", "市、县（市、区）人民政府及其有关部门", "", "建立健全以企业为主体、市场为导向、产学研用深度融合的产业技术创新、产业上下游协同创新体系，推动创新链和产业链、产业集群深度融合", .duty⟩
theorem rule_54774c10cd03_14 (e : Evidence) :
    review check_54774c10cd03_14 e = outcome check_54774c10cd03_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_54774c10cd03_14.context = .yes ∧ e.party check_54774c10cd03_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54774c10cd03_14.action = .yes ∧ qualification check_54774c10cd03_14 e = .yes :=
  review_iff check_54774c10cd03_14 e
example : tests check_54774c10cd03_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
