import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第六条（节选）　安徽自由贸易试验区合肥片区应当在优化营商环境方面发挥引领示范作用，先行先试优化营商环境的各项改革措施。
主语或事项与履行记录
-/
def check_b99e924cb398_6 : Rule :=
  ⟨"安徽自由贸易试验区合肥片区", .subject, "应当在优化营商环境方面发挥引领示范作用，先行先试优化营商环境的各项改革措施"⟩
theorem rule_b99e924cb398_6 (e : Evidence) :
    review check_b99e924cb398_6 e = .supports ↔ e.scope check_b99e924cb398_6.lead = .yes ∧
      e.subject check_b99e924cb398_6.lead = .yes ∧ frameMatches check_b99e924cb398_6 e = .yes ∧ e.excepted = .no ∧
      found check_b99e924cb398_6 e true = true ∧ found check_b99e924cb398_6 e false = false :=
  support_iff check_b99e924cb398_6 e
example : tests check_b99e924cb398_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第九条（节选）　对于符合国家产业政策和产业结构调整方向且达到规定投资强度的民营经济组织的项目用地，市、县（市）区人民政府应当给予支持。
主语或事项与履行记录
-/
def check_a9054735f30c_9 : Rule :=
  ⟨"对于符合国家产业政策和产业结构调整方向且达到规定投资强度的民营经济组织的项目用地，市、县（市）区人民政府", .subject, "应当给予支持"⟩
theorem rule_a9054735f30c_9 (e : Evidence) :
    review check_a9054735f30c_9 e = .supports ↔ e.scope check_a9054735f30c_9.lead = .yes ∧
      e.subject check_a9054735f30c_9.lead = .yes ∧ frameMatches check_a9054735f30c_9 e = .yes ∧ e.excepted = .no ∧
      found check_a9054735f30c_9 e true = true ∧ found check_a9054735f30c_9 e false = false :=
  support_iff check_a9054735f30c_9 e
example : tests check_a9054735f30c_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第二十三条（节选）　市、县（市）区公园主管部门应当根据公园等级类型和功能的不同，实行分级分类管理，制定公园管理措施、技术规范，建立登记注册、普查清理、督查整改、考核等全过程监督管理体系。
主语或事项与履行记录
-/
def check_d615cb1ded8d_23 : Rule :=
  ⟨"市、县（市）区公园主管部门", .subject, "应当根据公园等级类型和功能的不同，实行分级分类管理，制定公园管理措施、技术规范，建立登记注册、普查清理、督查整改、考核等全过程监督管理体系"⟩
theorem rule_d615cb1ded8d_23 (e : Evidence) :
    review check_d615cb1ded8d_23 e = .supports ↔ e.scope check_d615cb1ded8d_23.lead = .yes ∧
      e.subject check_d615cb1ded8d_23.lead = .yes ∧ frameMatches check_d615cb1ded8d_23 e = .yes ∧ e.excepted = .no ∧
      found check_d615cb1ded8d_23 e true = true ∧ found check_d615cb1ded8d_23 e false = false :=
  support_iff check_d615cb1ded8d_23 e
example : tests check_d615cb1ded8d_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第二十二条（节选）　网络直播平台应当要求申请进入平台开展美食直播者提交其身份、地址、联系方式等真实信息，制定平台服务协议，采用技术措施和其他必要措施加强美食直播内容的监督管理。
主语或事项与履行记录
-/
def check_19c55b744c7d_22 : Rule :=
  ⟨"网络直播平台", .subject, "应当要求申请进入平台开展美食直播者提交其身份、地址、联系方式等真实信息，制定平台服务协议，采用技术措施和其他必要措施加强美食直播内容的监督管理"⟩
theorem rule_19c55b744c7d_22 (e : Evidence) :
    review check_19c55b744c7d_22 e = .supports ↔ e.scope check_19c55b744c7d_22.lead = .yes ∧
      e.subject check_19c55b744c7d_22.lead = .yes ∧ frameMatches check_19c55b744c7d_22 e = .yes ∧ e.excepted = .no ∧
      found check_19c55b744c7d_22 e true = true ∧ found check_19c55b744c7d_22 e false = false :=
  support_iff check_19c55b744c7d_22 e
example : tests check_19c55b744c7d_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十五条（节选）　建设项目实施，应当避开古树名木和古树后备资源保护范围。
主语或事项与履行记录
-/
def check_982f50e8f9d3_15 : Rule :=
  ⟨"建设项目实施，", .subject, "应当避开古树名木和古树后备资源保护范围"⟩
theorem rule_982f50e8f9d3_15 (e : Evidence) :
    review check_982f50e8f9d3_15 e = .supports ↔ e.scope check_982f50e8f9d3_15.lead = .yes ∧
      e.subject check_982f50e8f9d3_15.lead = .yes ∧ frameMatches check_982f50e8f9d3_15 e = .yes ∧ e.excepted = .no ∧
      found check_982f50e8f9d3_15 e true = true ∧ found check_982f50e8f9d3_15 e false = false :=
  support_iff check_982f50e8f9d3_15 e
example : tests check_982f50e8f9d3_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十条（节选）　各类专业规划，应当由有关部门会同城乡规划主管部门组织编制，报市、县（市）人民政府批准。
主语或事项与履行记录
-/
def check_17f0adbb0342_10 : Rule :=
  ⟨"各类专业规划，", .subject, "应当由有关部门会同城乡规划主管部门组织编制，报市、县（市）人民政府批准"⟩
theorem rule_17f0adbb0342_10 (e : Evidence) :
    review check_17f0adbb0342_10 e = .supports ↔ e.scope check_17f0adbb0342_10.lead = .yes ∧
      e.subject check_17f0adbb0342_10.lead = .yes ∧ frameMatches check_17f0adbb0342_10 e = .yes ∧ e.excepted = .no ∧
      found check_17f0adbb0342_10 e true = true ∧ found check_17f0adbb0342_10 e false = false :=
  support_iff check_17f0adbb0342_10 e
example : tests check_17f0adbb0342_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十一条（节选）　新装、改装水表及过户、销户、改变用水性质的用户，应当向城市供水单位办理有关手续。
主语或事项与履行记录
-/
def check_26073ceee461_31 : Rule :=
  ⟨"新装、改装水表及过户、销户、改变用水性质的用户，", .subject, "应当向城市供水单位办理有关手续"⟩
theorem rule_26073ceee461_31 (e : Evidence) :
    review check_26073ceee461_31 e = .supports ↔ e.scope check_26073ceee461_31.lead = .yes ∧
      e.subject check_26073ceee461_31.lead = .yes ∧ frameMatches check_26073ceee461_31 e = .yes ∧ e.excepted = .no ∧
      found check_26073ceee461_31 e true = true ∧ found check_26073ceee461_31 e false = false :=
  support_iff check_26073ceee461_31 e
example : tests check_26073ceee461_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第十三条（节选）　经批准使用的燃煤锅炉、（焦）窑炉等高污染燃料燃烧设施，应当配备除尘、脱硫设施。
主语或事项与履行记录
-/
def check_efcd18cdaea5_13 : Rule :=
  ⟨"经批准使用的燃煤锅炉、（焦）窑炉等高污染燃料燃烧设施，", .subject, "应当配备除尘、脱硫设施"⟩
theorem rule_efcd18cdaea5_13 (e : Evidence) :
    review check_efcd18cdaea5_13 e = .supports ↔ e.scope check_efcd18cdaea5_13.lead = .yes ∧
      e.subject check_efcd18cdaea5_13.lead = .yes ∧ frameMatches check_efcd18cdaea5_13 e = .yes ∧ e.excepted = .no ∧
      found check_efcd18cdaea5_13 e true = true ∧ found check_efcd18cdaea5_13 e false = false :=
  support_iff check_efcd18cdaea5_13 e
example : tests check_efcd18cdaea5_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十六条（节选）　市、县（市、区）文物行政主管部门应当与不可移动文物保护管理责任人签订文物保护责任书。
主语或事项与履行记录
-/
def check_c88ce677dfa7_16 : Rule :=
  ⟨"市、县（市、区）文物行政主管部门", .subject, "应当与不可移动文物保护管理责任人签订文物保护责任书"⟩
theorem rule_c88ce677dfa7_16 (e : Evidence) :
    review check_c88ce677dfa7_16 e = .supports ↔ e.scope check_c88ce677dfa7_16.lead = .yes ∧
      e.subject check_c88ce677dfa7_16.lead = .yes ∧ frameMatches check_c88ce677dfa7_16 e = .yes ∧ e.excepted = .no ∧
      found check_c88ce677dfa7_16 e true = true ∧ found check_c88ce677dfa7_16 e false = false :=
  support_iff check_c88ce677dfa7_16 e
example : tests check_c88ce677dfa7_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十九条（节选）　地下水的开采，必须维持采补平衡。
主语或事项与履行记录
-/
def check_c6737056e579_39 : Rule :=
  ⟨"地下水的开采，", .subject, "必须维持采补平衡"⟩
theorem rule_c6737056e579_39 (e : Evidence) :
    review check_c6737056e579_39 e = .supports ↔ e.scope check_c6737056e579_39.lead = .yes ∧
      e.subject check_c6737056e579_39.lead = .yes ∧ frameMatches check_c6737056e579_39 e = .yes ∧ e.excepted = .no ∧
      found check_c6737056e579_39 e true = true ∧ found check_c6737056e579_39 e false = false :=
  support_iff check_c6737056e579_39 e
example : tests check_c6737056e579_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十二条（节选）　环城公园内及建设项目控制区内已经建成的影响景观、污染环境、妨碍游览的建设项目，应当按照环城公园规划和景观要求限期迁出或拆除。
主语或事项与履行记录
-/
def check_f0ff3d26269a_12 : Rule :=
  ⟨"环城公园内及建设项目控制区内已经建成的影响景观、污染环境、妨碍游览的建设项目，", .subject, "应当按照环城公园规划和景观要求限期迁出或拆除"⟩
theorem rule_f0ff3d26269a_12 (e : Evidence) :
    review check_f0ff3d26269a_12 e = .supports ↔ e.scope check_f0ff3d26269a_12.lead = .yes ∧
      e.subject check_f0ff3d26269a_12.lead = .yes ∧ frameMatches check_f0ff3d26269a_12 e = .yes ∧ e.excepted = .no ∧
      found check_f0ff3d26269a_12 e true = true ∧ found check_f0ff3d26269a_12 e false = false :=
  support_iff check_f0ff3d26269a_12 e
example : tests check_f0ff3d26269a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第九条（节选）　统计负责人是代表本部门或者本单位履行法定职责的主要责任人员，一般应当具备相应的统计专业技术职务或者统计专业知识。
主语或事项与履行记录
-/
def check_5a98621ecafb_9 : Rule :=
  ⟨"统计负责人是代表本部门或者本单位履行法定职责的主要责任人员，一般", .subject, "应当具备相应的统计专业技术职务或者统计专业知识"⟩
theorem rule_5a98621ecafb_9 (e : Evidence) :
    review check_5a98621ecafb_9 e = .supports ↔ e.scope check_5a98621ecafb_9.lead = .yes ∧
      e.subject check_5a98621ecafb_9.lead = .yes ∧ frameMatches check_5a98621ecafb_9 e = .yes ∧ e.excepted = .no ∧
      found check_5a98621ecafb_9 e true = true ∧ found check_5a98621ecafb_9 e false = false :=
  support_iff check_5a98621ecafb_9 e
example : tests check_5a98621ecafb_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第三十一条（节选）　绿色建筑应当推广应用自然通风、自然采光、外遮阳、雨水渗透与收集、中水处理回用、透水地面、建筑废弃物资源化利用、装配式建筑、隔音、智能控制和太阳能、浅层地热能、空气能、余热废热利用等先进、适用技术，选用本土植物、普及高能效设备及节水型产品。
主语或事项与履行记录
-/
def check_70211215ceab_31 : Rule :=
  ⟨"绿色建筑", .subject, "应当推广应用自然通风、自然采光、外遮阳、雨水渗透与收集、中水处理回用、透水地面、建筑废弃物资源化利用、装配式建筑、隔音、智能控制和太阳能、浅层地热能、空气能、余热废热利用等先进、适用技术，选用本土植物、普及高能效设备及节水型产品"⟩
theorem rule_70211215ceab_31 (e : Evidence) :
    review check_70211215ceab_31 e = .supports ↔ e.scope check_70211215ceab_31.lead = .yes ∧
      e.subject check_70211215ceab_31.lead = .yes ∧ frameMatches check_70211215ceab_31 e = .yes ∧ e.excepted = .no ∧
      found check_70211215ceab_31 e true = true ∧ found check_70211215ceab_31 e false = false :=
  support_iff check_70211215ceab_31 e
set_option maxRecDepth 4096 in
example : tests check_70211215ceab_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十四条（节选）　市、县（区）人民政府在预算执行中因上级政府追加、返还或者给予补助而引起的预算收支变化，应当按季度向本级人大常委会报告。
主语或事项与履行记录
-/
def check_b0a200cd1d0b_24 : Rule :=
  ⟨"市、县（区）人民政府在预算执行中因上级政府追加、返还或者给予补助而引起的预算收支变化，", .subject, "应当按季度向本级人大常委会报告"⟩
theorem rule_b0a200cd1d0b_24 (e : Evidence) :
    review check_b0a200cd1d0b_24 e = .supports ↔ e.scope check_b0a200cd1d0b_24.lead = .yes ∧
      e.subject check_b0a200cd1d0b_24.lead = .yes ∧ frameMatches check_b0a200cd1d0b_24 e = .yes ∧ e.excepted = .no ∧
      found check_b0a200cd1d0b_24 e true = true ∧ found check_b0a200cd1d0b_24 e false = false :=
  support_iff check_b0a200cd1d0b_24 e
example : tests check_b0a200cd1d0b_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
