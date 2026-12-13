import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十二条（节选）　违反本条例第十六条、第十八条第一款规定，未按照古树名木行政主管部门提出的保护要求采取避让或者保护措施、不按照批准移植方案和地点实施移植的，由古树名木行政主管部门责令限期改正，
责令限期改正事项核对
-/
def check_20a2868f4a04_22 : Rule :=
  ⟨"违反本条例第十六条、第十八条第一款规定，未按照古树名木行政主管部门提出的保护要求采取避让或者保护措施、不按照批准移植方案和地点实施移植的", "古树名木行政主管部门", "改正", .deadline⟩
theorem rule_20a2868f4a04_22 (e : Evidence) :
    review check_20a2868f4a04_22 e = .matched ↔ confirmed check_20a2868f4a04_22 e :=
  matched_iff check_20a2868f4a04_22 e
example : tests check_20a2868f4a04_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十七条（节选）　违反本条例规定，冒用非物质文化遗产代表性项目的保护责任单位、代表性传承人名义开展活动的，由自治州、县（市）文化主管部门责令限期改正；
责令限期改正事项核对
-/
def check_5ec0b2def8e8_37 : Rule :=
  ⟨"违反本条例规定，冒用非物质文化遗产代表性项目的保护责任单位、代表性传承人名义开展活动的", "自治州、县（市）文化主管部门", "改正", .deadline⟩
theorem rule_5ec0b2def8e8_37 (e : Evidence) :
    review check_5ec0b2def8e8_37 e = .matched ↔ confirmed check_5ec0b2def8e8_37 e :=
  matched_iff check_5ec0b2def8e8_37 e
example : tests check_5ec0b2def8e8_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
