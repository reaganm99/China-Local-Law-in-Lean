import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十三条（节选）　在历史文化名城保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_1ee4ce11d046_13 : Rule :=
  ⟨"在历史文化名城保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_1ee4ce11d046_13 (e : Evidence) (i : Position) :
    review check_1ee4ce11d046_13 e i = .prohibited ↔
    e.applies check_1ee4ce11d046_13 i (words check_1ee4ce11d046_13 i) = .yes ∧
    e.fact check_1ee4ce11d046_13 i (words check_1ee4ce11d046_13 i) = .yes :=
  positive_iff check_1ee4ce11d046_13 e i
example : tests check_1ee4ce11d046_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二十四条（节选）　国家机关及其工作人员有下列违反本条例规定情形之一的，由市、县（市、区）人民政府或者有关行政主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法追究行政责任：（一）未按照法定程序组织编制、修改保护规划和确定、调整保护名录的；（二）未按照法定程序或者未按照保护规划的要求履行审批职责的；
按引导语核对前两项的归属
-/
def check_1ee4ce11d046_24 : Rule :=
  ⟨"国家机关及其工作人员有下列违反本条例规定情形之一的，由市、县（市、区）人民政府或者有关行政主管部门责令其改正，对直接负责的主管人员和其他直接责任人员，依法追究行政责任", .member, "未按照法定程序组织编制、修改保护规划和确定、调整保护名录的", "未按照法定程序或者未按照保护规划的要求履行审批职责的"⟩
theorem rule_1ee4ce11d046_24 (e : Evidence) (i : Position) :
    review check_1ee4ce11d046_24 e i = .listed ↔
    e.applies check_1ee4ce11d046_24 i (words check_1ee4ce11d046_24 i) = .yes ∧
    e.fact check_1ee4ce11d046_24 i (words check_1ee4ce11d046_24 i) = .yes :=
  positive_iff check_1ee4ce11d046_24 e i
example : tests check_1ee4ce11d046_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
