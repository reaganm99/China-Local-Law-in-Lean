import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第十三条（节选）　村民建设住房，应当向村民委员会提出申请并提供下列资料：（一）建房申请书；（二）农村宅基地和建房（规划许可）申请表；（三）农村宅基地使用承诺书；（四）住房建设设计方案；（五）申请人身份证、户口簿等有关身份证明。
清单义务适用
-/
def check_a48e59a5e5f7_13 : Rule := ⟨.duty, "村民建设住房，应当向村民委员会提出申请并提供下列资料：", ["建房申请书", "农村宅基地和建房（规划许可）申请表", "农村宅基地使用承诺书", "住房建设设计方案", "申请人身份证、户口簿等有关身份证明"]⟩
theorem rule_a48e59a5e5f7_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_a48e59a5e5f7_13.items[k]? = some s) (a : eligible e s) :
    review check_a48e59a5e5f7_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a48e59a5e5f7_13 e k s h a
example : tests check_a48e59a5e5f7_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十条（节选）　在森林公园管理服务区内，禁止从事下列建设活动：（一）开发房地产；（二）建设工厂、高尔夫球场、垃圾处理场、光伏发电、风力发电、抽水蓄能电站、非森林公园自用的水力发电等项目；（三）建设畜禽养殖场、养殖小区；（四）法律、法规禁止的其他建设活动。
清单禁止适用
-/
def check_61a10b6a14ea_10 : Rule := ⟨.prohibition, "在森林公园管理服务区内，禁止从事下列建设活动：", ["开发房地产", "建设工厂、高尔夫球场、垃圾处理场、光伏发电、风力发电、抽水蓄能电站、非森林公园自用的水力发电等项目", "建设畜禽养殖场、养殖小区", "法律、法规禁止的其他建设活动"]⟩
theorem rule_61a10b6a14ea_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_61a10b6a14ea_10.items[k]? = some s) (a : eligible e s) :
    review check_61a10b6a14ea_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_61a10b6a14ea_10 e k s h a
example : tests check_61a10b6a14ea_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十一条（节选）　在森林公园一般游憩区内，禁止从事下列建设活动：（一）本条例第十条所列建设活动；（二）在居民住宅规划区外新建、改建、扩建居民住宅；（三）在旅游服务设施规划区外建设住宿、餐饮、购物、娱乐等设施。
清单禁止适用
-/
def check_61a10b6a14ea_11 : Rule := ⟨.prohibition, "在森林公园一般游憩区内，禁止从事下列建设活动：", ["本条例第十条所列建设活动", "在居民住宅规划区外新建、改建、扩建居民住宅", "在旅游服务设施规划区外建设住宿、餐饮、购物、娱乐等设施"]⟩
theorem rule_61a10b6a14ea_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_61a10b6a14ea_11.items[k]? = some s) (a : eligible e s) :
    review check_61a10b6a14ea_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_61a10b6a14ea_11 e k s h a
example : tests check_61a10b6a14ea_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第十二条（节选）　在森林公园核心景观区内，禁止从事下列建设活动：（一）本条例第十条所列建设活动；（二）新建、改建、扩建居民住宅；（三）建设住宿、餐饮、购物、娱乐等设施。
清单禁止适用
-/
def check_61a10b6a14ea_12 : Rule := ⟨.prohibition, "在森林公园核心景观区内，禁止从事下列建设活动：", ["本条例第十条所列建设活动", "新建、改建、扩建居民住宅", "建设住宿、餐饮、购物、娱乐等设施"]⟩
theorem rule_61a10b6a14ea_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_61a10b6a14ea_12.items[k]? = some s) (a : eligible e s) :
    review check_61a10b6a14ea_12 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_61a10b6a14ea_12 e k s h a
example : tests check_61a10b6a14ea_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第三十二条（节选）　在孙水河流域饮用水水源一级保护区内，禁止从事本条例第三十一条规定的活动，同时禁止从事下列活动：（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）网箱养殖、拦网养殖、投饵养殖，从事旅游、游泳、垂钓、水上运动或者其他可能污染饮用水水体的活动。
清单禁止适用
-/
def check_eda45f650239_32 : Rule := ⟨.prohibition, "在孙水河流域饮用水水源一级保护区内，禁止从事本条例第三十一条规定的活动，同时禁止从事下列活动：", ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "网箱养殖、拦网养殖、投饵养殖，从事旅游、游泳、垂钓、水上运动或者其他可能污染饮用水水体的活动"]⟩
theorem rule_eda45f650239_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_eda45f650239_32.items[k]? = some s) (a : eligible e s) :
    review check_eda45f650239_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_eda45f650239_32 e k s h a
example : tests check_eda45f650239_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第七条（节选）　公民应当遵守下列公共秩序文明行为规范：（一）礼貌待人，文明用语，不说脏话；（二）邻里和睦，不倚强凌弱，不搬弄是非；（三）在公共场所不大声喧哗，不打赤膊；（四）进行集会、经营、文化娱乐、体育锻炼等活动时，合理使用场地和音响设备，不得干扰他人正常工作和生活；（五）在医院、图书馆、纪念馆、博物馆、影剧院、公共交通工具等公共场所内控制电子设备音量；（六）使用公共设施、参加公共活动时有序排队，主动礼让老、弱、病、残、孕、幼人员，不插队、抢座、霸座；（七）搭乘公共交通工具时先下后上，乘坐电梯时先出后进，上下楼梯时靠右行走；（八）爱护公共财物，不得损毁文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施；（九）不得高空抛掷物品；（十）文明经营，不喊站揽客，不违规摆摊设点、占道经营；（十一）携带犬只出户的，为犬只佩戴犬牌，牵引犬绳，主动避让他人，不得携带除导盲犬以外的犬只搭乘公共交通工具或者进入机关办公区、医院、学校、体育馆、图书馆、博物馆、影剧院、候车室、餐馆、宾馆、商场等场所；（十二）其他维护公共秩序的文明行为规范。
清单义务适用
-/
def check_b0d5e4261d63_7 : Rule := ⟨.duty, "公民应当遵守下列公共秩序文明行为规范：", ["礼貌待人，文明用语，不说脏话", "邻里和睦，不倚强凌弱，不搬弄是非", "在公共场所不大声喧哗，不打赤膊", "进行集会、经营、文化娱乐、体育锻炼等活动时，合理使用场地和音响设备，不得干扰他人正常工作和生活", "在医院、图书馆、纪念馆、博物馆、影剧院、公共交通工具等公共场所内控制电子设备音量", "使用公共设施、参加公共活动时有序排队，主动礼让老、弱、病、残、孕、幼人员，不插队、抢座、霸座", "搭乘公共交通工具时先下后上，乘坐电梯时先出后进，上下楼梯时靠右行走", "爱护公共财物，不得损毁文化体育、环境卫生、园林绿化、道路交通、公益广告、安全防护等公共设施", "不得高空抛掷物品", "文明经营，不喊站揽客，不违规摆摊设点、占道经营", "携带犬只出户的，为犬只佩戴犬牌，牵引犬绳，主动避让他人，不得携带除导盲犬以外的犬只搭乘公共交通工具或者进入机关办公区、医院、学校、体育馆、图书馆、博物馆、影剧院、候车室、餐馆、宾馆、商场等场所", "其他维护公共秩序的文明行为规范"]⟩
theorem rule_b0d5e4261d63_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d5e4261d63_7.items[k]? = some s) (a : eligible e s) :
    review check_b0d5e4261d63_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b0d5e4261d63_7 e k s h a
example : tests check_b0d5e4261d63_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第九条（节选）　公民应当遵守下列交通文明行为规范：（一）车辆按照交通信号通行，不得违规变道或者掉头；（二）按照规定使用安全带或者佩戴安全头盔；（三）按照规定使用车灯、喇叭，礼让行人，低速通过积水路段；（四）按照规定停放车辆，不得占用消防通道、应急通道、人行道、盲道等；（五）车辆不得违规停靠上下乘客、装卸货物，公交车、出租车等营运车辆不得违规拒载乘客；（六）乘车人不得干扰驾驶人安全驾驶，驾驶人、乘车人不得向车外抛掷物品；（七）行人按照交通信号通行，不得随意横穿道路，不得跨越、倚坐道路隔离设施；（八）不在车道内拦车、兜售物品、散发宣传品、招揽生意；（九）不得以摆放物品、私装地锁等方式妨碍公用停车位使用；（十）其他维护交通秩序的文明行为规范。
清单义务适用
-/
def check_b0d5e4261d63_9 : Rule := ⟨.duty, "公民应当遵守下列交通文明行为规范：", ["车辆按照交通信号通行，不得违规变道或者掉头", "按照规定使用安全带或者佩戴安全头盔", "按照规定使用车灯、喇叭，礼让行人，低速通过积水路段", "按照规定停放车辆，不得占用消防通道、应急通道、人行道、盲道等", "车辆不得违规停靠上下乘客、装卸货物，公交车、出租车等营运车辆不得违规拒载乘客", "乘车人不得干扰驾驶人安全驾驶，驾驶人、乘车人不得向车外抛掷物品", "行人按照交通信号通行，不得随意横穿道路，不得跨越、倚坐道路隔离设施", "不在车道内拦车、兜售物品、散发宣传品、招揽生意", "不得以摆放物品、私装地锁等方式妨碍公用停车位使用", "其他维护交通秩序的文明行为规范"]⟩
theorem rule_b0d5e4261d63_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d5e4261d63_9.items[k]? = some s) (a : eligible e s) :
    review check_b0d5e4261d63_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b0d5e4261d63_9 e k s h a
example : tests check_b0d5e4261d63_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十条（节选）　公民应当遵守下列旅游文明行为规范：（一）参观游览时按规定购票；（二）爱护旅游资源，不在景物上刻划、涂污，不违规攀爬景物、树木；（三）不违规拍照、录像；（四）保护红色文化遗存，不得从事有损纪念英雄烈士环境和氛围的活动；（五）旅游从业人员不得擅自变更旅游行程，不得诱导、欺骗、强迫旅游者消费；（六）其他维护旅游秩序的文明行为规范。
清单义务适用
-/
def check_b0d5e4261d63_10 : Rule := ⟨.duty, "公民应当遵守下列旅游文明行为规范：", ["参观游览时按规定购票", "爱护旅游资源，不在景物上刻划、涂污，不违规攀爬景物、树木", "不违规拍照、录像", "保护红色文化遗存，不得从事有损纪念英雄烈士环境和氛围的活动", "旅游从业人员不得擅自变更旅游行程，不得诱导、欺骗、强迫旅游者消费", "其他维护旅游秩序的文明行为规范"]⟩
theorem rule_b0d5e4261d63_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d5e4261d63_10.items[k]? = some s) (a : eligible e s) :
    review check_b0d5e4261d63_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b0d5e4261d63_10 e k s h a
example : tests check_b0d5e4261d63_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十一条（节选）　公民应当遵守下列网络电信文明行为规范：（一）传播积极健康向上的信息，不编造、发布或者传播虚假、低俗暴力、封建迷信等信息；（二）不侵犯他人隐私，不非法收集、使用他人信息；（三）不拨打骚扰电话，不发送骚扰信息；（四）不以发帖、跟帖、转帖、评论等方式侮辱、诽谤他人；（五）其他维护网络电信秩序的文明行为规范。
清单义务适用
-/
def check_b0d5e4261d63_11 : Rule := ⟨.duty, "公民应当遵守下列网络电信文明行为规范：", ["传播积极健康向上的信息，不编造、发布或者传播虚假、低俗暴力、封建迷信等信息", "不侵犯他人隐私，不非法收集、使用他人信息", "不拨打骚扰电话，不发送骚扰信息", "不以发帖、跟帖、转帖、评论等方式侮辱、诽谤他人", "其他维护网络电信秩序的文明行为规范"]⟩
theorem rule_b0d5e4261d63_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d5e4261d63_11.items[k]? = some s) (a : eligible e s) :
    review check_b0d5e4261d63_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b0d5e4261d63_11 e k s h a
example : tests check_b0d5e4261d63_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十四条（节选）　公民应当遵守下列家庭文明行为规范：（一）传承孝贤美德，尊重长辈，孝敬老人；（二）夫妻和睦，互相忠实、尊重、关爱；（三）重视家庭教育，关心爱护未成年人，引导未成年人养成文明行为习惯；（四）节约粮食，按照日常生活实际需要采购、储存和制作食品，外出就餐时合理点餐、取餐；（五）移风易俗，文明节俭操办婚丧喜庆祭祀事宜，不大操大办，不铺张浪费；（六）其他维护家庭文明的行为规范。
清单义务适用
-/
def check_b0d5e4261d63_14 : Rule := ⟨.duty, "公民应当遵守下列家庭文明行为规范：", ["传承孝贤美德，尊重长辈，孝敬老人", "夫妻和睦，互相忠实、尊重、关爱", "重视家庭教育，关心爱护未成年人，引导未成年人养成文明行为习惯", "节约粮食，按照日常生活实际需要采购、储存和制作食品，外出就餐时合理点餐、取餐", "移风易俗，文明节俭操办婚丧喜庆祭祀事宜，不大操大办，不铺张浪费", "其他维护家庭文明的行为规范"]⟩
theorem rule_b0d5e4261d63_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b0d5e4261d63_14.items[k]? = some s) (a : eligible e s) :
    review check_b0d5e4261d63_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b0d5e4261d63_14 e k s h a
example : tests check_b0d5e4261d63_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
