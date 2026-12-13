import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十一条（节选）　调解会议结束后，双方当事人、调解员应当在调解记录上签字。
事项发生阶段核对
-/
def check_e4657d5ccd5d_21 : Rule :=
  ⟨"调解会议结束", .after, "双方当事人、调解员", .duty, "在调解记录上签字"⟩
theorem rule_e4657d5ccd5d_21 (e : Evidence) :
    (review check_e4657d5ccd5d_21 e = .missing ∨ review check_e4657d5ccd5d_21 e = .prohibited) ↔
    conflict check_e4657d5ccd5d_21 e := conflict_iff check_e4657d5ccd5d_21 e
example : tests check_e4657d5ccd5d_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十九条（节选）　对违反本条例规定的权限和程序，擅自更改主要发展、调控目标及重点建设项目和其他重要事项的，市人民代表大会及其常务委员会应当责令市人民政府予以纠正。
条件与规范方向核对
-/
def check_aec289d514b4_19 : Rule :=
  ⟨"对违反本条例规定的权限和程序，擅自更改主要发展、调控目标及重点建设项目和其他重要事项", .condition, "市人民代表大会及其常务委员会", .duty, "责令市人民政府予以纠正"⟩
theorem rule_aec289d514b4_19 (e : Evidence) :
    (review check_aec289d514b4_19 e = .missing ∨ review check_aec289d514b4_19 e = .prohibited) ↔
    conflict check_aec289d514b4_19 e := conflict_iff check_aec289d514b4_19 e
example : tests check_aec289d514b4_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第三十三条（节选）　符合本条例规定办园条件的，可以补办审批手续；
条件与规范方向核对
-/
def check_7cc8d1f1f843_33 : Rule :=
  ⟨"符合本条例规定办园条件", .condition, "", .option, "补办审批手续"⟩
theorem rule_7cc8d1f1f843_33 (e : Evidence) :
    (review check_7cc8d1f1f843_33 e = .missing ∨ review check_7cc8d1f1f843_33 e = .prohibited) ↔
    conflict check_7cc8d1f1f843_33 e := conflict_iff check_7cc8d1f1f843_33 e
example : tests check_7cc8d1f1f843_33 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《沈阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a2b2d4755571
原文节选
第二十八条（节选）　因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏的，违法行为人应当负责修复。
条件与规范方向核对
-/
def check_72b2a6ac4a80_28 : Rule :=
  ⟨"因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏", .condition, "违法行为人", .duty, "负责修复"⟩
theorem rule_72b2a6ac4a80_28 (e : Evidence) :
    (review check_72b2a6ac4a80_28 e = .missing ∨ review check_72b2a6ac4a80_28 e = .prohibited) ↔
    conflict check_72b2a6ac4a80_28 e := conflict_iff check_72b2a6ac4a80_28 e
example : tests check_72b2a6ac4a80_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十二条（节选）　其他存在职业病危害的用人单位，劳动者超过一百人的，应当设置或者指定职业卫生管理机构或者组织，配备专职职业卫生管理人员；
条件与规范方向核对
-/
def check_2510e7210ace_12 : Rule :=
  ⟨"其他存在职业病危害的用人单位，劳动者超过一百人", .condition, "", .duty, "设置或者指定职业卫生管理机构或者组织，配备专职职业卫生管理人员"⟩
theorem rule_2510e7210ace_12 (e : Evidence) :
    (review check_2510e7210ace_12 e = .missing ∨ review check_2510e7210ace_12 e = .prohibited) ↔
    conflict check_2510e7210ace_12 e := conflict_iff check_2510e7210ace_12 e
example : tests check_2510e7210ace_12 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
