import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第十一条（节选）　农村保洁责任区和责任人按下列规定确定：（一）村民的宅基地和居住地的村民或者使用人为责任人；（二）农村承包土地的承包者或者经营者为责任人；（三）农村道路、河流、沟渠、湖泊等公共区域，村民委员会为责任人；（四）集市、农贸市场的管理者为责任人；（五）旅游、餐饮、娱乐、商店、广场、公共绿地等公共场所的经营者和管理者为责任人；（六）各类办公和经营场所的使用者为责任人；（七）施工现场的施工单位为责任人。
按项核对办理规定
-/
def check_b3804afb5945_11 : Rule :=
  ⟨"农村保洁责任区和责任人按下列规定确定：", .standard, ["村民的宅基地和居住地的村民或者使用人为责任人", "农村承包土地的承包者或者经营者为责任人", "农村道路、河流、沟渠、湖泊等公共区域，村民委员会为责任人", "集市、农贸市场的管理者为责任人", "旅游、餐饮、娱乐、商店、广场、公共绿地等公共场所的经营者和管理者为责任人", "各类办公和经营场所的使用者为责任人", "施工现场的施工单位为责任人"]⟩
theorem rule_b3804afb5945_11 (i : Nat) (e : Evidence) :
    review check_b3804afb5945_11 i e = positive check_b3804afb5945_11.mode ↔
    e.scope check_b3804afb5945_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3804afb5945_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3804afb5945_11 i e
example : tests check_b3804afb5945_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十条（节选）　从事冰雪产业经营活动的单位，可以在符合生态环境保护和相关规划要求的前提下依法利用下列场所建设冰雪场地设施：（一）闲置的老旧厂房、库房、商业设施；（二）城市公园、城市广场、城市空置场所以及乡村休闲度假场所；（三）荒山、荒地、荒滩以及废弃矿山；（四）河、湖等水面。
按项核对可选方式
-/
def check_da4e42fac18c_10 : Rule :=
  ⟨"从事冰雪产业经营活动的单位，可以在符合生态环境保护和相关规划要求的前提下依法利用下列场所建设冰雪场地设施：", .option, ["闲置的老旧厂房、库房、商业设施", "城市公园、城市广场、城市空置场所以及乡村休闲度假场所", "荒山、荒地、荒滩以及废弃矿山", "河、湖等水面"]⟩
theorem rule_da4e42fac18c_10 (i : Nat) (e : Evidence) :
    review check_da4e42fac18c_10 i e = positive check_da4e42fac18c_10.mode ↔
    e.scope check_da4e42fac18c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da4e42fac18c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_da4e42fac18c_10 i e
example : tests check_da4e42fac18c_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第四十四条（节选）　住宅供热设施保修期外的管护责任按下列规定划分：（一）已实行分户控制的，入户阀门及以外的供热设施经验收移交后由供热经营企业负责维修、管理，未验收移交的由产权单位负责，入户阀门内的供热设施由热用户自行维修或者委托维修；（二）未实行分户控制的，热用户建筑热力入口阀门及以外的供热设施由供热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修。
按项核对办理规定
-/
def check_8899824e13c3_44 : Rule :=
  ⟨"住宅供热设施保修期外的管护责任按下列规定划分：", .standard, ["已实行分户控制的，入户阀门及以外的供热设施经验收移交后由供热经营企业负责维修、管理，未验收移交的由产权单位负责，入户阀门内的供热设施由热用户自行维修或者委托维修", "未实行分户控制的，热用户建筑热力入口阀门及以外的供热设施由供热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修"]⟩
theorem rule_8899824e13c3_44 (i : Nat) (e : Evidence) :
    review check_8899824e13c3_44 i e = positive check_8899824e13c3_44.mode ↔
    e.scope check_8899824e13c3_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8899824e13c3_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8899824e13c3_44 i e
example : tests check_8899824e13c3_44 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十五条（节选）　管理责任人按照下列规定确定：（一）机关、企事业单位、社会团体及其他组织的管理区域，该单位为责任人；（二）火车站、客运站、公交站、体育场馆、演出场馆、公园、旅游景区等公共场所，管理单位或者经营单位为责任人；（三）宾馆、饭店、购物中心、超市、集贸市场、批发市场等经营场所，经营单位为责任人；（四）建设工地的施工现场，施工单位为责任人；（五）城市道路、公路及其人行过街桥、人行地下过街通道、广场等附属设施，清扫保洁单位为责任人；（六）公共水域、河湖及其管理范围，河湖管理单位为责任人；（七）高速公路、公路、高速铁路、铁路，管理单位为责任人。
按项核对办理规定
-/
def check_1b2583f55ed4_15 : Rule :=
  ⟨"管理责任人按照下列规定确定：", .standard, ["机关、企事业单位、社会团体及其他组织的管理区域，该单位为责任人", "火车站、客运站、公交站、体育场馆、演出场馆、公园、旅游景区等公共场所，管理单位或者经营单位为责任人", "宾馆、饭店、购物中心、超市、集贸市场、批发市场等经营场所，经营单位为责任人", "建设工地的施工现场，施工单位为责任人", "城市道路、公路及其人行过街桥、人行地下过街通道、广场等附属设施，清扫保洁单位为责任人", "公共水域、河湖及其管理范围，河湖管理单位为责任人", "高速公路、公路、高速铁路、铁路，管理单位为责任人"]⟩
theorem rule_1b2583f55ed4_15 (i : Nat) (e : Evidence) :
    review check_1b2583f55ed4_15 i e = positive check_1b2583f55ed4_15.mode ↔
    e.scope check_1b2583f55ed4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b2583f55ed4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b2583f55ed4_15 i e
example : tests check_1b2583f55ed4_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十一条（节选）　城市绿地的养护按下列规定分工负责：（一）城市街路、广场等市政公共设施的绿地由市城市绿化管理机构或者委托的相关单位负责；（二）单位所属绿地和生产绿地（苗圃、花圃或草圃）由本单位（经营者）自行负责；（三）居住区绿地由房屋管理单位或绿地建设单位（个人）负责；（四）城市规划区域内的铁路、河流两侧的绿地分别由铁路、河道管理单位负责；（五）公园、旅游风景区、名胜古迹区、烈士陵园（公墓）的绿地由其管理单位负责；（六）权属不明的绿地和树木，由所在地人民政府确定责任单位负责。
按项核对办理规定
-/
def check_d5bbabc1c327_21 : Rule :=
  ⟨"城市绿地的养护按下列规定分工负责：", .standard, ["城市街路、广场等市政公共设施的绿地由市城市绿化管理机构或者委托的相关单位负责", "单位所属绿地和生产绿地（苗圃、花圃或草圃）由本单位（经营者）自行负责", "居住区绿地由房屋管理单位或绿地建设单位（个人）负责", "城市规划区域内的铁路、河流两侧的绿地分别由铁路、河道管理单位负责", "公园、旅游风景区、名胜古迹区、烈士陵园（公墓）的绿地由其管理单位负责", "权属不明的绿地和树木，由所在地人民政府确定责任单位负责"]⟩
theorem rule_d5bbabc1c327_21 (i : Nat) (e : Evidence) :
    review check_d5bbabc1c327_21 i e = positive check_d5bbabc1c327_21.mode ↔
    e.scope check_d5bbabc1c327_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5bbabc1c327_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5bbabc1c327_21 i e
example : tests check_d5bbabc1c327_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第六条（节选）　市人民政府应当按照下列规定与毗邻市协同实施辽河流域水环境保护措施：（一）协同发布共同治理的通知、通告；（二）协同编制水环境保护专项规划；（三）协同推进经济社会发展全面绿色转型；（四）协同开展定期巡河；（五）协同调配水库水量；（六）协同开展普法宣传活动。
按项核对办理要求
-/
def check_a357b84ef0d0_6 : Rule :=
  ⟨"市人民政府应当按照下列规定与毗邻市协同实施辽河流域水环境保护措施：", .duty, ["协同发布共同治理的通知、通告", "协同编制水环境保护专项规划", "协同推进经济社会发展全面绿色转型", "协同开展定期巡河", "协同调配水库水量", "协同开展普法宣传活动"]⟩
theorem rule_a357b84ef0d0_6 (i : Nat) (e : Evidence) :
    review check_a357b84ef0d0_6 i e = positive check_a357b84ef0d0_6.mode ↔
    e.scope check_a357b84ef0d0_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a357b84ef0d0_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a357b84ef0d0_6 i e
example : tests check_a357b84ef0d0_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第九条（节选）　辽河流域内各乡（镇）人民政府、街道办事处应当按照下列规定，履行水环境保护职责：（一）调查核实辖区内畜禽养殖基本信息，报县（区）人民政府生态环境、农业农村（畜牧）部门；（二）建立垃圾、畜禽粪污收集点，及时收集、转运、处置垃圾、畜禽粪污；（三）组织开展巡河、清河，收集、处置水域及岸线漂浮物、垃圾等废弃物；（四）督促、指导辖区内有关单位落实水环境保护措施；（五）配合上级人民政府及其有关部门开展水环境保护工作；（六）法律法规规定的其他职责。
按项核对办理要求
-/
def check_a357b84ef0d0_9 : Rule :=
  ⟨"辽河流域内各乡（镇）人民政府、街道办事处应当按照下列规定，履行水环境保护职责：", .duty, ["调查核实辖区内畜禽养殖基本信息，报县（区）人民政府生态环境、农业农村（畜牧）部门", "建立垃圾、畜禽粪污收集点，及时收集、转运、处置垃圾、畜禽粪污", "组织开展巡河、清河，收集、处置水域及岸线漂浮物、垃圾等废弃物", "督促、指导辖区内有关单位落实水环境保护措施", "配合上级人民政府及其有关部门开展水环境保护工作", "法律法规规定的其他职责"]⟩
theorem rule_a357b84ef0d0_9 (i : Nat) (e : Evidence) :
    review check_a357b84ef0d0_9 i e = positive check_a357b84ef0d0_9.mode ↔
    e.scope check_a357b84ef0d0_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a357b84ef0d0_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a357b84ef0d0_9 i e
example : tests check_a357b84ef0d0_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
