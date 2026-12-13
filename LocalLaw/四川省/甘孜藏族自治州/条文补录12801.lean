import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十九条（节选）　自治州、县（市）人民政府水行政主管部门及其行政执法人员依法履行河道采砂监督检查职责，有权采取下列措施：（一）进入采砂单位或者个人的生产、经营场所进行检查和调查；（二）要求采砂单位或者个人如实提供河道采砂相关资料；（三）责令采砂单位或者个人停止违法行为；（四）可以依法对采砂船舶及机具设备、运砂船舶及机具设备采取先行登记保存的临时处置措施；（五）法律法规规定的其他监督检查措施。
列举事项的分项归属
-/
def check_6a4b5f84a57c_19 : Rule :=
  ⟨"自治州、县（市）人民政府水行政主管部门及其行政执法人员依法履行河道采砂监督检查职责，有权采取下列措施：", .candidate, ["进入采砂单位或者个人的生产、经营场所进行检查和调查", "要求采砂单位或者个人如实提供河道采砂相关资料", "责令采砂单位或者个人停止违法行为", "可以依法对采砂船舶及机具设备、运砂船舶及机具设备采取先行登记保存的临时处置措施", "法律法规规定的其他监督检查措施"]⟩
theorem rule_6a4b5f84a57c_19 (e : Evidence) :
    confirmed check_6a4b5f84a57c_19 e = true ↔ e.sameCase = true ∧ e.common check_6a4b5f84a57c_19.head = .yes ∧
      (∃ s ∈ check_6a4b5f84a57c_19.items, matched check_6a4b5f84a57c_19 e s = true) ∧
      (requiresAll check_6a4b5f84a57c_19.mode = true → ∀ s ∈ check_6a4b5f84a57c_19.items, accounted check_6a4b5f84a57c_19 e s = true) :=
  confirmed_iff check_6a4b5f84a57c_19 e
set_option maxRecDepth 4096 in
example : tests check_6a4b5f84a57c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
