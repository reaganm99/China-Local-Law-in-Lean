import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十二条（节选）　实施公益林林地植树造林应当保留林地上原生植被，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_849f0217b32c_12 : Rule :=
  ⟨"实施公益林林地植树造林", "本分句依上下文确定的适用主体", "", "保留林地上原生植被", .duty⟩
theorem rule_849f0217b32c_12 (e : Evidence) :
    review check_849f0217b32c_12 e = outcome check_849f0217b32c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_849f0217b32c_12.context = .yes ∧ e.party check_849f0217b32c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_849f0217b32c_12.action = .yes ∧ qualification check_849f0217b32c_12 e = .yes :=
  review_iff check_849f0217b32c_12 e
example : tests check_849f0217b32c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十二条（节选）　城市轨道交通建设使用地下空间，不受其上方土地使用权权属的影响，但是不得损害已设立的物权。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_809b243de5be_12 : Rule :=
  ⟨"城市轨道交通建设使用地下空间，不受其上方土地使用权权属的影响，但是", "本分句依上下文确定的适用主体", "", "损害已设立的物权", .ban⟩
theorem rule_809b243de5be_12 (e : Evidence) :
    review check_809b243de5be_12 e = outcome check_809b243de5be_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_809b243de5be_12.context = .yes ∧ e.party check_809b243de5be_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_809b243de5be_12.action = .yes ∧ qualification check_809b243de5be_12 e = .yes :=
  review_iff check_809b243de5be_12 e
example : tests check_809b243de5be_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十六条（节选）　生态保护地带内野生动物栖息地、野生植物集中分布区、主要河流源头和重要水库、湖泊（已经划定为饮用水水源保护区的除外），以及其他具有特殊保护、科学研究价值的区域，经市人民政府批准，可以设立自然保护小区。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_594d0714b7a3_16 : Rule :=
  ⟨"生态保护地带内野生动物栖息地、野生植物集中分布区、主要河流源头和重要水库、湖泊（已经划定为饮用水水源保护区的除外），以及其他具有特殊保护、科学研究价值的区域，经市人民政府批准，", "本分句依上下文确定的适用主体", "", "设立自然保护小区", .choice⟩
theorem rule_594d0714b7a3_16 (e : Evidence) :
    review check_594d0714b7a3_16 e = outcome check_594d0714b7a3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_594d0714b7a3_16.context = .yes ∧ e.party check_594d0714b7a3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_594d0714b7a3_16.action = .yes ∧ qualification check_594d0714b7a3_16 e = .yes :=
  review_iff check_594d0714b7a3_16 e
example : tests check_594d0714b7a3_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十一条（节选）　相关措施除紧急情况外，应当提前向社会公布。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_594d0714b7a3_31 : Rule :=
  ⟨"相关措施除紧急情况外，", "本分句依上下文确定的适用主体", "", "提前向社会公布", .duty⟩
theorem rule_594d0714b7a3_31 (e : Evidence) :
    review check_594d0714b7a3_31 e = outcome check_594d0714b7a3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_594d0714b7a3_31.context = .yes ∧ e.party check_594d0714b7a3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_594d0714b7a3_31.action = .yes ∧ qualification check_594d0714b7a3_31 e = .yes :=
  review_iff check_594d0714b7a3_31 e
example : tests check_594d0714b7a3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第十一条（节选）　电动自行车及其蓄电池的生产者、销售者应当提供废旧铅蓄电池回收服务，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_35a80e532b79_11 : Rule :=
  ⟨"电动自行车及其蓄电池的生产者、销售者", "本分句依上下文确定的适用主体", "", "提供废旧铅蓄电池回收服务", .duty⟩
theorem rule_35a80e532b79_11 (e : Evidence) :
    review check_35a80e532b79_11 e = outcome check_35a80e532b79_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_35a80e532b79_11.context = .yes ∧ e.party check_35a80e532b79_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35a80e532b79_11.action = .yes ∧ qualification check_35a80e532b79_11 e = .yes :=
  review_iff check_35a80e532b79_11 e
example : tests check_35a80e532b79_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
