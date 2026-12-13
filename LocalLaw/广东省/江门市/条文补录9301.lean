import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第十九条（节选）　商务、农业农村、人力资源社会保障、文化和旅游、侨务等主管部门应当组织和引导企业、个人开展下列活动，促进侨乡广府菜跨区域发展：（一）举办或者参加国内外美食博览会、美食节以及名师、名厨交流会等活动，促进侨乡广府菜饮食文化与国内外饮食文化交流互鉴；（二）举办或者参加国内外技艺研讨、厨艺展示、技能竞赛、菜品展销等活动，促进侨乡广府菜文化宣传与交流；（三）开发网络适销商品，对接电商平台，设立侨乡广府菜线上销售专区，建立境内和境外销售网络，面向海内外销售和推广侨乡广府菜以及相关预制菜、本土食材、伴手礼；（四）发展市外直营、加盟、特许经营或者与海外社团组织、中餐馆联合等方式，实现跨区域或者跨境发展；（五）在景区、车站、码头、机场以及高速公路服务区等场所，依法设置户外广告、展销厅和餐饮店，广泛宣传侨乡广府菜；（六）其他交流活动。
按项核对办理要求
-/
def check_a0ddec8975c2_19 : Rule :=
  ⟨"商务、农业农村、人力资源社会保障、文化和旅游、侨务等主管部门应当组织和引导企业、个人开展下列活动，促进侨乡广府菜跨区域发展：", .duty, ["举办或者参加国内外美食博览会、美食节以及名师、名厨交流会等活动，促进侨乡广府菜饮食文化与国内外饮食文化交流互鉴", "举办或者参加国内外技艺研讨、厨艺展示、技能竞赛、菜品展销等活动，促进侨乡广府菜文化宣传与交流", "开发网络适销商品，对接电商平台，设立侨乡广府菜线上销售专区，建立境内和境外销售网络，面向海内外销售和推广侨乡广府菜以及相关预制菜、本土食材、伴手礼", "发展市外直营、加盟、特许经营或者与海外社团组织、中餐馆联合等方式，实现跨区域或者跨境发展", "在景区、车站、码头、机场以及高速公路服务区等场所，依法设置户外广告、展销厅和餐饮店，广泛宣传侨乡广府菜", "其他交流活动"]⟩
theorem rule_a0ddec8975c2_19 (i : Nat) (e : Evidence) :
    review check_a0ddec8975c2_19 i e = positive check_a0ddec8975c2_19.mode ↔
    e.scope check_a0ddec8975c2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0ddec8975c2_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0ddec8975c2_19 i e
example : tests check_a0ddec8975c2_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_3fd52927ae36_23 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_3fd52927ae36_23 (i : Nat) (e : Evidence) :
    review check_3fd52927ae36_23 i e = positive check_3fd52927ae36_23.mode ↔
    e.scope check_3fd52927ae36_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fd52927ae36_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3fd52927ae36_23 i e
example : tests check_3fd52927ae36_23 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十六条（节选）　下列事项由常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的；（二）市人民代表大会授权常务委员会作出规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_3fd52927ae36_36 : Rule :=
  ⟨"下列事项由常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的", "市人民代表大会授权常务委员会作出规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_3fd52927ae36_36 (i : Nat) (e : Evidence) :
    review check_3fd52927ae36_36 i e = positive check_3fd52927ae36_36.mode ↔
    e.scope check_3fd52927ae36_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fd52927ae36_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3fd52927ae36_36 i e
example : tests check_3fd52927ae36_36 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第十二条（节选）　下列山体应当纳入市区山体保护规划予以保护：（一）自然保护地范围内的山体；（二）饮用水水源保护区内的山体；（三）历史文化街区、历史文化名镇、历史文化名村、名胜古迹、地质地貌遗迹、不可移动文物保护范围及市人民政府核定公布的地下文物埋藏区内的山体；（四）公益林和天然林范围内的山体；（五）国土空间规划、生态环境规划确定保护的山体；（六）经评估确定应当保护的其他山体。
按项核对办理要求
-/
def check_9579775e6cac_12 : Rule :=
  ⟨"下列山体应当纳入市区山体保护规划予以保护：", .duty, ["自然保护地范围内的山体", "饮用水水源保护区内的山体", "历史文化街区、历史文化名镇、历史文化名村、名胜古迹、地质地貌遗迹、不可移动文物保护范围及市人民政府核定公布的地下文物埋藏区内的山体", "公益林和天然林范围内的山体", "国土空间规划、生态环境规划确定保护的山体", "经评估确定应当保护的其他山体"]⟩
theorem rule_9579775e6cac_12 (i : Nat) (e : Evidence) :
    review check_9579775e6cac_12 i e = positive check_9579775e6cac_12.mode ↔
    e.scope check_9579775e6cac_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9579775e6cac_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9579775e6cac_12 i e
example : tests check_9579775e6cac_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第十八条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当符合下列扬尘污染防治要求：（一）采取密闭措施防止物料遗撒造成扬尘污染。（二）依法安装、使用符合国家标准的卫星定位装置、行驶记录仪，并按照规定的路线和时间行驶。
按项核对办理要求
-/
def check_03891d383d89_18 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当符合下列扬尘污染防治要求：", .duty, ["采取密闭措施防止物料遗撒造成扬尘污染", "依法安装、使用符合国家标准的卫星定位装置、行驶记录仪，并按照规定的路线和时间行驶"]⟩
theorem rule_03891d383d89_18 (i : Nat) (e : Evidence) :
    review check_03891d383d89_18 i e = positive check_03891d383d89_18.mode ↔
    e.scope check_03891d383d89_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_03891d383d89_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_03891d383d89_18 i e
example : tests check_03891d383d89_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十四条（节选）　在乡村文明方面，自觉遵守下列规定：（一）遵守村规民约，树立文明乡风、淳朴民风。（二）邻里之间和睦相处，依法、友善处理矛盾纠纷。（三）保持房前屋后整洁卫生，按规定圈养家禽家畜，及时清理畜禽粪便。（四）爱护文化、娱乐、体育等公共设施。（五）不得在高速公路、国道、省道、县道上晾晒稻谷、柑皮等农作物、农产品或者堆放物品。（六）自觉保护古树名木、古民居、古村落等乡村人文和自然资源。（七）不得违规建造、改建房屋。（八）其他应当遵守的乡村文明行为规范。
按项核对办理规定
-/
def check_a3288ac936e8_24 : Rule :=
  ⟨"在乡村文明方面，自觉遵守下列规定：", .standard, ["遵守村规民约，树立文明乡风、淳朴民风", "邻里之间和睦相处，依法、友善处理矛盾纠纷", "保持房前屋后整洁卫生，按规定圈养家禽家畜，及时清理畜禽粪便", "爱护文化、娱乐、体育等公共设施", "不得在高速公路、国道、省道、县道上晾晒稻谷、柑皮等农作物、农产品或者堆放物品", "自觉保护古树名木、古民居、古村落等乡村人文和自然资源", "不得违规建造、改建房屋", "其他应当遵守的乡村文明行为规范"]⟩
theorem rule_a3288ac936e8_24 (i : Nat) (e : Evidence) :
    review check_a3288ac936e8_24 i e = positive check_a3288ac936e8_24.mode ↔
    e.scope check_a3288ac936e8_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3288ac936e8_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3288ac936e8_24 i e
example : tests check_a3288ac936e8_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十六条（节选）　崇尚健康饮食，反对餐饮浪费，倡导下列文明行为：（一）聚餐使用公筷公勺，优先实行分餐制。（二）餐饮经营者应当主动提示适量点餐，打包剩余食物。（三）在保证食品安全和质量的前提下，将临期食品捐赠给社会福利机构、慈善机构等公益性组织。（四）探索研发减少餐饮浪费的新途径、新方法、新业态，提高粮食和其他食材资源利用率。（五）举办婚丧祭贺等活动从简安排用餐。（六）其他健康饮食，反对餐饮浪费的文明行为规范。
按项核对政策支持
-/
def check_a3288ac936e8_26 : Rule :=
  ⟨"崇尚健康饮食，反对餐饮浪费，倡导下列文明行为：", .support, ["聚餐使用公筷公勺，优先实行分餐制", "餐饮经营者应当主动提示适量点餐，打包剩余食物", "在保证食品安全和质量的前提下，将临期食品捐赠给社会福利机构、慈善机构等公益性组织", "探索研发减少餐饮浪费的新途径、新方法、新业态，提高粮食和其他食材资源利用率", "举办婚丧祭贺等活动从简安排用餐", "其他健康饮食，反对餐饮浪费的文明行为规范"]⟩
theorem rule_a3288ac936e8_26 (i : Nat) (e : Evidence) :
    review check_a3288ac936e8_26 i e = positive check_a3288ac936e8_26.mode ↔
    e.scope check_a3288ac936e8_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3288ac936e8_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3288ac936e8_26 i e
example : tests check_a3288ac936e8_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十八条（节选）　崇尚绿色健康生活，倡导下列文明行为：（一）低碳生活，随手开关，节约水、电、气等资源。（二）绿色出行，优先选择步行、骑车或者乘坐公共交通工具。（三）使用环保产品，拒绝高污染、高环境风险产品。（四）拒绝过度包装，自觉使用绿色包装。（五）积极参与全民健身、全民阅读和爱国卫生等活动。（六）优先购买使用节能电器、节水器具等绿色产品。（七）优先使用可循环利用产品，减少使用一次性用品。（八）践行绿色殡葬，采用符合节地生态要求的安葬方式。（九）国家机关带头采购节能、节水、环保、再生等绿色产品，推进无纸化办公。（十）其他绿色健康生活文明行为规范。
按项核对政策支持
-/
def check_a3288ac936e8_28 : Rule :=
  ⟨"崇尚绿色健康生活，倡导下列文明行为：", .support, ["低碳生活，随手开关，节约水、电、气等资源", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具", "使用环保产品，拒绝高污染、高环境风险产品", "拒绝过度包装，自觉使用绿色包装", "积极参与全民健身、全民阅读和爱国卫生等活动", "优先购买使用节能电器、节水器具等绿色产品", "优先使用可循环利用产品，减少使用一次性用品", "践行绿色殡葬，采用符合节地生态要求的安葬方式", "国家机关带头采购节能、节水、环保、再生等绿色产品，推进无纸化办公", "其他绿色健康生活文明行为规范"]⟩
theorem rule_a3288ac936e8_28 (i : Nat) (e : Evidence) :
    review check_a3288ac936e8_28 i e = positive check_a3288ac936e8_28.mode ↔
    e.scope check_a3288ac936e8_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3288ac936e8_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3288ac936e8_28 i e
example : tests check_a3288ac936e8_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十九条（节选）　在维护学校秩序方面，自觉遵守下列规定：（一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚。（二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严。（三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为。（四）其他校园文明行为规范。
按项核对办理规定
-/
def check_a3288ac936e8_29 : Rule :=
  ⟨"在维护学校秩序方面，自觉遵守下列规定：", .standard, ["维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚", "教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严", "学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为", "其他校园文明行为规范"]⟩
theorem rule_a3288ac936e8_29 (i : Nat) (e : Evidence) :
    review check_a3288ac936e8_29 i e = positive check_a3288ac936e8_29.mode ↔
    e.scope check_a3288ac936e8_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3288ac936e8_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3288ac936e8_29 i e
example : tests check_a3288ac936e8_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十条（节选）　在家庭文明建设方面，自觉遵守下列规定：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务。（二）尊敬长辈，关心照料老年人，给予老年人精神慰藉。（三）未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范。（四）其他家庭文明行为规范。
按项核对办理规定
-/
def check_a3288ac936e8_30 : Rule :=
  ⟨"在家庭文明建设方面，自觉遵守下列规定：", .standard, ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", "未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范", "其他家庭文明行为规范"]⟩
theorem rule_a3288ac936e8_30 (i : Nat) (e : Evidence) :
    review check_a3288ac936e8_30 i e = positive check_a3288ac936e8_30.mode ↔
    e.scope check_a3288ac936e8_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3288ac936e8_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3288ac936e8_30 i e
example : tests check_a3288ac936e8_30 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
