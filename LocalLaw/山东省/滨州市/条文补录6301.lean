import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第二十二条（节选）　冬枣生产经营企业、农民专业合作社以及从事冬枣收购的单位或者个人销售冬枣，应当按照规定进行包装或者附加标识，
明示办理依据核对
-/
def check_e613b7ffa3e3_22 : Rule :=
  ⟨"冬枣生产经营企业、农民专业合作社以及从事冬枣收购的单位或者个人销售冬枣，应当", false, "按照规定", "进行包装或者附加标识", .rules, false⟩
theorem rule_e613b7ffa3e3_22 (e : Evidence) :
    review check_e613b7ffa3e3_22 e = .met ↔ observed check_e613b7ffa3e3_22 e :=
  met_iff check_e613b7ffa3e3_22 e
example : tests check_e613b7ffa3e3_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文节选
第十二条（节选）　参与部门和单位应当按照规定将有关信息系统接入网格化服务管理信息系统，
明示办理依据核对
-/
def check_bdce0a67b747_12 : Rule :=
  ⟨"参与部门和单位应当", false, "按照规定", "将有关信息系统接入网格化服务管理信息系统", .rules, false⟩
theorem rule_bdce0a67b747_12 (e : Evidence) :
    review check_bdce0a67b747_12 e = .met ↔ observed check_bdce0a67b747_12 e :=
  met_iff check_bdce0a67b747_12 e
example : tests check_bdce0a67b747_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
