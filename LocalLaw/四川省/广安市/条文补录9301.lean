import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十一条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）规定特别重大事项的；（二）规范市人民代表大会及其常务委员会立法活动的；（三）法律规定或者其他应当由市人民代表大会制定的。
按项核对地方立法事项
-/
def check_a86f31bf00d7_11 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["规定特别重大事项的", "规范市人民代表大会及其常务委员会立法活动的", "法律规定或者其他应当由市人民代表大会制定的"]⟩
theorem rule_a86f31bf00d7_11 (i : Nat) (e : Evidence) :
    review check_a86f31bf00d7_11 i e = positive check_a86f31bf00d7_11.mode ↔
    e.scope check_a86f31bf00d7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a86f31bf00d7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a86f31bf00d7_11 i e
example : tests check_a86f31bf00d7_11 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第十七条（节选）　在文明旅游方面，遵守下列规范：（一）尊重当地风俗习惯、文化传统和宗教信仰，尊重英雄人物和历史文化名人；（二）爱护文物古迹、风景名胜、花草树木、公共设施等旅游资源，维护景区环境卫生，不乱刻乱画、损毁旅游设施；（三）倡导旅游从业者使用普通话，服从行业管理，遵守自律公约，诚信经营，公平竞争，不欺客宰客；（四）倡导本地市民礼让外地游客，为外地游客停车、就餐等提供方便；（五）其他文明旅游行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_17 : Rule :=
  ⟨"在文明旅游方面，遵守下列规范：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰，尊重英雄人物和历史文化名人", "爱护文物古迹、风景名胜、花草树木、公共设施等旅游资源，维护景区环境卫生，不乱刻乱画、损毁旅游设施", "倡导旅游从业者使用普通话，服从行业管理，遵守自律公约，诚信经营，公平竞争，不欺客宰客", "倡导本地市民礼让外地游客，为外地游客停车、就餐等提供方便", "其他文明旅游行为规范"]⟩
theorem rule_f7999c9f8478_17 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_17 i e = positive check_f7999c9f8478_17.mode ↔
    e.scope check_f7999c9f8478_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_17 i e
example : tests check_f7999c9f8478_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第十八条（节选）　在文明观赏方面，遵守下列规范：（一）遵守观赏秩序，服从现场管理；（二）尊重参演、参赛、导览人员和其他观众，文明喝彩、助威；（三）爱护场馆设施、展品，维护场馆清洁卫生；（四）遵守关于拍照、录音、录像的规定；（五）其他文明观赏行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_18 : Rule :=
  ⟨"在文明观赏方面，遵守下列规范：", .standard, ["遵守观赏秩序，服从现场管理", "尊重参演、参赛、导览人员和其他观众，文明喝彩、助威", "爱护场馆设施、展品，维护场馆清洁卫生", "遵守关于拍照、录音、录像的规定", "其他文明观赏行为规范"]⟩
theorem rule_f7999c9f8478_18 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_18 i e = positive check_f7999c9f8478_18.mode ↔
    e.scope check_f7999c9f8478_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_18 i e
example : tests check_f7999c9f8478_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十条（节选）　在绿色健康生活方面，遵守下列规范：（一）节约水、电、气等公共资源，倡导使用节能环保和可循环利用的产品；（二）响应低碳生活，倡导优先选择步行、骑车或者乘坐公共交通工具出行；（三）积极参与全民阅读、全民健身活动；（四）崇尚科学，反对迷信，反对邪教；（五）倡导鲜花祭祀、网络祭祀等文明祭祀行为；（六）其他践行绿色健康生活的行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_20 : Rule :=
  ⟨"在绿色健康生活方面，遵守下列规范：", .standard, ["节约水、电、气等公共资源，倡导使用节能环保和可循环利用的产品", "响应低碳生活，倡导优先选择步行、骑车或者乘坐公共交通工具出行", "积极参与全民阅读、全民健身活动", "崇尚科学，反对迷信，反对邪教", "倡导鲜花祭祀、网络祭祀等文明祭祀行为", "其他践行绿色健康生活的行为规范"]⟩
theorem rule_f7999c9f8478_20 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_20 i e = positive check_f7999c9f8478_20.mode ↔
    e.scope check_f7999c9f8478_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_20 i e
example : tests check_f7999c9f8478_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十二条（节选）　在校园文明方面，遵守下列规范：（一）学校、家庭、社会相互配合，加强文明礼仪教育，培养优良校风、教风、学风，促进文明行为习惯养成；（二）遵守教师职业道德规范，不歧视、侮辱、体罚学生；（三）遵守学生守则，尊敬师长，不欺凌同学；（四）维护校园安宁，不聚众滋事，不扰乱教育教学秩序；（五）其他维护校园文明的行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_22 : Rule :=
  ⟨"在校园文明方面，遵守下列规范：", .standard, ["学校、家庭、社会相互配合，加强文明礼仪教育，培养优良校风、教风、学风，促进文明行为习惯养成", "遵守教师职业道德规范，不歧视、侮辱、体罚学生", "遵守学生守则，尊敬师长，不欺凌同学", "维护校园安宁，不聚众滋事，不扰乱教育教学秩序", "其他维护校园文明的行为规范"]⟩
theorem rule_f7999c9f8478_22 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_22 i e = positive check_f7999c9f8478_22.mode ↔
    e.scope check_f7999c9f8478_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_22 i e
example : tests check_f7999c9f8478_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十五条（节选）　在文明乡风方面，遵守下列规范：（一）邻里之间互帮互助、和谐相处；（二）倡导移风易俗，婚丧嫁娶不大操大办、反对人情攀比；（三）鼓励勤劳致富，反对好逸恶劳；（四）保持房前屋后、庭院内外、村庄道路卫生整洁，有序堆放机具、柴草等；（五）保持乡村公路畅通，不在公路上晾晒粮食、堆放建筑材料等物品；（六）积极响应改厕、改水、改圈、改厨，优化乡村人居环境；（七）规范处理乡村垃圾、污水、畜禽尸体和粪便，不露天焚烧农作物秸秆；（八）其他维护文明乡风的行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_25 : Rule :=
  ⟨"在文明乡风方面，遵守下列规范：", .standard, ["邻里之间互帮互助、和谐相处", "倡导移风易俗，婚丧嫁娶不大操大办、反对人情攀比", "鼓励勤劳致富，反对好逸恶劳", "保持房前屋后、庭院内外、村庄道路卫生整洁，有序堆放机具、柴草等", "保持乡村公路畅通，不在公路上晾晒粮食、堆放建筑材料等物品", "积极响应改厕、改水、改圈、改厨，优化乡村人居环境", "规范处理乡村垃圾、污水、畜禽尸体和粪便，不露天焚烧农作物秸秆", "其他维护文明乡风的行为规范"]⟩
theorem rule_f7999c9f8478_25 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_25 i e = positive check_f7999c9f8478_25.mode ↔
    e.scope check_f7999c9f8478_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_25 i e
example : tests check_f7999c9f8478_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第二十六条（节选）　在文明用餐方面，遵守下列规范：（一）珍惜粮食，节俭消费；（二）适量点餐、践行“光盘行动”；（三）使用公筷公勺、推行分餐制；（四）讲究用餐礼仪，不高声喧哗，不强行劝酒、灌酒；（五）餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，推行“小份制”，引导消费者合理点餐、适量取餐，不得设置最低消费；（六）其他文明用餐的行为规范。
按项核对办理规定
-/
def check_f7999c9f8478_26 : Rule :=
  ⟨"在文明用餐方面，遵守下列规范：", .standard, ["珍惜粮食，节俭消费", "适量点餐、践行“光盘行动”", "使用公筷公勺、推行分餐制", "讲究用餐礼仪，不高声喧哗，不强行劝酒、灌酒", "餐饮经营者在显著位置张贴或者摆放节约用餐、反对浪费等标识，推行“小份制”，引导消费者合理点餐、适量取餐，不得设置最低消费", "其他文明用餐的行为规范"]⟩
theorem rule_f7999c9f8478_26 (i : Nat) (e : Evidence) :
    review check_f7999c9f8478_26 i e = positive check_f7999c9f8478_26.mode ↔
    e.scope check_f7999c9f8478_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7999c9f8478_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7999c9f8478_26 i e
example : tests check_f7999c9f8478_26 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十四条（节选）　新建、改建、扩建建设项目应当按照下列要求配套建设海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、下沉式绿地、建筑雨落管断接等措施，提高积存、滞蓄和利用雨水能力；（二）道路与广场建设应当增强绿化对雨水的消纳功能，在非机动车道、人行道、露天停车场、广场等推广使用透水铺装，实现对雨水的收集、净化和利用；（三）公园与绿地建设应当进行汇水分析，统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、人工湿地、植被缓冲带等低影响开发措施，增强公园、绿地的城市海绵体功能；（四）工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施。
按项核对办理要求
-/
def check_5e4999fb96d6_14 : Rule :=
  ⟨"新建、改建、扩建建设项目应当按照下列要求配套建设海绵城市设施：", .duty, ["建筑与小区建设应当因地制宜采取屋顶绿化、下沉式绿地、建筑雨落管断接等措施，提高积存、滞蓄和利用雨水能力", "道路与广场建设应当增强绿化对雨水的消纳功能，在非机动车道、人行道、露天停车场、广场等推广使用透水铺装，实现对雨水的收集、净化和利用", "公园与绿地建设应当进行汇水分析，统筹考虑周边雨水消纳，因地制宜采用雨水花园、下沉式绿地、人工湿地、植被缓冲带等低影响开发措施，增强公园、绿地的城市海绵体功能", "工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_5e4999fb96d6_14 (i : Nat) (e : Evidence) :
    review check_5e4999fb96d6_14 i e = positive check_5e4999fb96d6_14.mode ↔
    e.scope check_5e4999fb96d6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e4999fb96d6_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5e4999fb96d6_14 i e
example : tests check_5e4999fb96d6_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十五条（节选）　市、县级人民政府住房城乡建设、交通运输、水务等部门应当按照管理权限，组织专家对下列建设项目初步设计方案的海绵城市建设内容进行论证，提出海绵城市建设意见：（一）对排水流域影响重大的河、湖、渠、湿地、公园、广场、绿地等建设项目；（二）对自然生态、地形地貌影响较大的建设项目；（三）根据海绵城市建设要求需要进行专家论证的其他建设项目。
按项核对办理要求
-/
def check_5e4999fb96d6_15 : Rule :=
  ⟨"市、县级人民政府住房城乡建设、交通运输、水务等部门应当按照管理权限，组织专家对下列建设项目初步设计方案的海绵城市建设内容进行论证，提出海绵城市建设意见：", .duty, ["对排水流域影响重大的河、湖、渠、湿地、公园、广场、绿地等建设项目", "对自然生态、地形地貌影响较大的建设项目", "根据海绵城市建设要求需要进行专家论证的其他建设项目"]⟩
theorem rule_5e4999fb96d6_15 (i : Nat) (e : Evidence) :
    review check_5e4999fb96d6_15 i e = positive check_5e4999fb96d6_15.mode ↔
    e.scope check_5e4999fb96d6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e4999fb96d6_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5e4999fb96d6_15 i e
example : tests check_5e4999fb96d6_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
