import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十三条（节选）　生活垃圾分类投放实行管理责任人制度。
制度运行与推行核对
-/
def check_1ce80707bce2_13 : Rule :=
  ⟨"生活垃圾分类投放", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_1ce80707bce2_13 (e : Evidence) :
    review check_1ce80707bce2_13 e = .matched ↔ confirmed check_1ce80707bce2_13 e :=
  matched_iff check_1ce80707bce2_13 e
example : tests check_1ce80707bce2_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
