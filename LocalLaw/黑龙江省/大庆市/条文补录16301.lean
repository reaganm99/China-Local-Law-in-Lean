import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第二十九条（节选）　在维护公共秩序方面，重点治理下列不文明行为：（一）扰乱公共场所秩序，大声喧哗；（二）不按照秩序排队；
按引导语核对前两项的归属
-/
def check_7db97db6278d_29 : Rule :=
  ⟨"在维护公共秩序方面，重点治理下列不文明行为", .member, "扰乱公共场所秩序，大声喧哗", "不按照秩序排队"⟩
theorem rule_7db97db6278d_29 (e : Evidence) (i : Position) :
    review check_7db97db6278d_29 e i = .listed ↔
    e.applies check_7db97db6278d_29 i (words check_7db97db6278d_29 i) = .yes ∧
    e.fact check_7db97db6278d_29 i (words check_7db97db6278d_29 i) = .yes :=
  positive_iff check_7db97db6278d_29 e i
example : tests check_7db97db6278d_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十一条（节选）　在交通出行方面，重点治理下列不文明行为：（一）驾驶机动车不按照规定使用灯光、喇叭，随意变更车道、超车，行经人行横道不礼让行人，非紧急情况时在应急车道行驶或者停车；（二）驾驶机动车时吸烟、以手持方式使用手机等电子设备影响安全驾驶；
按引导语核对前两项的归属
-/
def check_7db97db6278d_31 : Rule :=
  ⟨"在交通出行方面，重点治理下列不文明行为", .member, "驾驶机动车不按照规定使用灯光、喇叭，随意变更车道、超车，行经人行横道不礼让行人，非紧急情况时在应急车道行驶或者停车", "驾驶机动车时吸烟、以手持方式使用手机等电子设备影响安全驾驶"⟩
theorem rule_7db97db6278d_31 (e : Evidence) (i : Position) :
    review check_7db97db6278d_31 e i = .listed ↔
    e.applies check_7db97db6278d_31 i (words check_7db97db6278d_31 i) = .yes ∧
    e.fact check_7db97db6278d_31 i (words check_7db97db6278d_31 i) = .yes :=
  positive_iff check_7db97db6278d_31 e i
example : tests check_7db97db6278d_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十二条（节选）　在城乡社区生活方面，重点治理下列不文明行为：（一）违法违规搭建建筑物、构筑物或者其他设施，违规建造、改造房屋；（二）从建筑物中或者其他高空抛掷物品；
按引导语核对前两项的归属
-/
def check_7db97db6278d_32 : Rule :=
  ⟨"在城乡社区生活方面，重点治理下列不文明行为", .member, "违法违规搭建建筑物、构筑物或者其他设施，违规建造、改造房屋", "从建筑物中或者其他高空抛掷物品"⟩
theorem rule_7db97db6278d_32 (e : Evidence) (i : Position) :
    review check_7db97db6278d_32 e i = .listed ↔
    e.applies check_7db97db6278d_32 i (words check_7db97db6278d_32 i) = .yes ∧
    e.fact check_7db97db6278d_32 i (words check_7db97db6278d_32 i) = .yes :=
  positive_iff check_7db97db6278d_32 e i
example : tests check_7db97db6278d_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四十条（节选）　任何单位、组织和个人不得从事下列行为：（一）擅自在城市道路范围内、其他公共区域以及未取得专属使用权的停车泊位上设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物；（二）擅自在公共停车场、路内停车泊位从事经营性展示车辆，经营性清洗、维修车辆和摆摊设点；
按引导语核对前两项禁止事项
-/
def check_ca3aba27e2bb_40 : Rule :=
  ⟨"任何单位、组织和个人不得从事下列行为", .ban, "擅自在城市道路范围内、其他公共区域以及未取得专属使用权的停车泊位上设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物", "擅自在公共停车场、路内停车泊位从事经营性展示车辆，经营性清洗、维修车辆和摆摊设点"⟩
theorem rule_ca3aba27e2bb_40 (e : Evidence) (i : Position) :
    review check_ca3aba27e2bb_40 e i = .prohibited ↔
    e.applies check_ca3aba27e2bb_40 i (words check_ca3aba27e2bb_40 i) = .yes ∧
    e.fact check_ca3aba27e2bb_40 i (words check_ca3aba27e2bb_40 i) = .yes :=
  positive_iff check_ca3aba27e2bb_40 e i
example : tests check_ca3aba27e2bb_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第十五条（节选）　违反本条例第六条规定的，由交通运输主管部门按照下列规定处罚：（一）违反第一项、第二项、第三项规定的，责令停止经营，违法所得超过二万元的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处一万元以上十万元以下的罚款；（二）违反第四项规定的，责令改正，处五千元以上二万元以下的罚款；
按引导语核对前两项的归属
-/
def check_5c099da75f33_15 : Rule :=
  ⟨"违反本条例第六条规定的，由交通运输主管部门按照下列规定处罚", .member, "违反第一项、第二项、第三项规定的，责令停止经营，违法所得超过二万元的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处一万元以上十万元以下的罚款", "违反第四项规定的，责令改正，处五千元以上二万元以下的罚款"⟩
theorem rule_5c099da75f33_15 (e : Evidence) (i : Position) :
    review check_5c099da75f33_15 e i = .listed ↔
    e.applies check_5c099da75f33_15 i (words check_5c099da75f33_15 i) = .yes ∧
    e.fact check_5c099da75f33_15 i (words check_5c099da75f33_15 i) = .yes :=
  positive_iff check_5c099da75f33_15 e i
example : tests check_5c099da75f33_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四十四条（节选）　物业服务人应当依照法律、法规规定和物业服务合同的约定，提供质价相符的服务，并遵守下列规定：（一）提供的服务符合物业服务的规范和标准；（二）及时向业主告知安全合理使用物业设施设备的注意事项；
按引导语核对前两项的归属
-/
def check_cbae8a51b995_44 : Rule :=
  ⟨"物业服务人应当依照法律、法规规定和物业服务合同的约定，提供质价相符的服务，并遵守下列规定", .member, "提供的服务符合物业服务的规范和标准", "及时向业主告知安全合理使用物业设施设备的注意事项"⟩
theorem rule_cbae8a51b995_44 (e : Evidence) (i : Position) :
    review check_cbae8a51b995_44 e i = .listed ↔
    e.applies check_cbae8a51b995_44 i (words check_cbae8a51b995_44 i) = .yes ∧
    e.fact check_cbae8a51b995_44 i (words check_cbae8a51b995_44 i) = .yes :=
  positive_iff check_cbae8a51b995_44 e i
example : tests check_cbae8a51b995_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第十三条（节选）　露天市场内禁止下列行为：（一）经营或者提供依法应当取得但未取得相关证照的商品或者服务；（二）销售国家禁止生产经营的产品；
按引导语核对前两项禁止事项
-/
def check_c74c73cc40bd_13 : Rule :=
  ⟨"露天市场内禁止下列行为", .ban, "经营或者提供依法应当取得但未取得相关证照的商品或者服务", "销售国家禁止生产经营的产品"⟩
theorem rule_c74c73cc40bd_13 (e : Evidence) (i : Position) :
    review check_c74c73cc40bd_13 e i = .prohibited ↔
    e.applies check_c74c73cc40bd_13 i (words check_c74c73cc40bd_13 i) = .yes ∧
    e.fact check_c74c73cc40bd_13 i (words check_c74c73cc40bd_13 i) = .yes :=
  positive_iff check_c74c73cc40bd_13 e i
example : tests check_c74c73cc40bd_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
