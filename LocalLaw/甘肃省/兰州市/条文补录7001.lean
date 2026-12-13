import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第三十八条（节选）　学校安排学生参加活动，因提供场地、设备、交通工具、食品及其他消费与服务的经营者，或者学校以外的活动组织者的过错造成的事故，学校予以赔偿后，可以向有过错的当事人依法追偿。
事项发生阶段核对
-/
def check_96a78d067c72_38 : Rule :=
  ⟨"学校安排学生参加活动，因提供场地、设备、交通工具、食品及其他消费与服务的经营者，或者学校以外的活动组织者的过错造成的事故，学校予以赔偿", .after, "", .option, "向有过错的当事人依法追偿"⟩
theorem rule_96a78d067c72_38 (e : Evidence) :
    (review check_96a78d067c72_38 e = .missing ∨ review check_96a78d067c72_38 e = .prohibited) ↔
    conflict check_96a78d067c72_38 e := conflict_iff check_96a78d067c72_38 e
example : tests check_96a78d067c72_38 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十一条（节选）　热用户发生变更的，热用户应当与供热单位办理供热用热合同变更手续。
条件与规范方向核对
-/
def check_196f303b1151_21 : Rule :=
  ⟨"热用户发生变更", .condition, "热用户", .duty, "与供热单位办理供热用热合同变更手续"⟩
theorem rule_196f303b1151_21 (e : Evidence) :
    (review check_196f303b1151_21 e = .missing ∨ review check_196f303b1151_21 e = .prohibited) ↔
    conflict check_196f303b1151_21 e := conflict_iff check_196f303b1151_21 e
example : tests check_196f303b1151_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第八条（节选）　因特殊情况确需扩大或者缩小建设规模、提高或者降低建设标准以及调整工程概算和工期的，建设单位必须将变更审批情况，在相关范围内公示。
条件与规范方向核对
-/
def check_c5bd880177c3_8 : Rule :=
  ⟨"因特殊情况确需扩大或者缩小建设规模、提高或者降低建设标准以及调整工程概算和工期", .condition, "建设单位", .duty, "将变更审批情况，在相关范围内公示"⟩
theorem rule_c5bd880177c3_8 (e : Evidence) :
    (review check_c5bd880177c3_8 e = .missing ∨ review check_c5bd880177c3_8 e = .prohibited) ↔
    conflict check_c5bd880177c3_8 e := conflict_iff check_c5bd880177c3_8 e
example : tests check_c5bd880177c3_8 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第七十条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_63e4f5ba690c_70 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_63e4f5ba690c_70 (e : Evidence) :
    (review check_63e4f5ba690c_70 e = .missing ∨ review check_63e4f5ba690c_70 e = .prohibited) ↔
    conflict check_63e4f5ba690c_70 e := conflict_iff check_63e4f5ba690c_70 e
example : tests check_63e4f5ba690c_70 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十六条（节选）　在本市生产、销售含挥发性有机物的原材料和产品的，其挥发性有机物含量应当符合国家规定的质量标准或者要求。
条件与规范方向核对
-/
def check_50618bb65177_36 : Rule :=
  ⟨"在本市生产、销售含挥发性有机物的原材料和产品", .condition, "其挥发性有机物含量", .duty, "符合国家规定的质量标准或者要求"⟩
theorem rule_50618bb65177_36 (e : Evidence) :
    (review check_50618bb65177_36 e = .missing ∨ review check_50618bb65177_36 e = .prohibited) ↔
    conflict check_50618bb65177_36 e := conflict_iff check_50618bb65177_36 e
example : tests check_50618bb65177_36 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第四十七条（节选）　单位和个人办理气象灾害理赔时需要气象灾害证明的，气象主管机构所属气象台站应当予以提供。
条件与规范方向核对
-/
def check_dd3e8bf2a08b_47 : Rule :=
  ⟨"单位和个人办理气象灾害理赔时需要气象灾害证明", .condition, "气象主管机构所属气象台站", .duty, "予以提供"⟩
theorem rule_dd3e8bf2a08b_47 (e : Evidence) :
    (review check_dd3e8bf2a08b_47 e = .missing ∨ review check_dd3e8bf2a08b_47 e = .prohibited) ↔
    conflict check_dd3e8bf2a08b_47 e := conflict_iff check_dd3e8bf2a08b_47 e
example : tests check_dd3e8bf2a08b_47 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第三十条（节选）　新建、改建、扩建道路时，道路交通安全设施应当与道路建设主体工程同时设计、同时施工、同时投入使用。
事项发生阶段核对
-/
def check_8e6dd975685d_30 : Rule :=
  ⟨"新建、改建、扩建道路", .during, "道路交通安全设施", .duty, "与道路建设主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_8e6dd975685d_30 (e : Evidence) :
    (review check_8e6dd975685d_30 e = .missing ∨ review check_8e6dd975685d_30 e = .prohibited) ↔
    conflict check_8e6dd975685d_30 e := conflict_iff check_8e6dd975685d_30 e
example : tests check_8e6dd975685d_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
