import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第五十六条（节选）　违反本条例规定，在二级保护区以内或者农村饮用水水源保护范围新种植轮伐期不足十年用材林的，由县级以上人民政府农业、林业等有关行政主管部门按照管理权限责令限期改正，
责令限期改正事项核对
-/
def check_7196138b4e4e_56 : Rule :=
  ⟨"违反本条例规定，在二级保护区以内或者农村饮用水水源保护范围新种植轮伐期不足十年用材林的", "县级以上人民政府农业、林业等有关行政主管部门按照管理权限", "改正", .deadline⟩
theorem rule_7196138b4e4e_56 (e : Evidence) :
    review check_7196138b4e4e_56 e = .matched ↔ confirmed check_7196138b4e4e_56 e :=
  matched_iff check_7196138b4e4e_56 e
example : tests check_7196138b4e4e_56 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
