import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第十八条（节选）　市政废旧金属物资应当由指定的再生资源收购企业收购，统一处置。
适用语境与履行义务
-/
def check_b32ac3500a45_18 : Rule :=
  ⟨"市政废旧金属物资", "市政废旧金属物资", "", "由指定的再生资源收购企业收购，统一处置", .duty⟩
theorem rule_b32ac3500a45_18 (e : Evidence) :
    review check_b32ac3500a45_18 e = outcome check_b32ac3500a45_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_b32ac3500a45_18.context = .yes ∧ e.party check_b32ac3500a45_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b32ac3500a45_18.action = .yes ∧ qualification check_b32ac3500a45_18 e = .yes :=
  review_iff check_b32ac3500a45_18 e
example : tests check_b32ac3500a45_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第四十三条（节选）　热源出口处，由热源单位、供热单位各自出资安装两块同型号的计量仪表，互为参考，互为监督，热源单位应当给供热单位提供科学合理的安装位置。
适用语境与履行义务
-/
def check_972a537b5bc5_43 : Rule :=
  ⟨"热源出口处，由热源单位、供热单位各自出资安装两块同型号的计量仪表，互为参考，互为监督", "热源单位", "", "给供热单位提供科学合理的安装位置", .duty⟩
theorem rule_972a537b5bc5_43 (e : Evidence) :
    review check_972a537b5bc5_43 e = outcome check_972a537b5bc5_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_972a537b5bc5_43.context = .yes ∧ e.party check_972a537b5bc5_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_972a537b5bc5_43.action = .yes ∧ qualification check_972a537b5bc5_43 e = .yes :=
  review_iff check_972a537b5bc5_43 e
example : tests check_972a537b5bc5_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十四条（节选）　户外广告设施应当设置牢固，确保安全。
适用语境与履行义务
-/
def check_bb825c5980f3_14 : Rule :=
  ⟨"户外广告设施", "户外广告设施", "", "设置牢固，确保安全", .duty⟩
theorem rule_bb825c5980f3_14 (e : Evidence) :
    review check_bb825c5980f3_14 e = outcome check_bb825c5980f3_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb825c5980f3_14.context = .yes ∧ e.party check_bb825c5980f3_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb825c5980f3_14.action = .yes ∧ qualification check_bb825c5980f3_14 e = .yes :=
  review_iff check_bb825c5980f3_14 e
example : tests check_bb825c5980f3_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第二十二条（节选）　煤炭矿山企业的矿井采区回采率不得低于国家规定的标准。
适用语境与禁止行为
-/
def check_a58592d3c24a_22 : Rule :=
  ⟨"煤炭矿山企业的矿井采区回采率", "煤炭矿山企业的矿井采区回采率", "", "低于国家规定的标准", .ban⟩
theorem rule_a58592d3c24a_22 (e : Evidence) :
    review check_a58592d3c24a_22 e = outcome check_a58592d3c24a_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a58592d3c24a_22.context = .yes ∧ e.party check_a58592d3c24a_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a58592d3c24a_22.action = .yes ∧ qualification check_a58592d3c24a_22 e = .yes :=
  review_iff check_a58592d3c24a_22 e
example : tests check_a58592d3c24a_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四十三条（节选）　因违法采矿被吊销采矿许可证或者犯非法采矿罪、破坏性采矿罪的煤炭矿山企业，其法定代表人、矿长和有关责任人不得作为煤炭资源和其他矿产资源矿业权的申请人、竞买人、受让人和矿山企业法定代表人、矿长或者负责人。
适用语境与禁止行为
-/
def check_a58592d3c24a_43 : Rule :=
  ⟨"因违法采矿被吊销采矿许可证或者犯非法采矿罪、破坏性采矿罪的煤炭矿山企业", "其法定代表人、矿长和有关责任人", "", "作为煤炭资源和其他矿产资源矿业权的申请人、竞买人、受让人和矿山企业法定代表人、矿长或者负责人", .ban⟩
theorem rule_a58592d3c24a_43 (e : Evidence) :
    review check_a58592d3c24a_43 e = outcome check_a58592d3c24a_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_a58592d3c24a_43.context = .yes ∧ e.party check_a58592d3c24a_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a58592d3c24a_43.action = .yes ∧ qualification check_a58592d3c24a_43 e = .yes :=
  review_iff check_a58592d3c24a_43 e
example : tests check_a58592d3c24a_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第二十八条（节选）　废旧家具等体积大、整体性强的大件垃圾应当进行定点回收、拆解分类利用或者按照国家有关规定处理。
适用语境与履行义务
-/
def check_08e395906c66_28 : Rule :=
  ⟨"废旧家具等体积大、整体性强的大件垃圾", "废旧家具等体积大、整体性强的大件垃圾", "", "进行定点回收、拆解分类利用或者按照国家有关规定处理", .duty⟩
theorem rule_08e395906c66_28 (e : Evidence) :
    review check_08e395906c66_28 e = outcome check_08e395906c66_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_08e395906c66_28.context = .yes ∧ e.party check_08e395906c66_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08e395906c66_28.action = .yes ∧ qualification check_08e395906c66_28 e = .yes :=
  review_iff check_08e395906c66_28 e
example : tests check_08e395906c66_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
