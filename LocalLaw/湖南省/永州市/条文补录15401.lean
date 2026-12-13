import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十二条（节选）　在乡村申请住宅建设的，应当符合下列条件之一：（一）因无住房或者现有住房面积明显低于县级以上人民政府出台的政策标准的；（二）确需分户，且经村民委员会认定符合分户条件的；（三）原住宅因国家建设项目征收或者乡镇、村公共设施和公益事业建设占用，以及发生或者防御自然灾害，需要搬迁安置的；向中心村、集镇或者农村居民集中安置点集聚的；（四）原住宅属D级危房，且无其他安全住房，需要拆除重建的；（五）因改善住房条件，需要拆旧建新的；（六）符合法律法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_60a7b5b6846c_12 : Rule :=
  ⟨"在乡村申请住宅建设的，应当符合下列条件之一：", .reason, ["因无住房或者现有住房面积明显低于县级以上人民政府出台的政策标准的", "确需分户，且经村民委员会认定符合分户条件的", "原住宅因国家建设项目征收或者乡镇、村公共设施和公益事业建设占用，以及发生或者防御自然灾害，需要搬迁安置的；向中心村、集镇或者农村居民集中安置点集聚的", "原住宅属D级危房，且无其他安全住房，需要拆除重建的", "因改善住房条件，需要拆旧建新的", "符合法律法规规定的其他情形"]⟩
theorem rule_60a7b5b6846c_12 (e : Evidence) :
    confirmed check_60a7b5b6846c_12 e = true ↔ e.sameCase = true ∧ e.common check_60a7b5b6846c_12.head = .yes ∧
      (∃ s ∈ check_60a7b5b6846c_12.items, matched check_60a7b5b6846c_12 e s = true) ∧
      (requiresAll check_60a7b5b6846c_12.mode = true → ∀ s ∈ check_60a7b5b6846c_12.items, accounted check_60a7b5b6846c_12 e s = true) :=
  confirmed_iff check_60a7b5b6846c_12 e
set_option maxRecDepth 4096 in
example : tests check_60a7b5b6846c_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第十七条（节选）　倡导下列医疗文明行为：（一）遵守医疗机构从业人员行为规范，弘扬救死扶伤的医德医风，关心爱护和平等对待患者；（二）遵守医疗机构诊疗服务制度，听从工作人员指引，配合开展诊疗活动；（三）尊重医学规律和医疗机构从业人员，通过合法途径处理医疗纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_3ac8cd2d41a5_17 : Rule :=
  ⟨"倡导下列医疗文明行为：", .candidate, ["遵守医疗机构从业人员行为规范，弘扬救死扶伤的医德医风，关心爱护和平等对待患者", "遵守医疗机构诊疗服务制度，听从工作人员指引，配合开展诊疗活动", "尊重医学规律和医疗机构从业人员，通过合法途径处理医疗纠纷"]⟩
theorem rule_3ac8cd2d41a5_17 (e : Evidence) :
    confirmed check_3ac8cd2d41a5_17 e = true ↔ e.sameCase = true ∧ e.common check_3ac8cd2d41a5_17.head = .yes ∧
      (∃ s ∈ check_3ac8cd2d41a5_17.items, matched check_3ac8cd2d41a5_17 e s = true) ∧
      (requiresAll check_3ac8cd2d41a5_17.mode = true → ∀ s ∈ check_3ac8cd2d41a5_17.items, accounted check_3ac8cd2d41a5_17 e s = true) :=
  confirmed_iff check_3ac8cd2d41a5_17 e
set_option maxRecDepth 4096 in
example : tests check_3ac8cd2d41a5_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《永州市电动自行车消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c
原文节选
第六条（节选）　物业服务人应当按照法律、法规的规定和物业服务合同的约定履行下列电动自行车消防安全管理责任：（一）开展电动自行车停放、充电消防安全宣传；（二）制定消防安全制度，落实消防安全措施；（三）配合充电设施施工单位、供电企业开展现场勘查、用电安装、施工建设等工作，督促电动自行车充电设施运营主体、产权人、管理人履行消防安全管理责任；（四）加强日常巡查，发现电动自行车违规停放、充电的，依法及时劝阻、制止、报告；（五）法律、法规规定的其他安全责任。
连续编号分项核对·列举事项的分项归属
-/
def check_eac6d953b157_6 : Rule :=
  ⟨"物业服务人应当按照法律、法规的规定和物业服务合同的约定履行下列电动自行车消防安全管理责任：", .candidate, ["开展电动自行车停放、充电消防安全宣传", "制定消防安全制度，落实消防安全措施", "配合充电设施施工单位、供电企业开展现场勘查、用电安装、施工建设等工作，督促电动自行车充电设施运营主体、产权人、管理人履行消防安全管理责任", "加强日常巡查，发现电动自行车违规停放、充电的，依法及时劝阻、制止、报告", "法律、法规规定的其他安全责任"]⟩
theorem rule_eac6d953b157_6 (e : Evidence) :
    confirmed check_eac6d953b157_6 e = true ↔ e.sameCase = true ∧ e.common check_eac6d953b157_6.head = .yes ∧
      (∃ s ∈ check_eac6d953b157_6.items, matched check_eac6d953b157_6 e s = true) ∧
      (requiresAll check_eac6d953b157_6.mode = true → ∀ s ∈ check_eac6d953b157_6.items, accounted check_eac6d953b157_6 e s = true) :=
  confirmed_iff check_eac6d953b157_6 e
set_option maxRecDepth 4096 in
example : tests check_eac6d953b157_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
