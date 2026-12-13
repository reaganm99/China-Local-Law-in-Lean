import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五十二条（节选）　市、县、区人民政府相关行政主管部门应当依法履行职责，做好下列工作：（一）公安机关负责依法查处住宅小区内影响治安管理的违法行为，开展智慧安防、保安服务、养犬、房屋租赁等监督管理，并依法处理住宅小区内的交通事故；负责日常消防监督检查、开展消防宣传教育；（二）城市管理部门负责依法查处违法建设、擅自占用和损坏住宅小区公共绿化、损害市容环境等违法行为，加强对生活垃圾的收集、运输和处理的监督管理；
按共同前提逐项核对前两项归属
-/
def check_f5f9713e0230_52 : Rule :=
  ⟨"市、县、区人民政府相关行政主管部门应当依法履行职责，做好下列工作", .member, "公安机关负责依法查处住宅小区内影响治安管理的违法行为，开展智慧安防、保安服务、养犬、房屋租赁等监督管理，并依法处理住宅小区内的交通事故；负责日常消防监督检查、开展消防宣传教育", "城市管理部门负责依法查处违法建设、擅自占用和损坏住宅小区公共绿化、损害市容环境等违法行为，加强对生活垃圾的收集、运输和处理的监督管理"⟩
theorem rule_f5f9713e0230_52 (e : Evidence) (i : Position) :
    review check_f5f9713e0230_52 e i = .listed ↔
    e.applies check_f5f9713e0230_52 i (words check_f5f9713e0230_52 i) = .yes ∧
    e.fact check_f5f9713e0230_52 i (words check_f5f9713e0230_52 i) = .yes :=
  positive_iff check_f5f9713e0230_52 e i
example : tests check_f5f9713e0230_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十六条（节选）　禁止对历史建筑进行下列活动：（一）在建筑物上刻划、涂污；（二）在建筑物内堆放易燃、易爆和腐蚀性的物品；
按共同前提逐项核对前两项归属
-/
def check_1729a8f7a203_26 : Rule :=
  ⟨"禁止对历史建筑进行下列活动", .member, "在建筑物上刻划、涂污", "在建筑物内堆放易燃、易爆和腐蚀性的物品"⟩
theorem rule_1729a8f7a203_26 (e : Evidence) (i : Position) :
    review check_1729a8f7a203_26 e i = .listed ↔
    e.applies check_1729a8f7a203_26 i (words check_1729a8f7a203_26 i) = .yes ∧
    e.fact check_1729a8f7a203_26 i (words check_1729a8f7a203_26 i) = .yes :=
  positive_iff check_1729a8f7a203_26 e i
example : tests check_1729a8f7a203_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第三十九条（节选）　市政设施管理范围含义：（一）城市道路设施管理范围是指：车行道（快车道、慢车道、混行车道）、人行道、路肩、广场、停车场、隔离带等以及已征用或划拨的规划红线范围内的城市道路建设用地；城市道路范围内的行道树、车行道隔离绿带、绿地、街心公园、花园、其他道路绿地及其附属设施；城市道路照明设施及其附属设施、路名牌、人行道护栏、车行道隔离栏、安全岛等；（二）城市桥涵设施管理范围是指：城市桥梁（含立交桥、人行天桥）、隧道、涵洞、地下人行通道等以及桥梁净空和安全保护区域；
按共同前提逐项核对前两项归属
-/
def check_9ed1898c7425_39 : Rule :=
  ⟨"市政设施管理范围含义", .member, "城市道路设施管理范围是指：车行道（快车道、慢车道、混行车道）、人行道、路肩、广场、停车场、隔离带等以及已征用或划拨的规划红线范围内的城市道路建设用地；城市道路范围内的行道树、车行道隔离绿带、绿地、街心公园、花园、其他道路绿地及其附属设施；城市道路照明设施及其附属设施、路名牌、人行道护栏、车行道隔离栏、安全岛等", "城市桥涵设施管理范围是指：城市桥梁（含立交桥、人行天桥）、隧道、涵洞、地下人行通道等以及桥梁净空和安全保护区域"⟩
theorem rule_9ed1898c7425_39 (e : Evidence) (i : Position) :
    review check_9ed1898c7425_39 e i = .listed ↔
    e.applies check_9ed1898c7425_39 i (words check_9ed1898c7425_39 i) = .yes ∧
    e.fact check_9ed1898c7425_39 i (words check_9ed1898c7425_39 i) = .yes :=
  positive_iff check_9ed1898c7425_39 e i
example : tests check_9ed1898c7425_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
