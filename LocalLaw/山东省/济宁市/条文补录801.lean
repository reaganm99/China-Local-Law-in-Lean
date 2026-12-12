import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第五条（节选）　农业农村主管部门负责本辖区农村人居环境治理的综合协调、组织推动和监督检查工作。
直接负责事项
-/
def check_83908b107ac3_5 : Rule := ⟨.direct, "农业农村主管部门", "本辖区农村人居环境治理的综合协调、组织推动和监督检查工作"⟩
theorem rule_83908b107ac3_5 (x : Record) :
    assess check_83908b107ac3_5 x = .missing ↔
      x.inScope check_83908b107ac3_5.office check_83908b107ac3_5.matter = .yes ∧
      allocation check_83908b107ac3_5 x = .yes ∧ x.performed check_83908b107ac3_5.office check_83908b107ac3_5.matter = .no :=
  missing_iff _ _
example : tests check_83908b107ac3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十一条（节选）　市人民政府负责全市农村人居环境治理规划的编制工作。
直接负责事项
-/
def check_83908b107ac3_11 : Rule := ⟨.direct, "市人民政府", "全市农村人居环境治理规划的编制工作"⟩
theorem rule_83908b107ac3_11 (x : Record) :
    assess check_83908b107ac3_11 x = .missing ↔
      x.inScope check_83908b107ac3_11.office check_83908b107ac3_11.matter = .yes ∧
      allocation check_83908b107ac3_11 x = .yes ∧ x.performed check_83908b107ac3_11.office check_83908b107ac3_11.matter = .no :=
  missing_iff _ _
example : tests check_83908b107ac3_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第六条（节选）　自然资源主管部门负责城市规划区外的古树名木保护管理工作；
直接负责事项
-/
def check_e692d64eda79_6 : Rule := ⟨.direct, "自然资源主管部门", "城市规划区外的古树名木保护管理工作"⟩
theorem rule_e692d64eda79_6 (x : Record) :
    assess check_e692d64eda79_6 x = .missing ↔
      x.inScope check_e692d64eda79_6.office check_e692d64eda79_6.matter = .yes ∧
      allocation check_e692d64eda79_6 x = .yes ∧ x.performed check_e692d64eda79_6.office check_e692d64eda79_6.matter = .no :=
  missing_iff _ _
example : tests check_e692d64eda79_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三条（节选）　县（市、区）人民政府城市绿化行政主管部门负责本辖区的城市绿化工作。
直接负责事项
-/
def check_ff61b9dc1ac9_3 : Rule := ⟨.direct, "县（市、区）人民政府城市绿化行政主管部门", "本辖区的城市绿化工作"⟩
theorem rule_ff61b9dc1ac9_3 (x : Record) :
    assess check_ff61b9dc1ac9_3 x = .missing ↔
      x.inScope check_ff61b9dc1ac9_3.office check_ff61b9dc1ac9_3.matter = .yes ∧
      allocation check_ff61b9dc1ac9_3 x = .yes ∧ x.performed check_ff61b9dc1ac9_3.office check_ff61b9dc1ac9_3.matter = .no :=
  missing_iff _ _
example : tests check_ff61b9dc1ac9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第五条（节选）　市、县（市、区）人民政府城市运行管理委员会负责组织、指导、协调、监督、考核城镇容貌和环境卫生管理工作。
直接负责事项
-/
def check_4142b0dcd456_5 : Rule := ⟨.direct, "市、县（市、区）人民政府城市运行管理委员会", "组织、指导、协调、监督、考核城镇容貌和环境卫生管理工作"⟩
theorem rule_4142b0dcd456_5 (x : Record) :
    assess check_4142b0dcd456_5 x = .missing ↔
      x.inScope check_4142b0dcd456_5.office check_4142b0dcd456_5.matter = .yes ∧
      allocation check_4142b0dcd456_5 x = .yes ∧ x.performed check_4142b0dcd456_5.office check_4142b0dcd456_5.matter = .no :=
  missing_iff _ _
example : tests check_4142b0dcd456_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36
原文节选
第十四条（节选）　市工业和信息化主管部门负责指导督促工业领域重点高耗煤行业淘汰落后产能任务的分解落实。
直接负责事项
-/
def check_66b0fbec1776_14 : Rule := ⟨.direct, "市工业和信息化主管部门", "指导督促工业领域重点高耗煤行业淘汰落后产能任务的分解落实"⟩
theorem rule_66b0fbec1776_14 (x : Record) :
    assess check_66b0fbec1776_14 x = .missing ↔
      x.inScope check_66b0fbec1776_14.office check_66b0fbec1776_14.matter = .yes ∧
      allocation check_66b0fbec1776_14 x = .yes ∧ x.performed check_66b0fbec1776_14.office check_66b0fbec1776_14.matter = .no :=
  missing_iff _ _
example : tests check_66b0fbec1776_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十七条（节选）　县（市、区）人民政府负责实施辖区内港口资源整合。
直接负责事项
-/
def check_461c8651c8b6_27 : Rule := ⟨.direct, "县（市、区）人民政府", "实施辖区内港口资源整合"⟩
theorem rule_461c8651c8b6_27 (x : Record) :
    assess check_461c8651c8b6_27 x = .missing ↔
      x.inScope check_461c8651c8b6_27.office check_461c8651c8b6_27.matter = .yes ∧
      allocation check_461c8651c8b6_27 x = .yes ∧ x.performed check_461c8651c8b6_27.office check_461c8651c8b6_27.matter = .no :=
  missing_iff _ _
example : tests check_461c8651c8b6_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第五条（节选）　城乡水务主管部门负责河湖名录内大运河水系治理、水资源配置、防洪排涝等工作。
直接负责事项
-/
def check_1f90e138c4ab_5 : Rule := ⟨.direct, "城乡水务主管部门", "河湖名录内大运河水系治理、水资源配置、防洪排涝等工作"⟩
theorem rule_1f90e138c4ab_5 (x : Record) :
    assess check_1f90e138c4ab_5 x = .missing ↔
      x.inScope check_1f90e138c4ab_5.office check_1f90e138c4ab_5.matter = .yes ∧
      allocation check_1f90e138c4ab_5 x = .yes ∧ x.performed check_1f90e138c4ab_5.office check_1f90e138c4ab_5.matter = .no :=
  missing_iff _ _
example : tests check_1f90e138c4ab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第六条（节选）　市、县（市、区）人民政府文物行政部门负责对本行政区域内的文物保护实施监督管理。
直接负责事项
-/
def check_7ab21dc29727_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文物行政部门", "对本行政区域内的文物保护实施监督管理"⟩
theorem rule_7ab21dc29727_6 (x : Record) :
    assess check_7ab21dc29727_6 x = .missing ↔
      x.inScope check_7ab21dc29727_6.office check_7ab21dc29727_6.matter = .yes ∧
      allocation check_7ab21dc29727_6 x = .yes ∧ x.performed check_7ab21dc29727_6.office check_7ab21dc29727_6.matter = .no :=
  missing_iff _ _
example : tests check_7ab21dc29727_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十三条（节选）　城乡水务主管部门负责会同有关部门编制水资源保护规划、城镇和农村排水及生活污水处理规划；
直接负责事项
-/
def check_037a28b8c8f0_13 : Rule := ⟨.direct, "城乡水务主管部门", "会同有关部门编制水资源保护规划、城镇和农村排水及生活污水处理规划"⟩
theorem rule_037a28b8c8f0_13 (x : Record) :
    assess check_037a28b8c8f0_13 x = .missing ↔
      x.inScope check_037a28b8c8f0_13.office check_037a28b8c8f0_13.matter = .yes ∧
      allocation check_037a28b8c8f0_13 x = .yes ∧ x.performed check_037a28b8c8f0_13.office check_037a28b8c8f0_13.matter = .no :=
  missing_iff _ _
example : tests check_037a28b8c8f0_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第十九条（节选）　发展和改革、公安、市场监督管理、应急等有关部门在各自职责范围内，做好水环境保护相关工作。
职责分工事项
-/
def check_037a28b8c8f0_19 : Rule := ⟨.allocated, "发展和改革、公安、市场监督管理、应急等有关部门", "做好水环境保护相关工作"⟩
theorem rule_037a28b8c8f0_19 (x : Record) :
    assess check_037a28b8c8f0_19 x = .missing ↔
      x.inScope check_037a28b8c8f0_19.office check_037a28b8c8f0_19.matter = .yes ∧
      allocation check_037a28b8c8f0_19 x = .yes ∧ x.performed check_037a28b8c8f0_19.office check_037a28b8c8f0_19.matter = .no :=
  missing_iff _ _
example : tests check_037a28b8c8f0_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第八条（节选）　沿河县（市、区）人民政府水务部门负责所辖河段的河道管理、防汛责任落实、市人民政府城乡水务部门委托的行政执法等工作；
直接负责事项
-/
def check_e4bb4907277a_8 : Rule := ⟨.direct, "沿河县（市、区）人民政府水务部门", "所辖河段的河道管理、防汛责任落实、市人民政府城乡水务部门委托的行政执法等工作"⟩
theorem rule_e4bb4907277a_8 (x : Record) :
    assess check_e4bb4907277a_8 x = .missing ↔
      x.inScope check_e4bb4907277a_8.office check_e4bb4907277a_8.matter = .yes ∧
      allocation check_e4bb4907277a_8 x = .yes ∧ x.performed check_e4bb4907277a_8.office check_e4bb4907277a_8.matter = .no :=
  missing_iff _ _
example : tests check_e4bb4907277a_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第六条（节选）　市、县（市、区）人民政府自然资源主管部门负责湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态修复等工作。
直接负责事项
-/
def check_868d250f2187_6 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源主管部门", "湿地资源及其开发利用的监督管理、湿地保护规划的编制、湿地生态修复等工作"⟩
theorem rule_868d250f2187_6 (x : Record) :
    assess check_868d250f2187_6 x = .missing ↔
      x.inScope check_868d250f2187_6.office check_868d250f2187_6.matter = .yes ∧
      allocation check_868d250f2187_6 x = .yes ∧ x.performed check_868d250f2187_6.office check_868d250f2187_6.matter = .no :=
  missing_iff _ _
example : tests check_868d250f2187_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第四条（节选）　公安部门负责燃放烟花爆竹的公共安全监督管理工作。
直接负责事项
-/
def check_99903a929475_4 : Rule := ⟨.direct, "公安部门", "燃放烟花爆竹的公共安全监督管理工作"⟩
theorem rule_99903a929475_4 (x : Record) :
    assess check_99903a929475_4 x = .missing ↔
      x.inScope check_99903a929475_4.office check_99903a929475_4.matter = .yes ∧
      allocation check_99903a929475_4 x = .yes ∧ x.performed check_99903a929475_4.office check_99903a929475_4.matter = .no :=
  missing_iff _ _
example : tests check_99903a929475_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第五条（节选）　街道办事处、乡镇人民政府负责辖区内物业管理活动的指导、协调和有关监督管理工作。
直接负责事项
-/
def check_c8b7975faa86_5 : Rule := ⟨.direct, "街道办事处、乡镇人民政府", "辖区内物业管理活动的指导、协调和有关监督管理工作"⟩
theorem rule_c8b7975faa86_5 (x : Record) :
    assess check_c8b7975faa86_5 x = .missing ↔
      x.inScope check_c8b7975faa86_5.office check_c8b7975faa86_5.matter = .yes ∧
      allocation check_c8b7975faa86_5 x = .yes ∧ x.performed check_c8b7975faa86_5.office check_c8b7975faa86_5.matter = .no :=
  missing_iff _ _
example : tests check_c8b7975faa86_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第四条（节选）　市、县（市、区）人民政府特种设备安全监督管理部门负责本行政区域内电梯安全的监督管理。
直接负责事项
-/
def check_a42c22527636_4 : Rule := ⟨.direct, "市、县（市、区）人民政府特种设备安全监督管理部门", "本行政区域内电梯安全的监督管理"⟩
theorem rule_a42c22527636_4 (x : Record) :
    assess check_a42c22527636_4 x = .missing ↔
      x.inScope check_a42c22527636_4.office check_a42c22527636_4.matter = .yes ∧
      allocation check_a42c22527636_4 x = .yes ∧ x.performed check_a42c22527636_4.office check_a42c22527636_4.matter = .no :=
  missing_iff _ _
example : tests check_a42c22527636_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第七条（节选）　市、县（市、区）人民政府水行政主管部门负责本行政区域内节约用水的统一管理和监督检查工作。
直接负责事项
-/
def check_3cd031aac6db_7 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "本行政区域内节约用水的统一管理和监督检查工作"⟩
theorem rule_3cd031aac6db_7 (x : Record) :
    assess check_3cd031aac6db_7 x = .missing ↔
      x.inScope check_3cd031aac6db_7.office check_3cd031aac6db_7.matter = .yes ∧
      allocation check_3cd031aac6db_7 x = .yes ∧ x.performed check_3cd031aac6db_7.office check_3cd031aac6db_7.matter = .no :=
  missing_iff _ _
example : tests check_3cd031aac6db_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
