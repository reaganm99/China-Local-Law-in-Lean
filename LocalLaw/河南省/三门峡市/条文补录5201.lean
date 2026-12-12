import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十条（节选）　对仰韶文化遗址保护事业作出突出贡献的组织和个人，由市、县（市）、区人民政府按照国家和省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_249386732b22_10 : Rule :=
  ⟨"对仰韶文化遗址保护事业作出突出贡献的组织和个人，由市、县（市）、区人民政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_249386732b22_10 (e : Evidence) :
    review check_249386732b22_10 e = .conforms ↔ aligned check_249386732b22_10 e :=
  aligned_iff check_249386732b22_10 e
example : tests check_249386732b22_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第六条（节选）　市、县（市、区）人民政府对开展清洁低碳能源替代的企业事业单位、公共机构、个人应当给予扶持，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_6706978b09b5_6 : Rule :=
  ⟨"市、县（市、区）人民政府对开展清洁低碳能源替代的企业事业单位、公共机构、个人应当给予扶持，对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_6706978b09b5_6 (e : Evidence) :
    review check_6706978b09b5_6 e = .conforms ↔ aligned check_6706978b09b5_6 e :=
  aligned_iff check_6706978b09b5_6 e
example : tests check_6706978b09b5_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第三十八条（节选）　白天鹅栖息地范围内河道、水库的管理，包括防洪工程、应急抢险工程的建设和管理，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_2667b19caf67_38 : Rule :=
  ⟨"白天鹅栖息地范围内河道、水库的管理，包括防洪工程、应急抢险工程的建设和管理，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_2667b19caf67_38 (e : Evidence) :
    review check_2667b19caf67_38 e = .conforms ↔ aligned check_2667b19caf67_38 e :=
  aligned_iff check_2667b19caf67_38 e
example : tests check_2667b19caf67_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十一条（节选）　红色资源认定标准和办法，由市联席会议办事机构组织有关部门或者机构按照国家有关规定提出，报市联席会议审定。
单类引用要求核对
-/
def check_481235dcac19_11 : Rule :=
  ⟨"红色资源认定标准和办法，由市联席会议办事机构组织有关部门或者机构", "按照国家有关规定", .national, none, "提出，报市联席会议审定"⟩
theorem rule_481235dcac19_11 (e : Evidence) :
    review check_481235dcac19_11 e = .conforms ↔ aligned check_481235dcac19_11 e :=
  aligned_iff check_481235dcac19_11 e
example : tests check_481235dcac19_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
