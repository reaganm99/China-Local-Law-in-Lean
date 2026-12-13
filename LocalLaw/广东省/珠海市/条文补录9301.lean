import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第十七条（节选）　下列事项应当由市人民代表大会制定法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会的法定职责、议事程序作出具体规定的；（四）其他应当由市人民代表大会制定法规的。
按项核对办理要求
-/
def check_4bf95396d49a_17 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定法规：", .duty, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会的法定职责、议事程序作出具体规定的", "其他应当由市人民代表大会制定法规的"]⟩
theorem rule_4bf95396d49a_17 (i : Nat) (e : Evidence) :
    review check_4bf95396d49a_17 i e = positive check_4bf95396d49a_17.mode ↔
    e.scope check_4bf95396d49a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bf95396d49a_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4bf95396d49a_17 i e
example : tests check_4bf95396d49a_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十一条（节选）　各类地下管线的走向、位置、埋深应当综合规划，并按照下列原则实施：（一）地下管线的走向宜平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰；（二）同类管线原则上应当合并建设，架空线路应当逐步进入地下进行建设；（三）新建管线避让已建成的管线，临时管线避让永久管线，非主要管线避让主要管线，小管道避让大管道，压力管道避让重力管道，可弯曲的管道避让不宜弯曲的管道；（四）地下管线埋设的深度和各类管线的水平间距、垂直间距以及与建筑物、构筑物、树木等的间距，按照国家有关技术标准执行。
按项核对办理要求
-/
def check_e5f1db6603dc_11 : Rule :=
  ⟨"各类地下管线的走向、位置、埋深应当综合规划，并按照下列原则实施：", .duty, ["地下管线的走向宜平行于规划道路中心线，并与地下隐蔽性工程相协调，避免交叉和互相干扰", "同类管线原则上应当合并建设，架空线路应当逐步进入地下进行建设", "新建管线避让已建成的管线，临时管线避让永久管线，非主要管线避让主要管线，小管道避让大管道，压力管道避让重力管道，可弯曲的管道避让不宜弯曲的管道", "地下管线埋设的深度和各类管线的水平间距、垂直间距以及与建筑物、构筑物、树木等的间距，按照国家有关技术标准执行"]⟩
theorem rule_e5f1db6603dc_11 (i : Nat) (e : Evidence) :
    review check_e5f1db6603dc_11 i e = positive check_e5f1db6603dc_11.mode ↔
    e.scope check_e5f1db6603dc_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5f1db6603dc_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e5f1db6603dc_11 i e
example : tests check_e5f1db6603dc_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十二条（节选）　践行健康文明、绿色环保的生活方式，倡导下列行为：（一）合理点餐，适量取餐，提倡“光盘”行动、剩饭剩菜打包；（二）聚餐时提倡分餐制，使用公筷公勺，礼仪活动从简用餐；（三）低碳生活，节约使用水、电、气等资源，提倡购买和使用节能、节水和可循环利用的产品，减少使用一次性用品；（四）绿色出行，提倡使用公共交通工具和共享自行车、汽车；（五）培养良好的健身和阅读习惯；（六）其他节俭、健康、环保的生活方式和行为。
按项核对政策支持
-/
def check_a7368e6db50d_22 : Rule :=
  ⟨"践行健康文明、绿色环保的生活方式，倡导下列行为：", .support, ["合理点餐，适量取餐，提倡“光盘”行动、剩饭剩菜打包", "聚餐时提倡分餐制，使用公筷公勺，礼仪活动从简用餐", "低碳生活，节约使用水、电、气等资源，提倡购买和使用节能、节水和可循环利用的产品，减少使用一次性用品", "绿色出行，提倡使用公共交通工具和共享自行车、汽车", "培养良好的健身和阅读习惯", "其他节俭、健康、环保的生活方式和行为"]⟩
theorem rule_a7368e6db50d_22 (i : Nat) (e : Evidence) :
    review check_a7368e6db50d_22 i e = positive check_a7368e6db50d_22.mode ↔
    e.scope check_a7368e6db50d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a7368e6db50d_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a7368e6db50d_22 i e
example : tests check_a7368e6db50d_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
