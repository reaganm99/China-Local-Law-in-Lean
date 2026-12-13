import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门和乡（镇）人民政府应当加强水环境保护的宣传教育，增强全社会水环境保护意识，鼓励公众和志愿者服务组织依法参与水环境保护工作。
适用语境与履行义务
-/
def check_958467b713fd_12 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门和乡（镇）人民政府", "市、县（市、区）人民政府及其有关部门和乡（镇）人民政府", "", "加强水环境保护的宣传教育，增强全社会水环境保护意识，鼓励公众和志愿者服务组织依法参与水环境保护工作", .duty⟩
theorem rule_958467b713fd_12 (e : Evidence) :
    review check_958467b713fd_12 e = outcome check_958467b713fd_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_958467b713fd_12.context = .yes ∧ e.party check_958467b713fd_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_958467b713fd_12.action = .yes ∧ qualification check_958467b713fd_12 e = .yes :=
  review_iff check_958467b713fd_12 e
example : tests check_958467b713fd_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三十二条（节选）　市、县（市、区）人民政府农业农村主管部门和其他有关部门应当指导农业生产者科学合理使用农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止造成水污染。
适用语境与履行义务
-/
def check_958467b713fd_32 : Rule :=
  ⟨"市、县（市、区）人民政府农业农村主管部门和其他有关部门", "市、县（市、区）人民政府农业农村主管部门和其他有关部门", "", "指导农业生产者科学合理使用农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止造成水污染", .duty⟩
theorem rule_958467b713fd_32 (e : Evidence) :
    review check_958467b713fd_32 e = outcome check_958467b713fd_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_958467b713fd_32.context = .yes ∧ e.party check_958467b713fd_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_958467b713fd_32.action = .yes ∧ qualification check_958467b713fd_32 e = .yes :=
  review_iff check_958467b713fd_32 e
example : tests check_958467b713fd_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十八条（节选）　物业管理委员会中业主成员不得少于成员总数的百分之五十，业主成员的资格、条件参照《四川省物业管理条例》业主委员会成员资格和条件。
适用语境与禁止行为
-/
def check_f64256987074_18 : Rule :=
  ⟨"物业管理委员会中业主成员", "物业管理委员会中业主成员", "", "少于成员总数的百分之五十，业主成员的资格、条件参照《四川省物业管理条例》业主委员会成员资格和条件", .ban⟩
theorem rule_f64256987074_18 (e : Evidence) :
    review check_f64256987074_18 e = outcome check_f64256987074_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f64256987074_18.context = .yes ∧ e.party check_f64256987074_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f64256987074_18.action = .yes ∧ qualification check_f64256987074_18 e = .yes :=
  review_iff check_f64256987074_18 e
example : tests check_f64256987074_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十一条（节选）　物业服务人、业主委员会及其成员不得挪用、侵占、隐瞒业主共有部分收益。
适用语境与禁止行为
-/
def check_f64256987074_31 : Rule :=
  ⟨"物业服务人、业主委员会及其成员", "物业服务人、业主委员会及其成员", "", "挪用、侵占、隐瞒业主共有部分收益", .ban⟩
theorem rule_f64256987074_31 (e : Evidence) :
    review check_f64256987074_31 e = outcome check_f64256987074_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_f64256987074_31.context = .yes ∧ e.party check_f64256987074_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f64256987074_31.action = .yes ∧ qualification check_f64256987074_31 e = .yes :=
  review_iff check_f64256987074_31 e
example : tests check_f64256987074_31 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
