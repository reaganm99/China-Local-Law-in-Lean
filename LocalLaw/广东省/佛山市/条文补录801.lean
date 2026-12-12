import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五条（节选）　区人民政府住房城乡建设主管部门负责物业管理区域备案、物业服务人和从业人员的监督管理；
直接负责事项
-/
def check_d79d5dd38fd4_5 : Rule := ⟨.direct, "区人民政府住房城乡建设主管部门", "物业管理区域备案、物业服务人和从业人员的监督管理"⟩
theorem rule_d79d5dd38fd4_5 (x : Record) :
    assess check_d79d5dd38fd4_5 x = .missing ↔
      x.inScope check_d79d5dd38fd4_5.office check_d79d5dd38fd4_5.matter = .yes ∧
      allocation check_d79d5dd38fd4_5 x = .yes ∧ x.performed check_d79d5dd38fd4_5.office check_d79d5dd38fd4_5.matter = .no :=
  missing_iff _ _
example : tests check_d79d5dd38fd4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六条（节选）　市场监督管理部门负责物业管理区域内电梯等特种设备安全等方面的监督管理；
直接负责事项
-/
def check_d79d5dd38fd4_6 : Rule := ⟨.direct, "市场监督管理部门", "物业管理区域内电梯等特种设备安全等方面的监督管理"⟩
theorem rule_d79d5dd38fd4_6 (x : Record) :
    assess check_d79d5dd38fd4_6 x = .missing ↔
      x.inScope check_d79d5dd38fd4_6.office check_d79d5dd38fd4_6.matter = .yes ∧
      allocation check_d79d5dd38fd4_6 x = .yes ∧ x.performed check_d79d5dd38fd4_6.office check_d79d5dd38fd4_6.matter = .no :=
  missing_iff _ _
example : tests check_d79d5dd38fd4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第五条（节选）　区人民政府民政部门负责组织实施本行政区域内养老服务工作。
直接负责事项
-/
def check_cb2e96c044b7_5 : Rule := ⟨.direct, "区人民政府民政部门", "组织实施本行政区域内养老服务工作"⟩
theorem rule_cb2e96c044b7_5 (x : Record) :
    assess check_cb2e96c044b7_5 x = .missing ↔
      x.inScope check_cb2e96c044b7_5.office check_cb2e96c044b7_5.matter = .yes ∧
      allocation check_cb2e96c044b7_5 x = .yes ∧ x.performed check_cb2e96c044b7_5.office check_cb2e96c044b7_5.matter = .no :=
  missing_iff _ _
example : tests check_cb2e96c044b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第十二条（节选）　市人民代表大会有关的专门委员会在各自职责范围内组织实施。
职责分工事项
-/
def check_2dca31dee04a_12 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会", "组织实施"⟩
theorem rule_2dca31dee04a_12 (x : Record) :
    assess check_2dca31dee04a_12 x = .missing ↔
      x.inScope check_2dca31dee04a_12.office check_2dca31dee04a_12.matter = .yes ∧
      allocation check_2dca31dee04a_12 x = .yes ∧ x.performed check_2dca31dee04a_12.office check_2dca31dee04a_12.matter = .no :=
  missing_iff _ _
example : tests check_2dca31dee04a_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四条（节选）　区人民政府负责本行政区域内历史文化街区和历史建筑的保护管理。
直接负责事项
-/
def check_998ca2410280_4 : Rule := ⟨.direct, "区人民政府", "本行政区域内历史文化街区和历史建筑的保护管理"⟩
theorem rule_998ca2410280_4 (x : Record) :
    assess check_998ca2410280_4 x = .missing ↔
      x.inScope check_998ca2410280_4.office check_998ca2410280_4.matter = .yes ∧
      allocation check_998ca2410280_4 x = .yes ∧ x.performed check_998ca2410280_4.office check_998ca2410280_4.matter = .no :=
  missing_iff _ _
example : tests check_998ca2410280_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第五条（节选）　城市管理和综合执法主管部门负责历史文化街区和历史建筑的执法等工作。
直接负责事项
-/
def check_998ca2410280_5 : Rule := ⟨.direct, "城市管理和综合执法主管部门", "历史文化街区和历史建筑的执法等工作"⟩
theorem rule_998ca2410280_5 (x : Record) :
    assess check_998ca2410280_5 x = .missing ↔
      x.inScope check_998ca2410280_5.office check_998ca2410280_5.matter = .yes ∧
      allocation check_998ca2410280_5 x = .yes ∧ x.performed check_998ca2410280_5.office check_998ca2410280_5.matter = .no :=
  missing_iff _ _
example : tests check_998ca2410280_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a
原文节选
第五条（节选）　发展改革、工业和信息化、公安、自然资源、城市管理和综合执法、交通运输、商务、应急管理、市场监督管理、政务服务数据管理等部门在各自职责范围内负责工业固体废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_db5909ecc6ec_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、自然资源、城市管理和综合执法、交通运输、商务、应急管理、市场监督管理、政务服务数据管理等部门", "负责工业固体废物污染环境防治的监督管理工作"⟩
theorem rule_db5909ecc6ec_5 (x : Record) :
    assess check_db5909ecc6ec_5 x = .missing ↔
      x.inScope check_db5909ecc6ec_5.office check_db5909ecc6ec_5.matter = .yes ∧
      allocation check_db5909ecc6ec_5 x = .yes ∧ x.performed check_db5909ecc6ec_5.office check_db5909ecc6ec_5.matter = .no :=
  missing_iff _ _
example : tests check_db5909ecc6ec_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第五条（节选）　轨道交通主管部门负责对轨道交通建设和拆除工程等施工活动、轨道交通工程建设用地扬尘污染防治的监督管理工作。
直接负责事项
-/
def check_c1a3000fc9b2_5 : Rule := ⟨.direct, "轨道交通主管部门", "对轨道交通建设和拆除工程等施工活动、轨道交通工程建设用地扬尘污染防治的监督管理工作"⟩
theorem rule_c1a3000fc9b2_5 (x : Record) :
    assess check_c1a3000fc9b2_5 x = .missing ↔
      x.inScope check_c1a3000fc9b2_5.office check_c1a3000fc9b2_5.matter = .yes ∧
      allocation check_c1a3000fc9b2_5 x = .yes ∧ x.performed check_c1a3000fc9b2_5.office check_c1a3000fc9b2_5.matter = .no :=
  missing_iff _ _
example : tests check_c1a3000fc9b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第五条（节选）　发展和改革、自然资源、住房和城乡建设、生态环境、交通运输等有关部门按照各自职责，协同做好排水的监督管理工作。
职责分工事项
-/
def check_a285240b510d_5 : Rule := ⟨.allocated, "发展和改革、自然资源、住房和城乡建设、生态环境、交通运输等有关部门", "协同做好排水的监督管理工作"⟩
theorem rule_a285240b510d_5 (x : Record) :
    assess check_a285240b510d_5 x = .missing ↔
      x.inScope check_a285240b510d_5.office check_a285240b510d_5.matter = .yes ∧
      allocation check_a285240b510d_5 x = .yes ∧ x.performed check_a285240b510d_5.office check_a285240b510d_5.matter = .no :=
  missing_iff _ _
example : tests check_a285240b510d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第五条（节选）　市、区精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的组织协调和督促检查等工作。
直接负责事项
-/
def check_8449a2a20fc1_5 : Rule := ⟨.direct, "市、区精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的组织协调和督促检查等工作"⟩
theorem rule_8449a2a20fc1_5 (x : Record) :
    assess check_8449a2a20fc1_5 x = .missing ↔
      x.inScope check_8449a2a20fc1_5.office check_8449a2a20fc1_5.matter = .yes ∧
      allocation check_8449a2a20fc1_5 x = .yes ∧ x.performed check_8449a2a20fc1_5.office check_8449a2a20fc1_5.matter = .no :=
  missing_iff _ _
example : tests check_8449a2a20fc1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第七条（节选）　生态环境主管部门负责本行政区域内河涌水污染防治工作的监督管理；
直接负责事项
-/
def check_a0cb29cc9591_7 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内河涌水污染防治工作的监督管理"⟩
theorem rule_a0cb29cc9591_7 (x : Record) :
    assess check_a0cb29cc9591_7 x = .missing ↔
      x.inScope check_a0cb29cc9591_7.office check_a0cb29cc9591_7.matter = .yes ∧
      allocation check_a0cb29cc9591_7 x = .yes ∧ x.performed check_a0cb29cc9591_7.office check_a0cb29cc9591_7.matter = .no :=
  missing_iff _ _
example : tests check_a0cb29cc9591_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第三条（节选）　城市管理和综合执法部门负责本市的窨井盖安全管理的统筹、监督和考核工作；
直接负责事项
-/
def check_180ad57e456b_3 : Rule := ⟨.direct, "城市管理和综合执法部门", "本市的窨井盖安全管理的统筹、监督和考核工作"⟩
theorem rule_180ad57e456b_3 (x : Record) :
    assess check_180ad57e456b_3 x = .missing ↔
      x.inScope check_180ad57e456b_3.office check_180ad57e456b_3.matter = .yes ∧
      allocation check_180ad57e456b_3 x = .yes ∧ x.performed check_180ad57e456b_3.office check_180ad57e456b_3.matter = .no :=
  missing_iff _ _
example : tests check_180ad57e456b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市经营性自建房使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e
原文节选
第四条（节选）　农业农村部门负责农村宅基地用地改革和管理工作。
直接负责事项
-/
def check_e9b4d559a1b3_4 : Rule := ⟨.direct, "农业农村部门", "农村宅基地用地改革和管理工作"⟩
theorem rule_e9b4d559a1b3_4 (x : Record) :
    assess check_e9b4d559a1b3_4 x = .missing ↔
      x.inScope check_e9b4d559a1b3_4.office check_e9b4d559a1b3_4.matter = .yes ∧
      allocation check_e9b4d559a1b3_4 x = .yes ∧ x.performed check_e9b4d559a1b3_4.office check_e9b4d559a1b3_4.matter = .no :=
  missing_iff _ _
example : tests check_e9b4d559a1b3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第四条（节选）　市、区人民政府政务服务数据行政主管部门负责统筹非本市户籍人口信息的整合、共享和应用工作。
直接负责事项
-/
def check_3f45855cd70b_4 : Rule := ⟨.direct, "市、区人民政府政务服务数据行政主管部门", "统筹非本市户籍人口信息的整合、共享和应用工作"⟩
theorem rule_3f45855cd70b_4 (x : Record) :
    assess check_3f45855cd70b_4 x = .missing ↔
      x.inScope check_3f45855cd70b_4.office check_3f45855cd70b_4.matter = .yes ∧
      allocation check_3f45855cd70b_4 x = .yes ∧ x.performed check_3f45855cd70b_4.office check_3f45855cd70b_4.matter = .no :=
  missing_iff _ _
example : tests check_3f45855cd70b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
