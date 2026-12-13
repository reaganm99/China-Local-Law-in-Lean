import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第二十三条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_1f3ec6511c3a_23 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_1f3ec6511c3a_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1f3ec6511c3a_23 s xs = hit check_1f3ec6511c3a_23.mode ↔
      s = .yes ∧ xs.length = count check_1f3ec6511c3a_23 ∧ witness check_1f3ec6511c3a_23.mode ∈ xs :=
  hit_iff check_1f3ec6511c3a_23 s xs
example : tests check_1f3ec6511c3a_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十五条（节选）　建成于1949年以前的建筑物、构筑物，符合下列条件之一的，可以确定为古建筑：（一）建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色或者科学研究价值；（二）反映本市历史文化、宗教文化、民俗传统，具有时代特征、地方特色；（三）在本市产业发展史上具有代表性和典型性；（四）与重大历史事件、革命运动或者著名人物有关；（五）具有其他历史、文化、科学、艺术、社会价值或者纪念、教育意义。
择一事由和适用性核对
-/
def check_d8df5b731ae0_15 : Rule :=
  ⟨"建成于1949年以前的建筑物、构筑物，符合下列条件之一的，可以确定为古建筑：", .trigger, "建筑样式、结构、材料、施工工艺和工程技术具有建筑艺术特色或者科学研究价值", "反映本市历史文化、宗教文化、民俗传统，具有时代特征、地方特色", ["在本市产业发展史上具有代表性和典型性",
   "与重大历史事件、革命运动或者著名人物有关",
   "具有其他历史、文化、科学、艺术、社会价值或者纪念、教育意义"]⟩
theorem rule_d8df5b731ae0_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d8df5b731ae0_15 s xs = hit check_d8df5b731ae0_15.mode ↔
      s = .yes ∧ xs.length = count check_d8df5b731ae0_15 ∧ witness check_d8df5b731ae0_15.mode ∈ xs :=
  hit_iff check_d8df5b731ae0_15 s xs
example : tests check_d8df5b731ae0_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第二十八条（节选）　建筑垃圾的处置应当及时，并遵守下列规定：（一）向城市管理行政主管部门申请办理许可手续；（二）回填工程基坑、洼地等需要受纳建筑垃圾的，受纳单位应当向城市管理行政主管部门申报登记；（三）将建筑垃圾交由经城市市容环境卫生主管部门核准的运输单位承运；（四）运输单位使用符合规定的运输车辆，随车携带建筑垃圾处置核准证件，按照规定的运输路线、时间和限定的速度，采取全密闭或者其他防止遗撒措施运往指定的处置场所；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_9ddf1a8e5ec8_28 : Rule :=
  ⟨"建筑垃圾的处置应当及时，并遵守下列规定：", .joint, "向城市管理行政主管部门申请办理许可手续", "回填工程基坑、洼地等需要受纳建筑垃圾的，受纳单位应当向城市管理行政主管部门申报登记", ["将建筑垃圾交由经城市市容环境卫生主管部门核准的运输单位承运",
   "运输单位使用符合规定的运输车辆，随车携带建筑垃圾处置核准证件，按照规定的运输路线、时间和限定的速度，采取全密闭或者其他防止遗撒措施运往指定的处置场所",
   "法律、法规的其他规定"]⟩
theorem rule_9ddf1a8e5ec8_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9ddf1a8e5ec8_28 s xs = hit check_9ddf1a8e5ec8_28.mode ↔
      s = .yes ∧ xs.length = count check_9ddf1a8e5ec8_28 ∧ witness check_9ddf1a8e5ec8_28.mode ∈ xs :=
  hit_iff check_9ddf1a8e5ec8_28 s xs
example : tests check_9ddf1a8e5ec8_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十一条（节选）　经营单位应当严格履行垃圾清扫、收集、运输、处置义务，不得有下列情形：（一）运输过程中沿途丢弃、遗撒生活垃圾；（二）擅自停业、歇业；（三）其他影响市容市貌、环境卫生和污染防治的情形。
逐项禁止与行为发生核对
-/
def check_9ddf1a8e5ec8_31 : Rule :=
  ⟨"经营单位应当严格履行垃圾清扫、收集、运输、处置义务，不得有下列情形：", .ban, "运输过程中沿途丢弃、遗撒生活垃圾", "擅自停业、歇业", ["其他影响市容市貌、环境卫生和污染防治的情形"]⟩
theorem rule_9ddf1a8e5ec8_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9ddf1a8e5ec8_31 s xs = hit check_9ddf1a8e5ec8_31.mode ↔
      s = .yes ∧ xs.length = count check_9ddf1a8e5ec8_31 ∧ witness check_9ddf1a8e5ec8_31.mode ∈ xs :=
  hit_iff check_9ddf1a8e5ec8_31 s xs
example : tests check_9ddf1a8e5ec8_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
