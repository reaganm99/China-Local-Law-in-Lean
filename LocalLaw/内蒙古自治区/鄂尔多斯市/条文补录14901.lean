import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第十四条（节选）　市人民政府生态环境、气象主管部门应当研究探索开展空气质量中长期趋势预测工作，完善重污染天气的区域联合预警机制，及时发布重污染天气预警信息，实现预警信息联网发布、全市共享。
明示主体的整句履行义务
-/
def check_b092dfed780c_14 : Rule :=
  ⟨"市人民政府生态环境、气象主管部门", "市人民政府生态环境、气象主管部门", "", "研究探索开展空气质量中长期趋势预测工作，完善重污染天气的区域联合预警机制，及时发布重污染天气预警信息，实现预警信息联网发布、全市共享", .duty⟩
theorem rule_b092dfed780c_14 (e : Evidence) :
    review check_b092dfed780c_14 e = outcome check_b092dfed780c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_b092dfed780c_14.context = .yes ∧ e.party check_b092dfed780c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b092dfed780c_14.action = .yes ∧ qualification check_b092dfed780c_14 e = .yes :=
  review_iff check_b092dfed780c_14 e
example : tests check_b092dfed780c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第十三条（节选）　市、旗区人民政府卫生健康部门应当会同公安机关、司法行政、教育体育等部门建立健全社会心理服务体系和危机干预机制，培育专业心理服务人才队伍，建设基层社会心理服务平台，加强心理健康指导、咨询服务、知识宣传等工作，推动社会心理服务和教育进学校、进社区、进单位、进家庭。
明示主体的整句履行义务
-/
def check_3d709e33ad1e_13 : Rule :=
  ⟨"市、旗区人民政府卫生健康部门", "市、旗区人民政府卫生健康部门", "", "会同公安机关、司法行政、教育体育等部门建立健全社会心理服务体系和危机干预机制，培育专业心理服务人才队伍，建设基层社会心理服务平台，加强心理健康指导、咨询服务、知识宣传等工作，推动社会心理服务和教育进学校、进社区、进单位、进家庭", .duty⟩
theorem rule_3d709e33ad1e_13 (e : Evidence) :
    review check_3d709e33ad1e_13 e = outcome check_3d709e33ad1e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d709e33ad1e_13.context = .yes ∧ e.party check_3d709e33ad1e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d709e33ad1e_13.action = .yes ∧ qualification check_3d709e33ad1e_13 e = .yes :=
  review_iff check_3d709e33ad1e_13 e
example : tests check_3d709e33ad1e_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
