import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十六条（节选）　下列区域、场所应当进行景观照明建设：（一）城市主干道、城市门户通道及其沿线区域主要建（构）筑物；（二）城市主要水系的堤岸、桥梁、滨水及纵深的主要建（构）筑物；（三）城市主要商业街、商贸特色街及其沿线区域主要建（构）筑物；（四）公园、休闲广场、码头车站、体育场（馆）、剧院、博物馆、名胜古迹；（五）城市照明规划规定应当设置城市景观照明的其他区域或建（构）筑物。
按项核对办理要求
-/
def check_76429ab315e3_36 : Rule :=
  ⟨"下列区域、场所应当进行景观照明建设：", .duty, ["城市主干道、城市门户通道及其沿线区域主要建（构）筑物", "城市主要水系的堤岸、桥梁、滨水及纵深的主要建（构）筑物", "城市主要商业街、商贸特色街及其沿线区域主要建（构）筑物", "公园、休闲广场、码头车站、体育场（馆）、剧院、博物馆、名胜古迹", "城市照明规划规定应当设置城市景观照明的其他区域或建（构）筑物"]⟩
theorem rule_76429ab315e3_36 (i : Nat) (e : Evidence) :
    review check_76429ab315e3_36 i e = positive check_76429ab315e3_36.mode ↔
    e.scope check_76429ab315e3_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76429ab315e3_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76429ab315e3_36 i e
example : tests check_76429ab315e3_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十条（节选）　保护绵阳特色文化资源，倡导和鼓励下列行为：（一）弘扬“两弹一星”精神和抗震救灾精神；（二）保护和传承嫘祖文化、大禹文化、三国蜀汉文化、李白文化、文昌文化、红色文化、三线建设文化等历史文化资源和羌族、白马藏族等民族文化资源；（三）保护和传承本市羌年、禹的传说、跳曹盖、文昌洞经古乐、口弦音乐等非物质文化遗产。
按项核对政策支持
-/
def check_b44bda08991f_10 : Rule :=
  ⟨"保护绵阳特色文化资源，倡导和鼓励下列行为：", .support, ["弘扬“两弹一星”精神和抗震救灾精神", "保护和传承嫘祖文化、大禹文化、三国蜀汉文化、李白文化、文昌文化、红色文化、三线建设文化等历史文化资源和羌族、白马藏族等民族文化资源", "保护和传承本市羌年、禹的传说、跳曹盖、文昌洞经古乐、口弦音乐等非物质文化遗产"]⟩
theorem rule_b44bda08991f_10 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_10 i e = positive check_b44bda08991f_10.mode ↔
    e.scope check_b44bda08991f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_10 i e
example : tests check_b44bda08991f_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十二条（节选）　维护公共场所秩序，遵守下列规范：（一）着装得体，用语礼貌；（二）不高声喧哗，轻声接打电话，使用电子设备外放声音不影响他人；（三）购买商品和等候服务时依次排队，遵守排队“一米线”规则；（四）乘坐电梯先下后上，上下楼梯靠右侧通行；（五）饲养宠物应当遵守相关法律、法规以及相关规定；（六）开展商业经营、健身娱乐等活动时，合理使用场地，不以噪音或者其他方式影响他人；（七）观赏文艺演出和体育比赛时，遵守观赏礼仪，服从现场管理，文明喝彩助威；（八）爱护公共设施设备，不践踏绿地，不攀折花木，不躺卧座椅，不占用盲道；（九）其他维护公共场所秩序的文明行为规范。
按项核对办理规定
-/
def check_b44bda08991f_12 : Rule :=
  ⟨"维护公共场所秩序，遵守下列规范：", .standard, ["着装得体，用语礼貌", "不高声喧哗，轻声接打电话，使用电子设备外放声音不影响他人", "购买商品和等候服务时依次排队，遵守排队“一米线”规则", "乘坐电梯先下后上，上下楼梯靠右侧通行", "饲养宠物应当遵守相关法律、法规以及相关规定", "开展商业经营、健身娱乐等活动时，合理使用场地，不以噪音或者其他方式影响他人", "观赏文艺演出和体育比赛时，遵守观赏礼仪，服从现场管理，文明喝彩助威", "爱护公共设施设备，不践踏绿地，不攀折花木，不躺卧座椅，不占用盲道", "其他维护公共场所秩序的文明行为规范"]⟩
theorem rule_b44bda08991f_12 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_12 i e = positive check_b44bda08991f_12.mode ↔
    e.scope check_b44bda08991f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_12 i e
example : tests check_b44bda08991f_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十四条（节选）　文明出行，遵守下列规范：（一）驾驶机动车通过人行横道时应当礼让行人；（二）乘车人应当在站点上下公共交通工具；（三）乘坐公共交通工具时依次候车，先下后上，主动为老、弱、病、残、孕和携带婴幼儿的乘客让座；（四）电动自行车驾乘人员应当佩戴安全头盔；（五）出租车驾驶员文明载客、规范服务，不甩客、不拒载；（六）其他维护道路交通安全秩序的规范。
按项核对办理规定
-/
def check_b44bda08991f_14 : Rule :=
  ⟨"文明出行，遵守下列规范：", .standard, ["驾驶机动车通过人行横道时应当礼让行人", "乘车人应当在站点上下公共交通工具", "乘坐公共交通工具时依次候车，先下后上，主动为老、弱、病、残、孕和携带婴幼儿的乘客让座", "电动自行车驾乘人员应当佩戴安全头盔", "出租车驾驶员文明载客、规范服务，不甩客、不拒载", "其他维护道路交通安全秩序的规范"]⟩
theorem rule_b44bda08991f_14 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_14 i e = positive check_b44bda08991f_14.mode ↔
    e.scope check_b44bda08991f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_14 i e
example : tests check_b44bda08991f_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十五条（节选）　文明旅游，遵守下列规范：（一）尊重当地的风俗习惯、文化传统和宗教信仰；（二）遵守旅游场所规定，自觉维护旅游秩序；（三）爱护文物古迹、旅游设施等旅游资源，不在文物古迹上涂写、刻画；（四）旅游经营者应当诚信经营，公平竞争；（五）其他文明旅游行为规范。
按项核对办理规定
-/
def check_b44bda08991f_15 : Rule :=
  ⟨"文明旅游，遵守下列规范：", .standard, ["尊重当地的风俗习惯、文化传统和宗教信仰", "遵守旅游场所规定，自觉维护旅游秩序", "爱护文物古迹、旅游设施等旅游资源，不在文物古迹上涂写、刻画", "旅游经营者应当诚信经营，公平竞争", "其他文明旅游行为规范"]⟩
theorem rule_b44bda08991f_15 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_15 i e = positive check_b44bda08991f_15.mode ↔
    e.scope check_b44bda08991f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_15 i e
example : tests check_b44bda08991f_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十六条（节选）　反对餐饮浪费，遵守下列规范：（一）国家机关、企业事业单位、群团组织和其他社会组织应当严格落实有关规定，杜绝餐饮浪费；（二）各单位食堂应当建立健全节约用餐制度，按照用餐人数采购、配餐；（三）餐饮经营者应当引导消费者节约用餐，不得设置最低消费，餐后主动协助打包。（四）其他反对餐饮浪费的行为规范。
按项核对办理规定
-/
def check_b44bda08991f_16 : Rule :=
  ⟨"反对餐饮浪费，遵守下列规范：", .standard, ["国家机关、企业事业单位、群团组织和其他社会组织应当严格落实有关规定，杜绝餐饮浪费", "各单位食堂应当建立健全节约用餐制度，按照用餐人数采购、配餐", "餐饮经营者应当引导消费者节约用餐，不得设置最低消费，餐后主动协助打包", "其他反对餐饮浪费的行为规范"]⟩
theorem rule_b44bda08991f_16 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_16 i e = positive check_b44bda08991f_16.mode ↔
    e.scope check_b44bda08991f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_16 i e
example : tests check_b44bda08991f_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十九条（节选）　维护校园文明，遵守下列规范：（一）立德树人，尊师重教，传承中华优秀传统文化，培育优良校风，建设安全文明校园；（二）加强师德师风建设，尊重爱护学生，培养学生良好的文明行为习惯；（三）尊敬师长，团结同学，遵守教育教学秩序；（四）其他维护校园文明的行为规范。
按项核对办理规定
-/
def check_b44bda08991f_19 : Rule :=
  ⟨"维护校园文明，遵守下列规范：", .standard, ["立德树人，尊师重教，传承中华优秀传统文化，培育优良校风，建设安全文明校园", "加强师德师风建设，尊重爱护学生，培养学生良好的文明行为习惯", "尊敬师长，团结同学，遵守教育教学秩序", "其他维护校园文明的行为规范"]⟩
theorem rule_b44bda08991f_19 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_19 i e = positive check_b44bda08991f_19.mode ↔
    e.scope check_b44bda08991f_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_19 i e
example : tests check_b44bda08991f_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十条（节选）　维护社区和谐，遵守下列规范：（一）遵守市民公约、居民公约、业主公约；（二）规范使用公用设施、公共区域；（三）规范有序停放车辆；（四）控制室内噪声，避免干扰他人；（五）按照规定分类投放生活垃圾；（六）妥善处理废旧衣物、电器、家具等物品，不乱弃乱扔；（七）其他维护社区和谐的文明行为规范。
按项核对办理规定
-/
def check_b44bda08991f_20 : Rule :=
  ⟨"维护社区和谐，遵守下列规范：", .standard, ["遵守市民公约、居民公约、业主公约", "规范使用公用设施、公共区域", "规范有序停放车辆", "控制室内噪声，避免干扰他人", "按照规定分类投放生活垃圾", "妥善处理废旧衣物、电器、家具等物品，不乱弃乱扔", "其他维护社区和谐的文明行为规范"]⟩
theorem rule_b44bda08991f_20 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_20 i e = positive check_b44bda08991f_20.mode ↔
    e.scope check_b44bda08991f_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_20 i e
example : tests check_b44bda08991f_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十二条（节选）　建设文明乡风，遵守下列规范：（一）遵守村规民约，养成文明健康生活方式；（二）操办婚丧祭贺等事宜不铺张浪费、不互相攀比，不进行封建迷信活动；（三）文明殡葬，不修建活人墓和硬化大墓；（四）其他文明乡风方面的文明行为规范。
按项核对办理规定
-/
def check_b44bda08991f_22 : Rule :=
  ⟨"建设文明乡风，遵守下列规范：", .standard, ["遵守村规民约，养成文明健康生活方式", "操办婚丧祭贺等事宜不铺张浪费、不互相攀比，不进行封建迷信活动", "文明殡葬，不修建活人墓和硬化大墓", "其他文明乡风方面的文明行为规范"]⟩
theorem rule_b44bda08991f_22 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_22 i e = positive check_b44bda08991f_22.mode ↔
    e.scope check_b44bda08991f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_22 i e
example : tests check_b44bda08991f_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当科学规划、合理布局、建设完善下列设施：（一）行政区域界位、城镇街巷、居民区、楼、院、自然村等地名标志设施；（二）道路、桥梁、过街天桥、地下通道、停车场（位）、交通标志标线等交通设施；（三）无障碍通道、坡道、第三卫生间、残疾人专用停车泊位等无障碍设施；（四）农贸市场、公园、广场、公共卫生间等生活服务设施；（五）垃圾分类、收集、转运、处理以及大件垃圾回收、污水收集处理等设施；（六）科技馆、博物馆、图书馆等文化设施；（七）广告栏、宣传栏等宣传设施；（八）其他与文明行为促进有关的公益设施。
按项核对办理要求
-/
def check_b44bda08991f_37 : Rule :=
  ⟨"市、县（市、区）人民政府应当科学规划、合理布局、建设完善下列设施：", .duty, ["行政区域界位、城镇街巷、居民区、楼、院、自然村等地名标志设施", "道路、桥梁、过街天桥、地下通道、停车场（位）、交通标志标线等交通设施", "无障碍通道、坡道、第三卫生间、残疾人专用停车泊位等无障碍设施", "农贸市场、公园、广场、公共卫生间等生活服务设施", "垃圾分类、收集、转运、处理以及大件垃圾回收、污水收集处理等设施", "科技馆、博物馆、图书馆等文化设施", "广告栏、宣传栏等宣传设施", "其他与文明行为促进有关的公益设施"]⟩
theorem rule_b44bda08991f_37 (i : Nat) (e : Evidence) :
    review check_b44bda08991f_37 i e = positive check_b44bda08991f_37.mode ↔
    e.scope check_b44bda08991f_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b44bda08991f_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b44bda08991f_37 i e
example : tests check_b44bda08991f_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十三条（节选）　建设项目应当按照下列规定建设海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力；（二）道路与广场建设应当实现对道路与广场雨水的收集、净化和利用，非机动车道、人行道、停车场、广场等应当使用透水铺装，并增强绿化带对雨水的消纳功能；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量。
按项核对办理要求
-/
def check_660871b695af_13 : Rule :=
  ⟨"建设项目应当按照下列规定建设海绵城市设施：", .duty, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力", "道路与广场建设应当实现对道路与广场雨水的收集、净化和利用，非机动车道、人行道、停车场、广场等应当使用透水铺装，并增强绿化带对雨水的消纳功能", "公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设应当改造和消除城市易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量"]⟩
theorem rule_660871b695af_13 (i : Nat) (e : Evidence) :
    review check_660871b695af_13 i e = positive check_660871b695af_13.mode ↔
    e.scope check_660871b695af_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_660871b695af_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_660871b695af_13 i e
example : tests check_660871b695af_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第二十一条（节选）　海绵城市设施的运行维护责任人按照下列规定确定：（一）市政道路、市政园林绿地、市政排水设施等市政设施中的海绵城市设施，由市政设施管理部门或者其委托的单位负责；（二）公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托的单位负责；（三）通过特许经营、政府和社会资本合作等模式建设的海绵城市设施，由合同约定的运行维护主体负责；（四）运行维护责任人不明确的，按照“谁使用、谁维护”的原则确定。
按项核对办理规定
-/
def check_660871b695af_21 : Rule :=
  ⟨"海绵城市设施的运行维护责任人按照下列规定确定：", .standard, ["市政道路、市政园林绿地、市政排水设施等市政设施中的海绵城市设施，由市政设施管理部门或者其委托的单位负责", "公共建筑、商业楼宇、住宅小区、工业厂区等的海绵城市设施，由所有权人或者其委托的单位负责", "通过特许经营、政府和社会资本合作等模式建设的海绵城市设施，由合同约定的运行维护主体负责", "运行维护责任人不明确的，按照“谁使用、谁维护”的原则确定"]⟩
theorem rule_660871b695af_21 (i : Nat) (e : Evidence) :
    review check_660871b695af_21 i e = positive check_660871b695af_21.mode ↔
    e.scope check_660871b695af_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_660871b695af_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_660871b695af_21 i e
example : tests check_660871b695af_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
