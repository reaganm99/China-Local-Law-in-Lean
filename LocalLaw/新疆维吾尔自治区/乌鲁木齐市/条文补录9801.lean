import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第十二条（节选）　公共场所的管理工作人员应遵纪守法、秉公执法，对工作消极懈怠的，由主管部门给予处理。
办理事项与权限核对
-/
def check_cb2b2b2597cb_12 : Rule :=
  ⟨"公共场所的管理工作人员应遵纪守法、秉公执法，对工作消极懈怠的，", "主管部门", none, "给予处理", false⟩
theorem rule_cb2b2b2597cb_12 (e : Evidence) :
    review check_cb2b2b2597cb_12 e = seen check_cb2b2b2597cb_12 ↔
    e.scope check_cb2b2b2597cb_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cb2b2b2597cb_12.principal = .yes ∧ e.competent check_cb2b2b2597cb_12.principal check_cb2b2b2597cb_12.act = .yes ∧
    partnerStatus check_cb2b2b2597cb_12 e = .yes ∧ e.recorded check_cb2b2b2597cb_12.act = .yes :=
  seen_iff check_cb2b2b2597cb_12 e
example : tests check_cb2b2b2597cb_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十六条（节选）　市区街巷生活垃圾容器由市容环境卫生行政管理部门统一设置、管理。
办理事项与权限核对
-/
def check_c566d4a0ec6d_36 : Rule :=
  ⟨"市区街巷生活垃圾容器", "市容环境卫生行政管理部门", none, "统一设置、管理", false⟩
theorem rule_c566d4a0ec6d_36 (e : Evidence) :
    review check_c566d4a0ec6d_36 e = seen check_c566d4a0ec6d_36 ↔
    e.scope check_c566d4a0ec6d_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c566d4a0ec6d_36.principal = .yes ∧ e.competent check_c566d4a0ec6d_36.principal check_c566d4a0ec6d_36.act = .yes ∧
    partnerStatus check_c566d4a0ec6d_36 e = .yes ∧ e.recorded check_c566d4a0ec6d_36.act = .yes :=
  seen_iff check_c566d4a0ec6d_36 e
example : tests check_c566d4a0ec6d_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十七条（节选）　人行道、公共广场的果皮箱，由市容环境卫生行政管理部门统一设置、管理。
办理事项与权限核对
-/
def check_c566d4a0ec6d_37 : Rule :=
  ⟨"人行道、公共广场的果皮箱，", "市容环境卫生行政管理部门", none, "统一设置、管理", false⟩
theorem rule_c566d4a0ec6d_37 (e : Evidence) :
    review check_c566d4a0ec6d_37 e = seen check_c566d4a0ec6d_37 ↔
    e.scope check_c566d4a0ec6d_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c566d4a0ec6d_37.principal = .yes ∧ e.competent check_c566d4a0ec6d_37.principal check_c566d4a0ec6d_37.act = .yes ∧
    partnerStatus check_c566d4a0ec6d_37 e = .yes ∧ e.recorded check_c566d4a0ec6d_37.act = .yes :=
  seen_iff check_c566d4a0ec6d_37 e
example : tests check_c566d4a0ec6d_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十二条（节选）　行政检查登记簿由人民政府法制机构统一印制并免费发送企业。
办理事项与权限核对
-/
def check_55bb1cc815a9_32 : Rule :=
  ⟨"行政检查登记簿", "人民政府法制机构", none, "统一印制并免费发送企业", false⟩
theorem rule_55bb1cc815a9_32 (e : Evidence) :
    review check_55bb1cc815a9_32 e = seen check_55bb1cc815a9_32 ↔
    e.scope check_55bb1cc815a9_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_55bb1cc815a9_32.principal = .yes ∧ e.competent check_55bb1cc815a9_32.principal check_55bb1cc815a9_32.act = .yes ∧
    partnerStatus check_55bb1cc815a9_32 e = .yes ∧ e.recorded check_55bb1cc815a9_32.act = .yes :=
  seen_iff check_55bb1cc815a9_32 e
example : tests check_55bb1cc815a9_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
