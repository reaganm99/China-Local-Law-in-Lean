import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十四条（节选）　本市与成都市、德阳市、资阳市共同建设统一开放的区域市场环境：（一）推进一体化市场主体登记绿色通道常态化运行，便利市场主体登记注册；（二）共同促进区域内市场主体融资便利化，鼓励区域金融机构合作，创新开发适应成德眉资同城化发展需求的金融产品；
按共同前提逐项核对前两项归属
-/
def check_3d593e3ad18e_54 : Rule :=
  ⟨"本市与成都市、德阳市、资阳市共同建设统一开放的区域市场环境", .member, "推进一体化市场主体登记绿色通道常态化运行，便利市场主体登记注册", "共同促进区域内市场主体融资便利化，鼓励区域金融机构合作，创新开发适应成德眉资同城化发展需求的金融产品"⟩
theorem rule_3d593e3ad18e_54 (e : Evidence) (i : Position) :
    review check_3d593e3ad18e_54 e i = .listed ↔
    e.applies check_3d593e3ad18e_54 i (words check_3d593e3ad18e_54 i) = .yes ∧
    e.fact check_3d593e3ad18e_54 i (words check_3d593e3ad18e_54 i) = .yes :=
  positive_iff check_3d593e3ad18e_54 e i
example : tests check_3d593e3ad18e_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十五条（节选）　本市与成都市、德阳市、资阳市共同建设高效便捷的区域政务环境：（一）协同制定成德眉资通办事项清单，统一事项审批标准和流程，依托四川省一体化政务服务平台协同完善成德眉资通办服务专区、推行联网通办和集成服务；（二）推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认；
按共同前提逐项核对前两项归属
-/
def check_3d593e3ad18e_55 : Rule :=
  ⟨"本市与成都市、德阳市、资阳市共同建设高效便捷的区域政务环境", .member, "协同制定成德眉资通办事项清单，统一事项审批标准和流程，依托四川省一体化政务服务平台协同完善成德眉资通办服务专区、推行联网通办和集成服务", "推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认"⟩
theorem rule_3d593e3ad18e_55 (e : Evidence) (i : Position) :
    review check_3d593e3ad18e_55 e i = .listed ↔
    e.applies check_3d593e3ad18e_55 i (words check_3d593e3ad18e_55 i) = .yes ∧
    e.fact check_3d593e3ad18e_55 i (words check_3d593e3ad18e_55 i) = .yes :=
  positive_iff check_3d593e3ad18e_55 e i
example : tests check_3d593e3ad18e_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第五十六条（节选）　本市与成都市、德阳市、资阳市共同建设公平公正的区域法治环境：（一）在制定与市场主体生产经营活动密切相关的地方性法规、规章和其他规范性文件过程中，加强沟通协作；（二）加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享；
按共同前提逐项核对前两项归属
-/
def check_3d593e3ad18e_56 : Rule :=
  ⟨"本市与成都市、德阳市、资阳市共同建设公平公正的区域法治环境", .member, "在制定与市场主体生产经营活动密切相关的地方性法规、规章和其他规范性文件过程中，加强沟通协作", "加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享"⟩
theorem rule_3d593e3ad18e_56 (e : Evidence) (i : Position) :
    review check_3d593e3ad18e_56 e i = .listed ↔
    e.applies check_3d593e3ad18e_56 i (words check_3d593e3ad18e_56 i) = .yes ∧
    e.fact check_3d593e3ad18e_56 i (words check_3d593e3ad18e_56 i) = .yes :=
  positive_iff check_3d593e3ad18e_56 e i
example : tests check_3d593e3ad18e_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
