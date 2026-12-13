import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第十七条（节选）　执法检查组组成人员有违纪、违法行为的，被检查者有权向常务委员会或者有关机关反映。
条件与规范方向核对
-/
def check_b3983d5759e7_17 : Rule :=
  ⟨"执法检查组组成人员有违纪、违法行为", .condition, "被检查者", .right, "向常务委员会或者有关机关反映"⟩
theorem rule_b3983d5759e7_17 (e : Evidence) :
    (review check_b3983d5759e7_17 e = .missing ∨ review check_b3983d5759e7_17 e = .prohibited) ↔
    conflict check_b3983d5759e7_17 e := conflict_iff check_b3983d5759e7_17 e
example : tests check_b3983d5759e7_17 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十三条（节选）　向市人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_7b2fa61a8f39_23 : Rule :=
  ⟨"向市人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_7b2fa61a8f39_23 (e : Evidence) :
    (review check_7b2fa61a8f39_23 e = .missing ∨ review check_7b2fa61a8f39_23 e = .prohibited) ↔
    conflict check_7b2fa61a8f39_23 e := conflict_iff check_7b2fa61a8f39_23 e
example : tests check_7b2fa61a8f39_23 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第四十条（节选）　违反本条例规定，损坏、违法占用公共场所母乳哺育设施或者擅自拆除、迁移、改变用途或者无故停止向社会公众开放的，市、县级市（区）妇女联合会应当协调督促有关部门依法处理。
条件与规范方向核对
-/
def check_d1d6580b7926_40 : Rule :=
  ⟨"违反本条例规定，损坏、违法占用公共场所母乳哺育设施或者擅自拆除、迁移、改变用途或者无故停止向社会公众开放", .condition, "市、县级市（区）妇女联合会", .duty, "协调督促有关部门依法处理"⟩
theorem rule_d1d6580b7926_40 (e : Evidence) :
    (review check_d1d6580b7926_40 e = .missing ∨ review check_d1d6580b7926_40 e = .prohibited) ↔
    conflict check_d1d6580b7926_40 e := conflict_iff check_d1d6580b7926_40 e
example : tests check_d1d6580b7926_40 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十五条（节选）　违反本办法，造成文物损坏的，当事人应当承担修复、赔偿等民事责任。
条件与规范方向核对
-/
def check_2e2051e25932_25 : Rule :=
  ⟨"违反本办法，造成文物损坏", .condition, "当事人", .duty, "承担修复、赔偿等民事责任"⟩
theorem rule_2e2051e25932_25 (e : Evidence) :
    (review check_2e2051e25932_25 e = .missing ∨ review check_2e2051e25932_25 e = .prohibited) ↔
    conflict check_2e2051e25932_25 e := conflict_iff check_2e2051e25932_25 e
example : tests check_2e2051e25932_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十八条（节选）　违反本条例规定处理个人信息，侵害众多个人的权益的，人民检察院和法律规定的其他组织可以依法向人民法院提起公益诉讼。
条件与规范方向核对
-/
def check_d4fabcc0b2f3_68 : Rule :=
  ⟨"违反本条例规定处理个人信息，侵害众多个人的权益", .condition, "人民检察院和法律规定的其他组织", .option, "依法向人民法院提起公益诉讼"⟩
theorem rule_d4fabcc0b2f3_68 (e : Evidence) :
    (review check_d4fabcc0b2f3_68 e = .missing ∨ review check_d4fabcc0b2f3_68 e = .prohibited) ↔
    conflict check_d4fabcc0b2f3_68 e := conflict_iff check_d4fabcc0b2f3_68 e
example : tests check_d4fabcc0b2f3_68 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第三十五条（节选）　利用重要、珍贵档案时，档案馆（室）应当以电子文件、缩微品或者其他形式的复制件代替原件。
事项发生阶段核对
-/
def check_3bcc3d766935_35 : Rule :=
  ⟨"利用重要、珍贵档案", .during, "档案馆（室）", .duty, "以电子文件、缩微品或者其他形式的复制件代替原件"⟩
theorem rule_3bcc3d766935_35 (e : Evidence) :
    (review check_3bcc3d766935_35 e = .missing ∨ review check_3bcc3d766935_35 e = .prohibited) ↔
    conflict check_3bcc3d766935_35 e := conflict_iff check_3bcc3d766935_35 e
example : tests check_3bcc3d766935_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
