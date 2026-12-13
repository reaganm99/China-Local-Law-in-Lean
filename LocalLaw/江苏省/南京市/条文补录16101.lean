import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十八条（节选）　因保护风景区道路、维护设施需要采砂取土的，应当报经风景区管理机构同意后，在核心景区以外限量挖取。
分句明示条件·完整前件与应办分支
-/
def check_df2e58e35d50_18 : Rule :=
  ⟨"因保护风景区道路、维护设施需要采砂取土的", "应当报经风景区管理机构同意后，在核心景区以外限量挖取", .duty⟩
theorem rule_df2e58e35d50_18 (e : Evidence) :
    applyRule check_df2e58e35d50_18 e = result check_df2e58e35d50_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df2e58e35d50_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df2e58e35d50_18.response = .yes :=
  triggered_iff check_df2e58e35d50_18 e
example : tests check_df2e58e35d50_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第二十八条（节选）　违反本条例规定，依照有关法律、法规，有关部门已经予以处罚的，风景区管理机构不再处罚。
分句明示条件·完整前件与排除分支
-/
def check_df2e58e35d50_28 : Rule :=
  ⟨"违反本条例规定，依照有关法律、法规，有关部门已经予以处罚的", "风景区管理机构不再处罚", .exclusion⟩
theorem rule_df2e58e35d50_28 (e : Evidence) :
    applyRule check_df2e58e35d50_28 e = result check_df2e58e35d50_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df2e58e35d50_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df2e58e35d50_28.response = .yes :=
  triggered_iff check_df2e58e35d50_28 e
example : tests check_df2e58e35d50_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十四条（节选）　发生供水突发事件、公共安全事故，供水单位未依法采取应急措施或者不配合政府采取的供水管制措施，可能严重危及公共安全的，由市人民政府采取必要措施，确保供水等公共设施的安全和正常运行。
分句明示条件·完整前件与指定办理分支
-/
def check_489c86034bc0_44 : Rule :=
  ⟨"发生供水突发事件、公共安全事故，供水单位未依法采取应急措施或者不配合政府采取的供水管制措施，可能严重危及公共安全的", "由市人民政府采取必要措施，确保供水等公共设施的安全和正常运行", .assignment⟩
theorem rule_489c86034bc0_44 (e : Evidence) :
    applyRule check_489c86034bc0_44 e = result check_489c86034bc0_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_489c86034bc0_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_489c86034bc0_44.response = .yes :=
  triggered_iff check_489c86034bc0_44 e
example : tests check_489c86034bc0_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十六条（节选）　建设单位和个人需要挖掘城市道路设施的，应当持建设工程规划许可证和相关的设计图，向城市道路设施行政主管部门提出申请，办理城市道路设施挖掘审批手续，交纳挖掘修复费，向城市道路设施行政主管部门领取城市道路挖掘执照，方可动工；
分句明示条件·完整前件与应办分支
-/
def check_bb4c8abab332_16 : Rule :=
  ⟨"建设单位和个人需要挖掘城市道路设施的", "应当持建设工程规划许可证和相关的设计图，向城市道路设施行政主管部门提出申请，办理城市道路设施挖掘审批手续，交纳挖掘修复费，向城市道路设施行政主管部门领取城市道路挖掘执照，方可动工", .duty⟩
theorem rule_bb4c8abab332_16 (e : Evidence) :
    applyRule check_bb4c8abab332_16 e = result check_bb4c8abab332_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb4c8abab332_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb4c8abab332_16.response = .yes :=
  triggered_iff check_bb4c8abab332_16 e
example : tests check_bb4c8abab332_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第十七条（节选）　确需开挖的，应当经城市道路设施行政主管部门和公安交通管理部门审查同意后，报市人民政府批准，并加收一至三倍的挖掘修复费。
分句明示条件·完整前件与应办分支
-/
def check_bb4c8abab332_17 : Rule :=
  ⟨"确需开挖的", "应当经城市道路设施行政主管部门和公安交通管理部门审查同意后，报市人民政府批准，并加收一至三倍的挖掘修复费", .duty⟩
theorem rule_bb4c8abab332_17 (e : Evidence) :
    applyRule check_bb4c8abab332_17 e = result check_bb4c8abab332_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb4c8abab332_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb4c8abab332_17.response = .yes :=
  triggered_iff check_bb4c8abab332_17 e
example : tests check_bb4c8abab332_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十二条（节选）　对见义勇为人员及其亲属进行恐吓、威胁、侮辱、殴打、诬告、陷害或者打击报复的，依法追究相关人员的法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_7f7dfbdd987e_42 : Rule :=
  ⟨"对见义勇为人员及其亲属进行恐吓、威胁、侮辱、殴打、诬告、陷害或者打击报复的", "依法追究相关人员的法律责任", .referral⟩
theorem rule_7f7dfbdd987e_42 (e : Evidence) :
    applyRule check_7f7dfbdd987e_42 e = result check_7f7dfbdd987e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f7dfbdd987e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f7dfbdd987e_42.response = .yes :=
  triggered_iff check_7f7dfbdd987e_42 e
example : tests check_7f7dfbdd987e_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第二条（节选）　法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_6ccc1caf355f_2 : Rule :=
  ⟨"法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_6ccc1caf355f_2 (e : Evidence) :
    applyRule check_6ccc1caf355f_2 e = result check_6ccc1caf355f_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ccc1caf355f_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ccc1caf355f_2.response = .yes :=
  triggered_iff check_6ccc1caf355f_2 e
example : tests check_6ccc1caf355f_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十五条（节选）　行政机关、学校、医疗机构、儿童福利机构、社区居（村）民委员会等单位及其工作人员违反本条例第四十三条规定，发现未成年人被侵害不予报告，造成严重后果的，由其上级机关或者所在单位对直接责任的主管人员和其他直接责任人员依法予以处分。
分句明示条件·完整前件与指定办理分支
-/
def check_5e2eff7eb2ce_65 : Rule :=
  ⟨"行政机关、学校、医疗机构、儿童福利机构、社区居（村）民委员会等单位及其工作人员违反本条例第四十三条规定，发现未成年人被侵害不予报告，造成严重后果的", "由其上级机关或者所在单位对直接责任的主管人员和其他直接责任人员依法予以处分", .assignment⟩
theorem rule_5e2eff7eb2ce_65 (e : Evidence) :
    applyRule check_5e2eff7eb2ce_65 e = result check_5e2eff7eb2ce_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5e2eff7eb2ce_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5e2eff7eb2ce_65.response = .yes :=
  triggered_iff check_5e2eff7eb2ce_65 e
example : tests check_5e2eff7eb2ce_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第五十三条（节选）　违反本条例规定，在长江岸线保护区、保留区、控制利用区、开发利用区范围内实施禁止行为的，由市、沿江各区人民政府，江北新区管理机构和有关行政主管部门按照《中华人民共和国长江保护法》以及防洪、河道管理、港口管理、环境保护、饮用水水源地保护、湿地保护、自然保护区保护、水生生物保护等法律、法规予以查处。
分句明示条件·完整前件与指定办理分支
-/
def check_44474dc3f795_53 : Rule :=
  ⟨"违反本条例规定，在长江岸线保护区、保留区、控制利用区、开发利用区范围内实施禁止行为的", "由市、沿江各区人民政府，江北新区管理机构和有关行政主管部门按照《中华人民共和国长江保护法》以及防洪、河道管理、港口管理、环境保护、饮用水水源地保护、湿地保护、自然保护区保护、水生生物保护等法律、法规予以查处", .assignment⟩
theorem rule_44474dc3f795_53 (e : Evidence) :
    applyRule check_44474dc3f795_53 e = result check_44474dc3f795_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44474dc3f795_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44474dc3f795_53.response = .yes :=
  triggered_iff check_44474dc3f795_53 e
example : tests check_44474dc3f795_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市防洪堤保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465
原文节选
第十七条（节选）　在市水行政主管部门委托区水行政主管部门维护管理的防洪堤管理范围和保护范围内，从事第十六条第一款、第二款所列工程设施建设的，应当报市水行政主管部门征求区水行政主管部门意见后，按照规定的权限进行审批或者审查。
分句明示条件·完整前件与应办分支
-/
def check_4a06e3ccb353_17 : Rule :=
  ⟨"在市水行政主管部门委托区水行政主管部门维护管理的防洪堤管理范围和保护范围内，从事第十六条第一款、第二款所列工程设施建设的", "应当报市水行政主管部门征求区水行政主管部门意见后，按照规定的权限进行审批或者审查", .duty⟩
theorem rule_4a06e3ccb353_17 (e : Evidence) :
    applyRule check_4a06e3ccb353_17 e = result check_4a06e3ccb353_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a06e3ccb353_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a06e3ccb353_17.response = .yes :=
  triggered_iff check_4a06e3ccb353_17 e
example : tests check_4a06e3ccb353_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第二十九条（节选）　公民、法人和其他组织合理利用代表性项目的，依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_d17ffa001aa2_29 : Rule :=
  ⟨"公民、法人和其他组织合理利用代表性项目的", "依法享受国家和省规定的税收、信贷、行政事业性收费等方面的优惠待遇", .referral⟩
theorem rule_d17ffa001aa2_29 (e : Evidence) :
    applyRule check_d17ffa001aa2_29 e = result check_d17ffa001aa2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d17ffa001aa2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d17ffa001aa2_29.response = .yes :=
  triggered_iff check_d17ffa001aa2_29 e
example : tests check_d17ffa001aa2_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
