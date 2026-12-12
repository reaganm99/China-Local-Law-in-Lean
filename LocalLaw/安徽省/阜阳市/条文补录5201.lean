import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第四十一条（节选）　按照国家有关规定，为失信市场主体提供高效便捷的信用修复服务。
单类引用要求核对
-/
def check_3c6a2eefc720_41 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "为失信市场主体提供高效便捷的信用修复服务"⟩
theorem rule_3c6a2eefc720_41 (e : Evidence) :
    review check_3c6a2eefc720_41 e = .conforms ↔ aligned check_3c6a2eefc720_41 e :=
  aligned_iff check_3c6a2eefc720_41 e
example : tests check_3c6a2eefc720_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第六条（节选）　非物质文化遗产代表性项目、非物质文化遗产代表性传承人的认定，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_32ac79206290_6 : Rule :=
  ⟨"非物质文化遗产代表性项目、非物质文化遗产代表性传承人的认定，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_32ac79206290_6 (e : Evidence) :
    review check_32ac79206290_6 e = .conforms ↔ aligned check_32ac79206290_6 e :=
  aligned_iff check_32ac79206290_6 e
example : tests check_32ac79206290_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
