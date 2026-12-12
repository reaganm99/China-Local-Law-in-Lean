import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第四条（节选）　县、区人民政府办公室负责辖区内市民服务热线工作的管理与协调。
直接负责事项
-/
def check_55188a4fd589_4 : Rule := ⟨.direct, "县、区人民政府办公室", "辖区内市民服务热线工作的管理与协调"⟩
theorem rule_55188a4fd589_4 (x : Record) :
    assess check_55188a4fd589_4 x = .missing ↔
      x.inScope check_55188a4fd589_4.office check_55188a4fd589_4.matter = .yes ∧
      allocation check_55188a4fd589_4 x = .yes ∧ x.performed check_55188a4fd589_4.office check_55188a4fd589_4.matter = .no :=
  missing_iff _ _
example : tests check_55188a4fd589_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第三条（节选）　市、县(市、区)乡镇企业行政管理部门负责本行政区域内乡镇企业发展的规划、协调、监督和服务。
直接负责事项
-/
def check_e36ff1fd41be_3 : Rule := ⟨.direct, "市、县(市、区)乡镇企业行政管理部门", "本行政区域内乡镇企业发展的规划、协调、监督和服务"⟩
theorem rule_e36ff1fd41be_3 (x : Record) :
    assess check_e36ff1fd41be_3 x = .missing ↔
      x.inScope check_e36ff1fd41be_3.office check_e36ff1fd41be_3.matter = .yes ∧
      allocation check_e36ff1fd41be_3 x = .yes ∧ x.performed check_e36ff1fd41be_3.office check_e36ff1fd41be_3.matter = .no :=
  missing_iff _ _
example : tests check_e36ff1fd41be_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第五条（节选）　市、区县工业和信息化部门负责促进企业技术进步工作的指导、协调、服务和管理。
直接负责事项
-/
def check_0a7fa5f7b162_5 : Rule := ⟨.direct, "市、区县工业和信息化部门", "促进企业技术进步工作的指导、协调、服务和管理"⟩
theorem rule_0a7fa5f7b162_5 (x : Record) :
    assess check_0a7fa5f7b162_5 x = .missing ↔
      x.inScope check_0a7fa5f7b162_5.office check_0a7fa5f7b162_5.matter = .yes ∧
      allocation check_0a7fa5f7b162_5 x = .yes ∧ x.performed check_0a7fa5f7b162_5.office check_0a7fa5f7b162_5.matter = .no :=
  missing_iff _ _
example : tests check_0a7fa5f7b162_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第五条（节选）　政府有关部门应当按照各自职责做好残疾人工作。
职责分工事项
-/
def check_1f90cda263ef_5 : Rule := ⟨.allocated, "政府有关部门", "做好残疾人工作"⟩
theorem rule_1f90cda263ef_5 (x : Record) :
    assess check_1f90cda263ef_5 x = .missing ↔
      x.inScope check_1f90cda263ef_5.office check_1f90cda263ef_5.matter = .yes ∧
      allocation check_1f90cda263ef_5 x = .yes ∧ x.performed check_1f90cda263ef_5.office check_1f90cda263ef_5.matter = .no :=
  missing_iff _ _
example : tests check_1f90cda263ef_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第五条（节选）　自然资源和规划部门负责停车规划管理和用地保障工作。
直接负责事项
-/
def check_097c51d32d21_5 : Rule := ⟨.direct, "自然资源和规划部门", "停车规划管理和用地保障工作"⟩
theorem rule_097c51d32d21_5 (x : Record) :
    assess check_097c51d32d21_5 x = .missing ↔
      x.inScope check_097c51d32d21_5.office check_097c51d32d21_5.matter = .yes ∧
      allocation check_097c51d32d21_5 x = .yes ∧ x.performed check_097c51d32d21_5.office check_097c51d32d21_5.matter = .no :=
  missing_iff _ _
example : tests check_097c51d32d21_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第七条（节选）　市交通运输主管部门负责全市农村公路工作的监督和指导。
直接负责事项
-/
def check_52e8080f99df_7 : Rule := ⟨.direct, "市交通运输主管部门", "全市农村公路工作的监督和指导"⟩
theorem rule_52e8080f99df_7 (x : Record) :
    assess check_52e8080f99df_7 x = .missing ↔
      x.inScope check_52e8080f99df_7.office check_52e8080f99df_7.matter = .yes ∧
      allocation check_52e8080f99df_7 x = .yes ∧ x.performed check_52e8080f99df_7.office check_52e8080f99df_7.matter = .no :=
  missing_iff _ _
example : tests check_52e8080f99df_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二十四条（节选）　县（市、区）农村公路主管部门负责本行政区域内农村公路的路政管理工作。
直接负责事项
-/
def check_52e8080f99df_24 : Rule := ⟨.direct, "县（市、区）农村公路主管部门", "本行政区域内农村公路的路政管理工作"⟩
theorem rule_52e8080f99df_24 (x : Record) :
    assess check_52e8080f99df_24 x = .missing ↔
      x.inScope check_52e8080f99df_24.office check_52e8080f99df_24.matter = .yes ∧
      allocation check_52e8080f99df_24 x = .yes ∧ x.performed check_52e8080f99df_24.office check_52e8080f99df_24.matter = .no :=
  missing_iff _ _
example : tests check_52e8080f99df_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第六条（节选）　市、县（市、区）成人教育行政管理部门负责本行政区域内农村成人教育工作的统一管理。
直接负责事项
-/
def check_90ac9de26bfd_6 : Rule := ⟨.direct, "市、县（市、区）成人教育行政管理部门", "本行政区域内农村成人教育工作的统一管理"⟩
theorem rule_90ac9de26bfd_6 (x : Record) :
    assess check_90ac9de26bfd_6 x = .missing ↔
      x.inScope check_90ac9de26bfd_6.office check_90ac9de26bfd_6.matter = .yes ∧
      allocation check_90ac9de26bfd_6 x = .yes ∧ x.performed check_90ac9de26bfd_6.office check_90ac9de26bfd_6.matter = .no :=
  missing_iff _ _
example : tests check_90ac9de26bfd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第五条（节选）　市文物主管部门负责指导历史文化名城、名镇、名村、历史文化街区和传统风貌区范围内的不可移动文物、地下文物保护区的保护和监督管理工作。
直接负责事项
-/
def check_bf198918c95b_5 : Rule := ⟨.direct, "市文物主管部门", "指导历史文化名城、名镇、名村、历史文化街区和传统风貌区范围内的不可移动文物、地下文物保护区的保护和监督管理工作"⟩
theorem rule_bf198918c95b_5 (x : Record) :
    assess check_bf198918c95b_5 x = .missing ↔
      x.inScope check_bf198918c95b_5.office check_bf198918c95b_5.matter = .yes ∧
      allocation check_bf198918c95b_5 x = .yes ∧ x.performed check_bf198918c95b_5.office check_bf198918c95b_5.matter = .no :=
  missing_iff _ _
example : tests check_bf198918c95b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第四条（节选）　县（市、区）人民政府民政部门负责本辖区内的地名管理工作。
直接负责事项
-/
def check_d29f06259dff_4 : Rule := ⟨.direct, "县（市、区）人民政府民政部门", "本辖区内的地名管理工作"⟩
theorem rule_d29f06259dff_4 (x : Record) :
    assess check_d29f06259dff_4 x = .missing ↔
      x.inScope check_d29f06259dff_4.office check_d29f06259dff_4.matter = .yes ∧
      allocation check_d29f06259dff_4 x = .yes ∧ x.performed check_d29f06259dff_4.office check_d29f06259dff_4.matter = .no :=
  missing_iff _ _
example : tests check_d29f06259dff_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五条（节选）　市、县人民政府负责组织领导本行政区域内的城乡规划工作。
直接负责事项
-/
def check_e171b07aa5df_5 : Rule := ⟨.direct, "市、县人民政府", "组织领导本行政区域内的城乡规划工作"⟩
theorem rule_e171b07aa5df_5 (x : Record) :
    assess check_e171b07aa5df_5 x = .missing ↔
      x.inScope check_e171b07aa5df_5.office check_e171b07aa5df_5.matter = .yes ∧
      allocation check_e171b07aa5df_5 x = .yes ∧ x.performed check_e171b07aa5df_5.office check_e171b07aa5df_5.matter = .no :=
  missing_iff _ _
example : tests check_e171b07aa5df_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第三条（节选）　市供水主管部门负责本市城市供水水源的开发、利用、保护、管理以及城市供水的行业监管工作。
直接负责事项
-/
def check_9af1d8333214_3 : Rule := ⟨.direct, "市供水主管部门", "本市城市供水水源的开发、利用、保护、管理以及城市供水的行业监管工作"⟩
theorem rule_9af1d8333214_3 (x : Record) :
    assess check_9af1d8333214_3 x = .missing ↔
      x.inScope check_9af1d8333214_3.office check_9af1d8333214_3.matter = .yes ∧
      allocation check_9af1d8333214_3 x = .yes ∧ x.performed check_9af1d8333214_3.office check_9af1d8333214_3.matter = .no :=
  missing_iff _ _
example : tests check_9af1d8333214_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第五条（节选）　人民政府有关部门应当按照各自职责做好城市公共交通管理工作。
职责分工事项
-/
def check_480ef3e46de0_5 : Rule := ⟨.allocated, "人民政府有关部门", "做好城市公共交通管理工作"⟩
theorem rule_480ef3e46de0_5 (x : Record) :
    assess check_480ef3e46de0_5 x = .missing ↔
      x.inScope check_480ef3e46de0_5.office check_480ef3e46de0_5.matter = .yes ∧
      allocation check_480ef3e46de0_5 x = .yes ∧ x.performed check_480ef3e46de0_5.office check_480ef3e46de0_5.matter = .no :=
  missing_iff _ _
example : tests check_480ef3e46de0_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第五条（节选）　市城市管理主管部门负责本市城市市容管理工作。
直接负责事项
-/
def check_62465ef20e47_5 : Rule := ⟨.direct, "市城市管理主管部门", "本市城市市容管理工作"⟩
theorem rule_62465ef20e47_5 (x : Record) :
    assess check_62465ef20e47_5 x = .missing ↔
      x.inScope check_62465ef20e47_5.office check_62465ef20e47_5.matter = .yes ∧
      allocation check_62465ef20e47_5 x = .yes ∧ x.performed check_62465ef20e47_5.office check_62465ef20e47_5.matter = .no :=
  missing_iff _ _
example : tests check_62465ef20e47_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第四条（节选）　市城乡建设主管部门负责本市城建档案的统一管理工作。
直接负责事项
-/
def check_5c7b1c73ca37_4 : Rule := ⟨.direct, "市城乡建设主管部门", "本市城建档案的统一管理工作"⟩
theorem rule_5c7b1c73ca37_4 (x : Record) :
    assess check_5c7b1c73ca37_4 x = .missing ↔
      x.inScope check_5c7b1c73ca37_4.office check_5c7b1c73ca37_4.matter = .yes ∧
      allocation check_5c7b1c73ca37_4 x = .yes ∧ x.performed check_5c7b1c73ca37_4.office check_5c7b1c73ca37_4.matter = .no :=
  missing_iff _ _
example : tests check_5c7b1c73ca37_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35511e9608c2
原文节选
第五条（节选）　自然资源和规划部门负责研究制定城市更新有关国土空间规划、土地、不动产登记等支持政策。
直接负责事项
-/
def check_ee104240cedd_5 : Rule := ⟨.direct, "自然资源和规划部门", "研究制定城市更新有关国土空间规划、土地、不动产登记等支持政策"⟩
theorem rule_ee104240cedd_5 (x : Record) :
    assess check_ee104240cedd_5 x = .missing ↔
      x.inScope check_ee104240cedd_5.office check_ee104240cedd_5.matter = .yes ∧
      allocation check_ee104240cedd_5 x = .yes ∧ x.performed check_ee104240cedd_5.office check_ee104240cedd_5.matter = .no :=
  missing_iff _ _
example : tests check_ee104240cedd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市道路井盖设施管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eed4e32ea3
原文节选
第三条（节选）　市市政公用事业管理部门负责本市井盖设施的监督管理和本规定的组织实施。
直接负责事项
-/
def check_50cc0b53432a_3 : Rule := ⟨.direct, "市市政公用事业管理部门", "本市井盖设施的监督管理和本规定的组织实施"⟩
theorem rule_50cc0b53432a_3 (x : Record) :
    assess check_50cc0b53432a_3 x = .missing ↔
      x.inScope check_50cc0b53432a_3.office check_50cc0b53432a_3.matter = .yes ∧
      allocation check_50cc0b53432a_3 x = .yes ∧ x.performed check_50cc0b53432a_3.office check_50cc0b53432a_3.matter = .no :=
  missing_iff _ _
example : tests check_50cc0b53432a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第四条（节选）　市人民政府有关部门应当按照各自的职责，协同供热主管部门做好城市集中供热管理工作。
职责分工事项
-/
def check_85792f03d51e_4 : Rule := ⟨.allocated, "市人民政府有关部门", "协同供热主管部门做好城市集中供热管理工作"⟩
theorem rule_85792f03d51e_4 (x : Record) :
    assess check_85792f03d51e_4 x = .missing ↔
      x.inScope check_85792f03d51e_4.office check_85792f03d51e_4.matter = .yes ∧
      allocation check_85792f03d51e_4 x = .yes ∧ x.performed check_85792f03d51e_4.office check_85792f03d51e_4.matter = .no :=
  missing_iff _ _
example : tests check_85792f03d51e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第六条（节选）　国土资源主管部门负责山体保护的监督管理。
直接负责事项
-/
def check_f1add642c296_6 : Rule := ⟨.direct, "国土资源主管部门", "山体保护的监督管理"⟩
theorem rule_f1add642c296_6 (x : Record) :
    assess check_f1add642c296_6 x = .missing ↔
      x.inScope check_f1add642c296_6.office check_f1add642c296_6.matter = .yes ∧
      allocation check_f1add642c296_6 x = .yes ∧ x.performed check_f1add642c296_6.office check_f1add642c296_6.matter = .no :=
  missing_iff _ _
example : tests check_f1add642c296_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五条（节选）　市市政设施主管部门负责全市市政设施的统一监督管理。
直接负责事项
-/
def check_1d68ba7b3e30_5 : Rule := ⟨.direct, "市市政设施主管部门", "全市市政设施的统一监督管理"⟩
theorem rule_1d68ba7b3e30_5 (x : Record) :
    assess check_1d68ba7b3e30_5 x = .missing ↔
      x.inScope check_1d68ba7b3e30_5.office check_1d68ba7b3e30_5.matter = .yes ∧
      allocation check_1d68ba7b3e30_5 x = .yes ∧ x.performed check_1d68ba7b3e30_5.office check_1d68ba7b3e30_5.matter = .no :=
  missing_iff _ _
example : tests check_1d68ba7b3e30_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第五条（节选）　市城市管理部门负责全市户外广告和牌匾标识设置的监督管理。
直接负责事项
-/
def check_3dd15d4afca7_5 : Rule := ⟨.direct, "市城市管理部门", "全市户外广告和牌匾标识设置的监督管理"⟩
theorem rule_3dd15d4afca7_5 (x : Record) :
    assess check_3dd15d4afca7_5 x = .missing ↔
      x.inScope check_3dd15d4afca7_5.office check_3dd15d4afca7_5.matter = .yes ∧
      allocation check_3dd15d4afca7_5 x = .yes ∧ x.performed check_3dd15d4afca7_5.office check_3dd15d4afca7_5.matter = .no :=
  missing_iff _ _
example : tests check_3dd15d4afca7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第四条（节选）　县（市）房产行政主管部门负责本行政区域内的房屋登记工作。
直接负责事项
-/
def check_94a182d77e32_4 : Rule := ⟨.direct, "县（市）房产行政主管部门", "本行政区域内的房屋登记工作"⟩
theorem rule_94a182d77e32_4 (x : Record) :
    assess check_94a182d77e32_4 x = .missing ↔
      x.inScope check_94a182d77e32_4.office check_94a182d77e32_4.matter = .yes ∧
      allocation check_94a182d77e32_4 x = .yes ∧ x.performed check_94a182d77e32_4.office check_94a182d77e32_4.matter = .no :=
  missing_iff _ _
example : tests check_94a182d77e32_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第三条（节选）　市、县（市、区）、乡（镇）人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_6c4074b13540_3 : Rule := ⟨.direct, "市、县（市、区）、乡（镇）人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_6c4074b13540_3 (x : Record) :
    assess check_6c4074b13540_3 x = .missing ↔
      x.inScope check_6c4074b13540_3.office check_6c4074b13540_3.matter = .yes ∧
      allocation check_6c4074b13540_3 x = .yes ∧ x.performed check_6c4074b13540_3.office check_6c4074b13540_3.matter = .no :=
  missing_iff _ _
example : tests check_6c4074b13540_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市既有多层住宅增设电梯规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f02ce8313ecb
原文节选
第四条（节选）　镇人民政府、街道办事处、社区居民委员会负责既有多层住宅增设电梯的相关政策宣传和纠纷协调等工作。
直接负责事项
-/
def check_42993a6cb260_4 : Rule := ⟨.direct, "镇人民政府、街道办事处、社区居民委员会", "既有多层住宅增设电梯的相关政策宣传和纠纷协调等工作"⟩
theorem rule_42993a6cb260_4 (x : Record) :
    assess check_42993a6cb260_4 x = .missing ↔
      x.inScope check_42993a6cb260_4.office check_42993a6cb260_4.matter = .yes ∧
      allocation check_42993a6cb260_4 x = .yes ∧ x.performed check_42993a6cb260_4.office check_42993a6cb260_4.matter = .no :=
  missing_iff _ _
example : tests check_42993a6cb260_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第三条（节选）　财政、审计等部门按照各自职责，依法对村集体财务管理工作进行指导和监督。
职责分工事项
-/
def check_d3bbc6e4d1fc_3 : Rule := ⟨.allocated, "财政、审计等部门", "依法对村集体财务管理工作进行指导和监督"⟩
theorem rule_d3bbc6e4d1fc_3 (x : Record) :
    assess check_d3bbc6e4d1fc_3 x = .missing ↔
      x.inScope check_d3bbc6e4d1fc_3.office check_d3bbc6e4d1fc_3.matter = .yes ∧
      allocation check_d3bbc6e4d1fc_3 x = .yes ∧ x.performed check_d3bbc6e4d1fc_3.office check_d3bbc6e4d1fc_3.matter = .no :=
  missing_iff _ _
example : tests check_d3bbc6e4d1fc_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第三条（节选）　县（市、区）人民政府林业主管部门负责本辖区内森林资源保护的具体管理工作。
直接负责事项
-/
def check_600cb1eb0c98_3 : Rule := ⟨.direct, "县（市、区）人民政府林业主管部门", "本辖区内森林资源保护的具体管理工作"⟩
theorem rule_600cb1eb0c98_3 (x : Record) :
    assess check_600cb1eb0c98_3 x = .missing ↔
      x.inScope check_600cb1eb0c98_3.office check_600cb1eb0c98_3.matter = .yes ∧
      allocation check_600cb1eb0c98_3 x = .yes ∧ x.performed check_600cb1eb0c98_3.office check_600cb1eb0c98_3.matter = .no :=
  missing_iff _ _
example : tests check_600cb1eb0c98_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第七条（节选）　发展和改革、经济和信息化、财政、城乡规划、国土资源、城乡建设、环境保护、交通运输、林业、农业、市政公用、园林绿化等政府有关部门应当按照各自职责，做好有关的水土保持工作。
职责分工事项
-/
def check_3c9b7394c1ce_7 : Rule := ⟨.allocated, "发展和改革、经济和信息化、财政、城乡规划、国土资源、城乡建设、环境保护、交通运输、林业、农业、市政公用、园林绿化等政府有关部门", "做好有关的水土保持工作"⟩
theorem rule_3c9b7394c1ce_7 (x : Record) :
    assess check_3c9b7394c1ce_7 x = .missing ↔
      x.inScope check_3c9b7394c1ce_7.office check_3c9b7394c1ce_7.matter = .yes ∧
      allocation check_3c9b7394c1ce_7 x = .yes ∧ x.performed check_3c9b7394c1ce_7.office check_3c9b7394c1ce_7.matter = .no :=
  missing_iff _ _
example : tests check_3c9b7394c1ce_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第五条（节选）　县（市、区）水行政主管部门负责本辖区的水土保持工作。
直接负责事项
-/
def check_6dd2040e348e_5 : Rule := ⟨.direct, "县（市、区）水行政主管部门", "本辖区的水土保持工作"⟩
theorem rule_6dd2040e348e_5 (x : Record) :
    assess check_6dd2040e348e_5 x = .missing ↔
      x.inScope check_6dd2040e348e_5.office check_6dd2040e348e_5.matter = .yes ∧
      allocation check_6dd2040e348e_5 x = .yes ∧ x.performed check_6dd2040e348e_5.office check_6dd2040e348e_5.matter = .no :=
  missing_iff _ _
example : tests check_6dd2040e348e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第六条（节选）　市水行政主管部门负责全市水资源的统一管理和监督工作。
直接负责事项
-/
def check_c2dd07cbd482_6 : Rule := ⟨.direct, "市水行政主管部门", "全市水资源的统一管理和监督工作"⟩
theorem rule_c2dd07cbd482_6 (x : Record) :
    assess check_c2dd07cbd482_6 x = .missing ↔
      x.inScope check_c2dd07cbd482_6.office check_c2dd07cbd482_6.matter = .yes ∧
      allocation check_c2dd07cbd482_6 x = .yes ∧ x.performed check_c2dd07cbd482_6.office check_c2dd07cbd482_6.matter = .no :=
  missing_iff _ _
example : tests check_c2dd07cbd482_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第六条（节选）　发展改革、财政、自然资源和规划、综合行政执法、交通运输、农业农村、园林和林业绿化、文化和旅游、行政审批服务等有关部门应当按照各自职责，做好河道管理保护工作。
职责分工事项
-/
def check_6699a2a37f4b_6 : Rule := ⟨.allocated, "发展改革、财政、自然资源和规划、综合行政执法、交通运输、农业农村、园林和林业绿化、文化和旅游、行政审批服务等有关部门", "做好河道管理保护工作"⟩
theorem rule_6699a2a37f4b_6 (x : Record) :
    assess check_6699a2a37f4b_6 x = .missing ↔
      x.inScope check_6699a2a37f4b_6.office check_6699a2a37f4b_6.matter = .yes ∧
      allocation check_6699a2a37f4b_6 x = .yes ∧ x.performed check_6699a2a37f4b_6.office check_6699a2a37f4b_6.matter = .no :=
  missing_iff _ _
example : tests check_6699a2a37f4b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第三条（节选）　公安、工商、质监、交通、海关、物价等部门按照各自职责，协助烟草专卖行政主管部门做好烟草专卖管理工作。
职责分工事项
-/
def check_9a2180065b06_3 : Rule := ⟨.allocated, "公安、工商、质监、交通、海关、物价等部门", "协助烟草专卖行政主管部门做好烟草专卖管理工作"⟩
theorem rule_9a2180065b06_3 (x : Record) :
    assess check_9a2180065b06_3 x = .missing ↔
      x.inScope check_9a2180065b06_3.office check_9a2180065b06_3.matter = .yes ∧
      allocation check_9a2180065b06_3 x = .yes ∧ x.performed check_9a2180065b06_3.office check_9a2180065b06_3.matter = .no :=
  missing_iff _ _
example : tests check_9a2180065b06_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第四条（节选）　市、县（市）人民政府有关部门应当按照各自职责做好燃气管理工作。
职责分工事项
-/
def check_828f9557fba9_4 : Rule := ⟨.allocated, "市、县（市）人民政府有关部门", "做好燃气管理工作"⟩
theorem rule_828f9557fba9_4 (x : Record) :
    assess check_828f9557fba9_4 x = .missing ↔
      x.inScope check_828f9557fba9_4.office check_828f9557fba9_4.matter = .yes ∧
      allocation check_828f9557fba9_4 x = .yes ∧ x.performed check_828f9557fba9_4.office check_828f9557fba9_4.matter = .no :=
  missing_iff _ _
example : tests check_828f9557fba9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第四条（节选）　市住房和城乡建设主管部门负责本市行政区域内物业管理活动的统一监督管理工作。
直接负责事项
-/
def check_6a0924ef5b6d_4 : Rule := ⟨.direct, "市住房和城乡建设主管部门", "本市行政区域内物业管理活动的统一监督管理工作"⟩
theorem rule_6a0924ef5b6d_4 (x : Record) :
    assess check_6a0924ef5b6d_4 x = .missing ↔
      x.inScope check_6a0924ef5b6d_4.office check_6a0924ef5b6d_4.matter = .yes ∧
      allocation check_6a0924ef5b6d_4 x = .yes ∧ x.performed check_6a0924ef5b6d_4.office check_6a0924ef5b6d_4.matter = .no :=
  missing_iff _ _
example : tests check_6a0924ef5b6d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第四条（节选）　县（市、区）卫生行政部门负责监督管理本辖区内的献血工作。
直接负责事项
-/
def check_f680082836e5_4 : Rule := ⟨.direct, "县（市、区）卫生行政部门", "监督管理本辖区内的献血工作"⟩
theorem rule_f680082836e5_4 (x : Record) :
    assess check_f680082836e5_4 x = .missing ↔
      x.inScope check_f680082836e5_4.office check_f680082836e5_4.matter = .yes ∧
      allocation check_f680082836e5_4 x = .yes ∧ x.performed check_f680082836e5_4.office check_f680082836e5_4.matter = .no :=
  missing_iff _ _
example : tests check_f680082836e5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第六条（节选）　市住房城乡建设部门负责配合市城市管理部门指导、协调、监督物业服务区域、建筑施工区域内的生活垃圾分类管理工作。
直接负责事项
-/
def check_5792722dfe78_6 : Rule := ⟨.direct, "市住房城乡建设部门", "配合市城市管理部门指导、协调、监督物业服务区域、建筑施工区域内的生活垃圾分类管理工作"⟩
theorem rule_5792722dfe78_6 (x : Record) :
    assess check_5792722dfe78_6 x = .missing ↔
      x.inScope check_5792722dfe78_6.office check_5792722dfe78_6.matter = .yes ∧
      allocation check_5792722dfe78_6 x = .yes ∧ x.performed check_5792722dfe78_6.office check_5792722dfe78_6.matter = .no :=
  missing_iff _ _
example : tests check_5792722dfe78_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五条（节选）　县（市、区）电力行政主管部门负责本行政区域内电力事业的监督管理。
直接负责事项
-/
def check_65a54c721f6f_5 : Rule := ⟨.direct, "县（市、区）电力行政主管部门", "本行政区域内电力事业的监督管理"⟩
theorem rule_65a54c721f6f_5 (x : Record) :
    assess check_65a54c721f6f_5 x = .missing ↔
      x.inScope check_65a54c721f6f_5.office check_65a54c721f6f_5.matter = .yes ∧
      allocation check_65a54c721f6f_5 x = .yes ∧ x.performed check_65a54c721f6f_5.office check_65a54c721f6f_5.matter = .no :=
  missing_iff _ _
example : tests check_65a54c721f6f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f5093f237c45
原文节选
第五条（节选）　自然资源和规划部门负责新建项目配建电动自行车停放充电场所的规划工作。
直接负责事项
-/
def check_34e99ad760b3_5 : Rule := ⟨.direct, "自然资源和规划部门", "新建项目配建电动自行车停放充电场所的规划工作"⟩
theorem rule_34e99ad760b3_5 (x : Record) :
    assess check_34e99ad760b3_5 x = .missing ↔
      x.inScope check_34e99ad760b3_5.office check_34e99ad760b3_5.matter = .yes ∧
      allocation check_34e99ad760b3_5 x = .yes ∧ x.performed check_34e99ad760b3_5.office check_34e99ad760b3_5.matter = .no :=
  missing_iff _ _
example : tests check_34e99ad760b3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第十条（节选）　公安机关负责对联防和巡逻守护人员的管理和业务指导；
直接负责事项
-/
def check_fae13ab59e26_10 : Rule := ⟨.direct, "公安机关", "对联防和巡逻守护人员的管理和业务指导"⟩
theorem rule_fae13ab59e26_10 (x : Record) :
    assess check_fae13ab59e26_10 x = .missing ↔
      x.inScope check_fae13ab59e26_10.office check_fae13ab59e26_10.matter = .yes ∧
      allocation check_fae13ab59e26_10 x = .yes ∧ x.performed check_fae13ab59e26_10.office check_fae13ab59e26_10.matter = .no :=
  missing_iff _ _
example : tests check_fae13ab59e26_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第四条（节选）　安全生产监督管理部门负责烟花爆竹生产、经营的监督管理工作。
直接负责事项
-/
def check_ce7f697be9e7_4 : Rule := ⟨.direct, "安全生产监督管理部门", "烟花爆竹生产、经营的监督管理工作"⟩
theorem rule_ce7f697be9e7_4 (x : Record) :
    assess check_ce7f697be9e7_4 x = .missing ↔
      x.inScope check_ce7f697be9e7_4.office check_ce7f697be9e7_4.matter = .yes ∧
      allocation check_ce7f697be9e7_4 x = .yes ∧ x.performed check_ce7f697be9e7_4.office check_ce7f697be9e7_4.matter = .no :=
  missing_iff _ _
example : tests check_ce7f697be9e7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第六条（节选）　市、区县绿化委员会负责绿化的组织协调、宣传发动等工作。
直接负责事项
-/
def check_d875caf8823f_6 : Rule := ⟨.direct, "市、区县绿化委员会", "绿化的组织协调、宣传发动等工作"⟩
theorem rule_d875caf8823f_6 (x : Record) :
    assess check_d875caf8823f_6 x = .missing ↔
      x.inScope check_d875caf8823f_6.office check_d875caf8823f_6.matter = .yes ∧
      allocation check_d875caf8823f_6 x = .yes ∧ x.performed check_d875caf8823f_6.office check_d875caf8823f_6.matter = .no :=
  missing_iff _ _
example : tests check_d875caf8823f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第五条（节选）　市、区县农业农村主管部门负责本行政区域内农业节约用水相关管理和指导工作。
直接负责事项
-/
def check_284707f7a9b2_5 : Rule := ⟨.direct, "市、区县农业农村主管部门", "本行政区域内农业节约用水相关管理和指导工作"⟩
theorem rule_284707f7a9b2_5 (x : Record) :
    assess check_284707f7a9b2_5 x = .missing ↔
      x.inScope check_284707f7a9b2_5.office check_284707f7a9b2_5.matter = .yes ∧
      allocation check_284707f7a9b2_5 x = .yes ∧ x.performed check_284707f7a9b2_5.office check_284707f7a9b2_5.matter = .no :=
  missing_iff _ _
example : tests check_284707f7a9b2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第十条（节选）　市城乡水务主管部门负责管理历下区、市中区、槐荫区、天桥区、历城区、长清区公共供水管网内年取水量三万立方米以上的用水单位和市级管理的取水许可用水单位。
直接负责事项
-/
def check_284707f7a9b2_10 : Rule := ⟨.direct, "市城乡水务主管部门", "管理历下区、市中区、槐荫区、天桥区、历城区、长清区公共供水管网内年取水量三万立方米以上的用水单位和市级管理的取水许可用水单位"⟩
theorem rule_284707f7a9b2_10 (x : Record) :
    assess check_284707f7a9b2_10 x = .missing ↔
      x.inScope check_284707f7a9b2_10.office check_284707f7a9b2_10.matter = .yes ∧
      allocation check_284707f7a9b2_10 x = .yes ∧ x.performed check_284707f7a9b2_10.office check_284707f7a9b2_10.matter = .no :=
  missing_iff _ _
example : tests check_284707f7a9b2_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市行政村档案管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d500e11405
原文节选
第四条（节选）　市档案行政管理部门负责全市行政村档案工作的规划、监督和指导。
直接负责事项
-/
def check_3e43724c290b_4 : Rule := ⟨.direct, "市档案行政管理部门", "全市行政村档案工作的规划、监督和指导"⟩
theorem rule_3e43724c290b_4 (x : Record) :
    assess check_3e43724c290b_4 x = .missing ↔
      x.inScope check_3e43724c290b_4.office check_3e43724c290b_4.matter = .yes ∧
      allocation check_3e43724c290b_4 x = .yes ∧ x.performed check_3e43724c290b_4.office check_3e43724c290b_4.matter = .no :=
  missing_iff _ _
example : tests check_3e43724c290b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第五条（节选）　市、县（市、区）公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_4e3e1f2a03cc_5 : Rule := ⟨.direct, "市、县（市、区）公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_4e3e1f2a03cc_5 (x : Record) :
    assess check_4e3e1f2a03cc_5 x = .missing ↔
      x.inScope check_4e3e1f2a03cc_5.office check_4e3e1f2a03cc_5.matter = .yes ∧
      allocation check_4e3e1f2a03cc_5 x = .yes ∧ x.performed check_4e3e1f2a03cc_5.office check_4e3e1f2a03cc_5.matter = .no :=
  missing_iff _ _
example : tests check_4e3e1f2a03cc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第二十二条（节选）　交通运输管理部门负责公路交通安全设施的维护管理；
直接负责事项
-/
def check_4e3e1f2a03cc_22 : Rule := ⟨.direct, "交通运输管理部门", "公路交通安全设施的维护管理"⟩
theorem rule_4e3e1f2a03cc_22 (x : Record) :
    assess check_4e3e1f2a03cc_22 x = .missing ↔
      x.inScope check_4e3e1f2a03cc_22.office check_4e3e1f2a03cc_22.matter = .yes ∧
      allocation check_4e3e1f2a03cc_22 x = .yes ∧ x.performed check_4e3e1f2a03cc_22.office check_4e3e1f2a03cc_22.matter = .no :=
  missing_iff _ _
example : tests check_4e3e1f2a03cc_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十二条（节选）　市、县（市、区）地震工作主管部门负责建设工程地震安全性评价工作的监督管理。
直接负责事项
-/
def check_6130f85cc416_22 : Rule := ⟨.direct, "市、县（市、区）地震工作主管部门", "建设工程地震安全性评价工作的监督管理"⟩
theorem rule_6130f85cc416_22 (x : Record) :
    assess check_6130f85cc416_22 x = .missing ↔
      x.inScope check_6130f85cc416_22.office check_6130f85cc416_22.matter = .yes ∧
      allocation check_6130f85cc416_22 x = .yes ∧ x.performed check_6130f85cc416_22.office check_6130f85cc416_22.matter = .no :=
  missing_iff _ _
example : tests check_6130f85cc416_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十三条（节选）　市、县（市、区）地震工作主管部门负责地震活动断层探测与地震小区划结果的公布和管理。
直接负责事项
-/
def check_6130f85cc416_23 : Rule := ⟨.direct, "市、县（市、区）地震工作主管部门", "地震活动断层探测与地震小区划结果的公布和管理"⟩
theorem rule_6130f85cc416_23 (x : Record) :
    assess check_6130f85cc416_23 x = .missing ↔
      x.inScope check_6130f85cc416_23.office check_6130f85cc416_23.matter = .yes ∧
      allocation check_6130f85cc416_23 x = .yes ∧ x.performed check_6130f85cc416_23.office check_6130f85cc416_23.matter = .no :=
  missing_iff _ _
example : tests check_6130f85cc416_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十四条（节选）　市、县（市、区）地震工作主管部门负责建设工程抗震设防要求的监督管理工作。
直接负责事项
-/
def check_6130f85cc416_24 : Rule := ⟨.direct, "市、县（市、区）地震工作主管部门", "建设工程抗震设防要求的监督管理工作"⟩
theorem rule_6130f85cc416_24 (x : Record) :
    assess check_6130f85cc416_24 x = .missing ↔
      x.inScope check_6130f85cc416_24.office check_6130f85cc416_24.matter = .yes ∧
      allocation check_6130f85cc416_24 x = .yes ∧ x.performed check_6130f85cc416_24.office check_6130f85cc416_24.matter = .no :=
  missing_iff _ _
example : tests check_6130f85cc416_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
