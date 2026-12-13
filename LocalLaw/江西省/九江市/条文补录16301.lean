import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第二十二条（节选）　驾驶非机动车在城市道路上行驶应当遵守下列规定：（一）按照规定安装号牌，并保持号牌清晰、完整。不得故意遮挡、污损号牌；（二）不得在非机动车上改装动力装置、改动非机动车限速装置等技术参数，不得在非机动车上搭篷、安装挂架、加装或者改装座位（儿童安全座椅除外）等影响行驶安全；
按引导语核对前两项的归属
-/
def check_b8255bb92e67_22 : Rule :=
  ⟨"驾驶非机动车在城市道路上行驶应当遵守下列规定", .member, "按照规定安装号牌，并保持号牌清晰、完整。不得故意遮挡、污损号牌", "不得在非机动车上改装动力装置、改动非机动车限速装置等技术参数，不得在非机动车上搭篷、安装挂架、加装或者改装座位（儿童安全座椅除外）等影响行驶安全"⟩
theorem rule_b8255bb92e67_22 (e : Evidence) (i : Position) :
    review check_b8255bb92e67_22 e i = .listed ↔
    e.applies check_b8255bb92e67_22 i (words check_b8255bb92e67_22 i) = .yes ∧
    e.fact check_b8255bb92e67_22 i (words check_b8255bb92e67_22 i) = .yes :=
  positive_iff check_b8255bb92e67_22 e i
example : tests check_b8255bb92e67_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第八条（节选）　支持和鼓励下列文明行为：（一）见义勇为；（二）拾金不昧；
按引导语核对前两项的归属
-/
def check_d3719e2a9378_8 : Rule :=
  ⟨"支持和鼓励下列文明行为", .member, "见义勇为", "拾金不昧"⟩
theorem rule_d3719e2a9378_8 (e : Evidence) (i : Position) :
    review check_d3719e2a9378_8 e i = .listed ↔
    e.applies check_d3719e2a9378_8 i (words check_d3719e2a9378_8 i) = .yes ∧
    e.fact check_d3719e2a9378_8 i (words check_d3719e2a9378_8 i) = .yes :=
  positive_iff check_d3719e2a9378_8 e i
example : tests check_d3719e2a9378_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十条（节选）　倡导维护公共环境卫生，遵守下列行为规范：（一）爱护公共环境，养成良好卫生习惯；（二）规范、合理使用环境卫生设施；
按引导语核对前两项的归属
-/
def check_d3719e2a9378_10 : Rule :=
  ⟨"倡导维护公共环境卫生，遵守下列行为规范", .member, "爱护公共环境，养成良好卫生习惯", "规范、合理使用环境卫生设施"⟩
theorem rule_d3719e2a9378_10 (e : Evidence) (i : Position) :
    review check_d3719e2a9378_10 e i = .listed ↔
    e.applies check_d3719e2a9378_10 i (words check_d3719e2a9378_10 i) = .yes ∧
    e.fact check_d3719e2a9378_10 i (words check_d3719e2a9378_10 i) = .yes :=
  positive_iff check_d3719e2a9378_10 e i
example : tests check_d3719e2a9378_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十一条（节选）　倡导文明交通出行，遵守下列行为规范：（一）文明驾驶，有序通行、礼让行人；（二）车辆低速通过积水路段，避免积水溅起妨碍他人；
按引导语核对前两项的归属
-/
def check_d3719e2a9378_11 : Rule :=
  ⟨"倡导文明交通出行，遵守下列行为规范", .member, "文明驾驶，有序通行、礼让行人", "车辆低速通过积水路段，避免积水溅起妨碍他人"⟩
theorem rule_d3719e2a9378_11 (e : Evidence) (i : Position) :
    review check_d3719e2a9378_11 e i = .listed ↔
    e.applies check_d3719e2a9378_11 i (words check_d3719e2a9378_11 i) = .yes ∧
    e.fact check_d3719e2a9378_11 i (words check_d3719e2a9378_11 i) = .yes :=
  positive_iff check_d3719e2a9378_11 e i
example : tests check_d3719e2a9378_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第十八条（节选）　禁止下列不文明行为：（一）随地吐痰、便溺，乱扔烟头、纸屑、果皮、包装盒（袋）等废弃物。（二）在城区街道、广场、公园等公共场所和居民区举行娱乐、健身、集会、商业促销等产生环境噪声、干扰他人正常生活的活动。
按引导语核对前两项禁止事项
-/
def check_d3719e2a9378_18 : Rule :=
  ⟨"禁止下列不文明行为", .ban, "随地吐痰、便溺，乱扔烟头、纸屑、果皮、包装盒（袋）等废弃物", "在城区街道、广场、公园等公共场所和居民区举行娱乐、健身、集会、商业促销等产生环境噪声、干扰他人正常生活的活动"⟩
theorem rule_d3719e2a9378_18 (e : Evidence) (i : Position) :
    review check_d3719e2a9378_18 e i = .prohibited ↔
    e.applies check_d3719e2a9378_18 i (words check_d3719e2a9378_18 i) = .yes ∧
    e.fact check_d3719e2a9378_18 i (words check_d3719e2a9378_18 i) = .yes :=
  positive_iff check_d3719e2a9378_18 e i
example : tests check_d3719e2a9378_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
