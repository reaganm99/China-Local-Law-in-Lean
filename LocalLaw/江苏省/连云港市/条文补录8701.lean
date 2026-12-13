import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第五十二条（节选）　博物馆、档案馆、非遗馆等专业机构对馆藏水晶珍品、精品以及资料未妥善保管造成损毁的，由相关机构依法予以赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8bf48785989b_52 : Rule :=
  ⟨"博物馆、档案馆、非遗馆等专业机构对馆藏水晶珍品、精品以及资料未妥善保管造成损毁的，由相关机构依法予以赔偿，", none, "依法给予处分"⟩
theorem rule_8bf48785989b_52 (e : Evidence) :
    (review check_8bf48785989b_52 e = .supervisorBranch ∨ review check_8bf48785989b_52 e = .otherBranch) ↔
      identified check_8bf48785989b_52 e :=
  identified_iff check_8bf48785989b_52 e
example : tests check_8bf48785989b_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十三条（节选）　违反本条例规定，学校未依法保障残疾人特殊教育权利的，由教育行政部门责令限期改正；逾期不改正的，由教育行政部门依法处罚，并对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_7040f54ed273_43 : Rule :=
  ⟨"违反本条例规定，学校未依法保障残疾人特殊教育权利的，由教育行政部门责令限期改正；逾期不改正的，由教育行政部门依法处罚，并", none, "给予处分"⟩
theorem rule_7040f54ed273_43 (e : Evidence) :
    (review check_7040f54ed273_43 e = .supervisorBranch ∨ review check_7040f54ed273_43 e = .otherBranch) ↔
      identified check_7040f54ed273_43 e :=
  identified_iff check_7040f54ed273_43 e
example : tests check_7040f54ed273_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第三十五条（节选）　海洋行政主管部门或者其他对海岛保护负有监督管理职责的部门，发现违法行为或者接到对违法行为的举报后不依法予以查处，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由本级人民政府或者上一级人民政府有关主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6cff3ba4926c_35 : Rule :=
  ⟨"海洋行政主管部门或者其他对海岛保护负有监督管理职责的部门，发现违法行为或者接到对违法行为的举报后不依法予以查处，或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由本级人民政府或者上一级人民政府有关主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_6cff3ba4926c_35 (e : Evidence) :
    (review check_6cff3ba4926c_35 e = .supervisorBranch ∨ review check_6cff3ba4926c_35 e = .otherBranch) ↔
      identified check_6cff3ba4926c_35 e :=
  identified_iff check_6cff3ba4926c_35 e
example : tests check_6cff3ba4926c_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
