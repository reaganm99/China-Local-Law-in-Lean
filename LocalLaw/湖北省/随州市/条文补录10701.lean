import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十五条（节选）　历史文化街区的保护，应当保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保持与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性。
主语或事项与履行记录
-/
def check_9c8f83b0b965_15 : Rule :=
  ⟨"历史文化街区的保护，", .subject, "应当保持和延续其传统格局、街巷肌理、空间尺度、历史风貌，保持与之相联系的建（构）筑物等物质形态和环境要素，维护历史文化遗产的真实性和完整性"⟩
theorem rule_9c8f83b0b965_15 (e : Evidence) :
    review check_9c8f83b0b965_15 e = .supports ↔ e.scope check_9c8f83b0b965_15.lead = .yes ∧
      e.subject check_9c8f83b0b965_15.lead = .yes ∧ frameMatches check_9c8f83b0b965_15 e = .yes ∧ e.excepted = .no ∧
      found check_9c8f83b0b965_15 e true = true ∧ found check_9c8f83b0b965_15 e false = false :=
  support_iff check_9c8f83b0b965_15 e
example : tests check_9c8f83b0b965_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第二十二条（节选）　县级以上人民政府及有关部门、精神文明建设指导委员会办事机构应当积极创新基层思想政治和精神文明建设的工作载体，通过道德讲堂、新时代文明实践中心（所、站）建设等方式，开展中华优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育，培育和引导公民养成文明行为习惯，树立科学精神，自觉远离封建迷信及其他低俗活动。
主语或事项与履行记录
-/
def check_33408a3b4faf_22 : Rule :=
  ⟨"县级以上人民政府及有关部门、精神文明建设指导委员会办事机构", .subject, "应当积极创新基层思想政治和精神文明建设的工作载体，通过道德讲堂、新时代文明实践中心（所、站）建设等方式，开展中华优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育，培育和引导公民养成文明行为习惯，树立科学精神，自觉远离封建迷信及其他低俗活动"⟩
theorem rule_33408a3b4faf_22 (e : Evidence) :
    review check_33408a3b4faf_22 e = .supports ↔ e.scope check_33408a3b4faf_22.lead = .yes ∧
      e.subject check_33408a3b4faf_22.lead = .yes ∧ frameMatches check_33408a3b4faf_22 e = .yes ∧ e.excepted = .no ∧
      found check_33408a3b4faf_22 e true = true ∧ found check_33408a3b4faf_22 e false = false :=
  support_iff check_33408a3b4faf_22 e
set_option maxRecDepth 4096 in
example : tests check_33408a3b4faf_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十七条（节选）　曾随文化遗址旅游开发，建设曾随文化遗址走廊，应当在遗址保护的基础上发掘和阐释其文化内涵与独特价值，突出特色，促进文化旅游融合发展。
主语或事项与履行记录
-/
def check_8fa10b9555eb_17 : Rule :=
  ⟨"曾随文化遗址旅游开发，建设曾随文化遗址走廊，", .subject, "应当在遗址保护的基础上发掘和阐释其文化内涵与独特价值，突出特色，促进文化旅游融合发展"⟩
theorem rule_8fa10b9555eb_17 (e : Evidence) :
    review check_8fa10b9555eb_17 e = .supports ↔ e.scope check_8fa10b9555eb_17.lead = .yes ∧
      e.subject check_8fa10b9555eb_17.lead = .yes ∧ frameMatches check_8fa10b9555eb_17 e = .yes ∧ e.excepted = .no ∧
      found check_8fa10b9555eb_17 e true = true ∧ found check_8fa10b9555eb_17 e false = false :=
  support_iff check_8fa10b9555eb_17 e
example : tests check_8fa10b9555eb_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
