import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第十七条（节选）　专利服务中介机构及其工作人员应当依法独立、客观、公正地从事专利服务，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_515045575a24_17 : Rule :=
  ⟨"本条适用范围与共同条件", "专利服务中介机构及其工作人员", "依法", "独立、客观、公正地从事专利服务", .duty⟩
theorem rule_515045575a24_17 (e : Evidence) :
    review check_515045575a24_17 e = outcome check_515045575a24_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_515045575a24_17.context = .yes ∧ e.party check_515045575a24_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_515045575a24_17.action = .yes ∧ qualification check_515045575a24_17 e = .yes :=
  review_iff check_515045575a24_17 e
example : tests check_515045575a24_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第三十条（节选）　精神障碍患者或者其监护人、近亲属有权了解病情、诊断结论、治疗方案及其可能产生的后果，
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_75bf4d77c42c_30 : Rule :=
  ⟨"精神障碍患者或者其监护人、近亲属", "本分句依上下文确定的适用主体", "", "了解病情、诊断结论、治疗方案及其可能产生的后果", .right⟩
theorem rule_75bf4d77c42c_30 (e : Evidence) :
    review check_75bf4d77c42c_30 e = outcome check_75bf4d77c42c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_75bf4d77c42c_30.context = .yes ∧ e.party check_75bf4d77c42c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75bf4d77c42c_30.action = .yes ∧ qualification check_75bf4d77c42c_30 e = .yes :=
  review_iff check_75bf4d77c42c_30 e
example : tests check_75bf4d77c42c_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第三十八条（节选）　西湖上游的当地人民政府对其管理范围内违反本条例的行为，可以依据本条例的有关处罚规定实施行政处罚。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e397102dc86f_38 : Rule :=
  ⟨"西湖上游的当地人民政府对其管理范围内违反本条例的行为，", "本分句依上下文确定的适用主体", "", "依据本条例的有关处罚规定实施行政处罚", .choice⟩
theorem rule_e397102dc86f_38 (e : Evidence) :
    review check_e397102dc86f_38 e = outcome check_e397102dc86f_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e397102dc86f_38.context = .yes ∧ e.party check_e397102dc86f_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e397102dc86f_38.action = .yes ∧ qualification check_e397102dc86f_38 e = .yes :=
  review_iff check_e397102dc86f_38 e
example : tests check_e397102dc86f_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第三十六条（节选）　在湿地公园内开展生态旅游、种植养殖、经营服务、教学科研等活动，应当实现湿地资源的可持续利用，避免改变湿地自然状况，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4a4ad3f009f2_36 : Rule :=
  ⟨"在湿地公园内开展生态旅游、种植养殖、经营服务、教学科研等活动，", "本分句依上下文确定的适用主体", "", "实现湿地资源的可持续利用，避免改变湿地自然状况", .duty⟩
theorem rule_4a4ad3f009f2_36 (e : Evidence) :
    review check_4a4ad3f009f2_36 e = outcome check_4a4ad3f009f2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a4ad3f009f2_36.context = .yes ∧ e.party check_4a4ad3f009f2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a4ad3f009f2_36.action = .yes ∧ qualification check_4a4ad3f009f2_36 e = .yes :=
  review_iff check_4a4ad3f009f2_36 e
example : tests check_4a4ad3f009f2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
