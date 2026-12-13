import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第五十五条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同周边市（州）人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_344d81a25f43_55 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同周边市（州）人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_344d81a25f43_55 (e : Evidence) :
    review check_344d81a25f43_55 e = outcome check_344d81a25f43_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_344d81a25f43_55.context = .yes ∧ e.party check_344d81a25f43_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_344d81a25f43_55.action = .yes ∧ qualification check_344d81a25f43_55 e = .yes :=
  review_iff check_344d81a25f43_55 e
example : tests check_344d81a25f43_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第三十三条（节选）　县（区）人民政府可以通过组织建设、购买服务等方式建立犬只收容留检场所并开展犬只收容留检工作；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e400bf82e349_33 : Rule :=
  ⟨"县（区）人民政府", "县（区）人民政府", "", "通过组织建设、购买服务等方式建立犬只收容留检场所并开展犬只收容留检工作", .choice⟩
theorem rule_e400bf82e349_33 (e : Evidence) :
    review check_e400bf82e349_33 e = outcome check_e400bf82e349_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e400bf82e349_33.context = .yes ∧ e.party check_e400bf82e349_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e400bf82e349_33.action = .yes ∧ qualification check_e400bf82e349_33 e = .yes :=
  review_iff check_e400bf82e349_33 e
example : tests check_e400bf82e349_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第六条（节选）　市、县（区）、乡（镇）人民政府对留守儿童依法享有的生存权、发展权、受保护权、参与权等权利，应当给予保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6181c52bb955_6 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府对留守儿童依法享有的生存权、发展权、受保护权、参与权等权利，", "本分句依上下文确定的适用主体", "", "给予保护", .duty⟩
theorem rule_6181c52bb955_6 (e : Evidence) :
    review check_6181c52bb955_6 e = outcome check_6181c52bb955_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_6181c52bb955_6.context = .yes ∧ e.party check_6181c52bb955_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6181c52bb955_6.action = .yes ∧ qualification check_6181c52bb955_6 e = .yes :=
  review_iff check_6181c52bb955_6 e
example : tests check_6181c52bb955_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十八条（节选）　市、县（区）人民政府应当加强村级卫生室的标准化建设与管理，提升基层医疗卫生服务能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a64400ca802b_18 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强村级卫生室的标准化建设与管理，提升基层医疗卫生服务能力", .duty⟩
theorem rule_a64400ca802b_18 (e : Evidence) :
    review check_a64400ca802b_18 e = outcome check_a64400ca802b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a64400ca802b_18.context = .yes ∧ e.party check_a64400ca802b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a64400ca802b_18.action = .yes ∧ qualification check_a64400ca802b_18 e = .yes :=
  review_iff check_a64400ca802b_18 e
example : tests check_a64400ca802b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十六条（节选）　城乡生活垃圾推行单位、家庭和个人分类投放、村（社区）分类收集、乡（镇、街道）分类运输、县（区）分类处置的方式，村（居）民委员会或者村民小组应当有专人督促村（居）民开展生活垃圾分类投放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f6fb202c9c35_26 : Rule :=
  ⟨"城乡生活垃圾推行单位、家庭和个人分类投放、村（社区）分类收集、乡（镇、街道）分类运输、县（区）分类处置的方式，村（居）民委员会或者村民小组", "本分句依上下文确定的适用主体", "", "有专人督促村（居）民开展生活垃圾分类投放", .duty⟩
theorem rule_f6fb202c9c35_26 (e : Evidence) :
    review check_f6fb202c9c35_26 e = outcome check_f6fb202c9c35_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6fb202c9c35_26.context = .yes ∧ e.party check_f6fb202c9c35_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6fb202c9c35_26.action = .yes ∧ qualification check_f6fb202c9c35_26 e = .yes :=
  review_iff check_f6fb202c9c35_26 e
example : tests check_f6fb202c9c35_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
