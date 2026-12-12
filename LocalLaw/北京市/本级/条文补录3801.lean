import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十五条（节选）　市、区人民政府和有关部门应当根据本条例的规定，制定具体政策措施。
办理依据核对
-/
def check_a06ed38236a5_75 : Rule := ⟨"市、区人民政府和有关部门", none, .basedOn, "本条例的规定",
    "本条例的规定", [], some "制定具体政策措施"⟩
theorem rule_a06ed38236a5_75 (e : Evidence) :
    review check_a06ed38236a5_75 e = .unmet ↔ gap check_a06ed38236a5_75 e :=
  gap_iff check_a06ed38236a5_75 e
example : tests check_a06ed38236a5_75 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十一条（节选）　农村住房建设应当符合抗震、防洪等相关标准要求。
符合要求核对
-/
def check_9233738b5baf_41 : Rule := ⟨"农村住房建设", none, .matchRule, "抗震、防洪等相关标准要求",
    "抗震、防洪等相关标准要求", [], none⟩
theorem rule_9233738b5baf_41 (e : Evidence) :
    review check_9233738b5baf_41 e = .unmet ↔ gap check_9233738b5baf_41 e :=
  gap_iff check_9233738b5baf_41 e
example : tests check_9233738b5baf_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第二条（节选）　本市行政区域内的机关、团体、部队、企业事业单位、其他组织和个人，均应当遵守本规定。
遵守执行核对
-/
def check_c6ae6edc5ea8_2 : Rule := ⟨"本市行政区域内的机关、团体、部队、企业事业单位、其他组织和个人，均", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_c6ae6edc5ea8_2 (e : Evidence) :
    review check_c6ae6edc5ea8_2 e = .unmet ↔ gap check_c6ae6edc5ea8_2 e :=
  gap_iff check_c6ae6edc5ea8_2 e
example : tests check_c6ae6edc5ea8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第二条（节选）　本市行政区域内的出租汽车经营者、驾驶员、乘务员、设立出租汽车营业站的单位、调度员和出租汽车乘客以及出租汽车管理部门，均应当遵守本条例。
遵守执行核对
-/
def check_c78ade3f8e20_2 : Rule := ⟨"本市行政区域内的出租汽车经营者、驾驶员、乘务员、设立出租汽车营业站的单位、调度员和出租汽车乘客以及出租汽车管理部门，均", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c78ade3f8e20_2 (e : Evidence) :
    review check_c78ade3f8e20_2 e = .unmet ↔ gap check_c78ade3f8e20_2 e :=
  gap_iff check_c78ade3f8e20_2 e
example : tests check_c78ade3f8e20_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第三条（节选）　本市医院安全秩序管理工作应当遵循预防为主、综合治理、医警联动、依法处置、共同维护的原则。
原则适用核对
-/
def check_407049c81aa3_3 : Rule := ⟨"本市医院安全秩序管理工作", none, .principle, "预防为主、综合治理、医警联动、依法处置、共同维护的原则",
    "预防为主、综合治理、医警联动、依法处置、共同维护的原则", [], none⟩
theorem rule_407049c81aa3_3 (e : Evidence) :
    review check_407049c81aa3_3 e = .unmet ↔ gap check_407049c81aa3_3 e :=
  gap_iff check_407049c81aa3_3 e
example : tests check_407049c81aa3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十五条（节选）　设计、施工、监理单位应当按照国家和本市有关规定将可再生能源开发利用内容纳入项目设计文件、施工组织设计、监理实施细则或者方案。
依规办理核对
-/
def check_b70f2588d1a3_25 : Rule := ⟨"设计、施工、监理单位", none, .applyRule, "国家和本市有关规定",
    "国家和本市有关规定", [], some "将可再生能源开发利用内容纳入项目设计文件、施工组织设计、监理实施细则或者方案"⟩
theorem rule_b70f2588d1a3_25 (e : Evidence) :
    review check_b70f2588d1a3_25 e = .unmet ↔ gap check_b70f2588d1a3_25 e :=
  gap_iff check_b70f2588d1a3_25 e
example : tests check_b70f2588d1a3_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第五条（节选）　城市基础设施实施特许经营，应当遵循公平、诚信和公共利益优先原则。
原则适用核对
-/
def check_fa34ceb6e8d4_5 : Rule := ⟨"城市基础设施实施特许经营，", none, .principle, "公平、诚信和公共利益优先原则",
    "公平、诚信和公共利益优先原则", [], none⟩
theorem rule_fa34ceb6e8d4_5 (e : Evidence) :
    review check_fa34ceb6e8d4_5 e = .unmet ↔ gap check_fa34ceb6e8d4_5 e :=
  gap_iff check_fa34ceb6e8d4_5 e
example : tests check_fa34ceb6e8d4_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十二条（节选）　本市各级人民法院对外商投资知识产权案件的财产保全、证据保全、行为保全申请，应当按照法定期限受理、审查、作出裁定。
依规办理核对
-/
def check_2139762f0f55_22 : Rule := ⟨"本市各级人民法院对外商投资知识产权案件的财产保全、证据保全、行为保全申请，", none, .applyRule, "法定期限",
    "法定期限", [], some "受理、审查、作出裁定"⟩
theorem rule_2139762f0f55_22 (e : Evidence) :
    review check_2139762f0f55_22 e = .unmet ↔ gap check_2139762f0f55_22 e :=
  gap_iff check_2139762f0f55_22 e
example : tests check_2139762f0f55_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第二十条（节选）　新建、改建、扩建学前教育机构，应当按照中小学校建设减免费用的有关规定减免相关费用。
依规办理核对
-/
def check_6d5ae69b36cc_20 : Rule := ⟨"新建、改建、扩建学前教育机构，", none, .applyRule, "中小学校建设减免费用的有关规定",
    "中小学校建设减免费用的有关规定", [], some "减免相关费用"⟩
theorem rule_6d5ae69b36cc_20 (e : Evidence) :
    review check_6d5ae69b36cc_20 e = .unmet ↔ gap check_6d5ae69b36cc_20 e :=
  gap_iff check_6d5ae69b36cc_20 e
example : tests check_6d5ae69b36cc_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二条（节选）　在本市行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，应当遵守《中华人民共和国气象法》和本办法。
遵守执行核对
-/
def check_de0bb4aa3ade_2 : Rule := ⟨"在本市行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源利用、气象科学技术研究等活动，", some "本市行政区域内", .observe, "《中华人民共和国气象法》和本办法",
    "《中华人民共和国气象法》和本办法", [], none⟩
theorem rule_de0bb4aa3ade_2 (e : Evidence) :
    review check_de0bb4aa3ade_2 e = .unmet ↔ gap check_de0bb4aa3ade_2 e :=
  gap_iff check_de0bb4aa3ade_2 e
example : tests check_de0bb4aa3ade_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十一条（节选）　市和区人民政府应当按照法定的保护标准划定气象探测环境的保护范围。
依规办理核对
-/
def check_de0bb4aa3ade_11 : Rule := ⟨"市和区人民政府", none, .applyRule, "法定的保护标准",
    "法定的保护标准", [], some "划定气象探测环境的保护范围"⟩
theorem rule_de0bb4aa3ade_11 (e : Evidence) :
    review check_de0bb4aa3ade_11 e = .unmet ↔ gap check_de0bb4aa3ade_11 e :=
  gap_iff check_de0bb4aa3ade_11 e
example : tests check_de0bb4aa3ade_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第二条（节选）　在本市行政区域内开发、利用、节约、保护、管理水资源，应当遵守《水法》和本办法。
遵守执行核对
-/
def check_2799126a165f_2 : Rule := ⟨"在本市行政区域内开发、利用、节约、保护、管理水资源，", some "本市行政区域内", .observe, "《水法》和本办法",
    "《水法》和本办法", [], none⟩
theorem rule_2799126a165f_2 (e : Evidence) :
    review check_2799126a165f_2 e = .unmet ↔ gap check_2799126a165f_2 e :=
  gap_iff check_2799126a165f_2 e
example : tests check_2799126a165f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二条（节选）　在本市行政区域内道路上通行的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法。
遵守执行核对
-/
def check_b63be49b9f98_2 : Rule := ⟨"在本市行政区域内道路上通行的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法",
    "《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》和本办法", [], none⟩
theorem rule_b63be49b9f98_2 (e : Evidence) :
    review check_b63be49b9f98_2 e = .unmet ↔ gap check_b63be49b9f98_2 e :=
  gap_iff check_b63be49b9f98_2 e
example : tests check_b63be49b9f98_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第二条（节选）　凡在本市行政区域内的公共道路和露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。
遵守执行核对
-/
def check_9b2965b41970_2 : Rule := ⟨"凡在本市行政区域内的公共道路和露天公共场所举行集会、游行、示威，", some "本市行政区域内", .observe, "《中华人民共和国集会游行示威法》和本办法",
    "《中华人民共和国集会游行示威法》和本办法", [], none⟩
theorem rule_9b2965b41970_2 (e : Evidence) :
    review check_9b2965b41970_2 e = .unmet ↔ gap check_9b2965b41970_2 e :=
  gap_iff check_9b2965b41970_2 e
example : tests check_9b2965b41970_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十三条（节选）　实行物业管理的建筑，物业服务人应当按照规定和约定承担建筑绿色运行、维护管理责任。
依规办理核对
-/
def check_869b4067cc8c_23 : Rule := ⟨"实行物业管理的建筑，物业服务人", none, .applyRule, "规定和约定",
    "规定和约定", [], some "承担建筑绿色运行、维护管理责任"⟩
theorem rule_869b4067cc8c_23 (e : Evidence) :
    review check_869b4067cc8c_23 e = .unmet ↔ gap check_869b4067cc8c_23 e :=
  gap_iff check_869b4067cc8c_23 e
example : tests check_869b4067cc8c_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四十一条（节选）　涉农区的住房城乡建设或者房屋主管部门以及规划和自然资源、农业农村、市场监管等部门应当按照职责，协同做好农村房屋建筑使用安全风险隐患排查治理工作。
依规办理核对
-/
def check_0358d2cfdd3e_41 : Rule := ⟨"涉农区的住房城乡建设或者房屋主管部门以及规划和自然资源、农业农村、市场监管等部门", none, .applyRule, "职责",
    "职责", [], some "协同做好农村房屋建筑使用安全风险隐患排查治理工作"⟩
theorem rule_0358d2cfdd3e_41 (e : Evidence) :
    review check_0358d2cfdd3e_41 e = .unmet ↔ gap check_0358d2cfdd3e_41 e :=
  gap_iff check_0358d2cfdd3e_41 e
example : tests check_0358d2cfdd3e_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_f169fc7964b5_5 : Rule := ⟨"文明行为促进工作", none, .principle, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_f169fc7964b5_5 (e : Evidence) :
    review check_f169fc7964b5_5 e = .unmet ↔ gap check_f169fc7964b5_5 e :=
  gap_iff check_f169fc7964b5_5 e
example : tests check_f169fc7964b5_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十二条（节选）　交由他人临时照护或者委托他人代为照护未成年人应当符合法律的规定。
符合要求核对
-/
def check_1885527c062b_12 : Rule := ⟨"交由他人临时照护或者委托他人代为照护未成年人", none, .matchRule, "法律的规定",
    "法律的规定", [], none⟩
theorem rule_1885527c062b_12 (e : Evidence) :
    review check_1885527c062b_12 e = .unmet ↔ gap check_1885527c062b_12 e :=
  gap_iff check_1885527c062b_12 e
example : tests check_1885527c062b_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则。
原则适用核对
-/
def check_c07088b7d566_3 : Rule := ⟨"水污染防治", none, .principle, "预防为主、防治结合、综合治理的原则",
    "预防为主、防治结合、综合治理的原则", [], none⟩
theorem rule_c07088b7d566_3 (e : Evidence) :
    review check_c07088b7d566_3 e = .unmet ↔ gap check_c07088b7d566_3 e :=
  gap_iff check_c07088b7d566_3 e
example : tests check_c07088b7d566_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二条（节选）　在本市行政区域内从事测绘活动，应当遵守《中华人民共和国测绘法》和本条例。
遵守执行核对
-/
def check_c48ba73bd3a9_2 : Rule := ⟨"在本市行政区域内从事测绘活动，", some "本市行政区域内", .observe, "《中华人民共和国测绘法》和本条例",
    "《中华人民共和国测绘法》和本条例", [], none⟩
theorem rule_c48ba73bd3a9_2 (e : Evidence) :
    review check_c48ba73bd3a9_2 e = .unmet ↔ gap check_c48ba73bd3a9_2 e :=
  gap_iff check_c48ba73bd3a9_2 e
example : tests check_c48ba73bd3a9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十二条（节选）　新建、改建、扩建农村道路时，村内主干道的路面宽度及管架、栈桥等设施跨越道路的高度，应当符合消防车辆通行要求。
符合要求核对
-/
def check_e9ae54ac125c_22 : Rule := ⟨"新建、改建、扩建农村道路时，村内主干道的路面宽度及管架、栈桥等设施跨越道路的高度，", none, .matchRule, "消防车辆通行要求",
    "消防车辆通行要求", [], none⟩
theorem rule_e9ae54ac125c_22 (e : Evidence) :
    review check_e9ae54ac125c_22 e = .unmet ↔ gap check_e9ae54ac125c_22 e :=
  gap_iff check_e9ae54ac125c_22 e
example : tests check_e9ae54ac125c_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二条（节选）　本市行政区域内的任何单位和个人都必须遵守本条例。
遵守执行核对
-/
def check_9760137ced04_2 : Rule := ⟨"本市行政区域内的任何单位和个人都", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9760137ced04_2 (e : Evidence) :
    review check_9760137ced04_2 e = .unmet ↔ gap check_9760137ced04_2 e :=
  gap_iff check_9760137ced04_2 e
example : tests check_9760137ced04_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二条（节选）　在本市行政区域内从事与轨道交通运营安全有关的活动，应当遵守本条例。
遵守执行核对
-/
def check_74c873796ae2_2 : Rule := ⟨"在本市行政区域内从事与轨道交通运营安全有关的活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_74c873796ae2_2 (e : Evidence) :
    review check_74c873796ae2_2 e = .unmet ↔ gap check_74c873796ae2_2 e :=
  gap_iff check_74c873796ae2_2 e
example : tests check_74c873796ae2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第十二条（节选）　从事道路运输经营的单位和个人，应当依据法律、法规规定的程序和条件取得相应的经营许可。
依规办理核对
-/
def check_80728dd05c7f_12 : Rule := ⟨"从事道路运输经营的单位和个人，", none, .applyRule, "法律、法规",
    "法律、法规", [], some "规定的程序和条件取得相应的经营许可"⟩
theorem rule_80728dd05c7f_12 (e : Evidence) :
    review check_80728dd05c7f_12 e = .unmet ↔ gap check_80728dd05c7f_12 e :=
  gap_iff check_80728dd05c7f_12 e
example : tests check_80728dd05c7f_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十六条（节选）　候车大厅的安全出口、安全标志、标识的设置以及疏散门和疏散通道的宽度应当符合相关标准。
符合要求核对
-/
def check_80728dd05c7f_46 : Rule := ⟨"候车大厅的安全出口、安全标志、标识的设置以及疏散门和疏散通道的宽度", none, .matchRule, "相关标准",
    "相关标准", [], none⟩
theorem rule_80728dd05c7f_46 (e : Evidence) :
    review check_80728dd05c7f_46 e = .unmet ↔ gap check_80728dd05c7f_46 e :=
  gap_iff check_80728dd05c7f_46 e
example : tests check_80728dd05c7f_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
