import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第二十一条（节选）　在历史城区保护区域内的建设控制地带内进行新建、改建、扩建活动的，应当符合保护规划要求，按照批准的规划许可要求施工，并遵守下列规定：（一）在高度、体量、立面、色彩等方面与重点保护范围内的传统格局和历史风貌相协调；（二）不得破坏历史环境和人文景观特征；（三）不得危及重点保护范围内的建筑安全。
逐项履行和适用性核对
-/
def check_58af7047817d_21 : Rule :=
  ⟨"在历史城区保护区域内的建设控制地带内进行新建、改建、扩建活动的，应当符合保护规划要求，按照批准的规划许可要求施工，并遵守下列规定：", .joint, "在高度、体量、立面、色彩等方面与重点保护范围内的传统格局和历史风貌相协调", "不得破坏历史环境和人文景观特征", ["不得危及重点保护范围内的建筑安全"]⟩
theorem rule_58af7047817d_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_58af7047817d_21 s xs = hit check_58af7047817d_21.mode ↔
      s = .yes ∧ xs.length = count check_58af7047817d_21 ∧ witness check_58af7047817d_21.mode ∈ xs :=
  hit_iff check_58af7047817d_21 s xs
example : tests check_58af7047817d_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第二十五条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_e7a6107746f6_25 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_e7a6107746f6_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e7a6107746f6_25 s xs = hit check_e7a6107746f6_25.mode ↔
      s = .yes ∧ xs.length = count check_e7a6107746f6_25 ∧ witness check_e7a6107746f6_25.mode ∈ xs :=
  hit_iff check_e7a6107746f6_25 s xs
example : tests check_e7a6107746f6_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十二条（节选）　驾驶机动车在城市道路上行驶应当遵守下列规定：（一）不得有观看视频或者以手持方式使用通讯工具等妨碍安全驾驶的行为；（二）不得在禁止通行的时间、路段、车道内行驶；（三）遇有执行紧急任务的特种车辆时，应当在确保安全的前提下按照规定让行；（四）通过没有交通信号的路口、人行横道时，应当减速慢行，让已经进入路口、人行横道的车辆和行人先行；（五）经过泥泞、积水道路时，应当减速慢行;（六）法律、法规规定的其他通行规定。
逐项履行和适用性核对
-/
def check_cec91aac5cfd_12 : Rule :=
  ⟨"驾驶机动车在城市道路上行驶应当遵守下列规定：", .joint, "不得有观看视频或者以手持方式使用通讯工具等妨碍安全驾驶的行为", "不得在禁止通行的时间、路段、车道内行驶", ["遇有执行紧急任务的特种车辆时，应当在确保安全的前提下按照规定让行",
   "通过没有交通信号的路口、人行横道时，应当减速慢行，让已经进入路口、人行横道的车辆和行人先行",
   "经过泥泞、积水道路时，应当减速慢行",
   "法律、法规规定的其他通行规定"]⟩
theorem rule_cec91aac5cfd_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_cec91aac5cfd_12 s xs = hit check_cec91aac5cfd_12.mode ↔
      s = .yes ∧ xs.length = count check_cec91aac5cfd_12 ∧ witness check_cec91aac5cfd_12.mode ∈ xs :=
  hit_iff check_cec91aac5cfd_12 s xs
example : tests check_cec91aac5cfd_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
