import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二十一条（节选）　执法检查中提出的有关修改、完善或者解释法律法规的建议，由市人大常委会法制工作机构会同其他有关工作机构研究处理。
会同办理事项与权限核对
-/
def check_a9f430f5395c_21 : Rule :=
  ⟨"执法检查中提出的有关修改、完善或者解释法律法规的建议，", "市人大常委会法制工作机构", some "其他有关工作机构", "研究处理", false⟩
theorem rule_a9f430f5395c_21 (e : Evidence) :
    review check_a9f430f5395c_21 e = seen check_a9f430f5395c_21 ↔
    e.scope check_a9f430f5395c_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a9f430f5395c_21.principal = .yes ∧ e.competent check_a9f430f5395c_21.principal check_a9f430f5395c_21.act = .yes ∧
    partnerStatus check_a9f430f5395c_21 e = .yes ∧ e.recorded check_a9f430f5395c_21.act = .yes :=
  seen_iff check_a9f430f5395c_21 e
example : tests check_a9f430f5395c_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第十九条（节选）　地名标志设置和管理所需经费，由地名标志设置单位、管理单位承担。
办理事项与权限核对
-/
def check_9d4a8e95732d_19 : Rule :=
  ⟨"地名标志设置和管理所需经费，", "地名标志设置单位、管理单位", none, "承担", false⟩
theorem rule_9d4a8e95732d_19 (e : Evidence) :
    review check_9d4a8e95732d_19 e = seen check_9d4a8e95732d_19 ↔
    e.scope check_9d4a8e95732d_19.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9d4a8e95732d_19.principal = .yes ∧ e.competent check_9d4a8e95732d_19.principal check_9d4a8e95732d_19.act = .yes ∧
    partnerStatus check_9d4a8e95732d_19 e = .yes ∧ e.recorded check_9d4a8e95732d_19.act = .yes :=
  seen_iff check_9d4a8e95732d_19 e
example : tests check_9d4a8e95732d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十三条（节选）　因他人施工、堆放、撞击或者使用不当等原因造成房屋险情的，由造成房屋险情的责任人承担治理责任。
办理事项与权限核对
-/
def check_63d14417e4a3_33 : Rule :=
  ⟨"因他人施工、堆放、撞击或者使用不当等原因造成房屋险情的，", "造成房屋险情的责任人", none, "承担治理责任", false⟩
theorem rule_63d14417e4a3_33 (e : Evidence) :
    review check_63d14417e4a3_33 e = seen check_63d14417e4a3_33 ↔
    e.scope check_63d14417e4a3_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_63d14417e4a3_33.principal = .yes ∧ e.competent check_63d14417e4a3_33.principal check_63d14417e4a3_33.act = .yes ∧
    partnerStatus check_63d14417e4a3_33 e = .yes ∧ e.recorded check_63d14417e4a3_33.act = .yes :=
  seen_iff check_63d14417e4a3_33 e
example : tests check_63d14417e4a3_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
原文节选
第二条（节选）　观音机场净空保护区域由地区民用航空管理机构和市人民政府按照国家有关规定和标准划定，并向社会公布。
办理事项与权限核对
-/
def check_7d45c635e10f_2 : Rule :=
  ⟨"观音机场净空保护区域", "地区民用航空管理机构和市人民政府", none, "按照国家有关规定和标准划定，并向社会公布", false⟩
theorem rule_7d45c635e10f_2 (e : Evidence) :
    review check_7d45c635e10f_2 e = seen check_7d45c635e10f_2 ↔
    e.scope check_7d45c635e10f_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d45c635e10f_2.principal = .yes ∧ e.competent check_7d45c635e10f_2.principal check_7d45c635e10f_2.act = .yes ∧
    partnerStatus check_7d45c635e10f_2 e = .yes ∧ e.recorded check_7d45c635e10f_2.act = .yes :=
  seen_iff check_7d45c635e10f_2 e
example : tests check_7d45c635e10f_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
