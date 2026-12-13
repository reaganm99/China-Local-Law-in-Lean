import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第三十七条（节选）　有关行政主管部门和单位及其工作人员不按本条例规定履行职责的，由其所在单位或者上级机关、监察机关责令改正，
责令改正事项核对
-/
def check_997e8192ec38_37 : Rule :=
  ⟨"有关行政主管部门和单位及其工作人员不按本条例规定履行职责的", "其所在单位或者上级机关、监察机关", "改正", .unspecified⟩
theorem rule_997e8192ec38_37 (e : Evidence) :
    review check_997e8192ec38_37 e = .matched ↔ confirmed check_997e8192ec38_37 e :=
  matched_iff check_997e8192ec38_37 e
example : tests check_997e8192ec38_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第三十二条（节选）　有关行政主管部门和单位及其工作人员不按本条例规定履行职责的，由其所在单位或者上级机关、监察机关责令改正，
责令改正事项核对
-/
def check_32d176ff7408_32 : Rule :=
  ⟨"有关行政主管部门和单位及其工作人员不按本条例规定履行职责的", "其所在单位或者上级机关、监察机关", "改正", .unspecified⟩
theorem rule_32d176ff7408_32 (e : Evidence) :
    review check_32d176ff7408_32 e = .matched ↔ confirmed check_32d176ff7408_32 e :=
  matched_iff check_32d176ff7408_32 e
example : tests check_32d176ff7408_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
