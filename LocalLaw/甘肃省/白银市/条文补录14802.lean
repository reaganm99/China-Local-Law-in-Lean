import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第七条（节选）　景泰县人民政府文物行政部门对永泰城址保护实施监督管理。
制度运行与推行核对
-/
def check_375f46d7720c_7 : Rule :=
  ⟨"景泰县人民政府文物行政部门对永泰城址保护", .stated, "", .implement, none, "监督管理"⟩
theorem rule_375f46d7720c_7 (e : Evidence) :
    review check_375f46d7720c_7 e = .matched ↔ confirmed check_375f46d7720c_7 e :=
  matched_iff check_375f46d7720c_7 e
example : tests check_375f46d7720c_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
