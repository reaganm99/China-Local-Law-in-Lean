import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十一条（节选）　以出让方式取得土地使用权的，建设单位和个人申请在控制性详细规划规定的可兼容用地性质范围之内调整用地性质，或者申请在控制性详细规划规定的容积率指标范围之内调整容积率的，按照下列程序办理：（一）建设单位和个人向城乡规划主管部门提出书面申请报告，说明调整的理由并附拟调整方案。调整方案应表明调整前后的用地总平面布局方案、主要经济技术指标、建筑空间环境、与周围用地和建筑的关系、交通影响评价等内容；（二）城乡规划主管部门对调整申请报告和调整方案，审查同意受理的，应当组织召开专家论证会，邀请专家对调整的必要性、合理性进行技术论证，提出专家论证意见；
按引导语核对前两项的归属
-/
def check_9565b474d907_31 : Rule :=
  ⟨"以出让方式取得土地使用权的，建设单位和个人申请在控制性详细规划规定的可兼容用地性质范围之内调整用地性质，或者申请在控制性详细规划规定的容积率指标范围之内调整容积率的，按照下列程序办理", .member, "建设单位和个人向城乡规划主管部门提出书面申请报告，说明调整的理由并附拟调整方案。调整方案应表明调整前后的用地总平面布局方案、主要经济技术指标、建筑空间环境、与周围用地和建筑的关系、交通影响评价等内容", "城乡规划主管部门对调整申请报告和调整方案，审查同意受理的，应当组织召开专家论证会，邀请专家对调整的必要性、合理性进行技术论证，提出专家论证意见"⟩
theorem rule_9565b474d907_31 (e : Evidence) (i : Position) :
    review check_9565b474d907_31 e i = .listed ↔
    e.applies check_9565b474d907_31 i (words check_9565b474d907_31 i) = .yes ∧
    e.fact check_9565b474d907_31 i (words check_9565b474d907_31 i) = .yes :=
  positive_iff check_9565b474d907_31 e i
example : tests check_9565b474d907_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十条（节选）　鼓励下列行为：（一）慈善公益；（二）扶贫济困；
按引导语核对前两项的归属
-/
def check_a34fb5399ec2_10 : Rule :=
  ⟨"鼓励下列行为", .member, "慈善公益", "扶贫济困"⟩
theorem rule_a34fb5399ec2_10 (e : Evidence) (i : Position) :
    review check_a34fb5399ec2_10 e i = .listed ↔
    e.applies check_a34fb5399ec2_10 i (words check_a34fb5399ec2_10 i) = .yes ∧
    e.fact check_a34fb5399ec2_10 i (words check_a34fb5399ec2_10 i) = .yes :=
  positive_iff check_a34fb5399ec2_10 e i
example : tests check_a34fb5399ec2_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十四条（节选）　生态环境主管部门或者其他有关主管部门应当通过政府和本部门的网站或者其他便于公众知晓的方式，定期公开下列信息：（一）水生态环境质量；（二）各级河长、湖长名单以及联系方式；
按引导语核对前两项的归属
-/
def check_0556c9396557_14 : Rule :=
  ⟨"生态环境主管部门或者其他有关主管部门应当通过政府和本部门的网站或者其他便于公众知晓的方式，定期公开下列信息", .member, "水生态环境质量", "各级河长、湖长名单以及联系方式"⟩
theorem rule_0556c9396557_14 (e : Evidence) (i : Position) :
    review check_0556c9396557_14 e i = .listed ↔
    e.applies check_0556c9396557_14 i (words check_0556c9396557_14 i) = .yes ∧
    e.fact check_0556c9396557_14 i (words check_0556c9396557_14 i) = .yes :=
  positive_iff check_0556c9396557_14 e i
example : tests check_0556c9396557_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第十九条（节选）　物业服务人服务内容主要包括下列事项：（一）物业共用部位、共用设施设备的使用、管理和维护；（二）公共绿化的维护；
按引导语核对前两项的归属
-/
def check_1eda1e2d04f7_19 : Rule :=
  ⟨"物业服务人服务内容主要包括下列事项", .member, "物业共用部位、共用设施设备的使用、管理和维护", "公共绿化的维护"⟩
theorem rule_1eda1e2d04f7_19 (e : Evidence) (i : Position) :
    review check_1eda1e2d04f7_19 e i = .listed ↔
    e.applies check_1eda1e2d04f7_19 i (words check_1eda1e2d04f7_19 i) = .yes ∧
    e.fact check_1eda1e2d04f7_19 i (words check_1eda1e2d04f7_19 i) = .yes :=
  positive_iff check_1eda1e2d04f7_19 e i
example : tests check_1eda1e2d04f7_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
