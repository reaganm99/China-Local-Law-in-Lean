import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第四十六条（节选）　公积金管委会违反国务院《住房公积金管理条例》和本条例规定审批住房公积金使用计划的，由市人民政府责令限期改正。
限期指令核对
-/
def check_e181b4e11718_46 : Rule := ⟨"公积金管委会违反国务院《住房公积金管理条例》和本条例规定审批住房公积金使用计划的", "市人民政府", "", .deadline, "改正"⟩
theorem rule_e181b4e11718_46 (e : Evidence) :
    review check_e181b4e11718_46 e = .matched ↔ matched check_e181b4e11718_46 e :=
  matched_iff check_e181b4e11718_46 e
example : tests check_e181b4e11718_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第四十七条（节选）　违反本条例第十五条第二款规定，个人转租住房达到规定数量未办理市场主体登记的，由登记机关责令改正，
责令事项核对
-/
def check_6d3113ccfabc_47 : Rule := ⟨"违反本条例第十五条第二款规定，个人转租住房达到规定数量未办理市场主体登记的", "登记机关", "", .unmarked, "改正"⟩
theorem rule_6d3113ccfabc_47 (e : Evidence) :
    review check_6d3113ccfabc_47 e = .matched ↔ matched check_6d3113ccfabc_47 e :=
  matched_iff check_6d3113ccfabc_47 e
example : tests check_6d3113ccfabc_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第五十二条（节选）　市、区发展改革主管部门或者其他主管部门工作人员违反本办法规定，不依法履行职责造成经济损失、环境污染或者不良影响的，由本级人民政府有关主管部门责令改正，
责令事项核对
-/
def check_f13be06f7fe1_52 : Rule := ⟨"市、区发展改革主管部门或者其他主管部门工作人员违反本办法规定，不依法履行职责造成经济损失、环境污染或者不良影响的", "本级人民政府有关主管部门", "", .unmarked, "改正"⟩
theorem rule_f13be06f7fe1_52 (e : Evidence) :
    review check_f13be06f7fe1_52 e = .matched ↔ matched check_f13be06f7fe1_52 e :=
  matched_iff check_f13be06f7fe1_52 e
example : tests check_f13be06f7fe1_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第六十九条（节选）　违反本办法规定，占用、封闭、堵塞连通道的，由相关主管部门责令停止违法行为，
责令事项核对
-/
def check_d0d85bf6baa2_69 : Rule := ⟨"违反本办法规定，占用、封闭、堵塞连通道的", "相关主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d0d85bf6baa2_69 (e : Evidence) :
    review check_d0d85bf6baa2_69 e = .matched ↔ matched check_d0d85bf6baa2_69 e :=
  matched_iff check_d0d85bf6baa2_69 e
example : tests check_d0d85bf6baa2_69 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十四条（节选）　志愿服务组织及其工作人员在记录志愿服务、出具志愿服务证明或者对志愿者进行星级评定时弄虚作假的，由有关主管部门责令改正，
责令事项核对
-/
def check_365b5dc7a592_44 : Rule := ⟨"志愿服务组织及其工作人员在记录志愿服务、出具志愿服务证明或者对志愿者进行星级评定时弄虚作假的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_365b5dc7a592_44 (e : Evidence) :
    review check_365b5dc7a592_44 e = .matched ↔ matched check_365b5dc7a592_44 e :=
  matched_iff check_365b5dc7a592_44 e
example : tests check_365b5dc7a592_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十七条（节选）　用人单位违反本条例第五十一条第一款、第二款规定的，由人力资源和社会保障部门责令改正，
责令事项核对
-/
def check_486b456528a5_67 : Rule := ⟨"用人单位违反本条例第五十一条第一款、第二款规定的", "人力资源和社会保障部门", "", .unmarked, "改正"⟩
theorem rule_486b456528a5_67 (e : Evidence) :
    review check_486b456528a5_67 e = .matched ↔ matched check_486b456528a5_67 e :=
  matched_iff check_486b456528a5_67 e
example : tests check_486b456528a5_67 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第七十四条（节选）　建设单位、物业服务企业违反本条例第二十条，未按照规定完成物业承接查验、报备承接查验资料的，由区房屋主管部门责令限期改正；
限期指令核对
-/
def check_e20e554c4e88_74 : Rule := ⟨"建设单位、物业服务企业违反本条例第二十条，未按照规定完成物业承接查验、报备承接查验资料的", "区房屋主管部门", "", .deadline, "改正"⟩
theorem rule_e20e554c4e88_74 (e : Evidence) :
    review check_e20e554c4e88_74 e = .matched ↔ matched check_e20e554c4e88_74 e :=
  matched_iff check_e20e554c4e88_74 e
example : tests check_e20e554c4e88_74 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
