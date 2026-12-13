import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十九条（节选）　个体工商户和私营企业违反法律、法规规定的，按有关法律、法规规定处理。
完整前件与适用依据分支
-/
def check_0ba4a75d5e8c_29 : Rule :=
  ⟨"个体工商户和私营企业违反法律、法规规定的", "按有关法律、法规规定处理", .referral⟩
theorem rule_0ba4a75d5e8c_29 (e : Evidence) :
    applyRule check_0ba4a75d5e8c_29 e = result check_0ba4a75d5e8c_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ba4a75d5e8c_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ba4a75d5e8c_29.response = .yes :=
  triggered_iff check_0ba4a75d5e8c_29 e
example : tests check_0ba4a75d5e8c_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第五十七条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_c42008274b45_57 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_c42008274b45_57 (e : Evidence) :
    applyRule check_c42008274b45_57 e = result check_c42008274b45_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c42008274b45_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c42008274b45_57.response = .yes :=
  triggered_iff check_c42008274b45_57 e
example : tests check_c42008274b45_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第三十三条（节选）　在历史文化名镇、名村、名街保护范围内进行建设需要申请用地的，应当向建设项目所在地县级人民政府规划（建设）行政主管部门申请办理建设用地规划许可证后，方可向土地行政主管部门办理相关手续。
完整前件与应办分支
-/
def check_de6d0d43c97f_33 : Rule :=
  ⟨"在历史文化名镇、名村、名街保护范围内进行建设需要申请用地的", "应当向建设项目所在地县级人民政府规划（建设）行政主管部门申请办理建设用地规划许可证后，方可向土地行政主管部门办理相关手续", .duty⟩
theorem rule_de6d0d43c97f_33 (e : Evidence) :
    applyRule check_de6d0d43c97f_33 e = result check_de6d0d43c97f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de6d0d43c97f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de6d0d43c97f_33.response = .yes :=
  triggered_iff check_de6d0d43c97f_33 e
example : tests check_de6d0d43c97f_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第十二条（节选）　古茶树权属明确的，由所有权人承担具体养护责任。
完整前件与指定办理分支
-/
def check_7728ff36266a_12 : Rule :=
  ⟨"古茶树权属明确的", "由所有权人承担具体养护责任", .assignment⟩
theorem rule_7728ff36266a_12 (e : Evidence) :
    applyRule check_7728ff36266a_12 e = result check_7728ff36266a_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7728ff36266a_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7728ff36266a_12.response = .yes :=
  triggered_iff check_7728ff36266a_12 e
example : tests check_7728ff36266a_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省各级人民代表大会代表资格审查办法》
https://flk.npc.gov.cn/detail?id=ff808181983199e801984055af225cc2
原文节选
第七条（节选）　代表资格审查委员会对当选代表资格有异议的或者人民群众反映当选代表是违法选举产生的，由代表资格审查委员会组织进行调查，并提出对被调查代表资格的审查报告。
完整前件与指定办理分支
-/
def check_123ccfc81673_7 : Rule :=
  ⟨"代表资格审查委员会对当选代表资格有异议的或者人民群众反映当选代表是违法选举产生的", "由代表资格审查委员会组织进行调查，并提出对被调查代表资格的审查报告", .assignment⟩
theorem rule_123ccfc81673_7 (e : Evidence) :
    applyRule check_123ccfc81673_7 e = result check_123ccfc81673_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_123ccfc81673_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_123ccfc81673_7.response = .yes :=
  triggered_iff check_123ccfc81673_7 e
example : tests check_123ccfc81673_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第二十六条（节选）　在城市、镇规划区内因建设项目施工或者地质勘查需要临时使用土地的，应当依法取得临时建设用地规划许可证后，向国土资源行政主管部门申请办理临时用地审批手续。
完整前件与应办分支
-/
def check_bba0e05a6b9b_26 : Rule :=
  ⟨"在城市、镇规划区内因建设项目施工或者地质勘查需要临时使用土地的", "应当依法取得临时建设用地规划许可证后，向国土资源行政主管部门申请办理临时用地审批手续", .duty⟩
theorem rule_bba0e05a6b9b_26 (e : Evidence) :
    applyRule check_bba0e05a6b9b_26 e = result check_bba0e05a6b9b_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bba0e05a6b9b_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bba0e05a6b9b_26.response = .yes :=
  triggered_iff check_bba0e05a6b9b_26 e
example : tests check_bba0e05a6b9b_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第三十九条（节选）　擅自调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员或者停止其工作的，由行为人所在单位或者上级机关予以纠正，并给予处分。
完整前件与指定办理分支
-/
def check_b17795a7fa49_39 : Rule :=
  ⟨"擅自调整、变更村民委员会成员候选人，或者指定、委派、撤换村民委员会成员或者停止其工作的", "由行为人所在单位或者上级机关予以纠正，并给予处分", .assignment⟩
theorem rule_b17795a7fa49_39 (e : Evidence) :
    applyRule check_b17795a7fa49_39 e = result check_b17795a7fa49_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b17795a7fa49_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b17795a7fa49_39.response = .yes :=
  triggered_iff check_b17795a7fa49_39 e
example : tests check_b17795a7fa49_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第三十四条（节选）　民族乡根据法定程序撤乡建镇的，按照本条例继续享受民族乡的待遇。
完整前件与适用依据分支
-/
def check_31b103bfedbe_34 : Rule :=
  ⟨"民族乡根据法定程序撤乡建镇的", "按照本条例继续享受民族乡的待遇", .referral⟩
theorem rule_31b103bfedbe_34 (e : Evidence) :
    applyRule check_31b103bfedbe_34 e = result check_31b103bfedbe_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31b103bfedbe_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31b103bfedbe_34.response = .yes :=
  triggered_iff check_31b103bfedbe_34 e
example : tests check_31b103bfedbe_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第三十五条（节选）　国家机关及其工作人员违反本条例规定，不依法履行职责的，参照《云南省实施〈中华人民共和国民族区域自治法〉办法》的有关规定处理。
完整前件与适用依据分支
-/
def check_31b103bfedbe_35 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不依法履行职责的", "参照《云南省实施〈中华人民共和国民族区域自治法〉办法》的有关规定处理", .referral⟩
theorem rule_31b103bfedbe_35 (e : Evidence) :
    applyRule check_31b103bfedbe_35 e = result check_31b103bfedbe_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31b103bfedbe_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31b103bfedbe_35.response = .yes :=
  triggered_iff check_31b103bfedbe_35 e
example : tests check_31b103bfedbe_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十九条（节选）　申请事项已经办结，申请人以同一事项、理由和证据再次申请法律援助的，法律援助机构不予受理。
完整前件与排除分支
-/
def check_88ed7bdd31cf_19 : Rule :=
  ⟨"申请事项已经办结，申请人以同一事项、理由和证据再次申请法律援助的", "法律援助机构不予受理", .exclusion⟩
theorem rule_88ed7bdd31cf_19 (e : Evidence) :
    applyRule check_88ed7bdd31cf_19 e = result check_88ed7bdd31cf_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88ed7bdd31cf_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88ed7bdd31cf_19.response = .yes :=
  triggered_iff check_88ed7bdd31cf_19 e
example : tests check_88ed7bdd31cf_19 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第三十条（节选）　抵押人到期未能清偿债务或者在抵押期间宣告解散、破产的，抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产，并享有优先受偿权。
完整前件与行权分支
-/
def check_6f9021159113_30 : Rule :=
  ⟨"抵押人到期未能清偿债务或者在抵押期间宣告解散、破产的", "抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产，并享有优先受偿权", .right⟩
theorem rule_6f9021159113_30 (e : Evidence) :
    applyRule check_6f9021159113_30 e = result check_6f9021159113_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f9021159113_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f9021159113_30.response = .yes :=
  triggered_iff check_6f9021159113_30 e
example : tests check_6f9021159113_30 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第七条（节选）　对统计工作做出重要贡献，或者抵制和举报统计违法行为表现突出的，由人民政府或者有关部门及企业事业单位和其他组织给予表彰和奖励。
完整前件与指定办理分支
-/
def check_db7f0d5d78cf_7 : Rule :=
  ⟨"对统计工作做出重要贡献，或者抵制和举报统计违法行为表现突出的", "由人民政府或者有关部门及企业事业单位和其他组织给予表彰和奖励", .assignment⟩
theorem rule_db7f0d5d78cf_7 (e : Evidence) :
    applyRule check_db7f0d5d78cf_7 e = result check_db7f0d5d78cf_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db7f0d5d78cf_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db7f0d5d78cf_7.response = .yes :=
  triggered_iff check_db7f0d5d78cf_7 e
example : tests check_db7f0d5d78cf_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十三条（节选）　我国与相关国家签订协议有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3448b42a8954_23 : Rule :=
  ⟨"我国与相关国家签订协议有规定的", "从其规定", .referral⟩
theorem rule_3448b42a8954_23 (e : Evidence) :
    applyRule check_3448b42a8954_23 e = result check_3448b42a8954_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3448b42a8954_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3448b42a8954_23.response = .yes :=
  triggered_iff check_3448b42a8954_23 e
example : tests check_3448b42a8954_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十六条（节选）　重点高原湖泊保护条例对入湖河道保护措施严于本条例的，从其规定。
完整前件与适用依据分支
-/
def check_4579c6346962_36 : Rule :=
  ⟨"重点高原湖泊保护条例对入湖河道保护措施严于本条例的", "从其规定", .referral⟩
theorem rule_4579c6346962_36 (e : Evidence) :
    applyRule check_4579c6346962_36 e = result check_4579c6346962_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4579c6346962_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4579c6346962_36.response = .yes :=
  triggered_iff check_4579c6346962_36 e
example : tests check_4579c6346962_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第二十九条（节选）　铁路工作人员在车站、列车内发现危及人身、财产安全行为的，有权制止，并报告有关部门依法处置。
完整前件与行权分支
-/
def check_89d26a5e34bd_29 : Rule :=
  ⟨"铁路工作人员在车站、列车内发现危及人身、财产安全行为的", "有权制止，并报告有关部门依法处置", .right⟩
theorem rule_89d26a5e34bd_29 (e : Evidence) :
    applyRule check_89d26a5e34bd_29 e = result check_89d26a5e34bd_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89d26a5e34bd_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89d26a5e34bd_29.response = .yes :=
  triggered_iff check_89d26a5e34bd_29 e
example : tests check_89d26a5e34bd_29 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十条（节选）　民族传统文化生态保护区因保护不力，致使非物质文化遗产和相关的自然生态环境遭到破坏，不再符合规定条件的，由批准设立的县级以上人民政府撤销。
完整前件与指定办理分支
-/
def check_f5ea3bef7e3b_30 : Rule :=
  ⟨"民族传统文化生态保护区因保护不力，致使非物质文化遗产和相关的自然生态环境遭到破坏，不再符合规定条件的", "由批准设立的县级以上人民政府撤销", .assignment⟩
theorem rule_f5ea3bef7e3b_30 (e : Evidence) :
    applyRule check_f5ea3bef7e3b_30 e = result check_f5ea3bef7e3b_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f5ea3bef7e3b_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f5ea3bef7e3b_30.response = .yes :=
  triggered_iff check_f5ea3bef7e3b_30 e
example : tests check_f5ea3bef7e3b_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第五十二条（节选）　《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的，依照其规定进行审查监督。
完整前件与适用依据分支
-/
def check_e7cdf2e70fbc_52 : Rule :=
  ⟨"《中华人民共和国民族区域自治法》对自治州、自治县预算管理另有规定的", "依照其规定进行审查监督", .referral⟩
theorem rule_e7cdf2e70fbc_52 (e : Evidence) :
    applyRule check_e7cdf2e70fbc_52 e = result check_e7cdf2e70fbc_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e7cdf2e70fbc_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e7cdf2e70fbc_52.response = .yes :=
  triggered_iff check_e7cdf2e70fbc_52 e
example : tests check_e7cdf2e70fbc_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
