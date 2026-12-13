import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第六十条（节选）　负有管理、维修、养护责任的单位及其工作人员不履行或者怠于履行其职责的，由本级人民政府或者上级主管部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_46977e581c83_60 : Rule :=
  ⟨"负有管理、维修、养护责任的单位及其工作人员不履行或者怠于履行其职责的，由本级人民政府或者上级主管部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_46977e581c83_60 (e : Evidence) :
    (review check_46977e581c83_60 e = .supervisorBranch ∨ review check_46977e581c83_60 e = .otherBranch) ↔
      identified check_46977e581c83_60 e :=
  identified_iff check_46977e581c83_60 e
example : tests check_46977e581c83_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第三十三条（节选）　侵占、挪用、私分、截留法治宣传教育经费的，由同级人民政府主管部门责令限期归还，对直接负责的主管人员和其他直接责任人员，由有关部门给予处分。
处分对象及实施权限核对
-/
def check_ab71613475ed_33 : Rule :=
  ⟨"侵占、挪用、私分、截留法治宣传教育经费的，由同级人民政府主管部门责令限期归还，", some "由有关部门", "给予处分"⟩
theorem rule_ab71613475ed_33 (e : Evidence) :
    (review check_ab71613475ed_33 e = .supervisorBranch ∨ review check_ab71613475ed_33 e = .otherBranch) ↔
      identified check_ab71613475ed_33 e :=
  identified_iff check_ab71613475ed_33 e
example : tests check_ab71613475ed_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

end LocalLaw.Supplement
