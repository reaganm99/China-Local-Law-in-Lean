import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十六条（节选）　因施工作业需要向城镇排水设施排放污水的，建设单位应当申请领取排水许可证，
同一记录办理事项核对
-/
def check_81ad4ce469b3_26 : Rule :=
  ⟨"因施工作业需要向城镇排水设施排放污水的，建设单位应当", false, .actApplyFor, "领取排水许可证"⟩
theorem rule_81ad4ce469b3_26 (e : Evidence) :
    review check_81ad4ce469b3_26 e = .matched ↔ backed check_81ad4ce469b3_26 e :=
  matched_iff check_81ad4ce469b3_26 e
example : tests check_81ad4ce469b3_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十三条（节选）　街道办事处、乡镇人民政府应当组织巡查，
同一记录办理事项核对
-/
def check_87aa5a181f3a_23 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当", false, .actOrganize, "巡查"⟩
theorem rule_87aa5a181f3a_23 (e : Evidence) :
    review check_87aa5a181f3a_23 e = .matched ↔ backed check_87aa5a181f3a_23 e :=
  matched_iff check_87aa5a181f3a_23 e
example : tests check_87aa5a181f3a_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_1dc2b558c1ff_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_1dc2b558c1ff_3 (e : Evidence) :
    review check_1dc2b558c1ff_3 e = .matched ↔ backed check_1dc2b558c1ff_3 e :=
  matched_iff check_1dc2b558c1ff_3 e
example : tests check_1dc2b558c1ff_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十一条（节选）　采矿权人或者历史遗留废弃矿山生态修复项目承担单位应当建立管护制度，
同一记录办理事项核对
-/
def check_8b5312fe23c7_21 : Rule :=
  ⟨"采矿权人或者历史遗留废弃矿山生态修复项目承担单位应当", false, .actBuild, "管护制度"⟩
theorem rule_8b5312fe23c7_21 (e : Evidence) :
    review check_8b5312fe23c7_21 e = .matched ↔ backed check_8b5312fe23c7_21 e :=
  matched_iff check_8b5312fe23c7_21 e
example : tests check_8b5312fe23c7_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
