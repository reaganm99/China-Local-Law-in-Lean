import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第二十条（节选）　有关部门在审批元谋土林保护范围内的下列事项时，应当征求土林管理机构的意见：（一）从事科学研究、文化交流、科普宣传等活动；（二）新建、改建、扩建建筑物、构筑物以及道路、通信、电网、水网等基础设施建设；（三）土地、林地和林木的流转。
按项核对办理要求
-/
def check_bbf0491bf909_20 : Rule :=
  ⟨"有关部门在审批元谋土林保护范围内的下列事项时，应当征求土林管理机构的意见：", .duty, ["从事科学研究、文化交流、科普宣传等活动", "新建、改建、扩建建筑物、构筑物以及道路、通信、电网、水网等基础设施建设", "土地、林地和林木的流转"]⟩
theorem rule_bbf0491bf909_20 (i : Nat) (e : Evidence) :
    review check_bbf0491bf909_20 i e = positive check_bbf0491bf909_20.mode ↔
    e.scope check_bbf0491bf909_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bbf0491bf909_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bbf0491bf909_20 i e
example : tests check_bbf0491bf909_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《楚雄彝族自治州城乡特色风貌建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
原文节选
第十八条（节选）　城乡特色风貌控制区内的下列建设活动，应当与该区域特色风貌相协调，并符合本条例规定的要求：（一）公交车站台、共享设施的设置；（二）公共绿地内景观小品建造；（三）铁路（公路）桥梁、人行天桥等建设、维修、装饰；（四）城镇灯光照明设施建设；（五）电力、通信、路灯、公厕、垃圾箱等设施建设；（六）单位建房；（七）私人建房；（八）建（构）筑物外立面装修改造、外部设施设置；（九）户外广告、店面招牌、灯箱设置。
按项核对办理要求
-/
def check_0425870c453e_18 : Rule :=
  ⟨"城乡特色风貌控制区内的下列建设活动，应当与该区域特色风貌相协调，并符合本条例规定的要求：", .duty, ["公交车站台、共享设施的设置", "公共绿地内景观小品建造", "铁路（公路）桥梁、人行天桥等建设、维修、装饰", "城镇灯光照明设施建设", "电力、通信、路灯、公厕、垃圾箱等设施建设", "单位建房", "私人建房", "建（构）筑物外立面装修改造、外部设施设置", "户外广告、店面招牌、灯箱设置"]⟩
theorem rule_0425870c453e_18 (i : Nat) (e : Evidence) :
    review check_0425870c453e_18 i e = positive check_0425870c453e_18.mode ↔
    e.scope check_0425870c453e_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0425870c453e_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0425870c453e_18 i e
example : tests check_0425870c453e_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第十二条（节选）　临水边界线按照下列要求划定：（一）有堤防工程的河段，以设计水位线作为临水边界线；（二）无堤防的河段，以常年水位线或者设计水位线作为临水边界线；（三）水库库区一般以正常蓄水位与岸边的分界线或者水库移民迁建线作为临水边界线；（四）城镇公共景观水体以正常蓄水位或者设计水位线作为临水边界线。
按项核对办理规定
-/
def check_bb2e60a752e5_12 : Rule :=
  ⟨"临水边界线按照下列要求划定：", .standard, ["有堤防工程的河段，以设计水位线作为临水边界线", "无堤防的河段，以常年水位线或者设计水位线作为临水边界线", "水库库区一般以正常蓄水位与岸边的分界线或者水库移民迁建线作为临水边界线", "城镇公共景观水体以正常蓄水位或者设计水位线作为临水边界线"]⟩
theorem rule_bb2e60a752e5_12 (i : Nat) (e : Evidence) :
    review check_bb2e60a752e5_12 i e = positive check_bb2e60a752e5_12.mode ↔
    e.scope check_bb2e60a752e5_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb2e60a752e5_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb2e60a752e5_12 i e
example : tests check_bb2e60a752e5_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十条（节选）　河湖岸线保留区内除控制利用区、开发利用区禁止的行为外，还禁止下列行为：（一）新建、改建、扩建住宅、生产用房、商业用房等与岸线保护管理无关的建筑物、构筑物和其他未经批准的建设活动；（二）将预留的防洪工程、生态公园、河滩风光带等规划用地用于其他建设项目；（三）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；（四）在河道、湖泊（水库）管理范围内建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；（五）在地质公园地质遗迹保护区开采、损坏硅木化石、放牧、开垦荒地。
按项核对明列禁止
-/
def check_bb2e60a752e5_20 : Rule :=
  ⟨"河湖岸线保留区内除控制利用区、开发利用区禁止的行为外，还禁止下列行为：", .ban, ["新建、改建、扩建住宅、生产用房、商业用房等与岸线保护管理无关的建筑物、构筑物和其他未经批准的建设活动", "将预留的防洪工程、生态公园、河滩风光带等规划用地用于其他建设项目", "在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目", "在河道、湖泊（水库）管理范围内建设妨碍行洪的建筑物、构筑物，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动", "在地质公园地质遗迹保护区开采、损坏硅木化石、放牧、开垦荒地"]⟩
theorem rule_bb2e60a752e5_20 (i : Nat) (e : Evidence) :
    review check_bb2e60a752e5_20 i e = positive check_bb2e60a752e5_20.mode ↔
    e.scope check_bb2e60a752e5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb2e60a752e5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb2e60a752e5_20 i e
example : tests check_bb2e60a752e5_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第二十一条（节选）　河湖岸线保护区内除保留区、控制利用区、开发利用区禁止的行为外，还禁止下列行为：（一）擅自进入自然保护区的严格保护区域；（二）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；（三）在永久基本农田保护区内建房、挖塘养鱼或者进行其他破坏基本农田的活动。
按项核对明列禁止
-/
def check_bb2e60a752e5_21 : Rule :=
  ⟨"河湖岸线保护区内除保留区、控制利用区、开发利用区禁止的行为外，还禁止下列行为：", .ban, ["擅自进入自然保护区的严格保护区域", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目", "在永久基本农田保护区内建房、挖塘养鱼或者进行其他破坏基本农田的活动"]⟩
theorem rule_bb2e60a752e5_21 (i : Nat) (e : Evidence) :
    review check_bb2e60a752e5_21 i e = positive check_bb2e60a752e5_21.mode ↔
    e.scope check_bb2e60a752e5_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb2e60a752e5_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb2e60a752e5_21 i e
example : tests check_bb2e60a752e5_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
