import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第十一条（节选）　法律规定不领取施工许可证的，从其规定。
完整前件与适用依据分支
-/
def check_270a545e5fe5_11 : Rule :=
  ⟨"法律规定不领取施工许可证的", "从其规定", .referral⟩
theorem rule_270a545e5fe5_11 (e : Evidence) :
    applyRule check_270a545e5fe5_11 e = result check_270a545e5fe5_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270a545e5fe5_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270a545e5fe5_11.response = .yes :=
  triggered_iff check_270a545e5fe5_11 e
example : tests check_270a545e5fe5_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十二条（节选）　按照合同约定，建筑材料、建筑构配件和设备由工程承包单位采购的，发包单位不得指定承包单位购入用于工程的建筑材料、建筑构配件和设备或指定生产厂、供应商。
完整前件与禁止分支
-/
def check_270a545e5fe5_22 : Rule :=
  ⟨"按照合同约定，建筑材料、建筑构配件和设备由工程承包单位采购的", "发包单位不得指定承包单位购入用于工程的建筑材料、建筑构配件和设备或指定生产厂、供应商", .ban⟩
theorem rule_270a545e5fe5_22 (e : Evidence) :
    applyRule check_270a545e5fe5_22 e = result check_270a545e5fe5_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270a545e5fe5_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270a545e5fe5_22.response = .yes :=
  triggered_iff check_270a545e5fe5_22 e
example : tests check_270a545e5fe5_22 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633575fa07674
原文节选
第二十七条（节选）　建设单位不具备自行管理建筑工程资质的，应当委托监理单位对建筑工程实行监理。
完整前件与应办分支
-/
def check_270a545e5fe5_27 : Rule :=
  ⟨"建设单位不具备自行管理建筑工程资质的", "应当委托监理单位对建筑工程实行监理", .duty⟩
theorem rule_270a545e5fe5_27 (e : Evidence) :
    applyRule check_270a545e5fe5_27 e = result check_270a545e5fe5_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270a545e5fe5_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270a545e5fe5_27.response = .yes :=
  triggered_iff check_270a545e5fe5_27 e
example : tests check_270a545e5fe5_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十四条（节选）　采用工程量清单形式编制建设工程造价的，应当执行工程量清单计价规范。
完整前件与应办分支
-/
def check_dc8ed44634e3_14 : Rule :=
  ⟨"采用工程量清单形式编制建设工程造价的", "应当执行工程量清单计价规范", .duty⟩
theorem rule_dc8ed44634e3_14 (e : Evidence) :
    applyRule check_dc8ed44634e3_14 e = result check_dc8ed44634e3_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc8ed44634e3_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc8ed44634e3_14.response = .yes :=
  triggered_iff check_dc8ed44634e3_14 e
example : tests check_dc8ed44634e3_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第二条（节选）　法律、法规对开发区另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_85dc92405fb4_2 : Rule :=
  ⟨"法律、法规对开发区另有规定的", "从其规定", .referral⟩
theorem rule_85dc92405fb4_2 (e : Evidence) :
    applyRule check_85dc92405fb4_2 e = result check_85dc92405fb4_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85dc92405fb4_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85dc92405fb4_2.response = .yes :=
  triggered_iff check_85dc92405fb4_2 e
example : tests check_85dc92405fb4_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第十八条（节选）　自治区级开发区升级为国家级开发区，由设区的市人民政府向自治区人民政府提出申请，经自治区人民政府科技、商务部门会同有关部门提出审核意见，具备升级条件的，由自治区人民政府按照规定报国务院。
完整前件与指定办理分支
-/
def check_85dc92405fb4_18 : Rule :=
  ⟨"自治区级开发区升级为国家级开发区，由设区的市人民政府向自治区人民政府提出申请，经自治区人民政府科技、商务部门会同有关部门提出审核意见，具备升级条件的", "由自治区人民政府按照规定报国务院", .assignment⟩
theorem rule_85dc92405fb4_18 (e : Evidence) :
    applyRule check_85dc92405fb4_18 e = result check_85dc92405fb4_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85dc92405fb4_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85dc92405fb4_18.response = .yes :=
  triggered_iff check_85dc92405fb4_18 e
example : tests check_85dc92405fb4_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第十二条（节选）　志愿者需要志愿服务记录证明的，志愿服务组织应当依据志愿服务记录无偿、如实、及时出具。
完整前件与应办分支
-/
def check_2ee503995010_12 : Rule :=
  ⟨"志愿者需要志愿服务记录证明的", "志愿服务组织应当依据志愿服务记录无偿、如实、及时出具", .duty⟩
theorem rule_2ee503995010_12 (e : Evidence) :
    applyRule check_2ee503995010_12 e = result check_2ee503995010_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ee503995010_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ee503995010_12.response = .yes :=
  triggered_iff check_2ee503995010_12 e
example : tests check_2ee503995010_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第十九条（节选）　已认定登记的技术合同变更或者解除的，合同当事人应当及时向原登记机关办理变更登记或者注销登记。
完整前件与应办分支
-/
def check_3a00ab540ea8_19 : Rule :=
  ⟨"已认定登记的技术合同变更或者解除的", "合同当事人应当及时向原登记机关办理变更登记或者注销登记", .duty⟩
theorem rule_3a00ab540ea8_19 (e : Evidence) :
    applyRule check_3a00ab540ea8_19 e = result check_3a00ab540ea8_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a00ab540ea8_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a00ab540ea8_19.response = .yes :=
  triggered_iff check_3a00ab540ea8_19 e
example : tests check_3a00ab540ea8_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十三条（节选）　违反本条例规定，拒不按规定及时交纳车辆通行费，造成收费车道堵塞或者影响其他车辆安全通行的，由自治区人民政府交通主管部门或者其委托的管理公路机构强制拖移。
完整前件与指定办理分支
-/
def check_7c328f5835db_33 : Rule :=
  ⟨"违反本条例规定，拒不按规定及时交纳车辆通行费，造成收费车道堵塞或者影响其他车辆安全通行的", "由自治区人民政府交通主管部门或者其委托的管理公路机构强制拖移", .assignment⟩
theorem rule_7c328f5835db_33 (e : Evidence) :
    applyRule check_7c328f5835db_33 e = result check_7c328f5835db_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c328f5835db_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c328f5835db_33.response = .yes :=
  triggered_iff check_7c328f5835db_33 e
example : tests check_7c328f5835db_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十二条（节选）　法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_fbc7bc9088fc_12 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_fbc7bc9088fc_12 (e : Evidence) :
    applyRule check_fbc7bc9088fc_12 e = result check_fbc7bc9088fc_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbc7bc9088fc_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbc7bc9088fc_12.response = .yes :=
  triggered_iff check_fbc7bc9088fc_12 e
example : tests check_fbc7bc9088fc_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十五条（节选）　缓收、减收、免收非税收入的，应当由自治区人民政府或者自治区人民政府授权的有关部门批准。
完整前件与应办分支
-/
def check_fbc7bc9088fc_15 : Rule :=
  ⟨"缓收、减收、免收非税收入的", "应当由自治区人民政府或者自治区人民政府授权的有关部门批准", .duty⟩
theorem rule_fbc7bc9088fc_15 (e : Evidence) :
    applyRule check_fbc7bc9088fc_15 e = result check_fbc7bc9088fc_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbc7bc9088fc_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbc7bc9088fc_15.response = .yes :=
  triggered_iff check_fbc7bc9088fc_15 e
example : tests check_fbc7bc9088fc_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十三条（节选）　现场搅拌混凝土和砂浆的，应当遵守环境保护和市容卫生管理的相关规定，确保噪声、粉尘、废水等符合排放标准。
完整前件与应办分支
-/
def check_d29709da019b_13 : Rule :=
  ⟨"现场搅拌混凝土和砂浆的", "应当遵守环境保护和市容卫生管理的相关规定，确保噪声、粉尘、废水等符合排放标准", .duty⟩
theorem rule_d29709da019b_13 (e : Evidence) :
    applyRule check_d29709da019b_13 e = result check_d29709da019b_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d29709da019b_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d29709da019b_13.response = .yes :=
  triggered_iff check_d29709da019b_13 e
example : tests check_d29709da019b_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第九条（节选）　在用重型汽车、非道路移动机械未安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
完整前件与应办分支
-/
def check_5131b4984288_9 : Rule :=
  ⟨"在用重型汽车、非道路移动机械未安装排放控制系统或者排放控制系统不符合要求，不能达标排放的", "应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施", .duty⟩
theorem rule_5131b4984288_9 (e : Evidence) :
    applyRule check_5131b4984288_9 e = result check_5131b4984288_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5131b4984288_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5131b4984288_9.response = .yes :=
  triggered_iff check_5131b4984288_9 e
example : tests check_5131b4984288_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十条（节选）　被提名人不接受提名的，应当在候选人名单公布之日起三日内向村民选举委员会提出书面意见。
完整前件与应办分支
-/
def check_03e8974e4416_20 : Rule :=
  ⟨"被提名人不接受提名的", "应当在候选人名单公布之日起三日内向村民选举委员会提出书面意见", .duty⟩
theorem rule_03e8974e4416_20 (e : Evidence) :
    applyRule check_03e8974e4416_20 e = result check_03e8974e4416_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03e8974e4416_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03e8974e4416_20.response = .yes :=
  triggered_iff check_03e8974e4416_20 e
example : tests check_03e8974e4416_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十二条（节选）　被罢免的村民委员会成员对罢免决议不服的，可以向乡、镇人民政府提出申辩意见。
完整前件与可选分支
-/
def check_03e8974e4416_42 : Rule :=
  ⟨"被罢免的村民委员会成员对罢免决议不服的", "可以向乡、镇人民政府提出申辩意见", .option⟩
theorem rule_03e8974e4416_42 (e : Evidence) :
    applyRule check_03e8974e4416_42 e = result check_03e8974e4416_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03e8974e4416_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03e8974e4416_42.response = .yes :=
  triggered_iff check_03e8974e4416_42 e
example : tests check_03e8974e4416_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四十六条（节选）　村民委员会成员因被罢免、批准辞职或者职务终止等原因出现缺额的，应当由村民会议或村民代表会议在一个月内进行补选。
完整前件与应办分支
-/
def check_03e8974e4416_46 : Rule :=
  ⟨"村民委员会成员因被罢免、批准辞职或者职务终止等原因出现缺额的", "应当由村民会议或村民代表会议在一个月内进行补选", .duty⟩
theorem rule_03e8974e4416_46 (e : Evidence) :
    applyRule check_03e8974e4416_46 e = result check_03e8974e4416_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03e8974e4416_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03e8974e4416_46.response = .yes :=
  triggered_iff check_03e8974e4416_46 e
example : tests check_03e8974e4416_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十七条（节选）　承包农民集体所有的荒山、荒沟、荒丘、荒滩等未利用地种植枸杞的，可以向土地所在地县级人民政府不动产登记机构提出确权申请，并依法给予不动产登记。
完整前件与可选分支
-/
def check_acb9fa39af93_27 : Rule :=
  ⟨"承包农民集体所有的荒山、荒沟、荒丘、荒滩等未利用地种植枸杞的", "可以向土地所在地县级人民政府不动产登记机构提出确权申请，并依法给予不动产登记", .option⟩
theorem rule_acb9fa39af93_27 (e : Evidence) :
    applyRule check_acb9fa39af93_27 e = result check_acb9fa39af93_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_acb9fa39af93_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_acb9fa39af93_27.response = .yes :=
  triggered_iff check_acb9fa39af93_27 e
example : tests check_acb9fa39af93_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十二条（节选）　经审查符合使用条件的，商标注册人应当许可使用。
完整前件与应办分支
-/
def check_acb9fa39af93_42 : Rule :=
  ⟨"经审查符合使用条件的", "商标注册人应当许可使用", .duty⟩
theorem rule_acb9fa39af93_42 (e : Evidence) :
    applyRule check_acb9fa39af93_42 e = result check_acb9fa39af93_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_acb9fa39af93_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_acb9fa39af93_42.response = .yes :=
  triggered_iff check_acb9fa39af93_42 e
example : tests check_acb9fa39af93_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十四条（节选）　法律、行政法规或者国务院对矿产资源等的开发利用另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_dd13725a4479_14 : Rule :=
  ⟨"法律、行政法规或者国务院对矿产资源等的开发利用另有规定的", "从其规定", .referral⟩
theorem rule_dd13725a4479_14 (e : Evidence) :
    applyRule check_dd13725a4479_14 e = result check_dd13725a4479_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd13725a4479_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd13725a4479_14.response = .yes :=
  triggered_iff check_dd13725a4479_14 e
example : tests check_dd13725a4479_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十二条（节选）　民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
完整前件与可选分支
-/
def check_dd13725a4479_42 : Rule :=
  ⟨"民营经济组织及其经营者纠正失信行为、消除不良影响、符合信用修复条件的", "可以提出信用修复申请", .option⟩
theorem rule_dd13725a4479_42 (e : Evidence) :
    applyRule check_dd13725a4479_42 e = result check_dd13725a4479_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd13725a4479_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd13725a4479_42.response = .yes :=
  triggered_iff check_dd13725a4479_42 e
example : tests check_dd13725a4479_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五十一条（节选）　民营经济组织发现行政检查标准不合理或者互相冲突的，可以向有关部门反映。
完整前件与可选分支
-/
def check_dd13725a4479_51 : Rule :=
  ⟨"民营经济组织发现行政检查标准不合理或者互相冲突的", "可以向有关部门反映", .option⟩
theorem rule_dd13725a4479_51 (e : Evidence) :
    applyRule check_dd13725a4479_51 e = result check_dd13725a4479_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd13725a4479_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd13725a4479_51.response = .yes :=
  triggered_iff check_dd13725a4479_51 e
example : tests check_dd13725a4479_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十三条（节选）　在特殊情况下，如需改变播出时间的，应当事先征得发布该气象预报的气象台站同意。
完整前件与应办分支
-/
def check_4f0ce48c8e81_13 : Rule :=
  ⟨"在特殊情况下，如需改变播出时间的", "应当事先征得发布该气象预报的气象台站同意", .duty⟩
theorem rule_4f0ce48c8e81_13 (e : Evidence) :
    applyRule check_4f0ce48c8e81_13 e = result check_4f0ce48c8e81_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f0ce48c8e81_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f0ce48c8e81_13.response = .yes :=
  triggered_iff check_4f0ce48c8e81_13 e
example : tests check_4f0ce48c8e81_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十四条（节选）　法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3041c040a94d_24 : Rule :=
  ⟨"法律法规另有规定的", "从其规定", .referral⟩
theorem rule_3041c040a94d_24 (e : Evidence) :
    applyRule check_3041c040a94d_24 e = result check_3041c040a94d_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3041c040a94d_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3041c040a94d_24.response = .yes :=
  triggered_iff check_3041c040a94d_24 e
example : tests check_3041c040a94d_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十九条（节选）　利用地下热水资源进行取暖、洗浴、水上娱乐等活动的，应当对尾水进行降温或者降低有害成分等处理，符合相应的水质标准后方可排放。
完整前件与应办分支
-/
def check_5481e0afd7a1_39 : Rule :=
  ⟨"利用地下热水资源进行取暖、洗浴、水上娱乐等活动的", "应当对尾水进行降温或者降低有害成分等处理，符合相应的水质标准后方可排放", .duty⟩
theorem rule_5481e0afd7a1_39 (e : Evidence) :
    applyRule check_5481e0afd7a1_39 e = result check_5481e0afd7a1_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5481e0afd7a1_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5481e0afd7a1_39.response = .yes :=
  triggered_iff check_5481e0afd7a1_39 e
example : tests check_5481e0afd7a1_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十一条（节选）　已建项目未配套节水设施的，应当限期进行建设改造。
完整前件与应办分支
-/
def check_6c459d7cdb52_21 : Rule :=
  ⟨"已建项目未配套节水设施的", "应当限期进行建设改造", .duty⟩
theorem rule_6c459d7cdb52_21 (e : Evidence) :
    applyRule check_6c459d7cdb52_21 e = result check_6c459d7cdb52_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c459d7cdb52_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c459d7cdb52_21.response = .yes :=
  triggered_iff check_6c459d7cdb52_21 e
example : tests check_6c459d7cdb52_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第八条（节选）　河长湖长相关信息发生变更的，应当及时予以更新。
完整前件与应办分支
-/
def check_2bc87f90eaa3_8 : Rule :=
  ⟨"河长湖长相关信息发生变更的", "应当及时予以更新", .duty⟩
theorem rule_2bc87f90eaa3_8 (e : Evidence) :
    applyRule check_2bc87f90eaa3_8 e = result check_2bc87f90eaa3_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2bc87f90eaa3_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2bc87f90eaa3_8.response = .yes :=
  triggered_iff check_2bc87f90eaa3_8 e
example : tests check_2bc87f90eaa3_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十八条（节选）　因测绘进行航空摄影测量的，应当遵守国家有关规定。
完整前件与应办分支
-/
def check_2ddb56b6a1aa_18 : Rule :=
  ⟨"因测绘进行航空摄影测量的", "应当遵守国家有关规定", .duty⟩
theorem rule_2ddb56b6a1aa_18 (e : Evidence) :
    applyRule check_2ddb56b6a1aa_18 e = result check_2ddb56b6a1aa_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ddb56b6a1aa_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ddb56b6a1aa_18.response = .yes :=
  triggered_iff check_2ddb56b6a1aa_18 e
example : tests check_2ddb56b6a1aa_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第九条（节选）　生产、经营企业和个体工商户需要延续有效期的，应当在《清真食品准营证》有效期届满三十日前向原发证部门提出申请。
完整前件与应办分支
-/
def check_90ce0cc03161_9 : Rule :=
  ⟨"生产、经营企业和个体工商户需要延续有效期的", "应当在《清真食品准营证》有效期届满三十日前向原发证部门提出申请", .duty⟩
theorem rule_90ce0cc03161_9 (e : Evidence) :
    applyRule check_90ce0cc03161_9 e = result check_90ce0cc03161_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_90ce0cc03161_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_90ce0cc03161_9.response = .yes :=
  triggered_iff check_90ce0cc03161_9 e
example : tests check_90ce0cc03161_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第二十三条（节选）　取得《清真食品准营证》的企业和个体工商户不再从事清真食品生产、经营的，应当在三十日内将《清真食品准营证》交回原核发部门。
完整前件与应办分支
-/
def check_90ce0cc03161_23 : Rule :=
  ⟨"取得《清真食品准营证》的企业和个体工商户不再从事清真食品生产、经营的", "应当在三十日内将《清真食品准营证》交回原核发部门", .duty⟩
theorem rule_90ce0cc03161_23 (e : Evidence) :
    applyRule check_90ce0cc03161_23 e = result check_90ce0cc03161_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_90ce0cc03161_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_90ce0cc03161_23.response = .yes :=
  triggered_iff check_90ce0cc03161_23 e
example : tests check_90ce0cc03161_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四十七条（节选）　电子商务经营主体经营清真食品的，应当遵守本条例的相关规定。
完整前件与应办分支
-/
def check_90ce0cc03161_47 : Rule :=
  ⟨"电子商务经营主体经营清真食品的", "应当遵守本条例的相关规定", .duty⟩
theorem rule_90ce0cc03161_47 (e : Evidence) :
    applyRule check_90ce0cc03161_47 e = result check_90ce0cc03161_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_90ce0cc03161_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_90ce0cc03161_47.response = .yes :=
  triggered_iff check_90ce0cc03161_47 e
example : tests check_90ce0cc03161_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二条（节选）　在自治区行政区域内从事湿地规划、保护、利用和管理活动的，适用本条例。
完整前件与适用依据分支
-/
def check_d54ad78be947_2 : Rule :=
  ⟨"在自治区行政区域内从事湿地规划、保护、利用和管理活动的", "适用本条例", .referral⟩
theorem rule_d54ad78be947_2 (e : Evidence) :
    applyRule check_d54ad78be947_2 e = result check_d54ad78be947_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d54ad78be947_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d54ad78be947_2.response = .yes :=
  triggered_iff check_d54ad78be947_2 e
example : tests check_d54ad78be947_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十一条（节选）　在重要湿地内从事割芦苇、割草等活动的，不得损害野生植物物种再生能力。
完整前件与禁止分支
-/
def check_d54ad78be947_31 : Rule :=
  ⟨"在重要湿地内从事割芦苇、割草等活动的", "不得损害野生植物物种再生能力", .ban⟩
theorem rule_d54ad78be947_31 (e : Evidence) :
    applyRule check_d54ad78be947_31 e = result check_d54ad78be947_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d54ad78be947_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d54ad78be947_31.response = .yes :=
  triggered_iff check_d54ad78be947_31 e
example : tests check_d54ad78be947_31 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十三条（节选）　利用湿地从事水产养殖的，禁止向湿地排放未达到标准的养殖废水，影响和破坏湿地生态。
完整前件与禁止分支
-/
def check_d54ad78be947_33 : Rule :=
  ⟨"利用湿地从事水产养殖的", "禁止向湿地排放未达到标准的养殖废水，影响和破坏湿地生态", .ban⟩
theorem rule_d54ad78be947_33 (e : Evidence) :
    applyRule check_d54ad78be947_33 e = result check_d54ad78be947_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d54ad78be947_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d54ad78be947_33.response = .yes :=
  triggered_iff check_d54ad78be947_33 e
example : tests check_d54ad78be947_33 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四条（节选）　物业主要配套设施设备和相关场地共用的，应当划分为一个物业管理区域。
完整前件与应办分支
-/
def check_165598f092ac_4 : Rule :=
  ⟨"物业主要配套设施设备和相关场地共用的", "应当划分为一个物业管理区域", .duty⟩
theorem rule_165598f092ac_4 (e : Evidence) :
    applyRule check_165598f092ac_4 e = result check_165598f092ac_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_4.response = .yes :=
  triggered_iff check_165598f092ac_4 e
example : tests check_165598f092ac_4 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十五条（节选）　未选聘物业服务企业的，过半数业主可以决定将专项服务委托给专业性服务组织或者其他第三人。
完整前件与可选分支
-/
def check_165598f092ac_25 : Rule :=
  ⟨"未选聘物业服务企业的", "过半数业主可以决定将专项服务委托给专业性服务组织或者其他第三人", .option⟩
theorem rule_165598f092ac_25 (e : Evidence) :
    applyRule check_165598f092ac_25 e = result check_165598f092ac_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_25.response = .yes :=
  triggered_iff check_165598f092ac_25 e
example : tests check_165598f092ac_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第二十七条（节选）　业主提出质询的，物业服务企业应当及时答复。
完整前件与应办分支
-/
def check_165598f092ac_27 : Rule :=
  ⟨"业主提出质询的", "物业服务企业应当及时答复", .duty⟩
theorem rule_165598f092ac_27 (e : Evidence) :
    applyRule check_165598f092ac_27 e = result check_165598f092ac_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_27.response = .yes :=
  triggered_iff check_165598f092ac_27 e
example : tests check_165598f092ac_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十一条（节选）　物业服务企业违反有关规定和物业服务合同，擅自扩大收费范围、提高收费标准、重复收费的，业主委员会或者业主有权拒绝。
完整前件与行权分支
-/
def check_165598f092ac_31 : Rule :=
  ⟨"物业服务企业违反有关规定和物业服务合同，擅自扩大收费范围、提高收费标准、重复收费的", "业主委员会或者业主有权拒绝", .right⟩
theorem rule_165598f092ac_31 (e : Evidence) :
    applyRule check_165598f092ac_31 e = result check_165598f092ac_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_31.response = .yes :=
  triggered_iff check_165598f092ac_31 e
example : tests check_165598f092ac_31 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十六条（节选）　因物业服务企业的过错，造成共有部分未到维修、更新年限需要维修、更新的，物业服务企业应当承担与其责任相当的费用。
完整前件与应办分支
-/
def check_165598f092ac_36 : Rule :=
  ⟨"因物业服务企业的过错，造成共有部分未到维修、更新年限需要维修、更新的", "物业服务企业应当承担与其责任相当的费用", .duty⟩
theorem rule_165598f092ac_36 (e : Evidence) :
    applyRule check_165598f092ac_36 e = result check_165598f092ac_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_36.response = .yes :=
  triggered_iff check_165598f092ac_36 e
example : tests check_165598f092ac_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第三十九条（节选）　物业管理区域内规划利用停放车辆的车库、车位尚未充分利用的，不得占用业主共有的道路或者其他场地停放车辆。
完整前件与禁止分支
-/
def check_165598f092ac_39 : Rule :=
  ⟨"物业管理区域内规划利用停放车辆的车库、车位尚未充分利用的", "不得占用业主共有的道路或者其他场地停放车辆", .ban⟩
theorem rule_165598f092ac_39 (e : Evidence) :
    applyRule check_165598f092ac_39 e = result check_165598f092ac_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_165598f092ac_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_165598f092ac_39.response = .yes :=
  triggered_iff check_165598f092ac_39 e
example : tests check_165598f092ac_39 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第十七条（节选）　法律、法规和国家另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_b3316b2921b1_17 : Rule :=
  ⟨"法律、法规和国家另有规定的", "从其规定", .referral⟩
theorem rule_b3316b2921b1_17 (e : Evidence) :
    applyRule check_b3316b2921b1_17 e = result check_b3316b2921b1_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3316b2921b1_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3316b2921b1_17.response = .yes :=
  triggered_iff check_b3316b2921b1_17 e
example : tests check_b3316b2921b1_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bb5b3c3993
原文节选
第四十八条（节选）　法律规定的机关和社会组织对污染环境和破坏生态行为，向人民法院提起环境公益诉讼的，负有生态环境保护监督管理职责的部门应当通过提供法律咨询、出具书面意见、协助调查取证等方式给予支持、帮助。
完整前件与应办分支
-/
def check_9caedf8acae3_48 : Rule :=
  ⟨"法律规定的机关和社会组织对污染环境和破坏生态行为，向人民法院提起环境公益诉讼的", "负有生态环境保护监督管理职责的部门应当通过提供法律咨询、出具书面意见、协助调查取证等方式给予支持、帮助", .duty⟩
theorem rule_9caedf8acae3_48 (e : Evidence) :
    applyRule check_9caedf8acae3_48 e = result check_9caedf8acae3_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9caedf8acae3_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9caedf8acae3_48.response = .yes :=
  triggered_iff check_9caedf8acae3_48 e
example : tests check_9caedf8acae3_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十条（节选）　未经验收或者经验收不合格的，不得投入使用。
完整前件与禁止分支
-/
def check_ab2880f1a728_10 : Rule :=
  ⟨"未经验收或者经验收不合格的", "不得投入使用", .ban⟩
theorem rule_ab2880f1a728_10 (e : Evidence) :
    applyRule check_ab2880f1a728_10 e = result check_ab2880f1a728_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab2880f1a728_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab2880f1a728_10.response = .yes :=
  triggered_iff check_ab2880f1a728_10 e
example : tests check_ab2880f1a728_10 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十七条（节选）　确需穿越林区的，电力建设单位应当依法办理采伐手续。
完整前件与应办分支
-/
def check_cde6c0e0527e_17 : Rule :=
  ⟨"确需穿越林区的", "电力建设单位应当依法办理采伐手续", .duty⟩
theorem rule_cde6c0e0527e_17 (e : Evidence) :
    applyRule check_cde6c0e0527e_17 e = result check_cde6c0e0527e_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cde6c0e0527e_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cde6c0e0527e_17.response = .yes :=
  triggered_iff check_cde6c0e0527e_17 e
example : tests check_cde6c0e0527e_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十四条（节选）　已建住宅小区场地资源紧张、无固定停放场所、无电源条件的，可以合理利用周边公共开放空间划设电动自行车集中停放场所，建设电动自行车充电设施。
完整前件与可选分支
-/
def check_780393bb079a_14 : Rule :=
  ⟨"已建住宅小区场地资源紧张、无固定停放场所、无电源条件的", "可以合理利用周边公共开放空间划设电动自行车集中停放场所，建设电动自行车充电设施", .option⟩
theorem rule_780393bb079a_14 (e : Evidence) :
    applyRule check_780393bb079a_14 e = result check_780393bb079a_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_780393bb079a_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_780393bb079a_14.response = .yes :=
  triggered_iff check_780393bb079a_14 e
example : tests check_780393bb079a_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第四条（节选）　从事矿产资源勘查、开采活动的，应当依法取得探矿权、采矿权。
完整前件与应办分支
-/
def check_c3bf56cf6a9a_4 : Rule :=
  ⟨"从事矿产资源勘查、开采活动的", "应当依法取得探矿权、采矿权", .duty⟩
theorem rule_c3bf56cf6a9a_4 (e : Evidence) :
    applyRule check_c3bf56cf6a9a_4 e = result check_c3bf56cf6a9a_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c3bf56cf6a9a_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c3bf56cf6a9a_4.response = .yes :=
  triggered_iff check_c3bf56cf6a9a_4 e
example : tests check_c3bf56cf6a9a_4 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十四条（节选）　开采期间采矿权人发现矿产资源储量发生重大变化的，应当按照规定编制矿产资源储量报告，报送县级以上人民政府自然资源主管部门。
完整前件与应办分支
-/
def check_c3bf56cf6a9a_24 : Rule :=
  ⟨"开采期间采矿权人发现矿产资源储量发生重大变化的", "应当按照规定编制矿产资源储量报告，报送县级以上人民政府自然资源主管部门", .duty⟩
theorem rule_c3bf56cf6a9a_24 (e : Evidence) :
    applyRule check_c3bf56cf6a9a_24 e = result check_c3bf56cf6a9a_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c3bf56cf6a9a_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c3bf56cf6a9a_24.response = .yes :=
  triggered_iff check_c3bf56cf6a9a_24 e
example : tests check_c3bf56cf6a9a_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十八条（节选）　被审计单位对审计机关作出的社会保障资金财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_4cfc2a16b61d_28 : Rule :=
  ⟨"被审计单位对审计机关作出的社会保障资金财务收支的审计决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_4cfc2a16b61d_28 (e : Evidence) :
    applyRule check_4cfc2a16b61d_28 e = result check_4cfc2a16b61d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cfc2a16b61d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cfc2a16b61d_28.response = .yes :=
  triggered_iff check_4cfc2a16b61d_28 e
example : tests check_4cfc2a16b61d_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二条（节选）　法律、行政法规对征信业、企业信息公示等另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_54615066a49c_2 : Rule :=
  ⟨"法律、行政法规对征信业、企业信息公示等另有规定的", "从其规定", .referral⟩
theorem rule_54615066a49c_2 (e : Evidence) :
    applyRule check_54615066a49c_2 e = result check_54615066a49c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54615066a49c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54615066a49c_2.response = .yes :=
  triggered_iff check_54615066a49c_2 e
example : tests check_54615066a49c_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十三条（节选）　公共信用信息提供单位发现公共信用信息错误、遗漏、失效或者发生变更的，应当自发现之日起三个工作日内自行更正，并及时向信用信息共享平台推送更正后的信息。
完整前件与应办分支
-/
def check_54615066a49c_53 : Rule :=
  ⟨"公共信用信息提供单位发现公共信用信息错误、遗漏、失效或者发生变更的", "应当自发现之日起三个工作日内自行更正，并及时向信用信息共享平台推送更正后的信息", .duty⟩
theorem rule_54615066a49c_53 (e : Evidence) :
    applyRule check_54615066a49c_53 e = result check_54615066a49c_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54615066a49c_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54615066a49c_53.response = .yes :=
  triggered_iff check_54615066a49c_53 e
example : tests check_54615066a49c_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第二十六条（节选）　当事人对农牧、林业主管部门和乡（镇）人民政府作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_bc0cb4762cbd_26 : Rule :=
  ⟨"当事人对农牧、林业主管部门和乡（镇）人民政府作出的具体行政行为不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_bc0cb4762cbd_26 (e : Evidence) :
    applyRule check_bc0cb4762cbd_26 e = result check_bc0cb4762cbd_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc0cb4762cbd_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc0cb4762cbd_26.response = .yes :=
  triggered_iff check_bc0cb4762cbd_26 e
example : tests check_bc0cb4762cbd_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门出让、租赁或者划拨土地用于民用建筑的，应当将建设用地规划条件确定的绿色建筑等级和相关技术指标纳入国有建设用地使用权出让合同或者国有建设用地划拨决定书。
完整前件与应办分支
-/
def check_91cf92da8b5d_10 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门出让、租赁或者划拨土地用于民用建筑的", "应当将建设用地规划条件确定的绿色建筑等级和相关技术指标纳入国有建设用地使用权出让合同或者国有建设用地划拨决定书", .duty⟩
theorem rule_91cf92da8b5d_10 (e : Evidence) :
    applyRule check_91cf92da8b5d_10 e = result check_91cf92da8b5d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91cf92da8b5d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91cf92da8b5d_10.response = .yes :=
  triggered_iff check_91cf92da8b5d_10 e
example : tests check_91cf92da8b5d_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十六条（节选）　因公共利益需要，确需提前拆除的，应当向社会公示征求意见，接受社会监督。
完整前件与应办分支
-/
def check_91cf92da8b5d_26 : Rule :=
  ⟨"因公共利益需要，确需提前拆除的", "应当向社会公示征求意见，接受社会监督", .duty⟩
theorem rule_91cf92da8b5d_26 (e : Evidence) :
    applyRule check_91cf92da8b5d_26 e = result check_91cf92da8b5d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91cf92da8b5d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91cf92da8b5d_26.response = .yes :=
  triggered_iff check_91cf92da8b5d_26 e
example : tests check_91cf92da8b5d_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十六条（节选）　有劳动能力的成年子女或者其他亲属要求老年人给予其经济资助的，老年人有权拒绝。
完整前件与行权分支
-/
def check_3a8c87355fcf_16 : Rule :=
  ⟨"有劳动能力的成年子女或者其他亲属要求老年人给予其经济资助的", "老年人有权拒绝", .right⟩
theorem rule_3a8c87355fcf_16 (e : Evidence) :
    applyRule check_3a8c87355fcf_16 e = result check_3a8c87355fcf_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a8c87355fcf_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a8c87355fcf_16.response = .yes :=
  triggered_iff check_3a8c87355fcf_16 e
example : tests check_3a8c87355fcf_16 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第三十五条（节选）　老年人合法权益受到侵害的，可以向其所在地的乡（镇）人民政府、街道办事处和村（居）民委员会申请提供帮助。
完整前件与可选分支
-/
def check_3a8c87355fcf_35 : Rule :=
  ⟨"老年人合法权益受到侵害的", "可以向其所在地的乡（镇）人民政府、街道办事处和村（居）民委员会申请提供帮助", .option⟩
theorem rule_3a8c87355fcf_35 (e : Evidence) :
    applyRule check_3a8c87355fcf_35 e = result check_3a8c87355fcf_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a8c87355fcf_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a8c87355fcf_35.response = .yes :=
  triggered_iff check_3a8c87355fcf_35 e
example : tests check_3a8c87355fcf_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第四十三条（节选）　赡养人、扶养人不履行赡养、扶养义务的，老年人有权通过调解、诉讼要求赡养人、扶养人履行赡养、扶养义务。
完整前件与行权分支
-/
def check_3a8c87355fcf_43 : Rule :=
  ⟨"赡养人、扶养人不履行赡养、扶养义务的", "老年人有权通过调解、诉讼要求赡养人、扶养人履行赡养、扶养义务", .right⟩
theorem rule_3a8c87355fcf_43 (e : Evidence) :
    applyRule check_3a8c87355fcf_43 e = result check_3a8c87355fcf_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a8c87355fcf_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a8c87355fcf_43.response = .yes :=
  triggered_iff check_3a8c87355fcf_43 e
example : tests check_3a8c87355fcf_43 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十二条（节选）　因不动产提出的行政复议申请自行政行为作出之日起超过二十年，其他行政复议申请自行政行为作出之日起超过五年的，行政复议机关不予受理。
完整前件与排除分支
-/
def check_df8f935d28cb_12 : Rule :=
  ⟨"因不动产提出的行政复议申请自行政行为作出之日起超过二十年，其他行政复议申请自行政行为作出之日起超过五年的", "行政复议机关不予受理", .exclusion⟩
theorem rule_df8f935d28cb_12 (e : Evidence) :
    applyRule check_df8f935d28cb_12 e = result check_df8f935d28cb_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_12.response = .yes :=
  triggered_iff check_df8f935d28cb_12 e
example : tests check_df8f935d28cb_12 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第十四条（节选）　经申请人、第三人书面同意的，行政复议机关可以采用电子方式送达行政复议法律文书。
完整前件与可选分支
-/
def check_df8f935d28cb_14 : Rule :=
  ⟨"经申请人、第三人书面同意的", "行政复议机关可以采用电子方式送达行政复议法律文书", .option⟩
theorem rule_df8f935d28cb_14 (e : Evidence) :
    applyRule check_df8f935d28cb_14 e = result check_df8f935d28cb_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_14.response = .yes :=
  triggered_iff check_df8f935d28cb_14 e
example : tests check_df8f935d28cb_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十五条（节选）　行政复议机关受理行政复议申请后发现不符合受理条件的，应当决定驳回申请并说明理由。
完整前件与应办分支
-/
def check_df8f935d28cb_25 : Rule :=
  ⟨"行政复议机关受理行政复议申请后发现不符合受理条件的", "应当决定驳回申请并说明理由", .duty⟩
theorem rule_df8f935d28cb_25 (e : Evidence) :
    applyRule check_df8f935d28cb_25 e = result check_df8f935d28cb_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_25.response = .yes :=
  triggered_iff check_df8f935d28cb_25 e
example : tests check_df8f935d28cb_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十一条（节选）　适用简易程序审理的行政复议案件经行政复议机构的负责人批准依法转为普通程序审理的，应当书面告知当事人。
完整前件与应办分支
-/
def check_df8f935d28cb_31 : Rule :=
  ⟨"适用简易程序审理的行政复议案件经行政复议机构的负责人批准依法转为普通程序审理的", "应当书面告知当事人", .duty⟩
theorem rule_df8f935d28cb_31 (e : Evidence) :
    applyRule check_df8f935d28cb_31 e = result check_df8f935d28cb_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_31.response = .yes :=
  triggered_iff check_df8f935d28cb_31 e
example : tests check_df8f935d28cb_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第三十三条（节选）　行政复议机构认为有必要听证，或者申请人请求听证的，行政复议机构可以组织听证。
完整前件与可选分支
-/
def check_df8f935d28cb_33 : Rule :=
  ⟨"行政复议机构认为有必要听证，或者申请人请求听证的", "行政复议机构可以组织听证", .option⟩
theorem rule_df8f935d28cb_33 (e : Evidence) :
    applyRule check_df8f935d28cb_33 e = result check_df8f935d28cb_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_33.response = .yes :=
  triggered_iff check_df8f935d28cb_33 e
example : tests check_df8f935d28cb_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第四十二条（节选）　行政复议决定作出前，两个或者两个以上申请人中的部分申请人撤回行政复议申请，经行政复议机构审查后准予撤回的，行政复议机构应当就其他申请人未撤回的行政复议申请继续审理。
完整前件与应办分支
-/
def check_df8f935d28cb_42 : Rule :=
  ⟨"行政复议决定作出前，两个或者两个以上申请人中的部分申请人撤回行政复议申请，经行政复议机构审查后准予撤回的", "行政复议机构应当就其他申请人未撤回的行政复议申请继续审理", .duty⟩
theorem rule_df8f935d28cb_42 (e : Evidence) :
    applyRule check_df8f935d28cb_42 e = result check_df8f935d28cb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_42.response = .yes :=
  triggered_iff check_df8f935d28cb_42 e
example : tests check_df8f935d28cb_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十条（节选）　未达成和解、调解协议或者调解书生效前一方反悔的，行政复议机关应当依法及时作出行政复议决定。
完整前件与应办分支
-/
def check_df8f935d28cb_50 : Rule :=
  ⟨"未达成和解、调解协议或者调解书生效前一方反悔的", "行政复议机关应当依法及时作出行政复议决定", .duty⟩
theorem rule_df8f935d28cb_50 (e : Evidence) :
    applyRule check_df8f935d28cb_50 e = result check_df8f935d28cb_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_50.response = .yes :=
  triggered_iff check_df8f935d28cb_50 e
example : tests check_df8f935d28cb_50 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十三条（节选）　行政复议机关拟作出变更、撤销或者部分撤销、确认违法、责令限期履行、确认无效决定的，行政复议机构可以书面建议行政机关限期纠正，促使当事人达成和解或者调解协议。
完整前件与可选分支
-/
def check_df8f935d28cb_53 : Rule :=
  ⟨"行政复议机关拟作出变更、撤销或者部分撤销、确认违法、责令限期履行、确认无效决定的", "行政复议机构可以书面建议行政机关限期纠正，促使当事人达成和解或者调解协议", .option⟩
theorem rule_df8f935d28cb_53 (e : Evidence) :
    applyRule check_df8f935d28cb_53 e = result check_df8f935d28cb_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df8f935d28cb_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df8f935d28cb_53.response = .yes :=
  triggered_iff check_df8f935d28cb_53 e
example : tests check_df8f935d28cb_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十六条（节选）　见义勇为人员及其适龄子女接受学前教育、义务教育的，教育部门应当按照就近入学原则，优先安排其在公办幼儿园、公办学校入园、入学。
完整前件与应办分支
-/
def check_d13b2347e786_26 : Rule :=
  ⟨"见义勇为人员及其适龄子女接受学前教育、义务教育的", "教育部门应当按照就近入学原则，优先安排其在公办幼儿园、公办学校入园、入学", .duty⟩
theorem rule_d13b2347e786_26 (e : Evidence) :
    applyRule check_d13b2347e786_26 e = result check_d13b2347e786_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d13b2347e786_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d13b2347e786_26.response = .yes :=
  triggered_iff check_d13b2347e786_26 e
example : tests check_d13b2347e786_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第二十八条（节选）　见义勇为人员及其近亲属，因见义勇为行为产生法律纠纷请求法律援助、司法救助的，法律援助机构及有关部门应当依法提供法律援助或者司法救助。
完整前件与应办分支
-/
def check_d13b2347e786_28 : Rule :=
  ⟨"见义勇为人员及其近亲属，因见义勇为行为产生法律纠纷请求法律援助、司法救助的", "法律援助机构及有关部门应当依法提供法律援助或者司法救助", .duty⟩
theorem rule_d13b2347e786_28 (e : Evidence) :
    applyRule check_d13b2347e786_28 e = result check_d13b2347e786_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d13b2347e786_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d13b2347e786_28.response = .yes :=
  triggered_iff check_d13b2347e786_28 e
example : tests check_d13b2347e786_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第十四条（节选）　财政监督人员与被监督对象、监督事项有利害关系的，应当回避。
完整前件与应办分支
-/
def check_19302e142b0f_14 : Rule :=
  ⟨"财政监督人员与被监督对象、监督事项有利害关系的", "应当回避", .duty⟩
theorem rule_19302e142b0f_14 (e : Evidence) :
    applyRule check_19302e142b0f_14 e = result check_19302e142b0f_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_19302e142b0f_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_19302e142b0f_14.response = .yes :=
  triggered_iff check_19302e142b0f_14 e
example : tests check_19302e142b0f_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十一条（节选）　产区内已建成的项目，对水、大气、土壤造成污染和对产区保护造成影响的，应当依法限期整改。
完整前件与应办分支
-/
def check_c53e3c463fea_11 : Rule :=
  ⟨"产区内已建成的项目，对水、大气、土壤造成污染和对产区保护造成影响的", "应当依法限期整改", .duty⟩
theorem rule_c53e3c463fea_11 (e : Evidence) :
    applyRule check_c53e3c463fea_11 e = result check_c53e3c463fea_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c53e3c463fea_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c53e3c463fea_11.response = .yes :=
  triggered_iff check_c53e3c463fea_11 e
example : tests check_c53e3c463fea_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第十九条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c53e3c463fea_19 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_c53e3c463fea_19 (e : Evidence) :
    applyRule check_c53e3c463fea_19 e = result check_c53e3c463fea_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c53e3c463fea_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c53e3c463fea_19.response = .yes :=
  triggered_iff check_c53e3c463fea_19 e
example : tests check_c53e3c463fea_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第十五条（节选）　机动车达到报废标准的，不得转籍过户。
完整前件与禁止分支
-/
def check_50e39f718b2e_15 : Rule :=
  ⟨"机动车达到报废标准的", "不得转籍过户", .ban⟩
theorem rule_50e39f718b2e_15 (e : Evidence) :
    applyRule check_50e39f718b2e_15 e = result check_50e39f718b2e_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50e39f718b2e_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50e39f718b2e_15.response = .yes :=
  triggered_iff check_50e39f718b2e_15 e
example : tests check_50e39f718b2e_15 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第二条（节选）　在自治区行政区域内从事道路运输经营以及道路运输相关业务及其管理活动的，适用本条例。
完整前件与适用依据分支
-/
def check_3e211e1dfab8_2 : Rule :=
  ⟨"在自治区行政区域内从事道路运输经营以及道路运输相关业务及其管理活动的", "适用本条例", .referral⟩
theorem rule_3e211e1dfab8_2 (e : Evidence) :
    applyRule check_3e211e1dfab8_2 e = result check_3e211e1dfab8_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e211e1dfab8_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e211e1dfab8_2.response = .yes :=
  triggered_iff check_3e211e1dfab8_2 e
example : tests check_3e211e1dfab8_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第十条（节选）　客运经营者、客运站（场）经营者暂停或者终止经营的，应当在暂停或者终止前三十日内告知原许可机关，并向社会公告。
完整前件与应办分支
-/
def check_3e211e1dfab8_10 : Rule :=
  ⟨"客运经营者、客运站（场）经营者暂停或者终止经营的", "应当在暂停或者终止前三十日内告知原许可机关，并向社会公告", .duty⟩
theorem rule_3e211e1dfab8_10 (e : Evidence) :
    applyRule check_3e211e1dfab8_10 e = result check_3e211e1dfab8_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e211e1dfab8_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e211e1dfab8_10.response = .yes :=
  triggered_iff check_3e211e1dfab8_10 e
example : tests check_3e211e1dfab8_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十条（节选）　印制通信使用的信封的，由自治区邮政管理部门监制。
完整前件与指定办理分支
-/
def check_4014c059d9c5_40 : Rule :=
  ⟨"印制通信使用的信封的", "由自治区邮政管理部门监制", .assignment⟩
theorem rule_4014c059d9c5_40 (e : Evidence) :
    applyRule check_4014c059d9c5_40 e = result check_4014c059d9c5_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4014c059d9c5_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4014c059d9c5_40.response = .yes :=
  triggered_iff check_4014c059d9c5_40 e
example : tests check_4014c059d9c5_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第四十七条（节选）　违反本条例第二十一条第四项规定的，由价格主管部门依法处理。
完整前件与指定办理分支
-/
def check_4014c059d9c5_47 : Rule :=
  ⟨"违反本条例第二十一条第四项规定的", "由价格主管部门依法处理", .assignment⟩
theorem rule_4014c059d9c5_47 (e : Evidence) :
    applyRule check_4014c059d9c5_47 e = result check_4014c059d9c5_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4014c059d9c5_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4014c059d9c5_47.response = .yes :=
  triggered_iff check_4014c059d9c5_47 e
example : tests check_4014c059d9c5_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第十五条（节选）　对土地发生沙化或者沙化程度加重的，收到报告的人民政府应当组织有关部门采取有效措施进行治理。
完整前件与应办分支
-/
def check_e821804081ee_15 : Rule :=
  ⟨"对土地发生沙化或者沙化程度加重的", "收到报告的人民政府应当组织有关部门采取有效措施进行治理", .duty⟩
theorem rule_e821804081ee_15 (e : Evidence) :
    applyRule check_e821804081ee_15 e = result check_e821804081ee_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e821804081ee_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e821804081ee_15.response = .yes :=
  triggered_iff check_e821804081ee_15 e
example : tests check_e821804081ee_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第三条（节选）　非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_a37e4e8b3cfc_3 : Rule :=
  ⟨"非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_a37e4e8b3cfc_3 (e : Evidence) :
    applyRule check_a37e4e8b3cfc_3 e = result check_a37e4e8b3cfc_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a37e4e8b3cfc_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a37e4e8b3cfc_3.response = .yes :=
  triggered_iff check_a37e4e8b3cfc_3 e
example : tests check_a37e4e8b3cfc_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十八条（节选）　食品小销售店销售散装食品的，应当在容器、外包装上清晰标明食品名称、生产日期、保质期以及小销售店的名称、地址、联系方式等内容。
完整前件与应办分支
-/
def check_a1ca83c44c25_18 : Rule :=
  ⟨"食品小销售店销售散装食品的", "应当在容器、外包装上清晰标明食品名称、生产日期、保质期以及小销售店的名称、地址、联系方式等内容", .duty⟩
theorem rule_a1ca83c44c25_18 (e : Evidence) :
    applyRule check_a1ca83c44c25_18 e = result check_a1ca83c44c25_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1ca83c44c25_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1ca83c44c25_18.response = .yes :=
  triggered_iff check_a1ca83c44c25_18 e
example : tests check_a1ca83c44c25_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
