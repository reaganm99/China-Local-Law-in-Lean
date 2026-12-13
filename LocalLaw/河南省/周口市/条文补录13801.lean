import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第三十六条（节选）　生活垃圾的收集应当防止环境污染、方便居民、及时清运、日产日清，合理设置生活垃圾收集场所和收集容器。
适用语境与履行义务
-/
def check_36b59f62c8a6_36 : Rule :=
  ⟨"生活垃圾的收集", "生活垃圾的收集", "", "防止环境污染、方便居民、及时清运、日产日清，合理设置生活垃圾收集场所和收集容器", .duty⟩
theorem rule_36b59f62c8a6_36 (e : Evidence) :
    review check_36b59f62c8a6_36 e = outcome check_36b59f62c8a6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_36b59f62c8a6_36.context = .yes ∧ e.party check_36b59f62c8a6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36b59f62c8a6_36.action = .yes ∧ qualification check_36b59f62c8a6_36 e = .yes :=
  review_iff check_36b59f62c8a6_36 e
example : tests check_36b59f62c8a6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十八条（节选）　企业事业单位、公民应当配合政府及其有关部门采取的重污染天气应对措施。
适用语境与履行义务
-/
def check_d287388a737c_38 : Rule :=
  ⟨"企业事业单位、公民", "企业事业单位、公民", "", "配合政府及其有关部门采取的重污染天气应对措施", .duty⟩
theorem rule_d287388a737c_38 (e : Evidence) :
    review check_d287388a737c_38 e = outcome check_d287388a737c_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d287388a737c_38.context = .yes ∧ e.party check_d287388a737c_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d287388a737c_38.action = .yes ∧ qualification check_d287388a737c_38 e = .yes :=
  review_iff check_d287388a737c_38 e
example : tests check_d287388a737c_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第三条（节选）　港区可以下设作业区。
适用语境与选择办理
-/
def check_d8893af754f2_3 : Rule :=
  ⟨"港区", "港区", "", "下设作业区", .choice⟩
theorem rule_d8893af754f2_3 (e : Evidence) :
    review check_d8893af754f2_3 e = outcome check_d8893af754f2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8893af754f2_3.context = .yes ∧ e.party check_d8893af754f2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8893af754f2_3.action = .yes ∧ qualification check_d8893af754f2_3 e = .yes :=
  review_iff check_d8893af754f2_3 e
example : tests check_d8893af754f2_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第二十五条（节选）　港口经营人从事客运服务经营、客运码头经营的，应当维护客运秩序，保持环境卫生，及时公布、更新公共水上交通信息。
适用语境与履行义务
-/
def check_d8893af754f2_25 : Rule :=
  ⟨"港口经营人从事客运服务经营、客运码头经营的", "港口经营人从事客运服务经营、客运码头经营的", "", "维护客运秩序，保持环境卫生，及时公布、更新公共水上交通信息", .duty⟩
theorem rule_d8893af754f2_25 (e : Evidence) :
    review check_d8893af754f2_25 e = outcome check_d8893af754f2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8893af754f2_25.context = .yes ∧ e.party check_d8893af754f2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8893af754f2_25.action = .yes ∧ qualification check_d8893af754f2_25 e = .yes :=
  review_iff check_d8893af754f2_25 e
example : tests check_d8893af754f2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十条（节选）　市、贾鲁河流域县、区防汛指挥机构应当在汛期前对贾鲁河流域防御洪水预案落实情况及各类防汛设施进行检查。
适用语境与履行义务
-/
def check_d6b620e80e3c_40 : Rule :=
  ⟨"市、贾鲁河流域县、区防汛指挥机构", "市、贾鲁河流域县、区防汛指挥机构", "", "在汛期前对贾鲁河流域防御洪水预案落实情况及各类防汛设施进行检查", .duty⟩
theorem rule_d6b620e80e3c_40 (e : Evidence) :
    review check_d6b620e80e3c_40 e = outcome check_d6b620e80e3c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b620e80e3c_40.context = .yes ∧ e.party check_d6b620e80e3c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b620e80e3c_40.action = .yes ∧ qualification check_d6b620e80e3c_40 e = .yes :=
  review_iff check_d6b620e80e3c_40 e
example : tests check_d6b620e80e3c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第四十四条（节选）　市、贾鲁河流域县、区人民政府应当依托贾鲁河现有蓄水、引水、沟渠等水利工程设施，结合恢复河渠水系自然生态环境和地下水超采治理，加强水资源的统一调度和管理，推进河渠水系联通工程建设，构建引得进、蓄得住、排得出、可调控的贾鲁河流域水网体系，增强流域抵抗旱涝灾害和调蓄水资源的能力。
适用语境与履行义务
-/
def check_d6b620e80e3c_44 : Rule :=
  ⟨"市、贾鲁河流域县、区人民政府", "市、贾鲁河流域县、区人民政府", "", "依托贾鲁河现有蓄水、引水、沟渠等水利工程设施，结合恢复河渠水系自然生态环境和地下水超采治理，加强水资源的统一调度和管理，推进河渠水系联通工程建设，构建引得进、蓄得住、排得出、可调控的贾鲁河流域水网体系，增强流域抵抗旱涝灾害和调蓄水资源的能力", .duty⟩
theorem rule_d6b620e80e3c_44 (e : Evidence) :
    review check_d6b620e80e3c_44 e = outcome check_d6b620e80e3c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b620e80e3c_44.context = .yes ∧ e.party check_d6b620e80e3c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b620e80e3c_44.action = .yes ∧ qualification check_d6b620e80e3c_44 e = .yes :=
  review_iff check_d6b620e80e3c_44 e
example : tests check_d6b620e80e3c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
