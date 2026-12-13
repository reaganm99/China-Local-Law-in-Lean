import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第九条（节选）　生产、经营、储存有毒、有害、易燃、易爆或者其他危险品以及设置高压设施设备的，应当按照国家或者本省、市规定与学校保持安全距离并符合安全规范。
明确要求的前件与履行记录
-/
def check_7833e3d77cd0_9 : Rule :=
  ⟨"生产、经营、储存有毒、有害、易燃、易爆或者其他危险品以及设置高压设施设备的，", .condition, "应当按照国家或者本省、市规定与学校保持安全距离并符合安全规范"⟩
theorem rule_7833e3d77cd0_9 (e : Evidence) :
    review check_7833e3d77cd0_9 e = .supports ↔ e.scope check_7833e3d77cd0_9.lead = .yes ∧
      e.subject check_7833e3d77cd0_9.lead = .yes ∧ frameMatches check_7833e3d77cd0_9 e = .yes ∧ e.excepted = .no ∧
      found check_7833e3d77cd0_9 e true = true ∧ found check_7833e3d77cd0_9 e false = false :=
  support_iff check_7833e3d77cd0_9 e
example : tests check_7833e3d77cd0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十九条（节选）　公安机关交通管理部门办理机动车注册登记和转入登记，核发安全技术检验合格标志，应当遵守本条例规定，并配合生态环境主管部门依法开展机动车排气污染防治工作。
明确要求的主语或事项与履行记录
-/
def check_3e1c0df76e8c_29 : Rule :=
  ⟨"公安机关交通管理部门办理机动车注册登记和转入登记，核发安全技术检验合格标志，", .subject, "应当遵守本条例规定，并配合生态环境主管部门依法开展机动车排气污染防治工作"⟩
theorem rule_3e1c0df76e8c_29 (e : Evidence) :
    review check_3e1c0df76e8c_29 e = .supports ↔ e.scope check_3e1c0df76e8c_29.lead = .yes ∧
      e.subject check_3e1c0df76e8c_29.lead = .yes ∧ frameMatches check_3e1c0df76e8c_29 e = .yes ∧ e.excepted = .no ∧
      found check_3e1c0df76e8c_29 e true = true ∧ found check_3e1c0df76e8c_29 e false = false :=
  support_iff check_3e1c0df76e8c_29 e
example : tests check_3e1c0df76e8c_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第五条（节选）　市、区人民政府（含开发区、风景区管委会，下同）应当将禁毒工作纳入国民经济和社会发展规划，纳入精神文明建设、平安城市建设和社会治安综合治理考核内容，将禁毒经费列入本级财政预算。
明确要求的主语或事项与履行记录
-/
def check_88dc54c14d2b_5 : Rule :=
  ⟨"市、区人民政府（含开发区、风景区管委会，下同）", .subject, "应当将禁毒工作纳入国民经济和社会发展规划，纳入精神文明建设、平安城市建设和社会治安综合治理考核内容，将禁毒经费列入本级财政预算"⟩
theorem rule_88dc54c14d2b_5 (e : Evidence) :
    review check_88dc54c14d2b_5 e = .supports ↔ e.scope check_88dc54c14d2b_5.lead = .yes ∧
      e.subject check_88dc54c14d2b_5.lead = .yes ∧ frameMatches check_88dc54c14d2b_5 e = .yes ∧ e.excepted = .no ∧
      found check_88dc54c14d2b_5 e true = true ∧ found check_88dc54c14d2b_5 e false = false :=
  support_iff check_88dc54c14d2b_5 e
example : tests check_88dc54c14d2b_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第五条（节选）　院前医疗急救工作应当遵循统一指挥调度，就近、就急、合理施救的原则。
明确要求的主语或事项与履行记录
-/
def check_be3d90d59304_5 : Rule :=
  ⟨"院前医疗急救工作", .subject, "应当遵循统一指挥调度，就近、就急、合理施救的原则"⟩
theorem rule_be3d90d59304_5 (e : Evidence) :
    review check_be3d90d59304_5 e = .supports ↔ e.scope check_be3d90d59304_5.lead = .yes ∧
      e.subject check_be3d90d59304_5.lead = .yes ∧ frameMatches check_be3d90d59304_5 e = .yes ∧ e.excepted = .no ∧
      found check_be3d90d59304_5 e true = true ∧ found check_be3d90d59304_5 e false = false :=
  support_iff check_be3d90d59304_5 e
example : tests check_be3d90d59304_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十六条（节选）　急救医生、护士应当具备相应资质，并通过市卫生主管部门岗前培训考核。
明确要求的主语或事项与履行记录
-/
def check_be3d90d59304_16 : Rule :=
  ⟨"急救医生、护士", .subject, "应当具备相应资质，并通过市卫生主管部门岗前培训考核"⟩
theorem rule_be3d90d59304_16 (e : Evidence) :
    review check_be3d90d59304_16 e = .supports ↔ e.scope check_be3d90d59304_16.lead = .yes ∧
      e.subject check_be3d90d59304_16.lead = .yes ∧ frameMatches check_be3d90d59304_16 e = .yes ∧ e.excepted = .no ∧
      found check_be3d90d59304_16 e true = true ∧ found check_be3d90d59304_16 e false = false :=
  support_iff check_be3d90d59304_16 e
example : tests check_be3d90d59304_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
