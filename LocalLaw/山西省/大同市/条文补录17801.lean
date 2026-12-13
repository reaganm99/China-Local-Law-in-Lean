import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十一条（节选）　还可以听取和审查本乡、镇经济、文化事业和公共事业建设情况的报告，民政工作情况的报告，乡、镇企业经营情况的报告，以及其他重大事项的专题报告，代表议案，建议、批评和意见办理情况的报告。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5b8472ceeae1_11 : Rule :=
  ⟨"还", "本分句依上下文确定的适用主体", "", "听取和审查本乡、镇经济、文化事业和公共事业建设情况的报告，民政工作情况的报告，乡、镇企业经营情况的报告，以及其他重大事项的专题报告，代表议案，建议、批评和意见办理情况的报告", .choice⟩
theorem rule_5b8472ceeae1_11 (e : Evidence) :
    review check_5b8472ceeae1_11 e = outcome check_5b8472ceeae1_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_5b8472ceeae1_11.context = .yes ∧ e.party check_5b8472ceeae1_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5b8472ceeae1_11.action = .yes ∧ qualification check_5b8472ceeae1_11 e = .yes :=
  review_iff check_5b8472ceeae1_11 e
example : tests check_5b8472ceeae1_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第二十四条（节选）　再生资源回收经营者对回收的再生资源应当根据不同属性及时分拣、整理、打包、运输、加工和处理，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b32ac3500a45_24 : Rule :=
  ⟨"再生资源回收经营者对回收的再生资源", "本分句依上下文确定的适用主体", "", "根据不同属性及时分拣、整理、打包、运输、加工和处理", .duty⟩
theorem rule_b32ac3500a45_24 (e : Evidence) :
    review check_b32ac3500a45_24 e = outcome check_b32ac3500a45_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32ac3500a45_24.context = .yes ∧ e.party check_b32ac3500a45_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32ac3500a45_24.action = .yes ∧ qualification check_b32ac3500a45_24 e = .yes :=
  review_iff check_b32ac3500a45_24 e
example : tests check_b32ac3500a45_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第三十三条（节选）　供用热双方发生供热争议的，可以按照供用热合同协商解决，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_972a537b5bc5_33 : Rule :=
  ⟨"供用热双方发生供热争议的，", "本分句依上下文确定的适用主体", "", "按照供用热合同协商解决", .choice⟩
theorem rule_972a537b5bc5_33 (e : Evidence) :
    review check_972a537b5bc5_33 e = outcome check_972a537b5bc5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_972a537b5bc5_33.context = .yes ∧ e.party check_972a537b5bc5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972a537b5bc5_33.action = .yes ∧ qualification check_972a537b5bc5_33 e = .yes :=
  review_iff check_972a537b5bc5_33 e
example : tests check_972a537b5bc5_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十三条（节选）　公共厕所、垃圾点的通道周边，不得搭建建筑物、构筑物或者堆放杂物等。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4f271ab3711_33 : Rule :=
  ⟨"公共厕所、垃圾点的通道周边，", "本分句依上下文确定的适用主体", "", "搭建建筑物、构筑物或者堆放杂物等", .ban⟩
theorem rule_c4f271ab3711_33 (e : Evidence) :
    review check_c4f271ab3711_33 e = outcome check_c4f271ab3711_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4f271ab3711_33.context = .yes ∧ e.party check_c4f271ab3711_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4f271ab3711_33.action = .yes ∧ qualification check_c4f271ab3711_33 e = .yes :=
  review_iff check_c4f271ab3711_33 e
example : tests check_c4f271ab3711_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第六条（节选）　市、县（区）规划和自然资源主管部门对违法采矿行为的行政处罚，可以依法委托符合法定条件的组织实施。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a58592d3c24a_6 : Rule :=
  ⟨"市、县（区）规划和自然资源主管部门对违法采矿行为的行政处罚，", "本分句依上下文确定的适用主体", "依法", "委托符合法定条件的组织实施", .choice⟩
theorem rule_a58592d3c24a_6 (e : Evidence) :
    review check_a58592d3c24a_6 e = outcome check_a58592d3c24a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a58592d3c24a_6.context = .yes ∧ e.party check_a58592d3c24a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a58592d3c24a_6.action = .yes ∧ qualification check_a58592d3c24a_6 e = .yes :=
  review_iff check_a58592d3c24a_6 e
example : tests check_a58592d3c24a_6 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
