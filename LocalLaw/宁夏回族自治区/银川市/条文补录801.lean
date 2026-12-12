import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第三条（节选）　市、县（区、市）教育主管部门负责对所属中小学校、幼儿园用地的保护进行监督管理。
直接负责事项
-/
def check_913ff38b5243_3 : Rule := ⟨.direct, "市、县（区、市）教育主管部门", "对所属中小学校、幼儿园用地的保护进行监督管理"⟩
theorem rule_913ff38b5243_3 (x : Record) :
    assess check_913ff38b5243_3 x = .missing ↔
      x.inScope check_913ff38b5243_3.office check_913ff38b5243_3.matter = .yes ∧
      allocation check_913ff38b5243_3 x = .yes ∧ x.performed check_913ff38b5243_3.office check_913ff38b5243_3.matter = .no :=
  missing_iff _ _
example : tests check_913ff38b5243_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第五条（节选）　卫生、公安及安全生产监督管理等部门应当按照各自的职责，做好事故的防范和处理工作。
职责分工事项
-/
def check_77ce52110c66_5 : Rule := ⟨.allocated, "卫生、公安及安全生产监督管理等部门", "做好事故的防范和处理工作"⟩
theorem rule_77ce52110c66_5 (x : Record) :
    assess check_77ce52110c66_5 x = .missing ↔
      x.inScope check_77ce52110c66_5.office check_77ce52110c66_5.matter = .yes ∧
      allocation check_77ce52110c66_5 x = .yes ∧ x.performed check_77ce52110c66_5.office check_77ce52110c66_5.matter = .no :=
  missing_iff _ _
example : tests check_77ce52110c66_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文节选
第七条（节选）　市、县（市）人民防空主管部门负责本辖区内防空警报、通信的建设和管理。
直接负责事项
-/
def check_fd5faff8e381_7 : Rule := ⟨.direct, "市、县（市）人民防空主管部门", "本辖区内防空警报、通信的建设和管理"⟩
theorem rule_fd5faff8e381_7 (x : Record) :
    assess check_fd5faff8e381_7 x = .missing ↔
      x.inScope check_fd5faff8e381_7.office check_fd5faff8e381_7.matter = .yes ∧
      allocation check_fd5faff8e381_7 x = .yes ∧ x.performed check_fd5faff8e381_7.office check_fd5faff8e381_7.matter = .no :=
  missing_iff _ _
example : tests check_fd5faff8e381_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第四条（节选）　市、县（市）区城市管理主管部门负责本行政区域内非机动车停放和非机动车停车区（点）的管理工作。
直接负责事项
-/
def check_ed070bb04c60_4 : Rule := ⟨.direct, "市、县（市）区城市管理主管部门", "本行政区域内非机动车停放和非机动车停车区（点）的管理工作"⟩
theorem rule_ed070bb04c60_4 (x : Record) :
    assess check_ed070bb04c60_4 x = .missing ↔
      x.inScope check_ed070bb04c60_4.office check_ed070bb04c60_4.matter = .yes ∧
      allocation check_ed070bb04c60_4 x = .yes ∧ x.performed check_ed070bb04c60_4.office check_ed070bb04c60_4.matter = .no :=
  missing_iff _ _
example : tests check_ed070bb04c60_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第五条（节选）　自然资源、园林主管部门按照各自的职责，做好义务植树的实施工作。
职责分工事项
-/
def check_dee6175aa738_5 : Rule := ⟨.allocated, "自然资源、园林主管部门", "做好义务植树的实施工作"⟩
theorem rule_dee6175aa738_5 (x : Record) :
    assess check_dee6175aa738_5 x = .missing ↔
      x.inScope check_dee6175aa738_5.office check_dee6175aa738_5.matter = .yes ∧
      allocation check_dee6175aa738_5 x = .yes ∧ x.performed check_dee6175aa738_5.office check_dee6175aa738_5.matter = .no :=
  missing_iff _ _
example : tests check_dee6175aa738_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第三条（节选）　永宁县、贺兰县、灵武市人民政府负责本辖区内的城镇、工业园区、农村公共消火栓的建设、维护和管理。
直接负责事项
-/
def check_4396f13557cf_3 : Rule := ⟨.direct, "永宁县、贺兰县、灵武市人民政府", "本辖区内的城镇、工业园区、农村公共消火栓的建设、维护和管理"⟩
theorem rule_4396f13557cf_3 (x : Record) :
    assess check_4396f13557cf_3 x = .missing ↔
      x.inScope check_4396f13557cf_3.office check_4396f13557cf_3.matter = .yes ∧
      allocation check_4396f13557cf_3 x = .yes ∧ x.performed check_4396f13557cf_3.office check_4396f13557cf_3.matter = .no :=
  missing_iff _ _
example : tests check_4396f13557cf_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第三条（节选）　公园管理机构负责公园日常管理工作。
直接负责事项
-/
def check_136b1c01fea5_3 : Rule := ⟨.direct, "公园管理机构", "公园日常管理工作"⟩
theorem rule_136b1c01fea5_3 (x : Record) :
    assess check_136b1c01fea5_3 x = .missing ↔
      x.inScope check_136b1c01fea5_3.office check_136b1c01fea5_3.matter = .yes ∧
      allocation check_136b1c01fea5_3 x = .yes ∧ x.performed check_136b1c01fea5_3.office check_136b1c01fea5_3.matter = .no :=
  missing_iff _ _
example : tests check_136b1c01fea5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第五条（节选）　人力资源和社会保障主管部门所属的监察机构负责劳动保障监察的具体工作。
直接负责事项
-/
def check_c4e0bfa237bb_5 : Rule := ⟨.direct, "人力资源和社会保障主管部门所属的监察机构", "劳动保障监察的具体工作"⟩
theorem rule_c4e0bfa237bb_5 (x : Record) :
    assess check_c4e0bfa237bb_5 x = .missing ↔
      x.inScope check_c4e0bfa237bb_5.office check_c4e0bfa237bb_5.matter = .yes ∧
      allocation check_c4e0bfa237bb_5 x = .yes ∧ x.performed check_c4e0bfa237bb_5.office check_c4e0bfa237bb_5.matter = .no :=
  missing_iff _ _
example : tests check_c4e0bfa237bb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第五条（节选）　自然资源主管部门负责历史文化名城、历史文化街区和历史建筑保护的有关规划管理工作。
直接负责事项
-/
def check_c0619fd4103b_5 : Rule := ⟨.direct, "自然资源主管部门", "历史文化名城、历史文化街区和历史建筑保护的有关规划管理工作"⟩
theorem rule_c0619fd4103b_5 (x : Record) :
    assess check_c0619fd4103b_5 x = .missing ↔
      x.inScope check_c0619fd4103b_5.office check_c0619fd4103b_5.matter = .yes ∧
      allocation check_c0619fd4103b_5 x = .yes ∧ x.performed check_c0619fd4103b_5.office check_c0619fd4103b_5.matter = .no :=
  missing_iff _ _
example : tests check_c0619fd4103b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第三条（节选）　规划主管部门负责本辖区地下管线的规划管理工作。
直接负责事项
-/
def check_42b2fb308f78_3 : Rule := ⟨.direct, "规划主管部门", "本辖区地下管线的规划管理工作"⟩
theorem rule_42b2fb308f78_3 (x : Record) :
    assess check_42b2fb308f78_3 x = .missing ↔
      x.inScope check_42b2fb308f78_3.office check_42b2fb308f78_3.matter = .yes ∧
      allocation check_42b2fb308f78_3 x = .yes ∧ x.performed check_42b2fb308f78_3.office check_42b2fb308f78_3.matter = .no :=
  missing_iff _ _
example : tests check_42b2fb308f78_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第五条（节选）　市自然资源主管部门负责市辖区内的城乡规划管理工作。
直接负责事项
-/
def check_1b8f1ea5abd0_5 : Rule := ⟨.direct, "市自然资源主管部门", "市辖区内的城乡规划管理工作"⟩
theorem rule_1b8f1ea5abd0_5 (x : Record) :
    assess check_1b8f1ea5abd0_5 x = .missing ↔
      x.inScope check_1b8f1ea5abd0_5.office check_1b8f1ea5abd0_5.matter = .yes ∧
      allocation check_1b8f1ea5abd0_5 x = .yes ∧ x.performed check_1b8f1ea5abd0_5.office check_1b8f1ea5abd0_5.matter = .no :=
  missing_iff _ _
example : tests check_1b8f1ea5abd0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四条（节选）　市、县（市）人民政府城市供水节水主管部门负责本行政区域内城市供水节水的管理工作。
直接负责事项
-/
def check_148f56f02fb0_4 : Rule := ⟨.direct, "市、县（市）人民政府城市供水节水主管部门", "本行政区域内城市供水节水的管理工作"⟩
theorem rule_148f56f02fb0_4 (x : Record) :
    assess check_148f56f02fb0_4 x = .missing ↔
      x.inScope check_148f56f02fb0_4.office check_148f56f02fb0_4.matter = .yes ∧
      allocation check_148f56f02fb0_4 x = .yes ∧ x.performed check_148f56f02fb0_4.office check_148f56f02fb0_4.matter = .no :=
  missing_iff _ _
example : tests check_148f56f02fb0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三条（节选）　建设、规划、环保、供电、供水等部门应当按照各自的职责配合供热行政主管部门做好城市供热工作。
职责分工事项
-/
def check_7643bc850a98_3 : Rule := ⟨.allocated, "建设、规划、环保、供电、供水等部门", "配合供热行政主管部门做好城市供热工作"⟩
theorem rule_7643bc850a98_3 (x : Record) :
    assess check_7643bc850a98_3 x = .missing ↔
      x.inScope check_7643bc850a98_3.office check_7643bc850a98_3.matter = .yes ∧
      allocation check_7643bc850a98_3 x = .yes ∧ x.performed check_7643bc850a98_3.office check_7643bc850a98_3.matter = .no :=
  missing_iff _ _
example : tests check_7643bc850a98_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第五条（节选）　县（市）交通运输主管部门负责本行政区域内的出租汽车管理工作。
直接负责事项
-/
def check_c8cff48f3701_5 : Rule := ⟨.direct, "县（市）交通运输主管部门", "本行政区域内的出租汽车管理工作"⟩
theorem rule_c8cff48f3701_5 (x : Record) :
    assess check_c8cff48f3701_5 x = .missing ↔
      x.inScope check_c8cff48f3701_5.office check_c8cff48f3701_5.matter = .yes ∧
      allocation check_c8cff48f3701_5 x = .yes ∧ x.performed check_c8cff48f3701_5.office check_c8cff48f3701_5.matter = .no :=
  missing_iff _ _
example : tests check_c8cff48f3701_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第四条（节选）　发展改革、市场监管、审批服务、林草和园林、人防等有关主管部门按照各自的职责，共同做好房地产开发经营管理工作。
职责分工事项
-/
def check_1b968d79ad37_4 : Rule := ⟨.allocated, "发展改革、市场监管、审批服务、林草和园林、人防等有关主管部门", "共同做好房地产开发经营管理工作"⟩
theorem rule_1b968d79ad37_4 (x : Record) :
    assess check_1b968d79ad37_4 x = .missing ↔
      x.inScope check_1b968d79ad37_4.office check_1b968d79ad37_4.matter = .yes ∧
      allocation check_1b968d79ad37_4 x = .yes ∧ x.performed check_1b968d79ad37_4.office check_1b968d79ad37_4.matter = .no :=
  missing_iff _ _
example : tests check_1b968d79ad37_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
原文节选
第五条（节选）　发展改革、自然资源、城市管理、工信、民政、生态环境、交通、林草和园林、应急管理、审批服务、数据管理等主管部门按照各自职责，做好城市更新有关工作。
职责分工事项
-/
def check_919a965d6b6f_5 : Rule := ⟨.allocated, "发展改革、自然资源、城市管理、工信、民政、生态环境、交通、林草和园林、应急管理、审批服务、数据管理等主管部门", "做好城市更新有关工作"⟩
theorem rule_919a965d6b6f_5 (x : Record) :
    assess check_919a965d6b6f_5 x = .missing ↔
      x.inScope check_919a965d6b6f_5.office check_919a965d6b6f_5.matter = .yes ∧
      allocation check_919a965d6b6f_5 x = .yes ∧ x.performed check_919a965d6b6f_5.office check_919a965d6b6f_5.matter = .no :=
  missing_iff _ _
example : tests check_919a965d6b6f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第四条（节选）　发展改革、财政、自然资源、生态环境、住房和城乡建设、水务、城市管理、审批服务等主管部门应当按照各自职责，做好城市绿化相关工作。
职责分工事项
-/
def check_9a474c6cf8a8_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源、生态环境、住房和城乡建设、水务、城市管理、审批服务等主管部门", "做好城市绿化相关工作"⟩
theorem rule_9a474c6cf8a8_4 (x : Record) :
    assess check_9a474c6cf8a8_4 x = .missing ↔
      x.inScope check_9a474c6cf8a8_4.office check_9a474c6cf8a8_4.matter = .yes ∧
      allocation check_9a474c6cf8a8_4 x = .yes ∧ x.performed check_9a474c6cf8a8_4.office check_9a474c6cf8a8_4.matter = .no :=
  missing_iff _ _
example : tests check_9a474c6cf8a8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第三条（节选）　发改、自然资源、住建、水务、生态环境、交通运输、公安交通管理等部门按照各自职责做好建筑垃圾管理工作。
职责分工事项
-/
def check_254ddd4837d0_3 : Rule := ⟨.allocated, "发改、自然资源、住建、水务、生态环境、交通运输、公安交通管理等部门", "做好建筑垃圾管理工作"⟩
theorem rule_254ddd4837d0_3 (x : Record) :
    assess check_254ddd4837d0_3 x = .missing ↔
      x.inScope check_254ddd4837d0_3.office check_254ddd4837d0_3.matter = .yes ∧
      allocation check_254ddd4837d0_3 x = .yes ∧ x.performed check_254ddd4837d0_3.office check_254ddd4837d0_3.matter = .no :=
  missing_iff _ _
example : tests check_254ddd4837d0_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第三条（节选）　市建设主管部门负责本市的建筑节能监督管理工作。
直接负责事项
-/
def check_7a9044e63150_3 : Rule := ⟨.direct, "市建设主管部门", "本市的建筑节能监督管理工作"⟩
theorem rule_7a9044e63150_3 (x : Record) :
    assess check_7a9044e63150_3 x = .missing ↔
      x.inScope check_7a9044e63150_3.office check_7a9044e63150_3.matter = .yes ∧
      allocation check_7a9044e63150_3 x = .yes ∧ x.performed check_7a9044e63150_3.office check_7a9044e63150_3.matter = .no :=
  missing_iff _ _
example : tests check_7a9044e63150_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文节选
第四条（节选）　工商行政管理部门负责户外广告发布的经营资格审核、内容登记和监督指导。
直接负责事项
-/
def check_eb1a1ed4a351_4 : Rule := ⟨.direct, "工商行政管理部门", "户外广告发布的经营资格审核、内容登记和监督指导"⟩
theorem rule_eb1a1ed4a351_4 (x : Record) :
    assess check_eb1a1ed4a351_4 x = .missing ↔
      x.inScope check_eb1a1ed4a351_4.office check_eb1a1ed4a351_4.matter = .yes ∧
      allocation check_eb1a1ed4a351_4 x = .yes ∧ x.performed check_eb1a1ed4a351_4.office check_eb1a1ed4a351_4.matter = .no :=
  missing_iff _ _
example : tests check_eb1a1ed4a351_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第三条（节选）　工商、物价、税务部门根据各自职责，协同做好房地产经纪管理工作。
职责分工事项
-/
def check_8ceb8cde86d1_3 : Rule := ⟨.allocated, "工商、物价、税务部门", "协同做好房地产经纪管理工作"⟩
theorem rule_8ceb8cde86d1_3 (x : Record) :
    assess check_8ceb8cde86d1_3 x = .missing ↔
      x.inScope check_8ceb8cde86d1_3.office check_8ceb8cde86d1_3.matter = .yes ∧
      allocation check_8ceb8cde86d1_3 x = .yes ∧ x.performed check_8ceb8cde86d1_3.office check_8ceb8cde86d1_3.matter = .no :=
  missing_iff _ _
example : tests check_8ceb8cde86d1_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文节选
第三条（节选）　市、县（市）区人民政府旅游主管部门负责旅游工作的监督管理。
直接负责事项
-/
def check_1f28022bcdd8_3 : Rule := ⟨.direct, "市、县（市）区人民政府旅游主管部门", "旅游工作的监督管理"⟩
theorem rule_1f28022bcdd8_3 (x : Record) :
    assess check_1f28022bcdd8_3 x = .missing ↔
      x.inScope check_1f28022bcdd8_3.office check_1f28022bcdd8_3.matter = .yes ∧
      allocation check_1f28022bcdd8_3 x = .yes ∧ x.performed check_1f28022bcdd8_3.office check_1f28022bcdd8_3.matter = .no :=
  missing_iff _ _
example : tests check_1f28022bcdd8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第六条（节选）　市、县（市）区人民政府各部门应当按照各自职责做好智慧城市建设及其管理的相关工作。
职责分工事项
-/
def check_92b08fe211a7_6 : Rule := ⟨.allocated, "市、县（市）区人民政府各部门", "做好智慧城市建设及其管理的相关工作"⟩
theorem rule_92b08fe211a7_6 (x : Record) :
    assess check_92b08fe211a7_6 x = .missing ↔
      x.inScope check_92b08fe211a7_6.office check_92b08fe211a7_6.matter = .yes ∧
      allocation check_92b08fe211a7_6 x = .yes ∧ x.performed check_92b08fe211a7_6.office check_92b08fe211a7_6.matter = .no :=
  missing_iff _ _
example : tests check_92b08fe211a7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十四条（节选）　市智慧城市大数据主管部门负责组织制定本市范围的应急指挥、视频系统、图像资源和业务管理平台的安全保障、互联互通等标准体系的规划建设。
直接负责事项
-/
def check_92b08fe211a7_34 : Rule := ⟨.direct, "市智慧城市大数据主管部门", "组织制定本市范围的应急指挥、视频系统、图像资源和业务管理平台的安全保障、互联互通等标准体系的规划建设"⟩
theorem rule_92b08fe211a7_34 (x : Record) :
    assess check_92b08fe211a7_34 x = .missing ↔
      x.inScope check_92b08fe211a7_34.office check_92b08fe211a7_34.matter = .yes ∧
      allocation check_92b08fe211a7_34 x = .yes ∧ x.performed check_92b08fe211a7_34.office check_92b08fe211a7_34.matter = .no :=
  missing_iff _ _
example : tests check_92b08fe211a7_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第四条（节选）　公安、市场监管等有关部门按照各自职责，负责机动车排气污染防治工作。
职责分工事项
-/
def check_ea280a278b33_4 : Rule := ⟨.allocated, "公安、市场监管等有关部门", "负责机动车排气污染防治工作"⟩
theorem rule_ea280a278b33_4 (x : Record) :
    assess check_ea280a278b33_4 x = .missing ↔
      x.inScope check_ea280a278b33_4.office check_ea280a278b33_4.matter = .yes ∧
      allocation check_ea280a278b33_4 x = .yes ∧ x.performed check_ea280a278b33_4.office check_ea280a278b33_4.matter = .no :=
  missing_iff _ _
example : tests check_ea280a278b33_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第三条（节选）　市城市管理部门负责本市治理乱涂写、乱刻画、乱张贴工作的监督管理。
直接负责事项
-/
def check_c15825dd3461_3 : Rule := ⟨.direct, "市城市管理部门", "本市治理乱涂写、乱刻画、乱张贴工作的监督管理"⟩
theorem rule_c15825dd3461_3 (x : Record) :
    assess check_c15825dd3461_3 x = .missing ↔
      x.inScope check_c15825dd3461_3.office check_c15825dd3461_3.matter = .yes ∧
      allocation check_c15825dd3461_3 x = .yes ∧ x.performed check_c15825dd3461_3.office check_c15825dd3461_3.matter = .no :=
  missing_iff _ _
example : tests check_c15825dd3461_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第五条（节选）　发展改革、公安、财政、自然资源、生态环境、交通运输、水务、林草和园林、审批服务、城市管理、气象等部门在各自职责范围内做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_3d73bede9706_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、交通运输、水务、林草和园林、审批服务、城市管理、气象等部门", "做好海绵城市建设管理相关工作"⟩
theorem rule_3d73bede9706_5 (x : Record) :
    assess check_3d73bede9706_5 x = .missing ↔
      x.inScope check_3d73bede9706_5.office check_3d73bede9706_5.matter = .yes ∧
      allocation check_3d73bede9706_5 x = .yes ∧ x.performed check_3d73bede9706_5.office check_3d73bede9706_5.matter = .no :=
  missing_iff _ _
example : tests check_3d73bede9706_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第二十一条（节选）　市、县（市）区人民政府住房和城乡建设、水务、城市管理、林草和园林等部门负责对本行业建设项目的海绵城市设施的建设和运行维护情况实施监督管理。
直接负责事项
-/
def check_3d73bede9706_21 : Rule := ⟨.direct, "市、县（市）区人民政府住房和城乡建设、水务、城市管理、林草和园林等部门", "对本行业建设项目的海绵城市设施的建设和运行维护情况实施监督管理"⟩
theorem rule_3d73bede9706_21 (x : Record) :
    assess check_3d73bede9706_21 x = .missing ↔
      x.inScope check_3d73bede9706_21.office check_3d73bede9706_21.matter = .yes ∧
      allocation check_3d73bede9706_21 x = .yes ∧ x.performed check_3d73bede9706_21.office check_3d73bede9706_21.matter = .no :=
  missing_iff _ _
example : tests check_3d73bede9706_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第三条（节选）　市城市管理部门负责全市牌匾标识管理的业务指导和监督检查。
直接负责事项
-/
def check_246ce45bf2fa_3 : Rule := ⟨.direct, "市城市管理部门", "全市牌匾标识管理的业务指导和监督检查"⟩
theorem rule_246ce45bf2fa_3 (x : Record) :
    assess check_246ce45bf2fa_3 x = .missing ↔
      x.inScope check_246ce45bf2fa_3.office check_246ce45bf2fa_3.matter = .yes ∧
      allocation check_246ce45bf2fa_3 x = .yes ∧ x.performed check_246ce45bf2fa_3.office check_246ce45bf2fa_3.matter = .no :=
  missing_iff _ _
example : tests check_246ce45bf2fa_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四条（节选）　民政、自然资源、城市管理、应急管理、园林、消防、生态环境、公安、发展改革、市场监管、卫生健康等行政主管部门应当在各自职责范围内，做好物业管理活动的监督工作。
职责分工事项
-/
def check_c722dd296872_4 : Rule := ⟨.allocated, "民政、自然资源、城市管理、应急管理、园林、消防、生态环境、公安、发展改革、市场监管、卫生健康等行政主管部门", "做好物业管理活动的监督工作"⟩
theorem rule_c722dd296872_4 (x : Record) :
    assess check_c722dd296872_4 x = .missing ↔
      x.inScope check_c722dd296872_4.office check_c722dd296872_4.matter = .yes ∧
      allocation check_c722dd296872_4 x = .yes ∧ x.performed check_c722dd296872_4.office check_c722dd296872_4.matter = .no :=
  missing_iff _ _
example : tests check_c722dd296872_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第四条（节选）　市、县（市）区市场监督管理部门负责本辖区内电梯使用安全的监督管理工作。
直接负责事项
-/
def check_5d1210f9f77a_4 : Rule := ⟨.direct, "市、县（市）区市场监督管理部门", "本辖区内电梯使用安全的监督管理工作"⟩
theorem rule_5d1210f9f77a_4 (x : Record) :
    assess check_5d1210f9f77a_4 x = .missing ↔
      x.inScope check_5d1210f9f77a_4.office check_5d1210f9f77a_4.matter = .yes ∧
      allocation check_5d1210f9f77a_4 x = .yes ∧ x.performed check_5d1210f9f77a_4.office check_5d1210f9f77a_4.matter = .no :=
  missing_iff _ _
example : tests check_5d1210f9f77a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十条（节选）　县(区)人民政府负责对本级行政执法主体及乡(镇)人民政府实行行政执法责任制的情况进行考核。
直接负责事项
-/
def check_2ce60144cea6_20 : Rule := ⟨.direct, "县(区)人民政府", "对本级行政执法主体及乡(镇)人民政府实行行政执法责任制的情况进行考核"⟩
theorem rule_2ce60144cea6_20 (x : Record) :
    assess check_2ce60144cea6_20 x = .missing ↔
      x.inScope check_2ce60144cea6_20.office check_2ce60144cea6_20.matter = .yes ∧
      allocation check_2ce60144cea6_20 x = .yes ∧ x.performed check_2ce60144cea6_20.office check_2ce60144cea6_20.matter = .no :=
  missing_iff _ _
example : tests check_2ce60144cea6_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第三条（节选）　市规划、国土资源、发展和改革、建设、环保、园林、水务、公安、工商、民政、旅游等行政部门应当按照各自的职责，协同做好贺兰山岩画的保护工作。
职责分工事项
-/
def check_00cc04e32c86_3 : Rule := ⟨.allocated, "市规划、国土资源、发展和改革、建设、环保、园林、水务、公安、工商、民政、旅游等行政部门", "协同做好贺兰山岩画的保护工作"⟩
theorem rule_00cc04e32c86_3 (x : Record) :
    assess check_00cc04e32c86_3 x = .missing ↔
      x.inScope check_00cc04e32c86_3.office check_00cc04e32c86_3.matter = .yes ∧
      allocation check_00cc04e32c86_3 x = .yes ∧ x.performed check_00cc04e32c86_3.office check_00cc04e32c86_3.matter = .no :=
  missing_iff _ _
example : tests check_00cc04e32c86_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第五条（节选）　市卫生健康主管部门负责本行政区域内院前医疗急救服务的组织协调和监督管理等工作。
直接负责事项
-/
def check_ce036b029e1f_5 : Rule := ⟨.direct, "市卫生健康主管部门", "本行政区域内院前医疗急救服务的组织协调和监督管理等工作"⟩
theorem rule_ce036b029e1f_5 (x : Record) :
    assess check_ce036b029e1f_5 x = .missing ↔
      x.inScope check_ce036b029e1f_5.office check_ce036b029e1f_5.matter = .yes ∧
      allocation check_ce036b029e1f_5 x = .yes ∧ x.performed check_ce036b029e1f_5.office check_ce036b029e1f_5.matter = .no :=
  missing_iff _ _
example : tests check_ce036b029e1f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第四条（节选）　生态环境、市场监管等有关部门和公安机关按照各自职责，做好餐厨垃圾的管理工作。
职责分工事项
-/
def check_9ae426393193_4 : Rule := ⟨.allocated, "生态环境、市场监管等有关部门和公安机关", "做好餐厨垃圾的管理工作"⟩
theorem rule_9ae426393193_4 (x : Record) :
    assess check_9ae426393193_4 x = .missing ↔
      x.inScope check_9ae426393193_4.office check_9ae426393193_4.matter = .yes ∧
      allocation check_9ae426393193_4 x = .yes ∧ x.performed check_9ae426393193_4.office check_9ae426393193_4.matter = .no :=
  missing_iff _ _
example : tests check_9ae426393193_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十二条（节选）　公安机关交通管理部门负责餐厨垃圾运输车辆的监督管理。
直接负责事项
-/
def check_9ae426393193_22 : Rule := ⟨.direct, "公安机关交通管理部门", "餐厨垃圾运输车辆的监督管理"⟩
theorem rule_9ae426393193_22 (x : Record) :
    assess check_9ae426393193_22 x = .missing ↔
      x.inScope check_9ae426393193_22.office check_9ae426393193_22.matter = .yes ∧
      allocation check_9ae426393193_22 x = .yes ∧ x.performed check_9ae426393193_22.office check_9ae426393193_22.matter = .no :=
  missing_iff _ _
example : tests check_9ae426393193_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
