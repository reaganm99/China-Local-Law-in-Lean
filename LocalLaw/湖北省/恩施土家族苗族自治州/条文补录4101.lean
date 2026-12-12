import LocalLaw.Deliberation

/- 仅核对进入后续审议处理程序的两项备选事由。搁置须符合分歧原因和满年要求，
暂不付表决须分别核实经过年数和期间未再列入相应议程。两段的起算和周年计算均由外部提供。
年数不能合并。后续建议、决定、报告、延期与例外另核，不凭期限推断审议自动终止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Deliberation

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，
议案搁置与暂缓表决期限核对
-/
def check_e974b325f56d_46 : Rule := ⟨"列入常务委员会会议议程的法规案", "因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议满两年的", "因暂不付表决经过两年没有再次列入常务委员会会议议程的", 2, 2⟩
theorem rule_e974b325f56d_46 (e : Evidence) :
    review check_e974b325f56d_46 e = .yes ↔ threshold check_e974b325f56d_46 e :=
  threshold_iff check_e974b325f56d_46 e
example : tests check_e974b325f56d_46 =
    [.no, .yes, .yes, .unknown, .no, .yes, .yes, .no, .unknown, .unknown,
     .no, .yes, .no] := by rfl

end LocalLaw.Supplement
