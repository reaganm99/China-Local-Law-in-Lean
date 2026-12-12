import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四条（节选）　市、县（市、区）人民政府其他有关部门按照各自职责做好供热用热管理相关工作。
职责分工事项
-/
def check_9320edbd03ef_4 : Rule := ⟨.allocated, "市、县（市、区）人民政府其他有关部门", "做好供热用热管理相关工作"⟩
theorem rule_9320edbd03ef_4 (x : Record) :
    assess check_9320edbd03ef_4 x = .missing ↔
      x.inScope check_9320edbd03ef_4.office check_9320edbd03ef_4.matter = .yes ∧
      allocation check_9320edbd03ef_4 x = .yes ∧ x.performed check_9320edbd03ef_4.office check_9320edbd03ef_4.matter = .no :=
  missing_iff _ _
example : tests check_9320edbd03ef_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第六条（节选）　城市管理综合行政执法部门负责对城市道路路缘石以上非机动车停放工作进行监督管理、协调指导。
直接负责事项
-/
def check_b966712276a8_6 : Rule := ⟨.direct, "城市管理综合行政执法部门", "对城市道路路缘石以上非机动车停放工作进行监督管理、协调指导"⟩
theorem rule_b966712276a8_6 (x : Record) :
    assess check_b966712276a8_6 x = .missing ↔
      x.inScope check_b966712276a8_6.office check_b966712276a8_6.matter = .yes ∧
      allocation check_b966712276a8_6 x = .yes ∧ x.performed check_b966712276a8_6.office check_b966712276a8_6.matter = .no :=
  missing_iff _ _
example : tests check_b966712276a8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第五条（节选）　市、县（市、区）体育主管部门负责本行政区域内的全民健身工作。
直接负责事项
-/
def check_538ab0144956_5 : Rule := ⟨.direct, "市、县（市、区）体育主管部门", "本行政区域内的全民健身工作"⟩
theorem rule_538ab0144956_5 (x : Record) :
    assess check_538ab0144956_5 x = .missing ↔
      x.inScope check_538ab0144956_5.office check_538ab0144956_5.matter = .yes ∧
      allocation check_538ab0144956_5 x = .yes ∧ x.performed check_538ab0144956_5.office check_538ab0144956_5.matter = .no :=
  missing_iff _ _
example : tests check_538ab0144956_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第六条（节选）　市和县（市、区）人民政府负责组织实施本行政区域公共文明行为推进工作。
直接负责事项
-/
def check_c660a187536d_6 : Rule := ⟨.direct, "市和县（市、区）人民政府", "组织实施本行政区域公共文明行为推进工作"⟩
theorem rule_c660a187536d_6 (x : Record) :
    assess check_c660a187536d_6 x = .missing ↔
      x.inScope check_c660a187536d_6.office check_c660a187536d_6.matter = .yes ∧
      allocation check_c660a187536d_6 x = .yes ∧ x.performed check_c660a187536d_6.office check_c660a187536d_6.matter = .no :=
  missing_iff _ _
example : tests check_c660a187536d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第十四条（节选）　财政、行政审批、发展和改革、生态环境、民政、住房和城乡建设、园林等部门按照各自职责，共同做好养犬管理的相关工作。
职责分工事项
-/
def check_f99258281e6d_14 : Rule := ⟨.allocated, "财政、行政审批、发展和改革、生态环境、民政、住房和城乡建设、园林等部门", "共同做好养犬管理的相关工作"⟩
theorem rule_f99258281e6d_14 (x : Record) :
    assess check_f99258281e6d_14 x = .missing ↔
      x.inScope check_f99258281e6d_14.office check_f99258281e6d_14.matter = .yes ∧
      allocation check_f99258281e6d_14 x = .yes ∧ x.performed check_f99258281e6d_14.office check_f99258281e6d_14.matter = .no :=
  missing_iff _ _
example : tests check_f99258281e6d_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第四条（节选）　市交通运输行政主管部门负责本市行政区域内的出租汽车管理工作。
直接负责事项
-/
def check_4f130a964b2d_4 : Rule := ⟨.direct, "市交通运输行政主管部门", "本市行政区域内的出租汽车管理工作"⟩
theorem rule_4f130a964b2d_4 (x : Record) :
    assess check_4f130a964b2d_4 x = .missing ↔
      x.inScope check_4f130a964b2d_4.office check_4f130a964b2d_4.matter = .yes ∧
      allocation check_4f130a964b2d_4 x = .yes ∧ x.performed check_4f130a964b2d_4.office check_4f130a964b2d_4.matter = .no :=
  missing_iff _ _
example : tests check_4f130a964b2d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七十三条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编等工作。
直接负责事项
-/
def check_9c707c404940_73 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编等工作"⟩
theorem rule_9c707c404940_73 (x : Record) :
    assess check_9c707c404940_73 x = .missing ↔
      x.inScope check_9c707c404940_73.office check_9c707c404940_73.matter = .yes ∧
      allocation check_9c707c404940_73 x = .yes ∧ x.performed check_9c707c404940_73.office check_9c707c404940_73.matter = .no :=
  missing_iff _ _
example : tests check_9c707c404940_73 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第四条（节选）　发展改革、财政、自然资源和规划、生态环境、住房城乡建设、行政审批等部门应当按照各自职责，做好医疗卫生设施的规划、建设和管理相关工作。
职责分工事项
-/
def check_8dcbb980fafe_4 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、生态环境、住房城乡建设、行政审批等部门", "做好医疗卫生设施的规划、建设和管理相关工作"⟩
theorem rule_8dcbb980fafe_4 (x : Record) :
    assess check_8dcbb980fafe_4 x = .missing ↔
      x.inScope check_8dcbb980fafe_4.office check_8dcbb980fafe_4.matter = .yes ∧
      allocation check_8dcbb980fafe_4 x = .yes ∧ x.performed check_8dcbb980fafe_4.office check_8dcbb980fafe_4.matter = .no :=
  missing_iff _ _
example : tests check_8dcbb980fafe_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第四条（节选）　市人民政府城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_c9f8eb2faa87_4 : Rule := ⟨.direct, "市人民政府城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_c9f8eb2faa87_4 (x : Record) :
    assess check_c9f8eb2faa87_4 x = .missing ↔
      x.inScope check_c9f8eb2faa87_4.office check_c9f8eb2faa87_4.matter = .yes ∧
      allocation check_c9f8eb2faa87_4 x = .yes ∧ x.performed check_c9f8eb2faa87_4.office check_c9f8eb2faa87_4.matter = .no :=
  missing_iff _ _
example : tests check_c9f8eb2faa87_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第四条（节选）　市人民政府供水主管部门负责本市城市供水的管理工作。
直接负责事项
-/
def check_6b8c23510926_4 : Rule := ⟨.direct, "市人民政府供水主管部门", "本市城市供水的管理工作"⟩
theorem rule_6b8c23510926_4 (x : Record) :
    assess check_6b8c23510926_4 x = .missing ↔
      x.inScope check_6b8c23510926_4.office check_6b8c23510926_4.matter = .yes ∧
      allocation check_6b8c23510926_4 x = .yes ∧ x.performed check_6b8c23510926_4.office check_6b8c23510926_4.matter = .no :=
  missing_iff _ _
example : tests check_6b8c23510926_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十八条（节选）　城市供水主管部门负责二次供水设施建设、管理、维护的监督检查工作。
直接负责事项
-/
def check_6b8c23510926_38 : Rule := ⟨.direct, "城市供水主管部门", "二次供水设施建设、管理、维护的监督检查工作"⟩
theorem rule_6b8c23510926_38 (x : Record) :
    assess check_6b8c23510926_38 x = .missing ↔
      x.inScope check_6b8c23510926_38.office check_6b8c23510926_38.matter = .yes ∧
      allocation check_6b8c23510926_38 x = .yes ∧ x.performed check_6b8c23510926_38.office check_6b8c23510926_38.matter = .no :=
  missing_iff _ _
example : tests check_6b8c23510926_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五条（节选）　县级人民政府园林部门负责辖区内的城市园林绿化工作。
直接负责事项
-/
def check_0e413a032353_5 : Rule := ⟨.direct, "县级人民政府园林部门", "辖区内的城市园林绿化工作"⟩
theorem rule_0e413a032353_5 (x : Record) :
    assess check_0e413a032353_5 x = .missing ↔
      x.inScope check_0e413a032353_5.office check_0e413a032353_5.matter = .yes ∧
      allocation check_0e413a032353_5 x = .yes ∧ x.performed check_0e413a032353_5.office check_0e413a032353_5.matter = .no :=
  missing_iff _ _
example : tests check_0e413a032353_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十七条（节选）　自然资源和规划部门负责核定土地价值和控制性详细规划管理单元内动态维护；
直接负责事项
-/
def check_0e413a032353_17 : Rule := ⟨.direct, "自然资源和规划部门", "核定土地价值和控制性详细规划管理单元内动态维护"⟩
theorem rule_0e413a032353_17 (x : Record) :
    assess check_0e413a032353_17 x = .missing ↔
      x.inScope check_0e413a032353_17.office check_0e413a032353_17.matter = .yes ∧
      allocation check_0e413a032353_17 x = .yes ∧ x.performed check_0e413a032353_17.office check_0e413a032353_17.matter = .no :=
  missing_iff _ _
example : tests check_0e413a032353_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五十六条（节选）　城市管理综合行政执法部门负责园林绿化违法行为的处罚工作。
直接负责事项
-/
def check_0e413a032353_56 : Rule := ⟨.direct, "城市管理综合行政执法部门", "园林绿化违法行为的处罚工作"⟩
theorem rule_0e413a032353_56 (x : Record) :
    assess check_0e413a032353_56 x = .missing ↔
      x.inScope check_0e413a032353_56.office check_0e413a032353_56.matter = .yes ∧
      allocation check_0e413a032353_56 x = .yes ∧ x.performed check_0e413a032353_56.office check_0e413a032353_56.matter = .no :=
  missing_iff _ _
example : tests check_0e413a032353_56 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第五条（节选）　县（市、区）城市管理部门负责本辖区内的市容和环境卫生管理工作。
直接负责事项
-/
def check_8483990dde02_5 : Rule := ⟨.direct, "县（市、区）城市管理部门", "本辖区内的市容和环境卫生管理工作"⟩
theorem rule_8483990dde02_5 (x : Record) :
    assess check_8483990dde02_5 x = .missing ↔
      x.inScope check_8483990dde02_5.office check_8483990dde02_5.matter = .yes ∧
      allocation check_8483990dde02_5 x = .yes ∧ x.performed check_8483990dde02_5.office check_8483990dde02_5.matter = .no :=
  missing_iff _ _
example : tests check_8483990dde02_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第四条（节选）　市人民政府市政工程设施主管部门负责本市市政工程设施的管理工作。
直接负责事项
-/
def check_58a254635a00_4 : Rule := ⟨.direct, "市人民政府市政工程设施主管部门", "本市市政工程设施的管理工作"⟩
theorem rule_58a254635a00_4 (x : Record) :
    assess check_58a254635a00_4 x = .missing ↔
      x.inScope check_58a254635a00_4.office check_58a254635a00_4.matter = .yes ∧
      allocation check_58a254635a00_4 x = .yes ∧ x.performed check_58a254635a00_4.office check_58a254635a00_4.matter = .no :=
  missing_iff _ _
example : tests check_58a254635a00_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第五条（节选）　城乡规划、环境保护、水务、建设、房管等部门应当按照各自职责，做好城市排水管理相关工作。
职责分工事项
-/
def check_8af34adee6d2_5 : Rule := ⟨.allocated, "城乡规划、环境保护、水务、建设、房管等部门", "做好城市排水管理相关工作"⟩
theorem rule_8af34adee6d2_5 (x : Record) :
    assess check_8af34adee6d2_5 x = .missing ↔
      x.inScope check_8af34adee6d2_5.office check_8af34adee6d2_5.matter = .yes ∧
      allocation check_8af34adee6d2_5 x = .yes ∧ x.performed check_8af34adee6d2_5.office check_8af34adee6d2_5.matter = .no :=
  missing_iff _ _
example : tests check_8af34adee6d2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第五条（节选）　自然资源和规划部门负责国土空间规划、用地保障、不动产登记等工作。
直接负责事项
-/
def check_f15c3b689913_5 : Rule := ⟨.direct, "自然资源和规划部门", "国土空间规划、用地保障、不动产登记等工作"⟩
theorem rule_f15c3b689913_5 (x : Record) :
    assess check_f15c3b689913_5 x = .missing ↔
      x.inScope check_f15c3b689913_5.office check_f15c3b689913_5.matter = .yes ∧
      allocation check_f15c3b689913_5 x = .yes ∧ x.performed check_f15c3b689913_5.office check_f15c3b689913_5.matter = .no :=
  missing_iff _ _
example : tests check_f15c3b689913_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第七条（节选）　市城市更新工作机构负责组建城市更新专家委员会并制定相关工作规则。
直接负责事项
-/
def check_f15c3b689913_7 : Rule := ⟨.direct, "市城市更新工作机构", "组建城市更新专家委员会并制定相关工作规则"⟩
theorem rule_f15c3b689913_7 (x : Record) :
    assess check_f15c3b689913_7 x = .missing ↔
      x.inScope check_f15c3b689913_7.office check_f15c3b689913_7.matter = .yes ∧
      allocation check_f15c3b689913_7 x = .yes ∧ x.performed check_f15c3b689913_7.office check_f15c3b689913_7.matter = .no :=
  missing_iff _ _
example : tests check_f15c3b689913_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第五条（节选）　县级人民政府园林部门负责本辖区市花的管理工作。
直接负责事项
-/
def check_c1e68a807069_5 : Rule := ⟨.direct, "县级人民政府园林部门", "本辖区市花的管理工作"⟩
theorem rule_c1e68a807069_5 (x : Record) :
    assess check_c1e68a807069_5 x = .missing ↔
      x.inScope check_c1e68a807069_5.office check_c1e68a807069_5.matter = .yes ∧
      allocation check_c1e68a807069_5 x = .yes ∧ x.performed check_c1e68a807069_5.office check_c1e68a807069_5.matter = .no :=
  missing_iff _ _
example : tests check_c1e68a807069_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第五条（节选）　县级以上人民政府教育行政、发展改革、自然资源和规划、住房和城乡建设、财政、城市管理综合行政执法、行政审批等有关部门按照各自职责做好教育设施规划建设管理工作。
职责分工事项
-/
def check_cf6832bcf45d_5 : Rule := ⟨.allocated, "县级以上人民政府教育行政、发展改革、自然资源和规划、住房和城乡建设、财政、城市管理综合行政执法、行政审批等有关部门", "做好教育设施规划建设管理工作"⟩
theorem rule_cf6832bcf45d_5 (x : Record) :
    assess check_cf6832bcf45d_5 x = .missing ↔
      x.inScope check_cf6832bcf45d_5.office check_cf6832bcf45d_5.matter = .yes ∧
      allocation check_cf6832bcf45d_5 x = .yes ∧ x.performed check_cf6832bcf45d_5.office check_cf6832bcf45d_5.matter = .no :=
  missing_iff _ _
example : tests check_cf6832bcf45d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第六条（节选）　市、沿河县（市、区）人民政府水行政主管部门负责本行政区域内的滹沱河保护和治理的具体工作。
直接负责事项
-/
def check_63307f983d56_6 : Rule := ⟨.direct, "市、沿河县（市、区）人民政府水行政主管部门", "本行政区域内的滹沱河保护和治理的具体工作"⟩
theorem rule_63307f983d56_6 (x : Record) :
    assess check_63307f983d56_6 x = .missing ↔
      x.inScope check_63307f983d56_6.office check_63307f983d56_6.matter = .yes ∧
      allocation check_63307f983d56_6 x = .yes ∧ x.performed check_63307f983d56_6.office check_63307f983d56_6.matter = .no :=
  missing_iff _ _
example : tests check_63307f983d56_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十一条（节选）　乡镇人民政府、街道办事处和各类开发区管理机构负责本辖区的爱国卫生工作,建立健全工作体系和工作机制,明确专(兼)职爱国卫生工作人员。
直接负责事项
-/
def check_b79d3df4ead1_11 : Rule := ⟨.direct, "乡镇人民政府、街道办事处和各类开发区管理机构", "本辖区的爱国卫生工作,建立健全工作体系和工作机制,明确专(兼)职爱国卫生工作人员"⟩
theorem rule_b79d3df4ead1_11 (x : Record) :
    assess check_b79d3df4ead1_11 x = .missing ↔
      x.inScope check_b79d3df4ead1_11.office check_b79d3df4ead1_11.matter = .yes ∧
      allocation check_b79d3df4ead1_11 x = .yes ∧ x.performed check_b79d3df4ead1_11.office check_b79d3df4ead1_11.matter = .no :=
  missing_iff _ _
example : tests check_b79d3df4ead1_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第五条（节选）　发展改革、教育、科学技术、工业和信息化、公安、司法行政、财政、商务、数据等部门按照各自职责共同做好知识产权保护与促进相关工作。
职责分工事项
-/
def check_5e48f562cb68_5 : Rule := ⟨.allocated, "发展改革、教育、科学技术、工业和信息化、公安、司法行政、财政、商务、数据等部门", "共同做好知识产权保护与促进相关工作"⟩
theorem rule_5e48f562cb68_5 (x : Record) :
    assess check_5e48f562cb68_5 x = .missing ↔
      x.inScope check_5e48f562cb68_5.office check_5e48f562cb68_5.matter = .yes ∧
      allocation check_5e48f562cb68_5 x = .yes ∧ x.performed check_5e48f562cb68_5.office check_5e48f562cb68_5.matter = .no :=
  missing_iff _ _
example : tests check_5e48f562cb68_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第三条（节选）　城市管理综合行政执法主管部门负责统筹协调城市道路上窨井盖相关行业主管部门和机构做好窨井盖安全管理工作。
直接负责事项
-/
def check_3ebe4c897f91_3 : Rule := ⟨.direct, "城市管理综合行政执法主管部门", "统筹协调城市道路上窨井盖相关行业主管部门和机构做好窨井盖安全管理工作"⟩
theorem rule_3ebe4c897f91_3 (x : Record) :
    assess check_3ebe4c897f91_3 x = .missing ↔
      x.inScope check_3ebe4c897f91_3.office check_3ebe4c897f91_3.matter = .yes ∧
      allocation check_3ebe4c897f91_3 x = .yes ∧ x.performed check_3ebe4c897f91_3.office check_3ebe4c897f91_3.matter = .no :=
  missing_iff _ _
example : tests check_3ebe4c897f91_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第六条（节选）　市人民政府住房城乡建设主管部门负责本市行政区域内绿色建筑活动的指导和监督管理。
直接负责事项
-/
def check_28825b784aff_6 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "本市行政区域内绿色建筑活动的指导和监督管理"⟩
theorem rule_28825b784aff_6 (x : Record) :
    assess check_28825b784aff_6 x = .missing ↔
      x.inScope check_28825b784aff_6.office check_28825b784aff_6.matter = .yes ∧
      allocation check_28825b784aff_6 x = .yes ∧ x.performed check_28825b784aff_6.office check_28825b784aff_6.matter = .no :=
  missing_iff _ _
example : tests check_28825b784aff_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第七条（节选）　市、县两级人民政府农业农村、市场监督管理、商务、卫生健康、生态环境、公安等有关部门在各自职责范围内负责与肉品生产经营相关的管理工作。
职责分工事项
-/
def check_05399d7e0318_7 : Rule := ⟨.allocated, "市、县两级人民政府农业农村、市场监督管理、商务、卫生健康、生态环境、公安等有关部门", "负责与肉品生产经营相关的管理工作"⟩
theorem rule_05399d7e0318_7 (x : Record) :
    assess check_05399d7e0318_7 x = .missing ↔
      x.inScope check_05399d7e0318_7.office check_05399d7e0318_7.matter = .yes ∧
      allocation check_05399d7e0318_7 x = .yes ∧ x.performed check_05399d7e0318_7.office check_05399d7e0318_7.matter = .no :=
  missing_iff _ _
example : tests check_05399d7e0318_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十六条（节选）　相关部门应当按照各自职责做好应急处置工作；
职责分工事项
-/
def check_a4c2352d23d0_46 : Rule := ⟨.allocated, "相关部门", "做好应急处置工作"⟩
theorem rule_a4c2352d23d0_46 (x : Record) :
    assess check_a4c2352d23d0_46 x = .missing ↔
      x.inScope check_a4c2352d23d0_46.office check_a4c2352d23d0_46.matter = .yes ∧
      allocation check_a4c2352d23d0_46 x = .yes ∧ x.performed check_a4c2352d23d0_46.office check_a4c2352d23d0_46.matter = .no :=
  missing_iff _ _
example : tests check_a4c2352d23d0_46 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
