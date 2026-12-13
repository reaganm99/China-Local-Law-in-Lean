import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十二条（节选）　市、县、区人民政府农业农村部门在二级保护区和准保护区内，应当开展下列工作，减少农业生产对水源的污染：（一）推进耕地向实施农业有机种植的组织和个人流转；（二）扶持传统农业生产向不使用农药，少使用化肥的无公害、绿色、有机生态农业生产转变；
按引导语核对前两项的归属
-/
def check_b376b9c9558a_22 : Rule :=
  ⟨"市、县、区人民政府农业农村部门在二级保护区和准保护区内，应当开展下列工作，减少农业生产对水源的污染", .member, "推进耕地向实施农业有机种植的组织和个人流转", "扶持传统农业生产向不使用农药，少使用化肥的无公害、绿色、有机生态农业生产转变"⟩
theorem rule_b376b9c9558a_22 (e : Evidence) (i : Position) :
    review check_b376b9c9558a_22 e i = .listed ↔
    e.applies check_b376b9c9558a_22 i (words check_b376b9c9558a_22 i) = .yes ∧
    e.fact check_b376b9c9558a_22 i (words check_b376b9c9558a_22 i) = .yes :=
  positive_iff check_b376b9c9558a_22 e i
example : tests check_b376b9c9558a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第二十三条（节选）　市、县、区人民政府以及保护区和准保护区所在地乡（镇）人民政府，应当开展下列工作，减少居民生活对水源的污染：（一）鼓励、支持居民建设沼气池，处理生活污水、人畜粪便、有机物垃圾，提供家庭能源；（二）帮助乡（镇）村屯建设生活污水集中处理设施及配套管网，集中处理生活污水，并可以按照国家规定，收取污水处理费，专项用于保证污水集中处理设施的正常运行；
按引导语核对前两项的归属
-/
def check_b376b9c9558a_23 : Rule :=
  ⟨"市、县、区人民政府以及保护区和准保护区所在地乡（镇）人民政府，应当开展下列工作，减少居民生活对水源的污染", .member, "鼓励、支持居民建设沼气池，处理生活污水、人畜粪便、有机物垃圾，提供家庭能源", "帮助乡（镇）村屯建设生活污水集中处理设施及配套管网，集中处理生活污水，并可以按照国家规定，收取污水处理费，专项用于保证污水集中处理设施的正常运行"⟩
theorem rule_b376b9c9558a_23 (e : Evidence) (i : Position) :
    review check_b376b9c9558a_23 e i = .listed ↔
    e.applies check_b376b9c9558a_23 i (words check_b376b9c9558a_23 i) = .yes ∧
    e.fact check_b376b9c9558a_23 i (words check_b376b9c9558a_23 i) = .yes :=
  positive_iff check_b376b9c9558a_23 e i
example : tests check_b376b9c9558a_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十四条（节选）　住宅房屋被征收人选择产权调换的，市、区人民政府应当按照以下办法结算差价：（一）被征收房屋的建筑面积与产权调换房屋建筑面积相等部分不结算差价；（二）被征收房屋建筑面积小于产权调换最小户型房屋建筑面积（多层楼房建筑面积45平方米；高层楼房建筑面积50平方米）的部分，按建筑工程质量安全成本指标结算差价，建筑工程质量安全成本指标按省住房和城乡建设厅公布的上年度标准执行；
按引导语核对前两项的归属
-/
def check_bd5c2bb2fe08_34 : Rule :=
  ⟨"住宅房屋被征收人选择产权调换的，市、区人民政府应当按照以下办法结算差价", .member, "被征收房屋的建筑面积与产权调换房屋建筑面积相等部分不结算差价", "被征收房屋建筑面积小于产权调换最小户型房屋建筑面积（多层楼房建筑面积45平方米；高层楼房建筑面积50平方米）的部分，按建筑工程质量安全成本指标结算差价，建筑工程质量安全成本指标按省住房和城乡建设厅公布的上年度标准执行"⟩
theorem rule_bd5c2bb2fe08_34 (e : Evidence) (i : Position) :
    review check_bd5c2bb2fe08_34 e i = .listed ↔
    e.applies check_bd5c2bb2fe08_34 i (words check_bd5c2bb2fe08_34 i) = .yes ∧
    e.fact check_bd5c2bb2fe08_34 i (words check_bd5c2bb2fe08_34 i) = .yes :=
  positive_iff check_bd5c2bb2fe08_34 e i
example : tests check_bd5c2bb2fe08_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
