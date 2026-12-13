import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第三条（节选）　人大常委会讨论、决定重大事项，应当坚持党的领导、人民当家作主、依法治国有机统一，坚持围绕中心、服务大局，坚持民主集中制、集体行使职权，坚持科学决策、民主决策、依法决策，促进经济社会发展和民主法治建设。
主语或事项与履行记录
-/
def check_0944aa481ec4_3 : Rule :=
  ⟨"人大常委会讨论、决定重大事项，", .subject, "应当坚持党的领导、人民当家作主、依法治国有机统一，坚持围绕中心、服务大局，坚持民主集中制、集体行使职权，坚持科学决策、民主决策、依法决策，促进经济社会发展和民主法治建设"⟩
theorem rule_0944aa481ec4_3 (e : Evidence) :
    review check_0944aa481ec4_3 e = .supports ↔ e.scope check_0944aa481ec4_3.lead = .yes ∧
      e.subject check_0944aa481ec4_3.lead = .yes ∧ frameMatches check_0944aa481ec4_3 e = .yes ∧ e.excepted = .no ∧
      found check_0944aa481ec4_3 e true = true ∧ found check_0944aa481ec4_3 e false = false :=
  support_iff check_0944aa481ec4_3 e
example : tests check_0944aa481ec4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十一条（节选）　人大常委会主任会议、人民政府、人民法院、人民检察院和专门委员会提出的重大事项议案、报告，应当分别经人大常委会主任会议、政府常务会议、审判委员会会议、检察委员会会议、专门委员会会议通过。
主语或事项与履行记录
-/
def check_0944aa481ec4_11 : Rule :=
  ⟨"人大常委会主任会议、人民政府、人民法院、人民检察院和专门委员会提出的重大事项议案、报告，", .subject, "应当分别经人大常委会主任会议、政府常务会议、审判委员会会议、检察委员会会议、专门委员会会议通过"⟩
theorem rule_0944aa481ec4_11 (e : Evidence) :
    review check_0944aa481ec4_11 e = .supports ↔ e.scope check_0944aa481ec4_11.lead = .yes ∧
      e.subject check_0944aa481ec4_11.lead = .yes ∧ frameMatches check_0944aa481ec4_11 e = .yes ∧ e.excepted = .no ∧
      found check_0944aa481ec4_11 e true = true ∧ found check_0944aa481ec4_11 e false = false :=
  support_iff check_0944aa481ec4_11 e
example : tests check_0944aa481ec4_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十三条（节选）　人民政府、人民法院、人民检察院有关重大事项的议案、报告，应当提前送交有关专门委员会、人大常委会工作机构征求意见。
主语或事项与履行记录
-/
def check_0944aa481ec4_13 : Rule :=
  ⟨"人民政府、人民法院、人民检察院有关重大事项的议案、报告，", .subject, "应当提前送交有关专门委员会、人大常委会工作机构征求意见"⟩
theorem rule_0944aa481ec4_13 (e : Evidence) :
    review check_0944aa481ec4_13 e = .supports ↔ e.scope check_0944aa481ec4_13.lead = .yes ∧
      e.subject check_0944aa481ec4_13.lead = .yes ∧ frameMatches check_0944aa481ec4_13 e = .yes ∧ e.excepted = .no ∧
      found check_0944aa481ec4_13 e true = true ∧ found check_0944aa481ec4_13 e false = false :=
  support_iff check_0944aa481ec4_13 e
example : tests check_0944aa481ec4_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十四条（节选）　驾驶人应当将超载的乘车人转运、将超载的货物卸载，费用由超载机动车的驾驶人或者所有人承担。
主语或事项与履行记录
-/
def check_c95c89e21102_74 : Rule :=
  ⟨"驾驶人", .subject, "应当将超载的乘车人转运、将超载的货物卸载，费用由超载机动车的驾驶人或者所有人承担"⟩
theorem rule_c95c89e21102_74 (e : Evidence) :
    review check_c95c89e21102_74 e = .supports ↔ e.scope check_c95c89e21102_74.lead = .yes ∧
      e.subject check_c95c89e21102_74.lead = .yes ∧ frameMatches check_c95c89e21102_74 e = .yes ∧ e.excepted = .no ∧
      found check_c95c89e21102_74 e true = true ∧ found check_c95c89e21102_74 e false = false :=
  support_iff check_c95c89e21102_74 e
example : tests check_c95c89e21102_74 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
