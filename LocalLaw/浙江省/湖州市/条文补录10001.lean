import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第三条（节选）　法治乡村建设应当坚持党委领导、政府负责、村民主体、社会参与，因地制宜，法治与自治、德治相结合的原则。
义务限定核对·原则要求
-/
def check_595fdbf562f6_3 : Rule :=
  ⟨"法治乡村建设应当", .principle, "坚持党委领导、政府负责、村民主体、社会参与，因地制宜，法治与自治、德治相结合的原则"⟩
theorem rule_595fdbf562f6_3 (e : Evidence) :
    (review check_595fdbf562f6_3 e = .matched ↔
      e.scope check_595fdbf562f6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_595fdbf562f6_3.conduct = .yes ∧ e.qualification check_595fdbf562f6_3.aspect check_595fdbf562f6_3.conduct = .yes) ∧
    (review check_595fdbf562f6_3 e = .wrongQualification ↔
      e.scope check_595fdbf562f6_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_595fdbf562f6_3.conduct = .yes ∧ e.qualification check_595fdbf562f6_3.aspect check_595fdbf562f6_3.conduct = .no) :=
  outcomes check_595fdbf562f6_3 e
example : tests check_595fdbf562f6_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第三条（节选）　绿色航运应当践行绿水青山就是金山银山理念，坚持生态优先、绿色发展，统筹规划、协同推进，创新驱动、数字赋能的原则。
义务限定核对·原则要求
-/
def check_52f1fd04151d_3 : Rule :=
  ⟨"绿色航运应当", .principle, "践行绿水青山就是金山银山理念，坚持生态优先、绿色发展，统筹规划、协同推进，创新驱动、数字赋能的原则"⟩
theorem rule_52f1fd04151d_3 (e : Evidence) :
    (review check_52f1fd04151d_3 e = .matched ↔
      e.scope check_52f1fd04151d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_52f1fd04151d_3.conduct = .yes ∧ e.qualification check_52f1fd04151d_3.aspect check_52f1fd04151d_3.conduct = .yes) ∧
    (review check_52f1fd04151d_3 e = .wrongQualification ↔
      e.scope check_52f1fd04151d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_52f1fd04151d_3.conduct = .yes ∧ e.qualification check_52f1fd04151d_3.aspect check_52f1fd04151d_3.conduct = .no) :=
  outcomes check_52f1fd04151d_3 e
example : tests check_52f1fd04151d_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第六条（节选）　研究机构、行业协会等相关社会组织,应当在绿色金融创新研究、政策建议、标准制定、交流合作和自律管理等方面发挥作用,为各级人民政府、金融机构等提供支持。
义务限定核对·时间地点或场合
-/
def check_27125dec9468_6 : Rule :=
  ⟨"研究机构、行业协会等相关社会组织,应当", .occasion, "在绿色金融创新研究、政策建议、标准制定、交流合作和自律管理等方面发挥作用,为各级人民政府、金融机构等提供支持"⟩
theorem rule_27125dec9468_6 (e : Evidence) :
    (review check_27125dec9468_6 e = .matched ↔
      e.scope check_27125dec9468_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_27125dec9468_6.conduct = .yes ∧ e.qualification check_27125dec9468_6.aspect check_27125dec9468_6.conduct = .yes) ∧
    (review check_27125dec9468_6 e = .wrongQualification ↔
      e.scope check_27125dec9468_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_27125dec9468_6.conduct = .yes ∧ e.qualification check_27125dec9468_6.aspect check_27125dec9468_6.conduct = .no) :=
  outcomes check_27125dec9468_6 e
example : tests check_27125dec9468_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
