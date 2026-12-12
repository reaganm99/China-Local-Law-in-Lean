import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第八条（节选）　劳动者在法定工作时间或者劳动合同约定的工作时间内提供了正常劳动，用人单位应当按照劳动合同约定的工资标准，支付劳动者工资。
依规办理核对
-/
def check_6a04c9e59538_8 : Rule := ⟨"劳动者在法定工作时间或者劳动合同约定的工作时间内提供了正常劳动，用人单位", none, .applyRule, "劳动合同约定的工资标准",
    "劳动合同约定的工资标准", [], some "支付劳动者工资"⟩
theorem rule_6a04c9e59538_8 (e : Evidence) :
    review check_6a04c9e59538_8 e = .unmet ↔ gap check_6a04c9e59538_8 e :=
  gap_iff check_6a04c9e59538_8 e
example : tests check_6a04c9e59538_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第二条（节选）　本市城乡规划的制定、实施和相关城乡建设活动，应当遵守本条例。
遵守执行核对
-/
def check_480b70ef33e5_2 : Rule := ⟨"本市城乡规划的制定、实施和相关城乡建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_480b70ef33e5_2 (e : Evidence) :
    review check_480b70ef33e5_2 e = .unmet ↔ gap check_480b70ef33e5_2 e :=
  gap_iff check_480b70ef33e5_2 e
example : tests check_480b70ef33e5_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十条（节选）　有关单位和个人应当按照本条例的规定，做好市容环境卫生责任区内的市容环境卫生工作。
依规办理核对
-/
def check_d60bbb56fa37_10 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "做好市容环境卫生责任区内的市容环境卫生工作"⟩
theorem rule_d60bbb56fa37_10 (e : Evidence) :
    review check_d60bbb56fa37_10 e = .unmet ↔ gap check_d60bbb56fa37_10 e :=
  gap_iff check_d60bbb56fa37_10 e
example : tests check_d60bbb56fa37_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第二条（节选）　凡在本市城市规划区内规划、建设、养护、维修、管理和使用市政工程设施的单位、个人必须遵守本条例。
遵守执行核对
-/
def check_18b1a9e58074_2 : Rule := ⟨"凡在本市城市规划区内规划、建设、养护、维修、管理和使用市政工程设施的单位、个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_18b1a9e58074_2 (e : Evidence) :
    review check_18b1a9e58074_2 e = .unmet ↔ gap check_18b1a9e58074_2 e :=
  gap_iff check_18b1a9e58074_2 e
example : tests check_18b1a9e58074_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二条（节选）　开发利用海域的单位和个人必须遵守本规定。
遵守执行核对
-/
def check_f2cb1e6fbf80_2 : Rule := ⟨"开发利用海域的单位和个人", none, .observe, "本规定",
    "本规定", [], none⟩
theorem rule_f2cb1e6fbf80_2 (e : Evidence) :
    review check_f2cb1e6fbf80_2 e = .unmet ↔ gap check_f2cb1e6fbf80_2 e :=
  gap_iff check_f2cb1e6fbf80_2 e
example : tests check_f2cb1e6fbf80_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第二条（节选）　海洋生态环境保护应当坚持预防为主、陆海统筹、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
原则适用核对
-/
def check_e3ad5a99602b_2 : Rule := ⟨"海洋生态环境保护", none, .principle, "预防为主、陆海统筹、系统治理、生态优先、绿色发展、公众参与、损害担责的原则",
    "预防为主、陆海统筹、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", [], none⟩
theorem rule_e3ad5a99602b_2 (e : Evidence) :
    review check_e3ad5a99602b_2 e = .unmet ↔ gap check_e3ad5a99602b_2 e :=
  gap_iff check_e3ad5a99602b_2 e
example : tests check_e3ad5a99602b_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二条（节选）　凡在本市行政区域内从事能源开发、利用、经营、管理及其相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ea9fad361c4a_2 : Rule := ⟨"凡在本市行政区域内从事能源开发、利用、经营、管理及其相关活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ea9fad361c4a_2 (e : Evidence) :
    review check_ea9fad361c4a_2 e = .unmet ↔ gap check_ea9fad361c4a_2 e :=
  gap_iff check_ea9fad361c4a_2 e
example : tests check_ea9fad361c4a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第三条（节选）　在本市行政区域内保护、管理和利用风景名胜资源，必须遵守本条例。
遵守执行核对
-/
def check_7f80dd1bf002_3 : Rule := ⟨"在本市行政区域内保护、管理和利用风景名胜资源，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7f80dd1bf002_3 (e : Evidence) :
    review check_7f80dd1bf002_3 e = .unmet ↔ gap check_7f80dd1bf002_3 e :=
  gap_iff check_7f80dd1bf002_3 e
example : tests check_7f80dd1bf002_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
