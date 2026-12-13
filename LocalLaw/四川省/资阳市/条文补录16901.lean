import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十二条（节选）　本市应当与成都市、德阳市、眉山市共同建设统一开放的区域市场环境：（一）推进一体化市场主体登记绿色通道常态化运行，实行市场主体异地登记注册；（二）推进人力资源协同发展区建设，联通人力资源服务平台，推行人才资质互认共享；
按共同前提逐项核对前两项归属
-/
def check_e2b28ad575cd_52 : Rule :=
  ⟨"本市应当与成都市、德阳市、眉山市共同建设统一开放的区域市场环境", .member, "推进一体化市场主体登记绿色通道常态化运行，实行市场主体异地登记注册", "推进人力资源协同发展区建设，联通人力资源服务平台，推行人才资质互认共享"⟩
theorem rule_e2b28ad575cd_52 (e : Evidence) (i : Position) :
    review check_e2b28ad575cd_52 e i = .listed ↔
    e.applies check_e2b28ad575cd_52 i (words check_e2b28ad575cd_52 i) = .yes ∧
    e.fact check_e2b28ad575cd_52 i (words check_e2b28ad575cd_52 i) = .yes :=
  positive_iff check_e2b28ad575cd_52 e i
example : tests check_e2b28ad575cd_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十三条（节选）　本市应当与成都市、德阳市、眉山市共同建设高效便捷的区域政务环境：（一）制定通办事项清单，逐步扩大跨区域通办政务服务事项范围，依托四川省一体化政务服务平台协同完善通办服务专区，推行联网通办和集成服务，实现无差别受理、同标准办理；（二）推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认；
按共同前提逐项核对前两项归属
-/
def check_e2b28ad575cd_53 : Rule :=
  ⟨"本市应当与成都市、德阳市、眉山市共同建设高效便捷的区域政务环境", .member, "制定通办事项清单，逐步扩大跨区域通办政务服务事项范围，依托四川省一体化政务服务平台协同完善通办服务专区，推行联网通办和集成服务，实现无差别受理、同标准办理", "推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认"⟩
theorem rule_e2b28ad575cd_53 (e : Evidence) (i : Position) :
    review check_e2b28ad575cd_53 e i = .listed ↔
    e.applies check_e2b28ad575cd_53 i (words check_e2b28ad575cd_53 i) = .yes ∧
    e.fact check_e2b28ad575cd_53 i (words check_e2b28ad575cd_53 i) = .yes :=
  positive_iff check_e2b28ad575cd_53 e i
example : tests check_e2b28ad575cd_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第五十四条（节选）　本市应当与成都市、德阳市、眉山市共同建设公平公正的区域法治环境：（一）在制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件过程中，加强沟通协作；（二）加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享；
按共同前提逐项核对前两项归属
-/
def check_e2b28ad575cd_54 : Rule :=
  ⟨"本市应当与成都市、德阳市、眉山市共同建设公平公正的区域法治环境", .member, "在制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件过程中，加强沟通协作", "加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享"⟩
theorem rule_e2b28ad575cd_54 (e : Evidence) (i : Position) :
    review check_e2b28ad575cd_54 e i = .listed ↔
    e.applies check_e2b28ad575cd_54 i (words check_e2b28ad575cd_54 i) = .yes ∧
    e.fact check_e2b28ad575cd_54 i (words check_e2b28ad575cd_54 i) = .yes :=
  positive_iff check_e2b28ad575cd_54 e i
example : tests check_e2b28ad575cd_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
