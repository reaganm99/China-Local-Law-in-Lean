import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第十九条（节选）　市管理专利工作的部门作出认定侵权成立的处理决定或者人民法院作出认定侵权成立的判决生效之后，被请求人就同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人请求处理的，市管理专利工作的部门可以直接作出责令侵权人立即停止侵权行为的处理决定并予公告，侵权人不停止侵权行为的，由市管理专利工作的部门依法处以罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_d30c9db2523d_19 : Rule :=
  ⟨"市管理专利工作的部门作出认定侵权成立的处理决定或者人民法院作出认定侵权成立的判决生效之后，被请求人就同一专利权再次作出相同类型的侵权行为，专利权人或者利害关系人请求处理的，市管理专利工作的部门可以直接作出责令侵权人立即停止侵权行为的处理决定并予公告，侵权人不停止侵权行为的", "由市管理专利工作的部门依法处以罚款", .assignment⟩
theorem rule_d30c9db2523d_19 (e : Evidence) :
    applyRule check_d30c9db2523d_19 e = result check_d30c9db2523d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d30c9db2523d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d30c9db2523d_19.response = .yes :=
  triggered_iff check_d30c9db2523d_19 e
example : tests check_d30c9db2523d_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十一条（节选）　必要时，按照备案审查有关规定送法制委员会进行审查。
按条内指引核对完整前件与适用依据分支
-/
def check_9a18f0e06cd7_61 : Rule :=
  ⟨"必要时", "按照备案审查有关规定送法制委员会进行审查", .referral⟩
theorem rule_9a18f0e06cd7_61 (e : Evidence) :
    applyRule check_9a18f0e06cd7_61 e = result check_9a18f0e06cd7_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9a18f0e06cd7_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9a18f0e06cd7_61.response = .yes :=
  triggered_iff check_9a18f0e06cd7_61 e
example : tests check_9a18f0e06cd7_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第十六条（节选）　任何单位和个人有权要求禁止吸烟区域的吸烟者立即停止吸烟，有权要求控制吸烟场所的经营者和管理者履行禁止吸烟管理职责，对不履行管理职责的，可以向相关主管部门举报和投诉。
按条内指引核对完整前件与可选分支
-/
def check_c628b85c2c8b_16 : Rule :=
  ⟨"任何单位和个人有权要求禁止吸烟区域的吸烟者立即停止吸烟，有权要求控制吸烟场所的经营者和管理者履行禁止吸烟管理职责，对不履行管理职责的", "可以向相关主管部门举报和投诉", .option⟩
theorem rule_c628b85c2c8b_16 (e : Evidence) :
    applyRule check_c628b85c2c8b_16 e = result check_c628b85c2c8b_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c628b85c2c8b_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c628b85c2c8b_16.response = .yes :=
  triggered_iff check_c628b85c2c8b_16 e
example : tests check_c628b85c2c8b_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十三条（节选）　单位和居住小区现有绿化用地面积低于本条例第十二条规定要求，尚有空地可以绿化的，土地使用权人应当绿化。
按条内指引核对完整前件与应办分支
-/
def check_29311054c9b5_13 : Rule :=
  ⟨"单位和居住小区现有绿化用地面积低于本条例第十二条规定要求，尚有空地可以绿化的", "土地使用权人应当绿化", .duty⟩
theorem rule_29311054c9b5_13 (e : Evidence) :
    applyRule check_29311054c9b5_13 e = result check_29311054c9b5_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29311054c9b5_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29311054c9b5_13.response = .yes :=
  triggered_iff check_29311054c9b5_13 e
example : tests check_29311054c9b5_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第二十一条（节选）　应急等管理部门及其工作人员违反本办法，有下列情形之一的，由上级行政管理部门或者监察机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_4e10b88741b1_21 : Rule :=
  ⟨"应急等管理部门及其工作人员违反本办法，有下列情形之一的", "由上级行政管理部门或者监察机关责令改正", .assignment⟩
theorem rule_4e10b88741b1_21 (e : Evidence) :
    applyRule check_4e10b88741b1_21 e = result check_4e10b88741b1_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e10b88741b1_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e10b88741b1_21.response = .yes :=
  triggered_iff check_4e10b88741b1_21 e
example : tests check_4e10b88741b1_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十三条（节选）　因特殊需要必须连续施工作业的，应当取得县（市、区）生态环境主管部门的证明，并在施工现场显著位置公示或者以其他方式公告附近居民。
按条内指引核对完整前件与应办分支
-/
def check_64e94754a8af_13 : Rule :=
  ⟨"因特殊需要必须连续施工作业的", "应当取得县（市、区）生态环境主管部门的证明，并在施工现场显著位置公示或者以其他方式公告附近居民", .duty⟩
theorem rule_64e94754a8af_13 (e : Evidence) :
    applyRule check_64e94754a8af_13 e = result check_64e94754a8af_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64e94754a8af_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64e94754a8af_13.response = .yes :=
  triggered_iff check_64e94754a8af_13 e
example : tests check_64e94754a8af_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十七条（节选）　有关行政管理部门违反本条例规定，有下列行为之一的，由上级主管部门或同级人民政府责令其改正；
按条内指引核对完整前件与指定办理分支
-/
def check_25865606be1a_27 : Rule :=
  ⟨"有关行政管理部门违反本条例规定，有下列行为之一的", "由上级主管部门或同级人民政府责令其改正", .assignment⟩
theorem rule_25865606be1a_27 (e : Evidence) :
    applyRule check_25865606be1a_27 e = result check_25865606be1a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25865606be1a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25865606be1a_27.response = .yes :=
  triggered_iff check_25865606be1a_27 e
example : tests check_25865606be1a_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第十八条（节选）　违反第十五条第一款规定的，责令限期退还所侵占的林地，恢复原状，并处以每平方米50元至100元罚款，造成林地破坏或其他实际损失的，应当赔偿损失。
按条内指引核对完整前件与应办分支
-/
def check_f7de1b83eb1d_18 : Rule :=
  ⟨"违反第十五条第一款规定的，责令限期退还所侵占的林地，恢复原状，并处以每平方米50元至100元罚款，造成林地破坏或其他实际损失的", "应当赔偿损失", .duty⟩
theorem rule_f7de1b83eb1d_18 (e : Evidence) :
    applyRule check_f7de1b83eb1d_18 e = result check_f7de1b83eb1d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7de1b83eb1d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7de1b83eb1d_18.response = .yes :=
  triggered_iff check_f7de1b83eb1d_18 e
example : tests check_f7de1b83eb1d_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
