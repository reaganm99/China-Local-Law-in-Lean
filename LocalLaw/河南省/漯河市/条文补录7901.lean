import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十九条（节选）　建设单位或者个人申请建设工程竣工规划核实的，应当提交下列资料：（一）建设工程规划核实申请；（二）放、验线资料等规划批后管理手续；（三）现状竣工图及成果报告书；（四）建设工程规划许可证及附件、附图；（五）因建设项目的特殊性需要提交的其他材料。
逐项履行和适用性核对
-/
def check_a828623c4362_49 : Rule :=
  ⟨"建设单位或者个人申请建设工程竣工规划核实的，应当提交下列资料：", .joint, "建设工程规划核实申请", "放、验线资料等规划批后管理手续", ["现状竣工图及成果报告书",
   "建设工程规划许可证及附件、附图",
   "因建设项目的特殊性需要提交的其他材料"]⟩
theorem rule_a828623c4362_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a828623c4362_49 s xs = hit check_a828623c4362_49.mode ↔
      s = .yes ∧ xs.length = count check_a828623c4362_49 ∧ witness check_a828623c4362_49.mode ∈ xs :=
  hit_iff check_a828623c4362_49 s xs
example : tests check_a828623c4362_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第十条（节选）　公民应当维护公共秩序，遵守下列规定：（一）言行举止文明，着装整洁得体，不得在公共场所大声喧哗；（二）不得在禁止吸烟场所吸烟；（三）等候服务时依次排队；（四）在影剧院、图书馆、博物馆、比赛场馆等公共场所服从现场管理；（五）进行健身娱乐等活动应当符合环境噪声管理规定，不得干扰他人正常工作和生活。
逐项履行和适用性核对
-/
def check_85561b286fe0_10 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列规定：", .joint, "言行举止文明，着装整洁得体，不得在公共场所大声喧哗", "不得在禁止吸烟场所吸烟", ["等候服务时依次排队",
   "在影剧院、图书馆、博物馆、比赛场馆等公共场所服从现场管理",
   "进行健身娱乐等活动应当符合环境噪声管理规定，不得干扰他人正常工作和生活"]⟩
theorem rule_85561b286fe0_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_85561b286fe0_10 s xs = hit check_85561b286fe0_10.mode ↔
      s = .yes ∧ xs.length = count check_85561b286fe0_10 ∧ witness check_85561b286fe0_10.mode ∈ xs :=
  hit_iff check_85561b286fe0_10 s xs
example : tests check_85561b286fe0_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第十三条（节选）　公民应当文明出行，遵守下列规定：（一）乘坐公共交通工具先下后上，在车内保持安静，主动为老弱病残孕等有需要的人让座，不得抢座、霸座和强迫他人让座，不得吃有异味的食品；（二）禁止在公共交通工具上辱骂、拉扯、殴打驾驶人员或者以其他方式危害交通安全；（三）驾驶机动车应当礼让行人，积水路段低速行驶，拥堵路段依次通行，不得强行超车、突然变道、急转急停；（四）骑行机（电）动三轮车不得在禁止、限行区域和时段通行；（五）骑行非机动车不得进入机动车道、逆向行驶和追逐嬉戏；（六）不得乱停乱放机动车、非机动车；（七）行人不得乱穿马路和跨越道路隔离设施，不得在行车道内兜售、发放物品和乞讨。
逐项履行和适用性核对
-/
def check_85561b286fe0_13 : Rule :=
  ⟨"公民应当文明出行，遵守下列规定：", .joint, "乘坐公共交通工具先下后上，在车内保持安静，主动为老弱病残孕等有需要的人让座，不得抢座、霸座和强迫他人让座，不得吃有异味的食品", "禁止在公共交通工具上辱骂、拉扯、殴打驾驶人员或者以其他方式危害交通安全", ["驾驶机动车应当礼让行人，积水路段低速行驶，拥堵路段依次通行，不得强行超车、突然变道、急转急停",
   "骑行机（电）动三轮车不得在禁止、限行区域和时段通行",
   "骑行非机动车不得进入机动车道、逆向行驶和追逐嬉戏",
   "不得乱停乱放机动车、非机动车",
   "行人不得乱穿马路和跨越道路隔离设施，不得在行车道内兜售、发放物品和乞讨"]⟩
theorem rule_85561b286fe0_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_85561b286fe0_13 s xs = hit check_85561b286fe0_13.mode ↔
      s = .yes ∧ xs.length = count check_85561b286fe0_13 ∧ witness check_85561b286fe0_13.mode ∈ xs :=
  hit_iff check_85561b286fe0_13 s xs
example : tests check_85561b286fe0_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第十四条（节选）　公民应当文明旅游，遵守下列规定：（一）服从景区景点管理；（二）爱护文物古迹、风景名胜、服务设施，不得涂写刻画、攀爬触摸和违反规定拍照摄像；（三）尊重当地传统文化、民族风俗和宗教信仰。
逐项履行和适用性核对
-/
def check_85561b286fe0_14 : Rule :=
  ⟨"公民应当文明旅游，遵守下列规定：", .joint, "服从景区景点管理", "爱护文物古迹、风景名胜、服务设施，不得涂写刻画、攀爬触摸和违反规定拍照摄像", ["尊重当地传统文化、民族风俗和宗教信仰"]⟩
theorem rule_85561b286fe0_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_85561b286fe0_14 s xs = hit check_85561b286fe0_14.mode ↔
      s = .yes ∧ xs.length = count check_85561b286fe0_14 ∧ witness check_85561b286fe0_14.mode ∈ xs :=
  hit_iff check_85561b286fe0_14 s xs
example : tests check_85561b286fe0_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第十七条（节选）　公民应当参与文明社区（乡村）建设，遵守下列规定：（一）不得私搭乱建；（二）不得在公共绿地内种植蔬菜和农作物；（三）不得随意堆放物品占用公共部位；（四）不得在禁养区内饲养畜禽；（五）从事房屋室内装修，使用家用电器、乐器或者进行其他家庭场所活动，不得影响他人正常生活；（六）不得参与封建迷信活动和邪教组织；（七）不得组织和参与赌博；（八）不得在公路上打场晒粮和堆放物品。
逐项履行和适用性核对
-/
def check_85561b286fe0_17 : Rule :=
  ⟨"公民应当参与文明社区（乡村）建设，遵守下列规定：", .joint, "不得私搭乱建", "不得在公共绿地内种植蔬菜和农作物", ["不得随意堆放物品占用公共部位",
   "不得在禁养区内饲养畜禽",
   "从事房屋室内装修，使用家用电器、乐器或者进行其他家庭场所活动，不得影响他人正常生活",
   "不得参与封建迷信活动和邪教组织",
   "不得组织和参与赌博",
   "不得在公路上打场晒粮和堆放物品"]⟩
theorem rule_85561b286fe0_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_85561b286fe0_17 s xs = hit check_85561b286fe0_17.mode ↔
      s = .yes ∧ xs.length = count check_85561b286fe0_17 ∧ witness check_85561b286fe0_17.mode ∈ xs :=
  hit_iff check_85561b286fe0_17 s xs
example : tests check_85561b286fe0_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十一条（节选）　有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议:（一）业主委员会三分之二以上成员或者百分之二十以上业主提议召开的；（二）需要提前解除物业服务合同或者重新选聘物业服务人的；（三）业主大会议事规则规定的其他情形。
择一事由和适用性核对
-/
def check_4a578a5cf8b0_11 : Rule :=
  ⟨"有下列情形之一的，业主委员会应当及时组织召开业主大会临时会议:", .trigger, "业主委员会三分之二以上成员或者百分之二十以上业主提议召开的", "需要提前解除物业服务合同或者重新选聘物业服务人的", ["业主大会议事规则规定的其他情形"]⟩
theorem rule_4a578a5cf8b0_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4a578a5cf8b0_11 s xs = hit check_4a578a5cf8b0_11.mode ↔
      s = .yes ∧ xs.length = count check_4a578a5cf8b0_11 ∧ witness check_4a578a5cf8b0_11.mode ∈ xs :=
  hit_iff check_4a578a5cf8b0_11 s xs
example : tests check_4a578a5cf8b0_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
