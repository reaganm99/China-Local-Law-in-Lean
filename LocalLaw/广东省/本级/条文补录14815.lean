import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十五条（节选）　商事主体依法需要备案的，应当如实填写备案信息，按照规定向登记机关提交备案材料。
前件与履行记录
-/
def check_9722add26f57_25 : Rule :=
  ⟨"商事主体依法需要备案的，", .condition, "应当如实填写备案信息，按照规定向登记机关提交备案材料"⟩
theorem rule_9722add26f57_25 (e : Evidence) :
    review check_9722add26f57_25 e = .supports ↔ e.scope check_9722add26f57_25.lead = .yes ∧
      e.subject check_9722add26f57_25.lead = .yes ∧ frameMatches check_9722add26f57_25 e = .yes ∧ e.excepted = .no ∧
      found check_9722add26f57_25 e true = true ∧ found check_9722add26f57_25 e false = false :=
  support_iff check_9722add26f57_25 e
example : tests check_9722add26f57_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十五条（节选）　登记机关认为申请材料齐全，应当予以受理，出具受理通知书。
主语或事项与履行记录
-/
def check_9722add26f57_45 : Rule :=
  ⟨"登记机关认为申请材料齐全，", .subject, "应当予以受理，出具受理通知书"⟩
theorem rule_9722add26f57_45 (e : Evidence) :
    review check_9722add26f57_45 e = .supports ↔ e.scope check_9722add26f57_45.lead = .yes ∧
      e.subject check_9722add26f57_45.lead = .yes ∧ frameMatches check_9722add26f57_45 e = .yes ∧ e.excepted = .no ∧
      found check_9722add26f57_45 e true = true ∧ found check_9722add26f57_45 e false = false :=
  support_iff check_9722add26f57_45 e
example : tests check_9722add26f57_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三十条（节选）　专项查处假冒伪劣食品，应当加强对分散在社区、城乡结合部、村镇、中小学周边的各类食品批发市场、集贸市场、食品生产加工小作坊、食品摊贩、食品店、餐馆的监督检查。
主语或事项与履行记录
-/
def check_cc1bc7fc310f_30 : Rule :=
  ⟨"专项查处假冒伪劣食品，", .subject, "应当加强对分散在社区、城乡结合部、村镇、中小学周边的各类食品批发市场、集贸市场、食品生产加工小作坊、食品摊贩、食品店、餐馆的监督检查"⟩
theorem rule_cc1bc7fc310f_30 (e : Evidence) :
    review check_cc1bc7fc310f_30 e = .supports ↔ e.scope check_cc1bc7fc310f_30.lead = .yes ∧
      e.subject check_cc1bc7fc310f_30.lead = .yes ∧ frameMatches check_cc1bc7fc310f_30 e = .yes ∧ e.excepted = .no ∧
      found check_cc1bc7fc310f_30 e true = true ∧ found check_cc1bc7fc310f_30 e false = false :=
  support_iff check_cc1bc7fc310f_30 e
example : tests check_cc1bc7fc310f_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第十七条（节选）　被确认为见义勇为人员的相关事迹，应当向社会公开。
主语或事项与履行记录
-/
def check_7bee37c14c0c_17 : Rule :=
  ⟨"被确认为见义勇为人员的相关事迹，", .subject, "应当向社会公开"⟩
theorem rule_7bee37c14c0c_17 (e : Evidence) :
    review check_7bee37c14c0c_17 e = .supports ↔ e.scope check_7bee37c14c0c_17.lead = .yes ∧
      e.subject check_7bee37c14c0c_17.lead = .yes ∧ frameMatches check_7bee37c14c0c_17 e = .yes ∧ e.excepted = .no ∧
      found check_7bee37c14c0c_17 e true = true ∧ found check_7bee37c14c0c_17 e false = false :=
  support_iff check_7bee37c14c0c_17 e
example : tests check_7bee37c14c0c_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第二十一条（节选）　新建、扩建、改建建设工程，应当达到抗震设防要求。
主语或事项与履行记录
-/
def check_eb38f7e91d65_21 : Rule :=
  ⟨"新建、扩建、改建建设工程，", .subject, "应当达到抗震设防要求"⟩
theorem rule_eb38f7e91d65_21 (e : Evidence) :
    review check_eb38f7e91d65_21 e = .supports ↔ e.scope check_eb38f7e91d65_21.lead = .yes ∧
      e.subject check_eb38f7e91d65_21.lead = .yes ∧ frameMatches check_eb38f7e91d65_21 e = .yes ∧ e.excepted = .no ∧
      found check_eb38f7e91d65_21 e true = true ∧ found check_eb38f7e91d65_21 e false = false :=
  support_iff check_eb38f7e91d65_21 e
example : tests check_eb38f7e91d65_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
