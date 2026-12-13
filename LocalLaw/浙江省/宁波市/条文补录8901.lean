import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第四十三条（节选）　违反本条例第二十条规定，学校未按照规定开放体育设施的，由教育主管部门责令限期改正；
责令限期改正事项核对
-/
def check_9278970dc434_43 : Rule :=
  ⟨"违反本条例第二十条规定，学校未按照规定开放体育设施的", "教育主管部门", "改正", .deadline⟩
theorem rule_9278970dc434_43 (e : Evidence) :
    review check_9278970dc434_43 e = .matched ↔ confirmed check_9278970dc434_43 e :=
  matched_iff check_9278970dc434_43 e
example : tests check_9278970dc434_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第二十九条（节选）　文物行政部门和其他有关行政部门及其工作人员在文物保护相关工作中玩忽职守、滥用职权、徇私舞弊、不履行法定职责的，由其上级机关或所在单位责令改正；
责令改正事项核对
-/
def check_0620c51a80d2_29 : Rule :=
  ⟨"文物行政部门和其他有关行政部门及其工作人员在文物保护相关工作中玩忽职守、滥用职权、徇私舞弊、不履行法定职责的", "其上级机关或所在单位", "改正", .unspecified⟩
theorem rule_0620c51a80d2_29 (e : Evidence) :
    review check_0620c51a80d2_29 e = .matched ↔ confirmed check_0620c51a80d2_29 e :=
  matched_iff check_0620c51a80d2_29 e
example : tests check_0620c51a80d2_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第四十一条（节选）　违反本条例第十六条第一款规定，擅自拆除政府投资建设的科普场馆和其他科普设施，或者改变其用途的，由有关主管部门责令限期改正；
责令限期改正事项核对
-/
def check_60c958db5407_41 : Rule :=
  ⟨"违反本条例第十六条第一款规定，擅自拆除政府投资建设的科普场馆和其他科普设施，或者改变其用途的", "有关主管部门", "改正", .deadline⟩
theorem rule_60c958db5407_41 (e : Evidence) :
    review check_60c958db5407_41 e = .matched ↔ confirmed check_60c958db5407_41 e :=
  matched_iff check_60c958db5407_41 e
example : tests check_60c958db5407_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
