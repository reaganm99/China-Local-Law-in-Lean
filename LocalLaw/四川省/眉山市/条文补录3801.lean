import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第四十条（节选）　市、区县人民政府应当按照村（居）民接受、经济适用、维护方便、绿色环保的原则，合理选择无害化卫生厕所改造模式。
依规办理核对
-/
def check_e94d9ca5beb4_40 : Rule := ⟨"市、区县人民政府", none, .applyRule, "村（居）民接受、经济适用、维护方便、绿色环保的原则",
    "村（居）民接受、经济适用、维护方便、绿色环保的原则", [], some "合理选择无害化卫生厕所改造模式"⟩
theorem rule_e94d9ca5beb4_40 (e : Evidence) :
    review check_e94d9ca5beb4_40 e = .unmet ↔ gap check_e94d9ca5beb4_40 e :=
  gap_iff check_e94d9ca5beb4_40 e
example : tests check_e94d9ca5beb4_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第五十条（节选）　畜禽养殖场、养殖小区应当根据养殖规模和污染防治需要，配套建设畜禽粪便、废水的综合利用或者无害化处理设施。
办理依据核对
-/
def check_e94d9ca5beb4_50 : Rule := ⟨"畜禽养殖场、养殖小区", none, .basedOn, "养殖规模和污染防治需要",
    "养殖规模和污染防治需要", [], some "配套建设畜禽粪便、废水的综合利用或者无害化处理设施"⟩
theorem rule_e94d9ca5beb4_50 (e : Evidence) :
    review check_e94d9ca5beb4_50 e = .unmet ↔ gap check_e94d9ca5beb4_50 e :=
  gap_iff check_e94d9ca5beb4_50 e
example : tests check_e94d9ca5beb4_50 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二条（节选）　眉山市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_adfa622165bf_2 : Rule := ⟨"眉山市行政区域内制定、实施和修改城乡规划，在规划区内进行建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_adfa622165bf_2 (e : Evidence) :
    review check_adfa622165bf_2 e = .unmet ↔ gap check_adfa622165bf_2 e :=
  gap_iff check_adfa622165bf_2 e
example : tests check_adfa622165bf_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十三条（节选）　新建、改建、扩建的建设项目规划设计方案或者建筑外观风貌改造设计方案，应当符合城乡规划风貌要求。
符合要求核对
-/
def check_adfa622165bf_33 : Rule := ⟨"新建、改建、扩建的建设项目规划设计方案或者建筑外观风貌改造设计方案，", none, .matchRule, "城乡规划风貌要求",
    "城乡规划风貌要求", [], none⟩
theorem rule_adfa622165bf_33 (e : Evidence) :
    review check_adfa622165bf_33 e = .unmet ↔ gap check_adfa622165bf_33 e :=
  gap_iff check_adfa622165bf_33 e
example : tests check_adfa622165bf_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第三十八条（节选）　已经建成的建筑实施外观风貌改造，应当遵循安全、美观、节能、环保、与周边建筑和生态环境相协调等原则。
原则适用核对
-/
def check_adfa622165bf_38 : Rule := ⟨"已经建成的建筑实施外观风貌改造，", none, .principle, "安全、美观、节能、环保、与周边建筑和生态环境相协调等原则",
    "安全、美观、节能、环保、与周边建筑和生态环境相协调等原则", [], none⟩
theorem rule_adfa622165bf_38 (e : Evidence) :
    review check_adfa622165bf_38 e = .unmet ↔ gap check_adfa622165bf_38 e :=
  gap_iff check_adfa622165bf_38 e
example : tests check_adfa622165bf_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十条（节选）　有关单位和个人应当按照本条例的规定，管理、维护好责任区内的市容和环境卫生。
依规办理核对
-/
def check_97d3876da6a5_10 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "管理、维护好责任区内的市容和环境卫生"⟩
theorem rule_97d3876da6a5_10 (e : Evidence) :
    review check_97d3876da6a5_10 e = .unmet ↔ gap check_97d3876da6a5_10 e :=
  gap_iff check_97d3876da6a5_10 e
example : tests check_97d3876da6a5_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十一条（节选）　集中式饮用水水源地应当按照法定程序划定一定范围的水域、陆域作为保护区。
依规办理核对
-/
def check_004236776583_11 : Rule := ⟨"集中式饮用水水源地", none, .applyRule, "法定程序",
    "法定程序", [], some "划定一定范围的水域、陆域作为保护区"⟩
theorem rule_004236776583_11 (e : Evidence) :
    review check_004236776583_11 e = .unmet ↔ gap check_004236776583_11 e :=
  gap_iff check_004236776583_11 e
example : tests check_004236776583_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
