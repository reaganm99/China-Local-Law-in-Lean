import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十五条（节选）　基础教育经费的使用范围：（一）人员经费；（二）公用经费；（三）校舍建设和维修改造费；（四）助学金和家庭经济困难学生的补助；（五）购置大宗教学仪器、设备和图书；（六）法律、法规允许的其他支出。
列举事项的分项归属
-/
def check_807c81afc841_15 : Rule :=
  ⟨"基础教育经费的使用范围：", .candidate, ["人员经费", "公用经费", "校舍建设和维修改造费", "助学金和家庭经济困难学生的补助", "购置大宗教学仪器、设备和图书", "法律、法规允许的其他支出"]⟩
theorem rule_807c81afc841_15 (e : Evidence) :
    confirmed check_807c81afc841_15 e = true ↔ e.sameCase = true ∧ e.common check_807c81afc841_15.head = .yes ∧
      (∃ s ∈ check_807c81afc841_15.items, matched check_807c81afc841_15 e s = true) ∧
      (requiresAll check_807c81afc841_15.mode = true → ∀ s ∈ check_807c81afc841_15.items, accounted check_807c81afc841_15 e s = true) :=
  confirmed_iff check_807c81afc841_15 e
set_option maxRecDepth 4096 in
example : tests check_807c81afc841_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第六条（节选）　行政执法监督采取以下方式：（一）审查行政执法机关的行政执法主体资格；（二）审查重大行政执法行为和事项；（三）开展行政执法检查；（四）听取行政执法工作报告；（五）协调、裁决行政执法职责争议；（六）评查行政执法案卷；（七）立案查处行政执法投诉案件和违法或者不当的行政执法行为；（八）法律、法规规定的应当监督的其他监督方式。
列举事项的分项归属
-/
def check_b08768e9fe3f_6 : Rule :=
  ⟨"行政执法监督采取以下方式：", .candidate, ["审查行政执法机关的行政执法主体资格", "审查重大行政执法行为和事项", "开展行政执法检查", "听取行政执法工作报告", "协调、裁决行政执法职责争议", "评查行政执法案卷", "立案查处行政执法投诉案件和违法或者不当的行政执法行为", "法律、法规规定的应当监督的其他监督方式"]⟩
theorem rule_b08768e9fe3f_6 (e : Evidence) :
    confirmed check_b08768e9fe3f_6 e = true ↔ e.sameCase = true ∧ e.common check_b08768e9fe3f_6.head = .yes ∧
      (∃ s ∈ check_b08768e9fe3f_6.items, matched check_b08768e9fe3f_6 e s = true) ∧
      (requiresAll check_b08768e9fe3f_6.mode = true → ∀ s ∈ check_b08768e9fe3f_6.items, accounted check_b08768e9fe3f_6 e s = true) :=
  confirmed_iff check_b08768e9fe3f_6 e
set_option maxRecDepth 4096 in
example : tests check_b08768e9fe3f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十条（节选）　青年志愿服务专项基金用于下列事项：（一）青年志愿服务活动项目；（二）对因从事青年志愿服务活动受到侵害致生活困难的青年志愿者的救助；（三）对有突出贡献的青年志愿服务组织和青年志愿者的奖励；（四）与志愿服务事业发展有关的其他事项。
列举事项的分项归属
-/
def check_5c67d4ab7ea2_30 : Rule :=
  ⟨"青年志愿服务专项基金用于下列事项：", .candidate, ["青年志愿服务活动项目", "对因从事青年志愿服务活动受到侵害致生活困难的青年志愿者的救助", "对有突出贡献的青年志愿服务组织和青年志愿者的奖励", "与志愿服务事业发展有关的其他事项"]⟩
theorem rule_5c67d4ab7ea2_30 (e : Evidence) :
    confirmed check_5c67d4ab7ea2_30 e = true ↔ e.sameCase = true ∧ e.common check_5c67d4ab7ea2_30.head = .yes ∧
      (∃ s ∈ check_5c67d4ab7ea2_30.items, matched check_5c67d4ab7ea2_30 e s = true) ∧
      (requiresAll check_5c67d4ab7ea2_30.mode = true → ∀ s ∈ check_5c67d4ab7ea2_30.items, accounted check_5c67d4ab7ea2_30 e s = true) :=
  confirmed_iff check_5c67d4ab7ea2_30 e
set_option maxRecDepth 4096 in
example : tests check_5c67d4ab7ea2_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
