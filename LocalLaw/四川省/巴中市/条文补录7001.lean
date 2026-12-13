import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十四条（节选）　常务委员会分组会议或者联组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_a86a5b2b49ea_44 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_a86a5b2b49ea_44 (e : Evidence) :
    (review check_a86a5b2b49ea_44 e = .missing ∨ review check_a86a5b2b49ea_44 e = .prohibited) ↔
    conflict check_a86a5b2b49ea_44 e := conflict_iff check_a86a5b2b49ea_44 e
example : tests check_a86a5b2b49ea_44 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第三十一条（节选）　未设置非机动车停放点的，停放非机动车不得妨碍其他车辆和行人安全通行。
条件与规范方向核对
-/
def check_489506208185_31 : Rule :=
  ⟨"未设置非机动车停放点", .condition, "停放非机动车", .ban, "妨碍其他车辆和行人安全通行"⟩
theorem rule_489506208185_31 (e : Evidence) :
    (review check_489506208185_31 e = .missing ∨ review check_489506208185_31 e = .prohibited) ↔
    conflict check_489506208185_31 e := conflict_iff check_489506208185_31 e
example : tests check_489506208185_31 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十条（节选）　确定为城市饮用水水源地的，市、有关县人民政府应当根据当地的水功能区划和国家饮用水水源保护区划分技术规范等标准以及确保饮用水安全的要求，及时提出划定或者调整城市饮用水水源保护区的方案，报省人民政府批准。
条件与规范方向核对
-/
def check_c5f5dd99b720_10 : Rule :=
  ⟨"确定为城市饮用水水源地", .condition, "市、有关县人民政府", .duty, "根据当地的水功能区划和国家饮用水水源保护区划分技术规范等标准以及确保饮用水安全的要求，及时提出划定或者调整城市饮用水水源保护区的方案，报省人民政府批准"⟩
theorem rule_c5f5dd99b720_10 (e : Evidence) :
    (review check_c5f5dd99b720_10 e = .missing ∨ review check_c5f5dd99b720_10 e = .prohibited) ↔
    conflict check_c5f5dd99b720_10 e := conflict_iff check_c5f5dd99b720_10 e
example : tests check_c5f5dd99b720_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
