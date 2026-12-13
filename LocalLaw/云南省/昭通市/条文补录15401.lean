import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第九条（节选）　维护公共秩序，遵守下列行为规范：（一）公共场所不大声喧哗，穿着得体，语言文明；（二）等候服务依次排队，乘用电梯先出后进，上下楼梯靠右行走；（三）不躺卧、踩踏公共座椅，不浪费公共洗手液、手纸；（四）开展娱乐、健身、宣传等活动，合理选择时间和场地，控制音量，不影响他人正常工作、学习和生活；（五）观看演出、比赛等群众性活动，服从现场管理，遵守现场秩序；（六）遇突发事件，服从现场指挥，不围观、不聚集。
连续编号分项核对·列举事项的分项归属
-/
def check_dadf61f4a22f_9 : Rule :=
  ⟨"维护公共秩序，遵守下列行为规范：", .candidate, ["公共场所不大声喧哗，穿着得体，语言文明", "等候服务依次排队，乘用电梯先出后进，上下楼梯靠右行走", "不躺卧、踩踏公共座椅，不浪费公共洗手液、手纸", "开展娱乐、健身、宣传等活动，合理选择时间和场地，控制音量，不影响他人正常工作、学习和生活", "观看演出、比赛等群众性活动，服从现场管理，遵守现场秩序", "遇突发事件，服从现场指挥，不围观、不聚集"]⟩
theorem rule_dadf61f4a22f_9 (e : Evidence) :
    confirmed check_dadf61f4a22f_9 e = true ↔ e.sameCase = true ∧ e.common check_dadf61f4a22f_9.head = .yes ∧
      (∃ s ∈ check_dadf61f4a22f_9.items, matched check_dadf61f4a22f_9 e s = true) ∧
      (requiresAll check_dadf61f4a22f_9.mode = true → ∀ s ∈ check_dadf61f4a22f_9.items, accounted check_dadf61f4a22f_9 e s = true) :=
  confirmed_iff check_dadf61f4a22f_9 e
set_option maxRecDepth 4096 in
example : tests check_dadf61f4a22f_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十五条（节选）　维护医疗秩序，遵守下列行为规范：（一）遵守正常的诊疗秩序和诊疗制度；（二）恪守医德，尊重患者，规范提供诊疗服务，不过度诊疗；（三）尊重医务人员，配合诊疗；（四）医疗纠纷通过合法途径解决。
连续编号分项核对·列举事项的分项归属
-/
def check_dadf61f4a22f_15 : Rule :=
  ⟨"维护医疗秩序，遵守下列行为规范：", .candidate, ["遵守正常的诊疗秩序和诊疗制度", "恪守医德，尊重患者，规范提供诊疗服务，不过度诊疗", "尊重医务人员，配合诊疗", "医疗纠纷通过合法途径解决"]⟩
theorem rule_dadf61f4a22f_15 (e : Evidence) :
    confirmed check_dadf61f4a22f_15 e = true ↔ e.sameCase = true ∧ e.common check_dadf61f4a22f_15.head = .yes ∧
      (∃ s ∈ check_dadf61f4a22f_15.items, matched check_dadf61f4a22f_15 e s = true) ∧
      (requiresAll check_dadf61f4a22f_15.mode = true → ∀ s ∈ check_dadf61f4a22f_15.items, accounted check_dadf61f4a22f_15 e s = true) :=
  confirmed_iff check_dadf61f4a22f_15 e
set_option maxRecDepth 4096 in
example : tests check_dadf61f4a22f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十七条（节选）　维护家庭文明，遵守下列文明规范：（一）弘扬家庭美德，培育和传承良好家教家风；（二）尊重长辈，孝敬父母，关爱老人，尊重父母婚姻自由；（三）夫妻和睦，彼此关爱，互相忠实，和谐共处；（四）爱护幼小，关心关爱子女身心健康，不纵容子女不良行为，培育子女文明生活习惯；（五）勤俭持家，合理消费，讲究卫生。
连续编号分项核对·列举事项的分项归属
-/
def check_dadf61f4a22f_17 : Rule :=
  ⟨"维护家庭文明，遵守下列文明规范：", .candidate, ["弘扬家庭美德，培育和传承良好家教家风", "尊重长辈，孝敬父母，关爱老人，尊重父母婚姻自由", "夫妻和睦，彼此关爱，互相忠实，和谐共处", "爱护幼小，关心关爱子女身心健康，不纵容子女不良行为，培育子女文明生活习惯", "勤俭持家，合理消费，讲究卫生"]⟩
theorem rule_dadf61f4a22f_17 (e : Evidence) :
    confirmed check_dadf61f4a22f_17 e = true ↔ e.sameCase = true ∧ e.common check_dadf61f4a22f_17.head = .yes ∧
      (∃ s ∈ check_dadf61f4a22f_17.items, matched check_dadf61f4a22f_17 e s = true) ∧
      (requiresAll check_dadf61f4a22f_17.mode = true → ∀ s ∈ check_dadf61f4a22f_17.items, accounted check_dadf61f4a22f_17 e s = true) :=
  confirmed_iff check_dadf61f4a22f_17 e
set_option maxRecDepth 4096 in
example : tests check_dadf61f4a22f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
