import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第二十四条（节选）　本条例施行前已在限养区内饲养的犬只，属于烈性犬的，养犬人应当自本条例施行之日起三十日内自行处理或者送交犬只收留场所；
条件与规范方向核对
-/
def check_0c9fa7fb8606_24 : Rule :=
  ⟨"本条例施行前已在限养区内饲养的犬只，属于烈性犬", .condition, "养犬人", .duty, "自本条例施行之日起三十日内自行处理或者送交犬只收留场所"⟩
theorem rule_0c9fa7fb8606_24 (e : Evidence) :
    (review check_0c9fa7fb8606_24 e = .missing ∨ review check_0c9fa7fb8606_24 e = .prohibited) ↔
    conflict check_0c9fa7fb8606_24 e := conflict_iff check_0c9fa7fb8606_24 e
example : tests check_0c9fa7fb8606_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
