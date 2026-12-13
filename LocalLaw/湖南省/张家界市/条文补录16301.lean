import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十条（节选）　公民应当遵守的公共交通文明行为规范：（一）驾驶机动车按照规定车道行驶，不违规鸣笛和使用灯光，通过路口和积水路段减速行驶，经过人行横道礼让行人；（二）机动车、非机动车、行人应当避让执行紧急任务的警车、救护车、消防车、工程抢险车等特种车辆;
按引导语核对前两项的归属
-/
def check_6ec67b33b8f9_10 : Rule :=
  ⟨"公民应当遵守的公共交通文明行为规范", .member, "驾驶机动车按照规定车道行驶，不违规鸣笛和使用灯光，通过路口和积水路段减速行驶，经过人行横道礼让行人", "机动车、非机动车、行人应当避让执行紧急任务的警车、救护车、消防车、工程抢险车等特种车辆"⟩
theorem rule_6ec67b33b8f9_10 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_10 e i = .listed ↔
    e.applies check_6ec67b33b8f9_10 i (words check_6ec67b33b8f9_10 i) = .yes ∧
    e.fact check_6ec67b33b8f9_10 i (words check_6ec67b33b8f9_10 i) = .yes :=
  positive_iff check_6ec67b33b8f9_10 e i
example : tests check_6ec67b33b8f9_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十三条（节选）　公民应当遵守的家庭文明行为规范：（一）夫妻之间互相忠实、互相尊重、勤俭持家。家庭成员之间互相关爱、和睦相处，培育、传承和弘扬良好家风；（二）成年子女应当履行对父母经济上供养、生活上照料和精神上慰藉的义务，不得忽视、冷落父母；
按引导语核对前两项的归属
-/
def check_6ec67b33b8f9_13 : Rule :=
  ⟨"公民应当遵守的家庭文明行为规范", .member, "夫妻之间互相忠实、互相尊重、勤俭持家。家庭成员之间互相关爱、和睦相处，培育、传承和弘扬良好家风", "成年子女应当履行对父母经济上供养、生活上照料和精神上慰藉的义务，不得忽视、冷落父母"⟩
theorem rule_6ec67b33b8f9_13 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_13 e i = .listed ↔
    e.applies check_6ec67b33b8f9_13 i (words check_6ec67b33b8f9_13 i) = .yes ∧
    e.fact check_6ec67b33b8f9_13 i (words check_6ec67b33b8f9_13 i) = .yes :=
  positive_iff check_6ec67b33b8f9_13 e i
example : tests check_6ec67b33b8f9_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十一条（节选）　重点治理的影响公共环境的不文明行为：（一）在建筑物、构筑物的外墙、楼道、电梯以及道路、树木、户外设施上乱涂写、乱刻画、乱张贴；（二）在公园、城区河堤、道路及其两侧等公共场所和居民小区焚烧冥纸、逝者遗物和其他丧葬祭奠物品；
按引导语核对前两项的归属
-/
def check_6ec67b33b8f9_21 : Rule :=
  ⟨"重点治理的影响公共环境的不文明行为", .member, "在建筑物、构筑物的外墙、楼道、电梯以及道路、树木、户外设施上乱涂写、乱刻画、乱张贴", "在公园、城区河堤、道路及其两侧等公共场所和居民小区焚烧冥纸、逝者遗物和其他丧葬祭奠物品"⟩
theorem rule_6ec67b33b8f9_21 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_21 e i = .listed ↔
    e.applies check_6ec67b33b8f9_21 i (words check_6ec67b33b8f9_21 i) = .yes ∧
    e.fact check_6ec67b33b8f9_21 i (words check_6ec67b33b8f9_21 i) = .yes :=
  positive_iff check_6ec67b33b8f9_21 e i
example : tests check_6ec67b33b8f9_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十二条（节选）　重点治理的影响公共交通的不文明行为：（一）驾驶超过噪声分贝的机动车在道路通行；（二）驾驶摩托车不在最右侧车道行驶，随意变更车道，穿插或者超越行驶；
按引导语核对前两项的归属
-/
def check_6ec67b33b8f9_22 : Rule :=
  ⟨"重点治理的影响公共交通的不文明行为", .member, "驾驶超过噪声分贝的机动车在道路通行", "驾驶摩托车不在最右侧车道行驶，随意变更车道，穿插或者超越行驶"⟩
theorem rule_6ec67b33b8f9_22 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_22 e i = .listed ↔
    e.applies check_6ec67b33b8f9_22 i (words check_6ec67b33b8f9_22 i) = .yes ∧
    e.fact check_6ec67b33b8f9_22 i (words check_6ec67b33b8f9_22 i) = .yes :=
  positive_iff check_6ec67b33b8f9_22 e i
example : tests check_6ec67b33b8f9_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第二十七条（节选）　旅行社应当遵守的文明行为规范:（一）诚信经营，接待旅游者应签订旅游合同，不缩减或降低服务标准，不零负团费揽客，不虚假宣传；（二）经营场所整洁卫生，标识明确规范，员工着装整洁大方，服务周到热情，不超范围经营；
按引导语核对前两项的归属
-/
def check_6ec67b33b8f9_27 : Rule :=
  ⟨"旅行社应当遵守的文明行为规范", .member, "诚信经营，接待旅游者应签订旅游合同，不缩减或降低服务标准，不零负团费揽客，不虚假宣传", "经营场所整洁卫生，标识明确规范，员工着装整洁大方，服务周到热情，不超范围经营"⟩
theorem rule_6ec67b33b8f9_27 (e : Evidence) (i : Position) :
    review check_6ec67b33b8f9_27 e i = .listed ↔
    e.applies check_6ec67b33b8f9_27 i (words check_6ec67b33b8f9_27 i) = .yes ∧
    e.fact check_6ec67b33b8f9_27 i (words check_6ec67b33b8f9_27 i) = .yes :=
  positive_iff check_6ec67b33b8f9_27 e i
example : tests check_6ec67b33b8f9_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第十条（节选）　景区应通过各类标识、宣传手册以及网站、手机导览APP等形式，向游客提供以下无障碍信息服务：（一）无障碍设施、设备的布局与功能信息；（二）无障碍路线图介绍；
按引导语核对前两项的归属
-/
def check_50eba88030dc_10 : Rule :=
  ⟨"景区应通过各类标识、宣传手册以及网站、手机导览APP等形式，向游客提供以下无障碍信息服务", .member, "无障碍设施、设备的布局与功能信息", "无障碍路线图介绍"⟩
theorem rule_50eba88030dc_10 (e : Evidence) (i : Position) :
    review check_50eba88030dc_10 e i = .listed ↔
    e.applies check_50eba88030dc_10 i (words check_50eba88030dc_10 i) = .yes ∧
    e.fact check_50eba88030dc_10 i (words check_50eba88030dc_10 i) = .yes :=
  positive_iff check_50eba88030dc_10 e i
example : tests check_50eba88030dc_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第八条（节选）　溶洞天坑保护范围内，禁止下列行为：（一）倾倒、堆放、丢弃或者遗撒工业固废、建筑垃圾、生活垃圾、危险废物和农业废弃物等各类固体废物；（二）非法设置排污口，或者利用溶洞天坑、岩溶裂隙、落水洞等地下水通道排放畜禽养殖废水、工业废水、生活污水及其他液体污染物；
按引导语核对前两项禁止事项
-/
def check_a98499dcb083_8 : Rule :=
  ⟨"溶洞天坑保护范围内，禁止下列行为", .ban, "倾倒、堆放、丢弃或者遗撒工业固废、建筑垃圾、生活垃圾、危险废物和农业废弃物等各类固体废物", "非法设置排污口，或者利用溶洞天坑、岩溶裂隙、落水洞等地下水通道排放畜禽养殖废水、工业废水、生活污水及其他液体污染物"⟩
theorem rule_a98499dcb083_8 (e : Evidence) (i : Position) :
    review check_a98499dcb083_8 e i = .prohibited ↔
    e.applies check_a98499dcb083_8 i (words check_a98499dcb083_8 i) = .yes ∧
    e.fact check_a98499dcb083_8 i (words check_a98499dcb083_8 i) = .yes :=
  positive_iff check_a98499dcb083_8 e i
example : tests check_a98499dcb083_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
