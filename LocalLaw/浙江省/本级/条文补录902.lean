import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十四条（节选）　受援人愿意支付有关费用的，可以继续提供法律服务。
条件许可行为
-/
def check_8bd008931384_24 : Rule := ⟨.may, some "受援人愿意支付有关费用的", none, "继续提供法律服务"⟩
theorem rule_8bd008931384_24 (x : Request) :
    basis check_8bd008931384_24 x = .allowed ↔ established check_8bd008931384_24 x :=
  basis_iff check_8bd008931384_24 x
example : tests check_8bd008931384_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十八条（节选）　所在机构赔偿后，可以向有关法律援助人员追偿。
条件许可行为
-/
def check_8bd008931384_28 : Rule := ⟨.may, some "所在机构赔偿后", none, "向有关法律援助人员追偿"⟩
theorem rule_8bd008931384_28 (x : Request) :
    basis check_8bd008931384_28 x = .allowed ↔ established check_8bd008931384_28 x :=
  basis_iff check_8bd008931384_28 x
example : tests check_8bd008931384_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十一条（节选）　公安机关、有关部门以及服务管理机构的工作人员在履行流动人口服务管理职责时，可以要求流动人口出示《浙江省居住证》；
条件许可行为
-/
def check_cd41d87a21bb_21 : Rule := ⟨.may, some "公安机关、有关部门以及服务管理机构的工作人员在履行流动人口服务管理职责时", none, "要求流动人口出示《浙江省居住证》"⟩
theorem rule_cd41d87a21bb_21 (x : Request) :
    basis check_cd41d87a21bb_21 x = .allowed ↔ established check_cd41d87a21bb_21 x :=
  basis_iff check_cd41d87a21bb_21 x
example : tests check_cd41d87a21bb_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十五条（节选）　情形严重时，可以采取强制性的应急措施。
条件许可行为
-/
def check_1ff1733f35b3_35 : Rule := ⟨.may, some "情形严重时", none, "采取强制性的应急措施"⟩
theorem rule_1ff1733f35b3_35 (x : Request) :
    basis check_1ff1733f35b3_35 x = .allowed ↔ established check_1ff1733f35b3_35 x :=
  basis_iff check_1ff1733f35b3_35 x
example : tests check_1ff1733f35b3_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十二条（节选）　当事人对人民政府的处理决定不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_2b02537c1054_12 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_2b02537c1054_12 (x : Request) :
    basis check_2b02537c1054_12 x = .allowed ↔ established check_2b02537c1054_12 x :=
  basis_iff check_2b02537c1054_12 x
example : tests check_2b02537c1054_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第十五条（节选）　设区的市或者县（市、区）人民政府可以向省林业主管部门提出列为省级重要湿地的申请。
主体许可行为
-/
def check_bb778b941e24_15 : Rule := ⟨.may, none, some "设区的市或者县（市、区）人民政府", "向省林业主管部门提出列为省级重要湿地的申请"⟩
theorem rule_bb778b941e24_15 (x : Request) :
    basis check_bb778b941e24_15 x = .allowed ↔ established check_bb778b941e24_15 x :=
  basis_iff check_bb778b941e24_15 x
example : tests check_bb778b941e24_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第四十一条（节选）　燃气用户对管道燃气计量表准确度有异议的，可以委托法定计量检定机构检定。
条件许可行为
-/
def check_f8c3d578aea2_41 : Rule := ⟨.may, some "燃气用户对管道燃气计量表准确度有异议的", none, "委托法定计量检定机构检定"⟩
theorem rule_f8c3d578aea2_41 (x : Request) :
    basis check_f8c3d578aea2_41 x = .allowed ↔ established check_f8c3d578aea2_41 x :=
  basis_iff check_f8c3d578aea2_41 x
example : tests check_f8c3d578aea2_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第九条（节选）　业主可以以幢、单元或者楼层等为单位推选业主代表。
主体许可行为
-/
def check_5c9164b4ade8_9 : Rule := ⟨.may, none, some "业主", "以幢、单元或者楼层等为单位推选业主代表"⟩
theorem rule_5c9164b4ade8_9 (x : Request) :
    basis check_5c9164b4ade8_9 x = .allowed ↔ established check_5c9164b4ade8_9 x :=
  basis_iff check_5c9164b4ade8_9 x
example : tests check_5c9164b4ade8_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十条（节选）　业主、非业主使用人在物业使用中发生权益争议的，可以要求所在地街道办事处、乡镇人民政府或者县（市、区）物业主管部门调解。
条件许可行为
-/
def check_5c9164b4ade8_50 : Rule := ⟨.may, some "业主、非业主使用人在物业使用中发生权益争议的", none, "要求所在地街道办事处、乡镇人民政府或者县（市、区）物业主管部门调解"⟩
theorem rule_5c9164b4ade8_50 (x : Request) :
    basis check_5c9164b4ade8_50 x = .allowed ↔ established check_5c9164b4ade8_50 x :=
  basis_iff check_5c9164b4ade8_50 x
example : tests check_5c9164b4ade8_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十五条（节选）　相关业主、非业主使用人可以依法提起诉讼。
主体许可行为
-/
def check_5c9164b4ade8_55 : Rule := ⟨.may, none, some "相关业主、非业主使用人", "依法提起诉讼"⟩
theorem rule_5c9164b4ade8_55 (x : Request) :
    basis check_5c9164b4ade8_55 x = .allowed ↔ established check_5c9164b4ade8_55 x :=
  basis_iff check_5c9164b4ade8_55 x
example : tests check_5c9164b4ade8_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十五条（节选）　特种设备生产、使用单位履行法定的检验、检测义务时，有权自主选择委托有资质的特种设备检验、检测机构。
条件权利行使
-/
def check_1b573c856149_15 : Rule := ⟨.right, some "特种设备生产、使用单位履行法定的检验、检测义务时", none, "自主选择委托有资质的特种设备检验、检测机构"⟩
theorem rule_1b573c856149_15 (x : Request) :
    basis check_1b573c856149_15 x = .entitled ↔ established check_1b573c856149_15 x :=
  basis_iff check_1b573c856149_15 x
example : tests check_1b573c856149_15 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十一条（节选）　生态环境主管部门发现同级有关部门未依法履行生态环境保护职责的，可以提请本级人民政府进行约谈、通报；
条件许可行为
-/
def check_2f965052cd82_61 : Rule := ⟨.may, some "生态环境主管部门发现同级有关部门未依法履行生态环境保护职责的", none, "提请本级人民政府进行约谈、通报"⟩
theorem rule_2f965052cd82_61 (x : Request) :
    basis check_2f965052cd82_61 x = .allowed ↔ established check_2f965052cd82_61 x :=
  basis_iff check_2f965052cd82_61 x
example : tests check_2f965052cd82_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十三条（节选）　人大街道工作机构组织召开街道居民议事组织会议时，可以要求街道办事处通报辖区内年度生态环境状况和环境保护情况。
条件许可行为
-/
def check_2f965052cd82_63 : Rule := ⟨.may, some "人大街道工作机构组织召开街道居民议事组织会议时", none, "要求街道办事处通报辖区内年度生态环境状况和环境保护情况"⟩
theorem rule_2f965052cd82_63 (x : Request) :
    basis check_2f965052cd82_63 x = .allowed ↔ established check_2f965052cd82_63 x :=
  basis_iff check_2f965052cd82_63 x
example : tests check_2f965052cd82_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第三十四条（节选）　各级人民政府或者生活垃圾管理部门可以通过购买服务等方式开展生活垃圾清扫、收集、运输、处理工作。
主体许可行为
-/
def check_8356279fe0f8_34 : Rule := ⟨.may, none, some "各级人民政府或者生活垃圾管理部门", "通过购买服务等方式开展生活垃圾清扫、收集、运输、处理工作"⟩
theorem rule_8356279fe0f8_34 (x : Request) :
    basis check_8356279fe0f8_34 x = .allowed ↔ established check_8356279fe0f8_34 x :=
  basis_iff check_8356279fe0f8_34 x
example : tests check_8356279fe0f8_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十八条（节选）　执行有序用电仍不能保障当日电力供需平衡的，电网调度机构可以按照经批准的超电网供电能力限电序位表进行限电。
条件许可行为
-/
def check_db3c70e51283_38 : Rule := ⟨.may, some "执行有序用电仍不能保障当日电力供需平衡的", some "电网调度机构", "按照经批准的超电网供电能力限电序位表进行限电"⟩
theorem rule_db3c70e51283_38 (x : Request) :
    basis check_db3c70e51283_38 x = .allowed ↔ established check_db3c70e51283_38 x :=
  basis_iff check_db3c70e51283_38 x
example : tests check_db3c70e51283_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第四十条（节选）　执行有序用电或者因超电网供电能力、供电事故进行限电的，供电企业可以按照规定程序启动可中断负荷。
条件许可行为
-/
def check_db3c70e51283_40 : Rule := ⟨.may, some "执行有序用电或者因超电网供电能力、供电事故进行限电的", some "供电企业", "按照规定程序启动可中断负荷"⟩
theorem rule_db3c70e51283_40 (x : Request) :
    basis check_db3c70e51283_40 x = .allowed ↔ established check_db3c70e51283_40 x :=
  basis_iff check_db3c70e51283_40 x
example : tests check_db3c70e51283_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第四十八条（节选）　同一住址共同居住生活的居民人数较多的，可以按照省有关规定申请增加阶梯电量基数或者申请执行居民合表电价。
条件许可行为
-/
def check_db3c70e51283_48 : Rule := ⟨.may, some "同一住址共同居住生活的居民人数较多的", none, "按照省有关规定申请增加阶梯电量基数或者申请执行居民合表电价"⟩
theorem rule_db3c70e51283_48 (x : Request) :
    basis check_db3c70e51283_48 x = .allowed ↔ established check_db3c70e51283_48 x :=
  basis_iff check_db3c70e51283_48 x
example : tests check_db3c70e51283_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十条（节选）　用户对用电计量装置准确性有异议且不认可现场检测结果的，可以委托计量检定机构进行检定；
条件许可行为
-/
def check_db3c70e51283_50 : Rule := ⟨.may, some "用户对用电计量装置准确性有异议且不认可现场检测结果的", none, "委托计量检定机构进行检定"⟩
theorem rule_db3c70e51283_50 (x : Request) :
    basis check_db3c70e51283_50 x = .allowed ↔ established check_db3c70e51283_50 x :=
  basis_iff check_db3c70e51283_50 x
example : tests check_db3c70e51283_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十五条（节选）　林木所有人、管理人逾期未修剪的，电力设施所有人、管理人可以按照兼顾电力线路保护和林木正常生长的原则进行修剪；
条件许可行为
-/
def check_db3c70e51283_65 : Rule := ⟨.may, some "林木所有人、管理人逾期未修剪的", some "电力设施所有人、管理人", "按照兼顾电力线路保护和林木正常生长的原则进行修剪"⟩
theorem rule_db3c70e51283_65 (x : Request) :
    basis check_db3c70e51283_65 x = .allowed ↔ established check_db3c70e51283_65 x :=
  basis_iff check_db3c70e51283_65 x
example : tests check_db3c70e51283_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十六条（节选）　特困供养人员可以自行选择供养形式。
主体许可行为
-/
def check_f99aa438d81a_16 : Rule := ⟨.may, none, some "特困供养人员", "自行选择供养形式"⟩
theorem rule_f99aa438d81a_16 (x : Request) :
    basis check_f99aa438d81a_16 x = .allowed ↔ established check_f99aa438d81a_16 x :=
  basis_iff check_f99aa438d81a_16 x
example : tests check_f99aa438d81a_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第四十条（节选）　救助金额较小的，县（市、区）民政部门可以委托乡镇人民政府、街道办事处审批。
条件许可行为
-/
def check_f99aa438d81a_40 : Rule := ⟨.may, some "救助金额较小的", some "县（市、区）民政部门", "委托乡镇人民政府、街道办事处审批"⟩
theorem rule_f99aa438d81a_40 (x : Request) :
    basis check_f99aa438d81a_40 x = .allowed ↔ established check_f99aa438d81a_40 x :=
  basis_iff check_f99aa438d81a_40 x
example : tests check_f99aa438d81a_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第二十八条（节选）　被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的，公安机关可以责令其接受社区戒毒。
条件许可行为
-/
def check_45cded9256a2_28 : Rule := ⟨.may, some "被责令接受社区康复的人员拒绝接受社区康复或者严重违反社区康复协议的", some "公安机关", "责令其接受社区戒毒"⟩
theorem rule_45cded9256a2_28 (x : Request) :
    basis check_45cded9256a2_28 x = .allowed ↔ established check_45cded9256a2_28 x :=
  basis_iff check_45cded9256a2_28 x
example : tests check_45cded9256a2_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十二条（节选）　县级以上人民政府可以聘请相关领域的专家学者担任首席科学传播专家。
主体许可行为
-/
def check_3d9c7892e2ec_42 : Rule := ⟨.may, none, some "县级以上人民政府", "聘请相关领域的专家学者担任首席科学传播专家"⟩
theorem rule_3d9c7892e2ec_42 (x : Request) :
    basis check_3d9c7892e2ec_42 x = .allowed ↔ established check_3d9c7892e2ec_42 x :=
  basis_iff check_3d9c7892e2ec_42 x
example : tests check_3d9c7892e2ec_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十六条（节选）　用人单位、城镇个体劳动者逾期拒不缴纳基本养老保险费的，地方税务机关可以依法采取保全措施或者强制征收措施。
条件许可行为
-/
def check_e81b1a594a42_56 : Rule := ⟨.may, some "用人单位、城镇个体劳动者逾期拒不缴纳基本养老保险费的", some "地方税务机关", "依法采取保全措施或者强制征收措施"⟩
theorem rule_e81b1a594a42_56 (x : Request) :
    basis check_e81b1a594a42_56 x = .allowed ↔ established check_e81b1a594a42_56 x :=
  basis_iff check_e81b1a594a42_56 x
example : tests check_e81b1a594a42_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a1f8b4002e0
原文节选
第五条（节选）　蚕种生产者、经营者可以依法自愿成立或者参加行业协会。
主体许可行为
-/
def check_ea62e8493e30_5 : Rule := ⟨.may, none, some "蚕种生产者、经营者", "依法自愿成立或者参加行业协会"⟩
theorem rule_ea62e8493e30_5 (x : Request) :
    basis check_ea62e8493e30_5 x = .allowed ↔ established check_ea62e8493e30_5 x :=
  basis_iff check_ea62e8493e30_5 x
example : tests check_ea62e8493e30_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第七条（节选）　见义勇为人员可以向公安机关申请确认其见义勇为行为。
主体许可行为
-/
def check_a218555e218d_7 : Rule := ⟨.may, none, some "见义勇为人员", "向公安机关申请确认其见义勇为行为"⟩
theorem rule_a218555e218d_7 (x : Request) :
    basis check_a218555e218d_7 x = .allowed ↔ established check_a218555e218d_7 x :=
  basis_iff check_a218555e218d_7 x
example : tests check_a218555e218d_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十四条（节选）　有关单位可以对见义勇为人员颁发奖金和给予其他奖励。
主体许可行为
-/
def check_a218555e218d_14 : Rule := ⟨.may, none, some "有关单位", "对见义勇为人员颁发奖金和给予其他奖励"⟩
theorem rule_a218555e218d_14 (x : Request) :
    basis check_a218555e218d_14 x = .allowed ↔ established check_a218555e218d_14 x :=
  basis_iff check_a218555e218d_14 x
example : tests check_a218555e218d_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十六条（节选）　见义勇为伤亡人员参加基本医疗、工伤保险的，行为发生地县（市、区）公安机关可以根据情况书面通知社会保险机构先行支付有关费用。
条件许可行为
-/
def check_a218555e218d_16 : Rule := ⟨.may, some "见义勇为伤亡人员参加基本医疗、工伤保险的", some "行为发生地县（市、区）公安机关", "根据情况书面通知社会保险机构先行支付有关费用"⟩
theorem rule_a218555e218d_16 (x : Request) :
    basis check_a218555e218d_16 x = .allowed ↔ established check_a218555e218d_16 x :=
  basis_iff check_a218555e218d_16 x
example : tests check_a218555e218d_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第八条（节选）　任何单位、个人有权举报违法建筑和违法建设行为。
主体权利行使
-/
def check_da4b94333363_8 : Rule := ⟨.right, none, some "任何单位、个人", "举报违法建筑和违法建设行为"⟩
theorem rule_da4b94333363_8 (x : Request) :
    basis check_da4b94333363_8 x = .entitled ↔ established check_da4b94333363_8 x :=
  basis_iff check_da4b94333363_8 x
example : tests check_da4b94333363_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十六条（节选）　当事人不自行拆除或者申请拆除违法建筑的行为符合《中华人民共和国行政强制法》规定的代履行条件的，自然资源主管部门或者乡镇人民政府可以依法实施代履行。
条件许可行为
-/
def check_da4b94333363_16 : Rule := ⟨.may, some "当事人不自行拆除或者申请拆除违法建筑的行为符合《中华人民共和国行政强制法》规定的代履行条件的", some "自然资源主管部门或者乡镇人民政府", "依法实施代履行"⟩
theorem rule_da4b94333363_16 (x : Request) :
    basis check_da4b94333363_16 x = .allowed ↔ established check_da4b94333363_16 x :=
  basis_iff check_da4b94333363_16 x
example : tests check_da4b94333363_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十六条（节选）　要求铁路建设工程执行相关地方标准的，可以将地方标准纳入招投标文件并在合同中明确约定。
条件许可行为
-/
def check_e87d283d2616_16 : Rule := ⟨.may, some "要求铁路建设工程执行相关地方标准的", none, "将地方标准纳入招投标文件并在合同中明确约定"⟩
theorem rule_e87d283d2616_16 (x : Request) :
    basis check_e87d283d2616_16 x = .allowed ↔ established check_e87d283d2616_16 x :=
  basis_iff check_e87d283d2616_16 x
example : tests check_e87d283d2616_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第十一条（节选）　被派遣劳动者有权推举代表与劳务派遣单位进行集体协商。
主体权利行使
-/
def check_b368bf21137f_11 : Rule := ⟨.right, none, some "被派遣劳动者", "推举代表与劳务派遣单位进行集体协商"⟩
theorem rule_b368bf21137f_11 (x : Request) :
    basis check_b368bf21137f_11 x = .entitled ↔ established check_b368bf21137f_11 x :=
  basis_iff check_b368bf21137f_11 x
example : tests check_b368bf21137f_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十四条（节选）　单位和个人可以向所在地文化行政部门申报非物质文化遗产名录项目；
主体许可行为
-/
def check_27d97e437ab1_14 : Rule := ⟨.may, none, some "单位和个人", "向所在地文化行政部门申报非物质文化遗产名录项目"⟩
theorem rule_27d97e437ab1_14 (x : Request) :
    basis check_27d97e437ab1_14 x = .allowed ↔ established check_27d97e437ab1_14 x :=
  basis_iff check_27d97e437ab1_14 x
example : tests check_27d97e437ab1_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第六条（节选）　县级以上人民代表大会可以根据需要成立预算审查小组。
主体许可行为
-/
def check_010f64d20836_6 : Rule := ⟨.may, none, some "县级以上人民代表大会", "根据需要成立预算审查小组"⟩
theorem rule_010f64d20836_6 (x : Request) :
    basis check_010f64d20836_6 x = .allowed ↔ established check_010f64d20836_6 x :=
  basis_iff check_010f64d20836_6 x
example : tests check_010f64d20836_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第十九条（节选）　各级人民代表大会会议期间，财政经济委员会或者财政预算审查委员会可以召开预算专题审查会。
条件许可行为
-/
def check_010f64d20836_19 : Rule := ⟨.may, some "各级人民代表大会会议期间", some "财政经济委员会或者财政预算审查委员会", "召开预算专题审查会"⟩
theorem rule_010f64d20836_19 (x : Request) :
    basis check_010f64d20836_19 x = .allowed ↔ established check_010f64d20836_19 x :=
  basis_iff check_010f64d20836_19 x
example : tests check_010f64d20836_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十六条（节选）　县级以上人民代表大会常务委员会听取和审议审计工作报告时，可以要求被审计单位主要负责人到会听取常务委员会组成人员的审议意见。
条件许可行为
-/
def check_010f64d20836_36 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会听取和审议审计工作报告时", none, "要求被审计单位主要负责人到会听取常务委员会组成人员的审议意见"⟩
theorem rule_010f64d20836_36 (x : Request) :
    basis check_010f64d20836_36 x = .allowed ↔ established check_010f64d20836_36 x :=
  basis_iff check_010f64d20836_36 x
example : tests check_010f64d20836_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会可以对审计查出问题整改情况进行满意度测评、专题询问、质询或者组织特定问题调查；
主体许可行为
-/
def check_010f64d20836_39 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "对审计查出问题整改情况进行满意度测评、专题询问、质询或者组织特定问题调查"⟩
theorem rule_010f64d20836_39 (x : Request) :
    basis check_010f64d20836_39 x = .allowed ↔ established check_010f64d20836_39 x :=
  basis_iff check_010f64d20836_39 x
example : tests check_010f64d20836_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第五十条（节选）　县级以上人民政府有关部门可以委托符合法律规定条件的风景名胜区管理机构行使行政处罚权。
主体许可行为
-/
def check_5e3d94522811_50 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", "委托符合法律规定条件的风景名胜区管理机构行使行政处罚权"⟩
theorem rule_5e3d94522811_50 (x : Request) :
    basis check_5e3d94522811_50 x = .allowed ↔ established check_5e3d94522811_50 x :=
  basis_iff check_5e3d94522811_50 x
example : tests check_5e3d94522811_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十九条（节选）　任何组织或者个人有权投诉、举报食品小作坊、小餐饮店、小食杂店和食品摊贩的违法行为。
主体权利行使
-/
def check_e8f2963ffbec_19 : Rule := ⟨.right, none, some "任何组织或者个人", "投诉、举报食品小作坊、小餐饮店、小食杂店和食品摊贩的违法行为"⟩
theorem rule_e8f2963ffbec_19 (x : Request) :
    basis check_e8f2963ffbec_19 x = .entitled ↔ established check_e8f2963ffbec_19 x :=
  basis_iff check_e8f2963ffbec_19 x
example : tests check_e8f2963ffbec_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
