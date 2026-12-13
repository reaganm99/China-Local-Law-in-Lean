import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二十一条（节选）　推广实施服务质量承诺制度，
制度运行与推行核对
-/
def check_aa4c9ac8c224_21 : Rule :=
  ⟨"推广", .stated, "", .implement, none, "服务质量承诺制度"⟩
theorem rule_aa4c9ac8c224_21 (e : Evidence) :
    review check_aa4c9ac8c224_21 e = .matched ↔ confirmed check_aa4c9ac8c224_21 e :=
  matched_iff check_aa4c9ac8c224_21 e
example : tests check_aa4c9ac8c224_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
