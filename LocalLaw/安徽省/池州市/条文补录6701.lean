import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十八条（节选）　市和县、区人民政府应当健全优化营商环境的工作激励和绩效考核机制，
同一记录办理事项核对
-/
def check_61756dabb70e_28 : Rule :=
  ⟨"市和县、区人民政府应当", false, .actStrengthen, "优化营商环境的工作激励和绩效考核机制"⟩
theorem rule_61756dabb70e_28 (e : Evidence) :
    review check_61756dabb70e_28 e = .matched ↔ backed check_61756dabb70e_28 e :=
  matched_iff check_61756dabb70e_28 e
example : tests check_61756dabb70e_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第二十二条（节选）　对业主反映强烈的事项，应当开展专项审计，
同一记录办理事项核对
-/
def check_d5f2004d02a6_22 : Rule :=
  ⟨"对业主反映强烈的事项，应当", false, .actCarryOut, "专项审计"⟩
theorem rule_d5f2004d02a6_22 (e : Evidence) :
    review check_d5f2004d02a6_22 e = .matched ↔ backed check_d5f2004d02a6_22 e :=
  matched_iff check_d5f2004d02a6_22 e
example : tests check_d5f2004d02a6_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第三条（节选）　农村供水应当遵循政府主导、社会参与、因地制宜、节约集约、保障安全的原则，
同一记录办理事项核对
-/
def check_6ff258f3d1be_3 : Rule :=
  ⟨"农村供水应当", false, .actFollow, "政府主导、社会参与、因地制宜、节约集约、保障安全的原则"⟩
theorem rule_6ff258f3d1be_3 (e : Evidence) :
    review check_6ff258f3d1be_3 e = .matched ↔ backed check_6ff258f3d1be_3 e :=
  matched_iff check_6ff258f3d1be_3 e
example : tests check_6ff258f3d1be_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十条（节选）　市、县、区人民政府和九华山风景区管委会以及乡、镇人民政府应当设立古建筑专项保护经费并列入本级财政预算。
同一记录办理事项核对
-/
def check_d8df5b731ae0_10 : Rule :=
  ⟨"市、县、区人民政府和九华山风景区管委会以及乡、镇人民政府应当", false, .actCreate, "古建筑专项保护经费并列入本级财政预算"⟩
theorem rule_d8df5b731ae0_10 (e : Evidence) :
    review check_d8df5b731ae0_10 e = .matched ↔ backed check_d8df5b731ae0_10 e :=
  matched_iff check_d8df5b731ae0_10 e
example : tests check_d8df5b731ae0_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十七条（节选）　因不可抗力导致古建筑灭失、损毁或者因法定事由确需调整、撤销的，县、区和九华山风景区文化旅游部门应当组织评估，
同一记录办理事项核对
-/
def check_d8df5b731ae0_17 : Rule :=
  ⟨"因不可抗力导致古建筑灭失、损毁或者因法定事由确需调整、撤销的，县、区和九华山风景区文化旅游部门应当", false, .actOrganize, "评估"⟩
theorem rule_d8df5b731ae0_17 (e : Evidence) :
    review check_d8df5b731ae0_17 e = .matched ↔ backed check_d8df5b731ae0_17 e :=
  matched_iff check_d8df5b731ae0_17 e
example : tests check_d8df5b731ae0_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十六条（节选）　国家机关、企事业单位、群团组织以及其他组织应当落实文明行为促进工作目标责任，
同一记录办理事项核对
-/
def check_13d2d2e04aa2_26 : Rule :=
  ⟨"国家机关、企事业单位、群团组织以及其他组织应当", false, .actImplement, "文明行为促进工作目标责任"⟩
theorem rule_13d2d2e04aa2_26 (e : Evidence) :
    review check_13d2d2e04aa2_26 e = .matched ↔ backed check_13d2d2e04aa2_26 e :=
  matched_iff check_13d2d2e04aa2_26 e
example : tests check_13d2d2e04aa2_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

end LocalLaw.Supplement
