import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十九条（节选）　用人单位制定的劳动和社会保障制度违反劳动和社会保障法律、法规规定的，责令限期改正；逾期不改的，给予警告。
后续条件和初始情形分开核对
-/
def check_3721f41a2614_19 : Rule :=
  ⟨"用人单位制定的劳动和社会保障制度违反劳动和社会保障法律、法规规定的", "责令限期改正", "逾期不改的", "给予警告", .later⟩
theorem rule_3721f41a2614_19 (e : Evidence) :
    ((review check_3721f41a2614_19 e).1 = .refer check_3721f41a2614_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3721f41a2614_19.first = .yes) ∧
    ((review check_3721f41a2614_19 e).2 = .refer check_3721f41a2614_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3721f41a2614_19.second = .yes ∧ additional check_3721f41a2614_19 e = .yes) :=
  review_iff check_3721f41a2614_19 e
set_option maxRecDepth 4096 in
example : tests check_3721f41a2614_19 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第八条（节选）　未列入省口岸发展规划的，原则上不予列入省口岸开放年度审理计划；未列入省口岸开放年度审理计划的，原则上不予受理当年口岸开放申请。
两处明示条件及对应事项核对
-/
def check_0d599cdc0152_8 : Rule :=
  ⟨"未列入省口岸发展规划的", "原则上不予列入省口岸开放年度审理计划", "未列入省口岸开放年度审理计划的", "原则上不予受理当年口岸开放申请", .independent⟩
theorem rule_0d599cdc0152_8 (e : Evidence) :
    ((review check_0d599cdc0152_8 e).1 = .refer check_0d599cdc0152_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0d599cdc0152_8.first = .yes) ∧
    ((review check_0d599cdc0152_8 e).2 = .refer check_0d599cdc0152_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0d599cdc0152_8.second = .yes ∧ additional check_0d599cdc0152_8 e = .yes) :=
  review_iff check_0d599cdc0152_8 e
set_option maxRecDepth 4096 in
example : tests check_0d599cdc0152_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第十六条（节选）　在国家认定的贫困县和省认定的贫困乡从事教育教学工作满十年、在其他地区从事教育教学工作满二十年的教师的子女，报考本省师范院校的，给予照顾录取；报考本省其他院校的，在同等条件下优先录取。
两处明示条件及对应事项核对
-/
def check_de55a09ceed6_16 : Rule :=
  ⟨"在国家认定的贫困县和省认定的贫困乡从事教育教学工作满十年、在其他地区从事教育教学工作满二十年的教师的子女，报考本省师范院校的", "给予照顾录取", "报考本省其他院校的", "在同等条件下优先录取", .independent⟩
theorem rule_de55a09ceed6_16 (e : Evidence) :
    ((review check_de55a09ceed6_16 e).1 = .refer check_de55a09ceed6_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_de55a09ceed6_16.first = .yes) ∧
    ((review check_de55a09ceed6_16 e).2 = .refer check_de55a09ceed6_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_de55a09ceed6_16.second = .yes ∧ additional check_de55a09ceed6_16 e = .yes) :=
  review_iff check_de55a09ceed6_16 e
set_option maxRecDepth 4096 in
example : tests check_de55a09ceed6_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十五条（节选）　收回的选票等于或者少于发出的选票的，选举有效；多于发出的选票的，选举无效。
两处明示条件及对应事项核对
-/
def check_b17795a7fa49_25 : Rule :=
  ⟨"收回的选票等于或者少于发出的选票的", "选举有效", "多于发出的选票的", "选举无效", .independent⟩
theorem rule_b17795a7fa49_25 (e : Evidence) :
    ((review check_b17795a7fa49_25 e).1 = .refer check_b17795a7fa49_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b17795a7fa49_25.first = .yes) ∧
    ((review check_b17795a7fa49_25 e).2 = .refer check_b17795a7fa49_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b17795a7fa49_25.second = .yes ∧ additional check_b17795a7fa49_25 e = .yes) :=
  review_iff check_b17795a7fa49_25 e
set_option maxRecDepth 4096 in
example : tests check_b17795a7fa49_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二十八条（节选）　村民委员会主任暂缺的，由获得赞成票较多的副主任主持村民委员会工作；主任、副主任都暂缺的，由获得赞成票较多的委员主持村民委员会工作。
两处明示条件及对应事项核对
-/
def check_b17795a7fa49_28 : Rule :=
  ⟨"村民委员会主任暂缺的", "由获得赞成票较多的副主任主持村民委员会工作", "主任、副主任都暂缺的", "由获得赞成票较多的委员主持村民委员会工作", .independent⟩
theorem rule_b17795a7fa49_28 (e : Evidence) :
    ((review check_b17795a7fa49_28 e).1 = .refer check_b17795a7fa49_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b17795a7fa49_28.first = .yes) ∧
    ((review check_b17795a7fa49_28 e).2 = .refer check_b17795a7fa49_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b17795a7fa49_28.second = .yes ∧ additional check_b17795a7fa49_28 e = .yes) :=
  review_iff check_b17795a7fa49_28 e
set_option maxRecDepth 4096 in
example : tests check_b17795a7fa49_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十五条（节选）　未成年学生的不良行为构成违规违纪的，学校予以教育惩戒；对违规违纪情节严重，或者经多次教育惩戒仍不改正的，可以依照有关规定给予处分。
两处明示条件及对应事项核对
-/
def check_ad2cf94bfbcd_25 : Rule :=
  ⟨"未成年学生的不良行为构成违规违纪的", "学校予以教育惩戒", "对违规违纪情节严重，或者经多次教育惩戒仍不改正的", "可以依照有关规定给予处分", .independent⟩
theorem rule_ad2cf94bfbcd_25 (e : Evidence) :
    ((review check_ad2cf94bfbcd_25 e).1 = .refer check_ad2cf94bfbcd_25.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ad2cf94bfbcd_25.first = .yes) ∧
    ((review check_ad2cf94bfbcd_25 e).2 = .refer check_ad2cf94bfbcd_25.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_ad2cf94bfbcd_25.second = .yes ∧ additional check_ad2cf94bfbcd_25 e = .yes) :=
  review_iff check_ad2cf94bfbcd_25 e
set_option maxRecDepth 4096 in
example : tests check_ad2cf94bfbcd_25 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
