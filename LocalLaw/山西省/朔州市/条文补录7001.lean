import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第五十三条（节选）　如遇票数相等，不能确定当选人时，应当就票数相等的人再次投票选举，以得票多的当选。
事项发生阶段核对
-/
def check_6dfd6f3d15ff_53 : Rule :=
  ⟨"如遇票数相等，不能确定当选人", .during, "", .duty, "就票数相等的人再次投票选举，以得票多的当选"⟩
theorem rule_6dfd6f3d15ff_53 (e : Evidence) :
    (review check_6dfd6f3d15ff_53 e = .missing ∨ review check_6dfd6f3d15ff_53 e = .prohibited) ↔
    conflict check_6dfd6f3d15ff_53 e := conflict_iff check_6dfd6f3d15ff_53 e
example : tests check_6dfd6f3d15ff_53 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第十五条（节选）　犬只死亡或者失踪的，养犬人应当到原登记机关办理注销登记。
条件与规范方向核对
-/
def check_764cad82d8c7_15 : Rule :=
  ⟨"犬只死亡或者失踪", .condition, "养犬人", .duty, "到原登记机关办理注销登记"⟩
theorem rule_764cad82d8c7_15 (e : Evidence) :
    (review check_764cad82d8c7_15 e = .missing ∨ review check_764cad82d8c7_15 e = .prohibited) ↔
    conflict check_764cad82d8c7_15 e := conflict_iff check_764cad82d8c7_15 e
example : tests check_764cad82d8c7_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十二条（节选）　竣工验收合格后，建房人应当将竣工验收意见及时报送乡（镇）人民政府，办理备案手续。
事项发生阶段核对
-/
def check_32cec86be6e9_22 : Rule :=
  ⟨"竣工验收合格", .after, "建房人", .duty, "将竣工验收意见及时报送乡（镇）人民政府，办理备案手续"⟩
theorem rule_32cec86be6e9_22 (e : Evidence) :
    (review check_32cec86be6e9_22 e = .missing ∨ review check_32cec86be6e9_22 e = .prohibited) ↔
    conflict check_32cec86be6e9_22 e := conflict_iff check_32cec86be6e9_22 e
example : tests check_32cec86be6e9_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十五条（节选）　常务委员会分组会议或者联组会议审议法规案时，提案人应当派负责人听取意见，回答询问。
事项发生阶段核对
-/
def check_c616770fb9e7_45 : Rule :=
  ⟨"常务委员会分组会议或者联组会议审议法规案", .during, "提案人", .duty, "派负责人听取意见，回答询问"⟩
theorem rule_c616770fb9e7_45 (e : Evidence) :
    (review check_c616770fb9e7_45 e = .missing ∨ review check_c616770fb9e7_45 e = .prohibited) ↔
    conflict check_c616770fb9e7_45 e := conflict_iff check_c616770fb9e7_45 e
example : tests check_c616770fb9e7_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
