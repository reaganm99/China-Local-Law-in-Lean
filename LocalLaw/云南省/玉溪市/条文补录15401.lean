import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十一条（节选）　维护公共秩序，遵守下列行为规范：（一）注重礼仪，言行举止文明；（二）等候服务依次排队，上下楼梯靠右通行，乘用电梯先出后进；（三）开展娱乐、集会、健身、宣传等活动，合理选择时间和场地，合理控制音量，不影响他人正常的学习、工作和生活；（四）观看比赛、演出，参与群众性活动等，服从现场管理，遵守场馆秩序，爱护场馆设施；（五）遇到突发事件，服从现场指挥，不聚集、不围观。
连续编号分项核对·列举事项的分项归属
-/
def check_ebc49b155cab_11 : Rule :=
  ⟨"维护公共秩序，遵守下列行为规范：", .candidate, ["注重礼仪，言行举止文明", "等候服务依次排队，上下楼梯靠右通行，乘用电梯先出后进", "开展娱乐、集会、健身、宣传等活动，合理选择时间和场地，合理控制音量，不影响他人正常的学习、工作和生活", "观看比赛、演出，参与群众性活动等，服从现场管理，遵守场馆秩序，爱护场馆设施", "遇到突发事件，服从现场指挥，不聚集、不围观"]⟩
theorem rule_ebc49b155cab_11 (e : Evidence) :
    confirmed check_ebc49b155cab_11 e = true ↔ e.sameCase = true ∧ e.common check_ebc49b155cab_11.head = .yes ∧
      (∃ s ∈ check_ebc49b155cab_11.items, matched check_ebc49b155cab_11 e s = true) ∧
      (requiresAll check_ebc49b155cab_11.mode = true → ∀ s ∈ check_ebc49b155cab_11.items, accounted check_ebc49b155cab_11 e s = true) :=
  confirmed_iff check_ebc49b155cab_11 e
set_option maxRecDepth 4096 in
example : tests check_ebc49b155cab_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十九条（节选）　维护医疗秩序，遵守下列行为规范：（一）遵守正常的诊疗秩序和诊疗服务制度；（二）恪守医德，尊重患者，不过度诊疗；（三）尊重医务人员，配合开展诊疗活动；（四）医疗纠纷通过合法途径解决。
连续编号分项核对·列举事项的分项归属
-/
def check_ebc49b155cab_19 : Rule :=
  ⟨"维护医疗秩序，遵守下列行为规范：", .candidate, ["遵守正常的诊疗秩序和诊疗服务制度", "恪守医德，尊重患者，不过度诊疗", "尊重医务人员，配合开展诊疗活动", "医疗纠纷通过合法途径解决"]⟩
theorem rule_ebc49b155cab_19 (e : Evidence) :
    confirmed check_ebc49b155cab_19 e = true ↔ e.sameCase = true ∧ e.common check_ebc49b155cab_19.head = .yes ∧
      (∃ s ∈ check_ebc49b155cab_19.items, matched check_ebc49b155cab_19 e s = true) ∧
      (requiresAll check_ebc49b155cab_19.mode = true → ∀ s ∈ check_ebc49b155cab_19.items, accounted check_ebc49b155cab_19 e s = true) :=
  confirmed_iff check_ebc49b155cab_19 e
set_option maxRecDepth 4096 in
example : tests check_ebc49b155cab_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十二条（节选）　建设文明家庭，遵守下列文明规范：（一）弘扬家庭美德，培育、传承良好家风；（二）家庭成员之间相互尊重，彼此关爱，和谐共处；（三）孝敬父母，尊重长辈，经常关心、看望、照料老人；（四）监护人履行对未成年人的教育义务，关爱未成年人身心健康，培育未成年人文明行为习惯。
连续编号分项核对·列举事项的分项归属
-/
def check_ebc49b155cab_22 : Rule :=
  ⟨"建设文明家庭，遵守下列文明规范：", .candidate, ["弘扬家庭美德，培育、传承良好家风", "家庭成员之间相互尊重，彼此关爱，和谐共处", "孝敬父母，尊重长辈，经常关心、看望、照料老人", "监护人履行对未成年人的教育义务，关爱未成年人身心健康，培育未成年人文明行为习惯"]⟩
theorem rule_ebc49b155cab_22 (e : Evidence) :
    confirmed check_ebc49b155cab_22 e = true ↔ e.sameCase = true ∧ e.common check_ebc49b155cab_22.head = .yes ∧
      (∃ s ∈ check_ebc49b155cab_22.items, matched check_ebc49b155cab_22 e s = true) ∧
      (requiresAll check_ebc49b155cab_22.mode = true → ∀ s ∈ check_ebc49b155cab_22.items, accounted check_ebc49b155cab_22 e s = true) :=
  confirmed_iff check_ebc49b155cab_22 e
set_option maxRecDepth 4096 in
example : tests check_ebc49b155cab_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
