import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四十三条（节选）　劳动和社会保障行政部门及其工作人员有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对侵害劳动者合法工资权益行为的举报、投诉不依法处理或者故意拖延查处的；（二）泄露用人单位的商业秘密或者有关保密资料的；
按引导语核对前两项的归属
-/
def check_6a04c9e59538_43 : Rule :=
  ⟨"劳动和社会保障行政部门及其工作人员有下列行为之一，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对侵害劳动者合法工资权益行为的举报、投诉不依法处理或者故意拖延查处的", "泄露用人单位的商业秘密或者有关保密资料的"⟩
theorem rule_6a04c9e59538_43 (e : Evidence) (i : Position) :
    review check_6a04c9e59538_43 e i = .listed ↔
    e.applies check_6a04c9e59538_43 i (words check_6a04c9e59538_43 i) = .yes ∧
    e.fact check_6a04c9e59538_43 i (words check_6a04c9e59538_43 i) = .yes :=
  positive_iff check_6a04c9e59538_43 e i
example : tests check_6a04c9e59538_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第四十四条（节选）　下列费用不属于工资范围：（一）用人单位按照国家规定的福利项目支付给劳动者个人的福利费用；（二）劳动保护方面的费用；
按引导语核对前两项的归属
-/
def check_6a04c9e59538_44 : Rule :=
  ⟨"下列费用不属于工资范围", .member, "用人单位按照国家规定的福利项目支付给劳动者个人的福利费用", "劳动保护方面的费用"⟩
theorem rule_6a04c9e59538_44 (e : Evidence) (i : Position) :
    review check_6a04c9e59538_44 e i = .listed ↔
    e.applies check_6a04c9e59538_44 i (words check_6a04c9e59538_44 i) = .yes ∧
    e.fact check_6a04c9e59538_44 i (words check_6a04c9e59538_44 i) = .yes :=
  positive_iff check_6a04c9e59538_44 e i
example : tests check_6a04c9e59538_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十二条（节选）　市容环境卫生责任区的责任要求是：（一）按照规定设置环境卫生设施，并保持其整洁、完好；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土及其他废弃物；
按引导语核对前两项的归属
-/
def check_d60bbb56fa37_12 : Rule :=
  ⟨"市容环境卫生责任区的责任要求是", .member, "按照规定设置环境卫生设施，并保持其整洁、完好", "保持环境卫生整洁，无暴露垃圾、粪便、污水、渣土及其他废弃物"⟩
theorem rule_d60bbb56fa37_12 (e : Evidence) (i : Position) :
    review check_d60bbb56fa37_12 e i = .listed ↔
    e.applies check_d60bbb56fa37_12 i (words check_d60bbb56fa37_12 i) = .yes ∧
    e.fact check_d60bbb56fa37_12 i (words check_d60bbb56fa37_12 i) = .yes :=
  positive_iff check_d60bbb56fa37_12 e i
example : tests check_d60bbb56fa37_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
