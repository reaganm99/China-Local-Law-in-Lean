import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第四十一条（节选）　违反本条例规定，单位和个人擅自转让、出租、抵押中小学校、幼儿园建设用地及地上建筑物的，由教育、国土资源等行政主管部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_8fee1b776d0f_41 : Rule :=
  ⟨"违反本条例规定，单位和个人擅自转让、出租、抵押中小学校、幼儿园建设用地及地上建筑物的", "教育、国土资源等行政主管部门按照职责分工", "改正", .deadline⟩
theorem rule_8fee1b776d0f_41 (e : Evidence) :
    review check_8fee1b776d0f_41 e = .matched ↔ confirmed check_8fee1b776d0f_41 e :=
  matched_iff check_8fee1b776d0f_41 e
example : tests check_8fee1b776d0f_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第二十一条（节选）　违反本条例规定，放养人非法野外用火的，由市、县级人民政府自然资源主管部门责令停止违法行为，
责令停止事项核对
-/
def check_c6b513582776_21 : Rule :=
  ⟨"违反本条例规定，放养人非法野外用火的", "市、县级人民政府自然资源主管部门", "停止违法行为", .unspecified⟩
theorem rule_c6b513582776_21 (e : Evidence) :
    review check_c6b513582776_21 e = .matched ↔ confirmed check_c6b513582776_21 e :=
  matched_iff check_c6b513582776_21 e
example : tests check_c6b513582776_21 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
