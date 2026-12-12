import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第九条（节选）　居民（社区）委员会、村民委员会应当及时化解可能引发社会安全事件的矛盾纠纷。
及时办理
-/
def check_afac3910cb48_9 : Rule := ⟨.time, "居民（社区）委员会、村民委员会", "及时", "化解可能引发社会安全事件的矛盾纠纷"⟩
theorem rule_afac3910cb48_9 (e : Evidence) :
    review check_afac3910cb48_9 e = .complete ↔ fulfilled check_afac3910cb48_9 e :=
  complete_iff check_afac3910cb48_9 e
example : tests check_afac3910cb48_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第十四条（节选）　应急演练活动应当每年至少开展一次。
逐年办理
-/
def check_afac3910cb48_14 : Rule := ⟨.period, "应急演练活动", "每年", "至少开展一次"⟩
theorem rule_afac3910cb48_14 (e : Evidence) :
    review check_afac3910cb48_14 e = .complete ↔ fulfilled check_afac3910cb48_14 e :=
  complete_iff check_afac3910cb48_14 e
example : tests check_afac3910cb48_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十二条（节选）　进入预警期，县级以上人民政府及其有关部门应当立即启动应急预案，
立即办理
-/
def check_afac3910cb48_22 : Rule := ⟨.time, "进入预警期，县级以上人民政府及其有关部门", "立即", "启动应急预案"⟩
theorem rule_afac3910cb48_22 (e : Evidence) :
    review check_afac3910cb48_22 e = .complete ↔ fulfilled check_afac3910cb48_22 e :=
  complete_iff check_afac3910cb48_22 e
example : tests check_afac3910cb48_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十二条（节选）　突发事件应急处置工作结束后，县级以上人民政府应当立即组织相关部门和专业技术力量对突发事件造成的损失和应对工作进行统计、调查和评估，
立即办理
-/
def check_afac3910cb48_32 : Rule := ⟨.time, "突发事件应急处置工作结束后，县级以上人民政府", "立即", "组织相关部门和专业技术力量对突发事件造成的损失和应对工作进行统计、调查和评估"⟩
theorem rule_afac3910cb48_32 (e : Evidence) :
    review check_afac3910cb48_32 e = .complete ↔ fulfilled check_afac3910cb48_32 e :=
  complete_iff check_afac3910cb48_32 e
example : tests check_afac3910cb48_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十四条（节选）　突发事件应急处置工作结束后，受突发事件影响地区人民政府应当及时组织力量对倒塌、损坏房屋进行重建和修缮，
及时办理
-/
def check_afac3910cb48_34 : Rule := ⟨.time, "突发事件应急处置工作结束后，受突发事件影响地区人民政府", "及时", "组织力量对倒塌、损坏房屋进行重建和修缮"⟩
theorem rule_afac3910cb48_34 (e : Evidence) :
    review check_afac3910cb48_34 e = .complete ↔ fulfilled check_afac3910cb48_34 e :=
  complete_iff check_afac3910cb48_34 e
example : tests check_afac3910cb48_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门、乡（镇）人民政府、街道办事处应当向社会公开抢险救灾、救济、社会捐助等款物的管理、分配和使用等情况，
社会公开
-/
def check_afac3910cb48_36 : Rule := ⟨.publicNotice, "县级以上人民政府及其有关部门、乡（镇）人民政府、街道办事处", "向社会", "公开抢险救灾、救济、社会捐助等款物的管理、分配和使用等情况"⟩
theorem rule_afac3910cb48_36 (e : Evidence) :
    review check_afac3910cb48_36 e = .complete ↔ fulfilled check_afac3910cb48_36 e :=
  complete_iff check_afac3910cb48_36 e
example : tests check_afac3910cb48_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第八条（节选）　县级以上人民政府教育行政部门应当会同有关部门制定老年教育发展规划实施方案，
会同办理
-/
def check_43e4e6395104_8 : Rule := ⟨.joint, "县级以上人民政府教育行政部门", "会同有关部门", "制定老年教育发展规划实施方案"⟩
theorem rule_43e4e6395104_8 (e : Evidence) :
    review check_43e4e6395104_8 e = .complete ↔ fulfilled check_43e4e6395104_8 e :=
  complete_iff check_43e4e6395104_8 e
example : tests check_43e4e6395104_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文节选
第二十七条（节选）　血吸虫病现症病人应当及时接受检查和治疗。
及时办理
-/
def check_8719fa7cbd7e_27 : Rule := ⟨.time, "血吸虫病现症病人", "及时", "接受检查和治疗"⟩
theorem rule_8719fa7cbd7e_27 (e : Evidence) :
    review check_8719fa7cbd7e_27 e = .complete ↔ fulfilled check_8719fa7cbd7e_27 e :=
  complete_iff check_8719fa7cbd7e_27 e
example : tests check_8719fa7cbd7e_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第十三条（节选）　政府法制工作机构应当定期组织行政执法案卷评查。
周期办理
-/
def check_8caffbd33df9_13 : Rule := ⟨.period, "政府法制工作机构", "定期", "组织行政执法案卷评查"⟩
theorem rule_8caffbd33df9_13 (e : Evidence) :
    review check_8caffbd33df9_13 e = .complete ↔ fulfilled check_8caffbd33df9_13 e :=
  complete_iff check_8caffbd33df9_13 e
example : tests check_8caffbd33df9_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第六条（节选）　报刊、广播、电视、网络等新闻媒体应当及时宣传见义勇为事迹。
及时办理
-/
def check_24a5bc6495e9_6 : Rule := ⟨.time, "报刊、广播、电视、网络等新闻媒体", "及时", "宣传见义勇为事迹"⟩
theorem rule_24a5bc6495e9_6 (e : Evidence) :
    review check_24a5bc6495e9_6 e = .complete ↔ fulfilled check_24a5bc6495e9_6 e :=
  complete_iff check_24a5bc6495e9_6 e
example : tests check_24a5bc6495e9_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第十八条（节选）　县（市、区）平安建设工作机构对已确认的见义勇为人员应当及时予以奖励。
及时办理
-/
def check_24a5bc6495e9_18 : Rule := ⟨.time, "县（市、区）平安建设工作机构对已确认的见义勇为人员", "及时", "予以奖励"⟩
theorem rule_24a5bc6495e9_18 (e : Evidence) :
    review check_24a5bc6495e9_18 e = .complete ↔ fulfilled check_24a5bc6495e9_18 e :=
  complete_iff check_24a5bc6495e9_18 e
example : tests check_24a5bc6495e9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第四十八条（节选）　在质量保证期内，因维修质量原因造成机动车无法正常使用的，机动车维修经营者应当及时无偿返修，
及时办理
-/
def check_36842c2a0965_48 : Rule := ⟨.time, "在质量保证期内，因维修质量原因造成机动车无法正常使用的，机动车维修经营者", "及时", "无偿返修"⟩
theorem rule_36842c2a0965_48 (e : Evidence) :
    review check_36842c2a0965_48 e = .complete ↔ fulfilled check_36842c2a0965_48 e :=
  complete_iff check_36842c2a0965_48 e
example : tests check_36842c2a0965_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第三十六条（节选）　快件处理信息应当及时准确录入，
及时办理
-/
def check_38ca8aab94c8_36 : Rule := ⟨.time, "快件处理信息", "及时", "准确录入"⟩
theorem rule_38ca8aab94c8_36 (e : Evidence) :
    review check_38ca8aab94c8_36 e = .complete ↔ fulfilled check_38ca8aab94c8_36 e :=
  complete_iff check_38ca8aab94c8_36 e
example : tests check_38ca8aab94c8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第十八条（节选）　铁路建设工程竣工，应当按照有关规定组织验收，
依指定依据办理
-/
def check_312269b9ddcc_18 : Rule := ⟨.basis, "铁路建设工程竣工，", "按照有关规定", "组织验收"⟩
theorem rule_312269b9ddcc_18 (e : Evidence) :
    review check_312269b9ddcc_18 e = .complete ↔ fulfilled check_312269b9ddcc_18 e :=
  complete_iff check_312269b9ddcc_18 e
example : tests check_312269b9ddcc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第四十条（节选）　铁路运输企业应当按照国家及省有关规定建立健全铁路旅客信用信息采集、归集、共享和使用管理制度，
依指定依据办理
-/
def check_312269b9ddcc_40 : Rule := ⟨.basis, "铁路运输企业", "按照国家及省有关规定", "建立健全铁路旅客信用信息采集、归集、共享和使用管理制度"⟩
theorem rule_312269b9ddcc_40 (e : Evidence) :
    review check_312269b9ddcc_40 e = .complete ↔ fulfilled check_312269b9ddcc_40 e :=
  complete_iff check_312269b9ddcc_40 e
example : tests check_312269b9ddcc_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十二条（节选）　船舶发生可能造成水域污染的险情，港口、船舶、码头、装卸站、水上服务区以及有关作业单位等应当立即启动应急预案，
立即办理
-/
def check_a0207cd7bf41_42 : Rule := ⟨.time, "船舶发生可能造成水域污染的险情，港口、船舶、码头、装卸站、水上服务区以及有关作业单位等", "立即", "启动应急预案"⟩
theorem rule_a0207cd7bf41_42 (e : Evidence) :
    review check_a0207cd7bf41_42 e = .complete ↔ fulfilled check_a0207cd7bf41_42 e :=
  complete_iff check_a0207cd7bf41_42 e
example : tests check_a0207cd7bf41_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第二十八条（节选）　地震灾害发生后，省人民政府应当及时组织地震工作主管部门和财政、发展改革、城乡规划、住房城乡建设、水利、民政、卫生、国土资源等有关部门，
及时办理
-/
def check_ef08af2fbc0a_28 : Rule := ⟨.time, "地震灾害发生后，省人民政府", "及时", "组织地震工作主管部门和财政、发展改革、城乡规划、住房城乡建设、水利、民政、卫生、国土资源等有关部门"⟩
theorem rule_ef08af2fbc0a_28 (e : Evidence) :
    review check_ef08af2fbc0a_28 e = .complete ↔ fulfilled check_ef08af2fbc0a_28 e :=
  complete_iff check_ef08af2fbc0a_28 e
example : tests check_ef08af2fbc0a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十七条（节选）　集体合同对职工年度工资水平、工资调整办法和工资总额等规定不具体的，用人单位与职工一方应当每年进行协商，
逐年办理
-/
def check_cd8f31594cfb_37 : Rule := ⟨.period, "集体合同对职工年度工资水平、工资调整办法和工资总额等规定不具体的，用人单位与职工一方", "每年", "进行协商"⟩
theorem rule_cd8f31594cfb_37 (e : Evidence) :
    review check_cd8f31594cfb_37 e = .complete ↔ fulfilled check_cd8f31594cfb_37 e :=
  complete_iff check_cd8f31594cfb_37 e
example : tests check_cd8f31594cfb_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十四条（节选）　省人民政府财政、价格部门应当定期对本省设立的非税收入项目进行评价，
周期办理
-/
def check_375558b297a5_14 : Rule := ⟨.period, "省人民政府财政、价格部门", "定期", "对本省设立的非税收入项目进行评价"⟩
theorem rule_375558b297a5_14 (e : Evidence) :
    review check_375558b297a5_14 e = .complete ↔ fulfilled check_375558b297a5_14 e :=
  complete_iff check_375558b297a5_14 e
example : tests check_375558b297a5_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第三十四条（节选）　本级人民政府及其有关部门、单位应当如实报告非税收入管理情况，
如实提供
-/
def check_375558b297a5_34 : Rule := ⟨.truthful, "本级人民政府及其有关部门、单位", "如实", "报告非税收入管理情况"⟩
theorem rule_375558b297a5_34 (e : Evidence) :
    review check_375558b297a5_34 e = .complete ↔ fulfilled check_375558b297a5_34 e :=
  complete_iff check_375558b297a5_34 e
example : tests check_375558b297a5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四十三条（节选）　食品小作坊生产加工的食品的包装或者容器上应当如实标注食品的名称、成分或者配料表、生产日期、保质期和食品小作坊的名称、生产地址、联系方式、登记证编号。
如实提供
-/
def check_fc44524b33ec_43 : Rule := ⟨.truthful, "食品小作坊生产加工的食品的包装或者容器上", "如实", "标注食品的名称、成分或者配料表、生产日期、保质期和食品小作坊的名称、生产地址、联系方式、登记证编号"⟩
theorem rule_fc44524b33ec_43 (e : Evidence) :
    review check_fc44524b33ec_43 e = .complete ↔ fulfilled check_fc44524b33ec_43 e :=
  complete_iff check_fc44524b33ec_43 e
example : tests check_fc44524b33ec_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十四条（节选）　被约谈的食品安全监督管理等部门、地方人民政府应当立即采取措施，
立即办理
-/
def check_fc44524b33ec_64 : Rule := ⟨.time, "被约谈的食品安全监督管理等部门、地方人民政府", "立即", "采取措施"⟩
theorem rule_fc44524b33ec_64 (e : Evidence) :
    review check_fc44524b33ec_64 e = .complete ↔ fulfilled check_fc44524b33ec_64 e :=
  complete_iff check_fc44524b33ec_64 e
example : tests check_fc44524b33ec_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十八条（节选）　生态环境主管部门应当会同农业农村部门编制畜禽养殖污染防治规划，
会同办理
-/
def check_f2a9deaf6849_38 : Rule := ⟨.joint, "生态环境主管部门", "会同农业农村部门", "编制畜禽养殖污染防治规划"⟩
theorem rule_f2a9deaf6849_38 (e : Evidence) :
    review check_f2a9deaf6849_38 e = .complete ↔ fulfilled check_f2a9deaf6849_38 e :=
  complete_iff check_f2a9deaf6849_38 e
example : tests check_f2a9deaf6849_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
