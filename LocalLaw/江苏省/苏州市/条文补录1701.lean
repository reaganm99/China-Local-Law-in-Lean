import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十一条（节选）　市、姑苏区人民政府应当加强宣传教育，
加强工作
-/
def check_f0485f73fb01_11 : Rule := ⟨"市、姑苏区人民政府", .strengthen, "宣传教育"⟩
theorem rule_f0485f73fb01_11 (e : Evidence) :
    review check_f0485f73fb01_11 e = .missing ↔ gap check_f0485f73fb01_11 e :=
  gap_iff check_f0485f73fb01_11 e
example : tests check_f0485f73fb01_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第八条（节选）　市、县级市（区）人民政府应当加强心理健康领域的咨询服务、诊断治疗、危机干预等人才队伍建设，
加强工作
-/
def check_fc0418839e1d_8 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "心理健康领域的咨询服务、诊断治疗、危机干预等人才队伍建设"⟩
theorem rule_fc0418839e1d_8 (e : Evidence) :
    review check_fc0418839e1d_8 e = .missing ↔ gap check_fc0418839e1d_8 e :=
  gap_iff check_fc0418839e1d_8 e
example : tests check_fc0418839e1d_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市人工智能产业发展和应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对人工智能发展的领导，
加强工作
-/
def check_0bcad175eeac_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对人工智能发展的领导"⟩
theorem rule_0bcad175eeac_4 (e : Evidence) :
    review check_0bcad175eeac_4 e = .missing ↔ gap check_0bcad175eeac_4 e :=
  gap_iff check_0bcad175eeac_4 e
example : tests check_0bcad175eeac_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十三条（节选）　市、县级市（区）人民政府应当加强市场主体服务体系建设。
加强工作
-/
def check_2395f509a9ed_33 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "市场主体服务体系建设"⟩
theorem rule_2395f509a9ed_33 (e : Evidence) :
    review check_2395f509a9ed_33 e = .missing ↔ gap check_2395f509a9ed_33 e :=
  gap_iff check_2395f509a9ed_33 e
example : tests check_2395f509a9ed_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第四十四条（节选）　本市各级人民政府和有关部门应当加强对苏州园林、中国大运河苏州段等世界文化遗产的保护和发掘力度，
加强工作
-/
def check_2395f509a9ed_44 : Rule := ⟨"本市各级人民政府和有关部门", .strengthen, "对苏州园林、中国大运河苏州段等世界文化遗产的保护和发掘力度"⟩
theorem rule_2395f509a9ed_44 (e : Evidence) :
    review check_2395f509a9ed_44 e = .missing ↔ gap check_2395f509a9ed_44 e :=
  gap_iff check_2395f509a9ed_44 e
example : tests check_2395f509a9ed_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对低空经济发展的领导，
加强工作
-/
def check_5960372a926a_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对低空经济发展的领导"⟩
theorem rule_5960372a926a_4 (e : Evidence) :
    review check_5960372a926a_4 e = .missing ↔ gap check_5960372a926a_4 e :=
  gap_iff check_5960372a926a_4 e
example : tests check_5960372a926a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第八条（节选）　市、县级市（区）人民政府及其有关部门应当加强对低空经济发展的宣传引导，
加强工作
-/
def check_5960372a926a_8 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .strengthen, "对低空经济发展的宣传引导"⟩
theorem rule_5960372a926a_8 (e : Evidence) :
    review check_5960372a926a_8 e = .missing ↔ gap check_5960372a926a_8 e :=
  gap_iff check_5960372a926a_8 e
example : tests check_5960372a926a_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强物业管理工作的组织领导，
加强工作
-/
def check_fe2ad679a073_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "物业管理工作的组织领导"⟩
theorem rule_fe2ad679a073_4 (e : Evidence) :
    review check_fe2ad679a073_4 e = .missing ↔ gap check_fe2ad679a073_4 e :=
  gap_iff check_fe2ad679a073_4 e
example : tests check_fe2ad679a073_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七条（节选）　物业服务行业协会应当加强行业自律管理，
加强工作
-/
def check_fe2ad679a073_7 : Rule := ⟨"物业服务行业协会", .strengthen, "行业自律管理"⟩
theorem rule_fe2ad679a073_7 (e : Evidence) :
    review check_fe2ad679a073_7 e = .missing ↔ gap check_fe2ad679a073_7 e :=
  gap_iff check_fe2ad679a073_7 e
example : tests check_fe2ad679a073_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十条（节选）　交通运输、公安等有关部门以及经营者应当加强安全乘车和安全应急知识宣传。
加强工作
-/
def check_b348a4d7de94_40 : Rule := ⟨"交通运输、公安等有关部门以及经营者", .strengthen, "安全乘车和安全应急知识宣传"⟩
theorem rule_b348a4d7de94_40 (e : Evidence) :
    review check_b348a4d7de94_40 e = .missing ↔ gap check_b348a4d7de94_40 e :=
  gap_iff check_b348a4d7de94_40 e
example : tests check_b348a4d7de94_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十三条（节选）　市、县级市（区）交通运输主管部门应当加强对公路养护的监督、检查。
加强工作
-/
def check_730129860432_13 : Rule := ⟨"市、县级市（区）交通运输主管部门", .strengthen, "对公路养护的监督、检查"⟩
theorem rule_730129860432_13 (e : Evidence) :
    review check_730129860432_13 e = .missing ↔ gap check_730129860432_13 e :=
  gap_iff check_730129860432_13 e
example : tests check_730129860432_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第二十八条（节选）　市、县级市人民政府应当加强对吴文化地名保护工作的领导，
加强工作
-/
def check_6990b51241d3_28 : Rule := ⟨"市、县级市人民政府", .strengthen, "对吴文化地名保护工作的领导"⟩
theorem rule_6990b51241d3_28 (e : Evidence) :
    review check_6990b51241d3_28 e = .missing ↔ gap check_6990b51241d3_28 e :=
  gap_iff check_6990b51241d3_28 e
example : tests check_6990b51241d3_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对市容环卫管理工作的领导，
加强工作
-/
def check_de15729894bf_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对市容环卫管理工作的领导"⟩
theorem rule_de15729894bf_4 (e : Evidence) :
    review check_de15729894bf_4 e = .missing ↔ gap check_de15729894bf_4 e :=
  gap_iff check_de15729894bf_4 e
example : tests check_de15729894bf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第四十条（节选）　市、县级市（区）人民政府应当加强智慧城管建设，
加强工作
-/
def check_de15729894bf_40 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "智慧城管建设"⟩
theorem rule_de15729894bf_40 (e : Evidence) :
    review check_de15729894bf_40 e = .missing ↔ gap check_de15729894bf_40 e :=
  gap_iff check_de15729894bf_40 e
example : tests check_de15729894bf_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对城市更新工作的领导，
加强工作
-/
def check_58fa8103b34b_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对城市更新工作的领导"⟩
theorem rule_58fa8103b34b_4 (e : Evidence) :
    review check_58fa8103b34b_4 e = .missing ↔ gap check_58fa8103b34b_4 e :=
  gap_iff check_58fa8103b34b_4 e
example : tests check_58fa8103b34b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十四条（节选）　市、县级市（区）人民政府应当加强对本行政区域内城市更新活动的监督；
加强工作
-/
def check_58fa8103b34b_44 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对本行政区域内城市更新活动的监督"⟩
theorem rule_58fa8103b34b_44 (e : Evidence) :
    review check_58fa8103b34b_44 e = .missing ↔ gap check_58fa8103b34b_44 e :=
  gap_iff check_58fa8103b34b_44 e
example : tests check_58fa8103b34b_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第三十二条（节选）　教育行政部门应当加强对教师的法治教育培训，
加强工作
-/
def check_e1b40d7d1d8a_32 : Rule := ⟨"教育行政部门", .strengthen, "对教师的法治教育培训"⟩
theorem rule_e1b40d7d1d8a_32 (e : Evidence) :
    review check_e1b40d7d1d8a_32 e = .missing ↔ gap check_e1b40d7d1d8a_32 e :=
  gap_iff check_e1b40d7d1d8a_32 e
example : tests check_e1b40d7d1d8a_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第四条（节选）　市、区人民政府应当加强对本行政区域内大运河文化保护传承利用工作的领导，
加强工作
-/
def check_f080900bd144_4 : Rule := ⟨"市、区人民政府", .strengthen, "对本行政区域内大运河文化保护传承利用工作的领导"⟩
theorem rule_f080900bd144_4 (e : Evidence) :
    review check_f080900bd144_4 e = .missing ↔ gap check_f080900bd144_4 e :=
  gap_iff check_f080900bd144_4 e
example : tests check_f080900bd144_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十七条（节选）　市、区人民政府应当加强大运河河道综合整治，
加强工作
-/
def check_f080900bd144_27 : Rule := ⟨"市、区人民政府", .strengthen, "大运河河道综合整治"⟩
theorem rule_f080900bd144_27 (e : Evidence) :
    review check_f080900bd144_27 e = .missing ↔ gap check_f080900bd144_27 e :=
  gap_iff check_f080900bd144_27 e
example : tests check_f080900bd144_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十条（节选）　市、区人民政府及其自然资源和规划、文化广电和旅游（文物）、交通运输等部门应当加强大运河沿线旅游基础设施建设，
加强工作
-/
def check_f080900bd144_30 : Rule := ⟨"市、区人民政府及其自然资源和规划、文化广电和旅游（文物）、交通运输等部门", .strengthen, "大运河沿线旅游基础设施建设"⟩
theorem rule_f080900bd144_30 (e : Evidence) :
    review check_f080900bd144_30 e = .missing ↔ gap check_f080900bd144_30 e :=
  gap_iff check_f080900bd144_30 e
example : tests check_f080900bd144_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十三条（节选）　市、区人民政府及其有关部门应当加强大运河文化保护传承利用宣传工作，
加强工作
-/
def check_f080900bd144_33 : Rule := ⟨"市、区人民政府及其有关部门", .strengthen, "大运河文化保护传承利用宣传工作"⟩
theorem rule_f080900bd144_33 (e : Evidence) :
    review check_f080900bd144_33 e = .missing ↔ gap check_f080900bd144_33 e :=
  gap_iff check_f080900bd144_33 e
example : tests check_f080900bd144_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十九条（节选）　市、吴中区人民政府应当组织文化广电和旅游、农业农村等部门加强乡村旅游精品线路宣传推广，
组织活动
-/
def check_a43f45a88a07_19 : Rule := ⟨"市、吴中区人民政府", .organize, "文化广电和旅游、农业农村等部门加强乡村旅游精品线路宣传推广"⟩
theorem rule_a43f45a88a07_19 (e : Evidence) :
    review check_a43f45a88a07_19 e = .missing ↔ gap check_a43f45a88a07_19 e :=
  gap_iff check_a43f45a88a07_19 e
example : tests check_a43f45a88a07_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十八条（节选）　市、吴中区人力资源和社会保障、教育、农业农村等部门应当加强对太湖生态岛内居民的分类分级培训，
加强工作
-/
def check_a43f45a88a07_28 : Rule := ⟨"市、吴中区人力资源和社会保障、教育、农业农村等部门", .strengthen, "对太湖生态岛内居民的分类分级培训"⟩
theorem rule_a43f45a88a07_28 (e : Evidence) :
    review check_a43f45a88a07_28 e = .missing ↔ gap check_a43f45a88a07_28 e :=
  gap_iff check_a43f45a88a07_28 e
example : tests check_a43f45a88a07_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第二十三条（节选）　医疗卫生机构应当开展女性生理、心理卫生知识的宣传教育。
开展活动
-/
def check_d1d6580b7926_23 : Rule := ⟨"医疗卫生机构", .conduct, "女性生理、心理卫生知识的宣传教育"⟩
theorem rule_d1d6580b7926_23 (e : Evidence) :
    review check_d1d6580b7926_23 e = .missing ↔ gap check_d1d6580b7926_23 e :=
  gap_iff check_d1d6580b7926_23 e
example : tests check_d1d6580b7926_23 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第四十条（节选）　市、县级市（区）人民政府应当加强生产安全事故应急救援预案体系建设和管理工作，
加强工作
-/
def check_a9176b608e05_40 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "生产安全事故应急救援预案体系建设和管理工作"⟩
theorem rule_a9176b608e05_40 (e : Evidence) :
    review check_a9176b608e05_40 e = .missing ↔ gap check_a9176b608e05_40 e :=
  gap_iff check_a9176b608e05_40 e
example : tests check_a9176b608e05_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对客运出租汽车管理工作的领导，
加强工作
-/
def check_b777bb285ffe_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对客运出租汽车管理工作的领导"⟩
theorem rule_b777bb285ffe_4 (e : Evidence) :
    review check_b777bb285ffe_4 e = .missing ↔ gap check_b777bb285ffe_4 e :=
  gap_iff check_b777bb285ffe_4 e
example : tests check_b777bb285ffe_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第二十七条（节选）　人民法院、人民检察院、公安机关以及有关部门应当加强常态化扫黑除恶工作，
加强工作
-/
def check_9dab65973c46_27 : Rule := ⟨"人民法院、人民检察院、公安机关以及有关部门", .strengthen, "常态化扫黑除恶工作"⟩
theorem rule_9dab65973c46_27 (e : Evidence) :
    review check_9dab65973c46_27 e = .missing ↔ gap check_9dab65973c46_27 e :=
  gap_iff check_9dab65973c46_27 e
example : tests check_9dab65973c46_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第二十条（节选）　市、县级市（区）人民政府及其有关部门、慈善组织应当加强慈善文化建设，
加强工作
-/
def check_e5161a844eab_20 : Rule := ⟨"市、县级市（区）人民政府及其有关部门、慈善组织", .strengthen, "慈善文化建设"⟩
theorem rule_e5161a844eab_20 (e : Evidence) :
    review check_e5161a844eab_20 e = .missing ↔ gap check_e5161a844eab_20 e :=
  gap_iff check_e5161a844eab_20 e
example : tests check_e5161a844eab_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第四条（节选）　市和县级市、区人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_841d0bc83b42_4 : Rule := ⟨"市和县级市、区人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_841d0bc83b42_4 (e : Evidence) :
    review check_841d0bc83b42_4 e = .missing ↔ gap check_841d0bc83b42_4 e :=
  gap_iff check_841d0bc83b42_4 e
example : tests check_841d0bc83b42_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第七条（节选）　市和有关县级市、区文化行政主管部门应当组织昆曲资源的普查和相关史料的搜集、整理、研究，
组织活动
-/
def check_32129975602c_7 : Rule := ⟨"市和有关县级市、区文化行政主管部门", .organize, "昆曲资源的普查和相关史料的搜集、整理、研究"⟩
theorem rule_32129975602c_7 (e : Evidence) :
    review check_32129975602c_7 e = .missing ↔ gap check_32129975602c_7 e :=
  gap_iff check_32129975602c_7 e
example : tests check_32129975602c_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对河道管理工作的领导，
加强工作
-/
def check_11feb2690c8f_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对河道管理工作的领导"⟩
theorem rule_11feb2690c8f_4 (e : Evidence) :
    review check_11feb2690c8f_4 e = .missing ↔ gap check_11feb2690c8f_4 e :=
  gap_iff check_11feb2690c8f_4 e
example : tests check_11feb2690c8f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第六条（节选）　吴中区人民政府应当开展洞庭山碧螺春茶种植面积普查并登记造册。
开展活动
-/
def check_00c0b51e63f3_6 : Rule := ⟨"吴中区人民政府", .conduct, "洞庭山碧螺春茶种植面积普查并登记造册"⟩
theorem rule_00c0b51e63f3_6 (e : Evidence) :
    review check_00c0b51e63f3_6 e = .missing ↔ gap check_00c0b51e63f3_6 e :=
  gap_iff check_00c0b51e63f3_6 e
example : tests check_00c0b51e63f3_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第八条（节选）　市、吴中区农业农村主管部门应当加强洞庭山碧螺春茶树种质资源的保护，
加强工作
-/
def check_00c0b51e63f3_8 : Rule := ⟨"市、吴中区农业农村主管部门", .strengthen, "洞庭山碧螺春茶树种质资源的保护"⟩
theorem rule_00c0b51e63f3_8 (e : Evidence) :
    review check_00c0b51e63f3_8 e = .missing ↔ gap check_00c0b51e63f3_8 e :=
  gap_iff check_00c0b51e63f3_8 e
example : tests check_00c0b51e63f3_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第七条（节选）　市、县级市（区）人民政府、有关部门应当加强湿地保护宣传，
加强工作
-/
def check_e1a12cb1528a_7 : Rule := ⟨"市、县级市（区）人民政府、有关部门", .strengthen, "湿地保护宣传"⟩
theorem rule_e1a12cb1528a_7 (e : Evidence) :
    review check_e1a12cb1528a_7 e = .missing ↔ gap check_e1a12cb1528a_7 e :=
  gap_iff check_e1a12cb1528a_7 e
example : tests check_e1a12cb1528a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当加强面源污染管控，
加强工作
-/
def check_e1a12cb1528a_29 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "面源污染管控"⟩
theorem rule_e1a12cb1528a_29 (e : Evidence) :
    review check_e1a12cb1528a_29 e = .missing ↔ gap check_e1a12cb1528a_29 e :=
  gap_iff check_e1a12cb1528a_29 e
example : tests check_e1a12cb1528a_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_e4260a4354b5_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_e4260a4354b5_4 (e : Evidence) :
    review check_e4260a4354b5_4 e = .missing ↔ gap check_e4260a4354b5_4 e :=
  gap_iff check_e4260a4354b5_4 e
example : tests check_e4260a4354b5_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第三条（节选）　市、县级市（区）人民政府应当加强对知识产权保护与促进工作的领导，
加强工作
-/
def check_8b84fdd07b63_3 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对知识产权保护与促进工作的领导"⟩
theorem rule_8b84fdd07b63_3 (e : Evidence) :
    review check_8b84fdd07b63_3 e = .missing ↔ gap check_8b84fdd07b63_3 e :=
  gap_iff check_8b84fdd07b63_3 e
example : tests check_8b84fdd07b63_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第六条（节选）　市、县级市（区）人民政府应当加强长三角一体化知识产权保护与促进工作的联动协作，
加强工作
-/
def check_8b84fdd07b63_6 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "长三角一体化知识产权保护与促进工作的联动协作"⟩
theorem rule_8b84fdd07b63_6 (e : Evidence) :
    review check_8b84fdd07b63_6 e = .missing ↔ gap check_8b84fdd07b63_6 e :=
  gap_iff check_8b84fdd07b63_6 e
example : tests check_8b84fdd07b63_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
原文节选
第二十八条（节选）　市场监管（知识产权）、农业农村、工业和信息化等部门应当加强对地理标志的运用，
加强工作
-/
def check_8b84fdd07b63_28 : Rule := ⟨"市场监管（知识产权）、农业农村、工业和信息化等部门", .strengthen, "对地理标志的运用"⟩
theorem rule_8b84fdd07b63_28 (e : Evidence) :
    review check_8b84fdd07b63_28 e = .missing ↔ gap check_8b84fdd07b63_28 e :=
  gap_iff check_8b84fdd07b63_28 e
example : tests check_8b84fdd07b63_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对本行政区域内科技创新工作的组织和管理，
加强工作
-/
def check_89dce6e46fe9_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对本行政区域内科技创新工作的组织和管理"⟩
theorem rule_89dce6e46fe9_4 (e : Evidence) :
    review check_89dce6e46fe9_4 e = .missing ↔ gap check_89dce6e46fe9_4 e :=
  gap_iff check_89dce6e46fe9_4 e
example : tests check_89dce6e46fe9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强科技创新投入体系与机制建设，
加强工作
-/
def check_89dce6e46fe9_5 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "科技创新投入体系与机制建设"⟩
theorem rule_89dce6e46fe9_5 (e : Evidence) :
    review check_89dce6e46fe9_5 e = .missing ↔ gap check_89dce6e46fe9_5 e :=
  gap_iff check_89dce6e46fe9_5 e
example : tests check_89dce6e46fe9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十五条（节选）　市、县级市（区）人民政府应当加强产业创新集群生态系统建设，
加强工作
-/
def check_89dce6e46fe9_55 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "产业创新集群生态系统建设"⟩
theorem rule_89dce6e46fe9_55 (e : Evidence) :
    review check_89dce6e46fe9_55 e = .missing ↔ gap check_89dce6e46fe9_55 e :=
  gap_iff check_89dce6e46fe9_55 e
example : tests check_89dce6e46fe9_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对终身学习促进工作的领导，
加强工作
-/
def check_20e22f94e454_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对终身学习促进工作的领导"⟩
theorem rule_20e22f94e454_4 (e : Evidence) :
    review check_20e22f94e454_4 e = .missing ↔ gap check_20e22f94e454_4 e :=
  gap_iff check_20e22f94e454_4 e
example : tests check_20e22f94e454_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第十九条（节选）　市、县级市（区）人民政府应当加强终身学习专职师资队伍建设，
加强工作
-/
def check_20e22f94e454_19 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "终身学习专职师资队伍建设"⟩
theorem rule_20e22f94e454_19 (e : Evidence) :
    review check_20e22f94e454_19 e = .missing ↔ gap check_20e22f94e454_19 e :=
  gap_iff check_20e22f94e454_19 e
example : tests check_20e22f94e454_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对节约用水工作的领导，
加强工作
-/
def check_768ada05973f_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对节约用水工作的领导"⟩
theorem rule_768ada05973f_4 (e : Evidence) :
    review check_768ada05973f_4 e = .missing ↔ gap check_768ada05973f_4 e :=
  gap_iff check_768ada05973f_4 e
example : tests check_768ada05973f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第十一条（节选）　道路运输管理机构应当组织对客货运输、运输辅助业经营者的服务质量考核和从业人员的经营行为记分考核。
组织活动
-/
def check_03489d847355_11 : Rule := ⟨"道路运输管理机构", .organize, "对客货运输、运输辅助业经营者的服务质量考核和从业人员的经营行为记分考核"⟩
theorem rule_03489d847355_11 (e : Evidence) :
    review check_03489d847355_11 e = .missing ↔ gap check_03489d847355_11 e :=
  gap_iff check_03489d847355_11 e
example : tests check_03489d847355_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第三条（节选）　市、沿江各县级市人民政府应当加强对本行政区域内防洪工程管理的领导，
加强工作
-/
def check_0f3546ea7ea9_3 : Rule := ⟨"市、沿江各县级市人民政府", .strengthen, "对本行政区域内防洪工程管理的领导"⟩
theorem rule_0f3546ea7ea9_3 (e : Evidence) :
    review check_0f3546ea7ea9_3 e = .missing ↔ gap check_0f3546ea7ea9_3 e :=
  gap_iff check_0f3546ea7ea9_3 e
example : tests check_0f3546ea7ea9_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十六条（节选）　文化主管部门和有关部门应当加强监督管理。
加强工作
-/
def check_188240b1d970_16 : Rule := ⟨"文化主管部门和有关部门", .strengthen, "监督管理"⟩
theorem rule_188240b1d970_16 (e : Evidence) :
    review check_188240b1d970_16 e = .missing ↔ gap check_188240b1d970_16 e :=
  gap_iff check_188240b1d970_16 e
example : tests check_188240b1d970_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
