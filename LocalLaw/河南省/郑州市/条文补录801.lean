import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第五条（节选）　市文物行政部门负责对郑州商代都城遗址保护实施监督管理。
直接负责事项
-/
def check_842378fc4b13_5 : Rule := ⟨.direct, "市文物行政部门", "对郑州商代都城遗址保护实施监督管理"⟩
theorem rule_842378fc4b13_5 (x : Record) :
    assess check_842378fc4b13_5 x = .missing ↔
      x.inScope check_842378fc4b13_5.office check_842378fc4b13_5.matter = .yes ∧
      allocation check_842378fc4b13_5 x = .yes ∧ x.performed check_842378fc4b13_5.office check_842378fc4b13_5.matter = .no :=
  missing_iff _ _
example : tests check_842378fc4b13_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第五条（节选）　住房保障和房地产管理、城乡建设、农业农村、林业、税务、大数据等相关部门应当按照各自职责，协同做好不动产登记服务的有关工作。
职责分工事项
-/
def check_6aed884532a2_5 : Rule := ⟨.allocated, "住房保障和房地产管理、城乡建设、农业农村、林业、税务、大数据等相关部门", "协同做好不动产登记服务的有关工作"⟩
theorem rule_6aed884532a2_5 (x : Record) :
    assess check_6aed884532a2_5 x = .missing ↔
      x.inScope check_6aed884532a2_5.office check_6aed884532a2_5.matter = .yes ∧
      allocation check_6aed884532a2_5 x = .yes ∧ x.performed check_6aed884532a2_5.office check_6aed884532a2_5.matter = .no :=
  missing_iff _ _
example : tests check_6aed884532a2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第五条（节选）　市、县（市）、区管理专利工作的部门负责本行政区域内的专利促进和保护工作。
直接负责事项
-/
def check_9e9baa383560_5 : Rule := ⟨.direct, "市、县（市）、区管理专利工作的部门", "本行政区域内的专利促进和保护工作"⟩
theorem rule_9e9baa383560_5 (x : Record) :
    assess check_9e9baa383560_5 x = .missing ↔
      x.inScope check_9e9baa383560_5.office check_9e9baa383560_5.matter = .yes ∧
      allocation check_9e9baa383560_5 x = .yes ∧ x.performed check_9e9baa383560_5.office check_9e9baa383560_5.matter = .no :=
  missing_iff _ _
example : tests check_9e9baa383560_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第五条（节选）　市、县（市）、区中医药主管部门负责本行政区域内的中医药管理工作。
直接负责事项
-/
def check_43a6e3d02a74_5 : Rule := ⟨.direct, "市、县（市）、区中医药主管部门", "本行政区域内的中医药管理工作"⟩
theorem rule_43a6e3d02a74_5 (x : Record) :
    assess check_43a6e3d02a74_5 x = .missing ↔
      x.inScope check_43a6e3d02a74_5.office check_43a6e3d02a74_5.matter = .yes ∧
      allocation check_43a6e3d02a74_5 x = .yes ∧ x.performed check_43a6e3d02a74_5.office check_43a6e3d02a74_5.matter = .no :=
  missing_iff _ _
example : tests check_43a6e3d02a74_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第三条（节选）　市、县（市、区）教育行政部门负责协调、指导、监督、检查学校的学生人身伤害事故的预防和处理工作。
直接负责事项
-/
def check_5aca8cfa0025_3 : Rule := ⟨.direct, "市、县（市、区）教育行政部门", "协调、指导、监督、检查学校的学生人身伤害事故的预防和处理工作"⟩
theorem rule_5aca8cfa0025_3 (x : Record) :
    assess check_5aca8cfa0025_3 x = .missing ↔
      x.inScope check_5aca8cfa0025_3.office check_5aca8cfa0025_3.matter = .yes ∧
      allocation check_5aca8cfa0025_3 x = .yes ∧ x.performed check_5aca8cfa0025_3.office check_5aca8cfa0025_3.matter = .no :=
  missing_iff _ _
example : tests check_5aca8cfa0025_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第五条（节选）　公安部门负责住房租赁的治安管理工作。
直接负责事项
-/
def check_607d4feb01b4_5 : Rule := ⟨.direct, "公安部门", "住房租赁的治安管理工作"⟩
theorem rule_607d4feb01b4_5 (x : Record) :
    assess check_607d4feb01b4_5 x = .missing ↔
      x.inScope check_607d4feb01b4_5.office check_607d4feb01b4_5.matter = .yes ∧
      allocation check_607d4feb01b4_5 x = .yes ∧ x.performed check_607d4feb01b4_5.office check_607d4feb01b4_5.matter = .no :=
  missing_iff _ _
example : tests check_607d4feb01b4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第六条（节选）　市自然资源和规划行政主管部门负责停车场的规划管理工作。
直接负责事项
-/
def check_35b11c7e1a24_6 : Rule := ⟨.direct, "市自然资源和规划行政主管部门", "停车场的规划管理工作"⟩
theorem rule_35b11c7e1a24_6 (x : Record) :
    assess check_35b11c7e1a24_6 x = .missing ↔
      x.inScope check_35b11c7e1a24_6.office check_35b11c7e1a24_6.matter = .yes ∧
      allocation check_35b11c7e1a24_6 x = .yes ∧ x.performed check_35b11c7e1a24_6.office check_35b11c7e1a24_6.matter = .no :=
  missing_iff _ _
example : tests check_35b11c7e1a24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第三条（节选）　公安、土地、水利、规划、城建、环保、工商行政管理等有关部门应当依照各自的职责协同交通行政管理部门做好公路路政管理工作。
职责分工事项
-/
def check_af0f8ff53a8a_3 : Rule := ⟨.allocated, "公安、土地、水利、规划、城建、环保、工商行政管理等有关部门", "协同交通行政管理部门做好公路路政管理工作"⟩
theorem rule_af0f8ff53a8a_3 (x : Record) :
    assess check_af0f8ff53a8a_3 x = .missing ↔
      x.inScope check_af0f8ff53a8a_3.office check_af0f8ff53a8a_3.matter = .yes ∧
      allocation check_af0f8ff53a8a_3 x = .yes ∧ x.performed check_af0f8ff53a8a_3.office check_af0f8ff53a8a_3.matter = .no :=
  missing_iff _ _
example : tests check_af0f8ff53a8a_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第五条（节选）　各级人民政府负责农业投资的组织领导工作。
直接负责事项
-/
def check_d4abce5eb44e_5 : Rule := ⟨.direct, "各级人民政府", "农业投资的组织领导工作"⟩
theorem rule_d4abce5eb44e_5 (x : Record) :
    assess check_d4abce5eb44e_5 x = .missing ↔
      x.inScope check_d4abce5eb44e_5.office check_d4abce5eb44e_5.matter = .yes ∧
      allocation check_d4abce5eb44e_5 x = .yes ∧ x.performed check_d4abce5eb44e_5.office check_d4abce5eb44e_5.matter = .no :=
  missing_iff _ _
example : tests check_d4abce5eb44e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十五条（节选）　国土资源部门负责土地整理复垦开发项目的管理和监督工作。
直接负责事项
-/
def check_d4abce5eb44e_25 : Rule := ⟨.direct, "国土资源部门", "土地整理复垦开发项目的管理和监督工作"⟩
theorem rule_d4abce5eb44e_25 (x : Record) :
    assess check_d4abce5eb44e_25 x = .missing ↔
      x.inScope check_d4abce5eb44e_25.office check_d4abce5eb44e_25.matter = .yes ∧
      allocation check_d4abce5eb44e_25 x = .yes ∧ x.performed check_d4abce5eb44e_25.office check_d4abce5eb44e_25.matter = .no :=
  missing_iff _ _
example : tests check_d4abce5eb44e_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十九条（节选）　乡级人民政府负责管理、使用上级人民政府及有关部门拨付和自筹的农业资金。
直接负责事项
-/
def check_d4abce5eb44e_29 : Rule := ⟨.direct, "乡级人民政府", "管理、使用上级人民政府及有关部门拨付和自筹的农业资金"⟩
theorem rule_d4abce5eb44e_29 (x : Record) :
    assess check_d4abce5eb44e_29 x = .missing ↔
      x.inScope check_d4abce5eb44e_29.office check_d4abce5eb44e_29.matter = .yes ∧
      allocation check_d4abce5eb44e_29 x = .yes ∧ x.performed check_d4abce5eb44e_29.office check_d4abce5eb44e_29.matter = .no :=
  missing_iff _ _
example : tests check_d4abce5eb44e_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十九条（节选）　市、县（市、区）农业行政管理部门、乡（镇）人民政府负责本行政区域内的农村财务审计工作。
直接负责事项
-/
def check_ca8aee5d1914_29 : Rule := ⟨.direct, "市、县（市、区）农业行政管理部门、乡（镇）人民政府", "本行政区域内的农村财务审计工作"⟩
theorem rule_ca8aee5d1914_29 (x : Record) :
    assess check_ca8aee5d1914_29 x = .missing ↔
      x.inScope check_ca8aee5d1914_29.office check_ca8aee5d1914_29.matter = .yes ∧
      allocation check_ca8aee5d1914_29 x = .yes ∧ x.performed check_ca8aee5d1914_29.office check_ca8aee5d1914_29.matter = .no :=
  missing_iff _ _
example : tests check_ca8aee5d1914_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三条（节选）　工业和信息、公安、民政、安全生产监督、城乡建设、交通运输、环境保护、商务、卫生、国有资产监督管理、工商行政管理、税务等部门按照各自职责协同做好劳动用工工作。
职责分工事项
-/
def check_2dff372d98cb_3 : Rule := ⟨.allocated, "工业和信息、公安、民政、安全生产监督、城乡建设、交通运输、环境保护、商务、卫生、国有资产监督管理、工商行政管理、税务等部门", "协同做好劳动用工工作"⟩
theorem rule_2dff372d98cb_3 (x : Record) :
    assess check_2dff372d98cb_3 x = .missing ↔
      x.inScope check_2dff372d98cb_3.office check_2dff372d98cb_3.matter = .yes ∧
      allocation check_2dff372d98cb_3 x = .yes ∧ x.performed check_2dff372d98cb_3.office check_2dff372d98cb_3.matter = .no :=
  missing_iff _ _
example : tests check_2dff372d98cb_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第四条（节选）　市和县（市）、上街区城乡规划主管部门负责医疗卫生设施的规划管理。
直接负责事项
-/
def check_2313719bf8cc_4 : Rule := ⟨.direct, "市和县（市）、上街区城乡规划主管部门", "医疗卫生设施的规划管理"⟩
theorem rule_2313719bf8cc_4 (x : Record) :
    assess check_2313719bf8cc_4 x = .missing ↔
      x.inScope check_2313719bf8cc_4.office check_2313719bf8cc_4.matter = .yes ∧
      allocation check_2313719bf8cc_4 x = .yes ∧ x.performed check_2313719bf8cc_4.office check_2313719bf8cc_4.matter = .no :=
  missing_iff _ _
example : tests check_2313719bf8cc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第五条（节选）　园林绿化主管部门负责城市建成区范围内古树名木及古树后备资源的保护管理；
直接负责事项
-/
def check_c7ab1e3d7b23_5 : Rule := ⟨.direct, "园林绿化主管部门", "城市建成区范围内古树名木及古树后备资源的保护管理"⟩
theorem rule_c7ab1e3d7b23_5 (x : Record) :
    assess check_c7ab1e3d7b23_5 x = .missing ↔
      x.inScope check_c7ab1e3d7b23_5.office check_c7ab1e3d7b23_5.matter = .yes ∧
      allocation check_c7ab1e3d7b23_5 x = .yes ∧ x.performed check_c7ab1e3d7b23_5.office check_c7ab1e3d7b23_5.matter = .no :=
  missing_iff _ _
example : tests check_c7ab1e3d7b23_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八条（节选）　市城乡规划主管部门负责本市城乡规划管理工作。
直接负责事项
-/
def check_61601bbe5521_8 : Rule := ⟨.direct, "市城乡规划主管部门", "本市城乡规划管理工作"⟩
theorem rule_61601bbe5521_8 (x : Record) :
    assess check_61601bbe5521_8 x = .missing ↔
      x.inScope check_61601bbe5521_8.office check_61601bbe5521_8.matter = .yes ∧
      allocation check_61601bbe5521_8 x = .yes ∧ x.performed check_61601bbe5521_8.office check_61601bbe5521_8.matter = .no :=
  missing_iff _ _
example : tests check_61601bbe5521_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十三条（节选）　市人民政府负责对全市违法建设查处工作的统一领导。
直接负责事项
-/
def check_61601bbe5521_63 : Rule := ⟨.direct, "市人民政府", "对全市违法建设查处工作的统一领导"⟩
theorem rule_61601bbe5521_63 (x : Record) :
    assess check_61601bbe5521_63 x = .missing ↔
      x.inScope check_61601bbe5521_63.office check_61601bbe5521_63.matter = .yes ∧
      allocation check_61601bbe5521_63 x = .yes ∧ x.performed check_61601bbe5521_63.office check_61601bbe5521_63.matter = .no :=
  missing_iff _ _
example : tests check_61601bbe5521_63 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第六十四条（节选）　市、县（市）、上街区城乡规划主管部门负责对本区域内违法建设的认定、立案、调查取证、下达执法文书。
直接负责事项
-/
def check_61601bbe5521_64 : Rule := ⟨.direct, "市、县（市）、上街区城乡规划主管部门", "对本区域内违法建设的认定、立案、调查取证、下达执法文书"⟩
theorem rule_61601bbe5521_64 (x : Record) :
    assess check_61601bbe5521_64 x = .missing ↔
      x.inScope check_61601bbe5521_64.office check_61601bbe5521_64.matter = .yes ∧
      allocation check_61601bbe5521_64 x = .yes ∧ x.performed check_61601bbe5521_64.office check_61601bbe5521_64.matter = .no :=
  missing_iff _ _
example : tests check_61601bbe5521_64 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三条（节选）　市城市供水行政主管部门负责本市城市供水管理工作。
直接负责事项
-/
def check_9ce0e58db64b_3 : Rule := ⟨.direct, "市城市供水行政主管部门", "本市城市供水管理工作"⟩
theorem rule_9ce0e58db64b_3 (x : Record) :
    assess check_9ce0e58db64b_3 x = .missing ↔
      x.inScope check_9ce0e58db64b_3.office check_9ce0e58db64b_3.matter = .yes ∧
      allocation check_9ce0e58db64b_3 x = .yes ∧ x.performed check_9ce0e58db64b_3.office check_9ce0e58db64b_3.matter = .no :=
  missing_iff _ _
example : tests check_9ce0e58db64b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第六条（节选）　市、县（市）、上街区城市公共交通主管部门负责本行政区域内城市公共汽车客运的监督管理工作。
直接负责事项
-/
def check_30f08d120002_6 : Rule := ⟨.direct, "市、县（市）、上街区城市公共交通主管部门", "本行政区域内城市公共汽车客运的监督管理工作"⟩
theorem rule_30f08d120002_6 (x : Record) :
    assess check_30f08d120002_6 x = .missing ↔
      x.inScope check_30f08d120002_6.office check_30f08d120002_6.matter = .yes ∧
      allocation check_30f08d120002_6 x = .yes ∧ x.performed check_30f08d120002_6.office check_30f08d120002_6.matter = .no :=
  missing_iff _ _
example : tests check_30f08d120002_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第五条（节选）　自然资源和规划、财政、国有资产监督管理、发展改革和市场监督管理等部门应当按照各自的职责，配合房产管理部门做好公有房屋的管理工作。
职责分工事项
-/
def check_412aa4014a8c_5 : Rule := ⟨.allocated, "自然资源和规划、财政、国有资产监督管理、发展改革和市场监督管理等部门", "配合房产管理部门做好公有房屋的管理工作"⟩
theorem rule_412aa4014a8c_5 (x : Record) :
    assess check_412aa4014a8c_5 x = .missing ↔
      x.inScope check_412aa4014a8c_5.office check_412aa4014a8c_5.matter = .yes ∧
      allocation check_412aa4014a8c_5 x = .yes ∧ x.performed check_412aa4014a8c_5.office check_412aa4014a8c_5.matter = .no :=
  missing_iff _ _
example : tests check_412aa4014a8c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第九条（节选）　市、县（市）、上街区不动产登记机构负责核发公有房屋不动产权属证书。
直接负责事项
-/
def check_412aa4014a8c_9 : Rule := ⟨.direct, "市、县（市）、上街区不动产登记机构", "核发公有房屋不动产权属证书"⟩
theorem rule_412aa4014a8c_9 (x : Record) :
    assess check_412aa4014a8c_9 x = .missing ↔
      x.inScope check_412aa4014a8c_9.office check_412aa4014a8c_9.matter = .yes ∧
      allocation check_412aa4014a8c_9 x = .yes ∧ x.performed check_412aa4014a8c_9.office check_412aa4014a8c_9.matter = .no :=
  missing_iff _ _
example : tests check_412aa4014a8c_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十五条（节选）　房产管理部门负责公有房屋房产测量的管理工作。
直接负责事项
-/
def check_412aa4014a8c_15 : Rule := ⟨.direct, "房产管理部门", "公有房屋房产测量的管理工作"⟩
theorem rule_412aa4014a8c_15 (x : Record) :
    assess check_412aa4014a8c_15 x = .missing ↔
      x.inScope check_412aa4014a8c_15.office check_412aa4014a8c_15.matter = .yes ∧
      allocation check_412aa4014a8c_15 x = .yes ∧ x.performed check_412aa4014a8c_15.office check_412aa4014a8c_15.matter = .no :=
  missing_iff _ _
example : tests check_412aa4014a8c_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第四条（节选）　市城市园林绿化行政主管部门负责本市城市园林绿化工作。
直接负责事项
-/
def check_69f5f8104f3f_4 : Rule := ⟨.direct, "市城市园林绿化行政主管部门", "本市城市园林绿化工作"⟩
theorem rule_69f5f8104f3f_4 (x : Record) :
    assess check_69f5f8104f3f_4 x = .missing ↔
      x.inScope check_69f5f8104f3f_4.office check_69f5f8104f3f_4.matter = .yes ∧
      allocation check_69f5f8104f3f_4 x = .yes ∧ x.performed check_69f5f8104f3f_4.office check_69f5f8104f3f_4.matter = .no :=
  missing_iff _ _
example : tests check_69f5f8104f3f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四条（节选）　市市容和环境卫生行政主管部门负责本市城市市容和环境卫生管理工作。
直接负责事项
-/
def check_6c397e3ba8c3_4 : Rule := ⟨.direct, "市市容和环境卫生行政主管部门", "本市城市市容和环境卫生管理工作"⟩
theorem rule_6c397e3ba8c3_4 (x : Record) :
    assess check_6c397e3ba8c3_4 x = .missing ↔
      x.inScope check_6c397e3ba8c3_4.office check_6c397e3ba8c3_4.matter = .yes ∧
      allocation check_6c397e3ba8c3_4 x = .yes ∧ x.performed check_6c397e3ba8c3_4.office check_6c397e3ba8c3_4.matter = .no :=
  missing_iff _ _
example : tests check_6c397e3ba8c3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第四条（节选）　市房地产行政主管部门负责本市房地产开发经营活动的监督管理工作。
直接负责事项
-/
def check_5ff23682b654_4 : Rule := ⟨.direct, "市房地产行政主管部门", "本市房地产开发经营活动的监督管理工作"⟩
theorem rule_5ff23682b654_4 (x : Record) :
    assess check_5ff23682b654_4 x = .missing ↔
      x.inScope check_5ff23682b654_4.office check_5ff23682b654_4.matter = .yes ∧
      allocation check_5ff23682b654_4 x = .yes ∧ x.performed check_5ff23682b654_4.office check_5ff23682b654_4.matter = .no :=
  missing_iff _ _
example : tests check_5ff23682b654_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十四条（节选）　市、县（市）、上街区房地产行政主管部门和建设、城乡规划、国土资源等有关部门应当根据各自职责，依法对房地产开发经营活动进行监督检查；
职责分工事项
-/
def check_5ff23682b654_34 : Rule := ⟨.allocated, "市、县（市）、上街区房地产行政主管部门和建设、城乡规划、国土资源等有关部门", "依法对房地产开发经营活动进行监督检查"⟩
theorem rule_5ff23682b654_34 (x : Record) :
    assess check_5ff23682b654_34 x = .missing ↔
      x.inScope check_5ff23682b654_34.office check_5ff23682b654_34.matter = .yes ∧
      allocation check_5ff23682b654_34 x = .yes ∧ x.performed check_5ff23682b654_34.office check_5ff23682b654_34.matter = .no :=
  missing_iff _ _
example : tests check_5ff23682b654_34 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第四条（节选）　市公安机关交通管理部门负责本市城市道路交通安全管理工作。
直接负责事项
-/
def check_aa2dbb1b1725_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "本市城市道路交通安全管理工作"⟩
theorem rule_aa2dbb1b1725_4 (x : Record) :
    assess check_aa2dbb1b1725_4 x = .missing ↔
      x.inScope check_aa2dbb1b1725_4.office check_aa2dbb1b1725_4.matter = .yes ∧
      allocation check_aa2dbb1b1725_4 x = .yes ∧ x.performed check_aa2dbb1b1725_4.office check_aa2dbb1b1725_4.matter = .no :=
  missing_iff _ _
example : tests check_aa2dbb1b1725_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十三条（节选）　交通运输、生态环境等有关部门应当在各自职责范围内依法加强监督管理。
职责分工事项
-/
def check_9879d3c21ec6_33 : Rule := ⟨.allocated, "交通运输、生态环境等有关部门", "依法加强监督管理"⟩
theorem rule_9879d3c21ec6_33 (x : Record) :
    assess check_9879d3c21ec6_33 x = .missing ↔
      x.inScope check_9879d3c21ec6_33.office check_9879d3c21ec6_33.matter = .yes ∧
      allocation check_9879d3c21ec6_33 x = .yes ∧ x.performed check_9879d3c21ec6_33.office check_9879d3c21ec6_33.matter = .no :=
  missing_iff _ _
example : tests check_9879d3c21ec6_33 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第三十七条（节选）　客运出租汽车管理机构负责客运出租汽车稽查工作。
直接负责事项
-/
def check_ab3eb89e0c19_37 : Rule := ⟨.direct, "客运出租汽车管理机构", "客运出租汽车稽查工作"⟩
theorem rule_ab3eb89e0c19_37 (x : Record) :
    assess check_ab3eb89e0c19_37 x = .missing ↔
      x.inScope check_ab3eb89e0c19_37.office check_ab3eb89e0c19_37.matter = .yes ∧
      allocation check_ab3eb89e0c19_37 x = .yes ∧ x.performed check_ab3eb89e0c19_37.office check_ab3eb89e0c19_37.matter = .no :=
  missing_iff _ _
example : tests check_ab3eb89e0c19_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第三十二条（节选）　滨河公园管理机构负责滨河公园的清扫保洁和垃圾清运。
直接负责事项
-/
def check_2e5743afd033_32 : Rule := ⟨.direct, "滨河公园管理机构", "滨河公园的清扫保洁和垃圾清运"⟩
theorem rule_2e5743afd033_32 (x : Record) :
    assess check_2e5743afd033_32 x = .missing ↔
      x.inScope check_2e5743afd033_32.office check_2e5743afd033_32.matter = .yes ∧
      allocation check_2e5743afd033_32 x = .yes ∧ x.performed check_2e5743afd033_32.office check_2e5743afd033_32.matter = .no :=
  missing_iff _ _
example : tests check_2e5743afd033_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四条（节选）　市城乡建设行政主管部门负责本市建筑市场监督管理工作。
直接负责事项
-/
def check_3cff60a6dfe5_4 : Rule := ⟨.direct, "市城乡建设行政主管部门", "本市建筑市场监督管理工作"⟩
theorem rule_3cff60a6dfe5_4 (x : Record) :
    assess check_3cff60a6dfe5_4 x = .missing ↔
      x.inScope check_3cff60a6dfe5_4.office check_3cff60a6dfe5_4.matter = .yes ∧
      allocation check_3cff60a6dfe5_4 x = .yes ∧ x.performed check_3cff60a6dfe5_4.office check_3cff60a6dfe5_4.matter = .no :=
  missing_iff _ _
example : tests check_3cff60a6dfe5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第五条（节选）　市城市管理行政主管部门负责户外广告和招牌设置的监督管理工作。
直接负责事项
-/
def check_f317c6cba3f7_5 : Rule := ⟨.direct, "市城市管理行政主管部门", "户外广告和招牌设置的监督管理工作"⟩
theorem rule_f317c6cba3f7_5 (x : Record) :
    assess check_f317c6cba3f7_5 x = .missing ↔
      x.inScope check_f317c6cba3f7_5.office check_f317c6cba3f7_5.matter = .yes ∧
      allocation check_f317c6cba3f7_5 x = .yes ∧ x.performed check_f317c6cba3f7_5.office check_f317c6cba3f7_5.matter = .no :=
  missing_iff _ _
example : tests check_f317c6cba3f7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第五条（节选）　气象主管机构负责本行政区域内极端天气的监测、预报、预警等工作。
直接负责事项
-/
def check_9eb365395497_5 : Rule := ⟨.direct, "气象主管机构", "本行政区域内极端天气的监测、预报、预警等工作"⟩
theorem rule_9eb365395497_5 (x : Record) :
    assess check_9eb365395497_5 x = .missing ↔
      x.inScope check_9eb365395497_5.office check_9eb365395497_5.matter = .yes ∧
      allocation check_9eb365395497_5 x = .yes ∧ x.performed check_9eb365395497_5.office check_9eb365395497_5.matter = .no :=
  missing_iff _ _
example : tests check_9eb365395497_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第六条（节选）　市、县（市、区）林业行政部门负责本行政区域湿地保护的组织、协调、指导和监督工作。
直接负责事项
-/
def check_2f7b9219ebfa_6 : Rule := ⟨.direct, "市、县（市、区）林业行政部门", "本行政区域湿地保护的组织、协调、指导和监督工作"⟩
theorem rule_2f7b9219ebfa_6 (x : Record) :
    assess check_2f7b9219ebfa_6 x = .missing ↔
      x.inScope check_2f7b9219ebfa_6.office check_2f7b9219ebfa_6.matter = .yes ∧
      allocation check_2f7b9219ebfa_6 x = .yes ∧ x.performed check_2f7b9219ebfa_6.office check_2f7b9219ebfa_6.matter = .no :=
  missing_iff _ _
example : tests check_2f7b9219ebfa_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第四条（节选）　市燃气行政主管部门负责本市燃气的监督管理工作。
直接负责事项
-/
def check_c436ee3d9097_4 : Rule := ⟨.direct, "市燃气行政主管部门", "本市燃气的监督管理工作"⟩
theorem rule_c436ee3d9097_4 (x : Record) :
    assess check_c436ee3d9097_4 x = .missing ↔
      x.inScope check_c436ee3d9097_4.office check_c436ee3d9097_4.matter = .yes ∧
      allocation check_c436ee3d9097_4 x = .yes ∧ x.performed check_c436ee3d9097_4.office check_c436ee3d9097_4.matter = .no :=
  missing_iff _ _
example : tests check_c436ee3d9097_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第六条（节选）　市林业行政主管部门负责本市生态林的规划、建设、保护和管理工作。
直接负责事项
-/
def check_ffd240a1b87f_6 : Rule := ⟨.direct, "市林业行政主管部门", "本市生态林的规划、建设、保护和管理工作"⟩
theorem rule_ffd240a1b87f_6 (x : Record) :
    assess check_ffd240a1b87f_6 x = .missing ↔
      x.inScope check_ffd240a1b87f_6.office check_ffd240a1b87f_6.matter = .yes ∧
      allocation check_ffd240a1b87f_6 x = .yes ∧ x.performed check_ffd240a1b87f_6.office check_ffd240a1b87f_6.matter = .no :=
  missing_iff _ _
example : tests check_ffd240a1b87f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第十四条（节选）　卫生行政部门负责组织开展急救医疗基本知识的宣传教育。
直接负责事项
-/
def check_1fed1a9eb02e_14 : Rule := ⟨.direct, "卫生行政部门", "组织开展急救医疗基本知识的宣传教育"⟩
theorem rule_1fed1a9eb02e_14 (x : Record) :
    assess check_1fed1a9eb02e_14 x = .missing ↔
      x.inScope check_1fed1a9eb02e_14.office check_1fed1a9eb02e_14.matter = .yes ∧
      allocation check_1fed1a9eb02e_14 x = .yes ∧ x.performed check_1fed1a9eb02e_14.office check_1fed1a9eb02e_14.matter = .no :=
  missing_iff _ _
example : tests check_1fed1a9eb02e_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第五条（节选）　市、县（市）、区人民政府科学技术行政部门负责本行政区域科学技术投入工作的指导、协调和综合管理。
直接负责事项
-/
def check_f1bcee1d83e9_5 : Rule := ⟨.direct, "市、县（市）、区人民政府科学技术行政部门", "本行政区域科学技术投入工作的指导、协调和综合管理"⟩
theorem rule_f1bcee1d83e9_5 (x : Record) :
    assess check_f1bcee1d83e9_5 x = .missing ↔
      x.inScope check_f1bcee1d83e9_5.office check_f1bcee1d83e9_5.matter = .yes ∧
      allocation check_f1bcee1d83e9_5 x = .yes ∧ x.performed check_f1bcee1d83e9_5.office check_f1bcee1d83e9_5.matter = .no :=
  missing_iff _ _
example : tests check_f1bcee1d83e9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四条（节选）　贾鲁河流域县级人民政府负责本行政区域内贾鲁河保护管理工作。
直接负责事项
-/
def check_630ed554cab9_4 : Rule := ⟨.direct, "贾鲁河流域县级人民政府", "本行政区域内贾鲁河保护管理工作"⟩
theorem rule_630ed554cab9_4 (x : Record) :
    assess check_630ed554cab9_4 x = .missing ↔
      x.inScope check_630ed554cab9_4.office check_630ed554cab9_4.matter = .yes ∧
      allocation check_630ed554cab9_4 x = .yes ∧ x.performed check_630ed554cab9_4.office check_630ed554cab9_4.matter = .no :=
  missing_iff _ _
example : tests check_630ed554cab9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第五条（节选）　市、贾鲁河流域县级人民政府水行政主管部门负责贾鲁河流域水行政监督管理工作。
直接负责事项
-/
def check_630ed554cab9_5 : Rule := ⟨.direct, "市、贾鲁河流域县级人民政府水行政主管部门", "贾鲁河流域水行政监督管理工作"⟩
theorem rule_630ed554cab9_5 (x : Record) :
    assess check_630ed554cab9_5 x = .missing ↔
      x.inScope check_630ed554cab9_5.office check_630ed554cab9_5.matter = .yes ∧
      allocation check_630ed554cab9_5 x = .yes ∧ x.performed check_630ed554cab9_5.office check_630ed554cab9_5.matter = .no :=
  missing_iff _ _
example : tests check_630ed554cab9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第四条（节选）　郑州市人民政府负责对郑韩故城遗址保护工作的领导。
直接负责事项
-/
def check_bfe2488d6c84_4 : Rule := ⟨.direct, "郑州市人民政府", "对郑韩故城遗址保护工作的领导"⟩
theorem rule_bfe2488d6c84_4 (x : Record) :
    assess check_bfe2488d6c84_4 x = .missing ↔
      x.inScope check_bfe2488d6c84_4.office check_bfe2488d6c84_4.matter = .yes ∧
      allocation check_bfe2488d6c84_4 x = .yes ∧ x.performed check_bfe2488d6c84_4.office check_bfe2488d6c84_4.matter = .no :=
  missing_iff _ _
example : tests check_bfe2488d6c84_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第六条（节选）　市、县（市）、区社会治理综合协调机构负责网格化服务管理工作的统筹规划、协调推进、业务指导和督促落实。
直接负责事项
-/
def check_a143e5bd4fff_6 : Rule := ⟨.direct, "市、县（市）、区社会治理综合协调机构", "网格化服务管理工作的统筹规划、协调推进、业务指导和督促落实"⟩
theorem rule_a143e5bd4fff_6 (x : Record) :
    assess check_a143e5bd4fff_6 x = .missing ↔
      x.inScope check_a143e5bd4fff_6.office check_a143e5bd4fff_6.matter = .yes ∧
      allocation check_a143e5bd4fff_6 x = .yes ∧ x.performed check_a143e5bd4fff_6.office check_a143e5bd4fff_6.matter = .no :=
  missing_iff _ _
example : tests check_a143e5bd4fff_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
