import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第五十九条（节选）　违反本条例第四十五条第一款规定，建设单位以只售不租为由拒绝向业主出租车位的，由物业管理行政主管部门责令限期改正。
责令限期改正事项核对
-/
def check_dab41733de86_59 : Rule :=
  ⟨"违反本条例第四十五条第一款规定，建设单位以只售不租为由拒绝向业主出租车位的", "物业管理行政主管部门", "改正", .deadline⟩
theorem rule_dab41733de86_59 (e : Evidence) :
    review check_dab41733de86_59 e = .matched ↔ confirmed check_dab41733de86_59 e :=
  matched_iff check_dab41733de86_59 e
example : tests check_dab41733de86_59 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第四十一条（节选）　违反本条例第十九条第二款规定，宣纸及其主要生产工具制作技艺代表性传承人、宣纸工匠无正当理由不履行相关义务的，由认定机关责令改正；
责令改正事项核对
-/
def check_408092141103_41 : Rule :=
  ⟨"违反本条例第十九条第二款规定，宣纸及其主要生产工具制作技艺代表性传承人、宣纸工匠无正当理由不履行相关义务的", "认定机关", "改正", .unspecified⟩
theorem rule_408092141103_41 (e : Evidence) :
    review check_408092141103_41 e = .matched ↔ confirmed check_408092141103_41 e :=
  matched_iff check_408092141103_41 e
example : tests check_408092141103_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
