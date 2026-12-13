import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第三十一条（节选）　城市管理行政综合执法机关和相关行政管理机关违反本条例，拒不履行执法协作职责的，由本级人民政府予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_bc659efdb77f_31 : Rule :=
  ⟨"城市管理行政综合执法机关和相关行政管理机关违反本条例，拒不履行执法协作职责的，由本级人民政府予以通报批评；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_bc659efdb77f_31 (e : Evidence) :
    (review check_bc659efdb77f_31 e = .supervisorBranch ∨ review check_bc659efdb77f_31 e = .otherBranch) ↔
      identified check_bc659efdb77f_31 e :=
  identified_iff check_bc659efdb77f_31 e
example : tests check_bc659efdb77f_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第五十九条（节选）　应当向社会公开的政务信息未公开或者公开的政务信息不完整、不准确，上级行政机关应当责令该政务信息公开机关公开或者改正；因政务信息未及时公开或者公开的政务信息不完整、不准确，造成重大影响或者经济损失的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_55bb1cc815a9_59 : Rule :=
  ⟨"应当向社会公开的政务信息未公开或者公开的政务信息不完整、不准确，上级行政机关应当责令该政务信息公开机关公开或者改正；因政务信息未及时公开或者公开的政务信息不完整、不准确，造成重大影响或者经济损失的，", none, "依法给予行政处分"⟩
theorem rule_55bb1cc815a9_59 (e : Evidence) :
    (review check_55bb1cc815a9_59 e = .supervisorBranch ∨ review check_55bb1cc815a9_59 e = .otherBranch) ↔
      identified check_55bb1cc815a9_59 e :=
  identified_iff check_55bb1cc815a9_59 e
example : tests check_55bb1cc815a9_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
