import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第三十三条（节选）　本条例施行前，在重点管理区已经饲养烈性犬、大型犬的，应当自本条例施行之日起六十日内依法处置。
条件与规范方向核对
-/
def check_72b2bba249e7_33 : Rule :=
  ⟨"本条例施行前，在重点管理区已经饲养烈性犬、大型犬", .condition, "", .duty, "自本条例施行之日起六十日内依法处置"⟩
theorem rule_72b2bba249e7_33 (e : Evidence) :
    (review check_72b2bba249e7_33 e = .missing ∨ review check_72b2bba249e7_33 e = .prohibited) ↔
    conflict check_72b2bba249e7_33 e := conflict_iff check_72b2bba249e7_33 e
example : tests check_72b2bba249e7_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第十六条（节选）　对不能提供或者提供不实信息、虚假信息的，承办者可以拒绝加工制作相关食品。
条件与规范方向核对
-/
def check_0cfe4cb3aca7_16 : Rule :=
  ⟨"对不能提供或者提供不实信息、虚假信息", .condition, "承办者", .option, "拒绝加工制作相关食品"⟩
theorem rule_0cfe4cb3aca7_16 (e : Evidence) :
    (review check_0cfe4cb3aca7_16 e = .missing ∨ review check_0cfe4cb3aca7_16 e = .prohibited) ↔
    conflict check_0cfe4cb3aca7_16 e := conflict_iff check_0cfe4cb3aca7_16 e
example : tests check_0cfe4cb3aca7_16 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十八条（节选）　向社会公众开放宝塔的，保护管理责任人应当根据宝塔承载量，科学合理确定参观人数，确保宝塔的安全和可持续性利用。
条件与规范方向核对
-/
def check_f598022aefb8_18 : Rule :=
  ⟨"向社会公众开放宝塔", .condition, "保护管理责任人", .duty, "根据宝塔承载量，科学合理确定参观人数，确保宝塔的安全和可持续性利用"⟩
theorem rule_f598022aefb8_18 (e : Evidence) :
    (review check_f598022aefb8_18 e = .missing ∨ review check_f598022aefb8_18 e = .prohibited) ↔
    conflict check_f598022aefb8_18 e := conflict_iff check_f598022aefb8_18 e
example : tests check_f598022aefb8_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第四十三条（节选）　对破坏非物质文化遗产行为，损害社会公共利益的，检察机关、法律规定的其他机关和有关组织可以依法向人民法院提起公益诉讼。
条件与规范方向核对
-/
def check_1a8d9de1585a_43 : Rule :=
  ⟨"对破坏非物质文化遗产行为，损害社会公共利益", .condition, "检察机关、法律规定的其他机关和有关组织", .option, "依法向人民法院提起公益诉讼"⟩
theorem rule_1a8d9de1585a_43 (e : Evidence) :
    (review check_1a8d9de1585a_43 e = .missing ∨ review check_1a8d9de1585a_43 e = .prohibited) ↔
    conflict check_1a8d9de1585a_43 e := conflict_iff check_1a8d9de1585a_43 e
example : tests check_1a8d9de1585a_43 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第二十条（节选）　违反本条例规定造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件与规范方向核对
-/
def check_e7cd2e14b1ae_20 : Rule :=
  ⟨"违反本条例规定造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害", .condition, "人民检察院", .option, "依法提起公益诉讼"⟩
theorem rule_e7cd2e14b1ae_20 (e : Evidence) :
    (review check_e7cd2e14b1ae_20 e = .missing ∨ review check_e7cd2e14b1ae_20 e = .prohibited) ↔
    conflict check_e7cd2e14b1ae_20 e := conflict_iff check_e7cd2e14b1ae_20 e
example : tests check_e7cd2e14b1ae_20 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
