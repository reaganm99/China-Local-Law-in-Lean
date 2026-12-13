import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第二十四条（节选）　禁止携带犬只进入下列场所：（一）党政机关、公共服务办事大厅；（二）托幼机构、中小学校、公园、医院、商场、宾馆、饭店等人员密集场所；
按引导语核对前两项禁止事项
-/
def check_f11c667e11e8_24 : Rule :=
  ⟨"禁止携带犬只进入下列场所", .ban, "党政机关、公共服务办事大厅", "托幼机构、中小学校、公园、医院、商场、宾馆、饭店等人员密集场所"⟩
theorem rule_f11c667e11e8_24 (e : Evidence) (i : Position) :
    review check_f11c667e11e8_24 e i = .prohibited ↔
    e.applies check_f11c667e11e8_24 i (words check_f11c667e11e8_24 i) = .yes ∧
    e.fact check_f11c667e11e8_24 i (words check_f11c667e11e8_24 i) = .yes :=
  positive_iff check_f11c667e11e8_24 e i
example : tests check_f11c667e11e8_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《晋中市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e
原文节选
第十五条（节选）　极端天气预警信息发布后，市、县（市、区）人民政府根据极端天气强度和可能造成的危害，采取下列应对措施：（一）立即启动应急响应；（二）加密极端天气监测，组织有关部门、单位、专家会商研判，及时发布有关灾害防范避险提示；
按引导语核对前两项的归属
-/
def check_1c19816269e7_15 : Rule :=
  ⟨"极端天气预警信息发布后，市、县（市、区）人民政府根据极端天气强度和可能造成的危害，采取下列应对措施", .member, "立即启动应急响应", "加密极端天气监测，组织有关部门、单位、专家会商研判，及时发布有关灾害防范避险提示"⟩
theorem rule_1c19816269e7_15 (e : Evidence) (i : Position) :
    review check_1c19816269e7_15 e i = .listed ↔
    e.applies check_1c19816269e7_15 i (words check_1c19816269e7_15 i) = .yes ∧
    e.fact check_1c19816269e7_15 i (words check_1c19816269e7_15 i) = .yes :=
  positive_iff check_1c19816269e7_15 e i
example : tests check_1c19816269e7_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文节选
第三十六条（节选）　本条例中下列用语的含义是：（一）高污染燃料，指国务院生态环境主管部门确定的高污染燃料目录界定的燃料或物质。（二）民用清洁燃料煤炭，指含硫量小于等于1％、灰分小于等于16％的并符合环保要求的煤炭及其制品。
按引导语核对前两项的归属
-/
def check_dd849316cd96_36 : Rule :=
  ⟨"本条例中下列用语的含义是", .member, "高污染燃料，指国务院生态环境主管部门确定的高污染燃料目录界定的燃料或物质", "民用清洁燃料煤炭，指含硫量小于等于1％、灰分小于等于16％的并符合环保要求的煤炭及其制品"⟩
theorem rule_dd849316cd96_36 (e : Evidence) (i : Position) :
    review check_dd849316cd96_36 e i = .listed ↔
    e.applies check_dd849316cd96_36 i (words check_dd849316cd96_36 i) = .yes ∧
    e.fact check_dd849316cd96_36 i (words check_dd849316cd96_36 i) = .yes :=
  positive_iff check_dd849316cd96_36 e i
example : tests check_dd849316cd96_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十三条（节选）　管理责任人应当履行下列管理责任：（一）建立生活垃圾分类投放日常管理制度，并公告生活垃圾的投放时间、地点、方式以及管理责任人信息等；（二）开展生活垃圾分类知识宣传，对单位和个人生活垃圾分类投放进行指导、检查、监督；
按引导语核对前两项义务
-/
def check_9dc24a9dc065_13 : Rule :=
  ⟨"管理责任人应当履行下列管理责任", .must, "建立生活垃圾分类投放日常管理制度，并公告生活垃圾的投放时间、地点、方式以及管理责任人信息等", "开展生活垃圾分类知识宣传，对单位和个人生活垃圾分类投放进行指导、检查、监督"⟩
theorem rule_9dc24a9dc065_13 (e : Evidence) (i : Position) :
    review check_9dc24a9dc065_13 e i = .fulfilled ↔
    e.applies check_9dc24a9dc065_13 i (words check_9dc24a9dc065_13 i) = .yes ∧
    e.fact check_9dc24a9dc065_13 i (words check_9dc24a9dc065_13 i) = .yes :=
  positive_iff check_9dc24a9dc065_13 e i
example : tests check_9dc24a9dc065_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第三十二条（节选）　本条例中下列用语的含义：（一）可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等。（二）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾。
按引导语核对前两项的归属
-/
def check_9dc24a9dc065_32 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "可回收物，是指适宜回收利用的生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等", "厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾"⟩
theorem rule_9dc24a9dc065_32 (e : Evidence) (i : Position) :
    review check_9dc24a9dc065_32 e i = .listed ↔
    e.applies check_9dc24a9dc065_32 i (words check_9dc24a9dc065_32 i) = .yes ∧
    e.fact check_9dc24a9dc065_32 i (words check_9dc24a9dc065_32 i) = .yes :=
  positive_iff check_9dc24a9dc065_32 e i
example : tests check_9dc24a9dc065_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
