import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第四十条（节选）　违反本条例第二十一条规定，保护责任人因保护不力，导致已批准公布的历史文化名城、名镇、名村被列入濒危名单的，由上级人民政府通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_a2c899b65792_40 : Rule :=
  ⟨"违反本条例第二十一条规定，保护责任人因保护不力，导致已批准公布的历史文化名城、名镇、名村被列入濒危名单的，由上级人民政府通报批评；", none, "依法给予处分"⟩
theorem rule_a2c899b65792_40 (e : Evidence) :
    (review check_a2c899b65792_40 e = .supervisorBranch ∨ review check_a2c899b65792_40 e = .otherBranch) ↔
      identified check_a2c899b65792_40 e :=
  identified_iff check_a2c899b65792_40 e
example : tests check_a2c899b65792_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十八条（节选）　州、县（市）人民政府水行政主管部门和其他有关主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其上级行政机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_77c69c4c8cf1_48 : Rule :=
  ⟨"州、县（市）人民政府水行政主管部门和其他有关主管部门及其工作人员，违反本条例规定，有下列行为之一的，由其上级行政机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_77c69c4c8cf1_48 (e : Evidence) :
    (review check_77c69c4c8cf1_48 e = .supervisorBranch ∨ review check_77c69c4c8cf1_48 e = .otherBranch) ↔
      identified check_77c69c4c8cf1_48 e :=
  identified_iff check_77c69c4c8cf1_48 e
example : tests check_77c69c4c8cf1_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
