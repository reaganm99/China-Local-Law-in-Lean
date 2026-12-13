import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第十条（节选）　建成五十年以上，并有下列情形之一的建（构）筑物，可以确定为历史建筑：（一）建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色和科学研究价值的；（二）反映随州历史文化和民俗传统，具有时代特征和地域特色的；（三）作坊、商铺、厂房、仓库、码头、桥梁和水利工程设施等在本地经济社会发展史上具有一定代表性的；（四）与重大历史事件、革命运动或者著名人物有关的；（五）其他具有历史、科学、艺术、社会价值，或者纪念、教育意义的。
择一事由和适用性核对
-/
def check_9c8f83b0b965_10 : Rule :=
  ⟨"建成五十年以上，并有下列情形之一的建（构）筑物，可以确定为历史建筑：", .trigger, "建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色和科学研究价值的", "反映随州历史文化和民俗传统，具有时代特征和地域特色的", ["作坊、商铺、厂房、仓库、码头、桥梁和水利工程设施等在本地经济社会发展史上具有一定代表性的",
   "与重大历史事件、革命运动或者著名人物有关的",
   "其他具有历史、科学、艺术、社会价值，或者纪念、教育意义的"]⟩
theorem rule_9c8f83b0b965_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9c8f83b0b965_10 s xs = hit check_9c8f83b0b965_10.mode ↔
      s = .yes ∧ xs.length = count check_9c8f83b0b965_10 ∧ witness check_9c8f83b0b965_10.mode ∈ xs :=
  hit_iff check_9c8f83b0b965_10 s xs
example : tests check_9c8f83b0b965_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第十条（节选）　任何单位和个人不得实施下列拼装、加装、改装电动自行车的行为：（一）拼装电动自行车；（二）改装车体结构、电气线路、限速装置以及擅自更换蓄电池，导致电动自行车不符合强制性国家标准；（三）改变电动自行车铭牌、电动机编码、整车编码等；（四）加装车篷、雨棚、车厢等装置，妨碍通行安全；（五）加装或者改装高强度照明装置、反光装置等妨碍通行安全的设备；（六）其他改变车辆结构、尺寸或者主要技术参数等妨碍通行安全的行为。
逐项禁止与行为发生核对
-/
def check_fb02ac69ccf7_10 : Rule :=
  ⟨"任何单位和个人不得实施下列拼装、加装、改装电动自行车的行为：", .ban, "拼装电动自行车", "改装车体结构、电气线路、限速装置以及擅自更换蓄电池，导致电动自行车不符合强制性国家标准", ["改变电动自行车铭牌、电动机编码、整车编码等",
   "加装车篷、雨棚、车厢等装置，妨碍通行安全",
   "加装或者改装高强度照明装置、反光装置等妨碍通行安全的设备",
   "其他改变车辆结构、尺寸或者主要技术参数等妨碍通行安全的行为"]⟩
theorem rule_fb02ac69ccf7_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fb02ac69ccf7_10 s xs = hit check_fb02ac69ccf7_10.mode ↔
      s = .yes ∧ xs.length = count check_fb02ac69ccf7_10 ∧ witness check_fb02ac69ccf7_10.mode ∈ xs :=
  hit_iff check_fb02ac69ccf7_10 s xs
example : tests check_fb02ac69ccf7_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
