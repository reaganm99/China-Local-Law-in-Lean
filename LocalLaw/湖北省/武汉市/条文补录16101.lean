import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十九条（节选）　因保护历史文化风貌需要无法达到规定的消防标准的，由市公安机关消防机构会同市规划主管部门制订相应的消防安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_a8199ea501d2_29 : Rule :=
  ⟨"因保护历史文化风貌需要无法达到规定的消防标准的", "由市公安机关消防机构会同市规划主管部门制订相应的消防安全保障方案", .assignment⟩
theorem rule_a8199ea501d2_29 (e : Evidence) :
    applyRule check_a8199ea501d2_29 e = result check_a8199ea501d2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a8199ea501d2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a8199ea501d2_29.response = .yes :=
  triggered_iff check_a8199ea501d2_29 e
example : tests check_a8199ea501d2_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十八条（节选）　当事人对古树名木行政主管部门的行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c600f3dcce7b_28 : Rule :=
  ⟨"当事人对古树名木行政主管部门的行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c600f3dcce7b_28 (e : Evidence) :
    applyRule check_c600f3dcce7b_28 e = result check_c600f3dcce7b_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c600f3dcce7b_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c600f3dcce7b_28.response = .yes :=
  triggered_iff check_c600f3dcce7b_28 e
example : tests check_c600f3dcce7b_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十八条（节选）　违反本条例有关道路交通安全、治安管理、城市管理等规定的，由有关行政管理部门依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_1af9c50b099a_38 : Rule :=
  ⟨"违反本条例有关道路交通安全、治安管理、城市管理等规定的", "由有关行政管理部门依法予以处理", .assignment⟩
theorem rule_1af9c50b099a_38 (e : Evidence) :
    applyRule check_1af9c50b099a_38 e = result check_1af9c50b099a_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1af9c50b099a_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1af9c50b099a_38.response = .yes :=
  triggered_iff check_1af9c50b099a_38 e
example : tests check_1af9c50b099a_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第五十九条（节选）　擅自将临街住宅改为经营场所的，相关部门不予核发相关许可证（照）；
分句明示条件·完整前件与排除分支
-/
def check_3af3303b7a9b_59 : Rule :=
  ⟨"擅自将临街住宅改为经营场所的", "相关部门不予核发相关许可证（照）", .exclusion⟩
theorem rule_3af3303b7a9b_59 (e : Evidence) :
    applyRule check_3af3303b7a9b_59 e = result check_3af3303b7a9b_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3af3303b7a9b_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3af3303b7a9b_59.response = .yes :=
  triggered_iff check_3af3303b7a9b_59 e
example : tests check_3af3303b7a9b_59 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十五条（节选）　公共服务作业单位未按照作业服务规范作业或者作业质量不符合标准的，委托作业的行业主管部门应当要求作业单位按照签订的责任书或者合同的约定进行整改；
分句明示条件·完整前件与应办分支
-/
def check_3af3303b7a9b_75 : Rule :=
  ⟨"公共服务作业单位未按照作业服务规范作业或者作业质量不符合标准的", "委托作业的行业主管部门应当要求作业单位按照签订的责任书或者合同的约定进行整改", .duty⟩
theorem rule_3af3303b7a9b_75 (e : Evidence) :
    applyRule check_3af3303b7a9b_75 e = result check_3af3303b7a9b_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3af3303b7a9b_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3af3303b7a9b_75.response = .yes :=
  triggered_iff check_3af3303b7a9b_75 e
example : tests check_3af3303b7a9b_75 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第二十一条（节选）　医疗机构冠名后不按照协议履行义务的，红十字会有权按照程序取消其冠名资格。
分句明示条件·完整前件与行权分支
-/
def check_40b5b63a820c_21 : Rule :=
  ⟨"医疗机构冠名后不按照协议履行义务的", "红十字会有权按照程序取消其冠名资格", .right⟩
theorem rule_40b5b63a820c_21 (e : Evidence) :
    applyRule check_40b5b63a820c_21 e = result check_40b5b63a820c_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40b5b63a820c_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40b5b63a820c_21.response = .yes :=
  triggered_iff check_40b5b63a820c_21 e
example : tests check_40b5b63a820c_21 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十五条（节选）　车辆在道路以外通行时发生的事故，公安交管部门接到报案的，参照道路交通安全法律、法规及本办法有关规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_d0d85bf6baa2_55 : Rule :=
  ⟨"车辆在道路以外通行时发生的事故，公安交管部门接到报案的", "参照道路交通安全法律、法规及本办法有关规定处理", .referral⟩
theorem rule_d0d85bf6baa2_55 (e : Evidence) :
    applyRule check_d0d85bf6baa2_55 e = result check_d0d85bf6baa2_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d0d85bf6baa2_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d0d85bf6baa2_55.response = .yes :=
  triggered_iff check_d0d85bf6baa2_55 e
example : tests check_d0d85bf6baa2_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第六十一条（节选）　驾驶员在一年内因违规服务记分第一次达到规定分值的，由区交通运输主管部门暂扣其从业资格证，暂停营运，经培训考试合格后方可继续营运；
分句明示条件·完整前件与指定办理分支
-/
def check_4def67cc9945_61 : Rule :=
  ⟨"驾驶员在一年内因违规服务记分第一次达到规定分值的", "由区交通运输主管部门暂扣其从业资格证，暂停营运，经培训考试合格后方可继续营运", .assignment⟩
theorem rule_4def67cc9945_61 (e : Evidence) :
    applyRule check_4def67cc9945_61 e = result check_4def67cc9945_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4def67cc9945_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4def67cc9945_61.response = .yes :=
  triggered_iff check_4def67cc9945_61 e
example : tests check_4def67cc9945_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十条（节选）　少数民族公民自愿实行丧葬改革的，应予以支持和保护。
分句明示条件·完整前件与应办分支
-/
def check_99f506cd5744_30 : Rule :=
  ⟨"少数民族公民自愿实行丧葬改革的", "应予以支持和保护", .duty⟩
theorem rule_99f506cd5744_30 (e : Evidence) :
    applyRule check_99f506cd5744_30 e = result check_99f506cd5744_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99f506cd5744_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99f506cd5744_30.response = .yes :=
  triggered_iff check_99f506cd5744_30 e
example : tests check_99f506cd5744_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十四条（节选）　当事人对民族事务行政主管部门作出的行政处罚决定不服的，可依法申请行政复议或向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_99f506cd5744_34 : Rule :=
  ⟨"当事人对民族事务行政主管部门作出的行政处罚决定不服的", "可依法申请行政复议或向人民法院提起诉讼", .option⟩
theorem rule_99f506cd5744_34 (e : Evidence) :
    applyRule check_99f506cd5744_34 e = result check_99f506cd5744_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99f506cd5744_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99f506cd5744_34.response = .yes :=
  triggered_iff check_99f506cd5744_34 e
example : tests check_99f506cd5744_34 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十四条（节选）　因应急抢险拆除或者损坏毗邻建筑物、构筑物的，由市、区人民政府负责组织修复或者补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_de65460be91e_44 : Rule :=
  ⟨"因应急抢险拆除或者损坏毗邻建筑物、构筑物的", "由市、区人民政府负责组织修复或者补偿", .assignment⟩
theorem rule_de65460be91e_44 (e : Evidence) :
    applyRule check_de65460be91e_44 e = result check_de65460be91e_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de65460be91e_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de65460be91e_44.response = .yes :=
  triggered_iff check_de65460be91e_44 e
example : tests check_de65460be91e_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第三十三条（节选）　违反本条例规定，妨碍有关部门依法执行职务或者扰乱社会秩序的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_a55396d5dbd2_33 : Rule :=
  ⟨"违反本条例规定，妨碍有关部门依法执行职务或者扰乱社会秩序的", "由公安机关依法处理", .assignment⟩
theorem rule_a55396d5dbd2_33 (e : Evidence) :
    applyRule check_a55396d5dbd2_33 e = result check_a55396d5dbd2_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a55396d5dbd2_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a55396d5dbd2_33.response = .yes :=
  triggered_iff check_a55396d5dbd2_33 e
example : tests check_a55396d5dbd2_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十九条（节选）　有关法律、法规另有规定的，按有关法律、法规办理。
分句明示条件·完整前件与适用依据分支
-/
def check_1ec5836c191b_29 : Rule :=
  ⟨"有关法律、法规另有规定的", "按有关法律、法规办理", .referral⟩
theorem rule_1ec5836c191b_29 (e : Evidence) :
    applyRule check_1ec5836c191b_29 e = result check_1ec5836c191b_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1ec5836c191b_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1ec5836c191b_29.response = .yes :=
  triggered_iff check_1ec5836c191b_29 e
example : tests check_1ec5836c191b_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十九条（节选）　申请注册登记和转入登记的机动车，未经排放检验或者经检验不符合本市执行的机动车排放标准的，公安机关交通管理部门不予办理登记手续。
分句明示条件·完整前件与排除分支
-/
def check_3e1c0df76e8c_19 : Rule :=
  ⟨"申请注册登记和转入登记的机动车，未经排放检验或者经检验不符合本市执行的机动车排放标准的", "公安机关交通管理部门不予办理登记手续", .exclusion⟩
theorem rule_3e1c0df76e8c_19 (e : Evidence) :
    applyRule check_3e1c0df76e8c_19 e = result check_3e1c0df76e8c_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e1c0df76e8c_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e1c0df76e8c_19.response = .yes :=
  triggered_iff check_3e1c0df76e8c_19 e
example : tests check_3e1c0df76e8c_19 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十条（节选）　国家、省有其他规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_3e1c0df76e8c_20 : Rule :=
  ⟨"国家、省有其他规定的", "依照其规定", .referral⟩
theorem rule_3e1c0df76e8c_20 (e : Evidence) :
    applyRule check_3e1c0df76e8c_20 e = result check_3e1c0df76e8c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e1c0df76e8c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e1c0df76e8c_20.response = .yes :=
  triggered_iff check_3e1c0df76e8c_20 e
example : tests check_3e1c0df76e8c_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十六条（节选）　当事人对档案行政管理部门所作行政处罚决定不服的，可申请行政复议或向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_2b7db9dc2ddb_26 : Rule :=
  ⟨"当事人对档案行政管理部门所作行政处罚决定不服的", "可申请行政复议或向人民法院提起诉讼", .option⟩
theorem rule_2b7db9dc2ddb_26 (e : Evidence) :
    applyRule check_2b7db9dc2ddb_26 e = result check_2b7db9dc2ddb_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b7db9dc2ddb_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b7db9dc2ddb_26.response = .yes :=
  triggered_iff check_2b7db9dc2ddb_26 e
example : tests check_2b7db9dc2ddb_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十四条（节选）　在湖泊水域围网、围栏、投施肥（粪）养殖，或者在湖泊水域养殖珍珠的，由农业农村主管部门依照《湖北省湖泊保护条例》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_5f86a9b1f830_34 : Rule :=
  ⟨"在湖泊水域围网、围栏、投施肥（粪）养殖，或者在湖泊水域养殖珍珠的", "由农业农村主管部门依照《湖北省湖泊保护条例》的规定予以处罚", .assignment⟩
theorem rule_5f86a9b1f830_34 (e : Evidence) :
    applyRule check_5f86a9b1f830_34 e = result check_5f86a9b1f830_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f86a9b1f830_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f86a9b1f830_34.response = .yes :=
  triggered_iff check_5f86a9b1f830_34 e
example : tests check_5f86a9b1f830_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第四十一条（节选）　发生燃气安全事故的，由市、区人民政府组织燃气主管部门、安全生产监督部门、公安机关等依法进行调查；
分句明示条件·完整前件与指定办理分支
-/
def check_6d4f35d209c5_41 : Rule :=
  ⟨"发生燃气安全事故的", "由市、区人民政府组织燃气主管部门、安全生产监督部门、公安机关等依法进行调查", .assignment⟩
theorem rule_6d4f35d209c5_41 (e : Evidence) :
    applyRule check_6d4f35d209c5_41 e = result check_6d4f35d209c5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d4f35d209c5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d4f35d209c5_41.response = .yes :=
  triggered_iff check_6d4f35d209c5_41 e
example : tests check_6d4f35d209c5_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十九条（节选）　发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，需要应急用血的，依法启动应急用血保障预案，按照预案的规定组织开展应急献血工作。
分句明示条件·完整前件与适用依据分支
-/
def check_6e3473c9354e_19 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件，需要应急用血的", "依法启动应急用血保障预案，按照预案的规定组织开展应急献血工作", .referral⟩
theorem rule_6e3473c9354e_19 (e : Evidence) :
    applyRule check_6e3473c9354e_19 e = result check_6e3473c9354e_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6e3473c9354e_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6e3473c9354e_19.response = .yes :=
  triggered_iff check_6e3473c9354e_19 e
example : tests check_6e3473c9354e_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十八条（节选）　自愿接受住院治疗的精神障碍者要求出院，精神科执业医师认为暂时不宜出院的，应当向本人及其监护人或者近亲属说明理由；
分句明示条件·完整前件与应办分支
-/
def check_61745e5b11f8_28 : Rule :=
  ⟨"自愿接受住院治疗的精神障碍者要求出院，精神科执业医师认为暂时不宜出院的", "应当向本人及其监护人或者近亲属说明理由", .duty⟩
theorem rule_61745e5b11f8_28 (e : Evidence) :
    applyRule check_61745e5b11f8_28 e = result check_61745e5b11f8_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61745e5b11f8_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61745e5b11f8_28.response = .yes :=
  triggered_iff check_61745e5b11f8_28 e
example : tests check_61745e5b11f8_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十九条（节选）　监护人不同意精神障碍者住院治疗的，应当向医疗机构说明理由后签字确认，并由医疗机构在其病历中记录。
分句明示条件·完整前件与应办分支
-/
def check_61745e5b11f8_29 : Rule :=
  ⟨"监护人不同意精神障碍者住院治疗的", "应当向医疗机构说明理由后签字确认，并由医疗机构在其病历中记录", .duty⟩
theorem rule_61745e5b11f8_29 (e : Evidence) :
    applyRule check_61745e5b11f8_29 e = result check_61745e5b11f8_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61745e5b11f8_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61745e5b11f8_29.response = .yes :=
  triggered_iff check_61745e5b11f8_29 e
example : tests check_61745e5b11f8_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十四条（节选）　拒绝检查的，不得进站；
分句明示条件·完整前件与禁止分支
-/
def check_172e9ad8f38b_54 : Rule :=
  ⟨"拒绝检查的", "不得进站", .ban⟩
theorem rule_172e9ad8f38b_54 (e : Evidence) :
    applyRule check_172e9ad8f38b_54 e = result check_172e9ad8f38b_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_172e9ad8f38b_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_172e9ad8f38b_54.response = .yes :=
  triggered_iff check_172e9ad8f38b_54 e
example : tests check_172e9ad8f38b_54 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第三十九条（节选）　当事人认为有关部门的具体行政行为侵犯其合法权益的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_be3d90d59304_39 : Rule :=
  ⟨"当事人认为有关部门的具体行政行为侵犯其合法权益的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_be3d90d59304_39 (e : Evidence) :
    applyRule check_be3d90d59304_39 e = result check_be3d90d59304_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be3d90d59304_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be3d90d59304_39.response = .yes :=
  triggered_iff check_be3d90d59304_39 e
example : tests check_be3d90d59304_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
