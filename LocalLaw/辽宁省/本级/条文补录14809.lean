import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第九条（节选）　乡（镇）、街道卫生院和社区卫生服务中心设立康复室，配备专业人员负责残疾人康复工作，村卫生所应当创造条件，为残疾人康复提供基本服务。
主语或事项与履行记录
-/
def check_2bc7a145b9b5_9 : Rule :=
  ⟨"乡（镇）、街道卫生院和社区卫生服务中心设立康复室，配备专业人员负责残疾人康复工作，村卫生所", .subject, "应当创造条件，为残疾人康复提供基本服务"⟩
theorem rule_2bc7a145b9b5_9 (e : Evidence) :
    review check_2bc7a145b9b5_9 e = .supports ↔ e.scope check_2bc7a145b9b5_9.lead = .yes ∧
      e.subject check_2bc7a145b9b5_9.lead = .yes ∧ frameMatches check_2bc7a145b9b5_9 e = .yes ∧ e.excepted = .no ∧
      found check_2bc7a145b9b5_9 e true = true ∧ found check_2bc7a145b9b5_9 e false = false :=
  support_iff check_2bc7a145b9b5_9 e
example : tests check_2bc7a145b9b5_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十六条（节选）　租赁、抵押渔船，应当到渔港监督机构办理租赁或抵押登记。
主语或事项与履行记录
-/
def check_4b4d8eff6f11_16 : Rule :=
  ⟨"租赁、抵押渔船，", .subject, "应当到渔港监督机构办理租赁或抵押登记"⟩
theorem rule_4b4d8eff6f11_16 (e : Evidence) :
    review check_4b4d8eff6f11_16 e = .supports ↔ e.scope check_4b4d8eff6f11_16.lead = .yes ∧
      e.subject check_4b4d8eff6f11_16.lead = .yes ∧ frameMatches check_4b4d8eff6f11_16 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_16 e true = true ∧ found check_4b4d8eff6f11_16 e false = false :=
  support_iff check_4b4d8eff6f11_16 e
example : tests check_4b4d8eff6f11_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十一条（节选）　渔船航行、作业和锚泊，必须遵守《国际海上避碰规则》及我国有关海上交通安全的法律、法规和规章，保障渔船和人员的安全。
主语或事项与履行记录
-/
def check_4b4d8eff6f11_31 : Rule :=
  ⟨"渔船航行、作业和锚泊，", .subject, "必须遵守《国际海上避碰规则》及我国有关海上交通安全的法律、法规和规章，保障渔船和人员的安全"⟩
theorem rule_4b4d8eff6f11_31 (e : Evidence) :
    review check_4b4d8eff6f11_31 e = .supports ↔ e.scope check_4b4d8eff6f11_31.lead = .yes ∧
      e.subject check_4b4d8eff6f11_31.lead = .yes ∧ frameMatches check_4b4d8eff6f11_31 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_31 e true = true ∧ found check_4b4d8eff6f11_31 e false = false :=
  support_iff check_4b4d8eff6f11_31 e
example : tests check_4b4d8eff6f11_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十三条（节选）　在甲板上作业和在恶劣气候条件下航行必须穿着救生衣。
主语或事项与履行记录
-/
def check_4b4d8eff6f11_33 : Rule :=
  ⟨"在甲板上作业和在恶劣气候条件下航行", .subject, "必须穿着救生衣"⟩
theorem rule_4b4d8eff6f11_33 (e : Evidence) :
    review check_4b4d8eff6f11_33 e = .supports ↔ e.scope check_4b4d8eff6f11_33.lead = .yes ∧
      e.subject check_4b4d8eff6f11_33.lead = .yes ∧ frameMatches check_4b4d8eff6f11_33 e = .yes ∧ e.excepted = .no ∧
      found check_4b4d8eff6f11_33 e true = true ∧ found check_4b4d8eff6f11_33 e false = false :=
  support_iff check_4b4d8eff6f11_33 e
example : tests check_4b4d8eff6f11_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
