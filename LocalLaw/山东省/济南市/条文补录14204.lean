import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十二条（节选）　县、区热线工作机构主要职责:（一）负责本辖区的热线工作，建立热线工作制度；（二）对市热线工作机构转办的热线事项进行办理或者转交办理；（三）协调、督促县、区政府工作部门、街道办事处、镇和承担公共服务职能的事业、企业单位的热线工作。
职责清单中适用项目的记录
-/
def check_55188a4fd589_12 : Rule :=
  ⟨"县、区热线工作机构主要职责:", .role, ["负责本辖区的热线工作，建立热线工作制度", "对市热线工作机构转办的热线事项进行办理或者转交办理", "协调、督促县、区政府工作部门、街道办事处、镇和承担公共服务职能的事业、企业单位的热线工作"]⟩
theorem rule_55188a4fd589_12 (e : Evidence) :
    confirmed check_55188a4fd589_12 e = true ↔ e.sameCase = true ∧ e.common check_55188a4fd589_12.head = .yes ∧
      (∃ s ∈ check_55188a4fd589_12.items, matched check_55188a4fd589_12 e s = true) ∧
      (requiresAll check_55188a4fd589_12.mode = true → ∀ s ∈ check_55188a4fd589_12.items, accounted check_55188a4fd589_12 e s = true) :=
  confirmed_iff check_55188a4fd589_12 e
set_option maxRecDepth 4096 in
example : tests check_55188a4fd589_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第十四条（节选）　自然人、法人或者其他组织（以下称来电人）可以通过市民服务热线提出以下事项：（一）对政务信息、公共服务信息等方面的咨询；（二）需要国家机关、部门或者单位解决的诉求；（三）对经济、政治、文化、社会、生态文明建设等方面提出的意见建议；（四）对国家机关和承担公共服务职能的事业、企业单位及其工作人员在廉洁勤政、工作作风、工作质量、工作效率等方面的投诉、举报；（五）其他需要反映的问题。
列举事项的分项归属
-/
def check_55188a4fd589_14 : Rule :=
  ⟨"自然人、法人或者其他组织（以下称来电人）可以通过市民服务热线提出以下事项：", .candidate, ["对政务信息、公共服务信息等方面的咨询", "需要国家机关、部门或者单位解决的诉求", "对经济、政治、文化、社会、生态文明建设等方面提出的意见建议", "对国家机关和承担公共服务职能的事业、企业单位及其工作人员在廉洁勤政、工作作风、工作质量、工作效率等方面的投诉、举报", "其他需要反映的问题"]⟩
theorem rule_55188a4fd589_14 (e : Evidence) :
    confirmed check_55188a4fd589_14 e = true ↔ e.sameCase = true ∧ e.common check_55188a4fd589_14.head = .yes ∧
      (∃ s ∈ check_55188a4fd589_14.items, matched check_55188a4fd589_14 e s = true) ∧
      (requiresAll check_55188a4fd589_14.mode = true → ∀ s ∈ check_55188a4fd589_14.items, accounted check_55188a4fd589_14 e s = true) :=
  confirmed_iff check_55188a4fd589_14 e
set_option maxRecDepth 4096 in
example : tests check_55188a4fd589_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市促进乡镇企业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e08c581f73
原文节选
第十四条（节选）　乡镇企业发展基金用于下列事项:(一)扶持乡镇企业产业、产品结构调整,发展名优产品;(二)扶持乡镇企业进行技术改造,开发市场需要的新产品和高科技产品;(三)扶持乡镇企业出口创汇和出口生产基地建设;(四)扶持从事农副产品深加工的龙头乡镇企业发展;(五)扶持乡镇企业合资合作项目;(六)扶持乡镇企业职工教育和技术培训;(七)扶持经济欠发达地区发展乡镇企业;(八)其它需要扶持的项目。
列举事项的分项归属
-/
def check_e36ff1fd41be_14 : Rule :=
  ⟨"乡镇企业发展基金用于下列事项:", .candidate, ["扶持乡镇企业产业、产品结构调整,发展名优产品", "扶持乡镇企业进行技术改造,开发市场需要的新产品和高科技产品", "扶持乡镇企业出口创汇和出口生产基地建设", "扶持从事农副产品深加工的龙头乡镇企业发展", "扶持乡镇企业合资合作项目", "扶持乡镇企业职工教育和技术培训", "扶持经济欠发达地区发展乡镇企业", "其它需要扶持的项目"]⟩
theorem rule_e36ff1fd41be_14 (e : Evidence) :
    confirmed check_e36ff1fd41be_14 e = true ↔ e.sameCase = true ∧ e.common check_e36ff1fd41be_14.head = .yes ∧
      (∃ s ∈ check_e36ff1fd41be_14.items, matched check_e36ff1fd41be_14 e s = true) ∧
      (requiresAll check_e36ff1fd41be_14.mode = true → ∀ s ∈ check_e36ff1fd41be_14.items, accounted check_e36ff1fd41be_14 e s = true) :=
  confirmed_iff check_e36ff1fd41be_14 e
set_option maxRecDepth 4096 in
example : tests check_e36ff1fd41be_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
