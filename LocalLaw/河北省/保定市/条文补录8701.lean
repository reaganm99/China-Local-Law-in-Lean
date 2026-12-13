import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第六十三条（节选）　违反本条例规定，市、县级人民政府交通运输主管部门及其他相关行政部门的工作人员，玩忽职守、滥用职权、徇私舞弊的，由同级人民政府或者上级机关责令改正；情节严重的，对直接负责的主管人员和其他直接负责人员依法给予处分；
处分对象与直接责任核对
-/
def check_5d78b5f33c4b_63 : Rule :=
  ⟨"违反本条例规定，市、县级人民政府交通运输主管部门及其他相关行政部门的工作人员，玩忽职守、滥用职权、徇私舞弊的，由同级人民政府或者上级机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_5d78b5f33c4b_63 (e : Evidence) :
    (review check_5d78b5f33c4b_63 e = .supervisorBranch ∨ review check_5d78b5f33c4b_63 e = .otherBranch) ↔
      identified check_5d78b5f33c4b_63 e :=
  identified_iff check_5d78b5f33c4b_63 e
example : tests check_5d78b5f33c4b_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
