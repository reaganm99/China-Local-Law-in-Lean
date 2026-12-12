import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第五条（节选）　市人民政府和新城区、回民区、玉泉区、赛罕区人民政府园林建设主管部门负责本辖区内环城水带的园林绿化及其设施日常养护工作。
直接负责事项
-/
def check_40258fe1ead0_5 : Rule := ⟨.direct, "市人民政府和新城区、回民区、玉泉区、赛罕区人民政府园林建设主管部门", "本辖区内环城水带的园林绿化及其设施日常养护工作"⟩
theorem rule_40258fe1ead0_5 (x : Record) :
    assess check_40258fe1ead0_5 x = .missing ↔
      x.inScope check_40258fe1ead0_5.office check_40258fe1ead0_5.matter = .yes ∧
      allocation check_40258fe1ead0_5 x = .yes ∧ x.performed check_40258fe1ead0_5.office check_40258fe1ead0_5.matter = .no :=
  missing_iff _ _
example : tests check_40258fe1ead0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二十九条（节选）　常务委员会代表工作部门负责代表联系工作；
直接负责事项
-/
def check_271db2382d6f_29 : Rule := ⟨.direct, "常务委员会代表工作部门", "代表联系工作"⟩
theorem rule_271db2382d6f_29 (x : Record) :
    assess check_271db2382d6f_29 x = .missing ↔
      x.inScope check_271db2382d6f_29.office check_271db2382d6f_29.matter = .yes ∧
      allocation check_271db2382d6f_29 x = .yes ∧ x.performed check_271db2382d6f_29.office check_271db2382d6f_29.matter = .no :=
  missing_iff _ _
example : tests check_271db2382d6f_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十二条（节选）　旗县区人民政府物业行政主管部门负责物业服务人信用信息的录入、核实和确认工作。
直接负责事项
-/
def check_09efb66b2d87_12 : Rule := ⟨.direct, "旗县区人民政府物业行政主管部门", "物业服务人信用信息的录入、核实和确认工作"⟩
theorem rule_09efb66b2d87_12 (x : Record) :
    assess check_09efb66b2d87_12 x = .missing ↔
      x.inScope check_09efb66b2d87_12.office check_09efb66b2d87_12.matter = .yes ∧
      allocation check_09efb66b2d87_12 x = .yes ∧ x.performed check_09efb66b2d87_12.office check_09efb66b2d87_12.matter = .no :=
  missing_iff _ _
example : tests check_09efb66b2d87_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市促进中医药发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f74b1e82c1d2a
原文节选
第四条（节选）　市人民政府卫生健康行政主管部门负责本市中医药管理的相关工作。
直接负责事项
-/
def check_12f800b63261_4 : Rule := ⟨.direct, "市人民政府卫生健康行政主管部门", "本市中医药管理的相关工作"⟩
theorem rule_12f800b63261_4 (x : Record) :
    assess check_12f800b63261_4 x = .missing ↔
      x.inScope check_12f800b63261_4.office check_12f800b63261_4.matter = .yes ∧
      allocation check_12f800b63261_4 x = .yes ∧ x.performed check_12f800b63261_4.office check_12f800b63261_4.matter = .no :=
  missing_iff _ _
example : tests check_12f800b63261_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第九条（节选）　民政、住房和城乡建设、卫生健康、市场监督等相关部门在各自职责范围内做好养犬管理工作。
职责分工事项
-/
def check_56534298c201_9 : Rule := ⟨.allocated, "民政、住房和城乡建设、卫生健康、市场监督等相关部门", "做好养犬管理工作"⟩
theorem rule_56534298c201_9 (x : Record) :
    assess check_56534298c201_9 x = .missing ↔
      x.inScope check_56534298c201_9.office check_56534298c201_9.matter = .yes ∧
      allocation check_56534298c201_9 x = .yes ∧ x.performed check_56534298c201_9.office check_56534298c201_9.matter = .no :=
  missing_iff _ _
example : tests check_56534298c201_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第四条（节选）　市、旗县区人民政府住房和城乡建设主管部门负责再生水设施的规划、建设的监督管理工作。
直接负责事项
-/
def check_f939f8f6d0f4_4 : Rule := ⟨.direct, "市、旗县区人民政府住房和城乡建设主管部门", "再生水设施的规划、建设的监督管理工作"⟩
theorem rule_f939f8f6d0f4_4 (x : Record) :
    assess check_f939f8f6d0f4_4 x = .missing ↔
      x.inScope check_f939f8f6d0f4_4.office check_f939f8f6d0f4_4.matter = .yes ∧
      allocation check_f939f8f6d0f4_4 x = .yes ∧ x.performed check_f939f8f6d0f4_4.office check_f939f8f6d0f4_4.matter = .no :=
  missing_iff _ _
example : tests check_f939f8f6d0f4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第五条（节选）　市、旗县区人民政府负责本行政区域内的博物馆事业发展。
直接负责事项
-/
def check_088866b86a31_5 : Rule := ⟨.direct, "市、旗县区人民政府", "本行政区域内的博物馆事业发展"⟩
theorem rule_088866b86a31_5 (x : Record) :
    assess check_088866b86a31_5 x = .missing ↔
      x.inScope check_088866b86a31_5.office check_088866b86a31_5.matter = .yes ∧
      allocation check_088866b86a31_5 x = .yes ∧ x.performed check_088866b86a31_5.office check_088866b86a31_5.matter = .no :=
  missing_iff _ _
example : tests check_088866b86a31_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第四条（节选）　市、旗县区人民政府负责组织领导古树名木保护管理工作。
直接负责事项
-/
def check_0f193815e908_4 : Rule := ⟨.direct, "市、旗县区人民政府", "组织领导古树名木保护管理工作"⟩
theorem rule_0f193815e908_4 (x : Record) :
    assess check_0f193815e908_4 x = .missing ↔
      x.inScope check_0f193815e908_4.office check_0f193815e908_4.matter = .yes ∧
      allocation check_0f193815e908_4 x = .yes ∧ x.performed check_0f193815e908_4.office check_0f193815e908_4.matter = .no :=
  missing_iff _ _
example : tests check_0f193815e908_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
原文节选
第五条（节选）　市和旗县区人民政府国防教育工作机构负责组织、指导、协调和检查本行政区域内的国防教育工作。
直接负责事项
-/
def check_e3b179dc95d2_5 : Rule := ⟨.direct, "市和旗县区人民政府国防教育工作机构", "组织、指导、协调和检查本行政区域内的国防教育工作"⟩
theorem rule_e3b179dc95d2_5 (x : Record) :
    assess check_e3b179dc95d2_5 x = .missing ↔
      x.inScope check_e3b179dc95d2_5.office check_e3b179dc95d2_5.matter = .yes ∧
      allocation check_e3b179dc95d2_5 x = .yes ∧ x.performed check_e3b179dc95d2_5.office check_e3b179dc95d2_5.matter = .no :=
  missing_iff _ _
example : tests check_e3b179dc95d2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93c5268159e7
原文节选
第五条（节选）　发展改革、民族事务、公安、财政、人力资源和社会保障、自然资源、住房和城乡建设、交通运输、文化旅游、市场监督管理等部门按照各自职责，协同做好地名管理工作。
职责分工事项
-/
def check_9eac690d36ba_5 : Rule := ⟨.allocated, "发展改革、民族事务、公安、财政、人力资源和社会保障、自然资源、住房和城乡建设、交通运输、文化旅游、市场监督管理等部门", "协同做好地名管理工作"⟩
theorem rule_9eac690d36ba_5 (x : Record) :
    assess check_9eac690d36ba_5 x = .missing ↔
      x.inScope check_9eac690d36ba_5.office check_9eac690d36ba_5.matter = .yes ∧
      allocation check_9eac690d36ba_5 x = .yes ∧ x.performed check_9eac690d36ba_5.office check_9eac690d36ba_5.matter = .no :=
  missing_iff _ _
example : tests check_9eac690d36ba_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第八条（节选）　镇、乡人民政府负责本行政区域内的镇规划、乡规划、村庄规划的编制和监督工作。
直接负责事项
-/
def check_24cb41f81f3e_8 : Rule := ⟨.direct, "镇、乡人民政府", "本行政区域内的镇规划、乡规划、村庄规划的编制和监督工作"⟩
theorem rule_24cb41f81f3e_8 (x : Record) :
    assess check_24cb41f81f3e_8 x = .missing ↔
      x.inScope check_24cb41f81f3e_8.office check_24cb41f81f3e_8.matter = .yes ∧
      allocation check_24cb41f81f3e_8 x = .yes ∧ x.performed check_24cb41f81f3e_8.office check_24cb41f81f3e_8.matter = .no :=
  missing_iff _ _
example : tests check_24cb41f81f3e_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第四条（节选）　市人民政府供热行政主管部门负责本市城市规划区内的供热管理工作。
直接负责事项
-/
def check_56ef24c27cfe_4 : Rule := ⟨.direct, "市人民政府供热行政主管部门", "本市城市规划区内的供热管理工作"⟩
theorem rule_56ef24c27cfe_4 (x : Record) :
    assess check_56ef24c27cfe_4 x = .missing ↔
      x.inScope check_56ef24c27cfe_4.office check_56ef24c27cfe_4.matter = .yes ∧
      allocation check_56ef24c27cfe_4 x = .yes ∧ x.performed check_56ef24c27cfe_4.office check_56ef24c27cfe_4.matter = .no :=
  missing_iff _ _
example : tests check_56ef24c27cfe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第四条（节选）　市发展改革、公安、规划、交通、环保、市容等有关部门按照各自职责，配合做好城市公共汽车客运建设和管理工作。
职责分工事项
-/
def check_207b63113ee8_4 : Rule := ⟨.allocated, "市发展改革、公安、规划、交通、环保、市容等有关部门", "配合做好城市公共汽车客运建设和管理工作"⟩
theorem rule_207b63113ee8_4 (x : Record) :
    assess check_207b63113ee8_4 x = .missing ↔
      x.inScope check_207b63113ee8_4.office check_207b63113ee8_4.matter = .yes ∧
      allocation check_207b63113ee8_4 x = .yes ∧ x.performed check_207b63113ee8_4.office check_207b63113ee8_4.matter = .no :=
  missing_iff _ _
example : tests check_207b63113ee8_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第三条（节选）　市、区人民政府住房城乡建设主管部门负责本行政区域内房地产交易的监督管理。
直接负责事项
-/
def check_fc7e751185bc_3 : Rule := ⟨.direct, "市、区人民政府住房城乡建设主管部门", "本行政区域内房地产交易的监督管理"⟩
theorem rule_fc7e751185bc_3 (x : Record) :
    assess check_fc7e751185bc_3 x = .missing ↔
      x.inScope check_fc7e751185bc_3.office check_fc7e751185bc_3.matter = .yes ∧
      allocation check_fc7e751185bc_3 x = .yes ∧ x.performed check_fc7e751185bc_3.office check_fc7e751185bc_3.matter = .no :=
  missing_iff _ _
example : tests check_fc7e751185bc_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第六条（节选）　市人民政府绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_e4c762e9c138_6 : Rule := ⟨.direct, "市人民政府绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_e4c762e9c138_6 (x : Record) :
    assess check_e4c762e9c138_6 x = .missing ↔
      x.inScope check_e4c762e9c138_6.office check_e4c762e9c138_6.matter = .yes ∧
      allocation check_e4c762e9c138_6 x = .yes ∧ x.performed check_e4c762e9c138_6.office check_e4c762e9c138_6.matter = .no :=
  missing_iff _ _
example : tests check_e4c762e9c138_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第六条（节选）　市国土资源行政主管部门负责基本菜田的土地权属管理、规划和监察工作；
直接负责事项
-/
def check_e87c20c9ba9e_6 : Rule := ⟨.direct, "市国土资源行政主管部门", "基本菜田的土地权属管理、规划和监察工作"⟩
theorem rule_e87c20c9ba9e_6 (x : Record) :
    assess check_e87c20c9ba9e_6 x = .missing ↔
      x.inScope check_e87c20c9ba9e_6.office check_e87c20c9ba9e_6.matter = .yes ∧
      allocation check_e87c20c9ba9e_6 x = .yes ∧ x.performed check_e87c20c9ba9e_6.office check_e87c20c9ba9e_6.matter = .no :=
  missing_iff _ _
example : tests check_e87c20c9ba9e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第六条（节选）　发展改革、工业和信息化、公安、住房和城乡建设、自然资源、城市管理、交通运输、农牧、市场监督管理、林业草原、园林等有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_27e40f54ab2c_6 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、住房和城乡建设、自然资源、城市管理、交通运输、农牧、市场监督管理、林业草原、园林等有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_27e40f54ab2c_6 (x : Record) :
    assess check_27e40f54ab2c_6 x = .missing ↔
      x.inScope check_27e40f54ab2c_6.office check_27e40f54ab2c_6.matter = .yes ∧
      allocation check_27e40f54ab2c_6 x = .yes ∧ x.performed check_27e40f54ab2c_6.office check_27e40f54ab2c_6.matter = .no :=
  missing_iff _ _
example : tests check_27e40f54ab2c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第五条（节选）　土默特左旗、新城区、回民区、赛罕区人民政府及其所属的城建、林业和草原、城管执法等主管部门负责所辖区域内的大青山前坡生态保护及相关行政执法工作。
直接负责事项
-/
def check_ccca55c5d98f_5 : Rule := ⟨.direct, "土默特左旗、新城区、回民区、赛罕区人民政府及其所属的城建、林业和草原、城管执法等主管部门", "所辖区域内的大青山前坡生态保护及相关行政执法工作"⟩
theorem rule_ccca55c5d98f_5 (x : Record) :
    assess check_ccca55c5d98f_5 x = .missing ↔
      x.inScope check_ccca55c5d98f_5.office check_ccca55c5d98f_5.matter = .yes ∧
      allocation check_ccca55c5d98f_5 x = .yes ∧ x.performed check_ccca55c5d98f_5.office check_ccca55c5d98f_5.matter = .no :=
  missing_iff _ _
example : tests check_ccca55c5d98f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第五条（节选）　土默特左旗、玉泉区、赛罕区人民政府负责本行政区域内大黑河郊野公园生态建设、保护利用和监督管理等工作。
直接负责事项
-/
def check_e2fa5d33bf04_5 : Rule := ⟨.direct, "土默特左旗、玉泉区、赛罕区人民政府", "本行政区域内大黑河郊野公园生态建设、保护利用和监督管理等工作"⟩
theorem rule_e2fa5d33bf04_5 (x : Record) :
    assess check_e2fa5d33bf04_5 x = .missing ↔
      x.inScope check_e2fa5d33bf04_5.office check_e2fa5d33bf04_5.matter = .yes ∧
      allocation check_e2fa5d33bf04_5 x = .yes ∧ x.performed check_e2fa5d33bf04_5.office check_e2fa5d33bf04_5.matter = .no :=
  missing_iff _ _
example : tests check_e2fa5d33bf04_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第六条（节选）　市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门负责大黑河郊野公园生态建设和日常养护工作。
直接负责事项
-/
def check_e2fa5d33bf04_6 : Rule := ⟨.direct, "市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门", "大黑河郊野公园生态建设和日常养护工作"⟩
theorem rule_e2fa5d33bf04_6 (x : Record) :
    assess check_e2fa5d33bf04_6 x = .missing ↔
      x.inScope check_e2fa5d33bf04_6.office check_e2fa5d33bf04_6.matter = .yes ∧
      allocation check_e2fa5d33bf04_6 x = .yes ∧ x.performed check_e2fa5d33bf04_6.office check_e2fa5d33bf04_6.matter = .no :=
  missing_iff _ _
example : tests check_e2fa5d33bf04_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文节选
第四条（节选）　市、旗县人民政府交通运输主管部门负责本行政区域内的出租汽车管理工作。
直接负责事项
-/
def check_36f1bc958b6e_4 : Rule := ⟨.direct, "市、旗县人民政府交通运输主管部门", "本行政区域内的出租汽车管理工作"⟩
theorem rule_36f1bc958b6e_4 (x : Record) :
    assess check_36f1bc958b6e_4 x = .missing ↔
      x.inScope check_36f1bc958b6e_4.office check_36f1bc958b6e_4.matter = .yes ∧
      allocation check_36f1bc958b6e_4 x = .yes ∧ x.performed check_36f1bc958b6e_4.office check_36f1bc958b6e_4.matter = .no :=
  missing_iff _ _
example : tests check_36f1bc958b6e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第六条（节选）　市、旗县区人民政府有关部门按照各自职责，共同做好促进就业相关工作。
职责分工事项
-/
def check_b867e2a67988_6 : Rule := ⟨.allocated, "市、旗县区人民政府有关部门", "共同做好促进就业相关工作"⟩
theorem rule_b867e2a67988_6 (x : Record) :
    assess check_b867e2a67988_6 x = .missing ↔
      x.inScope check_b867e2a67988_6.office check_b867e2a67988_6.matter = .yes ∧
      allocation check_b867e2a67988_6 x = .yes ∧ x.performed check_b867e2a67988_6.office check_b867e2a67988_6.matter = .no :=
  missing_iff _ _
example : tests check_b867e2a67988_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十一条（节选）　统计、人力资源和社会保障等部门依照各自职责开展劳动力资源调查统计。
职责分工事项
-/
def check_b867e2a67988_31 : Rule := ⟨.allocated, "统计、人力资源和社会保障等部门", "开展劳动力资源调查统计"⟩
theorem rule_b867e2a67988_31 (x : Record) :
    assess check_b867e2a67988_31 x = .missing ↔
      x.inScope check_b867e2a67988_31.office check_b867e2a67988_31.matter = .yes ∧
      allocation check_b867e2a67988_31 x = .yes ∧ x.performed check_b867e2a67988_31.office check_b867e2a67988_31.matter = .no :=
  missing_iff _ _
example : tests check_b867e2a67988_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文节选
第四条（节选）　公安、卫生健康、市场监督、城管执法等有关部门按照各自职责，配合生态环境主管部门做好废弃食用油脂监督管理工作。
职责分工事项
-/
def check_cea6d59afd3e_4 : Rule := ⟨.allocated, "公安、卫生健康、市场监督、城管执法等有关部门", "配合生态环境主管部门做好废弃食用油脂监督管理工作"⟩
theorem rule_cea6d59afd3e_4 (x : Record) :
    assess check_cea6d59afd3e_4 x = .missing ↔
      x.inScope check_cea6d59afd3e_4.office check_cea6d59afd3e_4.matter = .yes ∧
      allocation check_cea6d59afd3e_4 x = .yes ∧ x.performed check_cea6d59afd3e_4.office check_cea6d59afd3e_4.matter = .no :=
  missing_iff _ _
example : tests check_cea6d59afd3e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第五条（节选）　市、旗县区人民政府住房和城乡建设行政主管部门负责本行政区域内建设工程招标投标的监督管理。
直接负责事项
-/
def check_ec59706402f5_5 : Rule := ⟨.direct, "市、旗县区人民政府住房和城乡建设行政主管部门", "本行政区域内建设工程招标投标的监督管理"⟩
theorem rule_ec59706402f5_5 (x : Record) :
    assess check_ec59706402f5_5 x = .missing ↔
      x.inScope check_ec59706402f5_5.office check_ec59706402f5_5.matter = .yes ∧
      allocation check_ec59706402f5_5 x = .yes ∧ x.performed check_ec59706402f5_5.office check_ec59706402f5_5.matter = .no :=
  missing_iff _ _
example : tests check_ec59706402f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第四条（节选）　旗县区住房和城乡建设部门负责本辖区内的房屋使用安全监督管理工作。
直接负责事项
-/
def check_c6254c05db57_4 : Rule := ⟨.direct, "旗县区住房和城乡建设部门", "本辖区内的房屋使用安全监督管理工作"⟩
theorem rule_c6254c05db57_4 (x : Record) :
    assess check_c6254c05db57_4 x = .missing ↔
      x.inScope check_c6254c05db57_4.office check_c6254c05db57_4.matter = .yes ∧
      allocation check_c6254c05db57_4 x = .yes ∧ x.performed check_c6254c05db57_4.office check_c6254c05db57_4.matter = .no :=
  missing_iff _ _
example : tests check_c6254c05db57_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第四条（节选）　乡（镇）人民政府负责本行政区域内村庄、集镇的规划建设管理工作。
直接负责事项
-/
def check_5da3b8f500b4_4 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内村庄、集镇的规划建设管理工作"⟩
theorem rule_5da3b8f500b4_4 (x : Record) :
    assess check_5da3b8f500b4_4 x = .missing ↔
      x.inScope check_5da3b8f500b4_4.office check_5da3b8f500b4_4.matter = .yes ∧
      allocation check_5da3b8f500b4_4 x = .yes ∧ x.performed check_5da3b8f500b4_4.office check_5da3b8f500b4_4.matter = .no :=
  missing_iff _ _
example : tests check_5da3b8f500b4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第四条（节选）　市、旗县区人民政府民政部门负责本行政区域内的殡葬管理工作。
直接负责事项
-/
def check_8804e5c6d0ff_4 : Rule := ⟨.direct, "市、旗县区人民政府民政部门", "本行政区域内的殡葬管理工作"⟩
theorem rule_8804e5c6d0ff_4 (x : Record) :
    assess check_8804e5c6d0ff_4 x = .missing ↔
      x.inScope check_8804e5c6d0ff_4.office check_8804e5c6d0ff_4.matter = .yes ∧
      allocation check_8804e5c6d0ff_4 x = .yes ∧ x.performed check_8804e5c6d0ff_4.office check_8804e5c6d0ff_4.matter = .no :=
  missing_iff _ _
example : tests check_8804e5c6d0ff_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第五条（节选）　发展改革、工业和信息化、财政、自然资源、生态环境、住房和城乡建设、交通运输、农牧、林业和草原、城市管理综合执法等有关部门按照各自职责，协同做好水土保持的相关工作。
职责分工事项
-/
def check_15edd20c3e19_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、财政、自然资源、生态环境、住房和城乡建设、交通运输、农牧、林业和草原、城市管理综合执法等有关部门", "协同做好水土保持的相关工作"⟩
theorem rule_15edd20c3e19_5 (x : Record) :
    assess check_15edd20c3e19_5 x = .missing ↔
      x.inScope check_15edd20c3e19_5.office check_15edd20c3e19_5.matter = .yes ∧
      allocation check_15edd20c3e19_5 x = .yes ∧ x.performed check_15edd20c3e19_5.office check_15edd20c3e19_5.matter = .no :=
  missing_iff _ _
example : tests check_15edd20c3e19_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第五条（节选）　市、旗县区人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_254c8a2a0995_5 : Rule := ⟨.direct, "市、旗县区人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_254c8a2a0995_5 (x : Record) :
    assess check_254c8a2a0995_5 x = .missing ↔
      x.inScope check_254c8a2a0995_5.office check_254c8a2a0995_5.matter = .yes ∧
      allocation check_254c8a2a0995_5 x = .yes ∧ x.performed check_254c8a2a0995_5.office check_254c8a2a0995_5.matter = .no :=
  missing_iff _ _
example : tests check_254c8a2a0995_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十五条（节选）　旗县区审批部门负责旗县区级立项的建设项目和年取水量10万立方米以下的市级立项的建设项目。
直接负责事项
-/
def check_254c8a2a0995_35 : Rule := ⟨.direct, "旗县区审批部门", "旗县区级立项的建设项目和年取水量10万立方米以下的市级立项的建设项目"⟩
theorem rule_254c8a2a0995_35 (x : Record) :
    assess check_254c8a2a0995_35 x = .missing ↔
      x.inScope check_254c8a2a0995_35.office check_254c8a2a0995_35.matter = .yes ∧
      allocation check_254c8a2a0995_35 x = .yes ∧ x.performed check_254c8a2a0995_35.office check_254c8a2a0995_35.matter = .no :=
  missing_iff _ _
example : tests check_254c8a2a0995_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第五条（节选）　市、旗县区人民政府住房和城乡建设主管部门负责海绵城市建设的综合协调、监督管理等工作。
直接负责事项
-/
def check_ca3361116b48_5 : Rule := ⟨.direct, "市、旗县区人民政府住房和城乡建设主管部门", "海绵城市建设的综合协调、监督管理等工作"⟩
theorem rule_ca3361116b48_5 (x : Record) :
    assess check_ca3361116b48_5 x = .missing ↔
      x.inScope check_ca3361116b48_5.office check_ca3361116b48_5.matter = .yes ∧
      allocation check_ca3361116b48_5 x = .yes ∧ x.performed check_ca3361116b48_5.office check_ca3361116b48_5.matter = .no :=
  missing_iff _ _
example : tests check_ca3361116b48_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第二十八条（节选）　市、旗县区人民政府住房和城乡建设、交通运输、水行政等主管部门负责对海绵城市建设项目的建设质量、运维效果进行评估、监督和考核。
直接负责事项
-/
def check_ca3361116b48_28 : Rule := ⟨.direct, "市、旗县区人民政府住房和城乡建设、交通运输、水行政等主管部门", "对海绵城市建设项目的建设质量、运维效果进行评估、监督和考核"⟩
theorem rule_ca3361116b48_28 (x : Record) :
    assess check_ca3361116b48_28 x = .missing ↔
      x.inScope check_ca3361116b48_28.office check_ca3361116b48_28.matter = .yes ∧
      allocation check_ca3361116b48_28 x = .yes ∧ x.performed check_ca3361116b48_28.office check_ca3361116b48_28.matter = .no :=
  missing_iff _ _
example : tests check_ca3361116b48_28 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第四条（节选）　自然资源主管部门负责湿地资源调查评价、确权登记等工作。
直接负责事项
-/
def check_73999f8dd6fe_4 : Rule := ⟨.direct, "自然资源主管部门", "湿地资源调查评价、确权登记等工作"⟩
theorem rule_73999f8dd6fe_4 (x : Record) :
    assess check_73999f8dd6fe_4 x = .missing ↔
      x.inScope check_73999f8dd6fe_4.office check_73999f8dd6fe_4.matter = .yes ∧
      allocation check_73999f8dd6fe_4 x = .yes ∧ x.performed check_73999f8dd6fe_4.office check_73999f8dd6fe_4.matter = .no :=
  missing_iff _ _
example : tests check_73999f8dd6fe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十七条（节选）　市、旗县区人民政府林业草原主管部门负责监督有关单位或者个人恢复、重建湿地。
直接负责事项
-/
def check_73999f8dd6fe_17 : Rule := ⟨.direct, "市、旗县区人民政府林业草原主管部门", "监督有关单位或者个人恢复、重建湿地"⟩
theorem rule_73999f8dd6fe_17 (x : Record) :
    assess check_73999f8dd6fe_17 x = .missing ↔
      x.inScope check_73999f8dd6fe_17.office check_73999f8dd6fe_17.matter = .yes ∧
      allocation check_73999f8dd6fe_17 x = .yes ∧ x.performed check_73999f8dd6fe_17.office check_73999f8dd6fe_17.matter = .no :=
  missing_iff _ _
example : tests check_73999f8dd6fe_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五条（节选）　市和旗、县、区人民政府燃气管理部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_88d370355f8e_5 : Rule := ⟨.direct, "市和旗、县、区人民政府燃气管理部门", "本行政区域内的燃气管理工作"⟩
theorem rule_88d370355f8e_5 (x : Record) :
    assess check_88d370355f8e_5 x = .missing ↔
      x.inScope check_88d370355f8e_5.office check_88d370355f8e_5.matter = .yes ∧
      allocation check_88d370355f8e_5 x = .yes ∧ x.performed check_88d370355f8e_5.office check_88d370355f8e_5.matter = .no :=
  missing_iff _ _
example : tests check_88d370355f8e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文节选
第五条（节选）　市、有关旗县区人民政府科学技术部门负责统筹推进本行政区域生物制造产业创新发展工作。
直接负责事项
-/
def check_e636eba15350_5 : Rule := ⟨.direct, "市、有关旗县区人民政府科学技术部门", "统筹推进本行政区域生物制造产业创新发展工作"⟩
theorem rule_e636eba15350_5 (x : Record) :
    assess check_e636eba15350_5 x = .missing ↔
      x.inScope check_e636eba15350_5.office check_e636eba15350_5.matter = .yes ∧
      allocation check_e636eba15350_5 x = .yes ∧ x.performed check_e636eba15350_5.office check_e636eba15350_5.matter = .no :=
  missing_iff _ _
example : tests check_e636eba15350_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五条（节选）　各级人民政府负责落实本行政区域内的社会治理工作。
直接负责事项
-/
def check_926fa9078f70_5 : Rule := ⟨.direct, "各级人民政府", "落实本行政区域内的社会治理工作"⟩
theorem rule_926fa9078f70_5 (x : Record) :
    assess check_926fa9078f70_5 x = .missing ↔
      x.inScope check_926fa9078f70_5.office check_926fa9078f70_5.matter = .yes ∧
      allocation check_926fa9078f70_5 x = .yes ∧ x.performed check_926fa9078f70_5.office check_926fa9078f70_5.matter = .no :=
  missing_iff _ _
example : tests check_926fa9078f70_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第二十七条（节选）　市、旗县区人民政府交通运输、应急管理、市场监督管理、公安机关等部门及邮政管理部门按照各自职责，做好物流寄递行业的监督管理工作。
职责分工事项
-/
def check_926fa9078f70_27 : Rule := ⟨.allocated, "市、旗县区人民政府交通运输、应急管理、市场监督管理、公安机关等部门及邮政管理部门", "做好物流寄递行业的监督管理工作"⟩
theorem rule_926fa9078f70_27 (x : Record) :
    assess check_926fa9078f70_27 x = .missing ↔
      x.inScope check_926fa9078f70_27.office check_926fa9078f70_27.matter = .yes ∧
      allocation check_926fa9078f70_27 x = .yes ∧ x.performed check_926fa9078f70_27.office check_926fa9078f70_27.matter = .no :=
  missing_iff _ _
example : tests check_926fa9078f70_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第四条（节选）　其他有关部门按照各自的职责分工负责科学技术进步促进工作。
职责分工事项
-/
def check_adc4bb2b4d44_4 : Rule := ⟨.allocated, "其他有关部门", "负责科学技术进步促进工作"⟩
theorem rule_adc4bb2b4d44_4 (x : Record) :
    assess check_adc4bb2b4d44_4 x = .missing ↔
      x.inScope check_adc4bb2b4d44_4.office check_adc4bb2b4d44_4.matter = .yes ∧
      allocation check_adc4bb2b4d44_4 x = .yes ∧ x.performed check_adc4bb2b4d44_4.office check_adc4bb2b4d44_4.matter = .no :=
  missing_iff _ _
example : tests check_adc4bb2b4d44_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第六条（节选）　市人民政府科学技术行政部门负责全市科学技术奖评审的组织工作。
直接负责事项
-/
def check_adc4bb2b4d44_6 : Rule := ⟨.direct, "市人民政府科学技术行政部门", "全市科学技术奖评审的组织工作"⟩
theorem rule_adc4bb2b4d44_6 (x : Record) :
    assess check_adc4bb2b4d44_6 x = .missing ↔
      x.inScope check_adc4bb2b4d44_6.office check_adc4bb2b4d44_6.matter = .yes ∧
      allocation check_adc4bb2b4d44_6 x = .yes ∧ x.performed check_adc4bb2b4d44_6.office check_adc4bb2b4d44_6.matter = .no :=
  missing_iff _ _
example : tests check_adc4bb2b4d44_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第五条（节选）　公安机关负责打击本行政区域内的编造、故意传播虚假信息等网络违法犯罪活动。
直接负责事项
-/
def check_fd355c1b82ca_5 : Rule := ⟨.direct, "公安机关", "打击本行政区域内的编造、故意传播虚假信息等网络违法犯罪活动"⟩
theorem rule_fd355c1b82ca_5 (x : Record) :
    assess check_fd355c1b82ca_5 x = .missing ↔
      x.inScope check_fd355c1b82ca_5.office check_fd355c1b82ca_5.matter = .yes ∧
      allocation check_fd355c1b82ca_5 x = .yes ∧ x.performed check_fd355c1b82ca_5.office check_fd355c1b82ca_5.matter = .no :=
  missing_iff _ _
example : tests check_fd355c1b82ca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第五条（节选）　自然资源、水行政、市场监督管理等主管部门在各自职责范围内对耕地污染防治工作实施监督管理。
职责分工事项
-/
def check_869544b9b7d2_5 : Rule := ⟨.allocated, "自然资源、水行政、市场监督管理等主管部门", "对耕地污染防治工作实施监督管理"⟩
theorem rule_869544b9b7d2_5 (x : Record) :
    assess check_869544b9b7d2_5 x = .missing ↔
      x.inScope check_869544b9b7d2_5.office check_869544b9b7d2_5.matter = .yes ∧
      allocation check_869544b9b7d2_5 x = .yes ∧ x.performed check_869544b9b7d2_5.office check_869544b9b7d2_5.matter = .no :=
  missing_iff _ _
example : tests check_869544b9b7d2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第五条（节选）　住房和城乡建设主管部门负责指导城镇节约用水有关工作。
直接负责事项
-/
def check_f1a076bad943_5 : Rule := ⟨.direct, "住房和城乡建设主管部门", "指导城镇节约用水有关工作"⟩
theorem rule_f1a076bad943_5 (x : Record) :
    assess check_f1a076bad943_5 x = .missing ↔
      x.inScope check_f1a076bad943_5.office check_f1a076bad943_5.matter = .yes ∧
      allocation check_f1a076bad943_5 x = .yes ∧ x.performed check_f1a076bad943_5.office check_f1a076bad943_5.matter = .no :=
  missing_iff _ _
example : tests check_f1a076bad943_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第五条（节选）　市人民政府文化旅游主管部门负责开展文化轴带内历史文化资源的价值研究、文化传承和宣传弘扬等工作。
直接负责事项
-/
def check_81a747b44da5_5 : Rule := ⟨.direct, "市人民政府文化旅游主管部门", "开展文化轴带内历史文化资源的价值研究、文化传承和宣传弘扬等工作"⟩
theorem rule_81a747b44da5_5 (x : Record) :
    assess check_81a747b44da5_5 x = .missing ↔
      x.inScope check_81a747b44da5_5.office check_81a747b44da5_5.matter = .yes ∧
      allocation check_81a747b44da5_5 x = .yes ∧ x.performed check_81a747b44da5_5.office check_81a747b44da5_5.matter = .no :=
  missing_iff _ _
example : tests check_81a747b44da5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第六条（节选）　市人民政府文物主管部门负责本市行政区域内长城保护工作的指导和监督管理。
直接负责事项
-/
def check_c3a324e72b22_6 : Rule := ⟨.direct, "市人民政府文物主管部门", "本市行政区域内长城保护工作的指导和监督管理"⟩
theorem rule_c3a324e72b22_6 (x : Record) :
    assess check_c3a324e72b22_6 x = .missing ↔
      x.inScope check_c3a324e72b22_6.office check_c3a324e72b22_6.matter = .yes ∧
      allocation check_c3a324e72b22_6 x = .yes ∧ x.performed check_c3a324e72b22_6.office check_c3a324e72b22_6.matter = .no :=
  missing_iff _ _
example : tests check_c3a324e72b22_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第七条（节选）　发展改革、财政、自然资源、人力资源和社会保障、医疗保障、民政、公安、教育、应急管理、工业和信息化、交通运输等部门按照各自职责，做好院前医疗急救服务相关工作。
职责分工事项
-/
def check_46212efc5109_7 : Rule := ⟨.allocated, "发展改革、财政、自然资源、人力资源和社会保障、医疗保障、民政、公安、教育、应急管理、工业和信息化、交通运输等部门", "做好院前医疗急救服务相关工作"⟩
theorem rule_46212efc5109_7 (x : Record) :
    assess check_46212efc5109_7 x = .missing ↔
      x.inScope check_46212efc5109_7.office check_46212efc5109_7.matter = .yes ∧
      allocation check_46212efc5109_7 x = .yes ∧ x.performed check_46212efc5109_7.office check_46212efc5109_7.matter = .no :=
  missing_iff _ _
example : tests check_46212efc5109_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第五条（节选）　市人民政府工业和信息化主管部门负责开发区的联络、协调和服务工作。
直接负责事项
-/
def check_0cf026b22bab_5 : Rule := ⟨.direct, "市人民政府工业和信息化主管部门", "开发区的联络、协调和服务工作"⟩
theorem rule_0cf026b22bab_5 (x : Record) :
    assess check_0cf026b22bab_5 x = .missing ↔
      x.inScope check_0cf026b22bab_5.office check_0cf026b22bab_5.matter = .yes ∧
      allocation check_0cf026b22bab_5 x = .yes ∧ x.performed check_0cf026b22bab_5.office check_0cf026b22bab_5.matter = .no :=
  missing_iff _ _
example : tests check_0cf026b22bab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
