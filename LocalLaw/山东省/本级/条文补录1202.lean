import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十一条（节选）　有关部门和单位应当依照法律、行政法规和国家有关规定对其法定代表人或者主要负责人、实际控制人进行失信惩戒。
依指定依据办理
-/
def check_f9a29fdd18d4_31 : Rule := ⟨.basis, "有关部门和单位", "依照法律、行政法规和国家有关规定", "对其法定代表人或者主要负责人、实际控制人进行失信惩戒"⟩
theorem rule_f9a29fdd18d4_31 (e : Evidence) :
    review check_f9a29fdd18d4_31 e = .complete ↔ fulfilled check_f9a29fdd18d4_31 e :=
  complete_iff check_f9a29fdd18d4_31 e
example : tests check_f9a29fdd18d4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第八条（节选）　县级以上社会科学界联合会应当定期对本行政区域内公民社会科学素质状况进行监测评估。
周期办理
-/
def check_43925676c8d7_8 : Rule := ⟨.period, "县级以上社会科学界联合会", "定期", "对本行政区域内公民社会科学素质状况进行监测评估"⟩
theorem rule_43925676c8d7_8 (e : Evidence) :
    review check_43925676c8d7_8 e = .complete ↔ fulfilled check_43925676c8d7_8 e :=
  complete_iff check_43925676c8d7_8 e
example : tests check_43925676c8d7_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第九条（节选）　县级以上社会科学界联合会应当会同有关部门建立社会科学普及工作协调机制，
会同办理
-/
def check_43925676c8d7_9 : Rule := ⟨.joint, "县级以上社会科学界联合会", "会同有关部门", "建立社会科学普及工作协调机制"⟩
theorem rule_43925676c8d7_9 (e : Evidence) :
    review check_43925676c8d7_9 e = .complete ↔ fulfilled check_43925676c8d7_9 e :=
  complete_iff check_43925676c8d7_9 e
example : tests check_43925676c8d7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十五条（节选）　公安派出所、居民委员会、村民委员会、被告人或者罪犯所在单位、被告人或者罪犯近亲属等，应当如实提供相关信息并为调查评估给予必要协助。
如实提供
-/
def check_510e976a94a3_15 : Rule := ⟨.truthful, "公安派出所、居民委员会、村民委员会、被告人或者罪犯所在单位、被告人或者罪犯近亲属等，", "如实", "提供相关信息并为调查评估给予必要协助"⟩
theorem rule_510e976a94a3_15 (e : Evidence) :
    review check_510e976a94a3_15 e = .complete ↔ fulfilled check_510e976a94a3_15 e :=
  complete_iff check_510e976a94a3_15 e
example : tests check_510e976a94a3_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十八条（节选）　社区矫正机构、受委托的司法所应当按照有关规定定期对社区矫正对象实施评估考核，
依指定依据办理
-/
def check_510e976a94a3_28 : Rule := ⟨.basis, "社区矫正机构、受委托的司法所", "按照有关规定", "定期对社区矫正对象实施评估考核"⟩
theorem rule_510e976a94a3_28 (e : Evidence) :
    review check_510e976a94a3_28 e = .complete ↔ fulfilled check_510e976a94a3_28 e :=
  complete_iff check_510e976a94a3_28 e
example : tests check_510e976a94a3_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处收到通知后，应当立即对未成年人、生活不能自理人员进行妥善安置，
立即办理
-/
def check_6858842852fa_44 : Rule := ⟨.time, "乡镇人民政府、街道办事处收到通知后，", "立即", "对未成年人、生活不能自理人员进行妥善安置"⟩
theorem rule_6858842852fa_44 (e : Evidence) :
    review check_6858842852fa_44 e = .complete ↔ fulfilled check_6858842852fa_44 e :=
  complete_iff check_6858842852fa_44 e
example : tests check_6858842852fa_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第八条（节选）　省人民政府农业农村、林业主管部门应当按照国家有关规定开展种质资源普查、收集、整理、鉴定、登记、保存、交流、利用等工作，
依指定依据办理
-/
def check_d9e5e12fe0d8_8 : Rule := ⟨.basis, "省人民政府农业农村、林业主管部门", "按照国家有关规定", "开展种质资源普查、收集、整理、鉴定、登记、保存、交流、利用等工作"⟩
theorem rule_d9e5e12fe0d8_8 (e : Evidence) :
    review check_d9e5e12fe0d8_8 e = .complete ↔ fulfilled check_d9e5e12fe0d8_8 e :=
  complete_iff check_d9e5e12fe0d8_8 e
example : tests check_d9e5e12fe0d8_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第二十六条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当按照国家有关规定进行登记；
依指定依据办理
-/
def check_d9e5e12fe0d8_26 : Rule := ⟨.basis, "列入国家非主要农作物登记目录的品种，在推广前", "按照国家有关规定", "进行登记"⟩
theorem rule_d9e5e12fe0d8_26 (e : Evidence) :
    review check_d9e5e12fe0d8_26 e = .complete ↔ fulfilled check_d9e5e12fe0d8_26 e :=
  complete_iff check_d9e5e12fe0d8_26 e
example : tests check_d9e5e12fe0d8_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第四十六条（节选）　省人民政府科学技术行政部门应当会同有关部门完善利用财政性资金购置的大型科学仪器、设备共享制度，
会同办理
-/
def check_4b91f803c4ce_46 : Rule := ⟨.joint, "省人民政府科学技术行政部门", "会同有关部门", "完善利用财政性资金购置的大型科学仪器、设备共享制度"⟩
theorem rule_4b91f803c4ce_46 (e : Evidence) :
    review check_4b91f803c4ce_46 e = .complete ↔ fulfilled check_4b91f803c4ce_46 e :=
  complete_iff check_4b91f803c4ce_46 e
example : tests check_4b91f803c4ce_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第十六条（节选）　对监督检查中发现的税收违法行为，应当及时通知税务机关。
及时办理
-/
def check_9dc624140249_16 : Rule := ⟨.time, "对监督检查中发现的税收违法行为，", "及时", "通知税务机关"⟩
theorem rule_9dc624140249_16 (e : Evidence) :
    review check_9dc624140249_16 e = .complete ↔ fulfilled check_9dc624140249_16 e :=
  complete_iff check_9dc624140249_16 e
example : tests check_9dc624140249_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八条（节选）　县级以上人民政府有关部门、乡镇人民政府、街道办事处应当定期组织开展突发事件应对法律、法规和应急知识的宣传教育，
周期办理
-/
def check_b3e14f148fa0_8 : Rule := ⟨.period, "县级以上人民政府有关部门、乡镇人民政府、街道办事处", "定期", "组织开展突发事件应对法律、法规和应急知识的宣传教育"⟩
theorem rule_b3e14f148fa0_8 (e : Evidence) :
    review check_b3e14f148fa0_8 e = .complete ↔ fulfilled check_b3e14f148fa0_8 e :=
  complete_iff check_b3e14f148fa0_8 e
example : tests check_b3e14f148fa0_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十五条（节选）　突发事件应急处置工作结束后，履行统一领导职责的人民政府应当立即组织对突发事件造成的损失进行调查评估，
立即办理
-/
def check_b3e14f148fa0_85 : Rule := ⟨.time, "突发事件应急处置工作结束后，履行统一领导职责的人民政府", "立即", "组织对突发事件造成的损失进行调查评估"⟩
theorem rule_b3e14f148fa0_85 (e : Evidence) :
    review check_b3e14f148fa0_85 e = .complete ↔ fulfilled check_b3e14f148fa0_85 e :=
  complete_iff check_b3e14f148fa0_85 e
example : tests check_b3e14f148fa0_85 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第四十九条（节选）　发生突发事件，引起粮食市场供求关系和价格异常波动时，县级以上人民政府发展改革、农业农村、粮食和储备、市场监督管理等主管部门应当及时将粮食市场有关情况向本级人民政府和上一级人民政府主管部门报告。
及时办理
-/
def check_3d89f5a2f877_49 : Rule := ⟨.time, "发生突发事件，引起粮食市场供求关系和价格异常波动时，县级以上人民政府发展改革、农业农村、粮食和储备、市场监督管理等主管部门", "及时", "将粮食市场有关情况向本级人民政府和上一级人民政府主管部门报告"⟩
theorem rule_3d89f5a2f877_49 (e : Evidence) :
    review check_3d89f5a2f877_49 e = .complete ↔ fulfilled check_3d89f5a2f877_49 e :=
  complete_iff check_3d89f5a2f877_49 e
example : tests check_3d89f5a2f877_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十四条（节选）　发现家庭成员有心理健康问题，应当及时帮助其到专业机构咨询或者就医。
及时办理
-/
def check_2ea357cf28ea_14 : Rule := ⟨.time, "发现家庭成员有心理健康问题，", "及时", "帮助其到专业机构咨询或者就医"⟩
theorem rule_2ea357cf28ea_14 (e : Evidence) :
    review check_2ea357cf28ea_14 e = .complete ↔ fulfilled check_2ea357cf28ea_14 e :=
  complete_iff check_2ea357cf28ea_14 e
example : tests check_2ea357cf28ea_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十八条（节选）　严重精神障碍患者或者疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关应当立即采取措施予以制止，
立即办理
-/
def check_2ea357cf28ea_38 : Rule := ⟨.time, "严重精神障碍患者或者疑似精神障碍患者发生伤害自身、危害他人安全的行为，或者有伤害自身、危害他人安全的危险的，其近亲属、所在单位、当地公安机关", "立即", "采取措施予以制止"⟩
theorem rule_2ea357cf28ea_38 (e : Evidence) :
    review check_2ea357cf28ea_38 e = .complete ↔ fulfilled check_2ea357cf28ea_38 e :=
  complete_iff check_2ea357cf28ea_38 e
example : tests check_2ea357cf28ea_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四十二条（节选）　严重精神障碍患者出院或者被解除强制医疗回到社区后，乡镇人民政府、街道办事处应当及时组织有关单位与患者监护人签订看护协议。
及时办理
-/
def check_2ea357cf28ea_42 : Rule := ⟨.time, "严重精神障碍患者出院或者被解除强制医疗回到社区后，乡镇人民政府、街道办事处", "及时", "组织有关单位与患者监护人签订看护协议"⟩
theorem rule_2ea357cf28ea_42 (e : Evidence) :
    review check_2ea357cf28ea_42 e = .complete ↔ fulfilled check_2ea357cf28ea_42 e :=
  complete_iff check_2ea357cf28ea_42 e
example : tests check_2ea357cf28ea_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十三条（节选）　发生自然灾害、事故灾难、公共卫生事件等突发事件时，红十字会对上述实物难以处置的，应当及时向同级人民政府报告，
及时办理
-/
def check_4a2b9f1a077d_23 : Rule := ⟨.time, "发生自然灾害、事故灾难、公共卫生事件等突发事件时，红十字会对上述实物难以处置的，", "及时", "向同级人民政府报告"⟩
theorem rule_4a2b9f1a077d_23 (e : Evidence) :
    review check_4a2b9f1a077d_23 e = .complete ↔ fulfilled check_4a2b9f1a077d_23 e :=
  complete_iff check_4a2b9f1a077d_23 e
example : tests check_4a2b9f1a077d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第三十条（节选）　具备条件的国有红色文化遗存应当免费向社会公众开放。
免费办理
-/
def check_da4d6a09815e_30 : Rule := ⟨.free, "具备条件的国有红色文化遗存", "免费", "向社会公众开放"⟩
theorem rule_da4d6a09815e_30 (e : Evidence) :
    review check_da4d6a09815e_30 e = .complete ↔ fulfilled check_da4d6a09815e_30 e :=
  complete_iff check_da4d6a09815e_30 e
example : tests check_da4d6a09815e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十条（节选）　养老机构、老年人活动场所应当按照有关规定设置安全辅具。
依指定依据办理
-/
def check_e3e16226b9ab_50 : Rule := ⟨.basis, "养老机构、老年人活动场所", "按照有关规定", "设置安全辅具"⟩
theorem rule_e3e16226b9ab_50 (e : Evidence) :
    review check_e3e16226b9ab_50 e = .complete ↔ fulfilled check_e3e16226b9ab_50 e :=
  complete_iff check_e3e16226b9ab_50 e
example : tests check_e3e16226b9ab_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十七条（节选）　用人单位对疑似职业病的劳动者，应当及时组织复查和治疗；
及时办理
-/
def check_35c975c35eb8_27 : Rule := ⟨.time, "用人单位对疑似职业病的劳动者，", "及时", "组织复查和治疗"⟩
theorem rule_35c975c35eb8_27 (e : Evidence) :
    review check_35c975c35eb8_27 e = .complete ↔ fulfilled check_35c975c35eb8_27 e :=
  complete_iff check_35c975c35eb8_27 e
example : tests check_35c975c35eb8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十四条（节选）　涉及取用水的相关规划和需要办理取水许可的建设项目，应当按照国家和省有关规定开展水资源论证；
依指定依据办理
-/
def check_227739402b9a_14 : Rule := ⟨.basis, "涉及取用水的相关规划和需要办理取水许可的建设项目，", "按照国家和省有关规定", "开展水资源论证"⟩
theorem rule_227739402b9a_14 (e : Evidence) :
    review check_227739402b9a_14 e = .complete ↔ fulfilled check_227739402b9a_14 e :=
  complete_iff check_227739402b9a_14 e
example : tests check_227739402b9a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十条（节选）　县级以上人民政府发展改革、工业和信息化、财政、住房城乡建设、农业农村、水行政、税务等部门，应当根据国家有关规定对节水项目给予税费减免和资金支持。
依指定依据办理
-/
def check_227739402b9a_40 : Rule := ⟨.basis, "县级以上人民政府发展改革、工业和信息化、财政、住房城乡建设、农业农村、水行政、税务等部门，", "根据国家有关规定", "对节水项目给予税费减免和资金支持"⟩
theorem rule_227739402b9a_40 (e : Evidence) :
    review check_227739402b9a_40 e = .complete ↔ fulfilled check_227739402b9a_40 e :=
  complete_iff check_227739402b9a_40 e
example : tests check_227739402b9a_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十五条（节选）　用药人应当定期对库存药品进行检查，
周期办理
-/
def check_e5fa8420741b_15 : Rule := ⟨.period, "用药人", "定期", "对库存药品进行检查"⟩
theorem rule_e5fa8420741b_15 (e : Evidence) :
    review check_e5fa8420741b_15 e = .complete ↔ fulfilled check_e5fa8420741b_15 e :=
  complete_iff check_e5fa8420741b_15 e
example : tests check_e5fa8420741b_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十二条（节选）　省药品监督管理部门应当定期对药品质量检查和检验的结果进行公告。
周期办理
-/
def check_e5fa8420741b_32 : Rule := ⟨.period, "省药品监督管理部门", "定期", "对药品质量检查和检验的结果进行公告"⟩
theorem rule_e5fa8420741b_32 (e : Evidence) :
    review check_e5fa8420741b_32 e = .complete ↔ fulfilled check_e5fa8420741b_32 e :=
  complete_iff check_e5fa8420741b_32 e
example : tests check_e5fa8420741b_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十四条（节选）　行政执法机关在行政执法活动中形成的检查记录、证据材料、执法文书等，应当按照国家和省有关规定进行收集、整理、立卷、归档，
依指定依据办理
-/
def check_127d0f78f220_14 : Rule := ⟨.basis, "行政执法机关在行政执法活动中形成的检查记录、证据材料、执法文书等，", "按照国家和省有关规定", "进行收集、整理、立卷、归档"⟩
theorem rule_127d0f78f220_14 (e : Evidence) :
    review check_127d0f78f220_14 e = .complete ↔ fulfilled check_127d0f78f220_14 e :=
  complete_iff check_127d0f78f220_14 e
example : tests check_127d0f78f220_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十条（节选）　因见义勇为死亡的人员生前扶养的直系亲属、见义勇为致残人员及其扶养的直系亲属，符合社会救助条件的，民政部门应当按照有关规定给予救助。
依指定依据办理
-/
def check_0e08a8f891a9_30 : Rule := ⟨.basis, "因见义勇为死亡的人员生前扶养的直系亲属、见义勇为致残人员及其扶养的直系亲属，符合社会救助条件的，民政部门", "按照有关规定", "给予救助"⟩
theorem rule_0e08a8f891a9_30 (e : Evidence) :
    review check_0e08a8f891a9_30 e = .complete ↔ fulfilled check_0e08a8f891a9_30 e :=
  complete_iff check_0e08a8f891a9_30 e
example : tests check_0e08a8f891a9_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三十条（节选）　规划审批机关在接到生态环境影响跟踪评价报告或者生态环境主管部门的建议后，应当及时组织论证，
及时办理
-/
def check_93c4d81f64b3_30 : Rule := ⟨.time, "规划审批机关在接到生态环境影响跟踪评价报告或者生态环境主管部门的建议后，", "及时", "组织论证"⟩
theorem rule_93c4d81f64b3_30 (e : Evidence) :
    review check_93c4d81f64b3_30 e = .complete ↔ fulfilled check_93c4d81f64b3_30 e :=
  complete_iff check_93c4d81f64b3_30 e
example : tests check_93c4d81f64b3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第二十二条（节选）　县级以上人民政府财政部门应当及时将监督检查情况和发现的违反财政法律、法规、规章及有关政策的重大问题，
及时办理
-/
def check_cd437c1825a7_22 : Rule := ⟨.time, "县级以上人民政府财政部门", "及时", "将监督检查情况和发现的违反财政法律、法规、规章及有关政策的重大问题"⟩
theorem rule_cd437c1825a7_22 (e : Evidence) :
    review check_cd437c1825a7_22 e = .complete ↔ fulfilled check_cd437c1825a7_22 e :=
  complete_iff check_cd437c1825a7_22 e
example : tests check_cd437c1825a7_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第二十五条（节选）　县级以上人民政府退役军人工作主管部门和乡镇人民政府、街道办事处应当定期了解掌握退役军人的专业特长和教育培训、就业创业需求，
周期办理
-/
def check_264d51e8f2ad_25 : Rule := ⟨.period, "县级以上人民政府退役军人工作主管部门和乡镇人民政府、街道办事处", "定期", "了解掌握退役军人的专业特长和教育培训、就业创业需求"⟩
theorem rule_264d51e8f2ad_25 (e : Evidence) :
    review check_264d51e8f2ad_25 e = .complete ↔ fulfilled check_264d51e8f2ad_25 e :=
  complete_iff check_264d51e8f2ad_25 e
example : tests check_264d51e8f2ad_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第三十四条（节选）　县级以上人民政府人力资源社会保障、财政等部门，应当及时将下岗失业退役军人纳入失业人员特别职业培训计划、职业技能培训等范围，
及时办理
-/
def check_264d51e8f2ad_34 : Rule := ⟨.time, "县级以上人民政府人力资源社会保障、财政等部门，", "及时", "将下岗失业退役军人纳入失业人员特别职业培训计划、职业技能培训等范围"⟩
theorem rule_264d51e8f2ad_34 (e : Evidence) :
    review check_264d51e8f2ad_34 e = .complete ↔ fulfilled check_264d51e8f2ad_34 e :=
  complete_iff check_264d51e8f2ad_34 e
example : tests check_264d51e8f2ad_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第四十一条（节选）　对破坏通信基础设施或者危害通信基础设施安全的违法行为，公安机关应当及时依法查处。
及时办理
-/
def check_4df7a8190f50_41 : Rule := ⟨.time, "对破坏通信基础设施或者危害通信基础设施安全的违法行为，公安机关", "及时", "依法查处"⟩
theorem rule_4df7a8190f50_41 (e : Evidence) :
    review check_4df7a8190f50_41 e = .complete ↔ fulfilled check_4df7a8190f50_41 e :=
  complete_iff check_4df7a8190f50_41 e
example : tests check_4df7a8190f50_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十七条（节选）　机动车维修经营者应当按照国家有关规定实行价格公示制度、维修质量检验制度、维修竣工出厂合格证制度和质量保证期制度，
依指定依据办理
-/
def check_9086c9792e3b_37 : Rule := ⟨.basis, "机动车维修经营者", "按照国家有关规定", "实行价格公示制度、维修质量检验制度、维修竣工出厂合格证制度和质量保证期制度"⟩
theorem rule_9086c9792e3b_37 (e : Evidence) :
    review check_9086c9792e3b_37 e = .complete ↔ fulfilled check_9086c9792e3b_37 e :=
  complete_iff check_9086c9792e3b_37 e
example : tests check_9086c9792e3b_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第四十四条（节选）　机动车驾驶员培训单位应当按照国家有关规定对教练车进行定期维护和检测。
依指定依据办理
-/
def check_9086c9792e3b_44 : Rule := ⟨.basis, "机动车驾驶员培训单位", "按照国家有关规定", "对教练车进行定期维护和检测"⟩
theorem rule_9086c9792e3b_44 (e : Evidence) :
    review check_9086c9792e3b_44 e = .complete ↔ fulfilled check_9086c9792e3b_44 e :=
  complete_iff check_9086c9792e3b_44 e
example : tests check_9086c9792e3b_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第五十九条（节选）　对受理的投诉，应当及时处理并限期予以答复。
及时办理
-/
def check_9086c9792e3b_59 : Rule := ⟨.time, "对受理的投诉，", "及时", "处理并限期予以答复"⟩
theorem rule_9086c9792e3b_59 (e : Evidence) :
    review check_9086c9792e3b_59 e = .complete ↔ fulfilled check_9086c9792e3b_59 e :=
  complete_iff check_9086c9792e3b_59 e
example : tests check_9086c9792e3b_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十条（节选）　登记机构应当向社会公布其名称、地址、联系方式和工作时间。
社会公开
-/
def check_f5adfa62d31a_10 : Rule := ⟨.publicNotice, "登记机构", "向社会", "公布其名称、地址、联系方式和工作时间"⟩
theorem rule_f5adfa62d31a_10 (e : Evidence) :
    review check_f5adfa62d31a_10 e = .complete ↔ fulfilled check_f5adfa62d31a_10 e :=
  complete_iff check_f5adfa62d31a_10 e
example : tests check_f5adfa62d31a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十七条（节选）　捐献人死亡后，捐献执行人应当及时通知相应的接受单位办理有关手续。
及时办理
-/
def check_f5adfa62d31a_17 : Rule := ⟨.time, "捐献人死亡后，捐献执行人", "及时", "通知相应的接受单位办理有关手续"⟩
theorem rule_f5adfa62d31a_17 (e : Evidence) :
    review check_f5adfa62d31a_17 e = .complete ↔ fulfilled check_f5adfa62d31a_17 e :=
  complete_iff check_f5adfa62d31a_17 e
example : tests check_f5adfa62d31a_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第十八条（节选）　因突发性因素导致死亡的，有关单位和人员发现死者是捐献人的，应当及时通知捐献执行人和相应的接受单位。
及时办理
-/
def check_f5adfa62d31a_18 : Rule := ⟨.time, "因突发性因素导致死亡的，有关单位和人员发现死者是捐献人的，", "及时", "通知捐献执行人和相应的接受单位"⟩
theorem rule_f5adfa62d31a_18 (e : Evidence) :
    review check_f5adfa62d31a_18 e = .complete ↔ fulfilled check_f5adfa62d31a_18 e :=
  complete_iff check_f5adfa62d31a_18 e
example : tests check_f5adfa62d31a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十一条（节选）　铁路建设工程施工完成后，施工便道和临时建设用地等，应当及时恢复原状。
及时办理
-/
def check_643007594580_21 : Rule := ⟨.time, "铁路建设工程施工完成后，施工便道和临时建设用地等，", "及时", "恢复原状"⟩
theorem rule_643007594580_21 (e : Evidence) :
    review check_643007594580_21 e = .complete ↔ fulfilled check_643007594580_21 e :=
  complete_iff check_643007594580_21 e
example : tests check_643007594580_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十二条（节选）　铁路建设工程竣工，应当按照有关规定组织验收和运营安全评估。
依指定依据办理
-/
def check_643007594580_22 : Rule := ⟨.basis, "铁路建设工程竣工，", "按照有关规定", "组织验收和运营安全评估"⟩
theorem rule_643007594580_22 (e : Evidence) :
    review check_643007594580_22 e = .complete ↔ fulfilled check_643007594580_22 e :=
  complete_iff check_643007594580_22 e
example : tests check_643007594580_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十六条（节选）　铁路沿线县级人民政府有关部门和铁路运输企业，应当按照国家有关规定加强铁路道口安全管理，
依指定依据办理
-/
def check_643007594580_36 : Rule := ⟨.basis, "铁路沿线县级人民政府有关部门和铁路运输企业，", "按照国家有关规定", "加强铁路道口安全管理"⟩
theorem rule_643007594580_36 (e : Evidence) :
    review check_643007594580_36 e = .complete ↔ fulfilled check_643007594580_36 e :=
  complete_iff check_643007594580_36 e
example : tests check_643007594580_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十三条（节选）　在车站和列车内，发现旅客以及其他人员危害他人人身、财产安全的，铁路运输企业工作人员应当及时采取措施，
及时办理
-/
def check_643007594580_43 : Rule := ⟨.time, "在车站和列车内，发现旅客以及其他人员危害他人人身、财产安全的，铁路运输企业工作人员", "及时", "采取措施"⟩
theorem rule_643007594580_43 (e : Evidence) :
    review check_643007594580_43 e = .complete ↔ fulfilled check_643007594580_43 e :=
  complete_iff check_643007594580_43 e
example : tests check_643007594580_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十五条（节选）　托运货物、行李、包裹的，托运人应当如实填报运单，
如实提供
-/
def check_643007594580_45 : Rule := ⟨.truthful, "托运货物、行李、包裹的，托运人", "如实", "填报运单"⟩
theorem rule_643007594580_45 (e : Evidence) :
    review check_643007594580_45 e = .complete ↔ fulfilled check_643007594580_45 e :=
  complete_iff check_643007594580_45 e
example : tests check_643007594580_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第四十八条（节选）　对铁路无线电专用频率造成干扰的，铁路运输企业应当立即采取排查措施并报告无线电管理机构、铁路监管部门，
立即办理
-/
def check_643007594580_48 : Rule := ⟨.time, "对铁路无线电专用频率造成干扰的，铁路运输企业", "立即", "采取排查措施并报告无线电管理机构、铁路监管部门"⟩
theorem rule_643007594580_48 (e : Evidence) :
    review check_643007594580_48 e = .complete ↔ fulfilled check_643007594580_48 e :=
  complete_iff check_643007594580_48 e
example : tests check_643007594580_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十八条（节选）　驻区行政管理部门应当定期将行政执法检查情况向保税港区管委会报告。
周期办理
-/
def check_39e54b726faf_38 : Rule := ⟨.period, "驻区行政管理部门", "定期", "将行政执法检查情况向保税港区管委会报告"⟩
theorem rule_39e54b726faf_38 (e : Evidence) :
    review check_39e54b726faf_38 e = .complete ↔ fulfilled check_39e54b726faf_38 e :=
  complete_iff check_39e54b726faf_38 e
example : tests check_39e54b726faf_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十八条（节选）　发现未成年人心理或者行为异常的，应当及时了解情况并进行教育、引导和劝诫，
及时办理
-/
def check_0384efc776c0_18 : Rule := ⟨.time, "发现未成年人心理或者行为异常的，", "及时", "了解情况并进行教育、引导和劝诫"⟩
theorem rule_0384efc776c0_18 (e : Evidence) :
    review check_0384efc776c0_18 e = .complete ↔ fulfilled check_0384efc776c0_18 e :=
  complete_iff check_0384efc776c0_18 e
example : tests check_0384efc776c0_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第三十八条（节选）　风景名胜区对未成年人、在校学生、现役军人、残疾人、老年人等游客，应当按照有关规定实行票价优惠。
依指定依据办理
-/
def check_9e65b85b63f3_38 : Rule := ⟨.basis, "风景名胜区对未成年人、在校学生、现役军人、残疾人、老年人等游客，", "按照有关规定", "实行票价优惠"⟩
theorem rule_9e65b85b63f3_38 (e : Evidence) :
    review check_9e65b85b63f3_38 e = .complete ↔ fulfilled check_9e65b85b63f3_38 e :=
  complete_iff check_9e65b85b63f3_38 e
example : tests check_9e65b85b63f3_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十八条（节选）　餐饮服务提供者应当按照国家和省有关规定对餐具、饮具进行清洗消毒，
依指定依据办理
-/
def check_715ec9a2c2e1_28 : Rule := ⟨.basis, "餐饮服务提供者", "按照国家和省有关规定", "对餐具、饮具进行清洗消毒"⟩
theorem rule_715ec9a2c2e1_28 (e : Evidence) :
    review check_715ec9a2c2e1_28 e = .complete ↔ fulfilled check_715ec9a2c2e1_28 e :=
  complete_iff check_715ec9a2c2e1_28 e
example : tests check_715ec9a2c2e1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十六条（节选）　省人民政府食品安全监督管理、农业农村等部门应当按照国家有关规定建立食品安全追溯协作机制，
依指定依据办理
-/
def check_715ec9a2c2e1_56 : Rule := ⟨.basis, "省人民政府食品安全监督管理、农业农村等部门", "按照国家有关规定", "建立食品安全追溯协作机制"⟩
theorem rule_715ec9a2c2e1_56 (e : Evidence) :
    review check_715ec9a2c2e1_56 e = .complete ↔ fulfilled check_715ec9a2c2e1_56 e :=
  complete_iff check_715ec9a2c2e1_56 e
example : tests check_715ec9a2c2e1_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十九条（节选）　被约谈的人民政府及其有关部门应当立即采取措施，
立即办理
-/
def check_715ec9a2c2e1_59 : Rule := ⟨.time, "被约谈的人民政府及其有关部门", "立即", "采取措施"⟩
theorem rule_715ec9a2c2e1_59 (e : Evidence) :
    review check_715ec9a2c2e1_59 e = .complete ↔ fulfilled check_715ec9a2c2e1_59 e :=
  complete_iff check_715ec9a2c2e1_59 e
example : tests check_715ec9a2c2e1_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第九条（节选）　食品小作坊、小餐饮和食品摊点应当定期对生产经营状况进行自查，
周期办理
-/
def check_9ca261700e48_9 : Rule := ⟨.period, "食品小作坊、小餐饮和食品摊点", "定期", "对生产经营状况进行自查"⟩
theorem rule_9ca261700e48_9 (e : Evidence) :
    review check_9ca261700e48_9 e = .complete ↔ fulfilled check_9ca261700e48_9 e :=
  complete_iff check_9ca261700e48_9 e
example : tests check_9ca261700e48_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第十六条（节选）　高速公路建设项目，应当按照有关招标投标的法律、法规规定实行公开招标，
依指定依据办理
-/
def check_f7c97ebb36e0_16 : Rule := ⟨.basis, "高速公路建设项目，", "按照有关招标投标的法律、法规规定", "实行公开招标"⟩
theorem rule_f7c97ebb36e0_16 (e : Evidence) :
    review check_f7c97ebb36e0_16 e = .complete ↔ fulfilled check_f7c97ebb36e0_16 e :=
  complete_iff check_f7c97ebb36e0_16 e
example : tests check_f7c97ebb36e0_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第二十六条（节选）　在汛期，气象主管机构应当及时向防汛指挥机构及其黄河防汛办公室提供长期、中期、短期天气预报，
及时办理
-/
def check_cf0311615987_26 : Rule := ⟨.time, "在汛期，气象主管机构", "及时", "向防汛指挥机构及其黄河防汛办公室提供长期、中期、短期天气预报"⟩
theorem rule_cf0311615987_26 (e : Evidence) :
    review check_cf0311615987_26 e = .complete ↔ fulfilled check_cf0311615987_26 e :=
  complete_iff check_cf0311615987_26 e
example : tests check_cf0311615987_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第三十九条（节选）　发现影响齐长城安全的重大事件，应当立即采取应急处置措施，
立即办理
-/
def check_9b110b0239be_39 : Rule := ⟨.time, "发现影响齐长城安全的重大事件，", "立即", "采取应急处置措施"⟩
theorem rule_9b110b0239be_39 (e : Evidence) :
    review check_9b110b0239be_39 e = .complete ↔ fulfilled check_9b110b0239be_39 e :=
  complete_iff check_9b110b0239be_39 e
example : tests check_9b110b0239be_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
