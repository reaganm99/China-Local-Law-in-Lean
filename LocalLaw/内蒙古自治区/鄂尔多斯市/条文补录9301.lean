import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第九条（节选）　市、旗区人民政府及其有关部门履行下列职责时，涉及不可移动文物的，应当征询同级人民政府文物行政部门的意见：（一）编制本行政区域有关规划；（二）确定旧城区、棚户区改造范围；（三）征收国有土地上的建筑物；（四）进行土地出让、划拨；（五）法律、法规规定的其他情形。
按项核对明列职责
-/
def check_d45f46b5e009_9 : Rule :=
  ⟨"市、旗区人民政府及其有关部门履行下列职责时，涉及不可移动文物的，应当征询同级人民政府文物行政部门的意见：", .role, ["编制本行政区域有关规划", "确定旧城区、棚户区改造范围", "征收国有土地上的建筑物", "进行土地出让、划拨", "法律、法规规定的其他情形"]⟩
theorem rule_d45f46b5e009_9 (i : Nat) (e : Evidence) :
    review check_d45f46b5e009_9 i e = positive check_d45f46b5e009_9.mode ↔
    e.scope check_d45f46b5e009_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d45f46b5e009_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d45f46b5e009_9 i e
example : tests check_d45f46b5e009_9 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第二十四条（节选）　自然人、法人和非法人组织可以通过以下方式依法合理利用不可移动文物建筑：（一）开办博物馆、陈列馆、艺术馆等；（二）开办民间工艺品、文物经营场所；（三）开办文化创意产业基地；（四）建设文化遗址公园；（五）设立教育基地，开展红色教育、研学教育等活动；（六）开展旅游业、传统手工业等经营活动；（七）其他有利于不可移动文物保护和价值传播的方式。
按项核对可选方式
-/
def check_d45f46b5e009_24 : Rule :=
  ⟨"自然人、法人和非法人组织可以通过以下方式依法合理利用不可移动文物建筑：", .option, ["开办博物馆、陈列馆、艺术馆等", "开办民间工艺品、文物经营场所", "开办文化创意产业基地", "建设文化遗址公园", "设立教育基地，开展红色教育、研学教育等活动", "开展旅游业、传统手工业等经营活动", "其他有利于不可移动文物保护和价值传播的方式"]⟩
theorem rule_d45f46b5e009_24 (i : Nat) (e : Evidence) :
    review check_d45f46b5e009_24 i e = positive check_d45f46b5e009_24.mode ↔
    e.scope check_d45f46b5e009_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d45f46b5e009_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d45f46b5e009_24 i e
example : tests check_d45f46b5e009_24 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十七条（节选）　嘎查村民（社区居民）委员会应当召集村（居）民会议，制定人居环境治理的村规民约（居民公约），将下列事项纳入村规民约（居民公约）的内容：（一）保洁费的筹集和使用、保洁员的雇用和管理；（二）村（居）民清扫打理自家庭院、房前屋后卫生的行为规范；（三）生产、生活废弃物的处理规范；（四）维护农村牧区公共环境卫生的行为规范；（五）爱护农村牧区人居环境设施的行为规范；（六）治理和保护农村牧区人居环境中的优秀典型的奖励措施。
按项核对办理要求
-/
def check_1a31f5ffe9b1_17 : Rule :=
  ⟨"嘎查村民（社区居民）委员会应当召集村（居）民会议，制定人居环境治理的村规民约（居民公约），将下列事项纳入村规民约（居民公约）的内容：", .duty, ["保洁费的筹集和使用、保洁员的雇用和管理", "村（居）民清扫打理自家庭院、房前屋后卫生的行为规范", "生产、生活废弃物的处理规范", "维护农村牧区公共环境卫生的行为规范", "爱护农村牧区人居环境设施的行为规范", "治理和保护农村牧区人居环境中的优秀典型的奖励措施"]⟩
theorem rule_1a31f5ffe9b1_17 (i : Nat) (e : Evidence) :
    review check_1a31f5ffe9b1_17 i e = positive check_1a31f5ffe9b1_17.mode ↔
    e.scope check_1a31f5ffe9b1_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a31f5ffe9b1_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a31f5ffe9b1_17 i e
example : tests check_1a31f5ffe9b1_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第十九条（节选）　农村牧区垃圾清扫、投放实行责任人制度，责任人按照下列规定确定：（一）村（居）民的宅基地、承包地和住处，村（居）民为责任人；（二）嘎查村（社区）范围内的道路、沟塘等公共区域，嘎查村民委员会为责任人；（三）集镇、农贸市场，管理者为责任人；（四）旅游、餐饮、娱乐等经营场所，经营者为责任人；（五）公园、广场、公共绿地等公共场所，管理者为责任人；（六）机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人；（七）公路、铁路、机场、车站，经营管理单位为责任人；（八）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_1a31f5ffe9b1_19 : Rule :=
  ⟨"农村牧区垃圾清扫、投放实行责任人制度，责任人按照下列规定确定：", .standard, ["村（居）民的宅基地、承包地和住处，村（居）民为责任人", "嘎查村（社区）范围内的道路、沟塘等公共区域，嘎查村民委员会为责任人", "集镇、农贸市场，管理者为责任人", "旅游、餐饮、娱乐等经营场所，经营者为责任人", "公园、广场、公共绿地等公共场所，管理者为责任人", "机关、企业事业单位、社会团体以及其他组织的办公和生产经营场所，该单位为责任人", "公路、铁路、机场、车站，经营管理单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_1a31f5ffe9b1_19 (i : Nat) (e : Evidence) :
    review check_1a31f5ffe9b1_19 i e = positive check_1a31f5ffe9b1_19.mode ↔
    e.scope check_1a31f5ffe9b1_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a31f5ffe9b1_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a31f5ffe9b1_19 i e
example : tests check_1a31f5ffe9b1_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十条（节选）　维护公共秩序，爱护公共设施，遵守下列规定：（一）升国旗、唱国歌和祭奠烈士，应当庄严肃穆；（二）观看体育比赛、文艺演出，应当服从现场管理，遵守场馆秩序，爱护场馆设施；（三）组织广场舞、露天表演以及其他文体娱乐活动，应当合理选择时间、场地，使用音响器材不得产生超过规定排放标准的噪声，干扰他人工作、学习、生活；（四）等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右通行；（五）不在禁止吸烟的场所吸烟；（六）不在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线以及其他户外设施上违法张贴、涂写、刻画；（七）不在城市道路、公园、广场、住宅小区等场所散发商业广告，影响环境卫生；（八）不从建筑物、构筑物向外抛掷物品，影响环境卫生和公共安全；（九）不擅自设置停车障碍，私占公共停车位；（十）不大声喧哗、争吵谩骂、使用低俗语言；（十一）不随地吐痰、便溺，不乱扔果皮、包装物、纸屑、烟蒂、口香糖等废弃物；（十二）不攀爬或者跨越围墙、栅栏、绿篱等设施。
按项核对办理规定
-/
def check_23258f84f155_10 : Rule :=
  ⟨"维护公共秩序，爱护公共设施，遵守下列规定：", .standard, ["升国旗、唱国歌和祭奠烈士，应当庄严肃穆", "观看体育比赛、文艺演出，应当服从现场管理，遵守场馆秩序，爱护场馆设施", "组织广场舞、露天表演以及其他文体娱乐活动，应当合理选择时间、场地，使用音响器材不得产生超过规定排放标准的噪声，干扰他人工作、学习、生活", "等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右通行", "不在禁止吸烟的场所吸烟", "不在建筑物、构筑物的外墙、楼道、楼梯和树木、电线杆、户外管线以及其他户外设施上违法张贴、涂写、刻画", "不在城市道路、公园、广场、住宅小区等场所散发商业广告，影响环境卫生", "不从建筑物、构筑物向外抛掷物品，影响环境卫生和公共安全", "不擅自设置停车障碍，私占公共停车位", "不大声喧哗、争吵谩骂、使用低俗语言", "不随地吐痰、便溺，不乱扔果皮、包装物、纸屑、烟蒂、口香糖等废弃物", "不攀爬或者跨越围墙、栅栏、绿篱等设施"]⟩
theorem rule_23258f84f155_10 (i : Nat) (e : Evidence) :
    review check_23258f84f155_10 i e = positive check_23258f84f155_10.mode ↔
    e.scope check_23258f84f155_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_10 i e
example : tests check_23258f84f155_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十二条（节选）　厉行勤俭节约，保护生态环境，遵守下列规定：（一）节约水、电、油、气等资源；（二）减少废气、废水、废物等污染物排放；（三）减少塑料购物袋、一次性餐具、一次性洗浴用具等物品的使用；（四）按照有关规定对垃圾分类投放；（五）野外宿营就餐时不污染破坏环境。
按项核对办理规定
-/
def check_23258f84f155_12 : Rule :=
  ⟨"厉行勤俭节约，保护生态环境，遵守下列规定：", .standard, ["节约水、电、油、气等资源", "减少废气、废水、废物等污染物排放", "减少塑料购物袋、一次性餐具、一次性洗浴用具等物品的使用", "按照有关规定对垃圾分类投放", "野外宿营就餐时不污染破坏环境"]⟩
theorem rule_23258f84f155_12 (i : Nat) (e : Evidence) :
    review check_23258f84f155_12 i e = positive check_23258f84f155_12.mode ↔
    e.scope check_23258f84f155_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_12 i e
example : tests check_23258f84f155_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十四条（节选）　维护社区环境，共建社区文明，遵守下列规定：（一）邻里之间团结友爱，互相帮助，文明处理矛盾纠纷；（二）不私接管线，不乱搭乱建，不损坏共用设施设备；（三）不在住宅小区楼道等业主共有区域堆放物品，不占用公共绿地种菜，不在公共区域饲养家禽和家畜；（四）不堵塞他人车库，不占用他人停车位；（五）不在室外摆放悬挂有碍观瞻或者危害公共安全的物品；（六）装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动时，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活；（七）不在建筑内的公用走道、楼梯间、安全出口等非指定区域停放电动车和为电动车充电。
按项核对办理规定
-/
def check_23258f84f155_14 : Rule :=
  ⟨"维护社区环境，共建社区文明，遵守下列规定：", .standard, ["邻里之间团结友爱，互相帮助，文明处理矛盾纠纷", "不私接管线，不乱搭乱建，不损坏共用设施设备", "不在住宅小区楼道等业主共有区域堆放物品，不占用公共绿地种菜，不在公共区域饲养家禽和家畜", "不堵塞他人车库，不占用他人停车位", "不在室外摆放悬挂有碍观瞻或者危害公共安全的物品", "装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动时，应当遵守有关规定，采取有效措施，避免干扰周边居民正常生活", "不在建筑内的公用走道、楼梯间、安全出口等非指定区域停放电动车和为电动车充电"]⟩
theorem rule_23258f84f155_14 (i : Nat) (e : Evidence) :
    review check_23258f84f155_14 i e = positive check_23258f84f155_14.mode ↔
    e.scope check_23258f84f155_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_14 i e
example : tests check_23258f84f155_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十五条（节选）　推进移风易俗，建设文明乡风，遵守下列规定：（一）喜事新办，不铺张浪费，不相互攀比，不恶俗闹婚；（二）厚养薄葬，实施文明环保祭祀，不搞封建迷信活动；（三）文明用餐，合理消费，不强迫性劝酒，不酗酒。
按项核对办理规定
-/
def check_23258f84f155_15 : Rule :=
  ⟨"推进移风易俗，建设文明乡风，遵守下列规定：", .standard, ["喜事新办，不铺张浪费，不相互攀比，不恶俗闹婚", "厚养薄葬，实施文明环保祭祀，不搞封建迷信活动", "文明用餐，合理消费，不强迫性劝酒，不酗酒"]⟩
theorem rule_23258f84f155_15 (i : Nat) (e : Evidence) :
    review check_23258f84f155_15 i e = positive check_23258f84f155_15.mode ↔
    e.scope check_23258f84f155_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_15 i e
example : tests check_23258f84f155_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十六条（节选）　共建文明家庭，培育良好家风，遵守下列规定：（一）弘扬孝德文化，尊敬长辈，赡养老人；（二）夫妻和睦，男女平等，相互扶持，勤俭持家；（三）关爱未成年人健康成长，培育文明行为习惯，传承优良家风家训。
按项核对办理规定
-/
def check_23258f84f155_16 : Rule :=
  ⟨"共建文明家庭，培育良好家风，遵守下列规定：", .standard, ["弘扬孝德文化，尊敬长辈，赡养老人", "夫妻和睦，男女平等，相互扶持，勤俭持家", "关爱未成年人健康成长，培育文明行为习惯，传承优良家风家训"]⟩
theorem rule_23258f84f155_16 (i : Nat) (e : Evidence) :
    review check_23258f84f155_16 i e = positive check_23258f84f155_16.mode ↔
    e.scope check_23258f84f155_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_16 i e
example : tests check_23258f84f155_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十七条（节选）　自觉文明上网，净化网络环境，遵守下列规定：（一）不浏览不良信息；（二）不通过发帖、评论等方式侮辱、诽谤他人；（三）不编造、传播虚假、低俗淫秽和损害他人合法权益的信息；（四）不沉迷网络游戏。
按项核对办理规定
-/
def check_23258f84f155_17 : Rule :=
  ⟨"自觉文明上网，净化网络环境，遵守下列规定：", .standard, ["不浏览不良信息", "不通过发帖、评论等方式侮辱、诽谤他人", "不编造、传播虚假、低俗淫秽和损害他人合法权益的信息", "不沉迷网络游戏"]⟩
theorem rule_23258f84f155_17 (i : Nat) (e : Evidence) :
    review check_23258f84f155_17 i e = positive check_23258f84f155_17.mode ↔
    e.scope check_23258f84f155_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_17 i e
example : tests check_23258f84f155_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第十八条（节选）　践行诚信要求，自觉守信履约，遵守下列规定：（一）诚实守信，正当行使权利，自觉履行义务，不违约、不失信；（二）从事经营活动，应当遵循平等、自愿、公平的原则，遵守相关法律法规、交易规则和商业道德，不得制假售假、以次充好，不欺骗误导消费者。
按项核对办理规定
-/
def check_23258f84f155_18 : Rule :=
  ⟨"践行诚信要求，自觉守信履约，遵守下列规定：", .standard, ["诚实守信，正当行使权利，自觉履行义务，不违约、不失信", "从事经营活动，应当遵循平等、自愿、公平的原则，遵守相关法律法规、交易规则和商业道德，不得制假售假、以次充好，不欺骗误导消费者"]⟩
theorem rule_23258f84f155_18 (i : Nat) (e : Evidence) :
    review check_23258f84f155_18 i e = positive check_23258f84f155_18.mode ↔
    e.scope check_23258f84f155_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_23258f84f155_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_23258f84f155_18 i e
example : tests check_23258f84f155_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十二条（节选）　新建、改建、扩建建设工程项目，按照下列规定配套海绵城市设施：（一）建筑与小区建设应当采取雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力；（二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；（三）公园和绿地建设应当采取雨水花园、下凹式绿地、植草沟等开发措施，消纳自身雨水，并为蓄滞周边区域雨水提供空间；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，提高内涝防治水平；（五）城市坑塘、河湖、湿地等水体整治应当合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力；（六）公共服务设施建设应当增加透水铺装面积，根据需要配套建设雨水收集利用设施；（七）开发区和工矿企业应当建设雨水收集、净化、蓄存和利用设施。
按项核对办理规定
-/
def check_3c3d3079b2da_12 : Rule :=
  ⟨"新建、改建、扩建建设工程项目，按照下列规定配套海绵城市设施：", .standard, ["建筑与小区建设应当采取雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力", "道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用", "公园和绿地建设应当采取雨水花园、下凹式绿地、植草沟等开发措施，消纳自身雨水，并为蓄滞周边区域雨水提供空间", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，提高内涝防治水平", "城市坑塘、河湖、湿地等水体整治应当合理有序开展水系连通，增强水体流动性，提高雨洪径流的调蓄调配能力", "公共服务设施建设应当增加透水铺装面积，根据需要配套建设雨水收集利用设施", "开发区和工矿企业应当建设雨水收集、净化、蓄存和利用设施"]⟩
theorem rule_3c3d3079b2da_12 (i : Nat) (e : Evidence) :
    review check_3c3d3079b2da_12 i e = positive check_3c3d3079b2da_12.mode ↔
    e.scope check_3c3d3079b2da_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c3d3079b2da_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3c3d3079b2da_12 i e
example : tests check_3c3d3079b2da_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十七条（节选）　海绵城市设施的运营维护责任人按照下列规定确定：（一）道路与广场、停车场、公园绿地、排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责运营维护；（二）公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责运营维护；（三）通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运营维护；（四）运营维护责任人不明确的，由市、旗区人民政府确定运营维护责任人。
按项核对办理规定
-/
def check_3c3d3079b2da_17 : Rule :=
  ⟨"海绵城市设施的运营维护责任人按照下列规定确定：", .standard, ["道路与广场、停车场、公园绿地、排水等市政设施中的海绵城市设施，由相关行政主管部门或者其委托单位负责运营维护", "公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托单位负责运营维护", "通过特许经营、政府和社会资本合作、政府购买服务等模式建设的海绵城市设施，按照合同约定进行运营维护", "运营维护责任人不明确的，由市、旗区人民政府确定运营维护责任人"]⟩
theorem rule_3c3d3079b2da_17 (i : Nat) (e : Evidence) :
    review check_3c3d3079b2da_17 i e = positive check_3c3d3079b2da_17.mode ↔
    e.scope check_3c3d3079b2da_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c3d3079b2da_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3c3d3079b2da_17 i e
example : tests check_3c3d3079b2da_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
