import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第二十四条（节选）　自然资源和规划、住房城乡建设、公安、交通运输等有关部门，应当在中小学校、幼儿园门前规划接送中小学生、学龄前儿童的空间，设置相应的安全设施以及规范的警告、限速、禁鸣、慢行、让行等交通标志、标线，确保中小学生和学龄前儿童安全通行。
明确要求的主语或事项与履行记录
-/
def check_ac034c418a84_24 : Rule :=
  ⟨"自然资源和规划、住房城乡建设、公安、交通运输等有关部门，", .subject, "应当在中小学校、幼儿园门前规划接送中小学生、学龄前儿童的空间，设置相应的安全设施以及规范的警告、限速、禁鸣、慢行、让行等交通标志、标线，确保中小学生和学龄前儿童安全通行"⟩
theorem rule_ac034c418a84_24 (e : Evidence) :
    review check_ac034c418a84_24 e = .supports ↔ e.scope check_ac034c418a84_24.lead = .yes ∧
      e.subject check_ac034c418a84_24.lead = .yes ∧ frameMatches check_ac034c418a84_24 e = .yes ∧ e.excepted = .no ∧
      found check_ac034c418a84_24 e true = true ∧ found check_ac034c418a84_24 e false = false :=
  support_iff check_ac034c418a84_24 e
example : tests check_ac034c418a84_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《焦作市农村公路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455
原文节选
第十八条（节选）　因交通肇事或者其他原因过失损毁农村公路交通安全设施，应当按照原物重置价赔偿损失。
明确要求的主语或事项与履行记录
-/
def check_80e786fd73f1_18 : Rule :=
  ⟨"因交通肇事或者其他原因过失损毁农村公路交通安全设施，", .subject, "应当按照原物重置价赔偿损失"⟩
theorem rule_80e786fd73f1_18 (e : Evidence) :
    review check_80e786fd73f1_18 e = .supports ↔ e.scope check_80e786fd73f1_18.lead = .yes ∧
      e.subject check_80e786fd73f1_18.lead = .yes ∧ frameMatches check_80e786fd73f1_18 e = .yes ∧ e.excepted = .no ∧
      found check_80e786fd73f1_18 e true = true ∧ found check_80e786fd73f1_18 e false = false :=
  support_iff check_80e786fd73f1_18 e
example : tests check_80e786fd73f1_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
