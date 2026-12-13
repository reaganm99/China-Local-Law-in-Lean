import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南昌市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a44afd4e361d3
原文节选
第三条（节选）　本规定所称规范性文件，是指市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会及其常务委员会等国家机关、法律法规授权的组织（以下统称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用的文件。
本法规术语与完整定义的双向比对
-/
def check_9c1d506c6f19_3 : Rule :=
  ⟨"规范性文件", "市人民政府及其有关部门、市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会及其常务委员会等国家机关、法律法规授权的组织（以下统称制定机关）制定的涉及公民、法人和其他组织的权利与义务，具有普遍约束力，在一定时期内可以反复适用的文件"⟩
theorem rule_9c1d506c6f19_3 (e : Review) :
    assess check_9c1d506c6f19_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9c1d506c6f19_3.term = .yes ∧
      ((e.description check_9c1d506c6f19_3.meaning = .yes ∧ e.usage check_9c1d506c6f19_3.term = .no) ∨
       (e.description check_9c1d506c6f19_3.meaning = .no ∧ e.usage check_9c1d506c6f19_3.term = .yes)) :=
  conflict_iff check_9c1d506c6f19_3 e
example : tests check_9c1d506c6f19_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二条（节选）　本条例所称优化投资环境，是指行政机关、司法机关依法行政、公正司法，为投资者和企业提供公开透明、便捷高效、公正廉洁的服务，维护统一开放、公平竞争、诚实守信的投资环境。
本法规术语与完整定义的双向比对
-/
def check_f9422a839238_2 : Rule :=
  ⟨"优化投资环境", "行政机关、司法机关依法行政、公正司法，为投资者和企业提供公开透明、便捷高效、公正廉洁的服务，维护统一开放、公平竞争、诚实守信的投资环境"⟩
theorem rule_f9422a839238_2 (e : Review) :
    assess check_f9422a839238_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9422a839238_2.term = .yes ∧
      ((e.description check_f9422a839238_2.meaning = .yes ∧ e.usage check_f9422a839238_2.term = .no) ∨
       (e.description check_f9422a839238_2.meaning = .no ∧ e.usage check_f9422a839238_2.term = .yes)) :=
  conflict_iff check_f9422a839238_2 e
example : tests check_f9422a839238_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第二条（节选）　本条例所称地方性法规，是指市人民代表大会及其常务委员会制定，经省人民代表大会常务委员会批准，在本市行政区域内具有法律效力的规范性文件。
本法规术语与完整定义的双向比对
-/
def check_3147a4f1ca12_2 : Rule :=
  ⟨"地方性法规", "市人民代表大会及其常务委员会制定，经省人民代表大会常务委员会批准，在本市行政区域内具有法律效力的规范性文件"⟩
theorem rule_3147a4f1ca12_2 (e : Review) :
    assess check_3147a4f1ca12_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3147a4f1ca12_2.term = .yes ∧
      ((e.description check_3147a4f1ca12_2.meaning = .yes ∧ e.usage check_3147a4f1ca12_2.term = .no) ∨
       (e.description check_3147a4f1ca12_2.meaning = .no ∧ e.usage check_3147a4f1ca12_2.term = .yes)) :=
  conflict_iff check_3147a4f1ca12_2 e
example : tests check_3147a4f1ca12_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二条（节选）　本条例所称公共汽车电车，是指按照规定的编码线路、站点和时间营运，供公众乘坐的客运车辆。
本法规术语与完整定义的双向比对
-/
def check_abe2e8cb0423_2 : Rule :=
  ⟨"公共汽车电车", "按照规定的编码线路、站点和时间营运，供公众乘坐的客运车辆"⟩
theorem rule_abe2e8cb0423_2 (e : Review) :
    assess check_abe2e8cb0423_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_abe2e8cb0423_2.term = .yes ∧
      ((e.description check_abe2e8cb0423_2.meaning = .yes ∧ e.usage check_abe2e8cb0423_2.term = .no) ∨
       (e.description check_abe2e8cb0423_2.meaning = .no ∧ e.usage check_abe2e8cb0423_2.term = .yes)) :=
  conflict_iff check_abe2e8cb0423_2 e
example : tests check_abe2e8cb0423_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二条（节选）　本条例所称出租汽车是指提供客运服务或者车辆租赁服务的客运车辆。
本法规术语与完整定义的双向比对
-/
def check_0f9b0e745a36_2 : Rule :=
  ⟨"出租汽车", "提供客运服务或者车辆租赁服务的客运车辆"⟩
theorem rule_0f9b0e745a36_2 (e : Review) :
    assess check_0f9b0e745a36_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f9b0e745a36_2.term = .yes ∧
      ((e.description check_0f9b0e745a36_2.meaning = .yes ∧ e.usage check_0f9b0e745a36_2.term = .no) ∨
       (e.description check_0f9b0e745a36_2.meaning = .no ∧ e.usage check_0f9b0e745a36_2.term = .yes)) :=
  conflict_iff check_0f9b0e745a36_2 e
example : tests check_0f9b0e745a36_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第三条（节选）　本条例所称建筑垃圾，是指新建、改建、扩建、拆除各类建筑物、构筑物、管网、道路以及装饰装修房屋产生的渣土、废旧混凝土、废沥青和其他废弃物。
本法规术语与完整定义的双向比对
-/
def check_d6e0ab594e11_3 : Rule :=
  ⟨"建筑垃圾", "新建、改建、扩建、拆除各类建筑物、构筑物、管网、道路以及装饰装修房屋产生的渣土、废旧混凝土、废沥青和其他废弃物"⟩
theorem rule_d6e0ab594e11_3 (e : Review) :
    assess check_d6e0ab594e11_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d6e0ab594e11_3.term = .yes ∧
      ((e.description check_d6e0ab594e11_3.meaning = .yes ∧ e.usage check_d6e0ab594e11_3.term = .no) ∨
       (e.description check_d6e0ab594e11_3.meaning = .no ∧ e.usage check_d6e0ab594e11_3.term = .yes)) :=
  conflict_iff check_d6e0ab594e11_3 e
example : tests check_d6e0ab594e11_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二条（节选）　本条例所称城市水土保持，是指对自然因素和城市建设、生产中等人为活动造成城市规划区内水土流失所采取的预防和治理措施。
本法规术语与完整定义的双向比对
-/
def check_57e9a59c4355_2 : Rule :=
  ⟨"城市水土保持", "对自然因素和城市建设、生产中等人为活动造成城市规划区内水土流失所采取的预防和治理措施"⟩
theorem rule_57e9a59c4355_2 (e : Review) :
    assess check_57e9a59c4355_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_57e9a59c4355_2.term = .yes ∧
      ((e.description check_57e9a59c4355_2.meaning = .yes ∧ e.usage check_57e9a59c4355_2.term = .no) ∨
       (e.description check_57e9a59c4355_2.meaning = .no ∧ e.usage check_57e9a59c4355_2.term = .yes)) :=
  conflict_iff check_57e9a59c4355_2 e
example : tests check_57e9a59c4355_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二条（节选）　本条例所称森林公园，是指森林景观优美，自然景观集中，具有一定规模，可供游览、休息或者进行科学、文化、教育活动的场所。
本法规术语与完整定义的双向比对
-/
def check_edc15a268f3c_2 : Rule :=
  ⟨"森林公园", "森林景观优美，自然景观集中，具有一定规模，可供游览、休息或者进行科学、文化、教育活动的场所"⟩
theorem rule_edc15a268f3c_2 (e : Review) :
    assess check_edc15a268f3c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_edc15a268f3c_2.term = .yes ∧
      ((e.description check_edc15a268f3c_2.meaning = .yes ∧ e.usage check_edc15a268f3c_2.term = .no) ∨
       (e.description check_edc15a268f3c_2.meaning = .no ∧ e.usage check_edc15a268f3c_2.term = .yes)) :=
  conflict_iff check_edc15a268f3c_2 e
example : tests check_edc15a268f3c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第二十六条（节选）　本条例所称吴淞高程系，是指国家测绘局在上海吴淞口所设置的基准点为±0.000的高程系统。
本法规术语与完整定义的双向比对
-/
def check_69694ad9599f_26 : Rule :=
  ⟨"吴淞高程系", "国家测绘局在上海吴淞口所设置的基准点为±0.000的高程系统"⟩
theorem rule_69694ad9599f_26 (e : Review) :
    assess check_69694ad9599f_26 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_69694ad9599f_26.term = .yes ∧
      ((e.description check_69694ad9599f_26.meaning = .yes ∧ e.usage check_69694ad9599f_26.term = .no) ∨
       (e.description check_69694ad9599f_26.meaning = .no ∧ e.usage check_69694ad9599f_26.term = .yes)) :=
  conflict_iff check_69694ad9599f_26 e
example : tests check_69694ad9599f_26 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第二条（节选）　本条例所称高新区，是指以发展高新技术产业为目的，经国务院科技主管部门批准，由南昌市人民政府在本行政区域内设立的开发区。
本法规术语与完整定义的双向比对
-/
def check_047e107cf487_2 : Rule :=
  ⟨"高新区", "以发展高新技术产业为目的，经国务院科技主管部门批准，由南昌市人民政府在本行政区域内设立的开发区"⟩
theorem rule_047e107cf487_2 (e : Review) :
    assess check_047e107cf487_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_047e107cf487_2.term = .yes ∧
      ((e.description check_047e107cf487_2.meaning = .yes ∧ e.usage check_047e107cf487_2.term = .no) ∨
       (e.description check_047e107cf487_2.meaning = .no ∧ e.usage check_047e107cf487_2.term = .yes)) :=
  conflict_iff check_047e107cf487_2 e
example : tests check_047e107cf487_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
