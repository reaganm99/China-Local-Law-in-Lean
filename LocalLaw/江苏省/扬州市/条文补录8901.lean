import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四十三条（节选）　负有公园行政管理职责的行政机关违反本条例，不依法履行行政管理职责的，由其上级机关或者监察机关责令改正；
责令改正事项核对
-/
def check_8f2a63b7cb35_43 : Rule :=
  ⟨"负有公园行政管理职责的行政机关违反本条例，不依法履行行政管理职责的", "其上级机关或者监察机关", "改正", .unspecified⟩
theorem rule_8f2a63b7cb35_43 (e : Evidence) :
    review check_8f2a63b7cb35_43 e = .matched ↔ confirmed check_8f2a63b7cb35_43 e :=
  matched_iff check_8f2a63b7cb35_43 e
example : tests check_8f2a63b7cb35_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四十二条（节选）　违反本条例第十四条第一款规定，大运河物质文化遗产保护责任人无正当理由不履行日常维护管理和修缮义务的，由文化广电和旅游（文物）部门责令限期整改。
责令限期改正事项核对
-/
def check_cf5176a3d232_42 : Rule :=
  ⟨"违反本条例第十四条第一款规定，大运河物质文化遗产保护责任人无正当理由不履行日常维护管理和修缮义务的", "文化广电和旅游（文物）部门", "整改", .deadline⟩
theorem rule_cf5176a3d232_42 (e : Evidence) :
    review check_cf5176a3d232_42 e = .matched ↔ confirmed check_cf5176a3d232_42 e :=
  matched_iff check_cf5176a3d232_42 e
example : tests check_cf5176a3d232_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
