import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第三十三条（节选）　受委托银行应当按照委托合同的约定，定期向管理中心提供有关的业务资料。
遵照依据核对
-/
def check_6ea5e7686920_33 : Rule := ⟨"受委托银行", .source, "按照", "委托合同的约定", "定期向管理中心提供有关的业务资料"⟩
theorem rule_6ea5e7686920_33 (e : Evidence) :
    review check_6ea5e7686920_33 e = .met ↔ fulfilled check_6ea5e7686920_33 e :=
  met_iff check_6ea5e7686920_33 e
example : tests check_6ea5e7686920_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十七条（节选）　市和区、县（市）人民政府应当按照国家有关规定，对公共体育设施在用水、用气、用电、用热等方面给予政策优惠。
遵照依据核对
-/
def check_e2642e249346_17 : Rule := ⟨"市和区、县（市）人民政府", .source, "按照", "国家有关规定", "对公共体育设施在用水、用气、用电、用热等方面给予政策优惠"⟩
theorem rule_e2642e249346_17 (e : Evidence) :
    review check_e2642e249346_17 e = .met ↔ fulfilled check_e2642e249346_17 e :=
  met_iff check_e2642e249346_17 e
example : tests check_e2642e249346_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市农田水利设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128208871622b
原文节选
第十二条（节选）　灌区农田水利设施实行灌区管理单位管理与受益农村集体经济组织、农民用水合作组织、农民等管理相结合的方式，具体管理办法应当按照国家有关规定执行。
遵照依据核对
-/
def check_3bf5821a4a0a_12 : Rule := ⟨"灌区农田水利设施实行灌区管理单位管理与受益农村集体经济组织、农民用水合作组织、农民等管理相结合的方式，具体管理办法", .source, "按照", "国家有关规定", "执行"⟩
theorem rule_3bf5821a4a0a_12 (e : Evidence) :
    review check_3bf5821a4a0a_12 e = .met ↔ fulfilled check_3bf5821a4a0a_12 e :=
  met_iff check_3bf5821a4a0a_12 e
example : tests check_3bf5821a4a0a_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十四条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_cbc36c1f145c_14 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_cbc36c1f145c_14 (e : Evidence) :
    review check_cbc36c1f145c_14 e = .met ↔ fulfilled check_cbc36c1f145c_14 e :=
  met_iff check_cbc36c1f145c_14 e
example : tests check_cbc36c1f145c_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第八条（节选）　在文物保护单位的建设控制地带内新建、改建、扩建建筑物和其他设施，其风格、高度、体量、色调应当与文物保护单位相协调，
协调关系核对
-/
def check_37542dca459f_8 : Rule := ⟨"在文物保护单位的建设控制地带内新建、改建、扩建建筑物和其他设施，其风格、高度、体量、色调", .relation, "与", "文物保护单位", "相协调"⟩
theorem rule_37542dca459f_8 (e : Evidence) :
    review check_37542dca459f_8 e = .met ↔ fulfilled check_37542dca459f_8 e :=
  met_iff check_37542dca459f_8 e
example : tests check_37542dca459f_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第三条（节选）　发展和改革、城建、交通、环保、工商、城市管理行政执法等有关部门，应当按照各自职责依法做好城乡规划管理相关工作。
遵照依据核对
-/
def check_3b41a35a9a30_3 : Rule := ⟨"发展和改革、城建、交通、环保、工商、城市管理行政执法等有关部门，", .source, "按照", "各自职责依法做好城乡规划", "管理相关工作"⟩
theorem rule_3b41a35a9a30_3 (e : Evidence) :
    review check_3b41a35a9a30_3 e = .met ↔ fulfilled check_3b41a35a9a30_3 e :=
  met_iff check_3b41a35a9a30_3 e
example : tests check_3b41a35a9a30_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第五条（节选）　公共汽车客运是公益性事业，其发展应当与本市经济发展、城乡规划、环境保护和人民群众出行需求相适应。
适应关系核对
-/
def check_d2495461dbe2_5 : Rule := ⟨"公共汽车客运是公益性事业，其发展", .relation, "与", "本市经济发展、城乡规划、环境保护和人民群众出行需求", "相适应"⟩
theorem rule_d2495461dbe2_5 (e : Evidence) :
    review check_d2495461dbe2_5 e = .met ↔ fulfilled check_d2495461dbe2_5 e :=
  met_iff check_d2495461dbe2_5 e
example : tests check_d2495461dbe2_5 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第二十条（节选）　公共汽车客运线路的设置、调整应当根据公共汽车客运发展规划和城市发展需要及道路交通情况进行，
遵照依据核对
-/
def check_d2495461dbe2_20 : Rule := ⟨"公共汽车客运线路的设置、调整", .source, "根据", "公共汽车客运发展规划和城市发展需要及道路交通情况", "进行"⟩
theorem rule_d2495461dbe2_20 (e : Evidence) :
    review check_d2495461dbe2_20 e = .met ↔ fulfilled check_d2495461dbe2_20 e :=
  met_iff check_d2495461dbe2_20 e
example : tests check_d2495461dbe2_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282091f96234
原文节选
第三十四条（节选）　公共汽车客运车辆报废年限应当按照国家相关规定执行。
遵照依据核对
-/
def check_d2495461dbe2_34 : Rule := ⟨"公共汽车客运车辆报废年限", .source, "按照", "国家相关规定", "执行"⟩
theorem rule_d2495461dbe2_34 (e : Evidence) :
    review check_d2495461dbe2_34 e = .met ↔ fulfilled check_d2495461dbe2_34 e :=
  met_iff check_d2495461dbe2_34 e
example : tests check_d2495461dbe2_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十六条（节选）　城市地下空间建设项目的施工应当采取有效措施，符合城市地下空间对环境保护、防范和减少干扰正常的交通和生活秩序的要求，
明示途径核对
-/
def check_bb6f50f8b131_26 : Rule := ⟨"城市地下空间建设项目的施工", .means, "采取", "有效措施", "符合城市地下空间对环境保护、防范和减少干扰正常的交通和生活秩序的要求"⟩
theorem rule_bb6f50f8b131_26 (e : Evidence) :
    review check_bb6f50f8b131_26 e = .met ↔ fulfilled check_bb6f50f8b131_26 e :=
  met_iff check_bb6f50f8b131_26 e
example : tests check_bb6f50f8b131_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十八条（节选）　专业清扫保洁单位，应当按照作业规范，定时清扫，
遵照依据核对
-/
def check_2f130a0cf90e_28 : Rule := ⟨"专业清扫保洁单位，", .source, "按照", "作业规范", "定时清扫"⟩
theorem rule_2f130a0cf90e_28 (e : Evidence) :
    review check_2f130a0cf90e_28 e = .met ↔ fulfilled check_2f130a0cf90e_28 e :=
  met_iff check_2f130a0cf90e_28 e
example : tests check_2f130a0cf90e_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第十四条（节选）　建设项目应当按照规划安排附属绿地。
遵照依据核对
-/
def check_a1efe5e31b9a_14 : Rule := ⟨"建设项目", .source, "按照", "规划", "安排附属绿地"⟩
theorem rule_a1efe5e31b9a_14 (e : Evidence) :
    review check_a1efe5e31b9a_14 e = .met ↔ fulfilled check_a1efe5e31b9a_14 e :=
  met_iff check_a1efe5e31b9a_14 e
example : tests check_a1efe5e31b9a_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第九条（节选）　城市供水、排水、燃气、热力、供电、通信、消防等依附于城市道路的各种管线、杆线等设施的建设计划，应当与城市道路发展规划和年度建设计划相协调，
协调关系核对
-/
def check_986a460e49dd_9 : Rule := ⟨"城市供水、排水、燃气、热力、供电、通信、消防等依附于城市道路的各种管线、杆线等设施的建设计划，", .relation, "与", "城市道路发展规划和年度建设计划", "相协调"⟩
theorem rule_986a460e49dd_9 (e : Evidence) :
    review check_986a460e49dd_9 e = .met ↔ fulfilled check_986a460e49dd_9 e :=
  met_iff check_986a460e49dd_9 e
example : tests check_986a460e49dd_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第二十条（节选）　建设单位应当按照国家有关规定与施工单位约定建筑工人实名制管理的相关内容，督促施工单位落实建筑工人实名制管理的各项措施。
遵照依据核对
-/
def check_8c80b917b285_20 : Rule := ⟨"建设单位", .source, "按照", "国家有关规定与施工单位约定建筑工人实名制管理的相关内容", "督促施工单位落实建筑工人实名制管理的各项措施"⟩
theorem rule_8c80b917b285_20 (e : Evidence) :
    review check_8c80b917b285_20 e = .met ↔ fulfilled check_8c80b917b285_20 e :=
  met_iff check_8c80b917b285_20 e
example : tests check_8c80b917b285_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十条（节选）　市和区、县（市）建设主管部门应当根据信用评价结果优化监督管理方式，对不同类型信用的建筑市场主体实施分类监督管理。
遵照依据核对
-/
def check_8c80b917b285_30 : Rule := ⟨"市和区、县（市）建设主管部门", .source, "根据", "信用评价结果优化监督管理方式", "对不同类型信用的建筑市场主体实施分类监督管理"⟩
theorem rule_8c80b917b285_30 (e : Evidence) :
    review check_8c80b917b285_30 e = .met ↔ fulfilled check_8c80b917b285_30 e :=
  met_iff check_8c80b917b285_30 e
example : tests check_8c80b917b285_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa572ddde7089
原文节选
第二十一条（节选）　市和区、县（市）发展改革、工业和信息化等有关主管部门应当结合本地实际，培育智能终端制造、智能传感器、集成电路等产业链，
结合情形核对
-/
def check_290cf068bc0e_21 : Rule := ⟨"市和区、县（市）发展改革、工业和信息化等有关主管部门", .circumstance, "结合", "本地实际", "培育智能终端制造、智能传感器、集成电路等产业链"⟩
theorem rule_290cf068bc0e_21 (e : Evidence) :
    review check_290cf068bc0e_21 e = .met ↔ fulfilled check_290cf068bc0e_21 e :=
  met_iff check_290cf068bc0e_21 e
example : tests check_290cf068bc0e_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第十六条（节选）　监理单位应当按照民用建筑节能技术标准、施工图设计文件，对建设工程实施监理，
遵照依据核对
-/
def check_55810b30d087_16 : Rule := ⟨"监理单位", .source, "按照", "民用建筑节能技术标准、施工图设计文件", "对建设工程实施监理"⟩
theorem rule_55810b30d087_16 (e : Evidence) :
    review check_55810b30d087_16 e = .met ↔ fulfilled check_55810b30d087_16 e :=
  met_iff check_55810b30d087_16 e
example : tests check_55810b30d087_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第十八条（节选）　市和区、县（市）人民政府、有关部门应当结合本行政区域内气象灾害种类和特点，有重点地对气象灾害隐患进行排查，
结合情形核对
-/
def check_2fdd046dfc54_18 : Rule := ⟨"市和区、县（市）人民政府、有关部门", .circumstance, "结合", "本行政区域内气象灾害种类和特点", "有重点地对气象灾害隐患进行排查"⟩
theorem rule_2fdd046dfc54_18 (e : Evidence) :
    review check_2fdd046dfc54_18 e = .met ↔ fulfilled check_2fdd046dfc54_18 e :=
  met_iff check_2fdd046dfc54_18 e
example : tests check_2fdd046dfc54_18 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当根据气象灾害防御的需要，运用人工智能、大数据、数值预报等技术，
遵照依据核对
-/
def check_2fdd046dfc54_27 : Rule := ⟨"市和区、县（市）人民政府", .source, "根据", "气象灾害防御的需要", "运用人工智能、大数据、数值预报等技术"⟩
theorem rule_2fdd046dfc54_27 (e : Evidence) :
    review check_2fdd046dfc54_27 e = .met ↔ fulfilled check_2fdd046dfc54_27 e :=
  met_iff check_2fdd046dfc54_27 e
example : tests check_2fdd046dfc54_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十一条（节选）　市和区、县（市）有关主管部门编制的道路、绿化、水系、排水防涝等专项规划，应当与海绵城市专项规划相衔接。
衔接关系核对
-/
def check_a94f6905ce35_11 : Rule := ⟨"市和区、县（市）有关主管部门编制的道路、绿化、水系、排水防涝等专项规划，", .relation, "与", "海绵城市专项规划", "相衔接"⟩
theorem rule_a94f6905ce35_11 (e : Evidence) :
    review check_a94f6905ce35_11 e = .met ↔ fulfilled check_a94f6905ce35_11 e :=
  met_iff check_a94f6905ce35_11 e
example : tests check_a94f6905ce35_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第十条（节选）　编制湿地保护规划应当与流域综合规划、防洪规划等规划相衔接。
衔接关系核对
-/
def check_72b2a6ac4a80_10 : Rule := ⟨"编制湿地保护规划", .relation, "与", "流域综合规划、防洪规划等规划", "相衔接"⟩
theorem rule_72b2a6ac4a80_10 (e : Evidence) :
    review check_72b2a6ac4a80_10 e = .met ↔ fulfilled check_72b2a6ac4a80_10 e :=
  met_iff check_72b2a6ac4a80_10 e
example : tests check_72b2a6ac4a80_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十四条（节选）　市和区、县（市）人民政府应当采取措施，鼓励生产以及销售企业回收废旧有害物品，
明示途径核对
-/
def check_06c0477e609c_14 : Rule := ⟨"市和区、县（市）人民政府", .means, "采取", "措施", "鼓励生产以及销售企业回收废旧有害物品"⟩
theorem rule_06c0477e609c_14 (e : Evidence) :
    review check_06c0477e609c_14 e = .met ↔ fulfilled check_06c0477e609c_14 e :=
  met_iff check_06c0477e609c_14 e
example : tests check_06c0477e609c_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十二条（节选）　市和区、县（市）安全生产监督管理部门应当按照国家职业卫生标准要求，对用人单位作业场所职业病危害程度实施监督性抽查检测。
遵照依据核对
-/
def check_2510e7210ace_32 : Rule := ⟨"市和区、县（市）安全生产监督管理部门", .source, "按照", "国家职业卫生标准要求", "对用人单位作业场所职业病危害程度实施监督性抽查检测"⟩
theorem rule_2510e7210ace_32 (e : Evidence) :
    review check_2510e7210ace_32 e = .met ↔ fulfilled check_2510e7210ace_32 e :=
  met_iff check_2510e7210ace_32 e
example : tests check_2510e7210ace_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第七条（节选）　建设单位应当按照控制性详细规划建设邮政普遍服务营业场所。
遵照依据核对
-/
def check_b4208d65eeef_7 : Rule := ⟨"建设单位", .source, "按照", "控制性详细规划", "建设邮政普遍服务营业场所"⟩
theorem rule_b4208d65eeef_7 (e : Evidence) :
    review check_b4208d65eeef_7 e = .met ↔ fulfilled check_b4208d65eeef_7 e :=
  met_iff check_b4208d65eeef_7 e
example : tests check_b4208d65eeef_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
