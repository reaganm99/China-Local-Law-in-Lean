import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第二十八条（节选）　国家机关、事业单位违反本条例规定，不依法开展生态环境教育工作的，由同级人民政府予以通报批评，责令改正；拒不改正的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_64c2593cbcf4_28 : Rule :=
  ⟨"国家机关、事业单位违反本条例规定，不依法开展生态环境教育工作的，由同级人民政府予以通报批评，责令改正；拒不改正的，由有关部门", none, "依法给予处分"⟩
theorem rule_64c2593cbcf4_28 (e : Evidence) :
    (review check_64c2593cbcf4_28 e = .supervisorBranch ∨ review check_64c2593cbcf4_28 e = .otherBranch) ↔
      identified check_64c2593cbcf4_28 e :=
  identified_iff check_64c2593cbcf4_28 e
example : tests check_64c2593cbcf4_28 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
