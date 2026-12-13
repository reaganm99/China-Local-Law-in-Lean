import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第三十八条（节选）　本条例施行前已在重点管理区内饲养的犬只，属于烈性犬的，养犬人应当自本条例施行之日起三十日内自行处理或者送交犬只收留所；
条件与规范方向核对
-/
def check_4442d830991b_38 : Rule :=
  ⟨"本条例施行前已在重点管理区内饲养的犬只，属于烈性犬", .condition, "养犬人", .duty, "自本条例施行之日起三十日内自行处理或者送交犬只收留所"⟩
theorem rule_4442d830991b_38 (e : Evidence) :
    (review check_4442d830991b_38 e = .missing ∨ review check_4442d830991b_38 e = .prohibited) ↔
    conflict check_4442d830991b_38 e := conflict_iff check_4442d830991b_38 e
example : tests check_4442d830991b_38 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十四条（节选）　未设停放地点的，非机动车停放不得妨碍其他车辆和行人通行。
条件与规范方向核对
-/
def check_f4b7ae0af577_24 : Rule :=
  ⟨"未设停放地点", .condition, "非机动车停放", .ban, "妨碍其他车辆和行人通行"⟩
theorem rule_f4b7ae0af577_24 (e : Evidence) :
    (review check_f4b7ae0af577_24 e = .missing ∨ review check_f4b7ae0af577_24 e = .prohibited) ↔
    conflict check_f4b7ae0af577_24 e := conflict_iff check_f4b7ae0af577_24 e
example : tests check_f4b7ae0af577_24 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

end LocalLaw.Supplement
