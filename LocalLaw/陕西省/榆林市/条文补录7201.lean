import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十八条（节选）　城镇环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_58291c31fa99_18 : Rule :=
  ⟨"城镇环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_58291c31fa99_18 (e : Evidence) :
    review check_58291c31fa99_18 e = .matched ↔ confirmed check_58291c31fa99_18 e :=
  matched_iff check_58291c31fa99_18 e
example : tests check_58291c31fa99_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
