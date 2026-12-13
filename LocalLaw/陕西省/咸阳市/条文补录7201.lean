import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当全面推行政务服务评价制度，
制度运行与推行核对
-/
def check_5ba6611f49a4_41 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, "全面", .promote, none, "政务服务评价制度"⟩
theorem rule_5ba6611f49a4_41 (e : Evidence) :
    review check_5ba6611f49a4_41 e = .matched ↔ confirmed check_5ba6611f49a4_41 e :=
  matched_iff check_5ba6611f49a4_41 e
example : tests check_5ba6611f49a4_41 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .missing] := by rfl

end LocalLaw.Supplement
