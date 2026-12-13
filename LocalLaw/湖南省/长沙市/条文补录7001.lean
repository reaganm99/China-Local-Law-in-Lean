import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十五条（节选）　在绿地范围内进行地下设施建设的，地下设施上面应当按照国家、省、市有关建设规范留有确保树木正常生长和绿地正常使用的覆土层。
条件与规范方向核对
-/
def check_d1bb891ad64f_15 : Rule :=
  ⟨"在绿地范围内进行地下设施建设", .condition, "地下设施上面", .duty, "按照国家、省、市有关建设规范留有确保树木正常生长和绿地正常使用的覆土层"⟩
theorem rule_d1bb891ad64f_15 (e : Evidence) :
    (review check_d1bb891ad64f_15 e = .missing ∨ review check_d1bb891ad64f_15 e = .prohibited) ↔
    conflict check_d1bb891ad64f_15 e := conflict_iff check_d1bb891ad64f_15 e
example : tests check_d1bb891ad64f_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第七条（节选）　自愿改革殡葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_7017398b2769_7 : Rule :=
  ⟨"自愿改革殡葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_7017398b2769_7 (e : Evidence) :
    (review check_7017398b2769_7 e = .missing ∨ review check_7017398b2769_7 e = .prohibited) ↔
    conflict check_7017398b2769_7 e := conflict_iff check_7017398b2769_7 e
example : tests check_7017398b2769_7 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
