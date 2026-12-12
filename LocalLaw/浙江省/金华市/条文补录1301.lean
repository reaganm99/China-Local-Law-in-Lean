import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第二十三条（节选）　城市绿地系统规划或者其他法定规划确定的城市绿化用地和已建绿地，任何单位和个人不得擅自占用或者改变其使用性质。
擅自行为限制
-/
def check_76c62f684cd1_23 : Rule := ⟨.unilateral, "城市绿地系统规划或者其他法定规划确定的城市绿化用地和已建绿地，任何单位和个人", "擅自", "占用或者改变其使用性质"⟩
theorem rule_76c62f684cd1_23 (e : Evidence) :
    review check_76c62f684cd1_23 e = .conflict ↔ conflictFacts check_76c62f684cd1_23 e :=
  conflict_iff check_76c62f684cd1_23 e
example : tests check_76c62f684cd1_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十四条（节选）　逾期未维修或者重新检测不符合排放限值标准的非道路移动机械，不得运营、使用。
直接禁止行为
-/
def check_ff0cf2901f4f_14 : Rule := ⟨.direct, "逾期未维修或者重新检测不符合排放限值标准的非道路移动机械，", "", "运营、使用"⟩
theorem rule_ff0cf2901f4f_14 (e : Evidence) :
    review check_ff0cf2901f4f_14 e = .conflict ↔ conflictFacts check_ff0cf2901f4f_14 e :=
  conflict_iff check_ff0cf2901f4f_14 e
example : tests check_ff0cf2901f4f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十七条（节选）　禁止无证无照经营成品油、私自改装车辆运输销售成品油、私设油库贮存成品油。
直接禁止行为
-/
def check_ff0cf2901f4f_17 : Rule := ⟨.direct, "", "", "无证无照经营成品油、私自改装车辆运输销售成品油、私设油库贮存成品油"⟩
theorem rule_ff0cf2901f4f_17 (e : Evidence) :
    review check_ff0cf2901f4f_17 e = .conflict ↔ conflictFacts check_ff0cf2901f4f_17 e :=
  conflict_iff check_ff0cf2901f4f_17 e
example : tests check_ff0cf2901f4f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十三条（节选）　不得乱刻乱画。
直接禁止行为
-/
def check_801df106f9dd_13 : Rule := ⟨.direct, "", "", "乱刻乱画"⟩
theorem rule_801df106f9dd_13 (e : Evidence) :
    review check_801df106f9dd_13 e = .conflict ↔ conflictFacts check_801df106f9dd_13 e :=
  conflict_iff check_801df106f9dd_13 e
example : tests check_801df106f9dd_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十四条（节选）　不得欺诈、诱骗、误导或者强迫消费。
直接禁止行为
-/
def check_801df106f9dd_14 : Rule := ⟨.direct, "", "", "欺诈、诱骗、误导或者强迫消费"⟩
theorem rule_801df106f9dd_14 (e : Evidence) :
    review check_801df106f9dd_14 e = .conflict ↔ conflictFacts check_801df106f9dd_14 e :=
  conflict_iff check_801df106f9dd_14 e
example : tests check_801df106f9dd_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
原文节选
第十五条（节选）　文明上网，不得以发帖、跟帖评论等方式侮辱或者诽谤他人；
直接禁止行为
-/
def check_801df106f9dd_15 : Rule := ⟨.direct, "文明上网，", "", "以发帖、跟帖评论等方式侮辱或者诽谤他人"⟩
theorem rule_801df106f9dd_15 (e : Evidence) :
    review check_801df106f9dd_15 e = .conflict ↔ conflictFacts check_801df106f9dd_15 e :=
  conflict_iff check_801df106f9dd_15 e
example : tests check_801df106f9dd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十七条（节选）　禁止炸鱼、毒鱼、电鱼等破坏水生态环境的行为。
直接禁止行为
-/
def check_9e23f9250b2d_27 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电鱼等破坏水生态环境的行为"⟩
theorem rule_9e23f9250b2d_27 (e : Evidence) :
    review check_9e23f9250b2d_27 e = .conflict ↔ conflictFacts check_9e23f9250b2d_27 e :=
  conflict_iff check_9e23f9250b2d_27 e
example : tests check_9e23f9250b2d_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十三条（节选）　不可移动红色资源原则上实行原址保护，任何单位和个人不得擅自迁移、拆除。
擅自行为限制
-/
def check_c75a32c3a4b7_13 : Rule := ⟨.unilateral, "不可移动红色资源原则上实行原址保护，任何单位和个人", "擅自", "迁移、拆除"⟩
theorem rule_c75a32c3a4b7_13 (e : Evidence) :
    review check_c75a32c3a4b7_13 e = .conflict ↔ conflictFacts check_c75a32c3a4b7_13 e :=
  conflict_iff check_c75a32c3a4b7_13 e
example : tests check_c75a32c3a4b7_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十七条（节选）　任何单位和个人不得涂污、破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源；
直接禁止行为
-/
def check_c75a32c3a4b7_17 : Rule := ⟨.direct, "任何单位和个人", "", "涂污、破坏、损毁、侵占或者歪曲、丑化、亵渎、否定红色资源"⟩
theorem rule_c75a32c3a4b7_17 (e : Evidence) :
    review check_c75a32c3a4b7_17 e = .conflict ↔ conflictFacts check_c75a32c3a4b7_17 e :=
  conflict_iff check_c75a32c3a4b7_17 e
example : tests check_c75a32c3a4b7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
