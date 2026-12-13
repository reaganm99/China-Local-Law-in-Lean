import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第七条（节选）　开发、利用、节约、保护水资源和防治水害，应当按照流域、区域统一制定规划。
主语或事项与履行记录
-/
def check_d947b7882b46_7 : Rule :=
  ⟨"开发、利用、节约、保护水资源和防治水害，", .subject, "应当按照流域、区域统一制定规划"⟩
theorem rule_d947b7882b46_7 (e : Evidence) :
    review check_d947b7882b46_7 e = .supports ↔ e.scope check_d947b7882b46_7.lead = .yes ∧
      e.subject check_d947b7882b46_7.lead = .yes ∧ frameMatches check_d947b7882b46_7 e = .yes ∧ e.excepted = .no ∧
      found check_d947b7882b46_7 e true = true ∧ found check_d947b7882b46_7 e false = false :=
  support_iff check_d947b7882b46_7 e
example : tests check_d947b7882b46_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十一条（节选）　城市建设和工农业生产布局以及重大建设项目布局，应当与当地水资源条件和防洪要求相适应，并进行科学论证。
主语或事项与履行记录
-/
def check_d947b7882b46_11 : Rule :=
  ⟨"城市建设和工农业生产布局以及重大建设项目布局，", .subject, "应当与当地水资源条件和防洪要求相适应，并进行科学论证"⟩
theorem rule_d947b7882b46_11 (e : Evidence) :
    review check_d947b7882b46_11 e = .supports ↔ e.scope check_d947b7882b46_11.lead = .yes ∧
      e.subject check_d947b7882b46_11.lead = .yes ∧ frameMatches check_d947b7882b46_11 e = .yes ∧ e.excepted = .no ∧
      found check_d947b7882b46_11 e true = true ∧ found check_d947b7882b46_11 e false = false :=
  support_iff check_d947b7882b46_11 e
example : tests check_d947b7882b46_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十四条（节选）　开发利用河道管理范围内的水域和土地，应当服从河道及水工程管理和保护的规定。
主语或事项与履行记录
-/
def check_d947b7882b46_24 : Rule :=
  ⟨"开发利用河道管理范围内的水域和土地，", .subject, "应当服从河道及水工程管理和保护的规定"⟩
theorem rule_d947b7882b46_24 (e : Evidence) :
    review check_d947b7882b46_24 e = .supports ↔ e.scope check_d947b7882b46_24.lead = .yes ∧
      e.subject check_d947b7882b46_24.lead = .yes ∧ frameMatches check_d947b7882b46_24 e = .yes ∧ e.excepted = .no ∧
      found check_d947b7882b46_24 e true = true ∧ found check_d947b7882b46_24 e false = false :=
  support_iff check_d947b7882b46_24 e
example : tests check_d947b7882b46_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十五条（节选）　设置出租车临时停靠站（位），应当征求出租车管理部门的意见。
主语或事项与履行记录
-/
def check_aef7a980b8d3_25 : Rule :=
  ⟨"设置出租车临时停靠站（位），", .subject, "应当征求出租车管理部门的意见"⟩
theorem rule_aef7a980b8d3_25 (e : Evidence) :
    review check_aef7a980b8d3_25 e = .supports ↔ e.scope check_aef7a980b8d3_25.lead = .yes ∧
      e.subject check_aef7a980b8d3_25.lead = .yes ∧ frameMatches check_aef7a980b8d3_25 e = .yes ∧ e.excepted = .no ∧
      found check_aef7a980b8d3_25 e true = true ∧ found check_aef7a980b8d3_25 e false = false :=
  support_iff check_aef7a980b8d3_25 e
example : tests check_aef7a980b8d3_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
