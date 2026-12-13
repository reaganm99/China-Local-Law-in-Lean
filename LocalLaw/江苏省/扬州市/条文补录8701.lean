import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第四十三条（节选）　违反本条例规定，擅自改变或者不执行保护规划的，由有关机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_234192e19514_43 : Rule :=
  ⟨"违反本条例规定，擅自改变或者不执行保护规划的，由有关机关责令改正，", none, "依法给予处分"⟩
theorem rule_234192e19514_43 (e : Evidence) :
    (review check_234192e19514_43 e = .supervisorBranch ∨ review check_234192e19514_43 e = .otherBranch) ↔
      identified check_234192e19514_43 e :=
  identified_iff check_234192e19514_43 e
example : tests check_234192e19514_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十七条（节选）　本市各级人民政府以及有关部门违反本条例规定，未依法履行职责的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ff80da77009e_27 : Rule :=
  ⟨"本市各级人民政府以及有关部门违反本条例规定，未依法履行职责的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_ff80da77009e_27 (e : Evidence) :
    (review check_ff80da77009e_27 e = .supervisorBranch ∨ review check_ff80da77009e_27 e = .otherBranch) ↔
      identified check_ff80da77009e_27 e :=
  identified_iff check_ff80da77009e_27 e
example : tests check_ff80da77009e_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第四十二条（节选）　负有文明行为促进工作职责的部门及其工作人员在文明行为促进工作中不履行或者不适当履行职责的，按照管理权限由有权机关责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_8833c3937c2f_42 : Rule :=
  ⟨"负有文明行为促进工作职责的部门及其工作人员在文明行为促进工作中不履行或者不适当履行职责的，按照管理权限由有权机关责令改正，通报批评，", none, "依法给予处分"⟩
theorem rule_8833c3937c2f_42 (e : Evidence) :
    (review check_8833c3937c2f_42 e = .supervisorBranch ∨ review check_8833c3937c2f_42 e = .otherBranch) ↔
      identified check_8833c3937c2f_42 e :=
  identified_iff check_8833c3937c2f_42 e
example : tests check_8833c3937c2f_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
