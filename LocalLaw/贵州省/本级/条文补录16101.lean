import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十八条（节选）　科研机构及科研人员从事中医药科研活动，存在违背学术研究规范或者违背科研伦理规范等行为的，按照科研诚信调查相关规定予以处理。
分句明示条件·完整前件与适用依据分支
-/
def check_4702428dd60a_68 : Rule :=
  ⟨"科研机构及科研人员从事中医药科研活动，存在违背学术研究规范或者违背科研伦理规范等行为的", "按照科研诚信调查相关规定予以处理", .referral⟩
theorem rule_4702428dd60a_68 (e : Evidence) :
    applyRule check_4702428dd60a_68 e = result check_4702428dd60a_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4702428dd60a_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4702428dd60a_68.response = .yes :=
  triggered_iff check_4702428dd60a_68 e
example : tests check_4702428dd60a_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第五条（节选）　代表议案和建议涉及国家秘密的，在提出、交办、办理和答复等过程中，代表和相关单位应当严格遵守相关法律和规定，做好保密工作。
分句明示条件·完整前件与应办分支
-/
def check_50fde4d989b9_5 : Rule :=
  ⟨"代表议案和建议涉及国家秘密的", "在提出、交办、办理和答复等过程中，代表和相关单位应当严格遵守相关法律和规定，做好保密工作", .duty⟩
theorem rule_50fde4d989b9_5 (e : Evidence) :
    applyRule check_50fde4d989b9_5 e = result check_50fde4d989b9_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_50fde4d989b9_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_50fde4d989b9_5.response = .yes :=
  triggered_iff check_50fde4d989b9_5 e
example : tests check_50fde4d989b9_5 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第三十九条（节选）　企业非因法定理由解除协商代表劳动合同的，由县级以上人民政府人力资源和社会保障行政部门责令企业恢复其工作，并补发解除劳动合同期间应得的劳动报酬；
分句明示条件·完整前件与指定办理分支
-/
def check_4b1ba96c0783_39 : Rule :=
  ⟨"企业非因法定理由解除协商代表劳动合同的", "由县级以上人民政府人力资源和社会保障行政部门责令企业恢复其工作，并补发解除劳动合同期间应得的劳动报酬", .assignment⟩
theorem rule_4b1ba96c0783_39 (e : Evidence) :
    applyRule check_4b1ba96c0783_39 e = result check_4b1ba96c0783_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b1ba96c0783_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b1ba96c0783_39.response = .yes :=
  triggered_iff check_4b1ba96c0783_39 e
example : tests check_4b1ba96c0783_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第十九条（节选）　违反本条例规定，盗窃电能尚未构成犯罪的，由电力行政管理部门责令停止违法行为，追缴电费并处应交电费5倍以下的罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_2774958a63df_19 : Rule :=
  ⟨"违反本条例规定，盗窃电能尚未构成犯罪的", "由电力行政管理部门责令停止违法行为，追缴电费并处应交电费5倍以下的罚款", .assignment⟩
theorem rule_2774958a63df_19 (e : Evidence) :
    applyRule check_2774958a63df_19 e = result check_2774958a63df_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2774958a63df_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2774958a63df_19.response = .yes :=
  triggered_iff check_2774958a63df_19 e
example : tests check_2774958a63df_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第三十八条（节选）　古树名木大树因突发灾害或者其枯枝可能对公众生命财产造成危害，需要采取措施排除危险隐患的，由县级人民政府古树名木大树主管部门组织专业技术人员进行核实，查明原因和责任，制定处置方案，按照处置方案进行处置。
分句明示条件·完整前件与指定办理分支
-/
def check_e79eae5b1b8a_38 : Rule :=
  ⟨"古树名木大树因突发灾害或者其枯枝可能对公众生命财产造成危害，需要采取措施排除危险隐患的", "由县级人民政府古树名木大树主管部门组织专业技术人员进行核实，查明原因和责任，制定处置方案，按照处置方案进行处置", .assignment⟩
theorem rule_e79eae5b1b8a_38 (e : Evidence) :
    applyRule check_e79eae5b1b8a_38 e = result check_e79eae5b1b8a_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e79eae5b1b8a_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e79eae5b1b8a_38.response = .yes :=
  triggered_iff check_e79eae5b1b8a_38 e
example : tests check_e79eae5b1b8a_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十一条（节选）　司法鉴定机构设立分支机构的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_7c4598d5db53_11 : Rule :=
  ⟨"司法鉴定机构设立分支机构的", "按照国家有关规定执行", .referral⟩
theorem rule_7c4598d5db53_11 (e : Evidence) :
    applyRule check_7c4598d5db53_11 e = result check_7c4598d5db53_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c4598d5db53_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c4598d5db53_11.response = .yes :=
  triggered_iff check_7c4598d5db53_11 e
example : tests check_7c4598d5db53_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十六条（节选）　各级人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_dd21c7ed0347_46 : Rule :=
  ⟨"各级人民代表大会常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_dd21c7ed0347_46 (e : Evidence) :
    applyRule check_dd21c7ed0347_46 e = result check_dd21c7ed0347_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dd21c7ed0347_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dd21c7ed0347_46.response = .yes :=
  triggered_iff check_dd21c7ed0347_46 e
example : tests check_dd21c7ed0347_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十九条（节选）　违反本条例第七十八条规定，弄虚作假，骗取扶贫政策待遇的，由有关部门列入诚信黑名单进行管理并取消其受助资格；
分句明示条件·完整前件与指定办理分支
-/
def check_fbfe4831ebdb_89 : Rule :=
  ⟨"违反本条例第七十八条规定，弄虚作假，骗取扶贫政策待遇的", "由有关部门列入诚信黑名单进行管理并取消其受助资格", .assignment⟩
theorem rule_fbfe4831ebdb_89 (e : Evidence) :
    applyRule check_fbfe4831ebdb_89 e = result check_fbfe4831ebdb_89.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fbfe4831ebdb_89.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fbfe4831ebdb_89.response = .yes :=
  triggered_iff check_fbfe4831ebdb_89 e
example : tests check_fbfe4831ebdb_89 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全、核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_440172a91365_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全、核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_440172a91365_2 (e : Evidence) :
    applyRule check_440172a91365_2 e = result check_440172a91365_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_440172a91365_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_440172a91365_2.response = .yes :=
  triggered_iff check_440172a91365_2 e
example : tests check_440172a91365_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第七十三条（节选）　发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的，不予追究相关责任。
分句明示条件·完整前件与排除分支
-/
def check_440172a91365_73 : Rule :=
  ⟨"发生生产安全事故，经事故调查组认定、监察机关核实，有关人民政府和部门的工作人员已经全面履行了安全生产法定职责的", "不予追究相关责任", .exclusion⟩
theorem rule_440172a91365_73 (e : Evidence) :
    applyRule check_440172a91365_73 e = result check_440172a91365_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_440172a91365_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_440172a91365_73.response = .yes :=
  triggered_iff check_440172a91365_73 e
example : tests check_440172a91365_73 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十七条（节选）　在依法登记的宗教活动场所以及宗教事务部门认定的临时地点以外组织、举行集体宗教活动的，由宗教事务部门责令停止活动；
分句明示条件·完整前件与指定办理分支
-/
def check_5ca8e990f689_57 : Rule :=
  ⟨"在依法登记的宗教活动场所以及宗教事务部门认定的临时地点以外组织、举行集体宗教活动的", "由宗教事务部门责令停止活动", .assignment⟩
theorem rule_5ca8e990f689_57 (e : Evidence) :
    applyRule check_5ca8e990f689_57 e = result check_5ca8e990f689_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ca8e990f689_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ca8e990f689_57.response = .yes :=
  triggered_iff check_5ca8e990f689_57 e
example : tests check_5ca8e990f689_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第十二条（节选）　主管机关认为集会、游行、示威将严重影响交通秩序和社会秩序的，可以在决定许可时或者决定许可后，变更举行集会、游行、示威的时间、地点、路线、参加人数及车辆数，并及时通知其负责人。
分句明示条件·完整前件与可选分支
-/
def check_e270f298d61e_12 : Rule :=
  ⟨"主管机关认为集会、游行、示威将严重影响交通秩序和社会秩序的", "可以在决定许可时或者决定许可后，变更举行集会、游行、示威的时间、地点、路线、参加人数及车辆数，并及时通知其负责人", .option⟩
theorem rule_e270f298d61e_12 (e : Evidence) :
    applyRule check_e270f298d61e_12 e = result check_e270f298d61e_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e270f298d61e_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e270f298d61e_12.response = .yes :=
  triggered_iff check_e270f298d61e_12 e
example : tests check_e270f298d61e_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第十六条（节选）　工伤职工工伤医疗期满鉴定达到伤残等级，劳动能力鉴定委员会确认具有职业康复价值的，由协议医疗机构、职业康复机构提供职业康复服务。
分句明示条件·完整前件与指定办理分支
-/
def check_7494040a8b7c_16 : Rule :=
  ⟨"工伤职工工伤医疗期满鉴定达到伤残等级，劳动能力鉴定委员会确认具有职业康复价值的", "由协议医疗机构、职业康复机构提供职业康复服务", .assignment⟩
theorem rule_7494040a8b7c_16 (e : Evidence) :
    applyRule check_7494040a8b7c_16 e = result check_7494040a8b7c_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7494040a8b7c_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7494040a8b7c_16.response = .yes :=
  triggered_iff check_7494040a8b7c_16 e
example : tests check_7494040a8b7c_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第三十八条（节选）　阻碍广播电视工作人员依法执行公务的，由公安机关依照治安管理处罚的有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_375899f30040_38 : Rule :=
  ⟨"阻碍广播电视工作人员依法执行公务的", "由公安机关依照治安管理处罚的有关规定予以处罚", .assignment⟩
theorem rule_375899f30040_38 (e : Evidence) :
    applyRule check_375899f30040_38 e = result check_375899f30040_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_375899f30040_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_375899f30040_38.response = .yes :=
  triggered_iff check_375899f30040_38 e
example : tests check_375899f30040_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十九条（节选）　对政治条件有特别要求的，县级人民政府征兵办公室应当确定走访对象，组织走访调查；
分句明示条件·完整前件与应办分支
-/
def check_26decd41d314_19 : Rule :=
  ⟨"对政治条件有特别要求的", "县级人民政府征兵办公室应当确定走访对象，组织走访调查", .duty⟩
theorem rule_26decd41d314_19 (e : Evidence) :
    applyRule check_26decd41d314_19 e = result check_26decd41d314_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_26decd41d314_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_26decd41d314_19.response = .yes :=
  triggered_iff check_26decd41d314_19 e
example : tests check_26decd41d314_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第三十七条（节选）　父母或者其他家庭成员不履行或者不适当履行家庭教育责任，侵害未成年人合法权益的，由所在单位、未成年人就读学校、乡镇人民政府、街道办事处（社区）和村（居）民委员会等相关单位或者组织予以劝诫、批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_fa3cc8e38677_37 : Rule :=
  ⟨"父母或者其他家庭成员不履行或者不适当履行家庭教育责任，侵害未成年人合法权益的", "由所在单位、未成年人就读学校、乡镇人民政府、街道办事处（社区）和村（居）民委员会等相关单位或者组织予以劝诫、批评教育", .assignment⟩
theorem rule_fa3cc8e38677_37 (e : Evidence) :
    applyRule check_fa3cc8e38677_37 e = result check_fa3cc8e38677_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa3cc8e38677_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa3cc8e38677_37.response = .yes :=
  triggered_iff check_fa3cc8e38677_37 e
example : tests check_fa3cc8e38677_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第二十六条（节选）　阻碍殡葬管理工作人员执行公务，聚众闹事，或者侮辱、殴打殡葬管理工作人员的，由公安机关依照治安管理处罚的有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_d2ece5196b79_26 : Rule :=
  ⟨"阻碍殡葬管理工作人员执行公务，聚众闹事，或者侮辱、殴打殡葬管理工作人员的", "由公安机关依照治安管理处罚的有关规定予以处罚", .assignment⟩
theorem rule_d2ece5196b79_26 (e : Evidence) :
    applyRule check_d2ece5196b79_26 e = result check_d2ece5196b79_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2ece5196b79_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2ece5196b79_26.response = .yes :=
  triggered_iff check_d2ece5196b79_26 e
example : tests check_d2ece5196b79_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十三条（节选）　有本条例第十九条规定所列行为的，由公安机关按照《中华人民共和国治安管理处罚法》《中华人民共和国民用航空安全保卫条例》规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_c16980c9bd82_53 : Rule :=
  ⟨"有本条例第十九条规定所列行为的", "由公安机关按照《中华人民共和国治安管理处罚法》《中华人民共和国民用航空安全保卫条例》规定予以处罚", .assignment⟩
theorem rule_c16980c9bd82_53 (e : Evidence) :
    applyRule check_c16980c9bd82_53 e = result check_c16980c9bd82_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c16980c9bd82_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c16980c9bd82_53.response = .yes :=
  triggered_iff check_c16980c9bd82_53 e
example : tests check_c16980c9bd82_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第六十一条（节选）　老旧住宅电梯经检验检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除隐患，且相关方对经费筹集、整改方案等达不成一致的，由所在地乡镇人民政府、街道办事处组织协调，确定电梯修理、改造或者更新方案和费用筹集方案。
分句明示条件·完整前件与指定办理分支
-/
def check_66b9ba44518c_61 : Rule :=
  ⟨"老旧住宅电梯经检验检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除隐患，且相关方对经费筹集、整改方案等达不成一致的", "由所在地乡镇人民政府、街道办事处组织协调，确定电梯修理、改造或者更新方案和费用筹集方案", .assignment⟩
theorem rule_66b9ba44518c_61 (e : Evidence) :
    applyRule check_66b9ba44518c_61 e = result check_66b9ba44518c_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66b9ba44518c_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66b9ba44518c_61.response = .yes :=
  triggered_iff check_66b9ba44518c_61 e
example : tests check_66b9ba44518c_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十九条（节选）　违反本条例第十九条第一款规定，尚不构成犯罪的，由县级以上卫生健康部门责令停止违法活动，没收违法所得和使用的药品、医疗器械等物品。
分句明示条件·完整前件与指定办理分支
-/
def check_e776f1680922_39 : Rule :=
  ⟨"违反本条例第十九条第一款规定，尚不构成犯罪的", "由县级以上卫生健康部门责令停止违法活动，没收违法所得和使用的药品、医疗器械等物品", .assignment⟩
theorem rule_e776f1680922_39 (e : Evidence) :
    applyRule check_e776f1680922_39 e = result check_e776f1680922_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e776f1680922_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e776f1680922_39.response = .yes :=
  triggered_iff check_e776f1680922_39 e
example : tests check_e776f1680922_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十六条（节选）　侵犯科协、学会、科协基层组织合法财产的，有关部门应当对直接责任人给予处分；
分句明示条件·完整前件与应办分支
-/
def check_bd5939e331e1_26 : Rule :=
  ⟨"侵犯科协、学会、科协基层组织合法财产的", "有关部门应当对直接责任人给予处分", .duty⟩
theorem rule_bd5939e331e1_26 (e : Evidence) :
    applyRule check_bd5939e331e1_26 e = result check_bd5939e331e1_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd5939e331e1_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd5939e331e1_26.response = .yes :=
  triggered_iff check_bd5939e331e1_26 e
example : tests check_bd5939e331e1_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十八条（节选）　县级以上人民政府卫生健康主管部门和其他有关部门及其工作人员，未依照本条例规定履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，由本级人民政府或者上一级人民政府有关部门责令改正，通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_5022c4c628c6_48 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门和其他有关部门及其工作人员，未依照本条例规定履行精神卫生工作职责，或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "由本级人民政府或者上一级人民政府有关部门责令改正，通报批评", .assignment⟩
theorem rule_5022c4c628c6_48 (e : Evidence) :
    applyRule check_5022c4c628c6_48 e = result check_5022c4c628c6_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5022c4c628c6_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5022c4c628c6_48.response = .yes :=
  triggered_iff check_5022c4c628c6_48 e
example : tests check_5022c4c628c6_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第六十九条（节选）　单位或者个人违反本条例规定，不服从所在地人民政府及有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的，由公安机关依法给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_46c6e8b741f1_69 : Rule :=
  ⟨"单位或者个人违反本条例规定，不服从所在地人民政府及有关部门发布的决定、命令或者不配合其依法采取的措施，构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_46c6e8b741f1_69 (e : Evidence) :
    applyRule check_46c6e8b741f1_69 e = result check_46c6e8b741f1_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_46c6e8b741f1_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_46c6e8b741f1_69.response = .yes :=
  triggered_iff check_46c6e8b741f1_69 e
example : tests check_46c6e8b741f1_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第五十九条（节选）　对违反有关节能法律、法规规定的行为，有关部门已经依据节能法律、法规的规定予以处罚的，节能主管部门不再处罚。
分句明示条件·完整前件与排除分支
-/
def check_ff441e9bcb99_59 : Rule :=
  ⟨"对违反有关节能法律、法规规定的行为，有关部门已经依据节能法律、法规的规定予以处罚的", "节能主管部门不再处罚", .exclusion⟩
theorem rule_ff441e9bcb99_59 (e : Evidence) :
    applyRule check_ff441e9bcb99_59 e = result check_ff441e9bcb99_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff441e9bcb99_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff441e9bcb99_59.response = .yes :=
  triggered_iff check_ff441e9bcb99_59 e
example : tests check_ff441e9bcb99_59 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第三十八条（节选）　违反本条例规定，医疗机构及其医护人员拒绝、推诿或者拖延抢救见义勇为负伤人员，尚不构成犯罪的，由卫生健康部门对直接负责的主管人员和其他直接责任人员依法给予处分。
分句明示条件·完整前件与指定办理分支
-/
def check_fd11b7e61055_38 : Rule :=
  ⟨"违反本条例规定，医疗机构及其医护人员拒绝、推诿或者拖延抢救见义勇为负伤人员，尚不构成犯罪的", "由卫生健康部门对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_fd11b7e61055_38 (e : Evidence) :
    applyRule check_fd11b7e61055_38 e = result check_fd11b7e61055_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd11b7e61055_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd11b7e61055_38.response = .yes :=
  triggered_iff check_fd11b7e61055_38 e
example : tests check_fd11b7e61055_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第四十条（节选）　违反本条例规定，诬告、陷害见义勇为人员，尚不构成犯罪的，由有关部门责令改正；
分句明示条件·完整前件与指定办理分支
-/
def check_fd11b7e61055_40 : Rule :=
  ⟨"违反本条例规定，诬告、陷害见义勇为人员，尚不构成犯罪的", "由有关部门责令改正", .assignment⟩
theorem rule_fd11b7e61055_40 (e : Evidence) :
    applyRule check_fd11b7e61055_40 e = result check_fd11b7e61055_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fd11b7e61055_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fd11b7e61055_40.response = .yes :=
  triggered_iff check_fd11b7e61055_40 e
example : tests check_fd11b7e61055_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三十五条（节选）　违反本条例规定，编造、传播地震谣言，扰乱社会秩序，尚不构成犯罪的，由公安机关依法给予治安管理处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_b1002372d816_35 : Rule :=
  ⟨"违反本条例规定，编造、传播地震谣言，扰乱社会秩序，尚不构成犯罪的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_b1002372d816_35 (e : Evidence) :
    applyRule check_b1002372d816_35 e = result check_b1002372d816_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1002372d816_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1002372d816_35.response = .yes :=
  triggered_iff check_b1002372d816_35 e
example : tests check_b1002372d816_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第五十三条（节选）　对传统医药、传统工艺美术等的保护，其他法律、行政法规另有规定的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_7fb59c48724e_53 : Rule :=
  ⟨"对传统医药、传统工艺美术等的保护，其他法律、行政法规另有规定的", "依照其规定", .referral⟩
theorem rule_7fb59c48724e_53 (e : Evidence) :
    applyRule check_7fb59c48724e_53 e = result check_7fb59c48724e_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fb59c48724e_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fb59c48724e_53.response = .yes :=
  triggered_iff check_7fb59c48724e_53 e
example : tests check_7fb59c48724e_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十二条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意后，教育行政部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_6cdc7d1cd61b_22 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意后，教育行政部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_6cdc7d1cd61b_22 (e : Evidence) :
    applyRule check_6cdc7d1cd61b_22 e = result check_6cdc7d1cd61b_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6cdc7d1cd61b_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6cdc7d1cd61b_22.response = .yes :=
  triggered_iff check_6cdc7d1cd61b_22 e
example : tests check_6cdc7d1cd61b_22 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
