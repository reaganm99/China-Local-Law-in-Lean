import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第四十一条（节选）　本条例所称停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、临时停车场和道路临时停车泊位，其含义如下：（一）公共停车场，是指在城市道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设工程配建的作为公共服务设施的公共停车场。（二）专用停车场，是指在城市道路外，为特定对象提供停车服务的场所，包括住宅小区、机关、企业和事业单位停车场等。
按引导语核对前两项的归属
-/
def check_f0c272dc9683_41 : Rule :=
  ⟨"本条例所称停车场，是指供机动车停放的场所，包括公共停车场、专用停车场、临时停车场和道路临时停车泊位，其含义如下", .member, "公共停车场，是指在城市道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设工程配建的作为公共服务设施的公共停车场", "专用停车场，是指在城市道路外，为特定对象提供停车服务的场所，包括住宅小区、机关、企业和事业单位停车场等"⟩
theorem rule_f0c272dc9683_41 (e : Evidence) (i : Position) :
    review check_f0c272dc9683_41 e i = .listed ↔
    e.applies check_f0c272dc9683_41 i (words check_f0c272dc9683_41 i) = .yes ∧
    e.fact check_f0c272dc9683_41 i (words check_f0c272dc9683_41 i) = .yes :=
  positive_iff check_f0c272dc9683_41 e i
example : tests check_f0c272dc9683_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三十五条（节选）　任何单位和个人不得有下列危及公共排水设施安全的行为：（一）擅自占压、损毁、拆卸、穿凿、挖掘、堵塞、填埋、盗窃、移动和接入排水设施；（二）向排水管道进出口、检查井、雨水口和排水明沟内倾倒垃圾、粪便、渣土、杂物、油脂、施工泥浆等易堵塞物；
按引导语核对前两项禁止事项
-/
def check_90f6773ccffc_35 : Rule :=
  ⟨"任何单位和个人不得有下列危及公共排水设施安全的行为", .ban, "擅自占压、损毁、拆卸、穿凿、挖掘、堵塞、填埋、盗窃、移动和接入排水设施", "向排水管道进出口、检查井、雨水口和排水明沟内倾倒垃圾、粪便、渣土、杂物、油脂、施工泥浆等易堵塞物"⟩
theorem rule_90f6773ccffc_35 (e : Evidence) (i : Position) :
    review check_90f6773ccffc_35 e i = .prohibited ↔
    e.applies check_90f6773ccffc_35 i (words check_90f6773ccffc_35 i) = .yes ∧
    e.fact check_90f6773ccffc_35 i (words check_90f6773ccffc_35 i) = .yes :=
  positive_iff check_90f6773ccffc_35 e i
example : tests check_90f6773ccffc_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十一条（节选）　在维护公共场所秩序方面，重点治理下列不文明行为：（一）从建筑物中抛掷物品；（二）在公共建筑物、公共设施设备上乱写乱画、乱贴小广告；
按引导语核对前两项的归属
-/
def check_26b1e29f03cf_21 : Rule :=
  ⟨"在维护公共场所秩序方面，重点治理下列不文明行为", .member, "从建筑物中抛掷物品", "在公共建筑物、公共设施设备上乱写乱画、乱贴小广告"⟩
theorem rule_26b1e29f03cf_21 (e : Evidence) (i : Position) :
    review check_26b1e29f03cf_21 e i = .listed ↔
    e.applies check_26b1e29f03cf_21 i (words check_26b1e29f03cf_21 i) = .yes ∧
    e.fact check_26b1e29f03cf_21 i (words check_26b1e29f03cf_21 i) = .yes :=
  positive_iff check_26b1e29f03cf_21 e i
example : tests check_26b1e29f03cf_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十二条（节选）　在促进公共卫生方面，重点治理下列不文明行为：（一）随地吐痰、便溺；（二）乱丢烟头、纸屑、塑料袋等废弃物；
按引导语核对前两项的归属
-/
def check_26b1e29f03cf_22 : Rule :=
  ⟨"在促进公共卫生方面，重点治理下列不文明行为", .member, "随地吐痰、便溺", "乱丢烟头、纸屑、塑料袋等废弃物"⟩
theorem rule_26b1e29f03cf_22 (e : Evidence) (i : Position) :
    review check_26b1e29f03cf_22 e i = .listed ↔
    e.applies check_26b1e29f03cf_22 i (words check_26b1e29f03cf_22 i) = .yes ∧
    e.fact check_26b1e29f03cf_22 i (words check_26b1e29f03cf_22 i) = .yes :=
  positive_iff check_26b1e29f03cf_22 e i
example : tests check_26b1e29f03cf_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十三条（节选）　在交通出行方面，重点治理下列不文明行为：（一）驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人，违法占用应急车道；（二）驾驶非机动车不按照交通信号通行，不在非机动车道行驶，逆行，乱穿马路，不按照规定停放；
按引导语核对前两项的归属
-/
def check_26b1e29f03cf_23 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为", .member, "驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人，违法占用应急车道", "驾驶非机动车不按照交通信号通行，不在非机动车道行驶，逆行，乱穿马路，不按照规定停放"⟩
theorem rule_26b1e29f03cf_23 (e : Evidence) (i : Position) :
    review check_26b1e29f03cf_23 e i = .listed ↔
    e.applies check_26b1e29f03cf_23 i (words check_26b1e29f03cf_23 i) = .yes ∧
    e.fact check_26b1e29f03cf_23 i (words check_26b1e29f03cf_23 i) = .yes :=
  positive_iff check_26b1e29f03cf_23 e i
example : tests check_26b1e29f03cf_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第二十四条（节选）　在社区生活方面，重点治理下列不文明行为：（一）在楼道等公共区域堆放杂物；（二）携犬出户不牵引，不清理犬便；
按引导语核对前两项的归属
-/
def check_26b1e29f03cf_24 : Rule :=
  ⟨"在社区生活方面，重点治理下列不文明行为", .member, "在楼道等公共区域堆放杂物", "携犬出户不牵引，不清理犬便"⟩
theorem rule_26b1e29f03cf_24 (e : Evidence) (i : Position) :
    review check_26b1e29f03cf_24 e i = .listed ↔
    e.applies check_26b1e29f03cf_24 i (words check_26b1e29f03cf_24 i) = .yes ∧
    e.fact check_26b1e29f03cf_24 i (words check_26b1e29f03cf_24 i) = .yes :=
  positive_iff check_26b1e29f03cf_24 e i
example : tests check_26b1e29f03cf_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
