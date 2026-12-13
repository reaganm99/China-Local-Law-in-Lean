import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十九条（节选）　村民取得新的宅基地建设住宅的，原有宅基地应当在住宅建成后交回集体经济组织。
条件与规范方向核对
-/
def check_0373655375c3_39 : Rule :=
  ⟨"村民取得新的宅基地建设住宅", .condition, "原有宅基地", .duty, "在住宅建成后交回集体经济组织"⟩
theorem rule_0373655375c3_39 (e : Evidence) :
    (review check_0373655375c3_39 e = .missing ∨ review check_0373655375c3_39 e = .prohibited) ↔
    conflict check_0373655375c3_39 e := conflict_iff check_0373655375c3_39 e
example : tests check_0373655375c3_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第三十三条（节选）　违反本条例规定，侵犯潼关肉夹馍品牌知识产权、损害品牌形象的，应当依法承担民事赔偿责任。
条件与规范方向核对
-/
def check_8836b28851b8_33 : Rule :=
  ⟨"违反本条例规定，侵犯潼关肉夹馍品牌知识产权、损害品牌形象", .condition, "", .duty, "依法承担民事赔偿责任"⟩
theorem rule_8836b28851b8_33 (e : Evidence) :
    (review check_8836b28851b8_33 e = .missing ∨ review check_8836b28851b8_33 e = .prohibited) ↔
    conflict check_8836b28851b8_33 e := conflict_iff check_8836b28851b8_33 e
example : tests check_8836b28851b8_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十五条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_8710586137b1_25 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_8710586137b1_25 (e : Evidence) :
    (review check_8710586137b1_25 e = .missing ∨ review check_8710586137b1_25 e = .prohibited) ↔
    conflict check_8710586137b1_25 e := conflict_iff check_8710586137b1_25 e
example : tests check_8710586137b1_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十四条（节选）　违反本条例造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件与规范方向核对
-/
def check_96824477e22c_24 : Rule :=
  ⟨"违反本条例造成魏长城严重损害或者存在严重损害风险，致使社会公共利益受到侵害", .condition, "人民检察院", .option, "依法提起公益诉讼"⟩
theorem rule_96824477e22c_24 (e : Evidence) :
    (review check_96824477e22c_24 e = .missing ∨ review check_96824477e22c_24 e = .prohibited) ↔
    conflict check_96824477e22c_24 e := conflict_iff check_96824477e22c_24 e
example : tests check_96824477e22c_24 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
