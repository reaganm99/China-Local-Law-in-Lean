import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十三条（节选）　集中式饮用水水源一级保护区实行封闭式管理。
制度运行与推行核对
-/
def check_6d672fd32cbf_13 : Rule :=
  ⟨"集中式饮用水水源一级保护区", .stated, "", .operate, none, "封闭式管理"⟩
theorem rule_6d672fd32cbf_13 (e : Evidence) :
    review check_6d672fd32cbf_13 e = .matched ↔ confirmed check_6d672fd32cbf_13 e :=
  matched_iff check_6d672fd32cbf_13 e
example : tests check_6d672fd32cbf_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
