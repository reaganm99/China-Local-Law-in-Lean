import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十条（节选）　市、区人民政府应当对在禁毒工作中有突出贡献的单位和个人给予表彰和奖励。
同一主体整组行为的履行义务
-/
def check_88dc54c14d2b_10 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府", "", "对在禁毒工作中有突出贡献的单位和个人给予表彰和奖励", .duty⟩
theorem rule_88dc54c14d2b_10 (e : Evidence) :
    review check_88dc54c14d2b_10 e = outcome check_88dc54c14d2b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_88dc54c14d2b_10.context = .yes ∧ e.party check_88dc54c14d2b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88dc54c14d2b_10.action = .yes ∧ qualification check_88dc54c14d2b_10 e = .yes :=
  review_iff check_88dc54c14d2b_10 e
example : tests check_88dc54c14d2b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第十四条（节选）　工会、共产主义青年团、妇女联合会及社区居民委员会应当结合各自工作对象的特点，重点加强对青少年等群体的禁毒宣传教育。
同一主体整组行为的履行义务
-/
def check_88dc54c14d2b_14 : Rule :=
  ⟨"本条适用范围与共同条件", "工会、共产主义青年团、妇女联合会及社区居民委员会", "", "结合各自工作对象的特点，重点加强对青少年等群体的禁毒宣传教育", .duty⟩
theorem rule_88dc54c14d2b_14 (e : Evidence) :
    review check_88dc54c14d2b_14 e = outcome check_88dc54c14d2b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_88dc54c14d2b_14.context = .yes ∧ e.party check_88dc54c14d2b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88dc54c14d2b_14.action = .yes ∧ qualification check_88dc54c14d2b_14 e = .yes :=
  review_iff check_88dc54c14d2b_14 e
example : tests check_88dc54c14d2b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第二十三条（节选）　公路、水运、铁路、航空等交通运输经营单位应当定期组织本单位驾驶人员进行吸毒检测，并主动接受公安机关的监督检查；
同一主体整组行为的履行义务
-/
def check_88dc54c14d2b_23 : Rule :=
  ⟨"本条适用范围与共同条件", "公路、水运、铁路、航空等交通运输经营单位", "", "定期组织本单位驾驶人员进行吸毒检测，并主动接受公安机关的监督检查", .duty⟩
theorem rule_88dc54c14d2b_23 (e : Evidence) :
    review check_88dc54c14d2b_23 e = outcome check_88dc54c14d2b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_88dc54c14d2b_23.context = .yes ∧ e.party check_88dc54c14d2b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88dc54c14d2b_23.action = .yes ∧ qualification check_88dc54c14d2b_23 e = .yes :=
  review_iff check_88dc54c14d2b_23 e
example : tests check_88dc54c14d2b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十九条（节选）　急救中心应当在接到呼救后一分钟内向急救站发出调度指令。
同一主体整组行为的履行义务
-/
def check_be3d90d59304_19 : Rule :=
  ⟨"本条适用范围与共同条件", "急救中心", "", "在接到呼救后一分钟内向急救站发出调度指令", .duty⟩
theorem rule_be3d90d59304_19 (e : Evidence) :
    review check_be3d90d59304_19 e = outcome check_be3d90d59304_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_be3d90d59304_19.context = .yes ∧ e.party check_be3d90d59304_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be3d90d59304_19.action = .yes ∧ qualification check_be3d90d59304_19 e = .yes :=
  review_iff check_be3d90d59304_19 e
example : tests check_be3d90d59304_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
