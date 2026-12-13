import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第三十一条（节选）　由物业管理委员会管理业主公共收益的，交接前，新一届业主委员会应当委托专业机构进行审计，并将审计结果在物业管理区域内显著位置和信息化系统公示，公示期限不少于十五日。
事项发生阶段核对
-/
def check_d79d5dd38fd4_31 : Rule :=
  ⟨"由物业管理委员会管理业主公共收益的，交接", .before, "新一届业主委员会", .duty, "委托专业机构进行审计，并将审计结果在物业管理区域内显著位置和信息化系统公示，公示期限不少于十五日"⟩
theorem rule_d79d5dd38fd4_31 (e : Evidence) :
    (review check_d79d5dd38fd4_31 e = .missing ∨ review check_d79d5dd38fd4_31 e = .prohibited) ↔
    conflict check_d79d5dd38fd4_31 e := conflict_iff check_d79d5dd38fd4_31 e
example : tests check_d79d5dd38fd4_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十二条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_998ca2410280_32 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_998ca2410280_32 (e : Evidence) :
    (review check_998ca2410280_32 e = .missing ∨ review check_998ca2410280_32 e = .prohibited) ↔
    conflict check_998ca2410280_32 e := conflict_iff check_998ca2410280_32 e
example : tests check_998ca2410280_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《佛山市河涌水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31
原文节选
第二十四条（节选）　尚未实行雨水、污水分流排放的区域，难以实行雨污分流改造的，应当采取管网混接整改、入河排污口清理整治、渠道治理或者雨水调蓄和治理等措施，减少初雨污染和污水溢流，防止河涌水污染。
条件与规范方向核对
-/
def check_a0cb29cc9591_24 : Rule :=
  ⟨"尚未实行雨水、污水分流排放的区域，难以实行雨污分流改造", .condition, "", .duty, "采取管网混接整改、入河排污口清理整治、渠道治理或者雨水调蓄和治理等措施，减少初雨污染和污水溢流，防止河涌水污染"⟩
theorem rule_a0cb29cc9591_24 (e : Evidence) :
    (review check_a0cb29cc9591_24 e = .missing ∨ review check_a0cb29cc9591_24 e = .prohibited) ↔
    conflict check_a0cb29cc9591_24 e := conflict_iff check_a0cb29cc9591_24 e
example : tests check_a0cb29cc9591_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
