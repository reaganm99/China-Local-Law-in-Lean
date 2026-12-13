import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五十六条（节选）　以承包经营以外的合法方式使用国有农用地的国有农场、草场，以及使用国家所有的水域、滩涂等进行农业生产，申请国有农用地的使用权登记的，参照本条例有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_4b6702646b86_56 : Rule :=
  ⟨"以承包经营以外的合法方式使用国有农用地的国有农场、草场，以及使用国家所有的水域、滩涂等进行农业生产，申请国有农用地的使用权登记的", "参照本条例有关规定办理", .referral⟩
theorem rule_4b6702646b86_56 (e : Evidence) :
    applyRule check_4b6702646b86_56 e = result check_4b6702646b86_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_56.response = .yes :=
  triggered_iff check_4b6702646b86_56 e
example : tests check_4b6702646b86_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第六十二条（节选）　因企业合并、分立或者与他人合资、合作经营、作价入股，人民法院、仲裁委员会生效法律文书等导致海域使用权转移，以及依法转让、赠与、继承、受遗赠海域使用权等情形，申请海域使用权转移登记的，申请人应当提供不动产权属证书、海域使用权转移证明材料等。
分句明示条件·完整前件与应办分支
-/
def check_4b6702646b86_62 : Rule :=
  ⟨"因企业合并、分立或者与他人合资、合作经营、作价入股，人民法院、仲裁委员会生效法律文书等导致海域使用权转移，以及依法转让、赠与、继承、受遗赠海域使用权等情形，申请海域使用权转移登记的", "申请人应当提供不动产权属证书、海域使用权转移证明材料等", .duty⟩
theorem rule_4b6702646b86_62 (e : Evidence) :
    applyRule check_4b6702646b86_62 e = result check_4b6702646b86_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_62.response = .yes :=
  triggered_iff check_4b6702646b86_62 e
example : tests check_4b6702646b86_62 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十五条（节选）　不动产权利人、利害关系人认为不动产登记簿记载的事项有错误的，可以申请更正登记，并按国家规定提交申请材料。
分句明示条件·完整前件与可选分支
-/
def check_4b6702646b86_85 : Rule :=
  ⟨"不动产权利人、利害关系人认为不动产登记簿记载的事项有错误的", "可以申请更正登记，并按国家规定提交申请材料", .option⟩
theorem rule_4b6702646b86_85 (e : Evidence) :
    applyRule check_4b6702646b86_85 e = result check_4b6702646b86_85.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_85.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_85.response = .yes :=
  triggered_iff check_4b6702646b86_85 e
example : tests check_4b6702646b86_85 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十六条（节选）　不动产权利人或者利害关系人申请更正登记，不动产登记簿记载的权利人书面同意更正或者有证据证明登记簿记载事项有错误的，不动产登记机构应当予以更正；
分句明示条件·完整前件与应办分支
-/
def check_4b6702646b86_86 : Rule :=
  ⟨"不动产权利人或者利害关系人申请更正登记，不动产登记簿记载的权利人书面同意更正或者有证据证明登记簿记载事项有错误的", "不动产登记机构应当予以更正", .duty⟩
theorem rule_4b6702646b86_86 (e : Evidence) :
    applyRule check_4b6702646b86_86 e = result check_4b6702646b86_86.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_86.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_86.response = .yes :=
  triggered_iff check_4b6702646b86_86 e
example : tests check_4b6702646b86_86 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十七条（节选）　当事人逾期不办理的，不动产登记机构应当在公告十五个工作日后，依法予以更正；
分句明示条件·完整前件与应办分支
-/
def check_4b6702646b86_87 : Rule :=
  ⟨"当事人逾期不办理的", "不动产登记机构应当在公告十五个工作日后，依法予以更正", .duty⟩
theorem rule_4b6702646b86_87 (e : Evidence) :
    applyRule check_4b6702646b86_87 e = result check_4b6702646b86_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_87.response = .yes :=
  triggered_iff check_4b6702646b86_87 e
example : tests check_4b6702646b86_87 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十八条（节选）　利害关系人认为不动产登记簿记载的事项错误，权利人不同意更正的，利害关系人可以申请异议登记。
分句明示条件·完整前件与可选分支
-/
def check_4b6702646b86_88 : Rule :=
  ⟨"利害关系人认为不动产登记簿记载的事项错误，权利人不同意更正的", "利害关系人可以申请异议登记", .option⟩
theorem rule_4b6702646b86_88 (e : Evidence) :
    applyRule check_4b6702646b86_88 e = result check_4b6702646b86_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_88.response = .yes :=
  triggered_iff check_4b6702646b86_88 e
example : tests check_4b6702646b86_88 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零九条（节选）　自然资源已经纳入国务院《不动产登记暂行条例》作为不动产权利登记的，按照国家和本条例不动产登记的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_4b6702646b86_109 : Rule :=
  ⟨"自然资源已经纳入国务院《不动产登记暂行条例》作为不动产权利登记的", "按照国家和本条例不动产登记的有关规定办理", .referral⟩
theorem rule_4b6702646b86_109 (e : Evidence) :
    applyRule check_4b6702646b86_109 e = result check_4b6702646b86_109.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_109.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_109.response = .yes :=
  triggered_iff check_4b6702646b86_109 e
example : tests check_4b6702646b86_109 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第三十六条（节选）　在展览会、推广会、交易会等展会活动中，有证据证明参展方涉嫌侵犯他人专利权或者假冒专利的，专利行政管理部门可以责令其撤展，依法予以处理。
分句明示条件·完整前件与可选分支
-/
def check_7a93a91a588b_36 : Rule :=
  ⟨"在展览会、推广会、交易会等展会活动中，有证据证明参展方涉嫌侵犯他人专利权或者假冒专利的", "专利行政管理部门可以责令其撤展，依法予以处理", .option⟩
theorem rule_7a93a91a588b_36 (e : Evidence) :
    applyRule check_7a93a91a588b_36 e = result check_7a93a91a588b_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a93a91a588b_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a93a91a588b_36.response = .yes :=
  triggered_iff check_7a93a91a588b_36 e
example : tests check_7a93a91a588b_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第二条（节选）　台湾地区的企业、其他经济组织或者个人（以下简称台湾同胞投资者）在本省投资的，适用本条例。
分句明示条件·完整前件与适用依据分支
-/
def check_0ceedc21338d_2 : Rule :=
  ⟨"台湾地区的企业、其他经济组织或者个人（以下简称台湾同胞投资者）在本省投资的", "适用本条例", .referral⟩
theorem rule_0ceedc21338d_2 (e : Evidence) :
    applyRule check_0ceedc21338d_2 e = result check_0ceedc21338d_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ceedc21338d_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ceedc21338d_2.response = .yes :=
  triggered_iff check_0ceedc21338d_2 e
example : tests check_0ceedc21338d_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第二条（节选）　香港特别行政区、澳门特别行政区的企业、其他组织或者个人（以下简称港澳投资者）到本省投资的，适用本条例。
分句明示条件·完整前件与适用依据分支
-/
def check_9387840c209b_2 : Rule :=
  ⟨"香港特别行政区、澳门特别行政区的企业、其他组织或者个人（以下简称港澳投资者）到本省投资的", "适用本条例", .referral⟩
theorem rule_9387840c209b_2 (e : Evidence) :
    applyRule check_9387840c209b_2 e = result check_9387840c209b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9387840c209b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9387840c209b_2.response = .yes :=
  triggered_iff check_9387840c209b_2 e
example : tests check_9387840c209b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第十二条（节选）　法律、法规另有规定或者合同另有约定的，从其规定或者约定。
分句明示条件·完整前件与适用依据分支
-/
def check_b451e5b27fff_12 : Rule :=
  ⟨"法律、法规另有规定或者合同另有约定的", "从其规定或者约定", .referral⟩
theorem rule_b451e5b27fff_12 (e : Evidence) :
    applyRule check_b451e5b27fff_12 e = result check_b451e5b27fff_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b451e5b27fff_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b451e5b27fff_12.response = .yes :=
  triggered_iff check_b451e5b27fff_12 e
example : tests check_b451e5b27fff_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第十七条（节选）　对盗伐、滥伐、毁坏树木的，按照《中华人民共和国森林法》、《城市绿化条例》等法律、法规的有关规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_b451e5b27fff_17 : Rule :=
  ⟨"对盗伐、滥伐、毁坏树木的", "按照《中华人民共和国森林法》、《城市绿化条例》等法律、法规的有关规定处罚", .referral⟩
theorem rule_b451e5b27fff_17 (e : Evidence) :
    applyRule check_b451e5b27fff_17 e = result check_b451e5b27fff_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b451e5b27fff_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b451e5b27fff_17.response = .yes :=
  triggered_iff check_b451e5b27fff_17 e
example : tests check_b451e5b27fff_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十四条（节选）　法律、行政法规规定未经公证的事项不具有法律效力的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_0b7b3c3720a4_24 : Rule :=
  ⟨"法律、行政法规规定未经公证的事项不具有法律效力的", "依照其规定", .referral⟩
theorem rule_0b7b3c3720a4_24 (e : Evidence) :
    applyRule check_0b7b3c3720a4_24 e = result check_0b7b3c3720a4_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b7b3c3720a4_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b7b3c3720a4_24.response = .yes :=
  triggered_iff check_0b7b3c3720a4_24 e
example : tests check_0b7b3c3720a4_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十六条（节选）　国家机关及其工作人员有本条第一款所列行为之一的，由县级以上农村土地承包主管部门责令改正；
分句明示条件·完整前件与指定办理分支
-/
def check_39d80c234802_36 : Rule :=
  ⟨"国家机关及其工作人员有本条第一款所列行为之一的", "由县级以上农村土地承包主管部门责令改正", .assignment⟩
theorem rule_39d80c234802_36 (e : Evidence) :
    applyRule check_39d80c234802_36 e = result check_39d80c234802_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39d80c234802_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39d80c234802_36.response = .yes :=
  triggered_iff check_39d80c234802_36 e
example : tests check_39d80c234802_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十六条（节选）　违反本条例规定，用工单位未向劳务派遣单位按时足额支付被派遣劳动者劳动报酬、社会保险费等费用，致使劳务派遣单位无法向被派遣劳动者足额支付劳动报酬、缴纳社会保险费的，县级以上地方人民政府劳动行政部门应当责令用工单位在其未足额支付费用的范围内向被派遣劳动者支付劳动报酬、向劳务派遣单位支付社会保险费。
分句明示条件·完整前件与应办分支
-/
def check_8878110c6bcf_56 : Rule :=
  ⟨"违反本条例规定，用工单位未向劳务派遣单位按时足额支付被派遣劳动者劳动报酬、社会保险费等费用，致使劳务派遣单位无法向被派遣劳动者足额支付劳动报酬、缴纳社会保险费的", "县级以上地方人民政府劳动行政部门应当责令用工单位在其未足额支付费用的范围内向被派遣劳动者支付劳动报酬、向劳务派遣单位支付社会保险费", .duty⟩
theorem rule_8878110c6bcf_56 (e : Evidence) :
    applyRule check_8878110c6bcf_56 e = result check_8878110c6bcf_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8878110c6bcf_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8878110c6bcf_56.response = .yes :=
  triggered_iff check_8878110c6bcf_56 e
example : tests check_8878110c6bcf_56 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第七十一条（节选）　侵占、挪用医疗保障基金的，由医疗保障等行政部门依法责令追回；
分句明示条件·完整前件与指定办理分支
-/
def check_270edf5e71bd_71 : Rule :=
  ⟨"侵占、挪用医疗保障基金的", "由医疗保障等行政部门依法责令追回", .assignment⟩
theorem rule_270edf5e71bd_71 (e : Evidence) :
    applyRule check_270edf5e71bd_71 e = result check_270edf5e71bd_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_270edf5e71bd_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_270edf5e71bd_71.response = .yes :=
  triggered_iff check_270edf5e71bd_71 e
example : tests check_270edf5e71bd_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第十七条（节选）　患者死亡或者无法自主表达意愿的，其近亲属有权查阅、复制其病历资料。
分句明示条件·完整前件与行权分支
-/
def check_140d761491b5_17 : Rule :=
  ⟨"患者死亡或者无法自主表达意愿的", "其近亲属有权查阅、复制其病历资料", .right⟩
theorem rule_140d761491b5_17 (e : Evidence) :
    applyRule check_140d761491b5_17 e = result check_140d761491b5_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_140d761491b5_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_140d761491b5_17.response = .yes :=
  triggered_iff check_140d761491b5_17 e
example : tests check_140d761491b5_17 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第六十一条（节选）　人民调解员在医疗纠纷调解工作中违反人民调解法律、法规规定的，由医疗纠纷人民调解委员会给予批评教育、责令改正，情节严重的予以解聘。
分句明示条件·完整前件与指定办理分支
-/
def check_140d761491b5_61 : Rule :=
  ⟨"人民调解员在医疗纠纷调解工作中违反人民调解法律、法规规定的", "由医疗纠纷人民调解委员会给予批评教育、责令改正，情节严重的予以解聘", .assignment⟩
theorem rule_140d761491b5_61 (e : Evidence) :
    applyRule check_140d761491b5_61 e = result check_140d761491b5_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_140d761491b5_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_140d761491b5_61.response = .yes :=
  triggered_iff check_140d761491b5_61 e
example : tests check_140d761491b5_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十二条（节选）　申请从事的司法鉴定业务涉及相关行业特殊资质要求的，申请人还应当具备相应的资质。
分句明示条件·完整前件与应办分支
-/
def check_8fa0cd95c18d_12 : Rule :=
  ⟨"申请从事的司法鉴定业务涉及相关行业特殊资质要求的", "申请人还应当具备相应的资质", .duty⟩
theorem rule_8fa0cd95c18d_12 (e : Evidence) :
    applyRule check_8fa0cd95c18d_12 e = result check_8fa0cd95c18d_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fa0cd95c18d_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fa0cd95c18d_12.response = .yes :=
  triggered_iff check_8fa0cd95c18d_12 e
example : tests check_8fa0cd95c18d_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第十五条（节选）　鉴定人和鉴定机构申请变更登记司法鉴定业务范围的，依照本条例第十条、第十一条、第十二条、第十三条规定执行；
分句明示条件·完整前件与适用依据分支
-/
def check_8fa0cd95c18d_15 : Rule :=
  ⟨"鉴定人和鉴定机构申请变更登记司法鉴定业务范围的", "依照本条例第十条、第十一条、第十二条、第十三条规定执行", .referral⟩
theorem rule_8fa0cd95c18d_15 (e : Evidence) :
    applyRule check_8fa0cd95c18d_15 e = result check_8fa0cd95c18d_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fa0cd95c18d_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fa0cd95c18d_15.response = .yes :=
  triggered_iff check_8fa0cd95c18d_15 e
example : tests check_8fa0cd95c18d_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第五十一条（节选）　鉴定人或者鉴定机构提供虚假证明文件、采取其他欺诈手段骗取登记，或者出具虚假鉴定、指使鉴定人作虚假鉴定受到行政处罚的，由省司法行政部门将其列入省公共信用信息系统。
分句明示条件·完整前件与指定办理分支
-/
def check_8fa0cd95c18d_51 : Rule :=
  ⟨"鉴定人或者鉴定机构提供虚假证明文件、采取其他欺诈手段骗取登记，或者出具虚假鉴定、指使鉴定人作虚假鉴定受到行政处罚的", "由省司法行政部门将其列入省公共信用信息系统", .assignment⟩
theorem rule_8fa0cd95c18d_51 (e : Evidence) :
    applyRule check_8fa0cd95c18d_51 e = result check_8fa0cd95c18d_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fa0cd95c18d_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fa0cd95c18d_51.response = .yes :=
  triggered_iff check_8fa0cd95c18d_51 e
example : tests check_8fa0cd95c18d_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十二条（节选）　经审查，认为规范性文件不存在本条例第二十八条规定的情形，但是存在可能造成理解歧义、执行不当等问题的，备案审查工作机构可以向制定机关或者其办事机构、工作部门提出有关意见建议。
分句明示条件·完整前件与可选分支
-/
def check_9e5d8d8cfb92_42 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第二十八条规定的情形，但是存在可能造成理解歧义、执行不当等问题的", "备案审查工作机构可以向制定机关或者其办事机构、工作部门提出有关意见建议", .option⟩
theorem rule_9e5d8d8cfb92_42 (e : Evidence) :
    applyRule check_9e5d8d8cfb92_42 e = result check_9e5d8d8cfb92_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e5d8d8cfb92_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e5d8d8cfb92_42.response = .yes :=
  triggered_iff check_9e5d8d8cfb92_42 e
example : tests check_9e5d8d8cfb92_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二条（节选）　对生活垃圾、建筑垃圾、医疗废物、船舶垃圾等固体废物污染环境的防治，法律、法规另有规定的，还应当依照其规定执行。
分句明示条件·完整前件与应办分支
-/
def check_b3896a6eb331_2 : Rule :=
  ⟨"对生活垃圾、建筑垃圾、医疗废物、船舶垃圾等固体废物污染环境的防治，法律、法规另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_b3896a6eb331_2 (e : Evidence) :
    applyRule check_b3896a6eb331_2 e = result check_b3896a6eb331_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b3896a6eb331_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b3896a6eb331_2.response = .yes :=
  triggered_iff check_b3896a6eb331_2 e
example : tests check_b3896a6eb331_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十九条（节选）　经批准的建设项目需要使用国有建设用地的，建设单位应当持法律、行政法规规定的有关文件，向有批准权的自然资源主管部门提出建设用地申请，经自然资源主管部门审查，报本级人民政府批准。
分句明示条件·完整前件与应办分支
-/
def check_9ab3ca9b6267_49 : Rule :=
  ⟨"经批准的建设项目需要使用国有建设用地的", "建设单位应当持法律、行政法规规定的有关文件，向有批准权的自然资源主管部门提出建设用地申请，经自然资源主管部门审查，报本级人民政府批准", .duty⟩
theorem rule_9ab3ca9b6267_49 (e : Evidence) :
    applyRule check_9ab3ca9b6267_49 e = result check_9ab3ca9b6267_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ab3ca9b6267_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ab3ca9b6267_49.response = .yes :=
  triggered_iff check_9ab3ca9b6267_49 e
example : tests check_9ab3ca9b6267_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五十九条（节选）　医务室、门诊部和诊所等其他基层医疗卫生机构开展基本医疗、通过政府购买服务方式提供公共卫生等基层卫生服务的，按照本条例有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_cbe0ac9e59a3_59 : Rule :=
  ⟨"医务室、门诊部和诊所等其他基层医疗卫生机构开展基本医疗、通过政府购买服务方式提供公共卫生等基层卫生服务的", "按照本条例有关规定执行", .referral⟩
theorem rule_cbe0ac9e59a3_59 (e : Evidence) :
    applyRule check_cbe0ac9e59a3_59 e = result check_cbe0ac9e59a3_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbe0ac9e59a3_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbe0ac9e59a3_59.response = .yes :=
  triggered_iff check_cbe0ac9e59a3_59 e
example : tests check_cbe0ac9e59a3_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_003a0d56f5bc_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_003a0d56f5bc_2 (e : Evidence) :
    applyRule check_003a0d56f5bc_2 e = result check_003a0d56f5bc_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_003a0d56f5bc_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_003a0d56f5bc_2.response = .yes :=
  triggered_iff check_003a0d56f5bc_2 e
example : tests check_003a0d56f5bc_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第十六条（节选）　国家对建筑施工等劳动密集型行业在设立安全生产管理机构或者配备专职安全生产管理人员方面另有规定的，按照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_003a0d56f5bc_16 : Rule :=
  ⟨"国家对建筑施工等劳动密集型行业在设立安全生产管理机构或者配备专职安全生产管理人员方面另有规定的", "按照其规定执行", .referral⟩
theorem rule_003a0d56f5bc_16 (e : Evidence) :
    applyRule check_003a0d56f5bc_16 e = result check_003a0d56f5bc_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_003a0d56f5bc_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_003a0d56f5bc_16.response = .yes :=
  triggered_iff check_003a0d56f5bc_16 e
example : tests check_003a0d56f5bc_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第九条（节选）　基层工会具备《中华人民共和国民法典》规定的法人条件的，根据《工会法》及《中国工会章程》的规定，经县级以上总工会审查登记后，依法取得《工会法人资格证书》，依法独立享有民事权利，承担民事义务。
分句明示条件·完整前件与适用依据分支
-/
def check_7c677d2a6b44_9 : Rule :=
  ⟨"基层工会具备《中华人民共和国民法典》规定的法人条件的", "根据《工会法》及《中国工会章程》的规定，经县级以上总工会审查登记后，依法取得《工会法人资格证书》，依法独立享有民事权利，承担民事义务", .referral⟩
theorem rule_7c677d2a6b44_9 (e : Evidence) :
    applyRule check_7c677d2a6b44_9 e = result check_7c677d2a6b44_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c677d2a6b44_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c677d2a6b44_9.response = .yes :=
  triggered_iff check_7c677d2a6b44_9 e
example : tests check_7c677d2a6b44_9 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十一条（节选）　违反《工会法》和本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位、免除职务、降低职级，进行打击报复的，由人力资源社会保障部门责令改正、恢复原工作；
分句明示条件·完整前件与指定办理分支
-/
def check_7c677d2a6b44_41 : Rule :=
  ⟨"违反《工会法》和本办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位、免除职务、降低职级，进行打击报复的", "由人力资源社会保障部门责令改正、恢复原工作", .assignment⟩
theorem rule_7c677d2a6b44_41 (e : Evidence) :
    applyRule check_7c677d2a6b44_41 e = result check_7c677d2a6b44_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c677d2a6b44_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c677d2a6b44_41.response = .yes :=
  triggered_iff check_7c677d2a6b44_41 e
example : tests check_7c677d2a6b44_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第六十条（节选）　市场监督管理部门、广告审查机关在广告管理活动中发现广告主、广告经营者、广告发布者或者广告代言人等其他广告参与者在广告活动中违反本条例规定，涉嫌构成犯罪，依法需要追究刑事责任的，应当移送公安机关。
分句明示条件·完整前件与应办分支
-/
def check_48cf6f57df5d_60 : Rule :=
  ⟨"市场监督管理部门、广告审查机关在广告管理活动中发现广告主、广告经营者、广告发布者或者广告代言人等其他广告参与者在广告活动中违反本条例规定，涉嫌构成犯罪，依法需要追究刑事责任的", "应当移送公安机关", .duty⟩
theorem rule_48cf6f57df5d_60 (e : Evidence) :
    applyRule check_48cf6f57df5d_60 e = result check_48cf6f57df5d_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48cf6f57df5d_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48cf6f57df5d_60.response = .yes :=
  triggered_iff check_48cf6f57df5d_60 e
example : tests check_48cf6f57df5d_60 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十九条（节选）　违反本条例第二十六条第二款规定，利用志愿服务标志进行非法活动、营利性活动以及其他与志愿服务无关的活动的，由公安机关或者民政、市场监督管理等部门按照各自职责依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_1baaeea07f40_49 : Rule :=
  ⟨"违反本条例第二十六条第二款规定，利用志愿服务标志进行非法活动、营利性活动以及其他与志愿服务无关的活动的", "由公安机关或者民政、市场监督管理等部门按照各自职责依法查处", .assignment⟩
theorem rule_1baaeea07f40_49 (e : Evidence) :
    applyRule check_1baaeea07f40_49 e = result check_1baaeea07f40_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1baaeea07f40_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1baaeea07f40_49.response = .yes :=
  triggered_iff check_1baaeea07f40_49 e
example : tests check_1baaeea07f40_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二条（节选）　涉及广播电视的无线电管理，法律、行政法规另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_e2af60b177f9_2 : Rule :=
  ⟨"涉及广播电视的无线电管理，法律、行政法规另有规定的", "依照其规定执行", .referral⟩
theorem rule_e2af60b177f9_2 (e : Evidence) :
    applyRule check_e2af60b177f9_2 e = result check_e2af60b177f9_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2af60b177f9_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2af60b177f9_2.response = .yes :=
  triggered_iff check_e2af60b177f9_2 e
example : tests check_e2af60b177f9_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第六条（节选）　有关行业领域的检验检测活动监督管理职责不明确的，由县级以上地方人民政府按照业务相近的原则确定监督管理部门。
分句明示条件·完整前件与指定办理分支
-/
def check_b8e7e3acf88d_6 : Rule :=
  ⟨"有关行业领域的检验检测活动监督管理职责不明确的", "由县级以上地方人民政府按照业务相近的原则确定监督管理部门", .assignment⟩
theorem rule_b8e7e3acf88d_6 (e : Evidence) :
    applyRule check_b8e7e3acf88d_6 e = result check_b8e7e3acf88d_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8e7e3acf88d_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8e7e3acf88d_6.response = .yes :=
  triggered_iff check_b8e7e3acf88d_6 e
example : tests check_b8e7e3acf88d_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十九条（节选）　海岸工程、海洋工程建设项目在建设、运行过程中，产生不符合经审批的生态环境影响报告书、生态环境影响报告表的情形的，建设单位应当根据实际情况停止建设或者运行，主动组织生态环境影响的后评价，采取改进措施，并报原生态环境影响报告书、生态环境影响报告表审批部门和建设项目审批部门备案；
分句明示条件·完整前件与应办分支
-/
def check_aed9ba28e3b9_29 : Rule :=
  ⟨"海岸工程、海洋工程建设项目在建设、运行过程中，产生不符合经审批的生态环境影响报告书、生态环境影响报告表的情形的", "建设单位应当根据实际情况停止建设或者运行，主动组织生态环境影响的后评价，采取改进措施，并报原生态环境影响报告书、生态环境影响报告表审批部门和建设项目审批部门备案", .duty⟩
theorem rule_aed9ba28e3b9_29 (e : Evidence) :
    applyRule check_aed9ba28e3b9_29 e = result check_aed9ba28e3b9_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aed9ba28e3b9_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aed9ba28e3b9_29.response = .yes :=
  triggered_iff check_aed9ba28e3b9_29 e
example : tests check_aed9ba28e3b9_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十四条（节选）　前期物业费由物业买受人按照房屋买卖合同约定的标准承担，房屋买卖合同未约定的，由建设单位承担。
分句明示条件·完整前件与指定办理分支
-/
def check_4ba1afce5484_34 : Rule :=
  ⟨"前期物业费由物业买受人按照房屋买卖合同约定的标准承担，房屋买卖合同未约定的", "由建设单位承担", .assignment⟩
theorem rule_4ba1afce5484_34 (e : Evidence) :
    applyRule check_4ba1afce5484_34 e = result check_4ba1afce5484_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ba1afce5484_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ba1afce5484_34.response = .yes :=
  triggered_iff check_4ba1afce5484_34 e
example : tests check_4ba1afce5484_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第九十四条（节选）　其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等物业服务的，适用本条例有关物业服务企业的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_4ba1afce5484_94 : Rule :=
  ⟨"其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等物业服务的", "适用本条例有关物业服务企业的规定", .referral⟩
theorem rule_4ba1afce5484_94 (e : Evidence) :
    applyRule check_4ba1afce5484_94 e = result check_4ba1afce5484_94.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ba1afce5484_94.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ba1afce5484_94.response = .yes :=
  triggered_iff check_4ba1afce5484_94 e
example : tests check_4ba1afce5484_94 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十二条（节选）　二次供水设施没有实际管理单位或者管理单位不明确的，由所在地县（市、区）人民政府确定管理单位。
分句明示条件·完整前件与指定办理分支
-/
def check_9ee561c83228_12 : Rule :=
  ⟨"二次供水设施没有实际管理单位或者管理单位不明确的", "由所在地县（市、区）人民政府确定管理单位", .assignment⟩
theorem rule_9ee561c83228_12 (e : Evidence) :
    applyRule check_9ee561c83228_12 e = result check_9ee561c83228_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ee561c83228_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ee561c83228_12.response = .yes :=
  triggered_iff check_9ee561c83228_12 e
example : tests check_9ee561c83228_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十六条（节选）　负有知识产权管理职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害社会公共利益和第三方合法权益的，可以依法从轻、减轻处罚。
分句明示条件·完整前件与可选分支
-/
def check_62f02681b3e1_66 : Rule :=
  ⟨"负有知识产权管理职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害社会公共利益和第三方合法权益的", "可以依法从轻、减轻处罚", .option⟩
theorem rule_62f02681b3e1_66 (e : Evidence) :
    applyRule check_62f02681b3e1_66 e = result check_62f02681b3e1_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62f02681b3e1_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62f02681b3e1_66.response = .yes :=
  triggered_iff check_62f02681b3e1_66 e
example : tests check_62f02681b3e1_66 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十八条（节选）　公民为维护社会治安，保护国家、集体财产和人民生命财产，同违法犯罪行为作斗争而壮烈牺牲的，由省人民政府依照《革命烈士褒扬条例》授予革命烈士称号，并根据有关规定对其家属迸行抚恤。
分句明示条件·完整前件与指定办理分支
-/
def check_04dab6aed38c_28 : Rule :=
  ⟨"公民为维护社会治安，保护国家、集体财产和人民生命财产，同违法犯罪行为作斗争而壮烈牺牲的", "由省人民政府依照《革命烈士褒扬条例》授予革命烈士称号，并根据有关规定对其家属迸行抚恤", .assignment⟩
theorem rule_04dab6aed38c_28 (e : Evidence) :
    applyRule check_04dab6aed38c_28 e = result check_04dab6aed38c_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_04dab6aed38c_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_04dab6aed38c_28.response = .yes :=
  triggered_iff check_04dab6aed38c_28 e
example : tests check_04dab6aed38c_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第四十八条（节选）　申请者在申请品种审定过程中有欺骗、贿赂等不正当行为的，记入信用记录，三年内不受理其申请。
分句明示条件·完整前件与排除分支
-/
def check_29db3561825c_48 : Rule :=
  ⟨"申请者在申请品种审定过程中有欺骗、贿赂等不正当行为的", "记入信用记录，三年内不受理其申请", .exclusion⟩
theorem rule_29db3561825c_48 (e : Evidence) :
    applyRule check_29db3561825c_48 e = result check_29db3561825c_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29db3561825c_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29db3561825c_48.response = .yes :=
  triggered_iff check_29db3561825c_48 e
example : tests check_29db3561825c_48 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十九条（节选）　国家机关工作人员参与或者支持迷信活动的，由其所在单位或者上级机关给予批评教育或者行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_612dcd9a0340_39 : Rule :=
  ⟨"国家机关工作人员参与或者支持迷信活动的", "由其所在单位或者上级机关给予批评教育或者行政处分", .assignment⟩
theorem rule_612dcd9a0340_39 (e : Evidence) :
    applyRule check_612dcd9a0340_39 e = result check_612dcd9a0340_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_612dcd9a0340_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_612dcd9a0340_39.response = .yes :=
  triggered_iff check_612dcd9a0340_39 e
example : tests check_612dcd9a0340_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第三十七条（节选）　拒绝、阻碍艾滋病防治监督人员执行公务，违反治安管理法律法规的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_bad29c58b597_37 : Rule :=
  ⟨"拒绝、阻碍艾滋病防治监督人员执行公务，违反治安管理法律法规的", "由公安机关依法查处", .assignment⟩
theorem rule_bad29c58b597_37 (e : Evidence) :
    applyRule check_bad29c58b597_37 e = result check_bad29c58b597_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bad29c58b597_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bad29c58b597_37.response = .yes :=
  triggered_iff check_bad29c58b597_37 e
example : tests check_bad29c58b597_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十九条（节选）　在处理交通事故、查处道路交通安全违法行为时，涉及车辆类型和驾驶证、行驶证、号牌真伪的，由公安机关交通管理部门认定。
分句明示条件·完整前件与指定办理分支
-/
def check_ea992f929534_29 : Rule :=
  ⟨"在处理交通事故、查处道路交通安全违法行为时，涉及车辆类型和驾驶证、行驶证、号牌真伪的", "由公安机关交通管理部门认定", .assignment⟩
theorem rule_ea992f929534_29 (e : Evidence) :
    applyRule check_ea992f929534_29 e = result check_ea992f929534_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea992f929534_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea992f929534_29.response = .yes :=
  triggered_iff check_ea992f929534_29 e
example : tests check_ea992f929534_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第七条（节选）　因让行或者参与救护患者导致违反交通规则的，公安机关核实后不予行政处罚。
分句明示条件·完整前件与排除分支
-/
def check_5104edbc44a2_7 : Rule :=
  ⟨"因让行或者参与救护患者导致违反交通规则的", "公安机关核实后不予行政处罚", .exclusion⟩
theorem rule_5104edbc44a2_7 (e : Evidence) :
    applyRule check_5104edbc44a2_7 e = result check_5104edbc44a2_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5104edbc44a2_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5104edbc44a2_7.response = .yes :=
  triggered_iff check_5104edbc44a2_7 e
example : tests check_5104edbc44a2_7 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十九条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_e484e80ff537_29 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_e484e80ff537_29 (e : Evidence) :
    applyRule check_e484e80ff537_29 e = result check_e484e80ff537_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e484e80ff537_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e484e80ff537_29.response = .yes :=
  triggered_iff check_e484e80ff537_29 e
example : tests check_e484e80ff537_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第四十九条（节选）　食品小作坊和食品摊贩隐瞒、谎报、缓报食品安全事故或者隐匿、伪造、毁灭有关证据的，由有关主管部门按照各自职责分工责令停产停业；
分句明示条件·完整前件与指定办理分支
-/
def check_2a254412145f_49 : Rule :=
  ⟨"食品小作坊和食品摊贩隐瞒、谎报、缓报食品安全事故或者隐匿、伪造、毁灭有关证据的", "由有关主管部门按照各自职责分工责令停产停业", .assignment⟩
theorem rule_2a254412145f_49 (e : Evidence) :
    applyRule check_2a254412145f_49 e = result check_2a254412145f_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a254412145f_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a254412145f_49.response = .yes :=
  triggered_iff check_2a254412145f_49 e
example : tests check_2a254412145f_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
