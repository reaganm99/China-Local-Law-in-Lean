import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十二条（节选）　市、县级人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行本条例规定的职责，或者擅自实施征收、委托不具备相关资格的单位和个人承担房屋征收与补偿具体工作、擅自提高补偿标准等滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_8504fb5c92d5_62 : Rule :=
  ⟨"市、县级人民政府及房屋征收部门的工作人员在房屋征收与补偿工作中不履行本条例规定的职责，或者擅自实施征收、委托不具备相关资格的单位和个人承担房屋征收与补偿具体工作、擅自提高补偿标准等滥用职权、玩忽职守、徇私舞弊的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_8504fb5c92d5_62 (e : Evidence) :
    (review check_8504fb5c92d5_62 e = .supervisorBranch ∨ review check_8504fb5c92d5_62 e = .otherBranch) ↔
      identified check_8504fb5c92d5_62 e :=
  identified_iff check_8504fb5c92d5_62 e
example : tests check_8504fb5c92d5_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十三条（节选）　房屋征收实施单位及其工作人员在房屋征收与补偿工作中不履行本条例规定的职责，或者滥用职权、玩忽职守、徇私舞弊、擅自提高补偿标准、擅自转让或者变相转让受托房屋征收业务的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_8504fb5c92d5_63 : Rule :=
  ⟨"房屋征收实施单位及其工作人员在房屋征收与补偿工作中不履行本条例规定的职责，或者滥用职权、玩忽职守、徇私舞弊、擅自提高补偿标准、擅自转让或者变相转让受托房屋征收业务的，由上级人民政府或者本级人民政府责令改正，通报批评；造成损失的，依法承担赔偿责任；", none, "依法给予处分"⟩
theorem rule_8504fb5c92d5_63 (e : Evidence) :
    (review check_8504fb5c92d5_63 e = .supervisorBranch ∨ review check_8504fb5c92d5_63 e = .otherBranch) ↔
      identified check_8504fb5c92d5_63 e :=
  identified_iff check_8504fb5c92d5_63 e
example : tests check_8504fb5c92d5_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
