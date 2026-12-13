import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第四十条（节选）　单位和个人违反本条例第三十条规定的，视情形作出如下处罚：（一）擅自在住宅小区业主共有区域内设置地桩、地锁等障碍物的，由房产管理主管部门责令限期改正，并依照物业管理法律、法规的相关规定处罚；（二）擅自在道路上和其他公共区域以及未取得专属使用权的车位上设置地桩、地锁等障碍物的，由公安机关依照法律、法规的相关规定处罚；
按引导语核对前两项的归属
-/
def check_3a606ca755fe_40 : Rule :=
  ⟨"单位和个人违反本条例第三十条规定的，视情形作出如下处罚", .member, "擅自在住宅小区业主共有区域内设置地桩、地锁等障碍物的，由房产管理主管部门责令限期改正，并依照物业管理法律、法规的相关规定处罚", "擅自在道路上和其他公共区域以及未取得专属使用权的车位上设置地桩、地锁等障碍物的，由公安机关依照法律、法规的相关规定处罚"⟩
theorem rule_3a606ca755fe_40 (e : Evidence) (i : Position) :
    review check_3a606ca755fe_40 e i = .listed ↔
    e.applies check_3a606ca755fe_40 i (words check_3a606ca755fe_40 i) = .yes ∧
    e.fact check_3a606ca755fe_40 i (words check_3a606ca755fe_40 i) = .yes :=
  positive_iff check_3a606ca755fe_40 e i
example : tests check_3a606ca755fe_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文节选
第十二条（节选）　单位和个人应当遵守法律法规关于水体保护和污染防治的有关规定，并不得有下列污染河流水质行为：（一）向河流、沟渠等水体排放粪便和未经处理的污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物；（二）随意丢弃农药及其包装物、化肥包装物、农用薄膜等生产废弃物；
按引导语核对前两项的归属
-/
def check_81b68c1c9d14_12 : Rule :=
  ⟨"单位和个人应当遵守法律法规关于水体保护和污染防治的有关规定，并不得有下列污染河流水质行为", .member, "向河流、沟渠等水体排放粪便和未经处理的污水以及丢弃畜禽尸体，倾倒垃圾和其他废弃物", "随意丢弃农药及其包装物、化肥包装物、农用薄膜等生产废弃物"⟩
theorem rule_81b68c1c9d14_12 (e : Evidence) (i : Position) :
    review check_81b68c1c9d14_12 e i = .listed ↔
    e.applies check_81b68c1c9d14_12 i (words check_81b68c1c9d14_12 i) = .yes ∧
    e.fact check_81b68c1c9d14_12 i (words check_81b68c1c9d14_12 i) = .yes :=
  positive_iff check_81b68c1c9d14_12 e i
example : tests check_81b68c1c9d14_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第四十条（节选）　禁止实施下列危及城镇排水与污水处理设施安全的行为：（一）损毁、盗窃、填埋城镇排水与污水处理设施；（二）穿凿、堵塞城镇排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_fad214dbd945_40 : Rule :=
  ⟨"禁止实施下列危及城镇排水与污水处理设施安全的行为", .ban, "损毁、盗窃、填埋城镇排水与污水处理设施", "穿凿、堵塞城镇排水与污水处理设施"⟩
theorem rule_fad214dbd945_40 (e : Evidence) (i : Position) :
    review check_fad214dbd945_40 e i = .prohibited ↔
    e.applies check_fad214dbd945_40 i (words check_fad214dbd945_40 i) = .yes ∧
    e.fact check_fad214dbd945_40 i (words check_fad214dbd945_40 i) = .yes :=
  positive_iff check_fad214dbd945_40 e i
example : tests check_fad214dbd945_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十三条（节选）　公民应当遵守文明出行行为规范和道路交通安全管理规定，积极参与文明交通志愿服务活动，共同维护交通秩序与安全，自觉遵守下列规定：（一）按照交通信号灯、交通标志和交通警察的指挥通行；（二）驾驶机动车不随意变道加塞，不手持电话通话，不向车外抛撒物品，规范使用灯光、喇叭；
按引导语核对前两项义务
-/
def check_c340d8a07de7_13 : Rule :=
  ⟨"公民应当遵守文明出行行为规范和道路交通安全管理规定，积极参与文明交通志愿服务活动，共同维护交通秩序与安全，自觉遵守下列规定", .must, "按照交通信号灯、交通标志和交通警察的指挥通行", "驾驶机动车不随意变道加塞，不手持电话通话，不向车外抛撒物品，规范使用灯光、喇叭"⟩
theorem rule_c340d8a07de7_13 (e : Evidence) (i : Position) :
    review check_c340d8a07de7_13 e i = .fulfilled ↔
    e.applies check_c340d8a07de7_13 i (words check_c340d8a07de7_13 i) = .yes ∧
    e.fact check_c340d8a07de7_13 i (words check_c340d8a07de7_13 i) = .yes :=
  positive_iff check_c340d8a07de7_13 e i
example : tests check_c340d8a07de7_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文节选
第十五条（节选）　公民应当维护社区文明，自觉遵守下列规定：（一）遵守居民公约，配合居民委员会、物业服务企业依法依规开展工作；（二）邻里和睦相处、互敬互助，依法、友善处理矛盾纠纷；
按引导语核对前两项义务
-/
def check_c340d8a07de7_15 : Rule :=
  ⟨"公民应当维护社区文明，自觉遵守下列规定", .must, "遵守居民公约，配合居民委员会、物业服务企业依法依规开展工作", "邻里和睦相处、互敬互助，依法、友善处理矛盾纠纷"⟩
theorem rule_c340d8a07de7_15 (e : Evidence) (i : Position) :
    review check_c340d8a07de7_15 e i = .fulfilled ↔
    e.applies check_c340d8a07de7_15 i (words check_c340d8a07de7_15 i) = .yes ∧
    e.fact check_c340d8a07de7_15 i (words check_c340d8a07de7_15 i) = .yes :=
  positive_iff check_c340d8a07de7_15 e i
example : tests check_c340d8a07de7_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十二条（节选）　任何单位和个人不得在架空电力线路保护区内从事下列行为：（一）垂钓、炸鱼；（二）导致导线对地距离减少影响安全供电的填埋、铺垫、堆放物品等；
按引导语核对前两项的归属
-/
def check_c52397c7c526_12 : Rule :=
  ⟨"任何单位和个人不得在架空电力线路保护区内从事下列行为", .member, "垂钓、炸鱼", "导致导线对地距离减少影响安全供电的填埋、铺垫、堆放物品等"⟩
theorem rule_c52397c7c526_12 (e : Evidence) (i : Position) :
    review check_c52397c7c526_12 e i = .listed ↔
    e.applies check_c52397c7c526_12 i (words check_c52397c7c526_12 i) = .yes ∧
    e.fact check_c52397c7c526_12 i (words check_c52397c7c526_12 i) = .yes :=
  positive_iff check_c52397c7c526_12 e i
example : tests check_c52397c7c526_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
