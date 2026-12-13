import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2653133ec44d_57 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_2653133ec44d_57 (e : Evidence) :
    review check_2653133ec44d_57 e = outcome check_2653133ec44d_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_2653133ec44d_57.context = .yes ∧ e.party check_2653133ec44d_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2653133ec44d_57.action = .yes ∧ qualification check_2653133ec44d_57 e = .yes :=
  review_iff check_2653133ec44d_57 e
example : tests check_2653133ec44d_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第七条（节选）　市、县（区）人民政府应当严格落实爱国卫生运动制度，定期统一开展卫生消杀活动，消灭“四害”，清除卫生死角和病媒生物孳生地；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eed03bb2e2ef_7 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "严格落实爱国卫生运动制度，定期统一开展卫生消杀活动，消灭“四害”，清除卫生死角和病媒生物孳生地", .duty⟩
theorem rule_eed03bb2e2ef_7 (e : Evidence) :
    review check_eed03bb2e2ef_7 e = outcome check_eed03bb2e2ef_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_eed03bb2e2ef_7.context = .yes ∧ e.party check_eed03bb2e2ef_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eed03bb2e2ef_7.action = .yes ∧ qualification check_eed03bb2e2ef_7 e = .yes :=
  review_iff check_eed03bb2e2ef_7 e
example : tests check_eed03bb2e2ef_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第八条（节选）　车站、政务大厅、医疗机构、文化体育场馆、旅游景区景点和大型商场、超市、农贸市场等公共场所的管理单位，应当在显著位置设置文明行为提示标识和必要的辅助设施，引导公民遵守公共秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cbbd90c03a4a_8 : Rule :=
  ⟨"车站、政务大厅、医疗机构、文化体育场馆、旅游景区景点和大型商场、超市、农贸市场等公共场所的管理单位，", "本分句依上下文确定的适用主体", "", "在显著位置设置文明行为提示标识和必要的辅助设施，引导公民遵守公共秩序", .duty⟩
theorem rule_cbbd90c03a4a_8 (e : Evidence) :
    review check_cbbd90c03a4a_8 e = outcome check_cbbd90c03a4a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_cbbd90c03a4a_8.context = .yes ∧ e.party check_cbbd90c03a4a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cbbd90c03a4a_8.action = .yes ∧ qualification check_cbbd90c03a4a_8 e = .yes :=
  review_iff check_cbbd90c03a4a_8 e
example : tests check_cbbd90c03a4a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《莆田市木兰溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
原文节选
第三十四条（节选）　渔业主管部门应当依法在流域内实施国家、本省关于禁渔期、禁渔区的规定，并设立禁渔标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0ba4add2a02_34 : Rule :=
  ⟨"渔业主管部门", "渔业主管部门", "依法", "在流域内实施国家、本省关于禁渔期、禁渔区的规定，并设立禁渔标志", .duty⟩
theorem rule_e0ba4add2a02_34 (e : Evidence) :
    review check_e0ba4add2a02_34 e = outcome check_e0ba4add2a02_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0ba4add2a02_34.context = .yes ∧ e.party check_e0ba4add2a02_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0ba4add2a02_34.action = .yes ∧ qualification check_e0ba4add2a02_34 e = .yes :=
  review_iff check_e0ba4add2a02_34 e
example : tests check_e0ba4add2a02_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
