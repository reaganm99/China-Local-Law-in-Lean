import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十九条（节选）　单位或者个人进行下列活动，应当提供专利权有效证明：（一）组织标注专利标记的商品进入商场、超市等市场销售的；（二）组织推广专利技术的；
列举前两项分别核对
-/
def check_a1bbd7e17e95_29 : Rule :=
  ⟨"单位或者个人进行下列活动，应当提供专利权有效证明", .must, "组织标注专利标记的商品进入商场、超市等市场销售的", "组织推广专利技术的"⟩
theorem rule_a1bbd7e17e95_29 (e : Evidence) (i : Position) :
    review check_a1bbd7e17e95_29 e i = .fulfilled ↔
    e.applies check_a1bbd7e17e95_29 i (words check_a1bbd7e17e95_29 i) = .yes ∧
    e.fact check_a1bbd7e17e95_29 i (words check_a1bbd7e17e95_29 i) = .yes :=
  positive_iff check_a1bbd7e17e95_29 e i
example : tests check_a1bbd7e17e95_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第八条（节选）　市、县（市、区）人民政府司法行政部门主管本行政区域内的法制宣传教育工作，其主要职责：（一）贯彻执行国家和本省有关法制宣传教育的法律、法规、决议、决定等；（二）制定本行政区域内的法制宣传教育规划和年度计划，并组织实施；
列举前两项归类核对
-/
def check_745bc3093c10_8 : Rule :=
  ⟨"市、县（市、区）人民政府司法行政部门主管本行政区域内的法制宣传教育工作，其主要职责", .member, "贯彻执行国家和本省有关法制宣传教育的法律、法规、决议、决定等", "制定本行政区域内的法制宣传教育规划和年度计划，并组织实施"⟩
theorem rule_745bc3093c10_8 (e : Evidence) (i : Position) :
    review check_745bc3093c10_8 e i = .listed ↔
    e.applies check_745bc3093c10_8 i (words check_745bc3093c10_8 i) = .yes ∧
    e.fact check_745bc3093c10_8 i (words check_745bc3093c10_8 i) = .yes :=
  positive_iff check_745bc3093c10_8 e i
example : tests check_745bc3093c10_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第三十三条（节选）　河道管理机构应当按照下列要求做好公园的河道水面管理：（一）及时打捞水面漂浮物，保持公园内河道水体水面整洁；（二）按照相关标准做好河道水面工程和附属设施的养护管理、维修更新和控制运用，保证正常使用；
列举前两项分别核对
-/
def check_2c8faa8e105d_33 : Rule :=
  ⟨"河道管理机构应当按照下列要求做好公园的河道水面管理", .must, "及时打捞水面漂浮物，保持公园内河道水体水面整洁", "按照相关标准做好河道水面工程和附属设施的养护管理、维修更新和控制运用，保证正常使用"⟩
theorem rule_2c8faa8e105d_33 (e : Evidence) (i : Position) :
    review check_2c8faa8e105d_33 e i = .fulfilled ↔
    e.applies check_2c8faa8e105d_33 i (words check_2c8faa8e105d_33 i) = .yes ∧
    e.fact check_2c8faa8e105d_33 i (words check_2c8faa8e105d_33 i) = .yes :=
  positive_iff check_2c8faa8e105d_33 e i
example : tests check_2c8faa8e105d_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
