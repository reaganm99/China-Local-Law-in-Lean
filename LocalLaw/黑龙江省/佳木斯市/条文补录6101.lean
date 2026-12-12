import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十八条（节选）　物业服务企业应当按照下列要求在物业管理区域内相应显著位置公开有关信息并及时更新：（一）在楼宇的大堂或者入口处张贴服务机构名称和服务电话；（二）在收费地点张贴企业营业执照，物业服务的内容和标准，收费的项目、标准和方式；
列举前两项分别核对
-/
def check_1e496df3e292_38 : Rule :=
  ⟨"物业服务企业应当按照下列要求在物业管理区域内相应显著位置公开有关信息并及时更新", .must, "在楼宇的大堂或者入口处张贴服务机构名称和服务电话", "在收费地点张贴企业营业执照，物业服务的内容和标准，收费的项目、标准和方式"⟩
theorem rule_1e496df3e292_38 (e : Evidence) (i : Position) :
    review check_1e496df3e292_38 e i = .fulfilled ↔
    e.applies check_1e496df3e292_38 i (words check_1e496df3e292_38 i) = .yes ∧
    e.fact check_1e496df3e292_38 i (words check_1e496df3e292_38 i) = .yes :=
  positive_iff check_1e496df3e292_38 e i
example : tests check_1e496df3e292_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
