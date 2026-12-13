import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第八条（节选）　市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者、消费者的合法权益，维护国家利益和社会公共利益。
主语或事项与履行记录
-/
def check_ec73b1adfc24_8 : Rule :=
  ⟨"市场主体", .subject, "应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者、消费者的合法权益，维护国家利益和社会公共利益"⟩
theorem rule_ec73b1adfc24_8 (e : Evidence) :
    review check_ec73b1adfc24_8 e = .supports ↔ e.scope check_ec73b1adfc24_8.lead = .yes ∧
      e.subject check_ec73b1adfc24_8.lead = .yes ∧ frameMatches check_ec73b1adfc24_8 e = .yes ∧ e.excepted = .no ∧
      found check_ec73b1adfc24_8 e true = true ∧ found check_ec73b1adfc24_8 e false = false :=
  support_iff check_ec73b1adfc24_8 e
example : tests check_ec73b1adfc24_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十条（节选）　城市公园和广场的规划、建设，应当注重结合红色文化、非遗文化、少数民族文化等本地人文历史特点，突出本地化特征，满足公众多样化文化生活需求。
主语或事项与履行记录
-/
def check_04dc8b47d38f_10 : Rule :=
  ⟨"城市公园和广场的规划、建设，", .subject, "应当注重结合红色文化、非遗文化、少数民族文化等本地人文历史特点，突出本地化特征，满足公众多样化文化生活需求"⟩
theorem rule_04dc8b47d38f_10 (e : Evidence) :
    review check_04dc8b47d38f_10 e = .supports ↔ e.scope check_04dc8b47d38f_10.lead = .yes ∧
      e.subject check_04dc8b47d38f_10.lead = .yes ∧ frameMatches check_04dc8b47d38f_10 e = .yes ∧ e.excepted = .no ∧
      found check_04dc8b47d38f_10 e true = true ∧ found check_04dc8b47d38f_10 e false = false :=
  support_iff check_04dc8b47d38f_10 e
example : tests check_04dc8b47d38f_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文节选
第三十条（节选）　使用大音量音响、抽打陀螺、甩响鞭等方式进行娱乐、集会、健身等活动应当在指定区域进行，具体区域由县（区）、乡镇人民政府指定。
主语或事项与履行记录
-/
def check_4000e221409e_30 : Rule :=
  ⟨"使用大音量音响、抽打陀螺、甩响鞭等方式进行娱乐、集会、健身等活动", .subject, "应当在指定区域进行，具体区域由县（区）、乡镇人民政府指定"⟩
theorem rule_4000e221409e_30 (e : Evidence) :
    review check_4000e221409e_30 e = .supports ↔ e.scope check_4000e221409e_30.lead = .yes ∧
      e.subject check_4000e221409e_30.lead = .yes ∧ frameMatches check_4000e221409e_30 e = .yes ∧ e.excepted = .no ∧
      found check_4000e221409e_30 e true = true ∧ found check_4000e221409e_30 e false = false :=
  support_iff check_4000e221409e_30 e
example : tests check_4000e221409e_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
