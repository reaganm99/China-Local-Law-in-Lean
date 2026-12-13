import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十五条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正，
责令改正事项核对
-/
def check_4f8c9b50beff_35 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", "其上级主管部门、监察机关或者所在单位", "改正", .unspecified⟩
theorem rule_4f8c9b50beff_35 (e : Evidence) :
    review check_4f8c9b50beff_35 e = .matched ↔ confirmed check_4f8c9b50beff_35 e :=
  matched_iff check_4f8c9b50beff_35 e
example : tests check_4f8c9b50beff_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十三条（节选）　业主委员会委员违反业主大会议事规则或者未经业主大会会议和业主委员会会议的决定，擅自使用业主大会或者业主委员会印章的，由县（区）住房和城乡建设主管部门责令改正，
责令改正事项核对
-/
def check_6ce3c5d2fad8_73 : Rule :=
  ⟨"业主委员会委员违反业主大会议事规则或者未经业主大会会议和业主委员会会议的决定，擅自使用业主大会或者业主委员会印章的", "县（区）住房和城乡建设主管部门", "改正", .unspecified⟩
theorem rule_6ce3c5d2fad8_73 (e : Evidence) :
    review check_6ce3c5d2fad8_73 e = .matched ↔ confirmed check_6ce3c5d2fad8_73 e :=
  matched_iff check_6ce3c5d2fad8_73 e
example : tests check_6ce3c5d2fad8_73 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
