import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第十二条（节选）　养犬人继续养犬的，应当在养犬登记证注明的登记有效期届满前十五日内，携带犬只及其有效的狂犬病免疫证明，申请办理延续登记。
条件与规范方向核对
-/
def check_617c9c77aa82_12 : Rule :=
  ⟨"养犬人继续养犬", .condition, "", .duty, "在养犬登记证注明的登记有效期届满前十五日内，携带犬只及其有效的狂犬病免疫证明，申请办理延续登记"⟩
theorem rule_617c9c77aa82_12 (e : Evidence) :
    (review check_617c9c77aa82_12 e = .missing ∨ review check_617c9c77aa82_12 e = .prohibited) ↔
    conflict check_617c9c77aa82_12 e := conflict_iff check_617c9c77aa82_12 e
example : tests check_617c9c77aa82_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十四条（节选）　土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物的，应当制定、实施土壤污染防治工作方案，报所在地人民政府生态环境、工业和信息化部门备案。
条件与规范方向核对
-/
def check_b2a94ee0afa3_24 : Rule :=
  ⟨"土壤污染重点监管单位拆除设施、设备或者建筑物、构筑物", .condition, "", .duty, "制定、实施土壤污染防治工作方案，报所在地人民政府生态环境、工业和信息化部门备案"⟩
theorem rule_b2a94ee0afa3_24 (e : Evidence) :
    (review check_b2a94ee0afa3_24 e = .missing ∨ review check_b2a94ee0afa3_24 e = .prohibited) ↔
    conflict check_b2a94ee0afa3_24 e := conflict_iff check_b2a94ee0afa3_24 e
example : tests check_b2a94ee0afa3_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第九条（节选）　菏泽市城市总体规划在报省人民政府审批前，应当先经市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理。
事项发生阶段核对
-/
def check_9565b474d907_9 : Rule :=
  ⟨"菏泽市城市总体规划在报省人民政府审批", .before, "", .duty, "先经市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理"⟩
theorem rule_9565b474d907_9 (e : Evidence) :
    (review check_9565b474d907_9 e = .missing ∨ review check_9565b474d907_9 e = .prohibited) ↔
    conflict check_9565b474d907_9 e := conflict_iff check_9565b474d907_9 e
example : tests check_9565b474d907_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十条（节选）　县城总体规划在报市人民政府审查前，应当先经县人民代表大会常务委员会审议，审议意见交由县人民政府研究处理。
事项发生阶段核对
-/
def check_9565b474d907_10 : Rule :=
  ⟨"县城总体规划在报市人民政府审查", .before, "", .duty, "先经县人民代表大会常务委员会审议，审议意见交由县人民政府研究处理"⟩
theorem rule_9565b474d907_10 (e : Evidence) :
    (review check_9565b474d907_10 e = .missing ∨ review check_9565b474d907_10 e = .prohibited) ↔
    conflict check_9565b474d907_10 e := conflict_iff check_9565b474d907_10 e
example : tests check_9565b474d907_10 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十五条（节选）　物业服务人违反规定或者违反物业服务合同，擅自扩大收费范围、提高收费标准、重复收费的，业主有权拒绝。
条件与规范方向核对
-/
def check_1eda1e2d04f7_25 : Rule :=
  ⟨"物业服务人违反规定或者违反物业服务合同，擅自扩大收费范围、提高收费标准、重复收费", .condition, "业主", .right, "拒绝"⟩
theorem rule_1eda1e2d04f7_25 (e : Evidence) :
    (review check_1eda1e2d04f7_25 e = .missing ∨ review check_1eda1e2d04f7_25 e = .prohibited) ↔
    conflict check_1eda1e2d04f7_25 e := conflict_iff check_1eda1e2d04f7_25 e
example : tests check_1eda1e2d04f7_25 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
