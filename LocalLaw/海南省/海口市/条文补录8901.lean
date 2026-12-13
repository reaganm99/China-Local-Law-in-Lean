import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第二十三条（节选）　违反本办法第十八条的规定，擅自在城市绿线范围内进行经营性开发或者建设与保护绿地功能无关的其他设施的，由市规划、园林绿化行政主管部门依照各自职责责令停止建设，
责令停止事项核对
-/
def check_478a8727bc8a_23 : Rule :=
  ⟨"违反本办法第十八条的规定，擅自在城市绿线范围内进行经营性开发或者建设与保护绿地功能无关的其他设施的", "市规划、园林绿化行政主管部门依照各自职责", "停止建设", .unspecified⟩
theorem rule_478a8727bc8a_23 (e : Evidence) :
    review check_478a8727bc8a_23 e = .matched ↔ confirmed check_478a8727bc8a_23 e :=
  matched_iff check_478a8727bc8a_23 e
example : tests check_478a8727bc8a_23 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第四十八条（节选）　市园林绿化行政主管部门和规划行政主管部门违反本条例第十条规定，未组织编制绿地系统规划的，或者未将绿地系统规划报市人民代表大会常务委员会和省建设行政主管部门备案的，由市人民政府责令改正，
责令改正事项核对
-/
def check_3b0caa63b752_48 : Rule :=
  ⟨"市园林绿化行政主管部门和规划行政主管部门违反本条例第十条规定，未组织编制绿地系统规划的，或者未将绿地系统规划报市人民代表大会常务委员会和省建设行政主管部门备案的", "市人民政府", "改正", .unspecified⟩
theorem rule_3b0caa63b752_48 (e : Evidence) :
    review check_3b0caa63b752_48 e = .matched ↔ confirmed check_3b0caa63b752_48 e :=
  matched_iff check_3b0caa63b752_48 e
example : tests check_3b0caa63b752_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第十三条（节选）　违反本规定第八条规定，律师事务所、基层法律服务所无正当理由未在规定的时间内安排本所律师、基层法律服务工作者承办法律援助案件的，由市、区司法行政部门责令改正。
责令改正事项核对
-/
def check_bae2b395882f_13 : Rule :=
  ⟨"违反本规定第八条规定，律师事务所、基层法律服务所无正当理由未在规定的时间内安排本所律师、基层法律服务工作者承办法律援助案件的", "市、区司法行政部门", "改正", .unspecified⟩
theorem rule_bae2b395882f_13 (e : Evidence) :
    review check_bae2b395882f_13 e = .matched ↔ confirmed check_bae2b395882f_13 e :=
  matched_iff check_bae2b395882f_13 e
example : tests check_bae2b395882f_13 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
