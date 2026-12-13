import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第五条（节选）　传统村落所在地乡（镇）人民政府履行下列职责：（一）配合上级政府及其部门编制和实施传统村落保护发展规划；（二）负责传统村落的管理、维护和风貌整治，协助有关部门开展专项治理和监督检查；
列举前两项归类核对
-/
def check_7bc50d582a7c_5 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府履行下列职责", .member, "配合上级政府及其部门编制和实施传统村落保护发展规划", "负责传统村落的管理、维护和风貌整治，协助有关部门开展专项治理和监督检查"⟩
theorem rule_7bc50d582a7c_5 (e : Evidence) (i : Position) :
    review check_7bc50d582a7c_5 e i = .listed ↔
    e.applies check_7bc50d582a7c_5 i (words check_7bc50d582a7c_5 i) = .yes ∧
    e.fact check_7bc50d582a7c_5 i (words check_7bc50d582a7c_5 i) = .yes :=
  positive_iff check_7bc50d582a7c_5 e i
example : tests check_7bc50d582a7c_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第十三条（节选）　传统村落保护发展规划应当包括下列内容：（一）保护原则、保护内容和保护范围；（二）核心保护范围、建设控制地带的划定；
列举前两项分别核对
-/
def check_7bc50d582a7c_13 : Rule :=
  ⟨"传统村落保护发展规划应当包括下列内容", .must, "保护原则、保护内容和保护范围", "核心保护范围、建设控制地带的划定"⟩
theorem rule_7bc50d582a7c_13 (e : Evidence) (i : Position) :
    review check_7bc50d582a7c_13 e i = .fulfilled ↔
    e.applies check_7bc50d582a7c_13 i (words check_7bc50d582a7c_13 i) = .yes ∧
    e.fact check_7bc50d582a7c_13 i (words check_7bc50d582a7c_13 i) = .yes :=
  positive_iff check_7bc50d582a7c_13 e i
example : tests check_7bc50d582a7c_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十一条（节选）　历史文化名城保护责任人应当履行以下职责：（一）保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境要素的完整性；（二）改善基础设施、公共服务设施和居住环境；
列举前两项分别核对
-/
def check_a2c899b65792_21 : Rule :=
  ⟨"历史文化名城保护责任人应当履行以下职责", .must, "保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境要素的完整性", "改善基础设施、公共服务设施和居住环境"⟩
theorem rule_a2c899b65792_21 (e : Evidence) (i : Position) :
    review check_a2c899b65792_21 e i = .fulfilled ↔
    e.applies check_a2c899b65792_21 i (words check_a2c899b65792_21 i) = .yes ∧
    e.fact check_a2c899b65792_21 i (words check_a2c899b65792_21 i) = .yes :=
  positive_iff check_a2c899b65792_21 e i
example : tests check_a2c899b65792_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十二条（节选）　历史建筑和传统民居保护责任人应当按照保护规划的要求履行下列保护责任：（一）按照历史建筑和传统民居保护要求及其功能，合理使用历史建筑和传统民居；（二）进行日常维护和修缮，保持原有建筑的外部风貌特征，发现历史建筑和传统民居有损毁风险时，及时采取排险措施，并向有关主管部门报告；
列举前两项分别核对
-/
def check_a2c899b65792_22 : Rule :=
  ⟨"历史建筑和传统民居保护责任人应当按照保护规划的要求履行下列保护责任", .must, "按照历史建筑和传统民居保护要求及其功能，合理使用历史建筑和传统民居", "进行日常维护和修缮，保持原有建筑的外部风貌特征，发现历史建筑和传统民居有损毁风险时，及时采取排险措施，并向有关主管部门报告"⟩
theorem rule_a2c899b65792_22 (e : Evidence) (i : Position) :
    review check_a2c899b65792_22 e i = .fulfilled ↔
    e.applies check_a2c899b65792_22 i (words check_a2c899b65792_22 i) = .yes ∧
    e.fact check_a2c899b65792_22 i (words check_a2c899b65792_22 i) = .yes :=
  positive_iff check_a2c899b65792_22 e i
example : tests check_a2c899b65792_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
