import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十五条（节选）　（六）对经检测不符合农产品质量安全标准的农产品，应当要求销售者立即停止销售，并报告所在地市场监督管理、农业农村主管部门。
同一事项的主体范围与履行义务
-/
def check_bd1d39290ad4_15 : Rule :=
  ⟨"（六）对经检测不符合农产品质量安全标准的农产品", "依原条核实的行为主体或事项", "", "要求销售者立即停止销售，并报告所在地市场监督管理、农业农村主管部门", .duty⟩
theorem rule_bd1d39290ad4_15 (e : Evidence) :
    review check_bd1d39290ad4_15 e = outcome check_bd1d39290ad4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd1d39290ad4_15.context = .yes ∧ e.party check_bd1d39290ad4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd1d39290ad4_15.action = .yes ∧ qualification check_bd1d39290ad4_15 e = .yes :=
  review_iff check_bd1d39290ad4_15 e
example : tests check_bd1d39290ad4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十六条（节选）　（五）违反治安管理或者涉嫌犯罪的应当依法处理。
同一事项的主体范围与履行义务
-/
def check_e7f397a13336_16 : Rule :=
  ⟨"（五）违反治安管理或者涉嫌犯罪的", "依原条核实的行为主体或事项", "", "依法处理", .duty⟩
theorem rule_e7f397a13336_16 (e : Evidence) :
    review check_e7f397a13336_16 e = outcome check_e7f397a13336_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7f397a13336_16.context = .yes ∧ e.party check_e7f397a13336_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7f397a13336_16.action = .yes ∧ qualification check_e7f397a13336_16 e = .yes :=
  review_iff check_e7f397a13336_16 e
example : tests check_e7f397a13336_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第二十七条（节选）　发现森林火灾隐患，县级以上人民政府林业主管部门应当及时向有关单位下达森林火灾隐患整改通知书，责令限期整改，消除隐患。
同一事项的主体范围与履行义务
-/
def check_e9152350f818_27 : Rule :=
  ⟨"发现森林火灾隐患", "县级以上人民政府林业主管部门", "", "及时向有关单位下达森林火灾隐患整改通知书，责令限期整改，消除隐患", .duty⟩
theorem rule_e9152350f818_27 (e : Evidence) :
    review check_e9152350f818_27 e = outcome check_e9152350f818_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9152350f818_27.context = .yes ∧ e.party check_e9152350f818_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9152350f818_27.action = .yes ∧ qualification check_e9152350f818_27 e = .yes :=
  review_iff check_e9152350f818_27 e
example : tests check_e9152350f818_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十一条（节选）　对铁路线路两侧五百米范围内的塑料大棚、彩钢棚、广告牌、防尘网等建筑物、构筑物，其所有权人、管理人或者使用人应当采取必要的安全防护措施，并对塑料薄膜、锡箔纸、彩钢瓦、铁皮等建造、构造材料及时清理，防止因掉落、脱落、飘浮影响铁路安全。
同一事项的主体范围与履行义务
-/
def check_bdadb3aadfc6_11 : Rule :=
  ⟨"对铁路线路两侧五百米范围内的塑料大棚、彩钢棚、广告牌、防尘网等建筑物、构筑物", "其所有权人、管理人或者使用人", "", "采取必要的安全防护措施，并对塑料薄膜、锡箔纸、彩钢瓦、铁皮等建造、构造材料及时清理，防止因掉落、脱落、飘浮影响铁路安全", .duty⟩
theorem rule_bdadb3aadfc6_11 (e : Evidence) :
    review check_bdadb3aadfc6_11 e = outcome check_bdadb3aadfc6_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdadb3aadfc6_11.context = .yes ∧ e.party check_bdadb3aadfc6_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdadb3aadfc6_11.action = .yes ∧ qualification check_bdadb3aadfc6_11 e = .yes :=
  review_iff check_bdadb3aadfc6_11 e
example : tests check_bdadb3aadfc6_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
