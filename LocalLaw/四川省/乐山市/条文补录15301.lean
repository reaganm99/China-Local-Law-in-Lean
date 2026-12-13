import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十八条（节选）　绿心范围应当划定为畜禽养殖禁养区、高污染燃料禁燃区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d878293bde03_18 : Rule :=
  ⟨"绿心范围", "本分句依上下文确定的适用主体", "", "划定为畜禽养殖禁养区、高污染燃料禁燃区", .duty⟩
theorem rule_d878293bde03_18 (e : Evidence) :
    review check_d878293bde03_18 e = outcome check_d878293bde03_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d878293bde03_18.context = .yes ∧ e.party check_d878293bde03_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d878293bde03_18.action = .yes ∧ qualification check_d878293bde03_18 e = .yes :=
  review_iff check_d878293bde03_18 e
example : tests check_d878293bde03_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十三条（节选）　严格控制货运车辆在城市建成区道路上行驶，确需行驶的，应当严格按照公安机关交通管理部门的通行管理措施通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aaf9b5d74ea_33 : Rule :=
  ⟨"严格控制货运车辆在城市建成区道路上行驶，确需行驶的，", "本分句依上下文确定的适用主体", "", "严格按照公安机关交通管理部门的通行管理措施通行", .duty⟩
theorem rule_2aaf9b5d74ea_33 (e : Evidence) :
    review check_2aaf9b5d74ea_33 e = outcome check_2aaf9b5d74ea_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aaf9b5d74ea_33.context = .yes ∧ e.party check_2aaf9b5d74ea_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aaf9b5d74ea_33.action = .yes ∧ qualification check_2aaf9b5d74ea_33 e = .yes :=
  review_iff check_2aaf9b5d74ea_33 e
example : tests check_2aaf9b5d74ea_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第四十一条（节选）　城市管理行政执法部门作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的，市、县（市、区）人民政府可以责成城市管理行政执法部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2aaf9b5d74ea_41 : Rule :=
  ⟨"城市管理行政执法部门作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的", "市、县（市、区）人民政府", "", "责成城市管理行政执法部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_2aaf9b5d74ea_41 (e : Evidence) :
    review check_2aaf9b5d74ea_41 e = outcome check_2aaf9b5d74ea_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aaf9b5d74ea_41.context = .yes ∧ e.party check_2aaf9b5d74ea_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aaf9b5d74ea_41.action = .yes ∧ qualification check_2aaf9b5d74ea_41 e = .yes :=
  review_iff check_2aaf9b5d74ea_41 e
example : tests check_2aaf9b5d74ea_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十八条（节选）　市、县级人民政府住房城乡建设主管部门应当会同有关部门建立健全海绵城市设施运行维护管理机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0388459e1c40_18 : Rule :=
  ⟨"市、县级人民政府住房城乡建设主管部门", "市、县级人民政府住房城乡建设主管部门", "", "会同有关部门建立健全海绵城市设施运行维护管理机制", .duty⟩
theorem rule_0388459e1c40_18 (e : Evidence) :
    review check_0388459e1c40_18 e = outcome check_0388459e1c40_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0388459e1c40_18.context = .yes ∧ e.party check_0388459e1c40_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0388459e1c40_18.action = .yes ∧ qualification check_0388459e1c40_18 e = .yes :=
  review_iff check_0388459e1c40_18 e
example : tests check_0388459e1c40_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第十四条（节选）　对生态区位重要、生态功能明显、野生动植物集中、生物多样性丰富的区域，应当建立生物多样性保护基地、重要物种栖息地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ddf28d3f5e0_14 : Rule :=
  ⟨"对生态区位重要、生态功能明显、野生动植物集中、生物多样性丰富的区域，", "本分句依上下文确定的适用主体", "", "建立生物多样性保护基地、重要物种栖息地", .duty⟩
theorem rule_6ddf28d3f5e0_14 (e : Evidence) :
    review check_6ddf28d3f5e0_14 e = outcome check_6ddf28d3f5e0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddf28d3f5e0_14.context = .yes ∧ e.party check_6ddf28d3f5e0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddf28d3f5e0_14.action = .yes ∧ qualification check_6ddf28d3f5e0_14 e = .yes :=
  review_iff check_6ddf28d3f5e0_14 e
example : tests check_6ddf28d3f5e0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
