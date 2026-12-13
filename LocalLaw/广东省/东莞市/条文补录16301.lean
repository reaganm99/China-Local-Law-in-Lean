import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二十六条（节选）　下列场所和区域禁止携带犬只进入，但残疾人携带导盲犬、扶助犬等工作犬除外：（一）公共汽车、轨道交通等公共交通工具和公共交通售票厅、候车室、候机室、候船室；（二）博物馆、展览馆、体育馆、图书馆、影剧院等公共文化体育设施，以及酒店和大中型购物场所；
按引导语核对前两项的归属
-/
def check_f7977615917f_26 : Rule :=
  ⟨"下列场所和区域禁止携带犬只进入，但残疾人携带导盲犬、扶助犬等工作犬除外", .member, "公共汽车、轨道交通等公共交通工具和公共交通售票厅、候车室、候机室、候船室", "博物馆、展览馆、体育馆、图书馆、影剧院等公共文化体育设施，以及酒店和大中型购物场所"⟩
theorem rule_f7977615917f_26 (e : Evidence) (i : Position) :
    review check_f7977615917f_26 e i = .listed ↔
    e.applies check_f7977615917f_26 i (words check_f7977615917f_26 i) = .yes ∧
    e.fact check_f7977615917f_26 i (words check_f7977615917f_26 i) = .yes :=
  positive_iff check_f7977615917f_26 e i
example : tests check_f7977615917f_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第三十三条（节选）　公安机关或者其他有关部门及其工作人员违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）无正当理由不予办理或者拖延办理登记建档、变更、注销手续，以及其他未按规定履行养犬管理职责的；（二）擅自收取养犬管理费用的；
按引导语核对前两项的归属
-/
def check_f7977615917f_33 : Rule :=
  ⟨"公安机关或者其他有关部门及其工作人员违反本条例规定，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "无正当理由不予办理或者拖延办理登记建档、变更、注销手续，以及其他未按规定履行养犬管理职责的", "擅自收取养犬管理费用的"⟩
theorem rule_f7977615917f_33 (e : Evidence) (i : Position) :
    review check_f7977615917f_33 e i = .listed ↔
    e.applies check_f7977615917f_33 i (words check_f7977615917f_33 i) = .yes ∧
    e.fact check_f7977615917f_33 i (words check_f7977615917f_33 i) = .yes :=
  positive_iff check_f7977615917f_33 e i
example : tests check_f7977615917f_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第九条（节选）　公民应当维护公共场所秩序，自觉遵守以下文明行为规范：（一）有序排队，禁止推搡、起哄，保持适当距离；（二）乘坐升降电梯先出后进，乘坐扶手电梯按照安全规则依次有序；
按引导语核对前两项的归属
-/
def check_c6ed0a405891_9 : Rule :=
  ⟨"公民应当维护公共场所秩序，自觉遵守以下文明行为规范", .member, "有序排队，禁止推搡、起哄，保持适当距离", "乘坐升降电梯先出后进，乘坐扶手电梯按照安全规则依次有序"⟩
theorem rule_c6ed0a405891_9 (e : Evidence) (i : Position) :
    review check_c6ed0a405891_9 e i = .listed ↔
    e.applies check_c6ed0a405891_9 i (words check_c6ed0a405891_9 i) = .yes ∧
    e.fact check_c6ed0a405891_9 i (words check_c6ed0a405891_9 i) = .yes :=
  positive_iff check_c6ed0a405891_9 e i
example : tests check_c6ed0a405891_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十二条（节选）　公民应当维护交通秩序，自觉遵守以下文明行为规范：（一）驾驶车辆时，专注驾驶，不实施影响安全驾驶的行为，不以手持方式使用手机等通讯设备或者其他电子产品，不向车外抛洒物品，不使用闪光灯的方式催促正常停靠的校车，不违规鸣喇叭，不随意变道、穿插、加塞、占用应急车道；（二）驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，应当减速慢行,礼让行人；
按引导语核对前两项义务
-/
def check_c6ed0a405891_12 : Rule :=
  ⟨"公民应当维护交通秩序，自觉遵守以下文明行为规范", .must, "驾驶车辆时，专注驾驶，不实施影响安全驾驶的行为，不以手持方式使用手机等通讯设备或者其他电子产品，不向车外抛洒物品，不使用闪光灯的方式催促正常停靠的校车，不违规鸣喇叭，不随意变道、穿插、加塞、占用应急车道", "驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，应当减速慢行,礼让行人"⟩
theorem rule_c6ed0a405891_12 (e : Evidence) (i : Position) :
    review check_c6ed0a405891_12 e i = .fulfilled ↔
    e.applies check_c6ed0a405891_12 i (words check_c6ed0a405891_12 i) = .yes ∧
    e.fact check_c6ed0a405891_12 i (words check_c6ed0a405891_12 i) = .yes :=
  positive_iff check_c6ed0a405891_12 e i
example : tests check_c6ed0a405891_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十六条（节选）　医患双方应当共同维护良好医疗秩序，共创和谐医患关系，自觉遵守以下文明行为规范：（一）患者及其家属应当尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静，听从工作人员指引，配合开展诊疗活动，按照指引处理医疗废物；（二）患者及其家属应当通过合法途径处理医疗纠纷，不扰乱医疗秩序；
按引导语核对前两项义务
-/
def check_c6ed0a405891_16 : Rule :=
  ⟨"医患双方应当共同维护良好医疗秩序，共创和谐医患关系，自觉遵守以下文明行为规范", .must, "患者及其家属应当尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静，听从工作人员指引，配合开展诊疗活动，按照指引处理医疗废物", "患者及其家属应当通过合法途径处理医疗纠纷，不扰乱医疗秩序"⟩
theorem rule_c6ed0a405891_16 (e : Evidence) (i : Position) :
    review check_c6ed0a405891_16 e i = .fulfilled ↔
    e.applies check_c6ed0a405891_16 i (words check_c6ed0a405891_16 i) = .yes ∧
    e.fact check_c6ed0a405891_16 i (words check_c6ed0a405891_16 i) = .yes :=
  positive_iff check_c6ed0a405891_16 e i
example : tests check_c6ed0a405891_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第二十五条（节选）　弘扬社会正气，践行文明生活方式，倡导以下行为：（一）参加抢险救灾救人，依法制止违法犯罪行为等见义勇为行为，对实施见义勇为的人员，应当按照有关规定给予表彰和奖励；（二）助人为乐，守望相助，互相关爱，为空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难的人员，提供力所能及的帮助，鼓励为有需要帮助的人拨打紧急服务类电话，帮助其寻求救助；
按引导语核对前两项的归属
-/
def check_c6ed0a405891_25 : Rule :=
  ⟨"弘扬社会正气，践行文明生活方式，倡导以下行为", .member, "参加抢险救灾救人，依法制止违法犯罪行为等见义勇为行为，对实施见义勇为的人员，应当按照有关规定给予表彰和奖励", "助人为乐，守望相助，互相关爱，为空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难的人员，提供力所能及的帮助，鼓励为有需要帮助的人拨打紧急服务类电话，帮助其寻求救助"⟩
theorem rule_c6ed0a405891_25 (e : Evidence) (i : Position) :
    review check_c6ed0a405891_25 e i = .listed ↔
    e.applies check_c6ed0a405891_25 i (words check_c6ed0a405891_25 i) = .yes ∧
    e.fact check_c6ed0a405891_25 i (words check_c6ed0a405891_25 i) = .yes :=
  positive_iff check_c6ed0a405891_25 e i
example : tests check_c6ed0a405891_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
