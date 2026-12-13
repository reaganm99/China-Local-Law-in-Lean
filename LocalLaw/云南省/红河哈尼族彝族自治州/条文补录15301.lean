import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十一条（节选）　留守儿童的父母应当同被委托人对留守儿童进行合理管教，预防和制止留守儿童的不良行为和违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641f3b59ba48_11 : Rule :=
  ⟨"留守儿童的父母", "本分句依上下文确定的适用主体", "", "同被委托人对留守儿童进行合理管教，预防和制止留守儿童的不良行为和违法犯罪行为", .duty⟩
theorem rule_641f3b59ba48_11 (e : Evidence) :
    review check_641f3b59ba48_11 e = outcome check_641f3b59ba48_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_11.context = .yes ∧ e.party check_641f3b59ba48_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_11.action = .yes ∧ qualification check_641f3b59ba48_11 e = .yes :=
  review_iff check_641f3b59ba48_11 e
example : tests check_641f3b59ba48_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第十四条（节选）　学校、幼儿园应当组织留守儿童参加防欺凌、防性侵等防范不法侵害和意外伤害方面的安全知识教育，增强其自我保护的意识和能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641f3b59ba48_14 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "组织留守儿童参加防欺凌、防性侵等防范不法侵害和意外伤害方面的安全知识教育，增强其自我保护的意识和能力", .duty⟩
theorem rule_641f3b59ba48_14 (e : Evidence) :
    review check_641f3b59ba48_14 e = outcome check_641f3b59ba48_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_14.context = .yes ∧ e.party check_641f3b59ba48_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_14.action = .yes ∧ qualification check_641f3b59ba48_14 e = .yes :=
  review_iff check_641f3b59ba48_14 e
example : tests check_641f3b59ba48_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十四条（节选）　卫生健康部门应当督促指导医疗卫生机构为留守儿童提供必要的健康咨询服务、疾病评估治疗、心理危机干预和心理援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641f3b59ba48_24 : Rule :=
  ⟨"卫生健康部门", "卫生健康部门", "", "督促指导医疗卫生机构为留守儿童提供必要的健康咨询服务、疾病评估治疗、心理危机干预和心理援助", .duty⟩
theorem rule_641f3b59ba48_24 (e : Evidence) :
    review check_641f3b59ba48_24 e = outcome check_641f3b59ba48_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_24.context = .yes ∧ e.party check_641f3b59ba48_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_24.action = .yes ∧ qualification check_641f3b59ba48_24 e = .yes :=
  review_iff check_641f3b59ba48_24 e
example : tests check_641f3b59ba48_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第二十五条（节选）　医疗卫生机构应当为留守儿童畅通就诊便捷通道，提供诊疗便利条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_641f3b59ba48_25 : Rule :=
  ⟨"医疗卫生机构", "医疗卫生机构", "", "为留守儿童畅通就诊便捷通道，提供诊疗便利条件", .duty⟩
theorem rule_641f3b59ba48_25 (e : Evidence) :
    review check_641f3b59ba48_25 e = outcome check_641f3b59ba48_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_641f3b59ba48_25.context = .yes ∧ e.party check_641f3b59ba48_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_641f3b59ba48_25.action = .yes ∧ qualification check_641f3b59ba48_25 e = .yes :=
  review_iff check_641f3b59ba48_25 e
example : tests check_641f3b59ba48_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十三条（节选）　建（构）筑物外立面设置景观照明、标志、标牌、防护设施、空调外机、遮阳篷、排气排烟设施、太阳能设施、封闭阳台和绿化等设施，应当符合国家规定的城市容貌标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e574ee3bd24c_33 : Rule :=
  ⟨"建（构）筑物外立面设置景观照明、标志、标牌、防护设施、空调外机、遮阳篷、排气排烟设施、太阳能设施、封闭阳台和绿化等设施，", "本分句依上下文确定的适用主体", "", "符合国家规定的城市容貌标准", .duty⟩
theorem rule_e574ee3bd24c_33 (e : Evidence) :
    review check_e574ee3bd24c_33 e = outcome check_e574ee3bd24c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e574ee3bd24c_33.context = .yes ∧ e.party check_e574ee3bd24c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e574ee3bd24c_33.action = .yes ∧ qualification check_e574ee3bd24c_33 e = .yes :=
  review_iff check_e574ee3bd24c_33 e
example : tests check_e574ee3bd24c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
