import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第五十六条（节选）　自贸试验区可以对区内企业采用国际通行的能源管理体系标准、先进环保设备技术和自愿签订环境协议等方面制定鼓励政策。
可选行为记录
-/
def check_717d784f77f3_56 : Rule :=
  ⟨"自贸试验区", "对区内企业采用国际通行的能源管理体系标准、先进环保设备技术和自愿签订环境协议等方面制定鼓励政策", .ordinary⟩
theorem rule_717d784f77f3_56 (e : Evidence) :
    (review check_717d784f77f3_56 e = success check_717d784f77f3_56.mode ↔
      e.scope check_717d784f77f3_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_717d784f77f3_56 e = .yes ∧ e.actionRecord check_717d784f77f3_56.action = .yes) ∧
    (review check_717d784f77f3_56 e = .unused ↔
      e.scope check_717d784f77f3_56.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_717d784f77f3_56 e, unused_iff check_717d784f77f3_56 e⟩
example : tests check_717d784f77f3_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第十二条（节选）　专利发明人或者设计人的相关专利，可以作为专业技术职称评审的依据。
可选行为记录
-/
def check_c68baed0e66b_12 : Rule :=
  ⟨"专利发明人或者设计人的相关专利，", "作为专业技术职称评审的依据", .ordinary⟩
theorem rule_c68baed0e66b_12 (e : Evidence) :
    (review check_c68baed0e66b_12 e = success check_c68baed0e66b_12.mode ↔
      e.scope check_c68baed0e66b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c68baed0e66b_12 e = .yes ∧ e.actionRecord check_c68baed0e66b_12.action = .yes) ∧
    (review check_c68baed0e66b_12 e = .unused ↔
      e.scope check_c68baed0e66b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c68baed0e66b_12 e, unused_iff check_c68baed0e66b_12 e⟩
example : tests check_c68baed0e66b_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第三十一条（节选）　常务委员会根据省人民检察院检察长的建议，可以撤换下级人民检察院检察长、副检察长和检察委员会委员。
可选行为记录
-/
def check_8b1f4985a375_31 : Rule :=
  ⟨"常务委员会根据省人民检察院检察长的建议，", "撤换下级人民检察院检察长、副检察长和检察委员会委员", .ordinary⟩
theorem rule_8b1f4985a375_31 (e : Evidence) :
    (review check_8b1f4985a375_31 e = success check_8b1f4985a375_31.mode ↔
      e.scope check_8b1f4985a375_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8b1f4985a375_31 e = .yes ∧ e.actionRecord check_8b1f4985a375_31.action = .yes) ∧
    (review check_8b1f4985a375_31 e = .unused ↔
      e.scope check_8b1f4985a375_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8b1f4985a375_31 e, unused_iff check_8b1f4985a375_31 e⟩
example : tests check_8b1f4985a375_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十二条（节选）　常务委员会认为必要时，可以组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议。
可选行为记录
-/
def check_fce6857bffaa_32 : Rule :=
  ⟨"常务委员会认为必要时，", "组织关于特定问题的调查委员会，并且根据调查委员会的报告，作出相应的决议", .ordinary⟩
theorem rule_fce6857bffaa_32 (e : Evidence) :
    (review check_fce6857bffaa_32 e = success check_fce6857bffaa_32.mode ↔
      e.scope check_fce6857bffaa_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fce6857bffaa_32 e = .yes ∧ e.actionRecord check_fce6857bffaa_32.action = .yes) ∧
    (review check_fce6857bffaa_32 e = .unused ↔
      e.scope check_fce6857bffaa_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fce6857bffaa_32 e, unused_iff check_fce6857bffaa_32 e⟩
example : tests check_fce6857bffaa_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第四十六条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_fce6857bffaa_46 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_fce6857bffaa_46 (e : Evidence) :
    (review check_fce6857bffaa_46 e = success check_fce6857bffaa_46.mode ↔
      e.scope check_fce6857bffaa_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_fce6857bffaa_46 e = .yes ∧ e.actionRecord check_fce6857bffaa_46.action = .yes) ∧
    (review check_fce6857bffaa_46 e = .unused ↔
      e.scope check_fce6857bffaa_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_fce6857bffaa_46 e, unused_iff check_fce6857bffaa_46 e⟩
example : tests check_fce6857bffaa_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，可以组织代表研读讨论有关地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况。
可选行为记录
-/
def check_43e1d2b81e64_10 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，", "组织代表研读讨论有关地方性法规草案，征求代表的意见，并通报会议拟讨论的主要事项的有关情况", .ordinary⟩
theorem rule_43e1d2b81e64_10 (e : Evidence) :
    (review check_43e1d2b81e64_10 e = success check_43e1d2b81e64_10.mode ↔
      e.scope check_43e1d2b81e64_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43e1d2b81e64_10 e = .yes ∧ e.actionRecord check_43e1d2b81e64_10.action = .yes) ∧
    (review check_43e1d2b81e64_10 e = .unused ↔
      e.scope check_43e1d2b81e64_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43e1d2b81e64_10 e, unused_iff check_43e1d2b81e64_10 e⟩
example : tests check_43e1d2b81e64_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十七条（节选）　省人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_43e1d2b81e64_57 : Rule :=
  ⟨"省人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_43e1d2b81e64_57 (e : Evidence) :
    (review check_43e1d2b81e64_57 e = success check_43e1d2b81e64_57.mode ↔
      e.scope check_43e1d2b81e64_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_43e1d2b81e64_57 e = .yes ∧ e.actionRecord check_43e1d2b81e64_57.action = .yes) ∧
    (review check_43e1d2b81e64_57 e = .unused ↔
      e.scope check_43e1d2b81e64_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_43e1d2b81e64_57 e, unused_iff check_43e1d2b81e64_57 e⟩
example : tests check_43e1d2b81e64_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十二条（节选）　职工首席协商代表由工会主席担任，也可以由工会主席书面委托其他职工方协商代表担任。
可选行为记录
-/
def check_872e9c994410_12 : Rule :=
  ⟨"职工首席协商代表由工会主席担任，也", "由工会主席书面委托其他职工方协商代表担任", .ordinary⟩
theorem rule_872e9c994410_12 (e : Evidence) :
    (review check_872e9c994410_12 e = success check_872e9c994410_12.mode ↔
      e.scope check_872e9c994410_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_872e9c994410_12 e = .yes ∧ e.actionRecord check_872e9c994410_12.action = .yes) ∧
    (review check_872e9c994410_12 e = .unused ↔
      e.scope check_872e9c994410_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_872e9c994410_12 e, unused_iff check_872e9c994410_12 e⟩
example : tests check_872e9c994410_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十三条（节选）　企业首席协商代表由企业法定代表人担任，也可以由其书面委托其他管理人员担任。
可选行为记录
-/
def check_872e9c994410_13 : Rule :=
  ⟨"企业首席协商代表由企业法定代表人担任，也", "由其书面委托其他管理人员担任", .ordinary⟩
theorem rule_872e9c994410_13 (e : Evidence) :
    (review check_872e9c994410_13 e = success check_872e9c994410_13.mode ↔
      e.scope check_872e9c994410_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_872e9c994410_13 e = .yes ∧ e.actionRecord check_872e9c994410_13.action = .yes) ∧
    (review check_872e9c994410_13 e = .unused ↔
      e.scope check_872e9c994410_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_872e9c994410_13 e, unused_iff check_872e9c994410_13 e⟩
example : tests check_872e9c994410_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十条（节选）　在农村地区建造、装修、拆除房屋等产生的建筑垃圾，可以按照就近就地处理原则，用于村内道路、入户路、景观等建设。
可选行为记录
-/
def check_4ccffeecb6d9_40 : Rule :=
  ⟨"在农村地区建造、装修、拆除房屋等产生的建筑垃圾，", "按照就近就地处理原则，用于村内道路、入户路、景观等建设", .ordinary⟩
theorem rule_4ccffeecb6d9_40 (e : Evidence) :
    (review check_4ccffeecb6d9_40 e = success check_4ccffeecb6d9_40.mode ↔
      e.scope check_4ccffeecb6d9_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4ccffeecb6d9_40 e = .yes ∧ e.actionRecord check_4ccffeecb6d9_40.action = .yes) ∧
    (review check_4ccffeecb6d9_40 e = .unused ↔
      e.scope check_4ccffeecb6d9_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4ccffeecb6d9_40 e, unused_iff check_4ccffeecb6d9_40 e⟩
example : tests check_4ccffeecb6d9_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第八条（节选）　农业科研机构为推进其科技成果转化，可以依法经营其独立研究开发或者与其他单位合作研究开发并经过审定的优良品种。
可选行为记录
-/
def check_41c39ffe8a20_8 : Rule :=
  ⟨"农业科研机构为推进其科技成果转化，", "依法经营其独立研究开发或者与其他单位合作研究开发并经过审定的优良品种", .ordinary⟩
theorem rule_41c39ffe8a20_8 (e : Evidence) :
    (review check_41c39ffe8a20_8 e = success check_41c39ffe8a20_8.mode ↔
      e.scope check_41c39ffe8a20_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_41c39ffe8a20_8 e = .yes ∧ e.actionRecord check_41c39ffe8a20_8.action = .yes) ∧
    (review check_41c39ffe8a20_8 e = .unused ↔
      e.scope check_41c39ffe8a20_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_41c39ffe8a20_8 e, unused_iff check_41c39ffe8a20_8 e⟩
example : tests check_41c39ffe8a20_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第九条（节选）　土地承包经营权人可以自主决定依法采取出租、入股或者其他方式向他人流转土地经营权，并依法向发包方备案。
可选行为记录
-/
def check_06a8b8388e5b_9 : Rule :=
  ⟨"土地承包经营权人", "自主决定依法采取出租、入股或者其他方式向他人流转土地经营权，并依法向发包方备案", .ordinary⟩
theorem rule_06a8b8388e5b_9 (e : Evidence) :
    (review check_06a8b8388e5b_9 e = success check_06a8b8388e5b_9.mode ↔
      e.scope check_06a8b8388e5b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06a8b8388e5b_9 e = .yes ∧ e.actionRecord check_06a8b8388e5b_9.action = .yes) ∧
    (review check_06a8b8388e5b_9 e = .unused ↔
      e.scope check_06a8b8388e5b_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06a8b8388e5b_9 e, unused_iff check_06a8b8388e5b_9 e⟩
example : tests check_06a8b8388e5b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第六条（节选）　具有民事行为能力的公民，以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续的，可以成为农民专业合作社的成员。
可选行为记录
-/
def check_7ce4974ab7a9_6 : Rule :=
  ⟨"具有民事行为能力的公民，以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会组织，能够利用农民专业合作社提供的服务，承认并遵守农民专业合作社章程，履行章程规定的入社手续的，", "成为农民专业合作社的成员", .ordinary⟩
theorem rule_7ce4974ab7a9_6 (e : Evidence) :
    (review check_7ce4974ab7a9_6 e = success check_7ce4974ab7a9_6.mode ↔
      e.scope check_7ce4974ab7a9_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7ce4974ab7a9_6 e = .yes ∧ e.actionRecord check_7ce4974ab7a9_6.action = .yes) ∧
    (review check_7ce4974ab7a9_6 e = .unused ↔
      e.scope check_7ce4974ab7a9_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7ce4974ab7a9_6 e, unused_iff check_7ce4974ab7a9_6 e⟩
example : tests check_7ce4974ab7a9_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十一条（节选）　列席会议的其他人民代表大会代表要求提问的，经主持人同意，也可以提出询问。
可选行为记录
-/
def check_2f9819b82902_51 : Rule :=
  ⟨"列席会议的其他人民代表大会代表要求提问的，经主持人同意，也", "提出询问", .ordinary⟩
theorem rule_2f9819b82902_51 (e : Evidence) :
    (review check_2f9819b82902_51 e = success check_2f9819b82902_51.mode ↔
      e.scope check_2f9819b82902_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2f9819b82902_51 e = .yes ∧ e.actionRecord check_2f9819b82902_51.action = .yes) ∧
    (review check_2f9819b82902_51 e = .unused ↔
      e.scope check_2f9819b82902_51.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2f9819b82902_51 e, unused_iff check_2f9819b82902_51 e⟩
example : tests check_2f9819b82902_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十二条（节选）　询问人在听取答复后，经主持人同意，可以就同一问题补充询问。
可选行为记录
-/
def check_2f9819b82902_52 : Rule :=
  ⟨"询问人在听取答复后，经主持人同意，", "就同一问题补充询问", .ordinary⟩
theorem rule_2f9819b82902_52 (e : Evidence) :
    (review check_2f9819b82902_52 e = success check_2f9819b82902_52.mode ↔
      e.scope check_2f9819b82902_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2f9819b82902_52 e = .yes ∧ e.actionRecord check_2f9819b82902_52.action = .yes) ∧
    (review check_2f9819b82902_52 e = .unused ↔
      e.scope check_2f9819b82902_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2f9819b82902_52 e, unused_iff check_2f9819b82902_52 e⟩
example : tests check_2f9819b82902_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十九条（节选）　县级以上各级人民政府和企事业单位，根据财力情况，每年可以给工会一定的经费补助。
可选行为记录
-/
def check_d70e081f13f4_39 : Rule :=
  ⟨"县级以上各级人民政府和企事业单位，根据财力情况，每年", "给工会一定的经费补助", .ordinary⟩
theorem rule_d70e081f13f4_39 (e : Evidence) :
    (review check_d70e081f13f4_39 e = success check_d70e081f13f4_39.mode ↔
      e.scope check_d70e081f13f4_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d70e081f13f4_39 e = .yes ∧ e.actionRecord check_d70e081f13f4_39.action = .yes) ∧
    (review check_d70e081f13f4_39 e = .unused ↔
      e.scope check_d70e081f13f4_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d70e081f13f4_39 e, unused_iff check_d70e081f13f4_39 e⟩
example : tests check_d70e081f13f4_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十条（节选）　承担国家下达科研项目的，可以从承担的科研项目经费结余中，提取一定比例作为酬金。
可选行为记录
-/
def check_6624395082bc_40 : Rule :=
  ⟨"承担国家下达科研项目的，", "从承担的科研项目经费结余中，提取一定比例作为酬金", .ordinary⟩
theorem rule_6624395082bc_40 (e : Evidence) :
    (review check_6624395082bc_40 e = success check_6624395082bc_40.mode ↔
      e.scope check_6624395082bc_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6624395082bc_40 e = .yes ∧ e.actionRecord check_6624395082bc_40.action = .yes) ∧
    (review check_6624395082bc_40 e = .unused ↔
      e.scope check_6624395082bc_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6624395082bc_40 e, unused_iff check_6624395082bc_40 e⟩
example : tests check_6624395082bc_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第十九条（节选）　在开发区内可以通过收购储备、鼓励流转、协议置换、合作经营、自主开发等方式，对闲置土地、低效用地等存量建设用地进行再开发。
可选行为记录
-/
def check_520b224087ac_19 : Rule :=
  ⟨"在开发区内", "通过收购储备、鼓励流转、协议置换、合作经营、自主开发等方式，对闲置土地、低效用地等存量建设用地进行再开发", .ordinary⟩
theorem rule_520b224087ac_19 (e : Evidence) :
    (review check_520b224087ac_19 e = success check_520b224087ac_19.mode ↔
      e.scope check_520b224087ac_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_520b224087ac_19 e = .yes ∧ e.actionRecord check_520b224087ac_19.action = .yes) ∧
    (review check_520b224087ac_19 e = .unused ↔
      e.scope check_520b224087ac_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_520b224087ac_19 e, unused_iff check_520b224087ac_19 e⟩
example : tests check_520b224087ac_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十五条（节选）　鼓励开发区创新选人用人机制，经同级地方党委授权，可以赋予开发区中层干部管理权和核定编制内自主用人权，开发区运营公司人员薪酬比照属地国有企业相关办法执行。
可选行为记录
-/
def check_520b224087ac_25 : Rule :=
  ⟨"鼓励开发区创新选人用人机制，经同级地方党委授权，", "赋予开发区中层干部管理权和核定编制内自主用人权，开发区运营公司人员薪酬比照属地国有企业相关办法执行", .ordinary⟩
theorem rule_520b224087ac_25 (e : Evidence) :
    (review check_520b224087ac_25 e = success check_520b224087ac_25.mode ↔
      e.scope check_520b224087ac_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_520b224087ac_25 e = .yes ∧ e.actionRecord check_520b224087ac_25.action = .yes) ∧
    (review check_520b224087ac_25 e = .unused ↔
      e.scope check_520b224087ac_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_520b224087ac_25 e, unused_iff check_520b224087ac_25 e⟩
example : tests check_520b224087ac_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十二条（节选）　鼓励志愿者通过国务院民政部门指定的志愿服务信息系统自行注册，也可以通过志愿服务组织进行注册。
可选行为记录
-/
def check_64cbf5323ab4_12 : Rule :=
  ⟨"鼓励志愿者通过国务院民政部门指定的志愿服务信息系统自行注册，也", "通过志愿服务组织进行注册", .ordinary⟩
theorem rule_64cbf5323ab4_12 (e : Evidence) :
    (review check_64cbf5323ab4_12 e = success check_64cbf5323ab4_12.mode ↔
      e.scope check_64cbf5323ab4_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64cbf5323ab4_12 e = .yes ∧ e.actionRecord check_64cbf5323ab4_12.action = .yes) ∧
    (review check_64cbf5323ab4_12 e = .unused ↔
      e.scope check_64cbf5323ab4_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64cbf5323ab4_12 e, unused_iff check_64cbf5323ab4_12 e⟩
example : tests check_64cbf5323ab4_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第五条（节选）　国内、国外投资者均可以在本省行政区域内依法投资勘查、开采矿产资源。
可选行为记录
-/
def check_4d35f96b8c0c_5 : Rule :=
  ⟨"国内、国外投资者均", "在本省行政区域内依法投资勘查、开采矿产资源", .ordinary⟩
theorem rule_4d35f96b8c0c_5 (e : Evidence) :
    (review check_4d35f96b8c0c_5 e = success check_4d35f96b8c0c_5.mode ↔
      e.scope check_4d35f96b8c0c_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4d35f96b8c0c_5 e = .yes ∧ e.actionRecord check_4d35f96b8c0c_5.action = .yes) ∧
    (review check_4d35f96b8c0c_5 e = .unused ↔
      e.scope check_4d35f96b8c0c_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4d35f96b8c0c_5 e, unused_iff check_4d35f96b8c0c_5 e⟩
example : tests check_4d35f96b8c0c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
