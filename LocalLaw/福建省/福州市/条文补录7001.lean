import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第二十条（节选）　对违反听证会纪律的，主持人应当给予警告并予以制止；
条件与规范方向核对
-/
def check_71a1000ee845_20 : Rule :=
  ⟨"对违反听证会纪律", .condition, "主持人", .duty, "给予警告并予以制止"⟩
theorem rule_71a1000ee845_20 (e : Evidence) :
    (review check_71a1000ee845_20 e = .missing ∨ review check_71a1000ee845_20 e = .prohibited) ↔
    conflict check_71a1000ee845_20 e := conflict_iff check_71a1000ee845_20 e
example : tests check_71a1000ee845_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第十九条（节选）　主席团常务主席召集会议讨论重大的专门性问题时，有关机关和部门负责人应当列席会议，汇报情况，回答询问。
事项发生阶段核对
-/
def check_89354d4785b3_19 : Rule :=
  ⟨"主席团常务主席召集会议讨论重大的专门性问题", .during, "有关机关和部门负责人", .duty, "列席会议，汇报情况，回答询问"⟩
theorem rule_89354d4785b3_19 (e : Evidence) :
    (review check_89354d4785b3_19 e = .missing ∨ review check_89354d4785b3_19 e = .prohibited) ↔
    conflict check_89354d4785b3_19 e := conflict_iff check_89354d4785b3_19 e
example : tests check_89354d4785b3_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十四条（节选）　各代表团对议案和报告进行审议时，有关机关和部门负责人应当到会，听取意见，回答代表提出的询问。
事项发生阶段核对
-/
def check_89354d4785b3_54 : Rule :=
  ⟨"各代表团对议案和报告进行审议", .during, "有关机关和部门负责人", .duty, "到会，听取意见，回答代表提出的询问"⟩
theorem rule_89354d4785b3_54 (e : Evidence) :
    (review check_89354d4785b3_54 e = .missing ∨ review check_89354d4785b3_54 e = .prohibited) ↔
    conflict check_89354d4785b3_54 e := conflict_iff check_89354d4785b3_54 e
example : tests check_89354d4785b3_54 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十九条（节选）　因城市建设需要拆除环境卫生设施的，建设单位必须事先提出拆迁方案，报经市、县（市）市容和环境卫生行政主管部门批准。
条件与规范方向核对
-/
def check_37220ab34002_29 : Rule :=
  ⟨"因城市建设需要拆除环境卫生设施", .condition, "建设单位", .duty, "事先提出拆迁方案，报经市、县（市）市容和环境卫生行政主管部门批准"⟩
theorem rule_37220ab34002_29 (e : Evidence) :
    (review check_37220ab34002_29 e = .missing ∨ review check_37220ab34002_29 e = .prohibited) ↔
    conflict check_37220ab34002_29 e := conflict_iff check_37220ab34002_29 e
example : tests check_37220ab34002_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二十条（节选）　申请设置大型户外公益广告的，应当由政府指定的行政机关、事业单位或者其他组织，持政府相关证明材料向市建设行政主管部门提出。
条件与规范方向核对
-/
def check_b3f0046e0a4e_20 : Rule :=
  ⟨"申请设置大型户外公益广告", .condition, "", .duty, "由政府指定的行政机关、事业单位或者其他组织，持政府相关证明材料向市建设行政主管部门提出"⟩
theorem rule_b3f0046e0a4e_20 (e : Evidence) :
    (review check_b3f0046e0a4e_20 e = .missing ∨ review check_b3f0046e0a4e_20 e = .prohibited) ↔
    conflict check_b3f0046e0a4e_20 e := conflict_iff check_b3f0046e0a4e_20 e
example : tests check_b3f0046e0a4e_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第八条（节选）　尊重少数民族的丧葬习俗，死者遗体土葬的，应在指定地点埋葬，家属自愿要求死者遗体火葬的，他人不得干涉。
条件与规范方向核对
-/
def check_76ae26ece708_8 : Rule :=
  ⟨"尊重少数民族的丧葬习俗，死者遗体土葬的，应在指定地点埋葬，家属自愿要求死者遗体火葬", .condition, "他人", .ban, "干涉"⟩
theorem rule_76ae26ece708_8 (e : Evidence) :
    (review check_76ae26ece708_8 e = .missing ∨ review check_76ae26ece708_8 e = .prohibited) ↔
    conflict check_76ae26ece708_8 e := conflict_iff check_76ae26ece708_8 e
example : tests check_76ae26ece708_8 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十三条（节选）　同一物业业主超过一人的，物业共有人可以推选并委托一人参加业主大会会议。
条件与规范方向核对
-/
def check_e2cc5eec283e_13 : Rule :=
  ⟨"同一物业业主超过一人", .condition, "物业共有人", .option, "推选并委托一人参加业主大会会议"⟩
theorem rule_e2cc5eec283e_13 (e : Evidence) :
    (review check_e2cc5eec283e_13 e = .missing ∨ review check_e2cc5eec283e_13 e = .prohibited) ↔
    conflict check_e2cc5eec283e_13 e := conflict_iff check_e2cc5eec283e_13 e
example : tests check_e2cc5eec283e_13 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十五条（节选）　业主委员会委员违反法律、法规或者超越权限，侵害业主合法权益，造成损失的，应当承担相应的法律责任。
条件与规范方向核对
-/
def check_e2cc5eec283e_45 : Rule :=
  ⟨"业主委员会委员违反法律、法规或者超越权限，侵害业主合法权益，造成损失", .condition, "", .duty, "承担相应的法律责任"⟩
theorem rule_e2cc5eec283e_45 (e : Evidence) :
    (review check_e2cc5eec283e_45 e = .missing ∨ review check_e2cc5eec283e_45 e = .prohibited) ↔
    conflict check_e2cc5eec283e_45 e := conflict_iff check_e2cc5eec283e_45 e
example : tests check_e2cc5eec283e_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
