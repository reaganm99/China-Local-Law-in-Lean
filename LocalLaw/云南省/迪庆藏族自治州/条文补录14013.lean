import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第八条（节选）　古树名木实行分级保护管理。
制度运行与推行核对
-/
def check_20a2868f4a04_8 : Rule :=
  ⟨"古树名木", .stated, "", .operate, none, "分级保护管理"⟩
theorem rule_20a2868f4a04_8 (e : Evidence) :
    review check_20a2868f4a04_8 e = .matched ↔ confirmed check_20a2868f4a04_8 e :=
  matched_iff check_20a2868f4a04_8 e
example : tests check_20a2868f4a04_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
