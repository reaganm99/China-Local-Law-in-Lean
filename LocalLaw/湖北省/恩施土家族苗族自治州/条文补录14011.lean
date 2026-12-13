import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十七条（节选）　酉水河流域的县级以上人民政府及相关行政主管部门之间应当建立生态环境违法行为相互告知制度，
制度建设动作核对
-/
def check_7d43e321c21c_17 : Rule :=
  ⟨"酉水河流域的县级以上人民政府及相关行政主管部门之间", .duty, "", .establish, none, "生态环境违法行为相互告知制度"⟩
theorem rule_7d43e321c21c_17 (e : Evidence) :
    review check_7d43e321c21c_17 e = .matched ↔ confirmed check_7d43e321c21c_17 e :=
  matched_iff check_7d43e321c21c_17 e
example : tests check_7d43e321c21c_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
