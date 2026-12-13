import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三十五条（节选）　对假冒的专利标记，由专利行政管理部门予以收缴并销毁；
事项与原文指定办理方
-/
def check_7a93a91a588b_35 : Rule :=
  ⟨"对假冒的专利标记，", "由专利行政管理部门予以收缴并销毁", .assignment⟩
theorem rule_7a93a91a588b_35 (e : Evidence) :
    applyRule check_7a93a91a588b_35 e = result check_7a93a91a588b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a93a91a588b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a93a91a588b_35.response = .yes :=
  triggered_iff check_7a93a91a588b_35 e
example : tests check_7a93a91a588b_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第二十二条（节选）　疫点、疫区、受威胁区的撤销和疫区封锁的解除，按照国务院农业农村主管部门规定的标准和程序评估后，由原决定机关决定并宣布。
事项与原文指定办理方
-/
def check_1328765c49c7_22 : Rule :=
  ⟨"疫点、疫区、受威胁区的撤销和疫区封锁的解除，按照国务院农业农村主管部门规定的标准和程序评估后，", "由原决定机关决定并宣布", .assignment⟩
theorem rule_1328765c49c7_22 (e : Evidence) :
    applyRule check_1328765c49c7_22 e = result check_1328765c49c7_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1328765c49c7_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1328765c49c7_22.response = .yes :=
  triggered_iff check_1328765c49c7_22 e
example : tests check_1328765c49c7_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十六条（节选）　住院和门诊医疗费用的起付标准、最高支付限额和支付比例，由统筹地区人民政府在国家和省规定的范围内确定。
事项与原文指定办理方
-/
def check_270edf5e71bd_16 : Rule :=
  ⟨"住院和门诊医疗费用的起付标准、最高支付限额和支付比例，", "由统筹地区人民政府在国家和省规定的范围内确定", .assignment⟩
theorem rule_270edf5e71bd_16 (e : Evidence) :
    applyRule check_270edf5e71bd_16 e = result check_270edf5e71bd_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270edf5e71bd_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270edf5e71bd_16.response = .yes :=
  triggered_iff check_270edf5e71bd_16 e
example : tests check_270edf5e71bd_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十二条（节选）　城乡居民大病保险筹资标准，由统筹地区人民政府按照国家和省有关规定，根据当地大病医疗费用等情况确定。
事项与原文指定办理方
-/
def check_270edf5e71bd_22 : Rule :=
  ⟨"城乡居民大病保险筹资标准，", "由统筹地区人民政府按照国家和省有关规定，根据当地大病医疗费用等情况确定", .assignment⟩
theorem rule_270edf5e71bd_22 (e : Evidence) :
    applyRule check_270edf5e71bd_22 e = result check_270edf5e71bd_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270edf5e71bd_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270edf5e71bd_22.response = .yes :=
  triggered_iff check_270edf5e71bd_22 e
example : tests check_270edf5e71bd_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十三条（节选）　参保人员在一个结算年度内发生的住院、特殊病种门诊等医疗费用中，符合基本医疗保险基金支付范围的个人负担费用超过大病医疗保险起付标准的部分，由大病医疗保险资金和个人按照规定比例共同承担。
事项与原文指定办理方
-/
def check_270edf5e71bd_23 : Rule :=
  ⟨"参保人员在一个结算年度内发生的住院、特殊病种门诊等医疗费用中，符合基本医疗保险基金支付范围的个人负担费用超过大病医疗保险起付标准的部分，", "由大病医疗保险资金和个人按照规定比例共同承担", .assignment⟩
theorem rule_270edf5e71bd_23 (e : Evidence) :
    applyRule check_270edf5e71bd_23 e = result check_270edf5e71bd_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270edf5e71bd_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270edf5e71bd_23.response = .yes :=
  triggered_iff check_270edf5e71bd_23 e
example : tests check_270edf5e71bd_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第二十六条（节选）　医疗救助标准由设区的市人民政府按照国家和省有关规定，根据经济社会发展水平、医疗救助基金筹集情况和医疗救助对象类别等确定。
事项与原文指定办理方
-/
def check_270edf5e71bd_26 : Rule :=
  ⟨"医疗救助标准", "由设区的市人民政府按照国家和省有关规定，根据经济社会发展水平、医疗救助基金筹集情况和医疗救助对象类别等确定", .assignment⟩
theorem rule_270edf5e71bd_26 (e : Evidence) :
    applyRule check_270edf5e71bd_26 e = result check_270edf5e71bd_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270edf5e71bd_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270edf5e71bd_26.response = .yes :=
  triggered_iff check_270edf5e71bd_26 e
example : tests check_270edf5e71bd_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十六条（节选）　医患双方共同委托医疗损害鉴定的，鉴定费用除医疗机构愿意先行全额支付外，由双方各自预先支付一半。
事项与原文指定办理方
-/
def check_140d761491b5_46 : Rule :=
  ⟨"医患双方共同委托医疗损害鉴定的，鉴定费用除医疗机构愿意先行全额支付外，", "由双方各自预先支付一半", .assignment⟩
theorem rule_140d761491b5_46 (e : Evidence) :
    applyRule check_140d761491b5_46 e = result check_140d761491b5_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_140d761491b5_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_140d761491b5_46.response = .yes :=
  triggered_iff check_140d761491b5_46 e
example : tests check_140d761491b5_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第四十九条（节选）　医疗损害鉴定的具体管理办法，由省卫生健康行政部门、省司法行政部门、省高级人民法院制定。
事项与原文指定办理方
-/
def check_140d761491b5_49 : Rule :=
  ⟨"医疗损害鉴定的具体管理办法，", "由省卫生健康行政部门、省司法行政部门、省高级人民法院制定", .assignment⟩
theorem rule_140d761491b5_49 (e : Evidence) :
    applyRule check_140d761491b5_49 e = result check_140d761491b5_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_140d761491b5_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_140d761491b5_49.response = .yes :=
  triggered_iff check_140d761491b5_49 e
example : tests check_140d761491b5_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第六条（节选）　前款所列领域的范围和具体目录，由省科技行政部门会同发展改革等有关部门定期公布。
事项与原文指定办理方
-/
def check_84326c0042c0_6 : Rule :=
  ⟨"前款所列领域的范围和具体目录，", "由省科技行政部门会同发展改革等有关部门定期公布", .assignment⟩
theorem rule_84326c0042c0_6 (e : Evidence) :
    applyRule check_84326c0042c0_6 e = result check_84326c0042c0_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84326c0042c0_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84326c0042c0_6.response = .yes :=
  triggered_iff check_84326c0042c0_6 e
example : tests check_84326c0042c0_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二十九条（节选）　省级高新技术产业开发区（园）由省科技行政部门和省对外开放管理机构按照各自的职责范围负责管理。
事项与原文指定办理方
-/
def check_84326c0042c0_29 : Rule :=
  ⟨"省级高新技术产业开发区（园）", "由省科技行政部门和省对外开放管理机构按照各自的职责范围负责管理", .assignment⟩
theorem rule_84326c0042c0_29 (e : Evidence) :
    applyRule check_84326c0042c0_29 e = result check_84326c0042c0_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84326c0042c0_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84326c0042c0_29.response = .yes :=
  triggered_iff check_84326c0042c0_29 e
example : tests check_84326c0042c0_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三条（节选）　本省出席全国人民代表大会的代表，由省人民代表大会选举。
事项与原文指定办理方
-/
def check_85a0262c198f_3 : Rule :=
  ⟨"本省出席全国人民代表大会的代表，", "由省人民代表大会选举", .assignment⟩
theorem rule_85a0262c198f_3 (e : Evidence) :
    applyRule check_85a0262c198f_3 e = result check_85a0262c198f_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a0262c198f_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a0262c198f_3.response = .yes :=
  triggered_iff check_85a0262c198f_3 e
example : tests check_85a0262c198f_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第六十九条（节选）　补选代表的代表资格经依法确认后，县级以上的地方各级人民代表大会的代表，由本级人民代表大会常务委员会发给代表证；
事项与原文指定办理方
-/
def check_85a0262c198f_69 : Rule :=
  ⟨"补选代表的代表资格经依法确认后，县级以上的地方各级人民代表大会的代表，", "由本级人民代表大会常务委员会发给代表证", .assignment⟩
theorem rule_85a0262c198f_69 (e : Evidence) :
    applyRule check_85a0262c198f_69 e = result check_85a0262c198f_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a0262c198f_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a0262c198f_69.response = .yes :=
  triggered_iff check_85a0262c198f_69 e
example : tests check_85a0262c198f_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六十九条（节选）　对不按照本条例规定公布、调整区片综合地价，不依法实施土地征收、违法用地情节严重，或者严重侵害被征地农民利益的，暂停受理该地区新增建设用地申请，由上级人民政府及其自然资源主管部门对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报。
事项与原文指定办理方
-/
def check_9ab3ca9b6267_69 : Rule :=
  ⟨"对不按照本条例规定公布、调整区片综合地价，不依法实施土地征收、违法用地情节严重，或者严重侵害被征地农民利益的，暂停受理该地区新增建设用地申请，", "由上级人民政府及其自然资源主管部门对该地区人民政府及其有关部门主要负责人进行约谈，并予以通报", .assignment⟩
theorem rule_9ab3ca9b6267_69 (e : Evidence) :
    applyRule check_9ab3ca9b6267_69 e = result check_9ab3ca9b6267_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ab3ca9b6267_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ab3ca9b6267_69.response = .yes :=
  triggered_iff check_9ab3ca9b6267_69 e
example : tests check_9ab3ca9b6267_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第七十六条（节选）　对没收非法转让、非法占用土地上新建的建筑物和其他设施，由作出处罚决定的机关移交同级地方人民政府或者其指定的财政等主管部门依法进行处置。
事项与原文指定办理方
-/
def check_9ab3ca9b6267_76 : Rule :=
  ⟨"对没收非法转让、非法占用土地上新建的建筑物和其他设施，", "由作出处罚决定的机关移交同级地方人民政府或者其指定的财政等主管部门依法进行处置", .assignment⟩
theorem rule_9ab3ca9b6267_76 (e : Evidence) :
    applyRule check_9ab3ca9b6267_76 e = result check_9ab3ca9b6267_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ab3ca9b6267_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ab3ca9b6267_76.response = .yes :=
  triggered_iff check_9ab3ca9b6267_76 e
example : tests check_9ab3ca9b6267_76 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第十条（节选）　对不能确诊的疑难病症，由原婚前医学检查机构转诊至设区的市级以上卫生健康行政部门指定的医疗保健机构进行诊断。
事项与原文指定办理方
-/
def check_74545fd0383b_10 : Rule :=
  ⟨"对不能确诊的疑难病症，", "由原婚前医学检查机构转诊至设区的市级以上卫生健康行政部门指定的医疗保健机构进行诊断", .assignment⟩
theorem rule_74545fd0383b_10 (e : Evidence) :
    applyRule check_74545fd0383b_10 e = result check_74545fd0383b_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74545fd0383b_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74545fd0383b_10.response = .yes :=
  triggered_iff check_74545fd0383b_10 e
example : tests check_74545fd0383b_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二十九条（节选）　本条例规定的行政处罚，以及与行政处罚相关的行政检查，由交通运输综合执法机构以交通运输主管部门的名义实施。
事项与原文指定办理方
-/
def check_dfc0bd9a91ff_29 : Rule :=
  ⟨"本条例规定的行政处罚，以及与行政处罚相关的行政检查，", "由交通运输综合执法机构以交通运输主管部门的名义实施", .assignment⟩
theorem rule_dfc0bd9a91ff_29 (e : Evidence) :
    applyRule check_dfc0bd9a91ff_29 e = result check_dfc0bd9a91ff_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfc0bd9a91ff_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfc0bd9a91ff_29.response = .yes :=
  triggered_iff check_dfc0bd9a91ff_29 e
example : tests check_dfc0bd9a91ff_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十四条（节选）　清理松材线虫病疫木所需的林木采伐许可证，由组织清理的单位按照规定办理。
事项与原文指定办理方
-/
def check_e69e766c658f_44 : Rule :=
  ⟨"清理松材线虫病疫木所需的林木采伐许可证，", "由组织清理的单位按照规定办理", .assignment⟩
theorem rule_e69e766c658f_44 (e : Evidence) :
    applyRule check_e69e766c658f_44 e = result check_e69e766c658f_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e69e766c658f_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e69e766c658f_44.response = .yes :=
  triggered_iff check_e69e766c658f_44 e
example : tests check_e69e766c658f_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十八条（节选）　人工影响天气作业导致的意外事故，由批准该作业方案的人民政府依照国家和本省有关规定处理。
事项与原文指定办理方
-/
def check_4eaed6f18972_28 : Rule :=
  ⟨"人工影响天气作业导致的意外事故，", "由批准该作业方案的人民政府依照国家和本省有关规定处理", .assignment⟩
theorem rule_4eaed6f18972_28 (e : Evidence) :
    applyRule check_4eaed6f18972_28 e = result check_4eaed6f18972_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4eaed6f18972_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4eaed6f18972_28.response = .yes :=
  triggered_iff check_4eaed6f18972_28 e
example : tests check_4eaed6f18972_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四十三条（节选）　在本省管辖海域范围内使用特定海域不足三个月，可能对国防安全、海上交通安全或者其他用海造成重大影响的排他性用海活动，由设区的市、县（市、区）人民政府参照本条例规定办理不动产权属证书。
事项与原文指定办理方
-/
def check_4a1e892b9c1c_43 : Rule :=
  ⟨"在本省管辖海域范围内使用特定海域不足三个月，可能对国防安全、海上交通安全或者其他用海造成重大影响的排他性用海活动，", "由设区的市、县（市、区）人民政府参照本条例规定办理不动产权属证书", .assignment⟩
theorem rule_4a1e892b9c1c_43 (e : Evidence) :
    applyRule check_4a1e892b9c1c_43 e = result check_4a1e892b9c1c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a1e892b9c1c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a1e892b9c1c_43.response = .yes :=
  triggered_iff check_4a1e892b9c1c_43 e
example : tests check_4a1e892b9c1c_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第二十二条（节选）　违反本条例规定的行为，由水利、自然资源、生态环境、住房城乡建设、交通运输、农业农村等有关部门依照相关法律、法规的规定进行处罚。
事项与原文指定办理方
-/
def check_d6e230d5e98c_22 : Rule :=
  ⟨"违反本条例规定的行为，", "由水利、自然资源、生态环境、住房城乡建设、交通运输、农业农村等有关部门依照相关法律、法规的规定进行处罚", .assignment⟩
theorem rule_d6e230d5e98c_22 (e : Evidence) :
    applyRule check_d6e230d5e98c_22 e = result check_d6e230d5e98c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6e230d5e98c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6e230d5e98c_22.response = .yes :=
  triggered_iff check_d6e230d5e98c_22 e
example : tests check_d6e230d5e98c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十条（节选）　燃气计量表设置在住宅内的居民用户，其燃气计量表和表前燃气设施由燃气经营者负责维护、更新；
事项与原文指定办理方
-/
def check_bd58f25bb91e_40 : Rule :=
  ⟨"燃气计量表设置在住宅内的居民用户，其燃气计量表和表前燃气设施", "由燃气经营者负责维护、更新", .assignment⟩
theorem rule_bd58f25bb91e_40 (e : Evidence) :
    applyRule check_bd58f25bb91e_40 e = result check_bd58f25bb91e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd58f25bb91e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd58f25bb91e_40.response = .yes :=
  triggered_iff check_bd58f25bb91e_40 e
example : tests check_bd58f25bb91e_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十七条（节选）　具体实施办法由省卫生健康行政部门会同有关部门制定。
事项与原文指定办理方
-/
def check_1d40a7474914_27 : Rule :=
  ⟨"具体实施办法", "由省卫生健康行政部门会同有关部门制定", .assignment⟩
theorem rule_1d40a7474914_27 (e : Evidence) :
    applyRule check_1d40a7474914_27 e = result check_1d40a7474914_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d40a7474914_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d40a7474914_27.response = .yes :=
  triggered_iff check_1d40a7474914_27 e
example : tests check_1d40a7474914_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十四条（节选）　具体办法由省卫生健康部门会同财政、医疗保障等部门制定。
事项与原文指定办理方
-/
def check_ac36e71ba5c1_44 : Rule :=
  ⟨"具体办法", "由省卫生健康部门会同财政、医疗保障等部门制定", .assignment⟩
theorem rule_ac36e71ba5c1_44 (e : Evidence) :
    applyRule check_ac36e71ba5c1_44 e = result check_ac36e71ba5c1_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac36e71ba5c1_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac36e71ba5c1_44.response = .yes :=
  triggered_iff check_ac36e71ba5c1_44 e
example : tests check_ac36e71ba5c1_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四十五条（节选）　具体办法由省卫生健康部门会同财政、医疗保障等部门制定。
事项与原文指定办理方
-/
def check_ac36e71ba5c1_45 : Rule :=
  ⟨"具体办法", "由省卫生健康部门会同财政、医疗保障等部门制定", .assignment⟩
theorem rule_ac36e71ba5c1_45 (e : Evidence) :
    applyRule check_ac36e71ba5c1_45 e = result check_ac36e71ba5c1_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac36e71ba5c1_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac36e71ba5c1_45.response = .yes :=
  triggered_iff check_ac36e71ba5c1_45 e
example : tests check_ac36e71ba5c1_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
