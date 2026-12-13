import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第八条（节选）　经批准的盘州市坡上草原风景名胜区规划是乌蒙大草原景区保护、建设、利用和管理的依据，应当严格执行。
主语或事项与履行记录
-/
def check_68ce973a0821_8 : Rule :=
  ⟨"经批准的盘州市坡上草原风景名胜区规划是乌蒙大草原景区保护、建设、利用和管理的依据，", .subject, "应当严格执行"⟩
theorem rule_68ce973a0821_8 (e : Evidence) :
    review check_68ce973a0821_8 e = .supports ↔ e.scope check_68ce973a0821_8.lead = .yes ∧
      e.subject check_68ce973a0821_8.lead = .yes ∧ frameMatches check_68ce973a0821_8 e = .yes ∧ e.excepted = .no ∧
      found check_68ce973a0821_8 e true = true ∧ found check_68ce973a0821_8 e false = false :=
  support_iff check_68ce973a0821_8 e
example : tests check_68ce973a0821_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十一条（节选）　法规起草应当从全局利益出发，就调整范围、涉及的主要矛盾和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接等问题进行调查研究和论证，广泛征求人大代表、相关部门、基层单位、群体代表和有关专家的意见，防止部门利益倾向。
主语或事项与履行记录
-/
def check_d653614b330a_11 : Rule :=
  ⟨"法规起草", .subject, "应当从全局利益出发，就调整范围、涉及的主要矛盾和解决办法、需要建立的制度和采取的措施、权利义务关系、同有关法律法规的衔接等问题进行调查研究和论证，广泛征求人大代表、相关部门、基层单位、群体代表和有关专家的意见，防止部门利益倾向"⟩
theorem rule_d653614b330a_11 (e : Evidence) :
    review check_d653614b330a_11 e = .supports ↔ e.scope check_d653614b330a_11.lead = .yes ∧
      e.subject check_d653614b330a_11.lead = .yes ∧ frameMatches check_d653614b330a_11 e = .yes ∧ e.excepted = .no ∧
      found check_d653614b330a_11 e true = true ∧ found check_d653614b330a_11 e false = false :=
  support_iff check_d653614b330a_11 e
set_option maxRecDepth 4096 in
example : tests check_d653614b330a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规和作出的法规解释，应当报省人民代表大会常务委员会批准。
主语或事项与履行记录
-/
def check_d653614b330a_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规和作出的法规解释，", .subject, "应当报省人民代表大会常务委员会批准"⟩
theorem rule_d653614b330a_47 (e : Evidence) :
    review check_d653614b330a_47 e = .supports ↔ e.scope check_d653614b330a_47.lead = .yes ∧
      e.subject check_d653614b330a_47.lead = .yes ∧ frameMatches check_d653614b330a_47 e = .yes ∧ e.excepted = .no ∧
      found check_d653614b330a_47 e true = true ∧ found check_d653614b330a_47 e false = false :=
  support_iff check_d653614b330a_47 e
example : tests check_d653614b330a_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第五条（节选）　管廊覆盖区域内，各类管线应当进入管廊，避免架空敷设或者重复开挖道路。
主语或事项与履行记录
-/
def check_370a73ff2613_5 : Rule :=
  ⟨"管廊覆盖区域内，各类管线", .subject, "应当进入管廊，避免架空敷设或者重复开挖道路"⟩
theorem rule_370a73ff2613_5 (e : Evidence) :
    review check_370a73ff2613_5 e = .supports ↔ e.scope check_370a73ff2613_5.lead = .yes ∧
      e.subject check_370a73ff2613_5.lead = .yes ∧ frameMatches check_370a73ff2613_5 e = .yes ∧ e.excepted = .no ∧
      found check_370a73ff2613_5 e true = true ∧ found check_370a73ff2613_5 e false = false :=
  support_iff check_370a73ff2613_5 e
example : tests check_370a73ff2613_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第三条（节选）　生活垃圾分类管理，应当坚持绿色发展、政府推动，全民参与、示范引领，持续推进、制度保障的原则。
主语或事项与履行记录
-/
def check_df16c6745c49_3 : Rule :=
  ⟨"生活垃圾分类管理，", .subject, "应当坚持绿色发展、政府推动，全民参与、示范引领，持续推进、制度保障的原则"⟩
theorem rule_df16c6745c49_3 (e : Evidence) :
    review check_df16c6745c49_3 e = .supports ↔ e.scope check_df16c6745c49_3.lead = .yes ∧
      e.subject check_df16c6745c49_3.lead = .yes ∧ frameMatches check_df16c6745c49_3 e = .yes ∧ e.excepted = .no ∧
      found check_df16c6745c49_3 e true = true ∧ found check_df16c6745c49_3 e false = false :=
  support_iff check_df16c6745c49_3 e
example : tests check_df16c6745c49_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十三条（节选）　新建、改建或者扩大排污口，应当经相关行政主管部门审批同意。
主语或事项与履行记录
-/
def check_39885dfe01e3_13 : Rule :=
  ⟨"新建、改建或者扩大排污口，", .subject, "应当经相关行政主管部门审批同意"⟩
theorem rule_39885dfe01e3_13 (e : Evidence) :
    review check_39885dfe01e3_13 e = .supports ↔ e.scope check_39885dfe01e3_13.lead = .yes ∧
      e.subject check_39885dfe01e3_13.lead = .yes ∧ frameMatches check_39885dfe01e3_13 e = .yes ∧ e.excepted = .no ∧
      found check_39885dfe01e3_13 e true = true ∧ found check_39885dfe01e3_13 e false = false :=
  support_iff check_39885dfe01e3_13 e
example : tests check_39885dfe01e3_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
