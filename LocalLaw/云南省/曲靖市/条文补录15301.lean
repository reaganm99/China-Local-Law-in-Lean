import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《曲靖市严重精神障碍患者救助保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b458fd2e004c2
原文节选
第十二条（节选）　基层医疗卫生机构及相关人员应当按照规定对辖区内严重精神障碍患者开展随访服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4941c8b91a10_12 : Rule :=
  ⟨"基层医疗卫生机构及相关人员", "基层医疗卫生机构及相关人员", "", "按照规定对辖区内严重精神障碍患者开展随访服务", .duty⟩
theorem rule_4941c8b91a10_12 (e : Evidence) :
    review check_4941c8b91a10_12 e = outcome check_4941c8b91a10_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4941c8b91a10_12.context = .yes ∧ e.party check_4941c8b91a10_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4941c8b91a10_12.action = .yes ∧ qualification check_4941c8b91a10_12 e = .yes :=
  review_iff check_4941c8b91a10_12 e
example : tests check_4941c8b91a10_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关州（市）人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_79d7e9ae22cb_68 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关州（市）人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施", .choice⟩
theorem rule_79d7e9ae22cb_68 (e : Evidence) :
    review check_79d7e9ae22cb_68 e = outcome check_79d7e9ae22cb_68.mode true ↔ e.sameEvent = true ∧
    e.applies check_79d7e9ae22cb_68.context = .yes ∧ e.party check_79d7e9ae22cb_68.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79d7e9ae22cb_68.action = .yes ∧ qualification check_79d7e9ae22cb_68 e = .yes :=
  review_iff check_79d7e9ae22cb_68 e
example : tests check_79d7e9ae22cb_68 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十八条（节选）　人民法院对于经审查符合立案条件且依法可以调解的行政诉讼案件，根据案件具体情况和当事人意愿，在立案前进行调解。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4a84919ae7a7_38 : Rule :=
  ⟨"人民法院对于经审查符合立案条件且依法", "本分句依上下文确定的适用主体", "", "调解的行政诉讼案件，根据案件具体情况和当事人意愿，在立案前进行调解", .choice⟩
theorem rule_4a84919ae7a7_38 (e : Evidence) :
    review check_4a84919ae7a7_38 e = outcome check_4a84919ae7a7_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a84919ae7a7_38.context = .yes ∧ e.party check_4a84919ae7a7_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a84919ae7a7_38.action = .yes ∧ qualification check_4a84919ae7a7_38 e = .yes :=
  review_iff check_4a84919ae7a7_38 e
example : tests check_4a84919ae7a7_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十五条（节选）　施工单位在工程建设中发现文物、古生物化石的，应当保护现场，立即报告当地文物或者古生物化石主管部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cb872867fa85_15 : Rule :=
  ⟨"施工单位在工程建设中发现文物、古生物化石的，", "本分句依上下文确定的适用主体", "", "保护现场，立即报告当地文物或者古生物化石主管部门", .duty⟩
theorem rule_cb872867fa85_15 (e : Evidence) :
    review check_cb872867fa85_15 e = outcome check_cb872867fa85_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb872867fa85_15.context = .yes ∧ e.party check_cb872867fa85_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb872867fa85_15.action = .yes ∧ qualification check_cb872867fa85_15 e = .yes :=
  review_iff check_cb872867fa85_15 e
example : tests check_cb872867fa85_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
