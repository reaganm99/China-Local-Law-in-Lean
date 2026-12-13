import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据国家和省、市的有关规划，按照下列要求建设公共体育设施：（一）市、县（市、区）应当建有公共体育场、体育馆、全民健身活动中心、游泳馆、滑冰场馆、体育公园、球类场地、健身广场。（二）乡镇（街道）应当建有全民健身广场、篮球场、足球场、健身步道、室内多功能健身场馆等全民健身设施。（三）乡村（社区）应当建有室内健身场地、室外健身广场，并配备全民健身设施。（四）新建居住社区内应当至少配建一片非标准足球场地设施，既有城市社区因地制宜配建社区足球场地设施。
按项核对办理要求
-/
def check_538ab0144956_10 : Rule :=
  ⟨"市、县（市、区）人民政府应当根据国家和省、市的有关规划，按照下列要求建设公共体育设施：", .duty, ["市、县（市、区）应当建有公共体育场、体育馆、全民健身活动中心、游泳馆、滑冰场馆、体育公园、球类场地、健身广场", "乡镇（街道）应当建有全民健身广场、篮球场、足球场、健身步道、室内多功能健身场馆等全民健身设施", "乡村（社区）应当建有室内健身场地、室外健身广场，并配备全民健身设施", "新建居住社区内应当至少配建一片非标准足球场地设施，既有城市社区因地制宜配建社区足球场地设施"]⟩
theorem rule_538ab0144956_10 (i : Nat) (e : Evidence) :
    review check_538ab0144956_10 i e = positive check_538ab0144956_10.mode ↔
    e.scope check_538ab0144956_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_538ab0144956_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_538ab0144956_10 i e
example : tests check_538ab0144956_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十三条（节选）　出租汽车客运驾驶员在营运中应遵守下列规定：（一）随车携带出租汽车道路运输证件、从业资格证和服务监督卡；（二）遵守交通法规，文明安全行车，不得随意停车、掉头、抢道；（三）遵纪守法，按时参加例会；（四）着装整洁，举止端庄，使用文明服务用语，不利用通话工具聊天，不得在车内吸烟；（五）保持车辆卫生、整洁，不得乱扔杂物，及时更换座套，标志齐全，完好有效；（六）服务监督卡与所驾车辆相符；（七）按计价器显示金额收费，主动出具出租汽车客运专用发票；（八）提醒乘客带好随身物品，发现遗失物品，及时归还失主；（九）接受道路运输管理机构执法人员的监督检查。
按项核对办理要求
-/
def check_4f130a964b2d_33 : Rule :=
  ⟨"出租汽车客运驾驶员在营运中应遵守下列规定：", .duty, ["随车携带出租汽车道路运输证件、从业资格证和服务监督卡", "遵守交通法规，文明安全行车，不得随意停车、掉头、抢道", "遵纪守法，按时参加例会", "着装整洁，举止端庄，使用文明服务用语，不利用通话工具聊天，不得在车内吸烟", "保持车辆卫生、整洁，不得乱扔杂物，及时更换座套，标志齐全，完好有效", "服务监督卡与所驾车辆相符", "按计价器显示金额收费，主动出具出租汽车客运专用发票", "提醒乘客带好随身物品，发现遗失物品，及时归还失主", "接受道路运输管理机构执法人员的监督检查"]⟩
theorem rule_4f130a964b2d_33 (i : Nat) (e : Evidence) :
    review check_4f130a964b2d_33 i e = positive check_4f130a964b2d_33.mode ↔
    e.scope check_4f130a964b2d_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f130a964b2d_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f130a964b2d_33 i e
example : tests check_4f130a964b2d_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项，制定地方性法规：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）除只能由法律规定的事项外，国家尚未制定法律或者行政法规的，根据本市实际，需要先行制定地方性法规的；（四）法律规定由地方性法规作出规定的。
按项核对地方立法事项
-/
def check_9c707c404940_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项，制定地方性法规：", .legislation, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要制定地方性法规的", "除只能由法律规定的事项外，国家尚未制定法律或者行政法规的，根据本市实际，需要先行制定地方性法规的", "法律规定由地方性法规作出规定的"]⟩
theorem rule_9c707c404940_7 (i : Nat) (e : Evidence) :
    review check_9c707c404940_7 i e = positive check_9c707c404940_7.mode ↔
    e.scope check_9c707c404940_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c707c404940_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c707c404940_7 i e
example : tests check_9c707c404940_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十一条（节选）　有下列材料的，应当一并提交：（一）立法调研报告，包括工作现状和立法的目的、依据、必要性、可行性，拟调整的社会关系以及立法的重点、难点，调研、论证和征求意见的情况；（二）上位法立法情况、外地立法经验等立法资料。
按项核对办理要求
-/
def check_9c707c404940_11 : Rule :=
  ⟨"有下列材料的，应当一并提交：", .duty, ["立法调研报告，包括工作现状和立法的目的、依据、必要性、可行性，拟调整的社会关系以及立法的重点、难点，调研、论证和征求意见的情况", "上位法立法情况、外地立法经验等立法资料"]⟩
theorem rule_9c707c404940_11 (i : Nat) (e : Evidence) :
    review check_9c707c404940_11 i e = positive check_9c707c404940_11.mode ↔
    e.scope check_9c707c404940_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c707c404940_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c707c404940_11 i e
example : tests check_9c707c404940_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第五条（节选）　下列规范性文件，应当报送县（市、区）人大常委会备案：（一）县（市、区）人民政府发布的决定、命令、规定、办法、细则等；（二）乡（镇）人民代表大会作出的决议、决定。
按项核对办理要求
-/
def check_70986d3f0121_5 : Rule :=
  ⟨"下列规范性文件，应当报送县（市、区）人大常委会备案：", .duty, ["县（市、区）人民政府发布的决定、命令、规定、办法、细则等", "乡（镇）人民代表大会作出的决议、决定"]⟩
theorem rule_70986d3f0121_5 (i : Nat) (e : Evidence) :
    review check_70986d3f0121_5 i e = positive check_70986d3f0121_5.mode ↔
    e.scope check_70986d3f0121_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70986d3f0121_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70986d3f0121_5 i e
example : tests check_70986d3f0121_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十五条（节选）　任何单位或者个人不得有下列用水行为：（一）擅自在城市公共供水管网或者庭院供水管网上取水；（二）擅自转供城市公共供水或者改变用水性质；（三）擅自安装、毁坏结算水表或者干扰结算水表计量；（四）绕过结算水表接管取水；（五）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_6b8c23510926_35 : Rule :=
  ⟨"任何单位或者个人不得有下列用水行为：", .ban, ["擅自在城市公共供水管网或者庭院供水管网上取水", "擅自转供城市公共供水或者改变用水性质", "擅自安装、毁坏结算水表或者干扰结算水表计量", "绕过结算水表接管取水", "法律、法规禁止的其他行为"]⟩
theorem rule_6b8c23510926_35 (i : Nat) (e : Evidence) :
    review check_6b8c23510926_35 i e = positive check_6b8c23510926_35.mode ↔
    e.scope check_6b8c23510926_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b8c23510926_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b8c23510926_35 i e
example : tests check_6b8c23510926_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四十八条（节选）　有下列情形需要对树木进行修剪的，应当由园林部门组织养护管理单位修剪，修剪费用由相关单位承担：（一）影响管线使用安全的；（二）遮挡交通信号灯、交通标志的；（三）影响他人采光、通风及安全，利害关系人提出修剪要求的；（四）其他影响公共利益和公共安全确需修剪的。
按项核对办理要求
-/
def check_0e413a032353_48 : Rule :=
  ⟨"有下列情形需要对树木进行修剪的，应当由园林部门组织养护管理单位修剪，修剪费用由相关单位承担：", .duty, ["影响管线使用安全的", "遮挡交通信号灯、交通标志的", "影响他人采光、通风及安全，利害关系人提出修剪要求的", "其他影响公共利益和公共安全确需修剪的"]⟩
theorem rule_0e413a032353_48 (i : Nat) (e : Evidence) :
    review check_0e413a032353_48 i e = positive check_0e413a032353_48.mode ↔
    e.scope check_0e413a032353_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e413a032353_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e413a032353_48 i e
example : tests check_0e413a032353_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十二条（节选）　市、县级人民政府有关部门应当按照职责分工对交通道路采取以下抑尘措施：（一）对道路工地实施围挡，产生扬尘的物料全面覆盖，做到文明清洁施工；（二）及时修补破损道路，减轻因路面颠簸造成的物料抛撒和地面扬尘污染；（三）科学绿化、硬化公共道路两侧、路肩和中间分隔带，减少风蚀和水蚀；（四）对公共道路实施高效清洁的清扫作业，及时清运道路积土、垃圾和其它遗撒物，并按照规定科学洒水降尘。
按项核对办理要求
-/
def check_685506ab50f3_42 : Rule :=
  ⟨"市、县级人民政府有关部门应当按照职责分工对交通道路采取以下抑尘措施：", .duty, ["对道路工地实施围挡，产生扬尘的物料全面覆盖，做到文明清洁施工", "及时修补破损道路，减轻因路面颠簸造成的物料抛撒和地面扬尘污染", "科学绿化、硬化公共道路两侧、路肩和中间分隔带，减少风蚀和水蚀", "对公共道路实施高效清洁的清扫作业，及时清运道路积土、垃圾和其它遗撒物，并按照规定科学洒水降尘"]⟩
theorem rule_685506ab50f3_42 (i : Nat) (e : Evidence) :
    review check_685506ab50f3_42 i e = positive check_685506ab50f3_42.mode ↔
    e.scope check_685506ab50f3_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_685506ab50f3_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_685506ab50f3_42 i e
example : tests check_685506ab50f3_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第九条（节选）　爱卫会主要履行下列职责:(一)宣传、贯彻、实施与爱国卫生相关的法律、法规、规章和方针政策;(二)组织制定本行政区域的爱国卫生工作规划、计划、规范和标准;(三)对爱国卫生工作进行组织动员、协调调度、督导指导、考核评价;(四)组织开展爱国卫生工作培训、交流合作和科学研究;(五)承办本级人民政府交办的其他爱国卫生工作。
按项核对明列职责
-/
def check_b79d3df4ead1_9 : Rule :=
  ⟨"爱卫会主要履行下列职责:", .role, ["宣传、贯彻、实施与爱国卫生相关的法律、法规、规章和方针政策", "组织制定本行政区域的爱国卫生工作规划、计划、规范和标准", "对爱国卫生工作进行组织动员、协调调度、督导指导、考核评价", "组织开展爱国卫生工作培训、交流合作和科学研究", "承办本级人民政府交办的其他爱国卫生工作"]⟩
theorem rule_b79d3df4ead1_9 (i : Nat) (e : Evidence) :
    review check_b79d3df4ead1_9 i e = positive check_b79d3df4ead1_9.mode ↔
    e.scope check_b79d3df4ead1_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b79d3df4ead1_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b79d3df4ead1_9 i e
example : tests check_b79d3df4ead1_9 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第二十五条（节选）　城市环境卫生应当符合下列标准:(一)城市主次干道和街巷路面平整干净,照明完善;(二)生活垃圾分类和收集容器配置齐全,收集运输体系完善,做到日产日清、分类处理;(三)公共厕所设置规范、布局合理、清洁卫生、设施设备完好;(四)城市水面、绿地保持洁净美观;(五)商业综合体、大中型超市、集(农)贸市场等场所卫生制度健全,管理规范,设施设备齐全,配备与经营规模相适应的卫生管理和保洁人员;(六)建筑工地符合国家卫生和环保标准,待建工地按规定管理,围挡规范;(七)单位和居民小区的庭院、楼道等公共区域或者公共部位保持干净整洁,无乱堆乱放,无违规饲养家畜家禽;(八)国家、省规定的其他城市环境卫生要求。
按项核对办理要求
-/
def check_b79d3df4ead1_25 : Rule :=
  ⟨"城市环境卫生应当符合下列标准:", .duty, ["城市主次干道和街巷路面平整干净,照明完善", "生活垃圾分类和收集容器配置齐全,收集运输体系完善,做到日产日清、分类处理", "公共厕所设置规范、布局合理、清洁卫生、设施设备完好", "城市水面、绿地保持洁净美观", "商业综合体、大中型超市、集(农)贸市场等场所卫生制度健全,管理规范,设施设备齐全,配备与经营规模相适应的卫生管理和保洁人员", "建筑工地符合国家卫生和环保标准,待建工地按规定管理,围挡规范", "单位和居民小区的庭院、楼道等公共区域或者公共部位保持干净整洁,无乱堆乱放,无违规饲养家畜家禽", "国家、省规定的其他城市环境卫生要求"]⟩
theorem rule_b79d3df4ead1_25 (i : Nat) (e : Evidence) :
    review check_b79d3df4ead1_25 i e = positive check_b79d3df4ead1_25.mode ↔
    e.scope check_b79d3df4ead1_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b79d3df4ead1_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b79d3df4ead1_25 i e
example : tests check_b79d3df4ead1_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
