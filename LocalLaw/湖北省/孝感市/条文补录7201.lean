import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第二十九条（节选）　前期物业服务收费实行政府定价管理，
制度运行与推行核对
-/
def check_da7643d3e17b_29 : Rule :=
  ⟨"前期物业服务收费", .stated, "", .operate, none, "政府定价管理"⟩
theorem rule_da7643d3e17b_29 (e : Evidence) :
    review check_da7643d3e17b_29 e = .matched ↔ confirmed check_da7643d3e17b_29 e :=
  matched_iff check_da7643d3e17b_29 e
example : tests check_da7643d3e17b_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
