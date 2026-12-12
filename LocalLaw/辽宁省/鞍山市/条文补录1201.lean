import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第十三条（节选）　行业协会、商会应当及时向有关部门反映会员的诉求，
及时办理
-/
def check_0935029951d5_13 : Rule := ⟨.time, "行业协会、商会", "及时", "向有关部门反映会员的诉求"⟩
theorem rule_0935029951d5_13 (e : Evidence) :
    review check_0935029951d5_13 e = .complete ↔ fulfilled check_0935029951d5_13 e :=
  complete_iff check_0935029951d5_13 e
example : tests check_0935029951d5_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十三条（节选）　双方共同设立缴存登记和存取款服务柜台，对单位缴存的住房公积金应当及时入账与划款，
及时办理
-/
def check_ed219cc9e0fa_23 : Rule := ⟨.time, "双方共同设立缴存登记和存取款服务柜台，对单位缴存的住房公积金", "及时", "入账与划款"⟩
theorem rule_ed219cc9e0fa_23 (e : Evidence) :
    review check_ed219cc9e0fa_23 e = .complete ↔ fulfilled check_ed219cc9e0fa_23 e :=
  complete_iff check_ed219cc9e0fa_23 e
example : tests check_ed219cc9e0fa_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十四条（节选）　市管理中心应当每年定期向财政部门和市管委会报送财务报告。
逐年办理
-/
def check_ed219cc9e0fa_34 : Rule := ⟨.period, "市管理中心", "每年", "定期向财政部门和市管委会报送财务报告"⟩
theorem rule_ed219cc9e0fa_34 (e : Evidence) :
    review check_ed219cc9e0fa_34 e = .complete ↔ fulfilled check_ed219cc9e0fa_34 e :=
  complete_iff check_ed219cc9e0fa_34 e
example : tests check_ed219cc9e0fa_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第十七条（节选）　市、县（市）区人民政府及其有关部门应当及时向社会公布国家、省、市促进中小企业发展的相关税费优惠政策，
及时办理
-/
def check_0463d0d9bf6c_17 : Rule := ⟨.time, "市、县（市）区人民政府及其有关部门", "及时", "向社会公布国家、省、市促进中小企业发展的相关税费优惠政策"⟩
theorem rule_0463d0d9bf6c_17 (e : Evidence) :
    review check_0463d0d9bf6c_17 e = .complete ↔ fulfilled check_0463d0d9bf6c_17 e :=
  complete_iff check_0463d0d9bf6c_17 e
example : tests check_0463d0d9bf6c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十二条（节选）　劳动行政部门、各级工会、司法行政部门应当定期对劳动争议调解组织的调解员进行业务培训。
周期办理
-/
def check_64ea01b7d744_12 : Rule := ⟨.period, "劳动行政部门、各级工会、司法行政部门", "定期", "对劳动争议调解组织的调解员进行业务培训"⟩
theorem rule_64ea01b7d744_12 (e : Evidence) :
    review check_64ea01b7d744_12 e = .complete ↔ fulfilled check_64ea01b7d744_12 e :=
  complete_iff check_64ea01b7d744_12 e
example : tests check_64ea01b7d744_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十二条（节选）　对有可能引起治安案件、刑事案件的纠纷，应当及时向当地公安机关或者其他有关部门报告。
及时办理
-/
def check_64ea01b7d744_22 : Rule := ⟨.time, "对有可能引起治安案件、刑事案件的纠纷，", "及时", "向当地公安机关或者其他有关部门报告"⟩
theorem rule_64ea01b7d744_22 (e : Evidence) :
    review check_64ea01b7d744_22 e = .complete ↔ fulfilled check_64ea01b7d744_22 e :=
  complete_iff check_64ea01b7d744_22 e
example : tests check_64ea01b7d744_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十四条（节选）　调解员应当如实记录调解笔录。
如实提供
-/
def check_64ea01b7d744_24 : Rule := ⟨.truthful, "调解员", "如实", "记录调解笔录"⟩
theorem rule_64ea01b7d744_24 (e : Evidence) :
    review check_64ea01b7d744_24 e = .complete ↔ fulfilled check_64ea01b7d744_24 e :=
  complete_iff check_64ea01b7d744_24 e
example : tests check_64ea01b7d744_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第十一条（节选）　停工场地应当及时整理并作必要的覆盖，
及时办理
-/
def check_04c0d6be4552_11 : Rule := ⟨.time, "停工场地", "及时", "整理并作必要的覆盖"⟩
theorem rule_04c0d6be4552_11 (e : Evidence) :
    review check_04c0d6be4552_11 e = .complete ↔ fulfilled check_04c0d6be4552_11 e :=
  complete_iff check_04c0d6be4552_11 e
example : tests check_04c0d6be4552_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第九条（节选）　上述行为造成房屋损坏的，行为人应当及时采取修复措施或赔偿损失。
及时办理
-/
def check_0b7d940cc60a_9 : Rule := ⟨.time, "上述行为造成房屋损坏的，行为人", "及时", "采取修复措施或赔偿损失"⟩
theorem rule_0b7d940cc60a_9 (e : Evidence) :
    review check_0b7d940cc60a_9 e = .complete ↔ fulfilled check_0b7d940cc60a_9 e :=
  complete_iff check_0b7d940cc60a_9 e
example : tests check_0b7d940cc60a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十九条（节选）　挖掘单位在挖掘施工中发现技术资料未标明的地下管线，或者发现标明的地下管线管位、标高与实际情况发生差异，应当立即停止挖掘施工，
立即办理
-/
def check_b94fc1686d07_19 : Rule := ⟨.time, "挖掘单位在挖掘施工中发现技术资料未标明的地下管线，或者发现标明的地下管线管位、标高与实际情况发生差异，", "立即", "停止挖掘施工"⟩
theorem rule_b94fc1686d07_19 (e : Evidence) :
    review check_b94fc1686d07_19 e = .complete ↔ fulfilled check_b94fc1686d07_19 e :=
  complete_iff check_b94fc1686d07_19 e
example : tests check_b94fc1686d07_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二十条（节选）　挖掘单位在沟槽回填前应当及时告知市政管理部门，
及时办理
-/
def check_b94fc1686d07_20 : Rule := ⟨.time, "挖掘单位在沟槽回填前", "及时", "告知市政管理部门"⟩
theorem rule_b94fc1686d07_20 (e : Evidence) :
    review check_b94fc1686d07_20 e = .complete ↔ fulfilled check_b94fc1686d07_20 e :=
  complete_iff check_b94fc1686d07_20 e
example : tests check_b94fc1686d07_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十三条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者，
立即办理
-/
def check_8474f0cee302_53 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者"⟩
theorem rule_8474f0cee302_53 (e : Evidence) :
    review check_8474f0cee302_53 e = .complete ↔ fulfilled check_8474f0cee302_53 e :=
  complete_iff check_8474f0cee302_53 e
example : tests check_8474f0cee302_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第十条（节选）　城乡规划行政主管部门应当会同同级城镇绿化行政主管部门根据绿地系统规划，
会同办理
-/
def check_b6151985deb4_10 : Rule := ⟨.joint, "城乡规划行政主管部门", "会同同级城镇绿化行政主管部门", "根据绿地系统规划"⟩
theorem rule_b6151985deb4_10 (e : Evidence) :
    review check_b6151985deb4_10 e = .complete ↔ fulfilled check_b6151985deb4_10 e :=
  complete_iff check_b6151985deb4_10 e
example : tests check_b6151985deb4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十九条（节选）　建设项目用地范围内有树木的，房屋征收行政主管部门、国土资源行政主管部门在房屋征收和国有建设用地使用权征收、收回前，应当书面通知城镇绿化行政主管部门，
书面方式
-/
def check_b6151985deb4_29 : Rule := ⟨.written, "建设项目用地范围内有树木的，房屋征收行政主管部门、国土资源行政主管部门在房屋征收和国有建设用地使用权征收、收回前，", "书面", "通知城镇绿化行政主管部门"⟩
theorem rule_b6151985deb4_29 (e : Evidence) :
    review check_b6151985deb4_29 e = .complete ↔ fulfilled check_b6151985deb4_29 e :=
  complete_iff check_b6151985deb4_29 e
example : tests check_b6151985deb4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十三条（节选）　市、县（市）区人民政府应当每年向本级人民代表大会或者其常务委员会报告大气污染防治工作情况，
逐年办理
-/
def check_61235a447140_13 : Rule := ⟨.period, "市、县（市）区人民政府", "每年", "向本级人民代表大会或者其常务委员会报告大气污染防治工作情况"⟩
theorem rule_61235a447140_13 (e : Evidence) :
    review check_61235a447140_13 e = .complete ↔ fulfilled check_61235a447140_13 e :=
  complete_iff check_61235a447140_13 e
example : tests check_61235a447140_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十六条（节选）　划定的高污染燃料禁燃区应当向社会公布并按照规定备案。
社会公开
-/
def check_61235a447140_16 : Rule := ⟨.publicNotice, "划定的高污染燃料禁燃区", "向社会", "公布并按照规定备案"⟩
theorem rule_61235a447140_16 (e : Evidence) :
    review check_61235a447140_16 e = .complete ↔ fulfilled check_61235a447140_16 e :=
  complete_iff check_61235a447140_16 e
example : tests check_61235a447140_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十三条（节选）　从事畜禽养殖、屠宰、烘干或者晾晒畜禽粪便、动物皮毛等生产经营活动的单位和个人，应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_61235a447140_33 : Rule := ⟨.time, "从事畜禽养殖、屠宰、烘干或者晾晒畜禽粪便、动物皮毛等生产经营活动的单位和个人，", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_61235a447140_33 (e : Evidence) :
    review check_61235a447140_33 e = .complete ↔ fulfilled check_61235a447140_33 e :=
  complete_iff check_61235a447140_33 e
example : tests check_61235a447140_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第八条（节选）　市、县（市）工业和信息化主管部门应当会同自然资源主管部门组织编制工业遗产保护专项规划，
会同办理
-/
def check_217b2e9e0490_8 : Rule := ⟨.joint, "市、县（市）工业和信息化主管部门", "会同自然资源主管部门", "组织编制工业遗产保护专项规划"⟩
theorem rule_217b2e9e0490_8 (e : Evidence) :
    review check_217b2e9e0490_8 e = .complete ↔ fulfilled check_217b2e9e0490_8 e :=
  complete_iff check_217b2e9e0490_8 e
example : tests check_217b2e9e0490_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十五条（节选）　对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建筑物、构筑物以及其他设施，所在地人民政府应当及时调查处理，
及时办理
-/
def check_217b2e9e0490_25 : Rule := ⟨.time, "对危害工业遗产保护单位安全、破坏工业遗产保护单位历史风貌和环境风貌的建筑物、构筑物以及其他设施，所在地人民政府", "及时", "调查处理"⟩
theorem rule_217b2e9e0490_25 (e : Evidence) :
    review check_217b2e9e0490_25 e = .complete ↔ fulfilled check_217b2e9e0490_25 e :=
  complete_iff check_217b2e9e0490_25 e
example : tests check_217b2e9e0490_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十一条（节选）　志愿服务组织招募志愿者，应当及时向社会公告志愿服务项目和志愿者的条件、数量、服务内容等信息，
及时办理
-/
def check_984b0df7da74_11 : Rule := ⟨.time, "志愿服务组织招募志愿者，", "及时", "向社会公告志愿服务项目和志愿者的条件、数量、服务内容等信息"⟩
theorem rule_984b0df7da74_11 (e : Evidence) :
    review check_984b0df7da74_11 e = .complete ↔ fulfilled check_984b0df7da74_11 e :=
  complete_iff check_984b0df7da74_11 e
example : tests check_984b0df7da74_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十条（节选）　志愿服务活动经费的筹集、管理和使用应当向社会公开并依法接受监督。
社会公开
-/
def check_984b0df7da74_30 : Rule := ⟨.publicNotice, "志愿服务活动经费的筹集、管理和使用", "向社会", "公开并依法接受监督"⟩
theorem rule_984b0df7da74_30 (e : Evidence) :
    review check_984b0df7da74_30 e = .complete ↔ fulfilled check_984b0df7da74_30 e :=
  complete_iff check_984b0df7da74_30 e
example : tests check_984b0df7da74_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十条（节选）　诉求人应当如实表达诉求，
如实提供
-/
def check_91d11344c4e4_10 : Rule := ⟨.truthful, "诉求人", "如实", "表达诉求"⟩
theorem rule_91d11344c4e4_10 (e : Evidence) :
    review check_91d11344c4e4_10 e = .complete ↔ fulfilled check_91d11344c4e4_10 e :=
  complete_iff check_91d11344c4e4_10 e
example : tests check_91d11344c4e4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十六条（节选）　市、县（市）区精神文明建设指导委员会办事部门应当会同有关主管部门建立健全表彰、奖励制度，
会同办理
-/
def check_b1296230f444_46 : Rule := ⟨.joint, "市、县（市）区精神文明建设指导委员会办事部门", "会同有关主管部门", "建立健全表彰、奖励制度"⟩
theorem rule_b1296230f444_46 (e : Evidence) :
    review check_b1296230f444_46 e = .complete ↔ fulfilled check_b1296230f444_46 e :=
  complete_iff check_b1296230f444_46 e
example : tests check_b1296230f444_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十条（节选）　广播、电视、报纸、电信、网络等媒体应当及时向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号，
及时办理
-/
def check_7edc535ebdf6_20 : Rule := ⟨.time, "广播、电视、报纸、电信、网络等媒体", "及时", "向社会播发或者刊登当地气象主管机构所属的气象台站提供的适时灾害性天气警报、气象灾害预警信号"⟩
theorem rule_7edc535ebdf6_20 (e : Evidence) :
    review check_7edc535ebdf6_20 e = .complete ↔ fulfilled check_7edc535ebdf6_20 e :=
  complete_iff check_7edc535ebdf6_20 e
example : tests check_7edc535ebdf6_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十三条（节选）　市、县（市）气象主管机构所属的气象台站应当及时向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息。
及时办理
-/
def check_7edc535ebdf6_23 : Rule := ⟨.time, "市、县（市）气象主管机构所属的气象台站", "及时", "向本级人民政府和有关部门报告灾害性天气预报、警报情况和气象灾害预警信息"⟩
theorem rule_7edc535ebdf6_23 (e : Evidence) :
    review check_7edc535ebdf6_23 e = .complete ↔ fulfilled check_7edc535ebdf6_23 e :=
  complete_iff check_7edc535ebdf6_23 e
example : tests check_7edc535ebdf6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第三条（节选）　医疗废物、工业固体废物、建筑垃圾、绿化作业垃圾、动物尸体、粪便等，应当按照法律、法规和其他有关规定进行管理，
依指定依据办理
-/
def check_6b4fdfd03549_3 : Rule := ⟨.basis, "医疗废物、工业固体废物、建筑垃圾、绿化作业垃圾、动物尸体、粪便等，", "按照法律、法规和其他有关规定", "进行管理"⟩
theorem rule_6b4fdfd03549_3 (e : Evidence) :
    review check_6b4fdfd03549_3 e = .complete ↔ fulfilled check_6b4fdfd03549_3 e :=
  complete_iff check_6b4fdfd03549_3 e
example : tests check_6b4fdfd03549_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第十八条（节选）　生产、销售、进口依法被列入强制回收目录的产品和包装物的企业，应当按照国家有关规定对该产品和包装物进行回收。
依指定依据办理
-/
def check_6b4fdfd03549_18 : Rule := ⟨.basis, "生产、销售、进口依法被列入强制回收目录的产品和包装物的企业，", "按照国家有关规定", "对该产品和包装物进行回收"⟩
theorem rule_6b4fdfd03549_18 (e : Evidence) :
    review check_6b4fdfd03549_18 e = .complete ↔ fulfilled check_6b4fdfd03549_18 e :=
  complete_iff check_6b4fdfd03549_18 e
example : tests check_6b4fdfd03549_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第七条（节选）　矿产资源规划应当按照国家有关规定进行编制。
依指定依据办理
-/
def check_4e0bb8463de4_7 : Rule := ⟨.basis, "矿产资源规划", "按照国家有关规定", "进行编制"⟩
theorem rule_4e0bb8463de4_7 (e : Evidence) :
    review check_4e0bb8463de4_7 e = .complete ↔ fulfilled check_4e0bb8463de4_7 e :=
  complete_iff check_4e0bb8463de4_7 e
example : tests check_4e0bb8463de4_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
原文节选
第十八条（节选）　市、县（市）区人民政府应当每年安排一定数量的见义勇为专项奖励保护资金，
逐年办理
-/
def check_83dc7b79cd7f_18 : Rule := ⟨.period, "市、县（市）区人民政府", "每年", "安排一定数量的见义勇为专项奖励保护资金"⟩
theorem rule_83dc7b79cd7f_18 (e : Evidence) :
    review check_83dc7b79cd7f_18 e = .complete ↔ fulfilled check_83dc7b79cd7f_18 e :=
  complete_iff check_83dc7b79cd7f_18 e
example : tests check_83dc7b79cd7f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第十六条（节选）　年实际用水量超过3万立方米的重点单位用户应当定期开展水平衡测试，
周期办理
-/
def check_28f13bc2917b_16 : Rule := ⟨.period, "年实际用水量超过3万立方米的重点单位用户", "定期", "开展水平衡测试"⟩
theorem rule_28f13bc2917b_16 (e : Evidence) :
    review check_28f13bc2917b_16 e = .complete ↔ fulfilled check_28f13bc2917b_16 e :=
  complete_iff check_28f13bc2917b_16 e
example : tests check_28f13bc2917b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第十条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_f9b6e26766b2_10 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_f9b6e26766b2_10 (e : Evidence) :
    review check_f9b6e26766b2_10 e = .complete ↔ fulfilled check_f9b6e26766b2_10 e :=
  complete_iff check_f9b6e26766b2_10 e
example : tests check_f9b6e26766b2_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
