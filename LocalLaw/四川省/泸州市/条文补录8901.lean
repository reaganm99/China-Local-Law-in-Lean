import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第四十三条（节选）　国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的，由其上级主管部门、监察机关或者所在单位责令改正，
责令改正事项核对
-/
def check_7271edafc76c_43 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不履行或者不正确履行职责的", "其上级主管部门、监察机关或者所在单位", "改正", .unspecified⟩
theorem rule_7271edafc76c_43 (e : Evidence) :
    review check_7271edafc76c_43 e = .matched ↔ confirmed check_7271edafc76c_43 e :=
  matched_iff check_7271edafc76c_43 e
example : tests check_7271edafc76c_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第三十条（节选）　违反本条例第二十条第一款规定，海绵城市设施运营维护责任人未履行定期巡查、维修和养护责任，造成设施不能正常运行的，由城市管理部门或者其他有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_23566d75acb0_30 : Rule :=
  ⟨"违反本条例第二十条第一款规定，海绵城市设施运营维护责任人未履行定期巡查、维修和养护责任，造成设施不能正常运行的", "城市管理部门或者其他有关部门按照职责分工", "改正", .deadline⟩
theorem rule_23566d75acb0_30 (e : Evidence) :
    review check_23566d75acb0_30 e = .matched ↔ confirmed check_23566d75acb0_30 e :=
  matched_iff check_23566d75acb0_30 e
example : tests check_23566d75acb0_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
