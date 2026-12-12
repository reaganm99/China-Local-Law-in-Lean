import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十一条（节选）　各社会团体和组织以及公民有权对用人单位招聘人员、公共职业介绍机构、职业中介机构的中介服务等活动中的违法行为进行检举和控告。
主体权利行使
-/
def check_114b03176ccc_21 : Rule := ⟨.right, none, some "各社会团体和组织以及公民", "对用人单位招聘人员、公共职业介绍机构、职业中介机构的中介服务等活动中的违法行为进行检举和控告"⟩
theorem rule_114b03176ccc_21 (x : Request) :
    basis check_114b03176ccc_21 x = .entitled ↔ established check_114b03176ccc_21 x :=
  basis_iff check_114b03176ccc_21 x
example : tests check_114b03176ccc_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十五条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_3cb1c0258161_65 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_3cb1c0258161_65 (x : Request) :
    basis check_3cb1c0258161_65 x = .allowed ↔ established check_3cb1c0258161_65 x :=
  basis_iff check_3cb1c0258161_65 x
example : tests check_3cb1c0258161_65 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十三条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_d46332588422_63 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_d46332588422_63 (x : Request) :
    basis check_d46332588422_63 x = .allowed ↔ established check_d46332588422_63 x :=
  basis_iff check_d46332588422_63 x
example : tests check_d46332588422_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十六条（节选）　市人民代表大会举行会议时，市人民代表大会代表可以对各方面工作提出建议、批评和意见。
条件许可行为
-/
def check_d46332588422_66 : Rule := ⟨.may, some "市人民代表大会举行会议时", some "市人民代表大会代表", "对各方面工作提出建议、批评和意见"⟩
theorem rule_d46332588422_66 (x : Request) :
    basis check_d46332588422_66 x = .allowed ↔ established check_d46332588422_66 x :=
  basis_iff check_d46332588422_66 x
example : tests check_d46332588422_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十一条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_d46332588422_71 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_d46332588422_71 (x : Request) :
    basis check_d46332588422_71 x = .allowed ↔ established check_d46332588422_71 x :=
  basis_iff check_d46332588422_71 x
example : tests check_d46332588422_71 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十条（节选）　用水户确需增加用水量的，可以向供水主管部门申请追加。
条件许可行为
-/
def check_dd076b7da067_50 : Rule := ⟨.may, some "用水户确需增加用水量的", none, "向供水主管部门申请追加"⟩
theorem rule_dd076b7da067_50 (x : Request) :
    basis check_dd076b7da067_50 x = .allowed ↔ established check_dd076b7da067_50 x :=
  basis_iff check_dd076b7da067_50 x
example : tests check_dd076b7da067_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第五条（节选）　嘎查村民委员会、居民委员会、社区服务站或者物业服务企业可以对管理区内居民投诉的犬只扰民纠纷进行调解。
主体许可行为
-/
def check_b1f6bf4449de_5 : Rule := ⟨.may, none, some "嘎查村民委员会、居民委员会、社区服务站或者物业服务企业", "对管理区内居民投诉的犬只扰民纠纷进行调解"⟩
theorem rule_b1f6bf4449de_5 (x : Request) :
    basis check_b1f6bf4449de_5 x = .allowed ↔ established check_b1f6bf4449de_5 x :=
  basis_iff check_b1f6bf4449de_5 x
example : tests check_b1f6bf4449de_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第八条（节选）　用水单位自建再生水利用设施和净化设施的，可以给予用水权配置支持。
条件许可行为
-/
def check_17accc1d7e15_8 : Rule := ⟨.may, some "用水单位自建再生水利用设施和净化设施的", none, "给予用水权配置支持"⟩
theorem rule_17accc1d7e15_8 (x : Request) :
    basis check_17accc1d7e15_8 x = .allowed ↔ established check_17accc1d7e15_8 x :=
  basis_iff check_17accc1d7e15_8 x
example : tests check_17accc1d7e15_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第十一条（节选）　劳动者有权查询本人工资支付清单及相关资料。
主体权利行使
-/
def check_14d503fd401a_11 : Rule := ⟨.right, none, some "劳动者", "查询本人工资支付清单及相关资料"⟩
theorem rule_14d503fd401a_11 (x : Request) :
    basis check_14d503fd401a_11 x = .entitled ↔ established check_14d503fd401a_11 x :=
  basis_iff check_14d503fd401a_11 x
example : tests check_14d503fd401a_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十九条（节选）　逾期不能提供或者拒绝提供的，劳动保障行政部门可以根据劳动者的投诉以及相关证据依法处理。
条件许可行为
-/
def check_14d503fd401a_29 : Rule := ⟨.may, some "逾期不能提供或者拒绝提供的", some "劳动保障行政部门", "根据劳动者的投诉以及相关证据依法处理"⟩
theorem rule_14d503fd401a_29 (x : Request) :
    basis check_14d503fd401a_29 x = .allowed ↔ established check_14d503fd401a_29 x :=
  basis_iff check_14d503fd401a_29 x
example : tests check_14d503fd401a_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第三十条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_16cacf10d39e_30 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_16cacf10d39e_30 (x : Request) :
    basis check_16cacf10d39e_30 x = .allowed ↔ established check_16cacf10d39e_30 x :=
  basis_iff check_16cacf10d39e_30 x
example : tests check_16cacf10d39e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十三条（节选）　市和旗县区城乡规划主管部门和镇人民政府可以组织编制重要地块的修建性详细规划。
主体许可行为
-/
def check_4bcc27febdad_23 : Rule := ⟨.may, none, some "市和旗县区城乡规划主管部门和镇人民政府", "组织编制重要地块的修建性详细规划"⟩
theorem rule_4bcc27febdad_23 (x : Request) :
    basis check_4bcc27febdad_23 x = .allowed ↔ established check_4bcc27febdad_23 x :=
  basis_iff check_4bcc27febdad_23 x
example : tests check_4bcc27febdad_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第三十八条（节选）　现状用地性质与土地使用证或者相关权属证明文件登记的用途以及规划用地性质相符的，可以按照自有用地申请建设。
条件许可行为
-/
def check_4bcc27febdad_38 : Rule := ⟨.may, some "现状用地性质与土地使用证或者相关权属证明文件登记的用途以及规划用地性质相符的", none, "按照自有用地申请建设"⟩
theorem rule_4bcc27febdad_38 (x : Request) :
    basis check_4bcc27febdad_38 x = .allowed ↔ established check_4bcc27febdad_38 x :=
  basis_iff check_4bcc27febdad_38 x
example : tests check_4bcc27febdad_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第四十七条（节选）　情况复杂不能当场告知的，可以延长至五个工作日。
条件许可行为
-/
def check_4bcc27febdad_47 : Rule := ⟨.may, some "情况复杂不能当场告知的", none, "延长至五个工作日"⟩
theorem rule_4bcc27febdad_47 (x : Request) :
    basis check_4bcc27febdad_47 x = .allowed ↔ established check_4bcc27febdad_47 x :=
  basis_iff check_4bcc27febdad_47 x
example : tests check_4bcc27febdad_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十五条（节选）　城市更新范围内物业权利人腾退协议签约比例达到百分之九十以上的，实施主体与未签约物业权利人可以向旗县区人民政府申请调解；
条件许可行为
-/
def check_ece0151f5db6_25 : Rule := ⟨.may, some "城市更新范围内物业权利人腾退协议签约比例达到百分之九十以上的", some "实施主体与未签约物业权利人", "向旗县区人民政府申请调解"⟩
theorem rule_ece0151f5db6_25 (x : Request) :
    basis check_ece0151f5db6_25 x = .allowed ↔ established check_ece0151f5db6_25 x :=
  basis_iff check_ece0151f5db6_25 x
example : tests check_ece0151f5db6_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十八条（节选）　涉及通过转让、置换等方式归集产权的，可以灵活采用不同登记类型提供服务。
条件许可行为
-/
def check_ece0151f5db6_38 : Rule := ⟨.may, some "涉及通过转让、置换等方式归集产权的", none, "灵活采用不同登记类型提供服务"⟩
theorem rule_ece0151f5db6_38 (x : Request) :
    basis check_ece0151f5db6_38 x = .allowed ↔ established check_ece0151f5db6_38 x :=
  basis_iff check_ece0151f5db6_38 x
example : tests check_ece0151f5db6_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第十四条（节选）　排污单位可以将污染防治设施委托第三方机构运营。
主体许可行为
-/
def check_c5a1cc5473a8_14 : Rule := ⟨.may, none, some "排污单位", "将污染防治设施委托第三方机构运营"⟩
theorem rule_c5a1cc5473a8_14 (x : Request) :
    basis check_c5a1cc5473a8_14 x = .allowed ↔ established check_c5a1cc5473a8_14 x :=
  basis_iff check_c5a1cc5473a8_14 x
example : tests check_c5a1cc5473a8_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十八条（节选）　建设单位可以将符合移交标准的市政设施按照职责管理权限移交至市政设施管理机构进行养护、维修。
主体许可行为
-/
def check_2adbdcce9b70_18 : Rule := ⟨.may, none, some "建设单位", "将符合移交标准的市政设施按照职责管理权限移交至市政设施管理机构进行养护、维修"⟩
theorem rule_2adbdcce9b70_18 (x : Request) :
    basis check_2adbdcce9b70_18 x = .allowed ↔ established check_2adbdcce9b70_18 x :=
  basis_iff check_2adbdcce9b70_18 x
example : tests check_2adbdcce9b70_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第五条（节选）　任何单位和个人有权对违反建筑垃圾管理规定的行为向市和旗县区人民政府市容环境卫生主管部门进行投诉、举报。
主体权利行使
-/
def check_93474a5f59a9_5 : Rule := ⟨.right, none, some "任何单位和个人", "对违反建筑垃圾管理规定的行为向市和旗县区人民政府市容环境卫生主管部门进行投诉、举报"⟩
theorem rule_93474a5f59a9_5 (x : Request) :
    basis check_93474a5f59a9_5 x = .entitled ↔ established check_93474a5f59a9_5 x :=
  basis_iff check_93474a5f59a9_5 x
example : tests check_93474a5f59a9_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第二十条（节选）　市和旗县区人民政府交通运输主管部门和公安机关可以采取固定站点检测、流动检测及技术监控等方式对货物运输车辆进行超限超载检查。
主体许可行为
-/
def check_9192bddd54e8_20 : Rule := ⟨.may, none, some "市和旗县区人民政府交通运输主管部门和公安机关", "采取固定站点检测、流动检测及技术监控等方式对货物运输车辆进行超限超载检查"⟩
theorem rule_9192bddd54e8_20 (x : Request) :
    basis check_9192bddd54e8_20 x = .allowed ↔ established check_9192bddd54e8_20 x :=
  basis_iff check_9192bddd54e8_20 x
example : tests check_9192bddd54e8_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第十二条（节选）　不能亲自照料的，可以按照老年人的意愿委托他人或者养老机构等照料。
条件许可行为
-/
def check_a54a85d9a01c_12 : Rule := ⟨.may, some "不能亲自照料的", none, "按照老年人的意愿委托他人或者养老机构等照料"⟩
theorem rule_a54a85d9a01c_12 (x : Request) :
    basis check_a54a85d9a01c_12 x = .allowed ↔ established check_a54a85d9a01c_12 x :=
  basis_iff check_a54a85d9a01c_12 x
example : tests check_a54a85d9a01c_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三十七条（节选）　老年人因其合法权益受到侵害提起诉讼交纳诉讼费确有困难的，可以按照有关规定缓交、减交或者免交；
条件许可行为
-/
def check_a54a85d9a01c_37 : Rule := ⟨.may, some "老年人因其合法权益受到侵害提起诉讼交纳诉讼费确有困难的", none, "按照有关规定缓交、减交或者免交"⟩
theorem rule_a54a85d9a01c_37 (x : Request) :
    basis check_a54a85d9a01c_37 x = .allowed ↔ established check_a54a85d9a01c_37 x :=
  basis_iff check_a54a85d9a01c_37 x
example : tests check_a54a85d9a01c_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十二条（节选）　老年人和老年人组织有权向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议。
主体权利行使
-/
def check_a54a85d9a01c_42 : Rule := ⟨.right, none, some "老年人和老年人组织", "向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议"⟩
theorem rule_a54a85d9a01c_42 (x : Request) :
    basis check_a54a85d9a01c_42 x = .entitled ↔ established check_a54a85d9a01c_42 x :=
  basis_iff check_a54a85d9a01c_42 x
example : tests check_a54a85d9a01c_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
