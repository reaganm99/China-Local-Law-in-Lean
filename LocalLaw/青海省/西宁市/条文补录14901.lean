import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第十四条（节选）　城市供水设施的所有权人或者其委托的供水管理单位应当对其管理的供水专用水库、引水渠道、取水口、泵站、输（配）水管网、净（配）水厂、专用供电线路、公用水站、阀门井、消防井、检查井、水表井、入户总水表及二次供水等城市供水设施进行定期检查维修，确保安全运行。
明示主体的整句履行义务
-/
def check_a9b90ffd6e59_14 : Rule :=
  ⟨"城市供水设施的所有权人或者其委托的供水管理单位", "城市供水设施的所有权人或者其委托的供水管理单位", "", "对其管理的供水专用水库、引水渠道、取水口、泵站、输（配）水管网、净（配）水厂、专用供电线路、公用水站、阀门井、消防井、检查井、水表井、入户总水表及二次供水等城市供水设施进行定期检查维修，确保安全运行", .duty⟩
theorem rule_a9b90ffd6e59_14 (e : Evidence) :
    review check_a9b90ffd6e59_14 e = outcome check_a9b90ffd6e59_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b90ffd6e59_14.context = .yes ∧ e.party check_a9b90ffd6e59_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b90ffd6e59_14.action = .yes ∧ qualification check_a9b90ffd6e59_14 e = .yes :=
  review_iff check_a9b90ffd6e59_14 e
example : tests check_a9b90ffd6e59_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第十条（节选）　各地区、各部门、各单位应当制定社会治安综合治理工作的责任目标，将责任人的职责、任务列入责任人任期目标，层层签定责任书，并制定考核、奖惩办法。
明示主体的整句履行义务
-/
def check_bafad276c53f_10 : Rule :=
  ⟨"各地区、各部门、各单位", "各地区、各部门、各单位", "", "制定社会治安综合治理工作的责任目标，将责任人的职责、任务列入责任人任期目标，层层签定责任书，并制定考核、奖惩办法", .duty⟩
theorem rule_bafad276c53f_10 (e : Evidence) :
    review check_bafad276c53f_10 e = outcome check_bafad276c53f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bafad276c53f_10.context = .yes ∧ e.party check_bafad276c53f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bafad276c53f_10.action = .yes ∧ qualification check_bafad276c53f_10 e = .yes :=
  review_iff check_bafad276c53f_10 e
example : tests check_bafad276c53f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第二十一条（节选）　农业、林业、水务、土地管理、地质矿产部门应当会同有关部门，协助人民政府做好所在行政区域的土地、山林、水利、水面、矿产资源等方面有关纠纷的调解处理，消除治安隐患。
明示主体的整句履行义务
-/
def check_bafad276c53f_21 : Rule :=
  ⟨"农业、林业、水务、土地管理、地质矿产部门", "农业、林业、水务、土地管理、地质矿产部门", "", "会同有关部门，协助人民政府做好所在行政区域的土地、山林、水利、水面、矿产资源等方面有关纠纷的调解处理，消除治安隐患", .duty⟩
theorem rule_bafad276c53f_21 (e : Evidence) :
    review check_bafad276c53f_21 e = outcome check_bafad276c53f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bafad276c53f_21.context = .yes ∧ e.party check_bafad276c53f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bafad276c53f_21.action = .yes ∧ qualification check_bafad276c53f_21 e = .yes :=
  review_iff check_bafad276c53f_21 e
example : tests check_bafad276c53f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第二十四条（节选）　公民应当学法、守法，自觉遵守社会公德，维护社会治安秩序，同各种违法犯罪行为作斗争。
明示主体的整句履行义务
-/
def check_bafad276c53f_24 : Rule :=
  ⟨"公民", "公民", "", "学法、守法，自觉遵守社会公德，维护社会治安秩序，同各种违法犯罪行为作斗争", .duty⟩
theorem rule_bafad276c53f_24 (e : Evidence) :
    review check_bafad276c53f_24 e = outcome check_bafad276c53f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_bafad276c53f_24.context = .yes ∧ e.party check_bafad276c53f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bafad276c53f_24.action = .yes ∧ qualification check_bafad276c53f_24 e = .yes :=
  review_iff check_bafad276c53f_24 e
example : tests check_bafad276c53f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
