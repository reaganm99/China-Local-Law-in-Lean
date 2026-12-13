import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十五条（节选）　提案人应当按照年度立法计划规定时限提出法规议案，
首项明确行为的履行义务
-/
def check_8857ef91bd5b_15 : Rule :=
  ⟨"提案人", "本分句依上下文确定的适用主体", "", "按照年度立法计划规定时限提出法规议案", .duty⟩
theorem rule_8857ef91bd5b_15 (e : Evidence) :
    review check_8857ef91bd5b_15 e = outcome check_8857ef91bd5b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8857ef91bd5b_15.context = .yes ∧ e.party check_8857ef91bd5b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8857ef91bd5b_15.action = .yes ∧ qualification check_8857ef91bd5b_15 e = .yes :=
  review_iff check_8857ef91bd5b_15 e
example : tests check_8857ef91bd5b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第二十二条（节选）　二次供水管理单位应当建立水质管理制度，
首项明确行为的履行义务
-/
def check_e7d249ff2f7c_22 : Rule :=
  ⟨"本条适用范围与共同条件", "二次供水管理单位", "", "建立水质管理制度", .duty⟩
theorem rule_e7d249ff2f7c_22 (e : Evidence) :
    review check_e7d249ff2f7c_22 e = outcome check_e7d249ff2f7c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d249ff2f7c_22.context = .yes ∧ e.party check_e7d249ff2f7c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d249ff2f7c_22.action = .yes ∧ qualification check_e7d249ff2f7c_22 e = .yes :=
  review_iff check_e7d249ff2f7c_22 e
example : tests check_e7d249ff2f7c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十六条（节选）　经营者应当建立、健全安全管理制度，
首项明确行为的履行义务
-/
def check_11d0d8697cc2_36 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "建立、健全安全管理制度", .duty⟩
theorem rule_11d0d8697cc2_36 (e : Evidence) :
    review check_11d0d8697cc2_36 e = outcome check_11d0d8697cc2_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_11d0d8697cc2_36.context = .yes ∧ e.party check_11d0d8697cc2_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11d0d8697cc2_36.action = .yes ∧ qualification check_11d0d8697cc2_36 e = .yes :=
  review_iff check_11d0d8697cc2_36 e
example : tests check_11d0d8697cc2_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城市环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f
原文节选
第十七条（节选）　家禽、家畜、老鼠及其他小动物尸体应当放入动物尸体收集容器，
首项明确行为的履行义务
-/
def check_e38fa7fd1a7f_17 : Rule :=
  ⟨"家禽、家畜、老鼠及其他小动物尸体", "本分句依上下文确定的适用主体", "", "放入动物尸体收集容器", .duty⟩
theorem rule_e38fa7fd1a7f_17 (e : Evidence) :
    review check_e38fa7fd1a7f_17 e = outcome check_e38fa7fd1a7f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38fa7fd1a7f_17.context = .yes ∧ e.party check_e38fa7fd1a7f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38fa7fd1a7f_17.action = .yes ∧ qualification check_e38fa7fd1a7f_17 e = .yes :=
  review_iff check_e38fa7fd1a7f_17 e
example : tests check_e38fa7fd1a7f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第七条（节选）　城镇园林绿化应当加强科学研究，
首项明确行为的履行义务
-/
def check_3b0caa63b752_7 : Rule :=
  ⟨"城镇园林绿化", "本分句依上下文确定的适用主体", "", "加强科学研究", .duty⟩
theorem rule_3b0caa63b752_7 (e : Evidence) :
    review check_3b0caa63b752_7 e = outcome check_3b0caa63b752_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b0caa63b752_7.context = .yes ∧ e.party check_3b0caa63b752_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b0caa63b752_7.action = .yes ∧ qualification check_3b0caa63b752_7 e = .yes :=
  review_iff check_3b0caa63b752_7 e
example : tests check_3b0caa63b752_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十四条（节选）　城市供电、燃气、供水、排水、通信、消防、有线电视、公共交通、园林绿地、环境卫生等依附于市政设施的各种管线、杆线等设施的产权单位或者行业（专业）部门应当根据市政设施建设规划和年度建设计划，
首项明确行为的履行义务
-/
def check_49e1a0e23cd7_14 : Rule :=
  ⟨"本条适用范围与共同条件", "城市供电、燃气、供水、排水、通信、消防、有线电视、公共交通、园林绿地、环境卫生等依附于市政设施的各种管线、杆线等设施的产权单位或者行业（专业）部门", "", "根据市政设施建设规划和年度建设计划", .duty⟩
theorem rule_49e1a0e23cd7_14 (e : Evidence) :
    review check_49e1a0e23cd7_14 e = outcome check_49e1a0e23cd7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_49e1a0e23cd7_14.context = .yes ∧ e.party check_49e1a0e23cd7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_49e1a0e23cd7_14.action = .yes ∧ qualification check_49e1a0e23cd7_14 e = .yes :=
  review_iff check_49e1a0e23cd7_14 e
example : tests check_49e1a0e23cd7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第二十五条（节选）　市、区人民政府及其有关部门应当推动信息通信技术与实体经济深度融合，
首项明确行为的履行义务
-/
def check_43fca26123dc_25 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府及其有关部门", "", "推动信息通信技术与实体经济深度融合", .duty⟩
theorem rule_43fca26123dc_25 (e : Evidence) :
    review check_43fca26123dc_25 e = outcome check_43fca26123dc_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_43fca26123dc_25.context = .yes ∧ e.party check_43fca26123dc_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43fca26123dc_25.action = .yes ∧ qualification check_43fca26123dc_25 e = .yes :=
  review_iff check_43fca26123dc_25 e
example : tests check_43fca26123dc_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十二条（节选）　市、区人民政府及其有关部门应当推进多级联动智慧应急安全救援中心建设，
首项明确行为的履行义务
-/
def check_43fca26123dc_32 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府及其有关部门", "", "推进多级联动智慧应急安全救援中心建设", .duty⟩
theorem rule_43fca26123dc_32 (e : Evidence) :
    review check_43fca26123dc_32 e = outcome check_43fca26123dc_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_43fca26123dc_32.context = .yes ∧ e.party check_43fca26123dc_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43fca26123dc_32.action = .yes ∧ qualification check_43fca26123dc_32 e = .yes :=
  review_iff check_43fca26123dc_32 e
example : tests check_43fca26123dc_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十五条（节选）　大型群众性活动承办者应当落实消防安全责任，
首项明确行为的履行义务
-/
def check_bb1b3e249e94_15 : Rule :=
  ⟨"大型群众性活动承办者", "本分句依上下文确定的适用主体", "", "落实消防安全责任", .duty⟩
theorem rule_bb1b3e249e94_15 (e : Evidence) :
    review check_bb1b3e249e94_15 e = outcome check_bb1b3e249e94_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_15.context = .yes ∧ e.party check_bb1b3e249e94_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_15.action = .yes ∧ qualification check_bb1b3e249e94_15 e = .yes :=
  review_iff check_bb1b3e249e94_15 e
example : tests check_bb1b3e249e94_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十一条（节选）　市、区人民政府及有关部门应当推动互联网、物联网、大数据、云计算、区块链等信息技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用，
首项明确行为的履行义务
-/
def check_bb1b3e249e94_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府及有关部门", "", "推动互联网、物联网、大数据、云计算、区块链等信息技术在火灾预防、区域火灾风险评估、灭火和应急救援等方面的应用", .duty⟩
theorem rule_bb1b3e249e94_21 (e : Evidence) :
    review check_bb1b3e249e94_21 e = outcome check_bb1b3e249e94_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb1b3e249e94_21.context = .yes ∧ e.party check_bb1b3e249e94_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb1b3e249e94_21.action = .yes ∧ qualification check_bb1b3e249e94_21 e = .yes :=
  review_iff check_bb1b3e249e94_21 e
example : tests check_bb1b3e249e94_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十一条（节选）　市科学技术行政主管部门应当会同市科学技术协会聘请科普社会监督员，
首项明确行为的履行义务
-/
def check_beea3571e9a6_41 : Rule :=
  ⟨"本条适用范围与共同条件", "市科学技术行政主管部门", "", "会同市科学技术协会聘请科普社会监督员", .duty⟩
theorem rule_beea3571e9a6_41 (e : Evidence) :
    review check_beea3571e9a6_41 e = outcome check_beea3571e9a6_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_beea3571e9a6_41.context = .yes ∧ e.party check_beea3571e9a6_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beea3571e9a6_41.action = .yes ∧ qualification check_beea3571e9a6_41 e = .yes :=
  review_iff check_beea3571e9a6_41 e
example : tests check_beea3571e9a6_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第十七条（节选）　利用财政资金设立的应用类科技项目，项目主管部门应当与项目承担单位书面明确科技成果转化义务和期限，
首项明确行为的履行义务
-/
def check_199af14e04bf_17 : Rule :=
  ⟨"利用财政资金设立的应用类科技项目", "项目主管部门", "", "与项目承担单位书面明确科技成果转化义务和期限", .duty⟩
theorem rule_199af14e04bf_17 (e : Evidence) :
    review check_199af14e04bf_17 e = outcome check_199af14e04bf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_199af14e04bf_17.context = .yes ∧ e.party check_199af14e04bf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_199af14e04bf_17.action = .yes ∧ qualification check_199af14e04bf_17 e = .yes :=
  review_iff check_199af14e04bf_17 e
example : tests check_199af14e04bf_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
