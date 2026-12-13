import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第十四条（节选）　省和设区的市、自治州人民政府应当按照省军民融合领导机构的要求统筹协调军民共用重大科研基地和基础设施建设，建立健全军民科技协同创新体制机制，加强军民科技计划的衔接协调，推动军用与民用科学技术有效集成；
整句前提与履行义务
-/
def check_47414119b925_14 : Rule :=
  ⟨"省和设区的市、自治州人民政府", "省和设区的市、自治州人民政府", "", "按照省军民融合领导机构的要求统筹协调军民共用重大科研基地和基础设施建设，建立健全军民科技协同创新体制机制，加强军民科技计划的衔接协调，推动军用与民用科学技术有效集成", .duty⟩
theorem rule_47414119b925_14 (e : Evidence) :
    review check_47414119b925_14 e = outcome check_47414119b925_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_47414119b925_14.context = .yes ∧ e.party check_47414119b925_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47414119b925_14.action = .yes ∧ qualification check_47414119b925_14 e = .yes :=
  review_iff check_47414119b925_14 e
example : tests check_47414119b925_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第十八条（节选）　电力设施所有人、管理人应当建立健全安全管理制度和内部治安保卫工作制度，落实内部治安防范措施；
整句前提与履行义务
-/
def check_bde946273f03_18 : Rule :=
  ⟨"电力设施所有人、管理人", "电力设施所有人、管理人", "", "建立健全安全管理制度和内部治安保卫工作制度，落实内部治安防范措施", .duty⟩
theorem rule_bde946273f03_18 (e : Evidence) :
    review check_bde946273f03_18 e = outcome check_bde946273f03_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_bde946273f03_18.context = .yes ∧ e.party check_bde946273f03_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bde946273f03_18.action = .yes ∧ qualification check_bde946273f03_18 e = .yes :=
  review_iff check_bde946273f03_18 e
example : tests check_bde946273f03_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第十二条（节选）　用人单位已经不存在或者无法确认劳动关系的劳动者，经职业病诊断机构进行临床诊断确认为职业病的，县级以上人民政府应当组织有关部门进行基本医疗救治救助。
整句前提与履行义务
-/
def check_2d702b0d0b3c_12 : Rule :=
  ⟨"用人单位已经不存在或者无法确认劳动关系的劳动者，经职业病诊断机构进行临床诊断确认为职业病的", "县级以上人民政府", "", "组织有关部门进行基本医疗救治救助", .duty⟩
theorem rule_2d702b0d0b3c_12 (e : Evidence) :
    review check_2d702b0d0b3c_12 e = outcome check_2d702b0d0b3c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d702b0d0b3c_12.context = .yes ∧ e.party check_2d702b0d0b3c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d702b0d0b3c_12.action = .yes ∧ qualification check_2d702b0d0b3c_12 e = .yes :=
  review_iff check_2d702b0d0b3c_12 e
example : tests check_2d702b0d0b3c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
