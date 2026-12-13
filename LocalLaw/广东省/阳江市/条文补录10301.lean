import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第十五条（节选）　漠阳江流域内县级以上人民政府应当加强漠阳江流域干流、支流两岸及水库集雨区域生态公益林建设，严格控制采伐，任何单位和个人不得采用炼山或者全垦方式更新造林。
义务和禁令分句分别核对
-/
def check_324fa73f4996_15 : Rule :=
  ⟨⟨"漠阳江流域内县级以上人民政府", .duty, "加强漠阳江流域干流、支流两岸及水库集雨区域生态公益林建设，严格控制采伐"⟩, ⟨"任何单位和个人", .ban, "采用炼山或者全垦方式更新造林"⟩⟩
theorem rule_324fa73f4996_15 (a b : Evidence) :
    verified check_324fa73f4996_15.first a (review check_324fa73f4996_15 a b).1 ∧
    verified check_324fa73f4996_15.second b (review check_324fa73f4996_15 a b).2 :=
  verified_pair check_324fa73f4996_15 a b
example : tests check_324fa73f4996_15 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
