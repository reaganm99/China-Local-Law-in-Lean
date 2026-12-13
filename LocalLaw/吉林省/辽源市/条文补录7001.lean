import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第十二条（节选）　犬只免疫证明丢失或者损毁的，养犬人应当持有效证明到发放免疫证明的机构，补办犬只免疫证明。
条件与规范方向核对
-/
def check_3d12b3eb342e_12 : Rule :=
  ⟨"犬只免疫证明丢失或者损毁", .condition, "养犬人", .duty, "持有效证明到发放免疫证明的机构，补办犬只免疫证明"⟩
theorem rule_3d12b3eb342e_12 (e : Evidence) :
    (review check_3d12b3eb342e_12 e = .missing ∨ review check_3d12b3eb342e_12 e = .prohibited) ↔
    conflict check_3d12b3eb342e_12 e := conflict_iff check_3d12b3eb342e_12 e
example : tests check_3d12b3eb342e_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十二条（节选）　实行许可制度的，供热经营企业应当取得供热经营许可，在批准的供热规划范围内从事供热经营活动。
条件与规范方向核对
-/
def check_8899824e13c3_22 : Rule :=
  ⟨"实行许可制度", .condition, "供热经营企业", .duty, "取得供热经营许可，在批准的供热规划范围内从事供热经营活动"⟩
theorem rule_8899824e13c3_22 (e : Evidence) :
    (review check_8899824e13c3_22 e = .missing ∨ review check_8899824e13c3_22 e = .prohibited) ↔
    conflict check_8899824e13c3_22 e := conflict_iff check_8899824e13c3_22 e
example : tests check_8899824e13c3_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第十三条（节选）　因公共设施改造、历史文化街区修复、以及历史遗留问题等特殊情况，建设工程项目的配套绿化面积无法达到规定标准但确需建设的，经市人民政府批准后，可以在同类地段进行易地绿化。
事项发生阶段核对
-/
def check_d5bbabc1c327_13 : Rule :=
  ⟨"因公共设施改造、历史文化街区修复、以及历史遗留问题等特殊情况，建设工程项目的配套绿化面积无法达到规定标准但确需建设的，经市人民政府批准", .after, "", .option, "在同类地段进行易地绿化"⟩
theorem rule_d5bbabc1c327_13 (e : Evidence) :
    (review check_d5bbabc1c327_13 e = .missing ∨ review check_d5bbabc1c327_13 e = .prohibited) ↔
    conflict check_d5bbabc1c327_13 e := conflict_iff check_d5bbabc1c327_13 e
example : tests check_d5bbabc1c327_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
