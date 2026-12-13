import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第四十二条（节选）　有关部门及其工作人员在养犬管理工作中有下列行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_95c68c1d4b17_42 : Rule :=
  ⟨"有关部门及其工作人员在养犬管理工作中有下列行为的，", none, "依法给予处分"⟩
theorem rule_95c68c1d4b17_42 (e : Evidence) :
    (review check_95c68c1d4b17_42 e = .supervisorBranch ∨ review check_95c68c1d4b17_42 e = .otherBranch) ↔
      identified check_95c68c1d4b17_42 e :=
  identified_iff check_95c68c1d4b17_42 e
example : tests check_95c68c1d4b17_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十七条（节选）　学校及其工作人员违反本条例规定，不履行法定职责的，由教育部门责令改正；对拒不改正的，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_81ba530044de_47 : Rule :=
  ⟨"学校及其工作人员违反本条例规定，不履行法定职责的，由教育部门责令改正；对拒不改正的，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_81ba530044de_47 (e : Evidence) :
    (review check_81ba530044de_47 e = .supervisorBranch ∨ review check_81ba530044de_47 e = .otherBranch) ↔
      identified check_81ba530044de_47 e :=
  identified_iff check_81ba530044de_47 e
example : tests check_81ba530044de_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
