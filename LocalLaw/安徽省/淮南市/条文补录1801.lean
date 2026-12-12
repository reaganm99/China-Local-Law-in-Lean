import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第十二条（节选）　进行住宅房屋开发建设，应当按照中小学校、幼儿园布局规划，配套建设中小学校、幼儿园。
依明示要求办理
-/
def check_1ac784f9fbd1_12 : Rule := ⟨"进行住宅房屋开发建设，", .instruction, "按照中小学校、幼儿园布局规划", "配套建设中小学校、幼儿园"⟩
theorem rule_1ac784f9fbd1_12 (e : Evidence) :
    review check_1ac784f9fbd1_12 e = .missing ↔ gap check_1ac784f9fbd1_12 e :=
  gap_iff check_1ac784f9fbd1_12 e
example : tests check_1ac784f9fbd1_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第十四条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_d12bfe2853d5_14 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_d12bfe2853d5_14 (e : Evidence) :
    review check_d12bfe2853d5_14 e = .missing ↔ gap check_d12bfe2853d5_14 e :=
  gap_iff check_d12bfe2853d5_14 e
example : tests check_d12bfe2853d5_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十一条（节选）　有关机关、组织应当根据小组的要求，派人介绍情况。
依明示要求办理
-/
def check_d12bfe2853d5_31 : Rule := ⟨"有关机关、组织", .instruction, "根据小组的要求", "派人介绍情况"⟩
theorem rule_d12bfe2853d5_31 (e : Evidence) :
    review check_d12bfe2853d5_31 e = .missing ↔ gap check_d12bfe2853d5_31 e :=
  gap_iff check_d12bfe2853d5_31 e
example : tests check_d12bfe2853d5_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第九条（节选）　市、县自然资源和规划管理部门应当按照停车场专项规划和年度建设计划，安排停车场建设用地，
依明示要求办理
-/
def check_6c355f97f29f_9 : Rule := ⟨"市、县自然资源和规划管理部门", .instruction, "按照停车场专项规划和年度建设计划", "安排停车场建设用地"⟩
theorem rule_6c355f97f29f_9 (e : Evidence) :
    review check_6c355f97f29f_9 e = .missing ↔ gap check_6c355f97f29f_9 e :=
  gap_iff check_6c355f97f29f_9 e
example : tests check_6c355f97f29f_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十七条（节选）　停车场应当按照国家有关规定和设置规范，配建电动汽车充电设施。
依明示要求办理
-/
def check_6c355f97f29f_17 : Rule := ⟨"停车场", .instruction, "按照国家有关规定和设置规范", "配建电动汽车充电设施"⟩
theorem rule_6c355f97f29f_17 (e : Evidence) :
    review check_6c355f97f29f_17 e = .missing ↔ gap check_6c355f97f29f_17 e :=
  gap_iff check_6c355f97f29f_17 e
example : tests check_6c355f97f29f_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十九条（节选）　市和县、区人民政府应当按照事权和支出责任相适应原则，建立城市管理行政执法经费保障机制，
依明示要求办理
-/
def check_d5683fd7101c_29 : Rule := ⟨"市和县、区人民政府", .instruction, "按照事权和支出责任相适应原则", "建立城市管理行政执法经费保障机制"⟩
theorem rule_d5683fd7101c_29 (e : Evidence) :
    review check_d5683fd7101c_29 e = .missing ↔ gap check_d5683fd7101c_29 e :=
  gap_iff check_d5683fd7101c_29 e
example : tests check_d5683fd7101c_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第四条（节选）　城乡规划、公安、交通、市容、工商、环保、水利等行政主管部门及各类管线所有人、管理人应当按照各自职责，做好市政设施管理的相关工作。
依明示要求办理
-/
def check_060a05c4725d_4 : Rule := ⟨"城乡规划、公安、交通、市容、工商、环保、水利等行政主管部门及各类管线所有人、管理人", .instruction, "按照各自职责", "做好市政设施管理的相关工作"⟩
theorem rule_060a05c4725d_4 (e : Evidence) :
    review check_060a05c4725d_4 e = .missing ↔ gap check_060a05c4725d_4 e :=
  gap_iff check_060a05c4725d_4 e
example : tests check_060a05c4725d_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第二十三条（节选）　市和县、区人民政府有关部门应当按照各自职责和文明行为促进工作分工，宣传、倡导文明行为规范，
依明示要求办理
-/
def check_8331c10064b1_23 : Rule := ⟨"市和县、区人民政府有关部门", .instruction, "按照各自职责和文明行为促进工作分工", "宣传、倡导文明行为规范"⟩
theorem rule_8331c10064b1_23 (e : Evidence) :
    review check_8331c10064b1_23 e = .missing ↔ gap check_8331c10064b1_23 e :=
  gap_iff check_8331c10064b1_23 e
example : tests check_8331c10064b1_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第五条（节选）　发展和改革、财政、税务、自然资源和规划、生态环境、卫生健康、人力资源和社会保障、科学技术、交通运输、公安、城市管理、邮政等部门和供销社应当按照各自职责，做好淮南牛肉汤产业发展的相关工作。
依明示要求办理
-/
def check_ee3e9f77467a_5 : Rule := ⟨"发展和改革、财政、税务、自然资源和规划、生态环境、卫生健康、人力资源和社会保障、科学技术、交通运输、公安、城市管理、邮政等部门和供销社", .instruction, "按照各自职责", "做好淮南牛肉汤产业发展的相关工作"⟩
theorem rule_ee3e9f77467a_5 (e : Evidence) :
    review check_ee3e9f77467a_5 e = .missing ↔ gap check_ee3e9f77467a_5 e :=
  gap_iff check_ee3e9f77467a_5 e
example : tests check_ee3e9f77467a_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十三条（节选）　市和县、区人民政府应当根据产业发展需要，推动淮南牛肉汤原材料、产品、设施设备等专业市场和集散中心建设，
根据实际情况办理
-/
def check_ee3e9f77467a_33 : Rule := ⟨"市和县、区人民政府", .circumstance, "根据产业发展需要", "推动淮南牛肉汤原材料、产品、设施设备等专业市场和集散中心建设"⟩
theorem rule_ee3e9f77467a_33 (e : Evidence) :
    review check_ee3e9f77467a_33 e = .missing ↔ gap check_ee3e9f77467a_33 e :=
  gap_iff check_ee3e9f77467a_33 e
example : tests check_ee3e9f77467a_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
