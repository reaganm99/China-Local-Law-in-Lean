import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十五条（节选）　代表建议、批评和意见涉及国家秘密或者其他不宜公开内容的，在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律法规和保密工作规定。
分句明示条件·完整前件与应办分支
-/
def check_845ea936d5af_15 : Rule :=
  ⟨"代表建议、批评和意见涉及国家秘密或者其他不宜公开内容的", "在提出、交办、办理和答复过程中，代表和相关单位应当严格遵守相关法律法规和保密工作规定", .duty⟩
theorem rule_845ea936d5af_15 (e : Evidence) :
    applyRule check_845ea936d5af_15 e = result check_845ea936d5af_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_845ea936d5af_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_845ea936d5af_15.response = .yes :=
  triggered_iff check_845ea936d5af_15 e
example : tests check_845ea936d5af_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第三十五条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_fa0928595963_35 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_fa0928595963_35 (e : Evidence) :
    applyRule check_fa0928595963_35 e = result check_fa0928595963_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa0928595963_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa0928595963_35.response = .yes :=
  triggered_iff check_fa0928595963_35 e
example : tests check_fa0928595963_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_c565314c7ae0_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_c565314c7ae0_2 (e : Evidence) :
    applyRule check_c565314c7ae0_2 e = result check_c565314c7ae0_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c565314c7ae0_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c565314c7ae0_2.response = .yes :=
  triggered_iff check_c565314c7ae0_2 e
example : tests check_c565314c7ae0_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第五十五条（节选）　教师向学生灌输宗教、迷信思想的，由学校或者县级以上人民政府教育行政部门责令其限期改正，并给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_b7c3d480147a_55 : Rule :=
  ⟨"教师向学生灌输宗教、迷信思想的", "由学校或者县级以上人民政府教育行政部门责令其限期改正，并给予行政处分", .assignment⟩
theorem rule_b7c3d480147a_55 (e : Evidence) :
    applyRule check_b7c3d480147a_55 e = result check_b7c3d480147a_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7c3d480147a_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7c3d480147a_55.response = .yes :=
  triggered_iff check_b7c3d480147a_55 e
example : tests check_b7c3d480147a_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十四条（节选）　人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织开展特定问题调查。
分句明示条件·完整前件与可选分支
-/
def check_f88e84215aea_44 : Rule :=
  ⟨"人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以依法组织开展特定问题调查", .option⟩
theorem rule_f88e84215aea_44 (e : Evidence) :
    applyRule check_f88e84215aea_44 e = result check_f88e84215aea_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f88e84215aea_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f88e84215aea_44.response = .yes :=
  triggered_iff check_f88e84215aea_44 e
example : tests check_f88e84215aea_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十五条（节选）　从事母婴保健的工作人员违反本办法第二十一条规定的，由医疗、保健机构或者卫生健康行政部门根据情节给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_2d3f842df26e_25 : Rule :=
  ⟨"从事母婴保健的工作人员违反本办法第二十一条规定的", "由医疗、保健机构或者卫生健康行政部门根据情节给予行政处分", .assignment⟩
theorem rule_2d3f842df26e_25 (e : Evidence) :
    applyRule check_2d3f842df26e_25 e = result check_2d3f842df26e_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d3f842df26e_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d3f842df26e_25.response = .yes :=
  triggered_iff check_2d3f842df26e_25 e
example : tests check_2d3f842df26e_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十四条（节选）　文物保护单位建设控制地带和国家规定的禁止开发区周边，因开采矿藏或者建设工程施工涉及疏干排水和降排水的，应当向县级以上人民政府水行政主管部门提交申请书和降排水方案，经审查批准后，办理取水许可并按照批准的方案进行疏干排水和施工降排水。
分句明示条件·完整前件与应办分支
-/
def check_2a384ddce6c1_24 : Rule :=
  ⟨"文物保护单位建设控制地带和国家规定的禁止开发区周边，因开采矿藏或者建设工程施工涉及疏干排水和降排水的", "应当向县级以上人民政府水行政主管部门提交申请书和降排水方案，经审查批准后，办理取水许可并按照批准的方案进行疏干排水和施工降排水", .duty⟩
theorem rule_2a384ddce6c1_24 (e : Evidence) :
    applyRule check_2a384ddce6c1_24 e = result check_2a384ddce6c1_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a384ddce6c1_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a384ddce6c1_24.response = .yes :=
  triggered_iff check_2a384ddce6c1_24 e
example : tests check_2a384ddce6c1_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十四条（节选）　未经消费者在购买时确认的，经营者不得拒绝七日无理由退货。
分句明示条件·完整前件与禁止分支
-/
def check_eb986fca3ed3_24 : Rule :=
  ⟨"未经消费者在购买时确认的", "经营者不得拒绝七日无理由退货", .ban⟩
theorem rule_eb986fca3ed3_24 (e : Evidence) :
    applyRule check_eb986fca3ed3_24 e = result check_eb986fca3ed3_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb986fca3ed3_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb986fca3ed3_24.response = .yes :=
  triggered_iff check_eb986fca3ed3_24 e
example : tests check_eb986fca3ed3_24 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十一条（节选）　未经消费者同意或者请求，或者消费者明确表示拒绝的，经营者不得向其发送商业性信息。
分句明示条件·完整前件与禁止分支
-/
def check_eb986fca3ed3_31 : Rule :=
  ⟨"未经消费者同意或者请求，或者消费者明确表示拒绝的", "经营者不得向其发送商业性信息", .ban⟩
theorem rule_eb986fca3ed3_31 (e : Evidence) :
    applyRule check_eb986fca3ed3_31 e = result check_eb986fca3ed3_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb986fca3ed3_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb986fca3ed3_31.response = .yes :=
  triggered_iff check_eb986fca3ed3_31 e
example : tests check_eb986fca3ed3_31 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十条（节选）　销售的商品存在使用性能的瑕疵但不违反法律强制性规定的，销售者应当在商品、包装或者销售场所的显著位置清晰地标明“处理品”、“残次品”、“等外品”等，并以告知等方式如实说明商品的瑕疵或者实际质量状况。
分句明示条件·完整前件与应办分支
-/
def check_eb986fca3ed3_40 : Rule :=
  ⟨"销售的商品存在使用性能的瑕疵但不违反法律强制性规定的", "销售者应当在商品、包装或者销售场所的显著位置清晰地标明“处理品”、“残次品”、“等外品”等，并以告知等方式如实说明商品的瑕疵或者实际质量状况", .duty⟩
theorem rule_eb986fca3ed3_40 (e : Evidence) :
    applyRule check_eb986fca3ed3_40 e = result check_eb986fca3ed3_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb986fca3ed3_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb986fca3ed3_40.response = .yes :=
  triggered_iff check_eb986fca3ed3_40 e
example : tests check_eb986fca3ed3_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第二十二条（节选）　持有猎捕证的单位和个人需要出售依法获得的非国家或自治区重点保护野生动物或其产品的，应按照猎捕证规定的种类、数量，在当地政府指定的市场或单位出售。
分句明示条件·完整前件与应办分支
-/
def check_87584af74f84_22 : Rule :=
  ⟨"持有猎捕证的单位和个人需要出售依法获得的非国家或自治区重点保护野生动物或其产品的", "应按照猎捕证规定的种类、数量，在当地政府指定的市场或单位出售", .duty⟩
theorem rule_87584af74f84_22 (e : Evidence) :
    applyRule check_87584af74f84_22 e = result check_87584af74f84_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_22.response = .yes :=
  triggered_iff check_87584af74f84_22 e
example : tests check_87584af74f84_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，依照《中华人民共和国野生动物保护法》的第三十九条规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_87584af74f84_32 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "依照《中华人民共和国野生动物保护法》的第三十九条规定执行", .referral⟩
theorem rule_87584af74f84_32 (e : Evidence) :
    applyRule check_87584af74f84_32 e = result check_87584af74f84_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87584af74f84_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87584af74f84_32.response = .yes :=
  triggered_iff check_87584af74f84_32 e
example : tests check_87584af74f84_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十五条（节选）　从事文化经营活动的单位或者个人发现表演者有本条例第二十二条所列禁止内容的，应当予以制止，并向演出所在地人民政府文化行政主管部门和公安部门报告。
分句明示条件·完整前件与应办分支
-/
def check_b62d991f8e76_35 : Rule :=
  ⟨"从事文化经营活动的单位或者个人发现表演者有本条例第二十二条所列禁止内容的", "应当予以制止，并向演出所在地人民政府文化行政主管部门和公安部门报告", .duty⟩
theorem rule_b62d991f8e76_35 (e : Evidence) :
    applyRule check_b62d991f8e76_35 e = result check_b62d991f8e76_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b62d991f8e76_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b62d991f8e76_35.response = .yes :=
  triggered_iff check_b62d991f8e76_35 e
example : tests check_b62d991f8e76_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第六十三条（节选）　歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所的经营单位或者个人、演出举办单位发现演出单位或者个人的经营行为含有本条例第二十二条禁止内容，未予以制止、未向主管部门报告的，由县级以上人民政府文化行政主管部门、公安部门视情节轻重按照相关法律法规作出处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_b62d991f8e76_63 : Rule :=
  ⟨"歌舞娱乐场所及兼营盈利性文艺表演活动的酒吧、餐厅、音乐茶座等场所的经营单位或者个人、演出举办单位发现演出单位或者个人的经营行为含有本条例第二十二条禁止内容，未予以制止、未向主管部门报告的", "由县级以上人民政府文化行政主管部门、公安部门视情节轻重按照相关法律法规作出处罚", .assignment⟩
theorem rule_b62d991f8e76_63 (e : Evidence) :
    applyRule check_b62d991f8e76_63 e = result check_b62d991f8e76_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b62d991f8e76_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b62d991f8e76_63.response = .yes :=
  triggered_iff check_b62d991f8e76_63 e
example : tests check_b62d991f8e76_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十二条（节选）　因维护国家安全、保障国家重大任务、处置重大突发事件等需要实施无线电管制的，依照国家和自治区有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0bb85db506d1_42 : Rule :=
  ⟨"因维护国家安全、保障国家重大任务、处置重大突发事件等需要实施无线电管制的", "依照国家和自治区有关规定执行", .referral⟩
theorem rule_0bb85db506d1_42 (e : Evidence) :
    applyRule check_0bb85db506d1_42 e = result check_0bb85db506d1_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0bb85db506d1_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0bb85db506d1_42.response = .yes :=
  triggered_iff check_0bb85db506d1_42 e
example : tests check_0bb85db506d1_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第四十八条（节选）　在民用机场电磁环境保护区域内设置、使用非民用航空无线电台(站)以及产生电磁干扰的其他设施设备、仪器、装置的，无线电管理机构应当在征求民航管理机构意见后，按照国家无线电管理的有关规定审批。
分句明示条件·完整前件与应办分支
-/
def check_655d09f74285_48 : Rule :=
  ⟨"在民用机场电磁环境保护区域内设置、使用非民用航空无线电台(站)以及产生电磁干扰的其他设施设备、仪器、装置的", "无线电管理机构应当在征求民航管理机构意见后，按照国家无线电管理的有关规定审批", .duty⟩
theorem rule_655d09f74285_48 (e : Evidence) :
    applyRule check_655d09f74285_48 e = result check_655d09f74285_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_655d09f74285_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_655d09f74285_48.response = .yes :=
  triggered_iff check_655d09f74285_48 e
example : tests check_655d09f74285_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第二十五条（节选）　行业标准有特殊规定的，从其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_dab0a617fa17_25 : Rule :=
  ⟨"行业标准有特殊规定的", "从其规定执行", .referral⟩
theorem rule_dab0a617fa17_25 (e : Evidence) :
    applyRule check_dab0a617fa17_25 e = result check_dab0a617fa17_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dab0a617fa17_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dab0a617fa17_25.response = .yes :=
  triggered_iff check_dab0a617fa17_25 e
example : tests check_dab0a617fa17_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第三十三条（节选）　有本条例第二十五条所列行为的，依照《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、行政法规的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_f40b13485c62_33 : Rule :=
  ⟨"有本条例第二十五条所列行为的", "依照《中华人民共和国水法》《中华人民共和国河道管理条例》等法律、行政法规的规定予以处罚", .referral⟩
theorem rule_f40b13485c62_33 (e : Evidence) :
    applyRule check_f40b13485c62_33 e = result check_f40b13485c62_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f40b13485c62_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f40b13485c62_33.response = .yes :=
  triggered_iff check_f40b13485c62_33 e
example : tests check_f40b13485c62_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第二十条（节选）　探矿权人在勘查许可证有效期内勘查时，发现符合国家边探边采规定要求的复杂类型矿床的，可以申请开采，经登记管理机关批准，办理采矿登记手续。
分句明示条件·完整前件与可选分支
-/
def check_94352a7cabee_20 : Rule :=
  ⟨"探矿权人在勘查许可证有效期内勘查时，发现符合国家边探边采规定要求的复杂类型矿床的", "可以申请开采，经登记管理机关批准，办理采矿登记手续", .option⟩
theorem rule_94352a7cabee_20 (e : Evidence) :
    applyRule check_94352a7cabee_20 e = result check_94352a7cabee_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94352a7cabee_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94352a7cabee_20.response = .yes :=
  triggered_iff check_94352a7cabee_20 e
example : tests check_94352a7cabee_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六十八条（节选）　地质矿产主管部门的国家工作人员或者其他有关部门的国家工作人员滥用职权、徇私舞弊、玩忽职守、弄虚作假、泄露秘密，违法批准勘查、开采矿产资源，尚不构成犯罪的，由所在单位、上级主管机关或者监察机关给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_94352a7cabee_68 : Rule :=
  ⟨"地质矿产主管部门的国家工作人员或者其他有关部门的国家工作人员滥用职权、徇私舞弊、玩忽职守、弄虚作假、泄露秘密，违法批准勘查、开采矿产资源，尚不构成犯罪的", "由所在单位、上级主管机关或者监察机关给予行政处分", .assignment⟩
theorem rule_94352a7cabee_68 (e : Evidence) :
    applyRule check_94352a7cabee_68 e = result check_94352a7cabee_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94352a7cabee_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94352a7cabee_68.response = .yes :=
  triggered_iff check_94352a7cabee_68 e
example : tests check_94352a7cabee_68 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十一条（节选）　打击报复、诬告陷害见义勇为人员及其近亲属的，由所在单位或者主管部门依法给予处分；
分句明示条件·完整前件与指定办理分支
-/
def check_9964549933cd_41 : Rule :=
  ⟨"打击报复、诬告陷害见义勇为人员及其近亲属的", "由所在单位或者主管部门依法给予处分", .assignment⟩
theorem rule_9964549933cd_41 (e : Evidence) :
    applyRule check_9964549933cd_41 e = result check_9964549933cd_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9964549933cd_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9964549933cd_41.response = .yes :=
  triggered_iff check_9964549933cd_41 e
example : tests check_9964549933cd_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十二条（节选）　违反本条例规定，受益人故意隐瞒、歪曲事实，讹诈见义勇为人员的，有关部门可以予以训诫或者责令具结悔过、公开赔礼道歉；
分句明示条件·完整前件与可选分支
-/
def check_9964549933cd_42 : Rule :=
  ⟨"违反本条例规定，受益人故意隐瞒、歪曲事实，讹诈见义勇为人员的", "有关部门可以予以训诫或者责令具结悔过、公开赔礼道歉", .option⟩
theorem rule_9964549933cd_42 (e : Evidence) :
    applyRule check_9964549933cd_42 e = result check_9964549933cd_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9964549933cd_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9964549933cd_42.response = .yes :=
  triggered_iff check_9964549933cd_42 e
example : tests check_9964549933cd_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第四十三条（节选）　违反本条例规定，弄虚作假、骗取见义勇为表彰、奖励和抚恤的，由原确认机关核实后，撤销荣誉称号，取消相关待遇，并追缴所获奖励及其他相关费用；
分句明示条件·完整前件与指定办理分支
-/
def check_9964549933cd_43 : Rule :=
  ⟨"违反本条例规定，弄虚作假、骗取见义勇为表彰、奖励和抚恤的", "由原确认机关核实后，撤销荣誉称号，取消相关待遇，并追缴所获奖励及其他相关费用", .assignment⟩
theorem rule_9964549933cd_43 (e : Evidence) :
    applyRule check_9964549933cd_43 e = result check_9964549933cd_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9964549933cd_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9964549933cd_43.response = .yes :=
  triggered_iff check_9964549933cd_43 e
example : tests check_9964549933cd_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十条（节选）　饮酒后驾驶营运机动车的，处十五日拘留，并处五千元罚款，吊销机动车驾驶证，五年内不得重新取得机动车驾驶证。
分句明示条件·完整前件与禁止分支
-/
def check_cd73cbb174f5_70 : Rule :=
  ⟨"饮酒后驾驶营运机动车的", "处十五日拘留，并处五千元罚款，吊销机动车驾驶证，五年内不得重新取得机动车驾驶证", .ban⟩
theorem rule_cd73cbb174f5_70 (e : Evidence) :
    applyRule check_cd73cbb174f5_70 e = result check_cd73cbb174f5_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd73cbb174f5_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd73cbb174f5_70.response = .yes :=
  triggered_iff check_cd73cbb174f5_70 e
example : tests check_cd73cbb174f5_70 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第八十七条（节选）　专业运输单位发生一次性死亡三人以上道路交通事故，并且对事故承担全部责任或者主要责任的，专业运输单位所在地公安机关交通管理部门应当报经上级公安机关交通管理部门批准后，做出责令限期消除安全隐患的决定，禁止未消除安全隐患的机动车上道路行驶，并向有关部门通报情况。
分句明示条件·完整前件与应办分支
-/
def check_cd73cbb174f5_87 : Rule :=
  ⟨"专业运输单位发生一次性死亡三人以上道路交通事故，并且对事故承担全部责任或者主要责任的", "专业运输单位所在地公安机关交通管理部门应当报经上级公安机关交通管理部门批准后，做出责令限期消除安全隐患的决定，禁止未消除安全隐患的机动车上道路行驶，并向有关部门通报情况", .duty⟩
theorem rule_cd73cbb174f5_87 (e : Evidence) :
    applyRule check_cd73cbb174f5_87 e = result check_cd73cbb174f5_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd73cbb174f5_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd73cbb174f5_87.response = .yes :=
  triggered_iff check_cd73cbb174f5_87 e
example : tests check_cd73cbb174f5_87 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第九条（节选）　从事客运经营、货运经营的，应当具备法律、行政法规规定的条件，依法向市场监督管理部门办理有关登记手续后，向交通运输主管部门申请取得道路运输经营许可证、车辆营运证。
分句明示条件·完整前件与应办分支
-/
def check_0ee86020247a_9 : Rule :=
  ⟨"从事客运经营、货运经营的", "应当具备法律、行政法规规定的条件，依法向市场监督管理部门办理有关登记手续后，向交通运输主管部门申请取得道路运输经营许可证、车辆营运证", .duty⟩
theorem rule_0ee86020247a_9 (e : Evidence) :
    applyRule check_0ee86020247a_9 e = result check_0ee86020247a_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ee86020247a_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ee86020247a_9.response = .yes :=
  triggered_iff check_0ee86020247a_9 e
example : tests check_0ee86020247a_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十九条（节选）　逾期不能安装、迁移的，应向用户说明原因，并自收费之日起向用户计付利息。
分句明示条件·完整前件与应办分支
-/
def check_c351da1cef2c_49 : Rule :=
  ⟨"逾期不能安装、迁移的", "应向用户说明原因，并自收费之日起向用户计付利息", .duty⟩
theorem rule_c351da1cef2c_49 (e : Evidence) :
    applyRule check_c351da1cef2c_49 e = result check_c351da1cef2c_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c351da1cef2c_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c351da1cef2c_49.response = .yes :=
  triggered_iff check_c351da1cef2c_49 e
example : tests check_c351da1cef2c_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
