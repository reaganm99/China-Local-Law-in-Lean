import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十七条（节选）　学校违反本条例规定，分设或者变相分设重点班和非重点班的，由教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_823bd5d3c5d8_37 : Rule :=
  ⟨"学校违反本条例规定，分设或者变相分设重点班和非重点班的，由教育行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_823bd5d3c5d8_37 (e : Evidence) :
    (review check_823bd5d3c5d8_37 e = .supervisorBranch ∨ review check_823bd5d3c5d8_37 e = .otherBranch) ↔
      identified check_823bd5d3c5d8_37 e :=
  identified_iff check_823bd5d3c5d8_37 e
example : tests check_823bd5d3c5d8_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十七条（节选）　各级人民政府和依照本条例规定行使监督管理权的部门、单位及其工作人员，未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_38bfce2b8504_57 : Rule :=
  ⟨"各级人民政府和依照本条例规定行使监督管理权的部门、单位及其工作人员，未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_38bfce2b8504_57 (e : Evidence) :
    (review check_38bfce2b8504_57 e = .supervisorBranch ∨ review check_38bfce2b8504_57 e = .otherBranch) ↔
      identified check_38bfce2b8504_57 e :=
  identified_iff check_38bfce2b8504_57 e
example : tests check_38bfce2b8504_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
