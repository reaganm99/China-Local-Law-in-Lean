import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十二条（节选）　侵占绿地或者不按照许可设置户外广告、城市照明等环境艺术设施的，由市、县人民政府有关部门或者镇、乡人民政府责令限期改正；
责令限期改正事项核对
-/
def check_adfa622165bf_62 : Rule :=
  ⟨"侵占绿地或者不按照许可设置户外广告、城市照明等环境艺术设施的", "市、县人民政府有关部门或者镇、乡人民政府", "改正", .deadline⟩
theorem rule_adfa622165bf_62 (e : Evidence) :
    review check_adfa622165bf_62 e = .matched ↔ confirmed check_adfa622165bf_62 e :=
  matched_iff check_adfa622165bf_62 e
example : tests check_adfa622165bf_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
