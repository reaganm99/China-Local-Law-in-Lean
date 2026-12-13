import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十九条（节选）　违反本条例规定，住房城乡建设、城市管理和综合执法、生态环境等主管部门及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的，由其所在单位或者上级机关、监察机关责令改正，
责令改正事项核对
-/
def check_873902405857_49 : Rule :=
  ⟨"违反本条例规定，住房城乡建设、城市管理和综合执法、生态环境等主管部门及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的", "其所在单位或者上级机关、监察机关", "改正", .unspecified⟩
theorem rule_873902405857_49 (e : Evidence) :
    review check_873902405857_49 e = .matched ↔ confirmed check_873902405857_49 e :=
  matched_iff check_873902405857_49 e
example : tests check_873902405857_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《自贡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1
原文节选
第三十八条（节选）　违反本条例规定，相关行政管理部门和单位及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的，由其所在单位或者上级机关、监察机关责令改正，
责令改正事项核对
-/
def check_268e43b731d9_38 : Rule :=
  ⟨"违反本条例规定，相关行政管理部门和单位及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的", "其所在单位或者上级机关、监察机关", "改正", .unspecified⟩
theorem rule_268e43b731d9_38 (e : Evidence) :
    review check_268e43b731d9_38 e = .matched ↔ confirmed check_268e43b731d9_38 e :=
  matched_iff check_268e43b731d9_38 e
example : tests check_268e43b731d9_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
