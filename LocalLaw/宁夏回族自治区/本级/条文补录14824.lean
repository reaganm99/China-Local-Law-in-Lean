import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十五条（节选）　截留或者挪用用于农业技术推广的资金的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_70da0b228b39_35 : Rule :=
  ⟨"截留或者挪用用于农业技术推广的资金的，", none, "依法给予处分"⟩
theorem rule_70da0b228b39_35 (e : Evidence) :
    (review check_70da0b228b39_35 e = .supervisorBranch ∨ review check_70da0b228b39_35 e = .otherBranch) ↔
      identified check_70da0b228b39_35 e :=
  identified_iff check_70da0b228b39_35 e
example : tests check_70da0b228b39_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四十一条（节选）　公益性上网场所出租、对外承包或是以营利为目的，由文化行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_73080d1649fa_41 : Rule :=
  ⟨"公益性上网场所出租、对外承包或是以营利为目的，由文化行政部门责令改正，", none, "依法给予行政处分"⟩
theorem rule_73080d1649fa_41 (e : Evidence) :
    (review check_73080d1649fa_41 e = .supervisorBranch ∨ review check_73080d1649fa_41 e = .otherBranch) ↔
      identified check_73080d1649fa_41 e :=
  identified_iff check_73080d1649fa_41 e
example : tests check_73080d1649fa_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
