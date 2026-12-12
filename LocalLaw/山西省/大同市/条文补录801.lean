import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第五条（节选）　市文物主管部门负责对云冈石窟及其附属文物的保护实施监督管理。
直接负责事项
-/
def check_200a2db448db_5 : Rule := ⟨.direct, "市文物主管部门", "对云冈石窟及其附属文物的保护实施监督管理"⟩
theorem rule_200a2db448db_5 (x : Record) :
    assess check_200a2db448db_5 x = .missing ↔
      x.inScope check_200a2db448db_5.office check_200a2db448db_5.matter = .yes ∧
      allocation check_200a2db448db_5 x = .yes ∧ x.performed check_200a2db448db_5.office check_200a2db448db_5.matter = .no :=
  missing_iff _ _
example : tests check_200a2db448db_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第三十二条（节选）　代表资格审查委员会负责对补选的本届乡、镇人民代表大会代表和当选的下一届乡、镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_5b8472ceeae1_32 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡、镇人民代表大会代表和当选的下一届乡、镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_5b8472ceeae1_32 (x : Record) :
    assess check_5b8472ceeae1_32 x = .missing ↔
      x.inScope check_5b8472ceeae1_32.office check_5b8472ceeae1_32.matter = .yes ∧
      allocation check_5b8472ceeae1_32 x = .yes ∧ x.performed check_5b8472ceeae1_32.office check_5b8472ceeae1_32.matter = .no :=
  missing_iff _ _
example : tests check_5b8472ceeae1_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第二十六条（节选）　市人民代表大会财政经济委员会负责对市人民政府提请审查批准的计划调整方案和预算部分变更方案进行初步审查。
直接负责事项
-/
def check_d204bd00ac2f_26 : Rule := ⟨.direct, "市人民代表大会财政经济委员会", "对市人民政府提请审查批准的计划调整方案和预算部分变更方案进行初步审查"⟩
theorem rule_d204bd00ac2f_26 (x : Record) :
    assess check_d204bd00ac2f_26 x = .missing ↔
      x.inScope check_d204bd00ac2f_26.office check_d204bd00ac2f_26.matter = .yes ∧
      allocation check_d204bd00ac2f_26 x = .yes ∧ x.performed check_d204bd00ac2f_26.office check_d204bd00ac2f_26.matter = .no :=
  missing_iff _ _
example : tests check_d204bd00ac2f_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市人民防空工程建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744dda79bb0a00
原文节选
第五条（节选）　市、县人民防空主管部门负责本行政区域内的人民防空工程建设和管理工作。
直接负责事项
-/
def check_487e52c86d28_5 : Rule := ⟨.direct, "市、县人民防空主管部门", "本行政区域内的人民防空工程建设和管理工作"⟩
theorem rule_487e52c86d28_5 (x : Record) :
    assess check_487e52c86d28_5 x = .missing ↔
      x.inScope check_487e52c86d28_5.office check_487e52c86d28_5.matter = .yes ∧
      allocation check_487e52c86d28_5 x = .yes ∧ x.performed check_487e52c86d28_5.office check_487e52c86d28_5.matter = .no :=
  missing_iff _ _
example : tests check_487e52c86d28_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第三条（节选）　市、县（区）人民政府文物主管部门负责本行政区域内博物馆的监督管理工作。
直接负责事项
-/
def check_40e50f5f2d1b_3 : Rule := ⟨.direct, "市、县（区）人民政府文物主管部门", "本行政区域内博物馆的监督管理工作"⟩
theorem rule_40e50f5f2d1b_3 (x : Record) :
    assess check_40e50f5f2d1b_3 x = .missing ↔
      x.inScope check_40e50f5f2d1b_3.office check_40e50f5f2d1b_3.matter = .yes ∧
      allocation check_40e50f5f2d1b_3 x = .yes ∧ x.performed check_40e50f5f2d1b_3.office check_40e50f5f2d1b_3.matter = .no :=
  missing_iff _ _
example : tests check_40e50f5f2d1b_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第四条（节选）　市、县（区）商务主管部门负责本行政区域内再生资源回收利用的监督管理。
直接负责事项
-/
def check_b32ac3500a45_4 : Rule := ⟨.direct, "市、县（区）商务主管部门", "本行政区域内再生资源回收利用的监督管理"⟩
theorem rule_b32ac3500a45_4 (x : Record) :
    assess check_b32ac3500a45_4 x = .missing ↔
      x.inScope check_b32ac3500a45_4.office check_b32ac3500a45_4.matter = .yes ∧
      allocation check_b32ac3500a45_4 x = .yes ∧ x.performed check_b32ac3500a45_4.office check_b32ac3500a45_4.matter = .no :=
  missing_iff _ _
example : tests check_b32ac3500a45_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第四条（节选）　各相关部门按照各自的职责，协同做好农村公路养护管理工作。
职责分工事项
-/
def check_fdc9dd0261d6_4 : Rule := ⟨.allocated, "各相关部门", "协同做好农村公路养护管理工作"⟩
theorem rule_fdc9dd0261d6_4 (x : Record) :
    assess check_fdc9dd0261d6_4 x = .missing ↔
      x.inScope check_fdc9dd0261d6_4.office check_fdc9dd0261d6_4.matter = .yes ∧
      allocation check_fdc9dd0261d6_4 x = .yes ∧ x.performed check_fdc9dd0261d6_4.office check_fdc9dd0261d6_4.matter = .no :=
  missing_iff _ _
example : tests check_fdc9dd0261d6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第六条（节选）　市人民政府规划和自然资源主管部门负责地下空间的规划、用地和不动产登记管理工作。
直接负责事项
-/
def check_d8950c058a24_6 : Rule := ⟨.direct, "市人民政府规划和自然资源主管部门", "地下空间的规划、用地和不动产登记管理工作"⟩
theorem rule_d8950c058a24_6 (x : Record) :
    assess check_d8950c058a24_6 x = .missing ↔
      x.inScope check_d8950c058a24_6.office check_d8950c058a24_6.matter = .yes ∧
      allocation check_d8950c058a24_6 x = .yes ∧ x.performed check_d8950c058a24_6.office check_d8950c058a24_6.matter = .no :=
  missing_iff _ _
example : tests check_d8950c058a24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第六条（节选）　县城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_f61218c63b89_6 : Rule := ⟨.direct, "县城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_f61218c63b89_6 (x : Record) :
    assess check_f61218c63b89_6 x = .missing ↔
      x.inScope check_f61218c63b89_6.office check_f61218c63b89_6.matter = .yes ∧
      allocation check_f61218c63b89_6 x = .yes ∧ x.performed check_f61218c63b89_6.office check_f61218c63b89_6.matter = .no :=
  missing_iff _ _
example : tests check_f61218c63b89_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第四条（节选）　市城市供水行政主管部门负责全市城市供水管理工作。
直接负责事项
-/
def check_5134dad0058b_4 : Rule := ⟨.direct, "市城市供水行政主管部门", "全市城市供水管理工作"⟩
theorem rule_5134dad0058b_4 (x : Record) :
    assess check_5134dad0058b_4 x = .missing ↔
      x.inScope check_5134dad0058b_4.office check_5134dad0058b_4.matter = .yes ∧
      allocation check_5134dad0058b_4 x = .yes ∧ x.performed check_5134dad0058b_4.office check_5134dad0058b_4.matter = .no :=
  missing_iff _ _
example : tests check_5134dad0058b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四条（节选）　住房和城乡建设、农业农村、卫生健康、市场监督管理等有关部门应当按照各自职责做好养犬管理相关工作。
职责分工事项
-/
def check_5432534a8641_4 : Rule := ⟨.allocated, "住房和城乡建设、农业农村、卫生健康、市场监督管理等有关部门", "做好养犬管理相关工作"⟩
theorem rule_5432534a8641_4 (x : Record) :
    assess check_5432534a8641_4 x = .missing ↔
      x.inScope check_5432534a8641_4.office check_5432534a8641_4.matter = .yes ∧
      allocation check_5432534a8641_4 x = .yes ∧ x.performed check_5432534a8641_4.office check_5432534a8641_4.matter = .no :=
  missing_iff _ _
example : tests check_5432534a8641_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第四条（节选）　市人民政府城市市容和环境卫生主管部门负责本市行政区域内的城市市容和环境卫生管理工作。
直接负责事项
-/
def check_c4f271ab3711_4 : Rule := ⟨.direct, "市人民政府城市市容和环境卫生主管部门", "本市行政区域内的城市市容和环境卫生管理工作"⟩
theorem rule_c4f271ab3711_4 (x : Record) :
    assess check_c4f271ab3711_4 x = .missing ↔
      x.inScope check_c4f271ab3711_4.office check_c4f271ab3711_4.matter = .yes ∧
      allocation check_c4f271ab3711_4 x = .yes ∧ x.performed check_c4f271ab3711_4.office check_c4f271ab3711_4.matter = .no :=
  missing_iff _ _
example : tests check_c4f271ab3711_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第五条（节选）　市人民政府城市绿化主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_5b060620975d_5 : Rule := ⟨.direct, "市人民政府城市绿化主管部门", "全市城市绿化工作"⟩
theorem rule_5b060620975d_5 (x : Record) :
    assess check_5b060620975d_5 x = .missing ↔
      x.inScope check_5b060620975d_5.office check_5b060620975d_5.matter = .yes ∧
      allocation check_5b060620975d_5 x = .yes ∧ x.performed check_5b060620975d_5.office check_5b060620975d_5.matter = .no :=
  missing_iff _ _
example : tests check_5b060620975d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第七条（节选）　市人民政府其他有关行业行政主管部门应当按照各自职责分工，协同城市节约用水行政主管部门做好城市节约用水管理工作。
职责分工事项
-/
def check_f0669015943f_7 : Rule := ⟨.allocated, "市人民政府其他有关行业行政主管部门", "协同城市节约用水行政主管部门做好城市节约用水管理工作"⟩
theorem rule_f0669015943f_7 (x : Record) :
    assess check_f0669015943f_7 x = .missing ↔
      x.inScope check_f0669015943f_7.office check_f0669015943f_7.matter = .yes ∧
      allocation check_f0669015943f_7 x = .yes ∧ x.performed check_f0669015943f_7.office check_f0669015943f_7.matter = .no :=
  missing_iff _ _
example : tests check_f0669015943f_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第五条（节选）　市、县（区）人民政府其他有关部门按照各自职责做好排水与污水处理相关工作。
职责分工事项
-/
def check_81893798a640_5 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门", "做好排水与污水处理相关工作"⟩
theorem rule_81893798a640_5 (x : Record) :
    assess check_81893798a640_5 x = .missing ↔
      x.inScope check_81893798a640_5.office check_81893798a640_5.matter = .yes ∧
      allocation check_81893798a640_5 x = .yes ∧ x.performed check_81893798a640_5.office check_81893798a640_5.matter = .no :=
  missing_iff _ _
example : tests check_81893798a640_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第五条（节选）　市、流域内县人民政府水行政主管部门负责本行政区域内水资源管理、河流生态修复与保护、水土保持的统一监督管理；
直接负责事项
-/
def check_347b81e41c5a_5 : Rule := ⟨.direct, "市、流域内县人民政府水行政主管部门", "本行政区域内水资源管理、河流生态修复与保护、水土保持的统一监督管理"⟩
theorem rule_347b81e41c5a_5 (x : Record) :
    assess check_347b81e41c5a_5 x = .missing ↔
      x.inScope check_347b81e41c5a_5.office check_347b81e41c5a_5.matter = .yes ∧
      allocation check_347b81e41c5a_5 x = .yes ∧ x.performed check_347b81e41c5a_5.office check_347b81e41c5a_5.matter = .no :=
  missing_iff _ _
example : tests check_347b81e41c5a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四条（节选）　市、县（区）人民政府其他有关部门按照各自职责做好市政设施管理相关工作。
职责分工事项
-/
def check_945a181b61ed_4 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门", "做好市政设施管理相关工作"⟩
theorem rule_945a181b61ed_4 (x : Record) :
    assess check_945a181b61ed_4 x = .missing ↔
      x.inScope check_945a181b61ed_4.office check_945a181b61ed_4.matter = .yes ∧
      allocation check_945a181b61ed_4 x = .yes ∧ x.performed check_945a181b61ed_4.office check_945a181b61ed_4.matter = .no :=
  missing_iff _ _
example : tests check_945a181b61ed_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第四条（节选）　县（区）住房城乡建设主管部门负责本辖区内的建筑安全生产监督管理。
直接负责事项
-/
def check_163982b22200_4 : Rule := ⟨.direct, "县（区）住房城乡建设主管部门", "本辖区内的建筑安全生产监督管理"⟩
theorem rule_163982b22200_4 (x : Record) :
    assess check_163982b22200_4 x = .missing ↔
      x.inScope check_163982b22200_4.office check_163982b22200_4.matter = .yes ∧
      allocation check_163982b22200_4 x = .yes ∧ x.performed check_163982b22200_4.office check_163982b22200_4.matter = .no :=
  missing_iff _ _
example : tests check_163982b22200_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第五条（节选）　市住房城乡建设主管部门负责本市建筑节能的监督管理工作。
直接负责事项
-/
def check_f8c9cf8043e2_5 : Rule := ⟨.direct, "市住房城乡建设主管部门", "本市建筑节能的监督管理工作"⟩
theorem rule_f8c9cf8043e2_5 (x : Record) :
    assess check_f8c9cf8043e2_5 x = .missing ↔
      x.inScope check_f8c9cf8043e2_5.office check_f8c9cf8043e2_5.matter = .yes ∧
      allocation check_f8c9cf8043e2_5 x = .yes ∧ x.performed check_f8c9cf8043e2_5.office check_f8c9cf8043e2_5.matter = .no :=
  missing_iff _ _
example : tests check_f8c9cf8043e2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第五条（节选）　市、县（区）规划和自然资源主管部门负责本行政区域内户外广告的规划建设审核及其监督管理。
直接负责事项
-/
def check_bb825c5980f3_5 : Rule := ⟨.direct, "市、县（区）规划和自然资源主管部门", "本行政区域内户外广告的规划建设审核及其监督管理"⟩
theorem rule_bb825c5980f3_5 (x : Record) :
    assess check_bb825c5980f3_5 x = .missing ↔
      x.inScope check_bb825c5980f3_5.office check_bb825c5980f3_5.matter = .yes ∧
      allocation check_bb825c5980f3_5 x = .yes ∧ x.performed check_bb825c5980f3_5.office check_bb825c5980f3_5.matter = .no :=
  missing_iff _ _
example : tests check_bb825c5980f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第四条（节选）　市、县散装水泥和预拌混凝土行政主管部门负责本行政区域内发展散装水泥和预拌混凝土的监督管理工作。
直接负责事项
-/
def check_7eb7bb3d4109_4 : Rule := ⟨.direct, "市、县散装水泥和预拌混凝土行政主管部门", "本行政区域内发展散装水泥和预拌混凝土的监督管理工作"⟩
theorem rule_7eb7bb3d4109_4 (x : Record) :
    assess check_7eb7bb3d4109_4 x = .missing ↔
      x.inScope check_7eb7bb3d4109_4.office check_7eb7bb3d4109_4.matter = .yes ∧
      allocation check_7eb7bb3d4109_4 x = .yes ∧ x.performed check_7eb7bb3d4109_4.office check_7eb7bb3d4109_4.matter = .no :=
  missing_iff _ _
example : tests check_7eb7bb3d4109_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第五条（节选）　市、县散装水泥和预拌混凝土管理机构负责本行政区域内散装水泥和预拌混凝土行政管理的具体工作。
直接负责事项
-/
def check_7eb7bb3d4109_5 : Rule := ⟨.direct, "市、县散装水泥和预拌混凝土管理机构", "本行政区域内散装水泥和预拌混凝土行政管理的具体工作"⟩
theorem rule_7eb7bb3d4109_5 (x : Record) :
    assess check_7eb7bb3d4109_5 x = .missing ↔
      x.inScope check_7eb7bb3d4109_5.office check_7eb7bb3d4109_5.matter = .yes ∧
      allocation check_7eb7bb3d4109_5 x = .yes ∧ x.performed check_7eb7bb3d4109_5.office check_7eb7bb3d4109_5.matter = .no :=
  missing_iff _ _
example : tests check_7eb7bb3d4109_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第五条（节选）　市人民政府文瀛湖保护主管部门负责文瀛湖的保护、利用以及监督管理工作；
直接负责事项
-/
def check_49f911ba85e6_5 : Rule := ⟨.direct, "市人民政府文瀛湖保护主管部门", "文瀛湖的保护、利用以及监督管理工作"⟩
theorem rule_49f911ba85e6_5 (x : Record) :
    assess check_49f911ba85e6_5 x = .missing ↔
      x.inScope check_49f911ba85e6_5.office check_49f911ba85e6_5.matter = .yes ∧
      allocation check_49f911ba85e6_5 x = .yes ∧ x.performed check_49f911ba85e6_5.office check_49f911ba85e6_5.matter = .no :=
  missing_iff _ _
example : tests check_49f911ba85e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第五条（节选）　市、县（区）人民政府旅游主管部门负责本行政区域内旅游业的统筹协调、行业指导、公共服务、产业发展、市场监管、旅游安全和旅游形象推广等工作。
直接负责事项
-/
def check_6749ea80942f_5 : Rule := ⟨.direct, "市、县（区）人民政府旅游主管部门", "本行政区域内旅游业的统筹协调、行业指导、公共服务、产业发展、市场监管、旅游安全和旅游形象推广等工作"⟩
theorem rule_6749ea80942f_5 (x : Record) :
    assess check_6749ea80942f_5 x = .missing ↔
      x.inScope check_6749ea80942f_5.office check_6749ea80942f_5.matter = .yes ∧
      allocation check_6749ea80942f_5 x = .yes ∧ x.performed check_6749ea80942f_5.office check_6749ea80942f_5.matter = .no :=
  missing_iff _ _
example : tests check_6749ea80942f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第四条（节选）　市人民政府生态环境主管部门负责本市机动车排气污染防治工作的统一监督管理。
直接负责事项
-/
def check_cdff58aa8f4d_4 : Rule := ⟨.direct, "市人民政府生态环境主管部门", "本市机动车排气污染防治工作的统一监督管理"⟩
theorem rule_cdff58aa8f4d_4 (x : Record) :
    assess check_cdff58aa8f4d_4 x = .missing ↔
      x.inScope check_cdff58aa8f4d_4.office check_cdff58aa8f4d_4.matter = .yes ∧
      allocation check_cdff58aa8f4d_4 x = .yes ∧ x.performed check_cdff58aa8f4d_4.office check_cdff58aa8f4d_4.matter = .no :=
  missing_iff _ _
example : tests check_cdff58aa8f4d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ea7321ddd
原文节选
第二条（节选）　各县（区）民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_4282971dfe6b_2 : Rule := ⟨.direct, "各县（区）民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_4282971dfe6b_2 (x : Record) :
    assess check_4282971dfe6b_2 x = .missing ↔
      x.inScope check_4282971dfe6b_2.office check_4282971dfe6b_2.matter = .yes ∧
      allocation check_4282971dfe6b_2 x = .yes ∧ x.performed check_4282971dfe6b_2.office check_4282971dfe6b_2.matter = .no :=
  missing_iff _ _
example : tests check_4282971dfe6b_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市气象设施和探测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744db9de220c69
原文节选
第五条（节选）　市、县（区）气象主管机构负责气象设施和探测环境的保护工作。
直接负责事项
-/
def check_1559e72d6e75_5 : Rule := ⟨.direct, "市、县（区）气象主管机构", "气象设施和探测环境的保护工作"⟩
theorem rule_1559e72d6e75_5 (x : Record) :
    assess check_1559e72d6e75_5 x = .missing ↔
      x.inScope check_1559e72d6e75_5.office check_1559e72d6e75_5.matter = .yes ∧
      allocation check_1559e72d6e75_5 x = .yes ∧ x.performed check_1559e72d6e75_5.office check_1559e72d6e75_5.matter = .no :=
  missing_iff _ _
example : tests check_1559e72d6e75_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第五条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内水土保持工作。
直接负责事项
-/
def check_361576ddd06d_5 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内水土保持工作"⟩
theorem rule_361576ddd06d_5 (x : Record) :
    assess check_361576ddd06d_5 x = .missing ↔
      x.inScope check_361576ddd06d_5.office check_361576ddd06d_5.matter = .yes ∧
      allocation check_361576ddd06d_5 x = .yes ∧ x.performed check_361576ddd06d_5.office check_361576ddd06d_5.matter = .no :=
  missing_iff _ _
example : tests check_361576ddd06d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第四条（节选）　市人民政府负责全市河道的统一规划、统一管理；
直接负责事项
-/
def check_3d83fec97de0_4 : Rule := ⟨.direct, "市人民政府", "全市河道的统一规划、统一管理"⟩
theorem rule_3d83fec97de0_4 (x : Record) :
    assess check_3d83fec97de0_4 x = .missing ↔
      x.inScope check_3d83fec97de0_4.office check_3d83fec97de0_4.matter = .yes ∧
      allocation check_3d83fec97de0_4 x = .yes ∧ x.performed check_3d83fec97de0_4.office check_3d83fec97de0_4.matter = .no :=
  missing_iff _ _
example : tests check_3d83fec97de0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第五条（节选）　市人民政府水行政主管部门负责泉域水资源保护的监督管理工作。
直接负责事项
-/
def check_0d75c8bb2881_5 : Rule := ⟨.direct, "市人民政府水行政主管部门", "泉域水资源保护的监督管理工作"⟩
theorem rule_0d75c8bb2881_5 (x : Record) :
    assess check_0d75c8bb2881_5 x = .missing ↔
      x.inScope check_0d75c8bb2881_5.office check_0d75c8bb2881_5.matter = .yes ∧
      allocation check_0d75c8bb2881_5 x = .yes ∧ x.performed check_0d75c8bb2881_5.office check_0d75c8bb2881_5.matter = .no :=
  missing_iff _ _
example : tests check_0d75c8bb2881_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第四条（节选）　市、县（区）人民政府住房和城乡建设主管部门负责组织推进海绵城市建设管理工作。
直接负责事项
-/
def check_f1fbfd5b9a98_4 : Rule := ⟨.direct, "市、县（区）人民政府住房和城乡建设主管部门", "组织推进海绵城市建设管理工作"⟩
theorem rule_f1fbfd5b9a98_4 (x : Record) :
    assess check_f1fbfd5b9a98_4 x = .missing ↔
      x.inScope check_f1fbfd5b9a98_4.office check_f1fbfd5b9a98_4.matter = .yes ∧
      allocation check_f1fbfd5b9a98_4 x = .yes ∧ x.performed check_f1fbfd5b9a98_4.office check_f1fbfd5b9a98_4.matter = .no :=
  missing_iff _ _
example : tests check_f1fbfd5b9a98_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第五条（节选）　市、县（区）人民政府林业草原主管部门负责湿地保护、修复和监督管理等工作。
直接负责事项
-/
def check_cf50ac249548_5 : Rule := ⟨.direct, "市、县（区）人民政府林业草原主管部门", "湿地保护、修复和监督管理等工作"⟩
theorem rule_cf50ac249548_5 (x : Record) :
    assess check_cf50ac249548_5 x = .missing ↔
      x.inScope check_cf50ac249548_5.office check_cf50ac249548_5.matter = .yes ∧
      allocation check_cf50ac249548_5 x = .yes ∧ x.performed check_cf50ac249548_5.office check_cf50ac249548_5.matter = .no :=
  missing_iff _ _
example : tests check_cf50ac249548_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第五条（节选）　市、县（区）规划和自然资源主管部门负责本行政区域内煤炭资源勘查、开发利用和保护的监督管理。
直接负责事项
-/
def check_a58592d3c24a_5 : Rule := ⟨.direct, "市、县（区）规划和自然资源主管部门", "本行政区域内煤炭资源勘查、开发利用和保护的监督管理"⟩
theorem rule_a58592d3c24a_5 (x : Record) :
    assess check_a58592d3c24a_5 x = .missing ↔
      x.inScope check_a58592d3c24a_5.office check_a58592d3c24a_5.matter = .yes ∧
      allocation check_a58592d3c24a_5 x = .yes ∧ x.performed check_a58592d3c24a_5.office check_a58592d3c24a_5.matter = .no :=
  missing_iff _ _
example : tests check_a58592d3c24a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第五条（节选）　市、县（区）人民政府生态环境主管部门负责本行政区域内燃煤污染防治的统一监督管理。
直接负责事项
-/
def check_712ad7bfcee8_5 : Rule := ⟨.direct, "市、县（区）人民政府生态环境主管部门", "本行政区域内燃煤污染防治的统一监督管理"⟩
theorem rule_712ad7bfcee8_5 (x : Record) :
    assess check_712ad7bfcee8_5 x = .missing ↔
      x.inScope check_712ad7bfcee8_5.office check_712ad7bfcee8_5.matter = .yes ∧
      allocation check_712ad7bfcee8_5 x = .yes ∧ x.performed check_712ad7bfcee8_5.office check_712ad7bfcee8_5.matter = .no :=
  missing_iff _ _
example : tests check_712ad7bfcee8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第四条（节选）　市人民政府物业管理主管部门负责本市物业管理活动的监督管理工作。
直接负责事项
-/
def check_e3545483c009_4 : Rule := ⟨.direct, "市人民政府物业管理主管部门", "本市物业管理活动的监督管理工作"⟩
theorem rule_e3545483c009_4 (x : Record) :
    assess check_e3545483c009_4 x = .missing ↔
      x.inScope check_e3545483c009_4.office check_e3545483c009_4.matter = .yes ∧
      allocation check_e3545483c009_4 x = .yes ∧ x.performed check_e3545483c009_4.office check_e3545483c009_4.matter = .no :=
  missing_iff _ _
example : tests check_e3545483c009_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第四条（节选）　市、县（区）人民政府负责本辖区电动车的监督管理工作。
直接负责事项
-/
def check_e5991f501558_4 : Rule := ⟨.direct, "市、县（区）人民政府", "本辖区电动车的监督管理工作"⟩
theorem rule_e5991f501558_4 (x : Record) :
    assess check_e5991f501558_4 x = .missing ↔
      x.inScope check_e5991f501558_4.office check_e5991f501558_4.matter = .yes ∧
      allocation check_e5991f501558_4 x = .yes ∧ x.performed check_e5991f501558_4.office check_e5991f501558_4.matter = .no :=
  missing_iff _ _
example : tests check_e5991f501558_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第四条（节选）　市、县（区）特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_939d1fcd30ea_4 : Rule := ⟨.direct, "市、县（区）特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_939d1fcd30ea_4 (x : Record) :
    assess check_939d1fcd30ea_4 x = .missing ↔
      x.inScope check_939d1fcd30ea_4.office check_939d1fcd30ea_4.matter = .yes ∧
      allocation check_939d1fcd30ea_4 x = .yes ∧ x.performed check_939d1fcd30ea_4.office check_939d1fcd30ea_4.matter = .no :=
  missing_iff _ _
example : tests check_939d1fcd30ea_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第四条（节选）　市人民政府负责推行行政执法责任制工作。
直接负责事项
-/
def check_5fe93e8bc769_4 : Rule := ⟨.direct, "市人民政府", "推行行政执法责任制工作"⟩
theorem rule_5fe93e8bc769_4 (x : Record) :
    assess check_5fe93e8bc769_4 x = .missing ↔
      x.inScope check_5fe93e8bc769_4.office check_5fe93e8bc769_4.matter = .yes ∧
      allocation check_5fe93e8bc769_4 x = .yes ∧ x.performed check_5fe93e8bc769_4.office check_5fe93e8bc769_4.matter = .no :=
  missing_iff _ _
example : tests check_5fe93e8bc769_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
原文节选
第五条（节选）　市城市管理部门负责全市餐厨废弃物产生、收集、运输和处置的监督管理工作；
直接负责事项
-/
def check_484ceb686cc5_5 : Rule := ⟨.direct, "市城市管理部门", "全市餐厨废弃物产生、收集、运输和处置的监督管理工作"⟩
theorem rule_484ceb686cc5_5 (x : Record) :
    assess check_484ceb686cc5_5 x = .missing ↔
      x.inScope check_484ceb686cc5_5.office check_484ceb686cc5_5.matter = .yes ∧
      allocation check_484ceb686cc5_5 x = .yes ∧ x.performed check_484ceb686cc5_5.office check_484ceb686cc5_5.matter = .no :=
  missing_iff _ _
example : tests check_484ceb686cc5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第四条（节选）　各相关部门按照各自的职责，协同生态环境主管部门对饮用水水源的保护实施监督管理。
职责分工事项
-/
def check_c27d2bfe9133_4 : Rule := ⟨.allocated, "各相关部门", "协同生态环境主管部门对饮用水水源的保护实施监督管理"⟩
theorem rule_c27d2bfe9133_4 (x : Record) :
    assess check_c27d2bfe9133_4 x = .missing ↔
      x.inScope check_c27d2bfe9133_4.office check_c27d2bfe9133_4.matter = .yes ∧
      allocation check_c27d2bfe9133_4 x = .yes ∧ x.performed check_c27d2bfe9133_4.office check_c27d2bfe9133_4.matter = .no :=
  missing_iff _ _
example : tests check_c27d2bfe9133_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第五条（节选）　市人民政府规划和自然资源主管部门负责对大同火山群保护、利用的监督管理。
直接负责事项
-/
def check_1fa4be074cf1_5 : Rule := ⟨.direct, "市人民政府规划和自然资源主管部门", "对大同火山群保护、利用的监督管理"⟩
theorem rule_1fa4be074cf1_5 (x : Record) :
    assess check_1fa4be074cf1_5 x = .missing ↔
      x.inScope check_1fa4be074cf1_5.office check_1fa4be074cf1_5.matter = .yes ∧
      allocation check_1fa4be074cf1_5 x = .yes ∧ x.performed check_1fa4be074cf1_5.office check_1fa4be074cf1_5.matter = .no :=
  missing_iff _ _
example : tests check_1fa4be074cf1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第五条（节选）　浑源县人民政府负责恒山风景名胜区的保护、建设、利用和管理工作。
直接负责事项
-/
def check_3c85cd6c83a1_5 : Rule := ⟨.direct, "浑源县人民政府", "恒山风景名胜区的保护、建设、利用和管理工作"⟩
theorem rule_3c85cd6c83a1_5 (x : Record) :
    assess check_3c85cd6c83a1_5 x = .missing ↔
      x.inScope check_3c85cd6c83a1_5.office check_3c85cd6c83a1_5.matter = .yes ∧
      allocation check_3c85cd6c83a1_5 x = .yes ∧ x.performed check_3c85cd6c83a1_5.office check_3c85cd6c83a1_5.matter = .no :=
  missing_iff _ _
example : tests check_3c85cd6c83a1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
