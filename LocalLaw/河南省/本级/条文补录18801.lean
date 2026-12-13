import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第九条（节选）　企业方首席代表由企业法定代表人或者其书面指定的协商代表担任；
事项与原文指定办理方
-/
def check_1cd99d1303c2_9 : Rule :=
  ⟨"企业方首席代表", "由企业法定代表人或者其书面指定的协商代表担任", .assignment⟩
theorem rule_1cd99d1303c2_9 (e : Evidence) :
    applyRule check_1cd99d1303c2_9 e = result check_1cd99d1303c2_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1cd99d1303c2_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1cd99d1303c2_9.response = .yes :=
  triggered_iff check_1cd99d1303c2_9 e
example : tests check_1cd99d1303c2_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第四十九条（节选）　区域评估费用由当地人民政府或者园区管委会承担。
事项与原文指定办理方
-/
def check_691b26ad3739_49 : Rule :=
  ⟨"区域评估费用", "由当地人民政府或者园区管委会承担", .assignment⟩
theorem rule_691b26ad3739_49 (e : Evidence) :
    applyRule check_691b26ad3739_49 e = result check_691b26ad3739_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_691b26ad3739_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_691b26ad3739_49.response = .yes :=
  triggered_iff check_691b26ad3739_49 e
example : tests check_691b26ad3739_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第九条（节选）　大型传统民间活动，由所在地人民政府组织协调公安机关及其他有关部门维护治安秩序。
事项与原文指定办理方
-/
def check_3cac3d42e318_9 : Rule :=
  ⟨"大型传统民间活动，", "由所在地人民政府组织协调公安机关及其他有关部门维护治安秩序", .assignment⟩
theorem rule_3cac3d42e318_9 (e : Evidence) :
    applyRule check_3cac3d42e318_9 e = result check_3cac3d42e318_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cac3d42e318_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cac3d42e318_9.response = .yes :=
  triggered_iff check_3cac3d42e318_9 e
example : tests check_3cac3d42e318_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十一条（节选）　具体范围由省人民政府商长江流域生态环境监督管理机构、长江流域管理机构划定并公布。
事项与原文指定办理方
-/
def check_8c4887704ab6_11 : Rule :=
  ⟨"具体范围", "由省人民政府商长江流域生态环境监督管理机构、长江流域管理机构划定并公布", .assignment⟩
theorem rule_8c4887704ab6_11 (e : Evidence) :
    applyRule check_8c4887704ab6_11 e = result check_8c4887704ab6_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c4887704ab6_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c4887704ab6_11.response = .yes :=
  triggered_iff check_8c4887704ab6_11 e
example : tests check_8c4887704ab6_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十五条（节选）　情节严重或拒不纠正的，土地使用权由县级以上人民政府无偿收回。
事项与原文指定办理方
-/
def check_169e13b00238_45 : Rule :=
  ⟨"情节严重或拒不纠正的，土地使用权", "由县级以上人民政府无偿收回", .assignment⟩
theorem rule_169e13b00238_45 (e : Evidence) :
    applyRule check_169e13b00238_45 e = result check_169e13b00238_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_169e13b00238_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_169e13b00238_45.response = .yes :=
  triggered_iff check_169e13b00238_45 e
example : tests check_169e13b00238_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十六条（节选）　土地使用者违反土地使用权出让合同约定，闲置土地满二年的，土地使用权由县级以上人民政府无偿收回。
事项与原文指定办理方
-/
def check_169e13b00238_46 : Rule :=
  ⟨"土地使用者违反土地使用权出让合同约定，闲置土地满二年的，土地使用权", "由县级以上人民政府无偿收回", .assignment⟩
theorem rule_169e13b00238_46 (e : Evidence) :
    applyRule check_169e13b00238_46 e = result check_169e13b00238_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_169e13b00238_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_169e13b00238_46.response = .yes :=
  triggered_iff check_169e13b00238_46 e
example : tests check_169e13b00238_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第六十三条（节选）　本条例规定的行政处罚，由县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_7112b0c8b543_63 : Rule :=
  ⟨"本条例规定的行政处罚，", "由县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_7112b0c8b543_63 (e : Evidence) :
    applyRule check_7112b0c8b543_63 e = result check_7112b0c8b543_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7112b0c8b543_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7112b0c8b543_63.response = .yes :=
  triggered_iff check_7112b0c8b543_63 e
example : tests check_7112b0c8b543_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十二条（节选）　开采本办法第二十条、第二十一条规定以外的零星分散的矿产资源和只能用作普通建筑材料的砂、石、粘土，由县(市、区)地质矿产管理部门审批，并颁发采矿许可证。
事项与原文指定办理方
-/
def check_82a48a07c49f_22 : Rule :=
  ⟨"开采本办法第二十条、第二十一条规定以外的零星分散的矿产资源和只能用作普通建筑材料的砂、石、粘土，", "由县(市、区)地质矿产管理部门审批，并颁发采矿许可证", .assignment⟩
theorem rule_82a48a07c49f_22 (e : Evidence) :
    applyRule check_82a48a07c49f_22 e = result check_82a48a07c49f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82a48a07c49f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82a48a07c49f_22.response = .yes :=
  triggered_iff check_82a48a07c49f_22 e
example : tests check_82a48a07c49f_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十八条（节选）　本办法第五十三条、第五十四条、第五十五条、第五十六条、第五十七条规定的行政处罚，由县级以上地质矿产管理部门按照各自的职权决定。
事项与原文指定办理方
-/
def check_82a48a07c49f_58 : Rule :=
  ⟨"本办法第五十三条、第五十四条、第五十五条、第五十六条、第五十七条规定的行政处罚，", "由县级以上地质矿产管理部门按照各自的职权决定", .assignment⟩
theorem rule_82a48a07c49f_58 (e : Evidence) :
    applyRule check_82a48a07c49f_58 e = result check_82a48a07c49f_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_82a48a07c49f_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_82a48a07c49f_58.response = .yes :=
  triggered_iff check_82a48a07c49f_58 e
example : tests check_82a48a07c49f_58 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第九条（节选）　对在扑救森林火灾中表现突出的单位和个人，由县级以上人民政府森林防灭火指挥机构及时给予表彰和奖励。
事项与原文指定办理方
-/
def check_af5eaa2da33e_9 : Rule :=
  ⟨"对在扑救森林火灾中表现突出的单位和个人，", "由县级以上人民政府森林防灭火指挥机构及时给予表彰和奖励", .assignment⟩
theorem rule_af5eaa2da33e_9 (e : Evidence) :
    applyRule check_af5eaa2da33e_9 e = result check_af5eaa2da33e_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5eaa2da33e_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5eaa2da33e_9.response = .yes :=
  triggered_iff check_af5eaa2da33e_9 e
example : tests check_af5eaa2da33e_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第八条（节选）　全省水文站网由省人民政府水行政主管部门按照国家和全省的水文规划组织建设，省水文机构实施管理。
事项与原文指定办理方
-/
def check_458597ad7836_8 : Rule :=
  ⟨"全省水文站网", "由省人民政府水行政主管部门按照国家和全省的水文规划组织建设，省水文机构实施管理", .assignment⟩
theorem rule_458597ad7836_8 (e : Evidence) :
    applyRule check_458597ad7836_8 e = result check_458597ad7836_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_458597ad7836_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_458597ad7836_8.response = .yes :=
  triggered_iff check_458597ad7836_8 e
example : tests check_458597ad7836_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十条（节选）　水文观测用地由省人民政府水行政主管部门派驻的水文机构会同水文测站所在地人民政府有关部门合理确定，需要增加的用地，依法办理用地审批手续。
事项与原文指定办理方
-/
def check_458597ad7836_20 : Rule :=
  ⟨"水文观测用地", "由省人民政府水行政主管部门派驻的水文机构会同水文测站所在地人民政府有关部门合理确定，需要增加的用地，依法办理用地审批手续", .assignment⟩
theorem rule_458597ad7836_20 (e : Evidence) :
    applyRule check_458597ad7836_20 e = result check_458597ad7836_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_458597ad7836_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_458597ad7836_20.response = .yes :=
  triggered_iff check_458597ad7836_20 e
example : tests check_458597ad7836_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十三条（节选）　对在社会治安综合治理工作中做出显著成绩的地区、单位和个人，以及同违法犯罪行为作斗争的有功人员，由人民政府、社会治安综合治理委员会或有关主管部门、所在单位给予表彰奖励。
事项与原文指定办理方
-/
def check_e3c15382db1c_23 : Rule :=
  ⟨"对在社会治安综合治理工作中做出显著成绩的地区、单位和个人，以及同违法犯罪行为作斗争的有功人员，", "由人民政府、社会治安综合治理委员会或有关主管部门、所在单位给予表彰奖励", .assignment⟩
theorem rule_e3c15382db1c_23 (e : Evidence) :
    applyRule check_e3c15382db1c_23 e = result check_e3c15382db1c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e3c15382db1c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e3c15382db1c_23.response = .yes :=
  triggered_iff check_e3c15382db1c_23 e
example : tests check_e3c15382db1c_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十五条（节选）　致伤致残的，其医疗费、误工费、生活补助费、伤残待遇和奖励措施等，由当地人民政府按照本省有关规定解决。
事项与原文指定办理方
-/
def check_e3c15382db1c_25 : Rule :=
  ⟨"致伤致残的，其医疗费、误工费、生活补助费、伤残待遇和奖励措施等，", "由当地人民政府按照本省有关规定解决", .assignment⟩
theorem rule_e3c15382db1c_25 (e : Evidence) :
    applyRule check_e3c15382db1c_25 e = result check_e3c15382db1c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e3c15382db1c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e3c15382db1c_25.response = .yes :=
  triggered_iff check_e3c15382db1c_25 e
example : tests check_e3c15382db1c_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十四条（节选）　对在查禁赌博工作中做出突出成绩和贡献的单位和个人，由各级人民政府或者公安机关给予表彰、奖励。
事项与原文指定办理方
-/
def check_0c0869e07a9b_24 : Rule :=
  ⟨"对在查禁赌博工作中做出突出成绩和贡献的单位和个人，", "由各级人民政府或者公安机关给予表彰、奖励", .assignment⟩
theorem rule_0c0869e07a9b_24 (e : Evidence) :
    applyRule check_0c0869e07a9b_24 e = result check_0c0869e07a9b_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c0869e07a9b_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c0869e07a9b_24.response = .yes :=
  triggered_iff check_0c0869e07a9b_24 e
example : tests check_0c0869e07a9b_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十八条（节选）　违反本条例第十五条规定，施工图设计文件审查机构对不符合绿色建筑等级和标准要求的施工图设计文件出具审查合格意见，由县级以上人民政府住房城乡建设主管部门责令改正，处三万元罚款，并记入信用档案；
事项与原文指定办理方
-/
def check_9e22f5844bb1_38 : Rule :=
  ⟨"违反本条例第十五条规定，施工图设计文件审查机构对不符合绿色建筑等级和标准要求的施工图设计文件出具审查合格意见，", "由县级以上人民政府住房城乡建设主管部门责令改正，处三万元罚款，并记入信用档案", .assignment⟩
theorem rule_9e22f5844bb1_38 (e : Evidence) :
    applyRule check_9e22f5844bb1_38 e = result check_9e22f5844bb1_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e22f5844bb1_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e22f5844bb1_38.response = .yes :=
  triggered_iff check_9e22f5844bb1_38 e
example : tests check_9e22f5844bb1_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十四条（节选）　享受最低生活保障的老年人、符合条件的低收入家庭中的老年人以及特困供养的老年人，参加城乡居民基本医疗保险所需个人缴费部分，由老年人户籍所在地县级人民政府给予补贴。
事项与原文指定办理方
-/
def check_74d5716a033c_24 : Rule :=
  ⟨"享受最低生活保障的老年人、符合条件的低收入家庭中的老年人以及特困供养的老年人，参加城乡居民基本医疗保险所需个人缴费部分，", "由老年人户籍所在地县级人民政府给予补贴", .assignment⟩
theorem rule_74d5716a033c_24 (e : Evidence) :
    applyRule check_74d5716a033c_24 e = result check_74d5716a033c_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74d5716a033c_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74d5716a033c_24.response = .yes :=
  triggered_iff check_74d5716a033c_24 e
example : tests check_74d5716a033c_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十七条（节选）　无工作单位的,由见义勇为发生地县级人民政府按照当地上一年度城镇居民人均可支配收入标准按日计算给予经济补助。
事项与原文指定办理方
-/
def check_2ddc3bb664dd_17 : Rule :=
  ⟨"无工作单位的,", "由见义勇为发生地县级人民政府按照当地上一年度城镇居民人均可支配收入标准按日计算给予经济补助", .assignment⟩
theorem rule_2ddc3bb664dd_17 (e : Evidence) :
    applyRule check_2ddc3bb664dd_17 e = result check_2ddc3bb664dd_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddc3bb664dd_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddc3bb664dd_17.response = .yes :=
  triggered_iff check_2ddc3bb664dd_17 e
example : tests check_2ddc3bb664dd_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十四条（节选）　黄河修堤筑坝、防汛抢险、涵闸建设、河道整治工程、防洪道路等工程占地以及取土，由当地人民政府调剂解决。
事项与原文指定办理方
-/
def check_af5bc69ebd3e_24 : Rule :=
  ⟨"黄河修堤筑坝、防汛抢险、涵闸建设、河道整治工程、防洪道路等工程占地以及取土，", "由当地人民政府调剂解决", .assignment⟩
theorem rule_af5bc69ebd3e_24 (e : Evidence) :
    applyRule check_af5bc69ebd3e_24 e = result check_af5bc69ebd3e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5bc69ebd3e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5bc69ebd3e_24.response = .yes :=
  triggered_iff check_af5bc69ebd3e_24 e
example : tests check_af5bc69ebd3e_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
