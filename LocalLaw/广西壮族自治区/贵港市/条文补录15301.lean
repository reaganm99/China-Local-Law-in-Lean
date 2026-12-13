import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十四条（节选）　市、县（市、区）人民政府应当制定相关政策，鼓励和支持社会资本方参与畜禽养殖废弃物综合利用和无害化处理的设施建设与运营，开展粪肥收运施用服务，为畜禽粪肥商品化、资源化利用提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f912e94e4d4f_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "制定相关政策，鼓励和支持社会资本方参与畜禽养殖废弃物综合利用和无害化处理的设施建设与运营，开展粪肥收运施用服务，为畜禽粪肥商品化、资源化利用提供便利", .duty⟩
theorem rule_f912e94e4d4f_14 (e : Evidence) :
    review check_f912e94e4d4f_14 e = outcome check_f912e94e4d4f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f912e94e4d4f_14.context = .yes ∧ e.party check_f912e94e4d4f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f912e94e4d4f_14.action = .yes ∧ qualification check_f912e94e4d4f_14 e = .yes :=
  review_iff check_f912e94e4d4f_14 e
example : tests check_f912e94e4d4f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第二十二条（节选）　市人民政府可以根据市畜牧业发展实际情况对畜禽养殖专业户和散养户规模标准进行调整。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f912e94e4d4f_22 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "根据市畜牧业发展实际情况对畜禽养殖专业户和散养户规模标准进行调整", .choice⟩
theorem rule_f912e94e4d4f_22 (e : Evidence) :
    review check_f912e94e4d4f_22 e = outcome check_f912e94e4d4f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f912e94e4d4f_22.context = .yes ∧ e.party check_f912e94e4d4f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f912e94e4d4f_22.action = .yes ∧ qualification check_f912e94e4d4f_22 e = .yes :=
  review_iff check_f912e94e4d4f_22 e
example : tests check_f912e94e4d4f_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第二十三条（节选）　本市行政区域内畜禽养殖专业户规模标准以下的以非经营为目的的畜禽养殖户，造成畜禽养殖污染的，可以参照本条例执行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f912e94e4d4f_23 : Rule :=
  ⟨"本市行政区域内畜禽养殖专业户规模标准以下的以非经营为目的的畜禽养殖户，造成畜禽养殖污染的，", "本分句依上下文确定的适用主体", "", "参照本条例执行", .choice⟩
theorem rule_f912e94e4d4f_23 (e : Evidence) :
    review check_f912e94e4d4f_23 e = outcome check_f912e94e4d4f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f912e94e4d4f_23.context = .yes ∧ e.party check_f912e94e4d4f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f912e94e4d4f_23.action = .yes ∧ qualification check_f912e94e4d4f_23 e = .yes :=
  review_iff check_f912e94e4d4f_23 e
example : tests check_f912e94e4d4f_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_220289818c48_78 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_220289818c48_78 (e : Evidence) :
    review check_220289818c48_78 e = outcome check_220289818c48_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_220289818c48_78.context = .yes ∧ e.party check_220289818c48_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_220289818c48_78.action = .yes ∧ qualification check_220289818c48_78 e = .yes :=
  review_iff check_220289818c48_78 e
example : tests check_220289818c48_78 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
