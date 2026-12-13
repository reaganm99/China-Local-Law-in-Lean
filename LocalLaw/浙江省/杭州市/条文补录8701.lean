import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第四十四条（节选）　市和区、县（市）人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行法律、法规规定的职责，或者滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_054605e2efb7_44 : Rule :=
  ⟨"市和区、县（市）人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行法律、法规规定的职责，或者滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_054605e2efb7_44 (e : Evidence) :
    (review check_054605e2efb7_44 e = .supervisorBranch ∨ review check_054605e2efb7_44 e = .otherBranch) ↔
      identified check_054605e2efb7_44 e :=
  identified_iff check_054605e2efb7_44 e
example : tests check_054605e2efb7_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四十二条（节选）　应当以招标、拍卖或挂牌方式出让国有土地使用权而擅自采用协议方式出让的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_05bb26118c4f_42 : Rule :=
  ⟨"应当以招标、拍卖或挂牌方式出让国有土地使用权而擅自采用协议方式出让的，", none, "依法给予行政处分"⟩
theorem rule_05bb26118c4f_42 (e : Evidence) :
    (review check_05bb26118c4f_42 e = .supervisorBranch ∨ review check_05bb26118c4f_42 e = .otherBranch) ↔
      identified check_05bb26118c4f_42 e :=
  identified_iff check_05bb26118c4f_42 e
example : tests check_05bb26118c4f_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第四十三条（节选）　市场监督管理部门及其工作人员在电梯安全监督管理中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_def53be66664_43 : Rule :=
  ⟨"市场监督管理部门及其工作人员在电梯安全监督管理中有玩忽职守、滥用职权、徇私舞弊行为的，由有权机关责令改正；", none, "依法给予处分"⟩
theorem rule_def53be66664_43 (e : Evidence) :
    (review check_def53be66664_43 e = .supervisorBranch ∨ review check_def53be66664_43 e = .otherBranch) ↔
      identified check_def53be66664_43 e :=
  identified_iff check_def53be66664_43 e
example : tests check_def53be66664_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
