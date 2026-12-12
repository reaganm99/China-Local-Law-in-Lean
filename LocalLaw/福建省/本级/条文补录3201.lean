import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第十九条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案及其说明、有关资料，发给常务委员会组成人员。
日数提前量核对
-/
def check_a8dc95d80edd_19 : Rule := ⟨"列入常务委员会会议议程的法规案，除特殊情况外，", "会议举行的", "将法规草案及其说明、有关资料，发给常务委员会组成人员", .days, 7, true⟩
theorem rule_a8dc95d80edd_19 (e : Evidence) :
    review check_a8dc95d80edd_19 e = .met ↔ fulfilled check_a8dc95d80edd_19 e :=
  met_iff check_a8dc95d80edd_19 e
example : tests check_a8dc95d80edd_19 =
    [.short, .short, .pending, .met, .met, .excepted, .pending, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十五条（节选）　依法取得经营许可证的地方金融组织，应当在经营许可证有效期届满三十日前向审批机关申请换发新证，有效期届满未申请换发新证的，由审批机关予以公告注销。
日数提前量核对
-/
def check_1559be5bd051_15 : Rule := ⟨"依法取得经营许可证的地方金融组织，", "经营许可证有效期届满", "向审批机关申请换发新证，有效期届满未申请换发新证的，由审批机关予以公告注销", .days, 30, false⟩
theorem rule_1559be5bd051_15 (e : Evidence) :
    review check_1559be5bd051_15 e = .met ↔ fulfilled check_1559be5bd051_15 e :=
  met_iff check_1559be5bd051_15 e
example : tests check_1559be5bd051_15 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
