import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十六条（节选）　国家机关和有关单位的工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对见义勇为行为不及时认定或者认定失误，造成不良后果和影响的；（二）对见义勇为人员不及时救治的；
按共同前提逐项核对前两项归属
-/
def check_17d1838a5481_36 : Rule :=
  ⟨"国家机关和有关单位的工作人员，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对见义勇为行为不及时认定或者认定失误，造成不良后果和影响的", "对见义勇为人员不及时救治的"⟩
theorem rule_17d1838a5481_36 (e : Evidence) (i : Position) :
    review check_17d1838a5481_36 e i = .listed ↔
    e.applies check_17d1838a5481_36 i (words check_17d1838a5481_36 i) = .yes ∧
    e.fact check_17d1838a5481_36 i (words check_17d1838a5481_36 i) = .yes :=
  positive_iff check_17d1838a5481_36 e i
example : tests check_17d1838a5481_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十一条（节选）　经检查，孕妇有下列情形之一的，应当进行产前诊断，并提出医学意见：（一）发现或者怀疑胎儿异常的；（二）年龄超过35周岁的初产妇；
按共同前提逐项核对前两项归属
-/
def check_27584b7c4922_11 : Rule :=
  ⟨"经检查，孕妇有下列情形之一的，应当进行产前诊断，并提出医学意见", .member, "发现或者怀疑胎儿异常的", "年龄超过35周岁的初产妇"⟩
theorem rule_27584b7c4922_11 (e : Evidence) (i : Position) :
    review check_27584b7c4922_11 e i = .listed ↔
    e.applies check_27584b7c4922_11 i (words check_27584b7c4922_11 i) = .yes ∧
    e.fact check_27584b7c4922_11 i (words check_27584b7c4922_11 i) = .yes :=
  positive_iff check_27584b7c4922_11 e i
example : tests check_27584b7c4922_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十二条（节选）　公民应当文明出行，自觉遵守下列规定：（一）应当在人行道内行走，没有人行道的靠道路右侧行走，通过有交通信号指示的路口，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施；（二）乘坐公共交通工具，主动为老、幼、病、残、孕乘客让座，不得强行占座；
按共同前提逐项核对前两项归属
-/
def check_7b990d1ddba2_12 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .member, "应当在人行道内行走，没有人行道的靠道路右侧行走，通过有交通信号指示的路口，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施", "乘坐公共交通工具，主动为老、幼、病、残、孕乘客让座，不得强行占座"⟩
theorem rule_7b990d1ddba2_12 (e : Evidence) (i : Position) :
    review check_7b990d1ddba2_12 e i = .listed ↔
    e.applies check_7b990d1ddba2_12 i (words check_7b990d1ddba2_12 i) = .yes ∧
    e.fact check_7b990d1ddba2_12 i (words check_7b990d1ddba2_12 i) = .yes :=
  positive_iff check_7b990d1ddba2_12 e i
example : tests check_7b990d1ddba2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三十九条（节选）　本条例中下列用语的含义：（一）电信设备：包括基站、中继站、微波站、直放站、室内分布系统、无线局域网系统、有线接入设备、公用电话终端、路由器、交换机、无线电导航设备、卫星定位设备，以及数据中心和提供智能计算、云计算、边缘计算、区块链、网络存储及应用的高性能计算机、服务器等物理设施；（二）电信线路：包括电信光（电）缆、电力电缆、配线、交接箱、分（配）线盒、管道、槽道、人井（手孔）、杆路（电杆、拉线、吊线）等支撑加固和保护装置，以及标石、标识牌、井盖等附属设施；
按共同前提逐项核对前两项归属
-/
def check_2b94c47f8c63_39 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "电信设备：包括基站、中继站、微波站、直放站、室内分布系统、无线局域网系统、有线接入设备、公用电话终端、路由器、交换机、无线电导航设备、卫星定位设备，以及数据中心和提供智能计算、云计算、边缘计算、区块链、网络存储及应用的高性能计算机、服务器等物理设施", "电信线路：包括电信光（电）缆、电力电缆、配线、交接箱、分（配）线盒、管道、槽道、人井（手孔）、杆路（电杆、拉线、吊线）等支撑加固和保护装置，以及标石、标识牌、井盖等附属设施"⟩
theorem rule_2b94c47f8c63_39 (e : Evidence) (i : Position) :
    review check_2b94c47f8c63_39 e i = .listed ↔
    e.applies check_2b94c47f8c63_39 i (words check_2b94c47f8c63_39 i) = .yes ∧
    e.fact check_2b94c47f8c63_39 i (words check_2b94c47f8c63_39 i) = .yes :=
  positive_iff check_2b94c47f8c63_39 e i
example : tests check_2b94c47f8c63_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第四十六条（节选）　电网企业应当在下列地点和位置设置安全警示标志：（一）人口密集地段的架空输配电线路杆塔；（二）人员及车辆（机械）活动频繁区域的架空输配电线路杆塔；
按共同前提逐项核对前两项归属
-/
def check_24a561237054_46 : Rule :=
  ⟨"电网企业应当在下列地点和位置设置安全警示标志", .member, "人口密集地段的架空输配电线路杆塔", "人员及车辆（机械）活动频繁区域的架空输配电线路杆塔"⟩
theorem rule_24a561237054_46 (e : Evidence) (i : Position) :
    review check_24a561237054_46 e i = .listed ↔
    e.applies check_24a561237054_46 i (words check_24a561237054_46 i) = .yes ∧
    e.fact check_24a561237054_46 i (words check_24a561237054_46 i) = .yes :=
  positive_iff check_24a561237054_46 e i
example : tests check_24a561237054_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
