import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第二十三条（节选）　有下列情形之一的单位，可以临时对外消纳建筑垃圾，但是应当在三日前报所在地的区城市管理主管部门备案：（一）再生利用建筑垃圾的；（二）因建设项目或者低洼地区改造需要回填的；（三）需要堆坡造景的。
择一事由和适用性核对
-/
def check_d6e0ab594e11_23 : Rule :=
  ⟨"有下列情形之一的单位，可以临时对外消纳建筑垃圾，但是应当在三日前报所在地的区城市管理主管部门备案：", .trigger, "再生利用建筑垃圾的", "因建设项目或者低洼地区改造需要回填的", ["需要堆坡造景的"]⟩
theorem rule_d6e0ab594e11_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d6e0ab594e11_23 s xs = hit check_d6e0ab594e11_23.mode ↔
      s = .yes ∧ xs.length = count check_d6e0ab594e11_23 ∧ witness check_d6e0ab594e11_23.mode ∈ xs :=
  hit_iff check_d6e0ab594e11_23 s xs
example : tests check_d6e0ab594e11_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第十三条（节选）　公民应当维护公共秩序,禁止实施下列行为:（一）在民用机场净空保护区域内放飞无人机、燃放孔明灯；（二）经营活动妨碍公共秩序和公共交通，出店、占道经营，使用高音喇叭或者其他发出高噪音的方法招揽顾客；（三）在饮用水水源一级保护区从事游泳、垂钓或者其他可能污染饮用水水体的活动以及破坏饮用水水源保护区边界地理界标和警示标志；（四）在观看文艺演出、体育比赛,参加游园、集会等活动时不服从现场管理；（五）其他危害公共秩序的行为。
逐项禁止与行为发生核对
-/
def check_ba6bf778f9ca_13 : Rule :=
  ⟨"公民应当维护公共秩序,禁止实施下列行为:", .ban, "在民用机场净空保护区域内放飞无人机、燃放孔明灯", "经营活动妨碍公共秩序和公共交通，出店、占道经营，使用高音喇叭或者其他发出高噪音的方法招揽顾客", ["在饮用水水源一级保护区从事游泳、垂钓或者其他可能污染饮用水水体的活动以及破坏饮用水水源保护区边界地理界标和警示标志",
   "在观看文艺演出、体育比赛,参加游园、集会等活动时不服从现场管理",
   "其他危害公共秩序的行为"]⟩
theorem rule_ba6bf778f9ca_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ba6bf778f9ca_13 s xs = hit check_ba6bf778f9ca_13.mode ↔
      s = .yes ∧ xs.length = count check_ba6bf778f9ca_13 ∧ witness check_ba6bf778f9ca_13.mode ∈ xs :=
  hit_iff check_ba6bf778f9ca_13 s xs
example : tests check_ba6bf778f9ca_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《南昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce864f71c3fa2
原文节选
第十一条（节选）　任何单位和个人不得实施下列影响交通安全的行为：（一）拼装电动自行车；（二）改装或者更换电动自行车的电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准；（三）拆除、改装或者更换电动自行车的限速装置，导致电动自行车最高时速超过强制性国家标准；（四）改变电动自行车铭牌、电动机编码、整车编码等；（五）加装车篷、雨棚、车厢等装置；（六）在电动自行车上安装高分贝喇叭、音响或者高强度照明灯等。
逐项禁止与行为发生核对
-/
def check_fc47150c1b83_11 : Rule :=
  ⟨"任何单位和个人不得实施下列影响交通安全的行为：", .ban, "拼装电动自行车", "改装或者更换电动自行车的电动机、蓄电池等动力装置，导致电动自行车不符合强制性国家标准", ["拆除、改装或者更换电动自行车的限速装置，导致电动自行车最高时速超过强制性国家标准",
   "改变电动自行车铭牌、电动机编码、整车编码等",
   "加装车篷、雨棚、车厢等装置",
   "在电动自行车上安装高分贝喇叭、音响或者高强度照明灯等"]⟩
theorem rule_fc47150c1b83_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fc47150c1b83_11 s xs = hit check_fc47150c1b83_11.mode ↔
      s = .yes ∧ xs.length = count check_fc47150c1b83_11 ∧ witness check_fc47150c1b83_11.mode ∈ xs :=
  hit_iff check_fc47150c1b83_11 s xs
example : tests check_fc47150c1b83_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
