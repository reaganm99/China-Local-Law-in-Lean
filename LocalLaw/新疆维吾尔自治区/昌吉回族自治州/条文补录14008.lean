import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二十二条（节选）　负有履行优质农产品生产监管职责的行政机关及其工作人员违反本条例规定，渎职失职、滥用职权、徇私舞弊，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_bc943311556c_22 : Rule :=
  ⟨"负有履行优质农产品生产监管职责的行政机关及其工作人员违反本条例规定，渎职失职、滥用职权、徇私舞弊，", none, "依法给予处分"⟩
theorem rule_bc943311556c_22 (e : Evidence) :
    (review check_bc943311556c_22 e = .supervisorBranch ∨ review check_bc943311556c_22 e = .otherBranch) ↔
      identified check_bc943311556c_22 e :=
  identified_iff check_bc943311556c_22 e
example : tests check_bc943311556c_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第五十七条（节选）　负有促进全域旅游工作职责的行政机关及其工作人员违反本条例规定，渎职失职、滥用职权、徇私舞弊，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_a4761baa7bf7_57 : Rule :=
  ⟨"负有促进全域旅游工作职责的行政机关及其工作人员违反本条例规定，渎职失职、滥用职权、徇私舞弊，", none, "依法给予处分"⟩
theorem rule_a4761baa7bf7_57 (e : Evidence) :
    (review check_a4761baa7bf7_57 e = .supervisorBranch ∨ review check_a4761baa7bf7_57 e = .otherBranch) ↔
      identified check_a4761baa7bf7_57 e :=
  identified_iff check_a4761baa7bf7_57 e
example : tests check_a4761baa7bf7_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第三十八条（节选）　负有城乡容貌和环境卫生治理工作职责的人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_9c2b5acbd204_38 : Rule :=
  ⟨"负有城乡容貌和环境卫生治理工作职责的人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，", none, "依法给予处分"⟩
theorem rule_9c2b5acbd204_38 (e : Evidence) :
    (review check_9c2b5acbd204_38 e = .supervisorBranch ∨ review check_9c2b5acbd204_38 e = .otherBranch) ↔
      identified check_9c2b5acbd204_38 e :=
  identified_iff check_9c2b5acbd204_38 e
example : tests check_9c2b5acbd204_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
