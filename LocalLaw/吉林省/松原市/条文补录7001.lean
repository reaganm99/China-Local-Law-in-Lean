import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十三条（节选）　法规经批准后，常务委员会应当将常务委员会公告、法规标准文本、法规草案说明、审议结果的报告等材料，在二十日内报送省人民代表大会常务委员会。
事项发生阶段核对
-/
def check_d308f6e77b95_43 : Rule :=
  ⟨"法规经批准", .after, "常务委员会", .duty, "将常务委员会公告、法规标准文本、法规草案说明、审议结果的报告等材料，在二十日内报送省人民代表大会常务委员会"⟩
theorem rule_d308f6e77b95_43 (e : Evidence) :
    (review check_d308f6e77b95_43 e = .missing ∨ review check_d308f6e77b95_43 e = .prohibited) ↔
    conflict check_d308f6e77b95_43 e := conflict_iff check_d308f6e77b95_43 e
example : tests check_d308f6e77b95_43 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十五条（节选）　居民热用户室内温度低于本条例规定最低温度标准的，热经营企业应当退还相应热费。
条件与规范方向核对
-/
def check_940757cafb8c_25 : Rule :=
  ⟨"居民热用户室内温度低于本条例规定最低温度标准", .condition, "热经营企业", .duty, "退还相应热费"⟩
theorem rule_940757cafb8c_25 (e : Evidence) :
    (review check_940757cafb8c_25 e = .missing ∨ review check_940757cafb8c_25 e = .prohibited) ↔
    conflict check_940757cafb8c_25 e := conflict_iff check_940757cafb8c_25 e
example : tests check_940757cafb8c_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
