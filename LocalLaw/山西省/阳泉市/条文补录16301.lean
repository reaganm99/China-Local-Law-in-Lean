import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第二十一条（节选）　住宅共用设施设备的维修和更新、改造的情形包括:（一）电梯及主要部件需要维修或者更换的；（二）避雷设施不能满足安全要求的；
按引导语核对前两项的归属
-/
def check_28d1f0f418bf_21 : Rule :=
  ⟨"住宅共用设施设备的维修和更新、改造的情形包括", .member, "电梯及主要部件需要维修或者更换的", "避雷设施不能满足安全要求的"⟩
theorem rule_28d1f0f418bf_21 (e : Evidence) (i : Position) :
    review check_28d1f0f418bf_21 e i = .listed ↔
    e.applies check_28d1f0f418bf_21 i (words check_28d1f0f418bf_21 i) = .yes ∧
    e.fact check_28d1f0f418bf_21 i (words check_28d1f0f418bf_21 i) = .yes :=
  positive_iff check_28d1f0f418bf_21 e i
example : tests check_28d1f0f418bf_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第十条（节选）　市人民代表大会及其常务委员会可以对下列事项制定法规：（一）本行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面需要制定法规的事项；（二）法律另有规定的其他事项。
按引导语核对前两项的归属
-/
def check_88a1a68cbcbc_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对下列事项制定法规", .member, "本行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面需要制定法规的事项", "法律另有规定的其他事项"⟩
theorem rule_88a1a68cbcbc_10 (e : Evidence) (i : Position) :
    review check_88a1a68cbcbc_10 e i = .listed ↔
    e.applies check_88a1a68cbcbc_10 i (words check_88a1a68cbcbc_10 i) = .yes ∧
    e.fact check_88a1a68cbcbc_10 i (words check_88a1a68cbcbc_10 i) = .yes :=
  positive_iff check_88a1a68cbcbc_10 e i
example : tests check_88a1a68cbcbc_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第四十八条（节选）　违反本条例规定，擅自砍伐、移植或者修剪城市树木的，由城市绿化行政主管部门责令停止侵害，赔偿损失，并按照下列规定处理：（一）擅自砍伐或者移植致死城市树木的，每砍伐或者移植致死一株，责令补栽胸径八厘米以上的相同树种树木十株以上二十株以下，并视情节轻重，处以每株五百元以上一千元以下的罚款；（二）擅自移植城市树木的，在原地补栽胸径八厘米以上的相同树种树木；并视情节轻重，处以每株五百元以上一千元以下的罚款；
按引导语核对前两项的归属
-/
def check_6b9dbf899700_48 : Rule :=
  ⟨"违反本条例规定，擅自砍伐、移植或者修剪城市树木的，由城市绿化行政主管部门责令停止侵害，赔偿损失，并按照下列规定处理", .member, "擅自砍伐或者移植致死城市树木的，每砍伐或者移植致死一株，责令补栽胸径八厘米以上的相同树种树木十株以上二十株以下，并视情节轻重，处以每株五百元以上一千元以下的罚款", "擅自移植城市树木的，在原地补栽胸径八厘米以上的相同树种树木；并视情节轻重，处以每株五百元以上一千元以下的罚款"⟩
theorem rule_6b9dbf899700_48 (e : Evidence) (i : Position) :
    review check_6b9dbf899700_48 e i = .listed ↔
    e.applies check_6b9dbf899700_48 i (words check_6b9dbf899700_48 i) = .yes ∧
    e.fact check_6b9dbf899700_48 i (words check_6b9dbf899700_48 i) = .yes :=
  positive_iff check_6b9dbf899700_48 e i
example : tests check_6b9dbf899700_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第四十一条（节选）　市人民政府应当依据重污染天气的预警等级，及时启动重污染天气应急预案，根据需要可以采取下列应急措施，相关单位和个人应当配合：（一）责令有关企业停产、限产或者错峰生产；（二）限制部分机动车行驶；
按引导语核对前两项的归属
-/
def check_e7df511470a1_41 : Rule :=
  ⟨"市人民政府应当依据重污染天气的预警等级，及时启动重污染天气应急预案，根据需要可以采取下列应急措施，相关单位和个人应当配合", .member, "责令有关企业停产、限产或者错峰生产", "限制部分机动车行驶"⟩
theorem rule_e7df511470a1_41 (e : Evidence) (i : Position) :
    review check_e7df511470a1_41 e i = .listed ↔
    e.applies check_e7df511470a1_41 i (words check_e7df511470a1_41 i) = .yes ∧
    e.fact check_e7df511470a1_41 i (words check_e7df511470a1_41 i) = .yes :=
  positive_iff check_e7df511470a1_41 e i
example : tests check_e7df511470a1_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第三十五条（节选）　本办法中下列用语的含义：（一）示范运营，是指在本市行政区域的公路（包括高速公路）、城市道路（包括城市快速路）以及特定区域范围内用于社会机动车辆通行的各类道路的指定路段，对智能网联汽车开展载人、载货或者特种作业的商业试运营活动。（二）商业化运营，是指依法取得道路运输经营资质，利用智能网联汽车从事道路运输经营活动。
按引导语核对前两项的归属
-/
def check_682d85304e29_35 : Rule :=
  ⟨"本办法中下列用语的含义", .member, "示范运营，是指在本市行政区域的公路（包括高速公路）、城市道路（包括城市快速路）以及特定区域范围内用于社会机动车辆通行的各类道路的指定路段，对智能网联汽车开展载人、载货或者特种作业的商业试运营活动", "商业化运营，是指依法取得道路运输经营资质，利用智能网联汽车从事道路运输经营活动"⟩
theorem rule_682d85304e29_35 (e : Evidence) (i : Position) :
    review check_682d85304e29_35 e i = .listed ↔
    e.applies check_682d85304e29_35 i (words check_682d85304e29_35 i) = .yes ∧
    e.fact check_682d85304e29_35 i (words check_682d85304e29_35 i) = .yes :=
  positive_iff check_682d85304e29_35 e i
example : tests check_682d85304e29_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第七条（节选）　爱卫会的主要职责是:(一)组织实施有关爱国卫生工作的法律、法规、规章和方针、政策;(二)统一规划、部署和协调本行政区域内的爱国卫生工作;
按引导语核对前两项义务
-/
def check_3ae52e018cc5_7 : Rule :=
  ⟨"爱卫会的主要职责是", .must, "组织实施有关爱国卫生工作的法律、法规、规章和方针、政策", "统一规划、部署和协调本行政区域内的爱国卫生工作"⟩
theorem rule_3ae52e018cc5_7 (e : Evidence) (i : Position) :
    review check_3ae52e018cc5_7 e i = .fulfilled ↔
    e.applies check_3ae52e018cc5_7 i (words check_3ae52e018cc5_7 i) = .yes ∧
    e.fact check_3ae52e018cc5_7 i (words check_3ae52e018cc5_7 i) = .yes :=
  positive_iff check_3ae52e018cc5_7 e i
example : tests check_3ae52e018cc5_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
