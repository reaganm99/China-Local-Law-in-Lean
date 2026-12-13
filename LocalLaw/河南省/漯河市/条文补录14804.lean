import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十一条（节选）　市、县人民政府城乡规划主管部门依法对批准后的建设工程实施批后管理，
制度运行与推行核对
-/
def check_a828623c4362_51 : Rule :=
  ⟨"市、县人民政府城乡规划主管部门依法对批准后的建设工程", .stated, "", .implement, none, "批后管理"⟩
theorem rule_a828623c4362_51 (e : Evidence) :
    review check_a828623c4362_51 e = .matched ↔ confirmed check_a828623c4362_51 e :=
  matched_iff check_a828623c4362_51 e
example : tests check_a828623c4362_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
