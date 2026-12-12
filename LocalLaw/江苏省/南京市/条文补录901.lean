import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十四条（节选）　因保管条件不符合要求或者存在其他原因可能导致档案不安全或者严重损毁的，可以向有关档案馆移交保管。
条件许可行为
-/
def check_9c6f3c48c5e0_14 : Rule := ⟨.may, some "因保管条件不符合要求或者存在其他原因可能导致档案不安全或者严重损毁的", none, "向有关档案馆移交保管"⟩
theorem rule_9c6f3c48c5e0_14 (x : Request) :
    basis check_9c6f3c48c5e0_14 x = .allowed ↔ established check_9c6f3c48c5e0_14 x :=
  basis_iff check_9c6f3c48c5e0_14 x
example : tests check_9c6f3c48c5e0_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十条（节选）　保护责任人有权从规划和自然资源以及城乡建设等部门获得保护、修缮、利用等方面的信息和技术指导。
主体权利行使
-/
def check_9c6f3c48c5e0_30 : Rule := ⟨.right, none, some "保护责任人", "从规划和自然资源以及城乡建设等部门获得保护、修缮、利用等方面的信息和技术指导"⟩
theorem rule_9c6f3c48c5e0_30 (x : Request) :
    basis check_9c6f3c48c5e0_30 x = .entitled ↔ established check_9c6f3c48c5e0_30 x :=
  basis_iff check_9c6f3c48c5e0_30 x
example : tests check_9c6f3c48c5e0_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第三十二条（节选）　历史建筑经鉴定为危房需要修缮或者消险加固的，保护责任人可以按照房屋使用安全管理相关规定向所在地的区人民政府或者江北新区管理机构申请资金补助。
条件许可行为
-/
def check_9c6f3c48c5e0_32 : Rule := ⟨.may, some "历史建筑经鉴定为危房需要修缮或者消险加固的", some "保护责任人", "按照房屋使用安全管理相关规定向所在地的区人民政府或者江北新区管理机构申请资金补助"⟩
theorem rule_9c6f3c48c5e0_32 (x : Request) :
    basis check_9c6f3c48c5e0_32 x = .allowed ↔ established check_9c6f3c48c5e0_32 x :=
  basis_iff check_9c6f3c48c5e0_32 x
example : tests check_9c6f3c48c5e0_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第四十二条（节选）　历史文化名城传承利用项目符合城市更新、低效用地盘活利用等要求的，可以按照规定享受相关的土地、规划和不动产登记等政策。
条件许可行为
-/
def check_9c6f3c48c5e0_42 : Rule := ⟨.may, some "历史文化名城传承利用项目符合城市更新、低效用地盘活利用等要求的", none, "按照规定享受相关的土地、规划和不动产登记等政策"⟩
theorem rule_9c6f3c48c5e0_42 (x : Request) :
    basis check_9c6f3c48c5e0_42 x = .allowed ↔ established check_9c6f3c48c5e0_42 x :=
  basis_iff check_9c6f3c48c5e0_42 x
example : tests check_9c6f3c48c5e0_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e
原文节选
第三十条（节选）　城墙安全受到突发性威胁的，城墙保护管理机构可以直接采取可逆性临时抢险加固措施。
条件许可行为
-/
def check_36ace71d0dac_30 : Rule := ⟨.may, some "城墙安全受到突发性威胁的", some "城墙保护管理机构", "直接采取可逆性临时抢险加固措施"⟩
theorem rule_36ace71d0dac_30 (x : Request) :
    basis check_36ace71d0dac_30 x = .allowed ↔ established check_36ace71d0dac_30 x :=
  basis_iff check_36ace71d0dac_30 x
example : tests check_36ace71d0dac_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十八条（节选）　市人民代表大会可以对计划和预算中的重大事项或者特定问题组织调查。
主体许可行为
-/
def check_553514854e2c_28 : Rule := ⟨.may, none, some "市人民代表大会", "对计划和预算中的重大事项或者特定问题组织调查"⟩
theorem rule_553514854e2c_28 (x : Request) :
    basis check_553514854e2c_28 x = .allowed ↔ established check_553514854e2c_28 x :=
  basis_iff check_553514854e2c_28 x
example : tests check_553514854e2c_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第三十二条（节选）　常务委员会可以对计划和预算执行情况报告作出决议。
主体许可行为
-/
def check_553514854e2c_32 : Rule := ⟨.may, none, some "常务委员会", "对计划和预算执行情况报告作出决议"⟩
theorem rule_553514854e2c_32 (x : Request) :
    basis check_553514854e2c_32 x = .allowed ↔ established check_553514854e2c_32 x :=
  basis_iff check_553514854e2c_32 x
example : tests check_553514854e2c_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第三十四条（节选）　财经委员会可以通过审计机关对预算执行情况进行专项审计。
主体许可行为
-/
def check_553514854e2c_34 : Rule := ⟨.may, none, some "财经委员会", "通过审计机关对预算执行情况进行专项审计"⟩
theorem rule_553514854e2c_34 (x : Request) :
    basis check_553514854e2c_34 x = .allowed ↔ established check_553514854e2c_34 x :=
  basis_iff check_553514854e2c_34 x
example : tests check_553514854e2c_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十三条（节选）　市人民代表大会闭会期间，市人民代表大会常务委员会可以决定个别副市长的任免。
条件许可行为
-/
def check_7790d977aa8b_53 : Rule := ⟨.may, some "市人民代表大会闭会期间", some "市人民代表大会常务委员会", "决定个别副市长的任免"⟩
theorem rule_7790d977aa8b_53 (x : Request) :
    basis check_7790d977aa8b_53 x = .allowed ↔ established check_7790d977aa8b_53 x :=
  basis_iff check_7790d977aa8b_53 x
example : tests check_7790d977aa8b_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_7790d977aa8b_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_7790d977aa8b_58 (x : Request) :
    basis check_7790d977aa8b_58 x = .allowed ↔ established check_7790d977aa8b_58 x :=
  basis_iff check_7790d977aa8b_58 x
example : tests check_7790d977aa8b_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第十条（节选）　业主可以列席业主代表大会会议。
主体许可行为
-/
def check_0d36b2fd5de1_10 : Rule := ⟨.may, none, some "业主", "列席业主代表大会会议"⟩
theorem rule_0d36b2fd5de1_10 (x : Request) :
    basis check_0d36b2fd5de1_10 x = .allowed ↔ established check_0d36b2fd5de1_10 x :=
  basis_iff check_0d36b2fd5de1_10 x
example : tests check_0d36b2fd5de1_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第四十四条（节选）　物业服务企业违反物业服务合同约定或者损害业主权益的，业主可以依法申请仲裁或者向人民法院提起诉讼；
条件许可行为
-/
def check_0d36b2fd5de1_44 : Rule := ⟨.may, some "物业服务企业违反物业服务合同约定或者损害业主权益的", some "业主", "依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_0d36b2fd5de1_44 (x : Request) :
    basis check_0d36b2fd5de1_44 x = .allowed ↔ established check_0d36b2fd5de1_44 x :=
  basis_iff check_0d36b2fd5de1_44 x
example : tests check_0d36b2fd5de1_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第五十八条（节选）　物业服务企业、业主委员会有权要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失；
主体权利行使
-/
def check_0d36b2fd5de1_58 : Rule := ⟨.right, none, some "物业服务企业、业主委员会", "要求行为人停止侵害、消除危险、排除妨害、恢复原状、赔偿损失"⟩
theorem rule_0d36b2fd5de1_58 (x : Request) :
    basis check_0d36b2fd5de1_58 x = .entitled ↔ established check_0d36b2fd5de1_58 x :=
  basis_iff check_0d36b2fd5de1_58 x
example : tests check_0d36b2fd5de1_58 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第六十一条（节选）　业主对住宅专项维修资金、物业共用部位和共用设施设备经营所得收益、业主大会和业主委员会工作经费的收支情况有异议的，可以要求查询有关财务账簿；
条件许可行为
-/
def check_0d36b2fd5de1_61 : Rule := ⟨.may, some "业主对住宅专项维修资金、物业共用部位和共用设施设备经营所得收益、业主大会和业主委员会工作经费的收支情况有异议的", none, "要求查询有关财务账簿"⟩
theorem rule_0d36b2fd5de1_61 (x : Request) :
    basis check_0d36b2fd5de1_61 x = .allowed ↔ established check_0d36b2fd5de1_61 x :=
  basis_iff check_0d36b2fd5de1_61 x
example : tests check_0d36b2fd5de1_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第二十四条（节选）　职工可以逐年或者逐月提取住房公积金偿还购房贷款本息。
主体许可行为
-/
def check_3bb4f3e4859a_24 : Rule := ⟨.may, none, some "职工", "逐年或者逐月提取住房公积金偿还购房贷款本息"⟩
theorem rule_3bb4f3e4859a_24 (x : Request) :
    basis check_3bb4f3e4859a_24 x = .allowed ↔ established check_3bb4f3e4859a_24 x :=
  basis_iff check_3bb4f3e4859a_24 x
example : tests check_3bb4f3e4859a_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十九条（节选）　单位不为职工办理住房公积金账户变更登记、封存、转移、启封和住房公积金提取等手续的，职工可以凭相关证明材料向管理中心申请督促办理；
条件许可行为
-/
def check_3bb4f3e4859a_39 : Rule := ⟨.may, some "单位不为职工办理住房公积金账户变更登记、封存、转移、启封和住房公积金提取等手续的", some "职工", "凭相关证明材料向管理中心申请督促办理"⟩
theorem rule_3bb4f3e4859a_39 (x : Request) :
    basis check_3bb4f3e4859a_39 x = .allowed ↔ established check_3bb4f3e4859a_39 x :=
  basis_iff check_3bb4f3e4859a_39 x
example : tests check_3bb4f3e4859a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_62b28c224f87_32 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_62b28c224f87_32 (x : Request) :
    basis check_62b28c224f87_32 x = .allowed ↔ established check_62b28c224f87_32 x :=
  basis_iff check_62b28c224f87_32 x
example : tests check_62b28c224f87_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第三十一条（节选）　住宅小区没有业主大会和业主委员会的，可以先由物业服务企业代为组织实施。
条件许可行为
-/
def check_7856588b0f28_31 : Rule := ⟨.may, some "住宅小区没有业主大会和业主委员会的", none, "先由物业服务企业代为组织实施"⟩
theorem rule_7856588b0f28_31 (x : Request) :
    basis check_7856588b0f28_31 x = .allowed ↔ established check_7856588b0f28_31 x :=
  basis_iff check_7856588b0f28_31 x
example : tests check_7856588b0f28_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第五十六条（节选）　志愿者或者其直系亲属进入老龄后，可以将志愿者预存的养老志愿服务时间兑换同等时长的养老服务。
条件许可行为
-/
def check_bec7f38206cb_56 : Rule := ⟨.may, some "志愿者或者其直系亲属进入老龄后", none, "将志愿者预存的养老志愿服务时间兑换同等时长的养老服务"⟩
theorem rule_bec7f38206cb_56 (x : Request) :
    basis check_bec7f38206cb_56 x = .allowed ↔ established check_bec7f38206cb_56 x :=
  basis_iff check_bec7f38206cb_56 x
example : tests check_bec7f38206cb_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第三十七条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_6e31a4b6b7a9_37 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_6e31a4b6b7a9_37 (x : Request) :
    basis check_6e31a4b6b7a9_37 x = .allowed ↔ established check_6e31a4b6b7a9_37 x :=
  basis_iff check_6e31a4b6b7a9_37 x
example : tests check_6e31a4b6b7a9_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十二条（节选）　地方性法规案涉及本市重大事项或者各方面存在较大意见分歧的，可以间隔一次常务委员会会议审议或者经三次常务委员会会议审议后再交付表决。
条件许可行为
-/
def check_6e31a4b6b7a9_42 : Rule := ⟨.may, some "地方性法规案涉及本市重大事项或者各方面存在较大意见分歧的", none, "间隔一次常务委员会会议审议或者经三次常务委员会会议审议后再交付表决"⟩
theorem rule_6e31a4b6b7a9_42 (x : Request) :
    basis check_6e31a4b6b7a9_42 x = .allowed ↔ established check_6e31a4b6b7a9_42 x :=
  basis_iff check_6e31a4b6b7a9_42 x
example : tests check_6e31a4b6b7a9_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第七条（节选）　市场经营者和场内经营者可以依法成立或者加入行业协会。
主体许可行为
-/
def check_6b0c94a089c5_7 : Rule := ⟨.may, none, some "市场经营者和场内经营者", "依法成立或者加入行业协会"⟩
theorem rule_6b0c94a089c5_7 (x : Request) :
    basis check_6b0c94a089c5_7 x = .allowed ↔ established check_6b0c94a089c5_7 x :=
  basis_iff check_6b0c94a089c5_7 x
example : tests check_6b0c94a089c5_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十六条（节选）　城市更新、危房治理项目涉及产权调整的，可以按照调整后的产权依法申请不动产登记。
条件许可行为
-/
def check_569a40208a01_46 : Rule := ⟨.may, some "城市更新、危房治理项目涉及产权调整的", none, "按照调整后的产权依法申请不动产登记"⟩
theorem rule_569a40208a01_46 (x : Request) :
    basis check_569a40208a01_46 x = .allowed ↔ established check_569a40208a01_46 x :=
  basis_iff check_569a40208a01_46 x
example : tests check_569a40208a01_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十三条（节选）　城市管理行政主管部门发现建设项目涉嫌违法建设的，可以商请规划和自然资源行政主管部门出具规划意见后依法查处；
条件许可行为
-/
def check_569a40208a01_53 : Rule := ⟨.may, some "城市管理行政主管部门发现建设项目涉嫌违法建设的", none, "商请规划和自然资源行政主管部门出具规划意见后依法查处"⟩
theorem rule_569a40208a01_53 (x : Request) :
    basis check_569a40208a01_53 x = .allowed ↔ established check_569a40208a01_53 x :=
  basis_iff check_569a40208a01_53 x
example : tests check_569a40208a01_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第五十九条（节选）　逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_569a40208a01_59 : Rule := ⟨.may, some "逾期不改正的", none, "依法拆除"⟩
theorem rule_569a40208a01_59 (x : Request) :
    basis check_569a40208a01_59 x = .allowed ↔ established check_569a40208a01_59 x :=
  basis_iff check_569a40208a01_59 x
example : tests check_569a40208a01_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十三条（节选）　原址保护的地下不可移动文物适合展示的，可以采取博物馆、遗址公园等形式展示；
条件许可行为
-/
def check_e5fb432bb24b_23 : Rule := ⟨.may, some "原址保护的地下不可移动文物适合展示的", none, "采取博物馆、遗址公园等形式展示"⟩
theorem rule_e5fb432bb24b_23 (x : Request) :
    basis check_e5fb432bb24b_23 x = .allowed ↔ established check_e5fb432bb24b_23 x :=
  basis_iff check_e5fb432bb24b_23 x
example : tests check_e5fb432bb24b_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第三十五条（节选）　对行政复议决定仍不服的，可以依法提起行政诉讼。
条件许可行为
-/
def check_70a9780dd790_35 : Rule := ⟨.may, some "对行政复议决定仍不服的", none, "依法提起行政诉讼"⟩
theorem rule_70a9780dd790_35 (x : Request) :
    basis check_70a9780dd790_35 x = .allowed ↔ established check_70a9780dd790_35 x :=
  basis_iff check_70a9780dd790_35 x
example : tests check_70a9780dd790_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第八十一条（节选）　公民、法人或者其他组织认为城市管理相关部门及其工作人员的城市治理行为侵犯其合法权益的，有权依法申请行政复议、提起行政诉讼或者请求国家赔偿。
条件权利行使
-/
def check_d8a6dd6de064_81 : Rule := ⟨.right, some "公民、法人或者其他组织认为城市管理相关部门及其工作人员的城市治理行为侵犯其合法权益的", none, "依法申请行政复议、提起行政诉讼或者请求国家赔偿"⟩
theorem rule_d8a6dd6de064_81 (x : Request) :
    basis check_d8a6dd6de064_81 x = .entitled ↔ established check_d8a6dd6de064_81 x :=
  basis_iff check_d8a6dd6de064_81 x
example : tests check_d8a6dd6de064_81 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第八条（节选）　任何单位和个人有权对破坏绿化和绿化设施的行为进行投诉和举报。
主体权利行使
-/
def check_6b6011b9f5ed_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏绿化和绿化设施的行为进行投诉和举报"⟩
theorem rule_6b6011b9f5ed_8 (x : Request) :
    basis check_6b6011b9f5ed_8 x = .entitled ↔ established check_6b6011b9f5ed_8 x :=
  basis_iff check_6b6011b9f5ed_8 x
example : tests check_6b6011b9f5ed_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第九条（节选）　任何单位和个人有权对污染大气环境的行为进行投诉、举报。
主体权利行使
-/
def check_7be9f2a3a457_9 : Rule := ⟨.right, none, some "任何单位和个人", "对污染大气环境的行为进行投诉、举报"⟩
theorem rule_7be9f2a3a457_9 (x : Request) :
    basis check_7be9f2a3a457_9 x = .entitled ↔ established check_7be9f2a3a457_9 x :=
  basis_iff check_7be9f2a3a457_9 x
example : tests check_7be9f2a3a457_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十七条（节选）　新建、改建、扩建建设项目新增重点大气污染物排放总量指标的，可以按照有关规定通过排污权交易取得。
条件许可行为
-/
def check_7be9f2a3a457_17 : Rule := ⟨.may, some "新建、改建、扩建建设项目新增重点大气污染物排放总量指标的", none, "按照有关规定通过排污权交易取得"⟩
theorem rule_7be9f2a3a457_17 (x : Request) :
    basis check_7be9f2a3a457_17 x = .allowed ↔ established check_7be9f2a3a457_17 x :=
  basis_iff check_7be9f2a3a457_17 x
example : tests check_7be9f2a3a457_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十四条（节选）　市人民政府可以对排放黑烟等明显可视污染物的机动车采取限制行驶区域等排气污染防治措施。
主体许可行为
-/
def check_7be9f2a3a457_34 : Rule := ⟨.may, none, some "市人民政府", "对排放黑烟等明显可视污染物的机动车采取限制行驶区域等排气污染防治措施"⟩
theorem rule_7be9f2a3a457_34 (x : Request) :
    basis check_7be9f2a3a457_34 x = .allowed ↔ established check_7be9f2a3a457_34 x :=
  basis_iff check_7be9f2a3a457_34 x
example : tests check_7be9f2a3a457_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十六条（节选）　机动车、非道路移动机械所有人或者使用人有权选择有资质的排放检验机构进行排气污染检验。
主体权利行使
-/
def check_7be9f2a3a457_36 : Rule := ⟨.right, none, some "机动车、非道路移动机械所有人或者使用人", "选择有资质的排放检验机构进行排气污染检验"⟩
theorem rule_7be9f2a3a457_36 (x : Request) :
    basis check_7be9f2a3a457_36 x = .entitled ↔ established check_7be9f2a3a457_36 x :=
  basis_iff check_7be9f2a3a457_36 x
example : tests check_7be9f2a3a457_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十五条（节选）　见义勇为没有举荐人、申报人的，公安机关可以依照职责调查核实和评审后作出是否确认的决定。
条件许可行为
-/
def check_7f7dfbdd987e_15 : Rule := ⟨.may, some "见义勇为没有举荐人、申报人的", some "公安机关", "依照职责调查核实和评审后作出是否确认的决定"⟩
theorem rule_7f7dfbdd987e_15 (x : Request) :
    basis check_7f7dfbdd987e_15 x = .allowed ↔ established check_7f7dfbdd987e_15 x :=
  basis_iff check_7f7dfbdd987e_15 x
example : tests check_7f7dfbdd987e_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第十五条（节选）　妇女遭受上述侵害或者面临上述侵害现实危险的，可以向人民法院申请人身安全保护令、人格权侵害禁令。
条件许可行为
-/
def check_b4f23f7b5c93_15 : Rule := ⟨.may, some "妇女遭受上述侵害或者面临上述侵害现实危险的", none, "向人民法院申请人身安全保护令、人格权侵害禁令"⟩
theorem rule_b4f23f7b5c93_15 (x : Request) :
    basis check_b4f23f7b5c93_15 x = .allowed ↔ established check_b4f23f7b5c93_15 x :=
  basis_iff check_b4f23f7b5c93_15 x
example : tests check_b4f23f7b5c93_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb
原文节选
第二十四条（节选）　市、区人民政府和江北新区管理机构及其有关部门可以组织家政服务机构和家政服务人员统一购买相关保险并给予适当补贴。
主体许可行为
-/
def check_592ed8f3fb06_24 : Rule := ⟨.may, none, some "市、区人民政府和江北新区管理机构及其有关部门", "组织家政服务机构和家政服务人员统一购买相关保险并给予适当补贴"⟩
theorem rule_592ed8f3fb06_24 (x : Request) :
    basis check_592ed8f3fb06_24 x = .allowed ↔ established check_592ed8f3fb06_24 x :=
  basis_iff check_592ed8f3fb06_24 x
example : tests check_592ed8f3fb06_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二十六条（节选）　财政部门可以将保障和改善民生、促进基层依法治理、维护社会和谐稳定的法律服务纳入政府购买服务指导性目录。
主体许可行为
-/
def check_b837f99564d0_26 : Rule := ⟨.may, none, some "财政部门", "将保障和改善民生、促进基层依法治理、维护社会和谐稳定的法律服务纳入政府购买服务指导性目录"⟩
theorem rule_b837f99564d0_26 (x : Request) :
    basis check_b837f99564d0_26 x = .allowed ↔ established check_b837f99564d0_26 x :=
  basis_iff check_b837f99564d0_26 x
example : tests check_b837f99564d0_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第十条（节选）　志愿者协会可以在街道（镇）、社区（村）设立相应的志愿服务中心（队、站）等基层志愿服务组织。
主体许可行为
-/
def check_da3237635d9a_10 : Rule := ⟨.may, none, some "志愿者协会", "在街道（镇）、社区（村）设立相应的志愿服务中心（队、站）等基层志愿服务组织"⟩
theorem rule_da3237635d9a_10 (x : Request) :
    basis check_da3237635d9a_10 x = .allowed ↔ established check_da3237635d9a_10 x :=
  basis_iff check_da3237635d9a_10 x
example : tests check_da3237635d9a_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十一条（节选）　教育督导机构可以根据教育督导工作需要聘任一定数量的兼职督学。
主体许可行为
-/
def check_b2eec7f81bf0_11 : Rule := ⟨.may, none, some "教育督导机构", "根据教育督导工作需要聘任一定数量的兼职督学"⟩
theorem rule_b2eec7f81bf0_11 (x : Request) :
    basis check_b2eec7f81bf0_11 x = .allowed ↔ established check_b2eec7f81bf0_11 x :=
  basis_iff check_b2eec7f81bf0_11 x
example : tests check_b2eec7f81bf0_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第九条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议；
主体权利行使
-/
def check_df0d94c62513_9 : Rule := ⟨.right, none, some "任何单位和个人", "对文明行为促进工作提出意见和建议"⟩
theorem rule_df0d94c62513_9 (x : Request) :
    basis check_df0d94c62513_9 x = .entitled ↔ established check_df0d94c62513_9 x :=
  basis_iff check_df0d94c62513_9 x
example : tests check_df0d94c62513_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第三十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8467310cf4b0_32 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8467310cf4b0_32 (x : Request) :
    basis check_8467310cf4b0_32 x = .allowed ↔ established check_8467310cf4b0_32 x :=
  basis_iff check_8467310cf4b0_32 x
example : tests check_8467310cf4b0_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第四十六条（节选）　未成年人救助保护机构垫付上述费用的，有权向侵害人追偿。
条件权利行使
-/
def check_5e2eff7eb2ce_46 : Rule := ⟨.right, some "未成年人救助保护机构垫付上述费用的", none, "向侵害人追偿"⟩
theorem rule_5e2eff7eb2ce_46 (x : Request) :
    basis check_5e2eff7eb2ce_46 x = .entitled ↔ established check_5e2eff7eb2ce_46 x :=
  basis_iff check_5e2eff7eb2ce_46 x
example : tests check_5e2eff7eb2ce_46 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第三十六条（节选）　下肢残疾的，可以携带机动轮椅车进入上述场所。
条件许可行为
-/
def check_b6dd69a2af10_36 : Rule := ⟨.may, some "下肢残疾的", none, "携带机动轮椅车进入上述场所"⟩
theorem rule_b6dd69a2af10_36 (x : Request) :
    basis check_b6dd69a2af10_36 x = .allowed ↔ established check_b6dd69a2af10_36 x :=
  basis_iff check_b6dd69a2af10_36 x
example : tests check_b6dd69a2af10_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第四十条（节选）　依法行使监督管理权的有关主管部门对造成水环境污染行为未依法作出处理的，同级生态环境主管部门可以提请本级人民政府责成其依法履行职责。
条件许可行为
-/
def check_ef787242ea2c_40 : Rule := ⟨.may, some "依法行使监督管理权的有关主管部门对造成水环境污染行为未依法作出处理的", some "同级生态环境主管部门", "提请本级人民政府责成其依法履行职责"⟩
theorem rule_ef787242ea2c_40 (x : Request) :
    basis check_ef787242ea2c_40 x = .allowed ↔ established check_ef787242ea2c_40 x :=
  basis_iff check_ef787242ea2c_40 x
example : tests check_ef787242ea2c_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第三十二条（节选）　高等学校学生参加献血或者成功捐献造血干细胞的，可以享受学校德育学分考核加分。
条件许可行为
-/
def check_64ce80d6b047_32 : Rule := ⟨.may, some "高等学校学生参加献血或者成功捐献造血干细胞的", none, "享受学校德育学分考核加分"⟩
theorem rule_64ce80d6b047_32 (x : Request) :
    basis check_64ce80d6b047_32 x = .allowed ↔ established check_64ce80d6b047_32 x :=
  basis_iff check_64ce80d6b047_32 x
example : tests check_64ce80d6b047_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第八条（节选）　任何个人和单位有权向城市管理行政主管部门、镇人民政府、街道办事处投诉举报违反生活垃圾管理规定的行为。
主体权利行使
-/
def check_ed9d801dc2e4_8 : Rule := ⟨.right, none, some "任何个人和单位", "向城市管理行政主管部门、镇人民政府、街道办事处投诉举报违反生活垃圾管理规定的行为"⟩
theorem rule_ed9d801dc2e4_8 (x : Request) :
    basis check_ed9d801dc2e4_8 x = .entitled ↔ established check_ed9d801dc2e4_8 x :=
  basis_iff check_ed9d801dc2e4_8 x
example : tests check_ed9d801dc2e4_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第二十七条（节选）　个人和单位可以将可回收物交售给再生资源回收经营者。
主体许可行为
-/
def check_ed9d801dc2e4_27 : Rule := ⟨.may, none, some "个人和单位", "将可回收物交售给再生资源回收经营者"⟩
theorem rule_ed9d801dc2e4_27 (x : Request) :
    basis check_ed9d801dc2e4_27 x = .allowed ↔ established check_ed9d801dc2e4_27 x :=
  basis_iff check_ed9d801dc2e4_27 x
example : tests check_ed9d801dc2e4_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第三十一条（节选）　电梯需要更新、改造、修理的，可以按照规定申请使用物业专项维修资金。
条件许可行为
-/
def check_f55a0c3ff2b0_31 : Rule := ⟨.may, some "电梯需要更新、改造、修理的", none, "按照规定申请使用物业专项维修资金"⟩
theorem rule_f55a0c3ff2b0_31 (x : Request) :
    basis check_f55a0c3ff2b0_31 x = .allowed ↔ established check_f55a0c3ff2b0_31 x :=
  basis_iff check_f55a0c3ff2b0_31 x
example : tests check_f55a0c3ff2b0_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构可以对本行政区域内的优秀专利项目或者优秀发明人、优秀设计人给予奖励。
主体许可行为
-/
def check_719bc0378481_9 : Rule := ⟨.may, none, some "市、区人民政府和江北新区管理机构", "对本行政区域内的优秀专利项目或者优秀发明人、优秀设计人给予奖励"⟩
theorem rule_719bc0378481_9 (x : Request) :
    basis check_719bc0378481_9 x = .allowed ↔ established check_719bc0378481_9 x :=
  basis_iff check_719bc0378481_9 x
example : tests check_719bc0378481_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十一条（节选）　行政机关、人民调解组织、行业调解组织或者其他依法设立的调解组织调解达成具有民事合同性质协议的，当事人可以依法向人民法院申请司法确认。
条件许可行为
-/
def check_719bc0378481_31 : Rule := ⟨.may, some "行政机关、人民调解组织、行业调解组织或者其他依法设立的调解组织调解达成具有民事合同性质协议的", some "当事人", "依法向人民法院申请司法确认"⟩
theorem rule_719bc0378481_31 (x : Request) :
    basis check_719bc0378481_31 x = .allowed ↔ established check_719bc0378481_31 x :=
  basis_iff check_719bc0378481_31 x
example : tests check_719bc0378481_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十二条（节选）　社会信用主体认为公共信用信息归集、应用等相关管理活动中的行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_515e0fb155dc_62 : Rule := ⟨.may, some "社会信用主体认为公共信用信息归集、应用等相关管理活动中的行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_515e0fb155dc_62 (x : Request) :
    basis check_515e0fb155dc_62 x = .allowed ↔ established check_515e0fb155dc_62 x :=
  basis_iff check_515e0fb155dc_62 x
example : tests check_515e0fb155dc_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第十六条（节选）　科学技术研究开发机构、高等学校利用财政性资金形成的科技成果在一定时期内没有转化的，可以按照有关规定免费向企业开放。
条件许可行为
-/
def check_3287e27298cb_16 : Rule := ⟨.may, some "科学技术研究开发机构、高等学校利用财政性资金形成的科技成果在一定时期内没有转化的", none, "按照有关规定免费向企业开放"⟩
theorem rule_3287e27298cb_16 (x : Request) :
    basis check_3287e27298cb_16 x = .allowed ↔ established check_3287e27298cb_16 x :=
  basis_iff check_3287e27298cb_16 x
example : tests check_3287e27298cb_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十三条（节选）　城乡建设行政主管部门可以根据管线建设计划对城乡基础设施建设计划进行优化调整、统筹协调。
主体许可行为
-/
def check_6713cf1183f8_23 : Rule := ⟨.may, none, some "城乡建设行政主管部门", "根据管线建设计划对城乡基础设施建设计划进行优化调整、统筹协调"⟩
theorem rule_6713cf1183f8_23 (x : Request) :
    basis check_6713cf1183f8_23 x = .allowed ↔ established check_6713cf1183f8_23 x :=
  basis_iff check_6713cf1183f8_23 x
example : tests check_6713cf1183f8_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第二十条（节选）　保护责任人不具备修缮能力的，可以通过文化和旅游行政主管部门向市、区人民政府或者江北新区管理机构申请修缮支持。
条件许可行为
-/
def check_95c5d8b0a110_20 : Rule := ⟨.may, some "保护责任人不具备修缮能力的", none, "通过文化和旅游行政主管部门向市、区人民政府或者江北新区管理机构申请修缮支持"⟩
theorem rule_95c5d8b0a110_20 (x : Request) :
    basis check_95c5d8b0a110_20 x = .allowed ↔ established check_95c5d8b0a110_20 x :=
  basis_iff check_95c5d8b0a110_20 x
example : tests check_95c5d8b0a110_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第六条（节选）　任何单位和个人有权制止和检举侵占、破坏航道以及其他影响航道畅通的行为。
主体权利行使
-/
def check_24d951f38b16_6 : Rule := ⟨.right, none, some "任何单位和个人", "制止和检举侵占、破坏航道以及其他影响航道畅通的行为"⟩
theorem rule_24d951f38b16_6 (x : Request) :
    basis check_24d951f38b16_6 x = .entitled ↔ established check_24d951f38b16_6 x :=
  basis_iff check_24d951f38b16_6 x
example : tests check_24d951f38b16_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十二条（节选）　道路施工采取其他措施难以保证道路交通安全时，公安机关交通管理部门可以采取限制通行等措施。
条件许可行为
-/
def check_e3b6f3942ad4_32 : Rule := ⟨.may, some "道路施工采取其他措施难以保证道路交通安全时", some "公安机关交通管理部门", "采取限制通行等措施"⟩
theorem rule_e3b6f3942ad4_32 (x : Request) :
    basis check_e3b6f3942ad4_32 x = .allowed ↔ established check_e3b6f3942ad4_32 x :=
  basis_iff check_e3b6f3942ad4_32 x
example : tests check_e3b6f3942ad4_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十四条（节选）　公安机关交通管理部门可以根据交通技术监控记录资料对行人、乘车人和非机动车驾驶人依法予以处罚。
主体许可行为
-/
def check_e3b6f3942ad4_64 : Rule := ⟨.may, none, some "公安机关交通管理部门", "根据交通技术监控记录资料对行人、乘车人和非机动车驾驶人依法予以处罚"⟩
theorem rule_e3b6f3942ad4_64 (x : Request) :
    basis check_e3b6f3942ad4_64 x = .allowed ↔ established check_e3b6f3942ad4_64 x :=
  basis_iff check_e3b6f3942ad4_64 x
example : tests check_e3b6f3942ad4_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第七十五条（节选）　造成交通堵塞的，可以处以二百元罚款。
条件许可行为
-/
def check_e3b6f3942ad4_75 : Rule := ⟨.may, some "造成交通堵塞的", none, "处以二百元罚款"⟩
theorem rule_e3b6f3942ad4_75 (x : Request) :
    basis check_e3b6f3942ad4_75 x = .allowed ↔ established check_e3b6f3942ad4_75 x :=
  basis_iff check_e3b6f3942ad4_75 x
example : tests check_e3b6f3942ad4_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十七条（节选）　捐献执行人因故不能执行的，可以委托他人或者捐献人生前所在单位或者居住地的社区居（村）民委员会通知接受单位。
条件许可行为
-/
def check_54df3155a453_17 : Rule := ⟨.may, some "捐献执行人因故不能执行的", none, "委托他人或者捐献人生前所在单位或者居住地的社区居（村）民委员会通知接受单位"⟩
theorem rule_54df3155a453_17 (x : Request) :
    basis check_54df3155a453_17 x = .allowed ↔ established check_54df3155a453_17 x :=
  basis_iff check_54df3155a453_17 x
example : tests check_54df3155a453_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十二条（节选）　具有完全民事行为能力的自然人自愿在身故后捐献器官的，可以持有效身份证件向市红十字会办理器官捐献登记。
条件许可行为
-/
def check_54df3155a453_22 : Rule := ⟨.may, some "具有完全民事行为能力的自然人自愿在身故后捐献器官的", none, "持有效身份证件向市红十字会办理器官捐献登记"⟩
theorem rule_54df3155a453_22 (x : Request) :
    basis check_54df3155a453_22 x = .allowed ↔ established check_54df3155a453_22 x :=
  basis_iff check_54df3155a453_22 x
example : tests check_54df3155a453_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第八条（节选）　任何单位和个人有权对相关违法行为进行劝阻、制止、检举或者控告。
主体权利行使
-/
def check_3cadbf8f573a_8 : Rule := ⟨.right, none, some "任何单位和个人", "对相关违法行为进行劝阻、制止、检举或者控告"⟩
theorem rule_3cadbf8f573a_8 (x : Request) :
    basis check_3cadbf8f573a_8 x = .entitled ↔ established check_3cadbf8f573a_8 x :=
  basis_iff check_3cadbf8f573a_8 x
example : tests check_3cadbf8f573a_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十一条（节选）　公民、法人和其他组织可以向文化行政主管部门提出申请或者建议列入名录的项目。
主体许可行为
-/
def check_d17ffa001aa2_11 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向文化行政主管部门提出申请或者建议列入名录的项目"⟩
theorem rule_d17ffa001aa2_11 (x : Request) :
    basis check_d17ffa001aa2_11 x = .allowed ↔ established check_d17ffa001aa2_11 x :=
  basis_iff check_d17ffa001aa2_11 x
example : tests check_d17ffa001aa2_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十二条（节选）　公民可以自行申请代表性传承人人选。
主体许可行为
-/
def check_d17ffa001aa2_12 : Rule := ⟨.may, none, some "公民", "自行申请代表性传承人人选"⟩
theorem rule_d17ffa001aa2_12 (x : Request) :
    basis check_d17ffa001aa2_12 x = .allowed ↔ established check_d17ffa001aa2_12 x :=
  basis_iff check_d17ffa001aa2_12 x
example : tests check_d17ffa001aa2_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十三条（节选）　属高新技术项目外汇平衡确有困难的，可以适当放宽审批条件。
条件许可行为
-/
def check_d2c817345546_23 : Rule := ⟨.may, some "属高新技术项目外汇平衡确有困难的", none, "适当放宽审批条件"⟩
theorem rule_d2c817345546_23 (x : Request) :
    basis check_d2c817345546_23 x = .allowed ↔ established check_d2c817345546_23 x :=
  basis_iff check_d2c817345546_23 x
example : tests check_d2c817345546_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三十七条（节选）　台湾同胞投资者因商务活动需要从本市出境前往其他国家的，可以按照有关规定申请办理中华人民共和国护照。
条件许可行为
-/
def check_d2c817345546_37 : Rule := ⟨.may, some "台湾同胞投资者因商务活动需要从本市出境前往其他国家的", none, "按照有关规定申请办理中华人民共和国护照"⟩
theorem rule_d2c817345546_37 (x : Request) :
    basis check_d2c817345546_37 x = .allowed ↔ established check_d2c817345546_37 x :=
  basis_iff check_d2c817345546_37 x
example : tests check_d2c817345546_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十三条（节选）　台湾同胞投资者和台湾同胞投资企业可以获得南京市授予的荣誉称号。
主体许可行为
-/
def check_d2c817345546_43 : Rule := ⟨.may, none, some "台湾同胞投资者和台湾同胞投资企业", "获得南京市授予的荣誉称号"⟩
theorem rule_d2c817345546_43 (x : Request) :
    basis check_d2c817345546_43 x = .allowed ↔ established check_d2c817345546_43 x :=
  basis_iff check_d2c817345546_43 x
example : tests check_d2c817345546_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
