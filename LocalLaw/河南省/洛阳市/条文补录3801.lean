import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第六条（节选）　伤害事故的处理应当遵循合法、公正、及时的原则。
原则适用核对
-/
def check_86f0be16c33f_6 : Rule := ⟨"伤害事故的处理", none, .principle, "合法、公正、及时的原则",
    "合法、公正、及时的原则", [], none⟩
theorem rule_86f0be16c33f_6 (e : Evidence) :
    review check_86f0be16c33f_6 e = .unmet ↔ gap check_86f0be16c33f_6 e :=
  gap_iff check_86f0be16c33f_6 e
example : tests check_86f0be16c33f_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三条（节选）　伊洛河流域保护应当坚持规划引领、保护优先、预防为主、综合治理的原则。
原则适用核对
-/
def check_935c4c01bb83_3 : Rule := ⟨"伊洛河流域保护", none, .principle, "规划引领、保护优先、预防为主、综合治理的原则",
    "规划引领、保护优先、预防为主、综合治理的原则", [], none⟩
theorem rule_935c4c01bb83_3 (e : Evidence) :
    review check_935c4c01bb83_3 e = .unmet ↔ gap check_935c4c01bb83_3 e :=
  gap_iff check_935c4c01bb83_3 e
example : tests check_935c4c01bb83_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第三条（节选）　住宅物业管理应当坚持党建引领、政府主导、业主自治、多方参与、专业服务、行业自律的原则。
原则适用核对
-/
def check_f5f9713e0230_3 : Rule := ⟨"住宅物业管理", none, .principle, "党建引领、政府主导、业主自治、多方参与、专业服务、行业自律的原则",
    "党建引领、政府主导、业主自治、多方参与、专业服务、行业自律的原则", [], none⟩
theorem rule_f5f9713e0230_3 (e : Evidence) :
    review check_f5f9713e0230_3 e = .unmet ↔ gap check_f5f9713e0230_3 e :=
  gap_iff check_f5f9713e0230_3 e
example : tests check_f5f9713e0230_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第五条（节选）　有关单位和个人应当按照本条例的规定，做好责任区内的市容环境卫生工作。
依规办理核对
-/
def check_093afb1bf54f_5 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例的规定",
    "本条例的规定", [], some "做好责任区内的市容环境卫生工作"⟩
theorem rule_093afb1bf54f_5 (e : Evidence) :
    review check_093afb1bf54f_5 e = .unmet ↔ gap check_093afb1bf54f_5 e :=
  gap_iff check_093afb1bf54f_5 e
example : tests check_093afb1bf54f_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文节选
第七条（节选）　在汉魏故城保护区域内进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_2788ff0531ad_7 : Rule := ⟨"在汉魏故城保护区域内进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2788ff0531ad_7 (e : Evidence) :
    review check_2788ff0531ad_7 e = .unmet ↔ gap check_2788ff0531ad_7 e :=
  gap_iff check_2788ff0531ad_7 e
example : tests check_2788ff0531ad_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第四条（节选）　洛阳三彩保护与发展应当坚持政府引导、市场运作、社会参与、传承创新的原则。
原则适用核对
-/
def check_5bb76533898f_4 : Rule := ⟨"洛阳三彩保护与发展", none, .principle, "政府引导、市场运作、社会参与、传承创新的原则",
    "政府引导、市场运作、社会参与、传承创新的原则", [], none⟩
theorem rule_5bb76533898f_4 (e : Evidence) :
    review check_5bb76533898f_4 e = .unmet ↔ gap check_5bb76533898f_4 e :=
  gap_iff check_5bb76533898f_4 e
example : tests check_5bb76533898f_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第三条（节选）　洛阳牡丹保护与发展应当遵循政府引导、市场运作、社会参与、依法规范的原则。
原则适用核对
-/
def check_7028c42ba2d4_3 : Rule := ⟨"洛阳牡丹保护与发展", none, .principle, "政府引导、市场运作、社会参与、依法规范的原则",
    "政府引导、市场运作、社会参与、依法规范的原则", [], none⟩
theorem rule_7028c42ba2d4_3 (e : Evidence) :
    review check_7028c42ba2d4_3 e = .unmet ↔ gap check_7028c42ba2d4_3 e :=
  gap_iff check_7028c42ba2d4_3 e
example : tests check_7028c42ba2d4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第七条（节选）　城镇新区建设、旧城区改造和新（改、扩）建城市道路，应当按照燃气发展规划配套建设燃气设施或者预留燃气设施建设用地。
依规办理核对
-/
def check_615ac503356b_7 : Rule := ⟨"城镇新区建设、旧城区改造和新（改、扩）建城市道路，", none, .applyRule, "燃气发展规划",
    "燃气发展规划", [], some "配套建设燃气设施或者预留燃气设施建设用地"⟩
theorem rule_615ac503356b_7 (e : Evidence) :
    review check_615ac503356b_7 e = .unmet ↔ gap check_615ac503356b_7 e :=
  gap_iff check_615ac503356b_7 e
example : tests check_615ac503356b_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第三条（节选）　科学技术进步工作应当坚持政府引导、企业为主体、市场为导向、产学研相结合、全社会共同参与的原则。
原则适用核对
-/
def check_9bd25fc7e989_3 : Rule := ⟨"科学技术进步工作", none, .principle, "政府引导、企业为主体、市场为导向、产学研相结合、全社会共同参与的原则",
    "政府引导、企业为主体、市场为导向、产学研相结合、全社会共同参与的原则", [], none⟩
theorem rule_9bd25fc7e989_3 (e : Evidence) :
    review check_9bd25fc7e989_3 e = .unmet ↔ gap check_9bd25fc7e989_3 e :=
  gap_iff check_9bd25fc7e989_3 e
example : tests check_9bd25fc7e989_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1a070ede4f66_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1a070ede4f66_2 (e : Evidence) :
    review check_1a070ede4f66_2 e = .unmet ↔ gap check_1a070ede4f66_2 e :=
  gap_iff check_1a070ede4f66_2 e
example : tests check_1a070ede4f66_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十八条（节选）　在市人民政府划定并公告的路线和范围内行驶的燃油助力车、老年代步车等交通工具，应当遵守道路通行规定。
遵守执行核对
-/
def check_1a070ede4f66_18 : Rule := ⟨"在市人民政府划定并公告的路线和范围内行驶的燃油助力车、老年代步车等交通工具，", none, .observe, "道路通行规定",
    "道路通行规定", [], none⟩
theorem rule_1a070ede4f66_18 (e : Evidence) :
    review check_1a070ede4f66_18 e = .unmet ↔ gap check_1a070ede4f66_18 e :=
  gap_iff check_1a070ede4f66_18 e
example : tests check_1a070ede4f66_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第三条（节选）　在邙山陵墓群保护范围及建设控制地带内进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_662c775b5d3c_3 : Rule := ⟨"在邙山陵墓群保护范围及建设控制地带内进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_662c775b5d3c_3 (e : Evidence) :
    review check_662c775b5d3c_3 e = .unmet ↔ gap check_662c775b5d3c_3 e :=
  gap_iff check_662c775b5d3c_3 e
example : tests check_662c775b5d3c_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第三条（节选）　陆浑水库饮用水水源保护和管理，应当遵循统一规划、预防为主、源头控制、综合防治、损害担责、保障安全的原则。
原则适用核对
-/
def check_3cf0aa85e823_3 : Rule := ⟨"陆浑水库饮用水水源保护和管理，", none, .principle, "统一规划、预防为主、源头控制、综合防治、损害担责、保障安全的原则",
    "统一规划、预防为主、源头控制、综合防治、损害担责、保障安全的原则", [], none⟩
theorem rule_3cf0aa85e823_3 (e : Evidence) :
    review check_3cf0aa85e823_3 e = .unmet ↔ gap check_3cf0aa85e823_3 e :=
  gap_iff check_3cf0aa85e823_3 e
example : tests check_3cf0aa85e823_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第三条（节选）　在隋唐洛阳城遗址进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8c0e0afa0314_3 : Rule := ⟨"在隋唐洛阳城遗址进行规划建设、考古发掘、旅游开发、生产生活或者其他活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8c0e0afa0314_3 (e : Evidence) :
    review check_8c0e0afa0314_3 e = .unmet ↔ gap check_8c0e0afa0314_3 e :=
  gap_iff check_8c0e0afa0314_3 e
example : tests check_8c0e0afa0314_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二条（节选）　本市行政区域内从事供热规划、建设、经营、管理、服务和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1a591a385af0_2 : Rule := ⟨"本市行政区域内从事供热规划、建设、经营、管理、服务和用热活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1a591a385af0_2 (e : Evidence) :
    review check_1a591a385af0_2 e = .unmet ↔ gap check_1a591a385af0_2 e :=
  gap_iff check_1a591a385af0_2 e
example : tests check_1a591a385af0_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第二条（节选）　凡在本市行政区域内的露天公共场所或者公共道路上举行集会、游行、示威，必须遵守本规定。
遵守执行核对
-/
def check_75a7336ad78d_2 : Rule := ⟨"凡在本市行政区域内的露天公共场所或者公共道路上举行集会、游行、示威，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_75a7336ad78d_2 (e : Evidence) :
    review check_75a7336ad78d_2 e = .unmet ↔ gap check_75a7336ad78d_2 e :=
  gap_iff check_75a7336ad78d_2 e
example : tests check_75a7336ad78d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第二条（节选）　在龙门石窟和龙门景区内从事保护管理、经营服务、开发建设、生产生活、参观游览等活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_6b80aebe99ad_2 : Rule := ⟨"在龙门石窟和龙门景区内从事保护管理、经营服务、开发建设、生产生活、参观游览等活动的组织和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6b80aebe99ad_2 (e : Evidence) :
    review check_6b80aebe99ad_2 e = .unmet ↔ gap check_6b80aebe99ad_2 e :=
  gap_iff check_6b80aebe99ad_2 e
example : tests check_6b80aebe99ad_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
