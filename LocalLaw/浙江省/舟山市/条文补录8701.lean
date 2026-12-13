import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第四十七条（节选）　市场监督管理等相关行政管理部门及其工作人员在电梯安全监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_c08b5b96b71b_47 : Rule :=
  ⟨"市场监督管理等相关行政管理部门及其工作人员在电梯安全监督管理工作中玩忽职守、滥用职权、徇私舞弊的，由有权机关责令改正；", none, "依法给予处分"⟩
theorem rule_c08b5b96b71b_47 (e : Evidence) :
    (review check_c08b5b96b71b_47 e = .supervisorBranch ∨ review check_c08b5b96b71b_47 e = .otherBranch) ↔
      identified check_c08b5b96b71b_47 e :=
  identified_iff check_c08b5b96b71b_47 e
example : tests check_c08b5b96b71b_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第四十五条（节选）　科技行政主管等部门及其工作人员在科技创新促进活动中滥用职权、徇私舞弊、玩忽职守的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f721f1f9ba54_45 : Rule :=
  ⟨"科技行政主管等部门及其工作人员在科技创新促进活动中滥用职权、徇私舞弊、玩忽职守的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_f721f1f9ba54_45 (e : Evidence) :
    (review check_f721f1f9ba54_45 e = .supervisorBranch ∨ review check_f721f1f9ba54_45 e = .otherBranch) ↔
      identified check_f721f1f9ba54_45 e :=
  identified_iff check_f721f1f9ba54_45 e
example : tests check_f721f1f9ba54_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
