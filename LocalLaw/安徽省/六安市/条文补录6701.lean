import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_f5a665315370_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_f5a665315370_3 (e : Evidence) :
    review check_f5a665315370_3 e = .matched ↔ backed check_f5a665315370_3 e :=
  matched_iff check_f5a665315370_3 e
example : tests check_f5a665315370_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第十一条（节选）　新建和改建、扩建项目应当落实国家、省、市海绵城市建设技术标准和规范要求，
同一记录办理事项核对
-/
def check_f5a665315370_11 : Rule :=
  ⟨"新建和改建、扩建项目应当", false, .actImplement, "国家、省、市海绵城市建设技术标准和规范要求"⟩
theorem rule_f5a665315370_11 (e : Evidence) :
    review check_f5a665315370_11 e = .matched ↔ backed check_f5a665315370_11 e :=
  matched_iff check_f5a665315370_11 e
example : tests check_f5a665315370_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十六条（节选）　生活垃圾分类监督管理部门应当组织对生活垃圾进行分类收集、运输和处理，
同一记录办理事项核对
-/
def check_fd6373e643ed_16 : Rule :=
  ⟨"生活垃圾分类监督管理部门应当", false, .actOrganize, "对生活垃圾进行分类收集、运输和处理"⟩
theorem rule_fd6373e643ed_16 (e : Evidence) :
    review check_fd6373e643ed_16 e = .matched ↔ backed check_fd6373e643ed_16 e :=
  matched_iff check_fd6373e643ed_16 e
example : tests check_fd6373e643ed_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十二条（节选）　经当事人同意，也可以邀请相关组织和人员参与，
同一记录可选事项核对
-/
def check_9f4c4a6d8c16_12 : Rule :=
  ⟨"经当事人同意，也可以", true, .actInvite, "相关组织和人员参与"⟩
theorem rule_9f4c4a6d8c16_12 (e : Evidence) :
    review check_9f4c4a6d8c16_12 e = .matched ↔ backed check_9f4c4a6d8c16_12 e :=
  matched_iff check_9f4c4a6d8c16_12 e
example : tests check_9f4c4a6d8c16_12 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
