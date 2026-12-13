import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第四条（节选）　西沙群岛实行最严格水资源管理制度，
制度运行与推行核对
-/
def check_625b6affa2c4_4 : Rule :=
  ⟨"西沙群岛", .stated, "", .operate, none, "最严格水资源管理制度"⟩
theorem rule_625b6affa2c4_4 (e : Evidence) :
    review check_625b6affa2c4_4 e = .matched ↔ confirmed check_625b6affa2c4_4 e :=
  matched_iff check_625b6affa2c4_4 e
example : tests check_625b6affa2c4_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
