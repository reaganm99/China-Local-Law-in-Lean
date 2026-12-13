import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二十七条（节选）　市、城区人民政府及其负有品清湖生态环境保护管理职能的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对投诉举报人的信息未予以保密，致使投诉举报人的合法权益受到损害的；（二）发现违反本条例规定的违法行为，不予查处的；
按引导语核对前两项的归属
-/
def check_413127287423_27 : Rule :=
  ⟨"市、城区人民政府及其负有品清湖生态环境保护管理职能的部门有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对投诉举报人的信息未予以保密，致使投诉举报人的合法权益受到损害的", "发现违反本条例规定的违法行为，不予查处的"⟩
theorem rule_413127287423_27 (e : Evidence) (i : Position) :
    review check_413127287423_27 e i = .listed ↔
    e.applies check_413127287423_27 i (words check_413127287423_27 i) = .yes ∧
    e.fact check_413127287423_27 i (words check_413127287423_27 i) = .yes :=
  positive_iff check_413127287423_27 e i
example : tests check_413127287423_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第四十条（节选）　在城市管理过程中，有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》进行处理；构成犯罪的，依法追究刑事责任：（一）围堵行政执法机构，围堵、伤害执法人员的；（二）抢夺、损毁扣押物品的；
按引导语核对前两项的归属
-/
def check_a24f30ef88c4_40 : Rule :=
  ⟨"在城市管理过程中，有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》进行处理；构成犯罪的，依法追究刑事责任", .member, "围堵行政执法机构，围堵、伤害执法人员的", "抢夺、损毁扣押物品的"⟩
theorem rule_a24f30ef88c4_40 (e : Evidence) (i : Position) :
    review check_a24f30ef88c4_40 e i = .listed ↔
    e.applies check_a24f30ef88c4_40 i (words check_a24f30ef88c4_40 i) = .yes ∧
    e.fact check_a24f30ef88c4_40 i (words check_a24f30ef88c4_40 i) = .yes :=
  positive_iff check_a24f30ef88c4_40 e i
example : tests check_a24f30ef88c4_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《汕尾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5
原文节选
第二十四条（节选）　弘扬社会正气，鼓励和支持下列文明行为：（一）扶贫济困、救孤赈灾、助残优抚、助学恤病、义演义诊、关爱特殊群体等慈善公益活动；（二）文化教育、生态环保、体育赛事、社区服务、社会治理等志愿服务活动；
按引导语核对前两项的归属
-/
def check_91b5f1221b2f_24 : Rule :=
  ⟨"弘扬社会正气，鼓励和支持下列文明行为", .member, "扶贫济困、救孤赈灾、助残优抚、助学恤病、义演义诊、关爱特殊群体等慈善公益活动", "文化教育、生态环保、体育赛事、社区服务、社会治理等志愿服务活动"⟩
theorem rule_91b5f1221b2f_24 (e : Evidence) (i : Position) :
    review check_91b5f1221b2f_24 e i = .listed ↔
    e.applies check_91b5f1221b2f_24 i (words check_91b5f1221b2f_24 i) = .yes ∧
    e.fact check_91b5f1221b2f_24 i (words check_91b5f1221b2f_24 i) = .yes :=
  positive_iff check_91b5f1221b2f_24 e i
example : tests check_91b5f1221b2f_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
