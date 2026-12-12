import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十八条（节选）　风景名胜区管理机构根据规划和旅游开发实际，可以划定露营活动区域，
同一记录可选事项核对
-/
def check_68ce973a0821_18 : Rule :=
  ⟨"风景名胜区管理机构根据规划和旅游开发实际，可以", true, .actDemarcate, "露营活动区域"⟩
theorem rule_68ce973a0821_18 (e : Evidence) :
    review check_68ce973a0821_18 e = .matched ↔ backed check_68ce973a0821_18 e :=
  matched_iff check_68ce973a0821_18 e
example : tests check_68ce973a0821_18 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六十五条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_d653614b330a_65 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_d653614b330a_65 (e : Evidence) :
    review check_d653614b330a_65 e = .matched ↔ backed check_d653614b330a_65 e :=
  matched_iff check_d653614b330a_65 e
example : tests check_d653614b330a_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十四条（节选）　管廊建设应当落实各方质量安全主体责任，
同一记录办理事项核对
-/
def check_370a73ff2613_14 : Rule :=
  ⟨"管廊建设应当", false, .actImplement, "各方质量安全主体责任"⟩
theorem rule_370a73ff2613_14 (e : Evidence) :
    review check_370a73ff2613_14 e = .matched ↔ backed check_370a73ff2613_14 e :=
  matched_iff check_370a73ff2613_14 e
example : tests check_370a73ff2613_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处应当组织辖区内机关、企业事业单位、社会团体、住宅小区等建立生活垃圾分类引导员制度，
同一记录办理事项核对
-/
def check_df16c6745c49_14 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当", false, .actOrganize, "辖区内机关、企业事业单位、社会团体、住宅小区等建立生活垃圾分类引导员制度"⟩
theorem rule_df16c6745c49_14 (e : Evidence) :
    review check_df16c6745c49_14 e = .matched ↔ backed check_df16c6745c49_14 e :=
  matched_iff check_df16c6745c49_14 e
example : tests check_df16c6745c49_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十一条（节选）　水城河流域内县级人民政府应当划定禁止建设畜禽养殖场的范围，
同一记录办理事项核对
-/
def check_39885dfe01e3_21 : Rule :=
  ⟨"水城河流域内县级人民政府应当", false, .actDemarcate, "禁止建设畜禽养殖场的范围"⟩
theorem rule_39885dfe01e3_21 (e : Evidence) :
    review check_39885dfe01e3_21 e = .matched ↔ backed check_39885dfe01e3_21 e :=
  matched_iff check_39885dfe01e3_21 e
example : tests check_39885dfe01e3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十五条（节选）　新建或者改建、扩建项目应当建立雨水、污水分流排放系统。
同一记录办理事项核对
-/
def check_39885dfe01e3_25 : Rule :=
  ⟨"新建或者改建、扩建项目应当", false, .actBuild, "雨水、污水分流排放系统"⟩
theorem rule_39885dfe01e3_25 (e : Evidence) :
    review check_39885dfe01e3_25 e = .matched ↔ backed check_39885dfe01e3_25 e :=
  matched_iff check_39885dfe01e3_25 e
example : tests check_39885dfe01e3_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环，
同一记录办理事项核对
-/
def check_e478f5c14a75_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态优先、自然循环"⟩
theorem rule_e478f5c14a75_3 (e : Evidence) :
    review check_e478f5c14a75_3 e = .matched ↔ backed check_e478f5c14a75_3 e :=
  matched_iff check_e478f5c14a75_3 e
example : tests check_e478f5c14a75_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
