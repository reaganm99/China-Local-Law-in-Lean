import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第五条（节选）　教育、规划和自然资源、住房和城乡建设主管部门应当按照各自职责做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作。
职责分工事项
-/
def check_0262f14c67f1_5 : Rule := ⟨.allocated, "教育、规划和自然资源、住房和城乡建设主管部门", "做好中小学校、幼儿园的规划编制、用地供给、建设管理等工作"⟩
theorem rule_0262f14c67f1_5 (x : Record) :
    assess check_0262f14c67f1_5 x = .missing ↔
      x.inScope check_0262f14c67f1_5.office check_0262f14c67f1_5.matter = .yes ∧
      allocation check_0262f14c67f1_5 x = .yes ∧ x.performed check_0262f14c67f1_5.office check_0262f14c67f1_5.matter = .no :=
  missing_iff _ _
example : tests check_0262f14c67f1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五条（节选）　民政部门负责养老服务工作的统筹组织、协调指导和监督管理。
直接负责事项
-/
def check_2a31c16b0e0b_5 : Rule := ⟨.direct, "民政部门", "养老服务工作的统筹组织、协调指导和监督管理"⟩
theorem rule_2a31c16b0e0b_5 (x : Record) :
    assess check_2a31c16b0e0b_5 x = .missing ↔
      x.inScope check_2a31c16b0e0b_5.office check_2a31c16b0e0b_5.matter = .yes ∧
      allocation check_2a31c16b0e0b_5 x = .yes ∧ x.performed check_2a31c16b0e0b_5.office check_2a31c16b0e0b_5.matter = .no :=
  missing_iff _ _
example : tests check_2a31c16b0e0b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第八条（节选）　乡(镇)人民政府负责宅基地审批管理日常工作。
直接负责事项
-/
def check_c6a002628e8d_8 : Rule := ⟨.direct, "乡(镇)人民政府", "宅基地审批管理日常工作"⟩
theorem rule_c6a002628e8d_8 (x : Record) :
    assess check_c6a002628e8d_8 x = .missing ↔
      x.inScope check_c6a002628e8d_8.office check_c6a002628e8d_8.matter = .yes ∧
      allocation check_c6a002628e8d_8 x = .yes ∧ x.performed check_c6a002628e8d_8.office check_c6a002628e8d_8.matter = .no :=
  missing_iff _ _
example : tests check_c6a002628e8d_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十六条（节选）　乡(镇)人民政府规划建设办公室负责对农村自建房建筑活动进行管理,做好开工登记、竣工资料建档,对施工过程实施监督管理并提供技术服务。
直接负责事项
-/
def check_c6a002628e8d_16 : Rule := ⟨.direct, "乡(镇)人民政府规划建设办公室", "对农村自建房建筑活动进行管理,做好开工登记、竣工资料建档,对施工过程实施监督管理并提供技术服务"⟩
theorem rule_c6a002628e8d_16 (x : Record) :
    assess check_c6a002628e8d_16 x = .missing ↔
      x.inScope check_c6a002628e8d_16.office check_c6a002628e8d_16.matter = .yes ∧
      allocation check_c6a002628e8d_16 x = .yes ∧ x.performed check_c6a002628e8d_16.office check_c6a002628e8d_16.matter = .no :=
  missing_iff _ _
example : tests check_c6a002628e8d_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四条（节选）　市人民政府住房和城乡建设主管部门负责本市城市照明管理工作。
直接负责事项
-/
def check_d4a65dce4aa6_4 : Rule := ⟨.direct, "市人民政府住房和城乡建设主管部门", "本市城市照明管理工作"⟩
theorem rule_d4a65dce4aa6_4 (x : Record) :
    assess check_d4a65dce4aa6_4 x = .missing ↔
      x.inScope check_d4a65dce4aa6_4.office check_d4a65dce4aa6_4.matter = .yes ∧
      allocation check_d4a65dce4aa6_4 x = .yes ∧ x.performed check_d4a65dce4aa6_4.office check_d4a65dce4aa6_4.matter = .no :=
  missing_iff _ _
example : tests check_d4a65dce4aa6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第五条（节选）　市、县（区）人民政府其他部门根据各自职责，对大气污染防治实施监督管理。
职责分工事项
-/
def check_7d1c0d672e3e_5 : Rule := ⟨.allocated, "市、县（区）人民政府其他部门", "对大气污染防治实施监督管理"⟩
theorem rule_7d1c0d672e3e_5 (x : Record) :
    assess check_7d1c0d672e3e_5 x = .missing ↔
      x.inScope check_7d1c0d672e3e_5.office check_7d1c0d672e3e_5.matter = .yes ∧
      allocation check_7d1c0d672e3e_5 x = .yes ∧ x.performed check_7d1c0d672e3e_5.office check_7d1c0d672e3e_5.matter = .no :=
  missing_iff _ _
example : tests check_7d1c0d672e3e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十五条（节选）　县（区）人民政府负责本辖区内农村秸秆焚烧的监督管理工作。
直接负责事项
-/
def check_7d1c0d672e3e_35 : Rule := ⟨.direct, "县（区）人民政府", "本辖区内农村秸秆焚烧的监督管理工作"⟩
theorem rule_7d1c0d672e3e_35 (x : Record) :
    assess check_7d1c0d672e3e_35 x = .missing ↔
      x.inScope check_7d1c0d672e3e_35.office check_7d1c0d672e3e_35.matter = .yes ∧
      allocation check_7d1c0d672e3e_35 x = .yes ∧ x.performed check_7d1c0d672e3e_35.office check_7d1c0d672e3e_35.matter = .no :=
  missing_iff _ _
example : tests check_7d1c0d672e3e_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第五条（节选）　发展和改革、规划和自然资源、行政审批、财政、生态环境、水行政、市场监管、城市管理、交通运输、科学技术等部门以及园林、气象等机构应当按照各自职责做好海绵城市建设管理相关工作。
职责分工事项
-/
def check_f0ec535b201b_5 : Rule := ⟨.allocated, "发展和改革、规划和自然资源、行政审批、财政、生态环境、水行政、市场监管、城市管理、交通运输、科学技术等部门以及园林、气象等机构", "做好海绵城市建设管理相关工作"⟩
theorem rule_f0ec535b201b_5 (x : Record) :
    assess check_f0ec535b201b_5 x = .missing ↔
      x.inScope check_f0ec535b201b_5.office check_f0ec535b201b_5.matter = .yes ∧
      allocation check_f0ec535b201b_5 x = .yes ∧ x.performed check_f0ec535b201b_5.office check_f0ec535b201b_5.matter = .no :=
  missing_iff _ _
example : tests check_f0ec535b201b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第十八条（节选）　住房和城乡建设、规划和自然资源、市场监管等部门应当按照各自职责，加强对海绵城市建设工程原材料、工艺、施工质量、工程验收等方面的监督管理。
职责分工事项
-/
def check_f0ec535b201b_18 : Rule := ⟨.allocated, "住房和城乡建设、规划和自然资源、市场监管等部门", "加强对海绵城市建设工程原材料、工艺、施工质量、工程验收等方面的监督管理"⟩
theorem rule_f0ec535b201b_18 (x : Record) :
    assess check_f0ec535b201b_18 x = .missing ↔
      x.inScope check_f0ec535b201b_18.office check_f0ec535b201b_18.matter = .yes ∧
      allocation check_f0ec535b201b_18 x = .yes ∧ x.performed check_f0ec535b201b_18.office check_f0ec535b201b_18.matter = .no :=
  missing_iff _ _
example : tests check_f0ec535b201b_18 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十五条（节选）　财政主管部门负责海绵城市建设维护政府投入资金的保障与监督管理。
直接负责事项
-/
def check_f0ec535b201b_25 : Rule := ⟨.direct, "财政主管部门", "海绵城市建设维护政府投入资金的保障与监督管理"⟩
theorem rule_f0ec535b201b_25 (x : Record) :
    assess check_f0ec535b201b_25 x = .missing ↔
      x.inScope check_f0ec535b201b_25.office check_f0ec535b201b_25.matter = .yes ∧
      allocation check_f0ec535b201b_25 x = .yes ∧ x.performed check_f0ec535b201b_25.office check_f0ec535b201b_25.matter = .no :=
  missing_iff _ _
example : tests check_f0ec535b201b_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第五条（节选）　市、县（区）水行政主管部门负责辖区内水资源管理和河湖生态修复与保护的统一监督管理；
直接负责事项
-/
def check_c4f8107887d8_5 : Rule := ⟨.direct, "市、县（区）水行政主管部门", "辖区内水资源管理和河湖生态修复与保护的统一监督管理"⟩
theorem rule_c4f8107887d8_5 (x : Record) :
    assess check_c4f8107887d8_5 x = .missing ↔
      x.inScope check_c4f8107887d8_5.office check_c4f8107887d8_5.matter = .yes ∧
      allocation check_c4f8107887d8_5 x = .yes ∧ x.performed check_c4f8107887d8_5.office check_c4f8107887d8_5.matter = .no :=
  missing_iff _ _
example : tests check_c4f8107887d8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第六条（节选）　公安机关交通管理部门负责电动车登记和交通安全管理工作。
直接负责事项
-/
def check_f3ddab4cf500_6 : Rule := ⟨.direct, "公安机关交通管理部门", "电动车登记和交通安全管理工作"⟩
theorem rule_f3ddab4cf500_6 (x : Record) :
    assess check_f3ddab4cf500_6 x = .missing ↔
      x.inScope check_f3ddab4cf500_6.office check_f3ddab4cf500_6.matter = .yes ∧
      allocation check_f3ddab4cf500_6 x = .yes ∧ x.performed check_f3ddab4cf500_6.office check_f3ddab4cf500_6.matter = .no :=
  missing_iff _ _
example : tests check_f3ddab4cf500_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_c8d1b7493e21_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_c8d1b7493e21_5 (x : Record) :
    assess check_c8d1b7493e21_5 x = .missing ↔
      x.inScope check_c8d1b7493e21_5.office check_c8d1b7493e21_5.matter = .yes ∧
      allocation check_c8d1b7493e21_5 x = .yes ∧ x.performed check_c8d1b7493e21_5.office check_c8d1b7493e21_5.matter = .no :=
  missing_iff _ _
example : tests check_c8d1b7493e21_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第七条（节选）　生态环境主管部门负责辛安泉饮用水水源地保护区水污染防治的统一监督管理。
直接负责事项
-/
def check_2d76088cec0c_7 : Rule := ⟨.direct, "生态环境主管部门", "辛安泉饮用水水源地保护区水污染防治的统一监督管理"⟩
theorem rule_2d76088cec0c_7 (x : Record) :
    assess check_2d76088cec0c_7 x = .missing ↔
      x.inScope check_2d76088cec0c_7.office check_2d76088cec0c_7.matter = .yes ∧
      allocation check_2d76088cec0c_7 x = .yes ∧ x.performed check_2d76088cec0c_7.office check_2d76088cec0c_7.matter = .no :=
  missing_iff _ _
example : tests check_2d76088cec0c_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
