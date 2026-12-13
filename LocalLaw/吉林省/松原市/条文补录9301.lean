import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十八条（节选）　村民委员会、社区居民委员会应当召集村（居）民会议，制定人居环境治理的村规民约，将下列事项纳入村规民约的内容：（一）保洁员的管理、保洁费的筹集和使用办法；（二）村民保持自家庭院、房前屋后清洁卫生的行为规范；（三）生产、生活垃圾和废弃物的处理以及秸秆禁烧和利用的行为规范；（四）农村生活污水治理的行为规范；（五）农村公共空间秩序和环境卫生的行为规范；（六）禁止折损树木花卉、践踏草坪损坏公物、维护农村人居环境治理设施的行为规范；（七）对治理和保护农村人居环境优秀典型的奖励措施。（八）其他与农村人居环境治理有关需要纳入的事项。
按项核对办理要求
-/
def check_9ba7285563b9_18 : Rule :=
  ⟨"村民委员会、社区居民委员会应当召集村（居）民会议，制定人居环境治理的村规民约，将下列事项纳入村规民约的内容：", .duty, ["保洁员的管理、保洁费的筹集和使用办法", "村民保持自家庭院、房前屋后清洁卫生的行为规范", "生产、生活垃圾和废弃物的处理以及秸秆禁烧和利用的行为规范", "农村生活污水治理的行为规范", "农村公共空间秩序和环境卫生的行为规范", "禁止折损树木花卉、践踏草坪损坏公物、维护农村人居环境治理设施的行为规范", "对治理和保护农村人居环境优秀典型的奖励措施", "其他与农村人居环境治理有关需要纳入的事项"]⟩
theorem rule_9ba7285563b9_18 (i : Nat) (e : Evidence) :
    review check_9ba7285563b9_18 i e = positive check_9ba7285563b9_18.mode ↔
    e.scope check_9ba7285563b9_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ba7285563b9_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ba7285563b9_18 i e
example : tests check_9ba7285563b9_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第二十条（节选）　责任人按下列规定确定：（一）村民的宅基地和居住地，村民或者使用人为责任人；（二）农村承包地，承包者或者经营者为责任人；（三）村范围内的道路、河流、沟渠、湖泊等公共空间，村民委员会为责任人；（四）集市、农贸市场，管理者为责任人；（五）旅游、餐饮、娱乐、商店、公园、广场、公共绿地等公共场所，经营者和管理者为责任人；（六）各类法人及社会组织的办公和经营场所，该单位为责任人；（七）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_9ba7285563b9_20 : Rule :=
  ⟨"责任人按下列规定确定：", .standard, ["村民的宅基地和居住地，村民或者使用人为责任人", "农村承包地，承包者或者经营者为责任人", "村范围内的道路、河流、沟渠、湖泊等公共空间，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐、商店、公园、广场、公共绿地等公共场所，经营者和管理者为责任人", "各类法人及社会组织的办公和经营场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_9ba7285563b9_20 (i : Nat) (e : Evidence) :
    review check_9ba7285563b9_20 i e = positive check_9ba7285563b9_20.mode ↔
    e.scope check_9ba7285563b9_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ba7285563b9_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9ba7285563b9_20 i e
example : tests check_9ba7285563b9_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四条（节选）　下列事项由市人民代表大会制定地方性法规：(一)市人民代表大会及其常务委员会议事规则;(二)市人民代表大会及其常务委员会立法程序;(三)本市特别重大事项;(四)其他应当由市人民代表大会规定的事项。
按项核对地方立法事项
-/
def check_d308f6e77b95_4 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["市人民代表大会及其常务委员会议事规则", "市人民代表大会及其常务委员会立法程序", "本市特别重大事项", "其他应当由市人民代表大会规定的事项"]⟩
theorem rule_d308f6e77b95_4 (i : Nat) (e : Evidence) :
    review check_d308f6e77b95_4 i e = positive check_d308f6e77b95_4.mode ↔
    e.scope check_d308f6e77b95_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d308f6e77b95_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d308f6e77b95_4 i e
example : tests check_d308f6e77b95_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十五条（节选）　住宅供热设施保修期外的维修、养护责任按下列规定划分：（一）已实行分户控制的，入户阀门（含入户阀门）外的供热设施由热经营企业负责维修、管理，入户阀门内的供热设施由热用户自行维修或者委托维修；（二）未实行分户控制的，热用户建筑热力入口阀门外（含阀门）的供热设施由热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修。
按项核对办理规定
-/
def check_940757cafb8c_35 : Rule :=
  ⟨"住宅供热设施保修期外的维修、养护责任按下列规定划分：", .standard, ["已实行分户控制的，入户阀门（含入户阀门）外的供热设施由热经营企业负责维修、管理，入户阀门内的供热设施由热用户自行维修或者委托维修", "未实行分户控制的，热用户建筑热力入口阀门外（含阀门）的供热设施由热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修"]⟩
theorem rule_940757cafb8c_35 (i : Nat) (e : Evidence) :
    review check_940757cafb8c_35 i e = positive check_940757cafb8c_35.mode ↔
    e.scope check_940757cafb8c_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_940757cafb8c_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_940757cafb8c_35 i e
example : tests check_940757cafb8c_35 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十一条（节选）　建设项目应当按照下列要求建设海绵城市设施：（一）建筑与小区注重源头减排，减少硬质铺装面积，根据需要配套建设雨水收集利用设施；（二）道路、广场和停车场建设改变雨水快排、直排方式，增强对雨水的消纳功能；（三）公园和绿地除了消纳自身雨水外，还应当为周边区域雨水提供滞蓄空间，提高内涝防治水平；（四）城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（五）工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施；（六）海绵城市建设的其他要求。
按项核对办理要求
-/
def check_cf90b48eede3_11 : Rule :=
  ⟨"建设项目应当按照下列要求建设海绵城市设施：", .duty, ["建筑与小区注重源头减排，减少硬质铺装面积，根据需要配套建设雨水收集利用设施", "道路、广场和停车场建设改变雨水快排、直排方式，增强对雨水的消纳功能", "公园和绿地除了消纳自身雨水外，还应当为周边区域雨水提供滞蓄空间，提高内涝防治水平", "城市坑塘、河湖、湿地等水体合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "工矿企业和工业厂区因地制宜建设雨水收集、净化、蓄存和利用设施", "海绵城市建设的其他要求"]⟩
theorem rule_cf90b48eede3_11 (i : Nat) (e : Evidence) :
    review check_cf90b48eede3_11 i e = positive check_cf90b48eede3_11.mode ↔
    e.scope check_cf90b48eede3_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cf90b48eede3_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cf90b48eede3_11 i e
example : tests check_cf90b48eede3_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第二十七条（节选）　农村环境卫生应当符合以下要求：(一)路边、江（河、湖）边、桥边等公共环境无暴露的生活垃圾和建筑废弃物;(二)河道、水塘、水沟等水体无漂浮垃圾;(三)墙壁、电线杆、门面、树木等无乱贴乱画;(四)村内畜禽实行圈养，无散养畜禽;(五)主要道路两侧和农户门前屋后无乱搭建、乱堆放，地上物堆放整齐整洁;(六)道路硬化，无土堆、粪堆及污水坑。
按项核对办理要求
-/
def check_a3af22f897c6_27 : Rule :=
  ⟨"农村环境卫生应当符合以下要求：", .duty, ["路边、江（河、湖）边、桥边等公共环境无暴露的生活垃圾和建筑废弃物", "河道、水塘、水沟等水体无漂浮垃圾", "墙壁、电线杆、门面、树木等无乱贴乱画", "村内畜禽实行圈养，无散养畜禽", "主要道路两侧和农户门前屋后无乱搭建、乱堆放，地上物堆放整齐整洁", "道路硬化，无土堆、粪堆及污水坑"]⟩
theorem rule_a3af22f897c6_27 (i : Nat) (e : Evidence) :
    review check_a3af22f897c6_27 i e = positive check_a3af22f897c6_27.mode ↔
    e.scope check_a3af22f897c6_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3af22f897c6_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3af22f897c6_27 i e
example : tests check_a3af22f897c6_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
