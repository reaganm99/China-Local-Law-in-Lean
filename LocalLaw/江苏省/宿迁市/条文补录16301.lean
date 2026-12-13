import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十五条（节选）　本条例中有关专业用语的含义：（一）专有部分，是指门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位；（二）专有设备，是指门户（户表）以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表设备等；
按引导语核对前两项的归属
-/
def check_9df7081475d8_85 : Rule :=
  ⟨"本条例中有关专业用语的含义", .member, "专有部分，是指门户以内的房间、厨房、卫生间、阳台、天井、庭院以及室内墙面等部位", "专有设备，是指门户（户表）以内，业主自用的门窗、卫生洁具和通向总管的供水、排水、燃气管道、电线以及水、电、气户表设备等"⟩
theorem rule_9df7081475d8_85 (e : Evidence) (i : Position) :
    review check_9df7081475d8_85 e i = .listed ↔
    e.applies check_9df7081475d8_85 i (words check_9df7081475d8_85 i) = .yes ∧
    e.fact check_9df7081475d8_85 i (words check_9df7081475d8_85 i) = .yes :=
  positive_iff check_9df7081475d8_85 e i
example : tests check_9df7081475d8_85 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十条（节选）　农贸市场建设规范应当对下列事项作出规定：（一）食品检测、消防安全、停车场、公共厕所、垃圾分类收集、污水油烟处理、水电气等设备设施的建设标准；（二）按照商品种类划定场内鲜、活、生、熟、干、湿等功能交易区的布局；
按引导语核对前两项的归属
-/
def check_713f456be461_10 : Rule :=
  ⟨"农贸市场建设规范应当对下列事项作出规定", .member, "食品检测、消防安全、停车场、公共厕所、垃圾分类收集、污水油烟处理、水电气等设备设施的建设标准", "按照商品种类划定场内鲜、活、生、熟、干、湿等功能交易区的布局"⟩
theorem rule_713f456be461_10 (e : Evidence) (i : Position) :
    review check_713f456be461_10 e i = .listed ↔
    e.applies check_713f456be461_10 i (words check_713f456be461_10 i) = .yes ∧
    e.fact check_713f456be461_10 i (words check_713f456be461_10 i) = .yes :=
  positive_iff check_713f456be461_10 e i
example : tests check_713f456be461_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第二十三条（节选）　工业和信息化部门应当履行下列工业固体废物污染环境防治职责：（一）组织研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的先进生产工艺和设备；（二）组织落实限期淘汰产生严重污染环境的工业固体废物的落后生产工艺、设备；
按引导语核对前两项义务
-/
def check_ba91a7143633_23 : Rule :=
  ⟨"工业和信息化部门应当履行下列工业固体废物污染环境防治职责", .must, "组织研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的先进生产工艺和设备", "组织落实限期淘汰产生严重污染环境的工业固体废物的落后生产工艺、设备"⟩
theorem rule_ba91a7143633_23 (e : Evidence) (i : Position) :
    review check_ba91a7143633_23 e i = .fulfilled ↔
    e.applies check_ba91a7143633_23 i (words check_ba91a7143633_23 i) = .yes ∧
    e.fact check_ba91a7143633_23 i (words check_ba91a7143633_23 i) = .yes :=
  positive_iff check_ba91a7143633_23 e i
example : tests check_ba91a7143633_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第十条（节选）　建设工程施工应当符合下列规定：（一）按照规范要求在施工工地周围设置硬质围挡或者围墙。（二）对裸露的地面、堆放的砂石、开挖和回填的土方、尚未清运的建筑垃圾和废弃物料等，覆盖防尘布或者密闭式防尘网，但施工工艺和技术规范要求裸露的地面除外。
按引导语核对前两项义务
-/
def check_b1c05b6a9296_10 : Rule :=
  ⟨"建设工程施工应当符合下列规定", .must, "按照规范要求在施工工地周围设置硬质围挡或者围墙", "对裸露的地面、堆放的砂石、开挖和回填的土方、尚未清运的建筑垃圾和废弃物料等，覆盖防尘布或者密闭式防尘网，但施工工艺和技术规范要求裸露的地面除外"⟩
theorem rule_b1c05b6a9296_10 (e : Evidence) (i : Position) :
    review check_b1c05b6a9296_10 e i = .fulfilled ↔
    e.applies check_b1c05b6a9296_10 i (words check_b1c05b6a9296_10 i) = .yes ∧
    e.fact check_b1c05b6a9296_10 i (words check_b1c05b6a9296_10 i) = .yes :=
  positive_iff check_b1c05b6a9296_10 e i
example : tests check_b1c05b6a9296_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第九条（节选）　倡导下列基本文明行为：（一）言行文明，遵守公共礼仪，衣着得体，举止端庄，不大声喧哗，不说粗话脏话；（二）餐饮文明，适量点餐、取餐，不食用野生动物，多人同桌就餐时使用公筷、推行分餐，饮酒、劝酒适度；
按引导语核对前两项的归属
-/
def check_8c9cd573149f_9 : Rule :=
  ⟨"倡导下列基本文明行为", .member, "言行文明，遵守公共礼仪，衣着得体，举止端庄，不大声喧哗，不说粗话脏话", "餐饮文明，适量点餐、取餐，不食用野生动物，多人同桌就餐时使用公筷、推行分餐，饮酒、劝酒适度"⟩
theorem rule_8c9cd573149f_9 (e : Evidence) (i : Position) :
    review check_8c9cd573149f_9 e i = .listed ↔
    e.applies check_8c9cd573149f_9 i (words check_8c9cd573149f_9 i) = .yes ∧
    e.fact check_8c9cd573149f_9 i (words check_8c9cd573149f_9 i) = .yes :=
  positive_iff check_8c9cd573149f_9 e i
example : tests check_8c9cd573149f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第十六条（节选）　禁止下列影响相关公共秩序的不文明行为：（一）在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂易滑落的物品；（二）在医疗场所、公共文化场所、学校（幼儿园）、网吧、公共交通工具、公共电梯间和其他禁止吸烟的公共场所内吸烟；
按引导语核对前两项禁止事项
-/
def check_8c9cd573149f_16 : Rule :=
  ⟨"禁止下列影响相关公共秩序的不文明行为", .ban, "在建筑物的阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂易滑落的物品", "在医疗场所、公共文化场所、学校（幼儿园）、网吧、公共交通工具、公共电梯间和其他禁止吸烟的公共场所内吸烟"⟩
theorem rule_8c9cd573149f_16 (e : Evidence) (i : Position) :
    review check_8c9cd573149f_16 e i = .prohibited ↔
    e.applies check_8c9cd573149f_16 i (words check_8c9cd573149f_16 i) = .yes ∧
    e.fact check_8c9cd573149f_16 i (words check_8c9cd573149f_16 i) = .yes :=
  positive_iff check_8c9cd573149f_16 e i
example : tests check_8c9cd573149f_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当根据农村地区灭火救援需要，采取下列火灾预防措施：（一）组织建设消防取水码头、取水口、消防水池等消防水源设施；（二）保障农村公路满足消防车通行要求，农村公路不能满足消防车通行要求的，依法组织或者协调相关部门及时维修、改造；
按引导语核对前两项义务
-/
def check_f98c956b8467_16 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当根据农村地区灭火救援需要，采取下列火灾预防措施", .must, "组织建设消防取水码头、取水口、消防水池等消防水源设施", "保障农村公路满足消防车通行要求，农村公路不能满足消防车通行要求的，依法组织或者协调相关部门及时维修、改造"⟩
theorem rule_f98c956b8467_16 (e : Evidence) (i : Position) :
    review check_f98c956b8467_16 e i = .fulfilled ↔
    e.applies check_f98c956b8467_16 i (words check_f98c956b8467_16 i) = .yes ∧
    e.fact check_f98c956b8467_16 i (words check_f98c956b8467_16 i) = .yes :=
  positive_iff check_f98c956b8467_16 e i
example : tests check_f98c956b8467_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
