import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十三条（节选）　（三）运输对温度、湿度等有特殊要求的农产品，应当具备保温、冷藏或者冷冻等设备设施，并保持有效运行。
同一事项的主体范围与履行义务
-/
def check_c543ab12af9d_33 : Rule :=
  ⟨"（三）运输对温度、湿度等有特殊要求的农产品", "依原条核实的行为主体或事项", "", "具备保温、冷藏或者冷冻等设备设施，并保持有效运行", .duty⟩
theorem rule_c543ab12af9d_33 (e : Evidence) :
    review check_c543ab12af9d_33 e = outcome check_c543ab12af9d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c543ab12af9d_33.context = .yes ∧ e.party check_c543ab12af9d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c543ab12af9d_33.action = .yes ∧ qualification check_c543ab12af9d_33 e = .yes :=
  review_iff check_c543ab12af9d_33 e
example : tests check_c543ab12af9d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a5dcb46cf05b7
原文节选
第十九条（节选）　（三）受害人需要立即就医的，应当积极协助联系医疗机构组织救治、委托伤情鉴定；
同一事项的主体范围与履行义务
-/
def check_6a402c77fa88_19 : Rule :=
  ⟨"（三）受害人需要立即就医的", "依原条核实的行为主体或事项", "", "积极协助联系医疗机构组织救治、委托伤情鉴定", .duty⟩
theorem rule_6a402c77fa88_19 (e : Evidence) :
    review check_6a402c77fa88_19 e = outcome check_6a402c77fa88_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a402c77fa88_19.context = .yes ∧ e.party check_6a402c77fa88_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a402c77fa88_19.action = .yes ∧ qualification check_6a402c77fa88_19 e = .yes :=
  review_iff check_6a402c77fa88_19 e
example : tests check_6a402c77fa88_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十五条（节选）　禁止以恋爱、交友为由或者在终止恋爱关系、离婚之后，纠缠、骚扰妇女，泄露、传播妇女隐私和个人信息。
同一事项的主体范围与禁止行为
-/
def check_404c86af48be_25 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "以恋爱、交友为由或者在终止恋爱关系、离婚之后，纠缠、骚扰妇女，泄露、传播妇女隐私和个人信息", .ban⟩
theorem rule_404c86af48be_25 (e : Evidence) :
    review check_404c86af48be_25 e = outcome check_404c86af48be_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_404c86af48be_25.context = .yes ∧ e.party check_404c86af48be_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_404c86af48be_25.action = .yes ∧ qualification check_404c86af48be_25 e = .yes :=
  review_iff check_404c86af48be_25 e
example : tests check_404c86af48be_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第十七条（节选）　禁止猎捕、杀害国家的野生动物。
同一事项的主体范围与禁止行为
-/
def check_5354f9d80627_17 : Rule :=
  ⟨"条文适用范围", "依原条核实的行为主体或事项", "", "猎捕、杀害国家的野生动物", .ban⟩
theorem rule_5354f9d80627_17 (e : Evidence) :
    review check_5354f9d80627_17 e = outcome check_5354f9d80627_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5354f9d80627_17.context = .yes ∧ e.party check_5354f9d80627_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5354f9d80627_17.action = .yes ∧ qualification check_5354f9d80627_17 e = .yes :=
  review_iff check_5354f9d80627_17 e
example : tests check_5354f9d80627_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第十五条（节选）　（三）对建筑消防设施每年进行一次以上全面检测，确保完好有效，检测记录应当完整准确，存档备查；
同一事项的主体范围与履行义务
-/
def check_0292a1a33743_15 : Rule :=
  ⟨"（三）对建筑消防设施每年进行一次以上全面检测，确保完好有效", "检测记录", "", "完整准确，存档备查", .duty⟩
theorem rule_0292a1a33743_15 (e : Evidence) :
    review check_0292a1a33743_15 e = outcome check_0292a1a33743_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0292a1a33743_15.context = .yes ∧ e.party check_0292a1a33743_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0292a1a33743_15.action = .yes ∧ qualification check_0292a1a33743_15 e = .yes :=
  review_iff check_0292a1a33743_15 e
example : tests check_0292a1a33743_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第二十四条（节选）　（二）燃气气瓶充气量的误差不得超过国家规定标准；
同一事项的主体范围与禁止行为
-/
def check_1b1bd60fbc4c_24 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "（二）燃气气瓶充气量的误差", "", "超过国家规定标准", .ban⟩
theorem rule_1b1bd60fbc4c_24 (e : Evidence) :
    review check_1b1bd60fbc4c_24 e = outcome check_1b1bd60fbc4c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b1bd60fbc4c_24.context = .yes ∧ e.party check_1b1bd60fbc4c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b1bd60fbc4c_24.action = .yes ∧ qualification check_1b1bd60fbc4c_24 e = .yes :=
  review_iff check_1b1bd60fbc4c_24 e
example : tests check_1b1bd60fbc4c_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第二十条（节选）　运输、装卸危险货物，应当依照有关法律、法规、规章的规定和国家标准的要求并按照危险货物的危险特性，采取必要的安全防护措施。
同一事项的主体范围与履行义务
-/
def check_6c94a8a8a5c2_20 : Rule :=
  ⟨"运输、装卸危险货物", "依原条核实的行为主体或事项", "", "依照有关法律、法规、规章的规定和国家标准的要求并按照危险货物的危险特性，采取必要的安全防护措施", .duty⟩
theorem rule_6c94a8a8a5c2_20 (e : Evidence) :
    review check_6c94a8a8a5c2_20 e = outcome check_6c94a8a8a5c2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c94a8a8a5c2_20.context = .yes ∧ e.party check_6c94a8a8a5c2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c94a8a8a5c2_20.action = .yes ∧ qualification check_6c94a8a8a5c2_20 e = .yes :=
  review_iff check_6c94a8a8a5c2_20 e
example : tests check_6c94a8a8a5c2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第二十八条（节选）　不符合规定的安全防护距离的，应当依法予以整改，或者转产、停产、搬迁、关闭。
同一事项的主体范围与履行义务
-/
def check_de1fa597a792_28 : Rule :=
  ⟨"不符合规定的安全防护距离的", "依原条核实的行为主体或事项", "依法", "予以整改，或者转产、停产、搬迁、关闭", .duty⟩
theorem rule_de1fa597a792_28 (e : Evidence) :
    review check_de1fa597a792_28 e = outcome check_de1fa597a792_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_de1fa597a792_28.context = .yes ∧ e.party check_de1fa597a792_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de1fa597a792_28.action = .yes ∧ qualification check_de1fa597a792_28 e = .yes :=
  review_iff check_de1fa597a792_28 e
example : tests check_de1fa597a792_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
