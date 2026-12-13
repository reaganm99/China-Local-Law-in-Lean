import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第十一条（节选）　选联任工委按照下列办法处理建议、批评和意见：（一）符合本规定第七、八、九条规定的，按照本规定提请交办；（二）内容相类似的，征求代表同意后予以合并；（三）不符合第七条第二款规定，建议、批评和意见内容未经核实的，退回代表调查核实；（四）不符合第八条第一、二款规定的，与代表协商修改完善；（五）不符合第九条规定的，退回代表并说明理由。
按项核对办理规定
-/
def check_abd9cb42a643_11 : Rule :=
  ⟨"选联任工委按照下列办法处理建议、批评和意见：", .standard, ["符合本规定第七、八、九条规定的，按照本规定提请交办", "内容相类似的，征求代表同意后予以合并", "不符合第七条第二款规定，建议、批评和意见内容未经核实的，退回代表调查核实", "不符合第八条第一、二款规定的，与代表协商修改完善", "不符合第九条规定的，退回代表并说明理由"]⟩
theorem rule_abd9cb42a643_11 (i : Nat) (e : Evidence) :
    review check_abd9cb42a643_11 i e = positive check_abd9cb42a643_11.mode ↔
    e.scope check_abd9cb42a643_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abd9cb42a643_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_abd9cb42a643_11 i e
example : tests check_abd9cb42a643_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第十一条（节选）　市人民政府应当在市人民代表大会会议举行的二十日前，向常务委员会提交下列材料：（一）上一期计划执行情况和本期计划草案的报告；（二）计划草案；（三）上年度政府投资项目计划执行情况和本年度政府投资项目计划草案的报告；（四）政府投资项目计划草案；（五）上年度预算执行情况和本年度预算草案的报告；（六）预算草案。
按项核对办理要求
-/
def check_4900fe93bf39_11 : Rule :=
  ⟨"市人民政府应当在市人民代表大会会议举行的二十日前，向常务委员会提交下列材料：", .duty, ["上一期计划执行情况和本期计划草案的报告", "计划草案", "上年度政府投资项目计划执行情况和本年度政府投资项目计划草案的报告", "政府投资项目计划草案", "上年度预算执行情况和本年度预算草案的报告", "预算草案"]⟩
theorem rule_4900fe93bf39_11 (i : Nat) (e : Evidence) :
    review check_4900fe93bf39_11 i e = positive check_4900fe93bf39_11.mode ↔
    e.scope check_4900fe93bf39_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4900fe93bf39_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4900fe93bf39_11 i e
example : tests check_4900fe93bf39_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第二十三条（节选）　计划、预算在执行过程中需要对下列项目进行调整的，市人民政府应当编制调整方案，报常务委员会审查批准：（一）长期规划、五年计划和年度计划所必须作的部分调整；（二）《深圳市政府投资项目管理条例》规定的应当报常务委员会审查批准的事项；（三）需要动用超收收入追加支出和对预算进行的其他调整；（四）农业、教育、科技、环境保护等重点支出的调减。
按项核对办理要求
-/
def check_4900fe93bf39_23 : Rule :=
  ⟨"计划、预算在执行过程中需要对下列项目进行调整的，市人民政府应当编制调整方案，报常务委员会审查批准：", .duty, ["长期规划、五年计划和年度计划所必须作的部分调整", "《深圳市政府投资项目管理条例》规定的应当报常务委员会审查批准的事项", "需要动用超收收入追加支出和对预算进行的其他调整", "农业、教育、科技、环境保护等重点支出的调减"]⟩
theorem rule_4900fe93bf39_23 (i : Nat) (e : Evidence) :
    review check_4900fe93bf39_23 i e = positive check_4900fe93bf39_23.mode ↔
    e.scope check_4900fe93bf39_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4900fe93bf39_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4900fe93bf39_23 i e
example : tests check_4900fe93bf39_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第二十二条（节选）　听证会一般按下列顺序发言：（一）与听证事项有利害关系的陈述人；（二）了解听证事项的陈述人；（三）专家陈述人。
按项核对办理规定
-/
def check_4c4d338f2d56_22 : Rule :=
  ⟨"听证会一般按下列顺序发言：", .standard, ["与听证事项有利害关系的陈述人", "了解听证事项的陈述人", "专家陈述人"]⟩
theorem rule_4c4d338f2d56_22 (i : Nat) (e : Evidence) :
    review check_4c4d338f2d56_22 i e = positive check_4c4d338f2d56_22.mode ↔
    e.scope check_4c4d338f2d56_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4c4d338f2d56_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4c4d338f2d56_22 i e
example : tests check_4c4d338f2d56_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十九条（节选）　申请人应当如实申报下列事项，并提供相应的书面证明材料：（一）家庭成员及其户籍状况；（二）收入状况；（三）住房和其他财产状况；（四）其他需要申报的事项。
按项核对办理要求
-/
def check_7257f4aa1490_29 : Rule :=
  ⟨"申请人应当如实申报下列事项，并提供相应的书面证明材料：", .duty, ["家庭成员及其户籍状况", "收入状况", "住房和其他财产状况", "其他需要申报的事项"]⟩
theorem rule_7257f4aa1490_29 (i : Nat) (e : Evidence) :
    review check_7257f4aa1490_29 i e = positive check_7257f4aa1490_29.mode ↔
    e.scope check_7257f4aa1490_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7257f4aa1490_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7257f4aa1490_29 i e
example : tests check_7257f4aa1490_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四十五条（节选）　租赁或者未取得保障性住房完全产权的家庭或者单身居民有下列情形之一的，主管部门应当按照合同约定要求其支付违约金，并可以根据约定或者法定情形解除合同，收回出租住房或者按照在原销售价格基础上综合考虑住房折旧和物价水平等因素后确定的价格有偿收回出售住房：（一）无正当理由连续六个月以上未在保障性住房内居住的；（二）无正当理由连续两个月或者累计六个月以上未缴纳租金的；（三）擅自转租保障性住房的；（四）擅自互换、出借保障性住房的；（五）擅自转让、抵押、出租保障性住房的；（六）将保障性住房用于经营性用途的；（七）擅自改变保障性住房使用功能的；（八）因故意或者重大过失，造成租赁的保障性住房严重毁损的；（九）其他违法或者违约情形。
按项核对择一事由
-/
def check_7257f4aa1490_45 : Rule :=
  ⟨"租赁或者未取得保障性住房完全产权的家庭或者单身居民有下列情形之一的，主管部门应当按照合同约定要求其支付违约金，并可以根据约定或者法定情形解除合同，收回出租住房或者按照在原销售价格基础上综合考虑住房折旧和物价水平等因素后确定的价格有偿收回出售住房：", .trigger, ["无正当理由连续六个月以上未在保障性住房内居住的", "无正当理由连续两个月或者累计六个月以上未缴纳租金的", "擅自转租保障性住房的", "擅自互换、出借保障性住房的", "擅自转让、抵押、出租保障性住房的", "将保障性住房用于经营性用途的", "擅自改变保障性住房使用功能的", "因故意或者重大过失，造成租赁的保障性住房严重毁损的", "其他违法或者违约情形"]⟩
theorem rule_7257f4aa1490_45 (i : Nat) (e : Evidence) :
    review check_7257f4aa1490_45 i e = positive check_7257f4aa1490_45.mode ↔
    e.scope check_7257f4aa1490_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7257f4aa1490_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7257f4aa1490_45 i e
example : tests check_7257f4aa1490_45 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十二条（节选）　经营者可以通过下列方式获取收益：（一）对提供的公共产品和服务收费；（二）市政府在授权实施方案中承诺的其他经营权收益和财政补贴；（三）法律、法规规定的其他方式。
按项核对可选方式
-/
def check_0549520b35d8_22 : Rule :=
  ⟨"经营者可以通过下列方式获取收益：", .option, ["对提供的公共产品和服务收费", "市政府在授权实施方案中承诺的其他经营权收益和财政补贴", "法律、法规规定的其他方式"]⟩
theorem rule_0549520b35d8_22 (i : Nat) (e : Evidence) :
    review check_0549520b35d8_22 i e = positive check_0549520b35d8_22.mode ↔
    e.scope check_0549520b35d8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0549520b35d8_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0549520b35d8_22 i e
example : tests check_0549520b35d8_22 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第二十三条（节选）　用人单位应当定期向职工公开下列事项：（一）涉及职工切身利益的规章制度和重大决定；（二）工资、福利标准及执行情况；（三）社会保险费的缴交情况；（四）劳动条件和劳动保护的标准和执行情况；（五）法律、法规规定应当向职工公开的其他事项。
按项核对办理要求
-/
def check_9e380eab44db_23 : Rule :=
  ⟨"用人单位应当定期向职工公开下列事项：", .duty, ["涉及职工切身利益的规章制度和重大决定", "工资、福利标准及执行情况", "社会保险费的缴交情况", "劳动条件和劳动保护的标准和执行情况", "法律、法规规定应当向职工公开的其他事项"]⟩
theorem rule_9e380eab44db_23 (i : Nat) (e : Evidence) :
    review check_9e380eab44db_23 i e = positive check_9e380eab44db_23.mode ↔
    e.scope check_9e380eab44db_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e380eab44db_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e380eab44db_23 i e
example : tests check_9e380eab44db_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十一条（节选）　工会组织合并、分立、撤销前，其财产、经费应当在上级工会指导下进行审计，并按照下列规定分别处理：（一）工会组织合并的，其财产、经费归属合并后的工会所有；（二）工会组织分立的，其财产、经费按照会员人数的比例分配；（三）工会组织撤销的，其财产、经费归上级工会所有，上级工会在接收财产、经费的数额内承担相应责任。
按项核对办理要求
-/
def check_9e380eab44db_41 : Rule :=
  ⟨"工会组织合并、分立、撤销前，其财产、经费应当在上级工会指导下进行审计，并按照下列规定分别处理：", .duty, ["工会组织合并的，其财产、经费归属合并后的工会所有", "工会组织分立的，其财产、经费按照会员人数的比例分配", "工会组织撤销的，其财产、经费归上级工会所有，上级工会在接收财产、经费的数额内承担相应责任"]⟩
theorem rule_9e380eab44db_41 (i : Nat) (e : Evidence) :
    review check_9e380eab44db_41 i e = positive check_9e380eab44db_41.mode ↔
    e.scope check_9e380eab44db_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9e380eab44db_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9e380eab44db_41 i e
example : tests check_9e380eab44db_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第二十三条（节选）　执法检查完成后，可以根据下列情况依法组织执法情况跟踪检查：（一）实施部门、机构已经采取整改措施，但是有必要对整改目标的实现情况进行跟踪检查的；（二）执法检查中发现的重大问题以及其他问题需要进行跟踪检查的。
按项核对可选方式
-/
def check_8fc50242d53c_23 : Rule :=
  ⟨"执法检查完成后，可以根据下列情况依法组织执法情况跟踪检查：", .option, ["实施部门、机构已经采取整改措施，但是有必要对整改目标的实现情况进行跟踪检查的", "执法检查中发现的重大问题以及其他问题需要进行跟踪检查的"]⟩
theorem rule_8fc50242d53c_23 (i : Nat) (e : Evidence) :
    review check_8fc50242d53c_23 i e = positive check_8fc50242d53c_23.mode ↔
    e.scope check_8fc50242d53c_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fc50242d53c_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8fc50242d53c_23 i e
example : tests check_8fc50242d53c_23 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第十三条（节选）　质监机构应当按照下列规定实施建设工程质量监督管理：（一）受理建设单位申请办理建设工程质量监督手续；（二）制定工程质量监督工作方案，指定质量监督人员，并通知建设、勘察、设计、施工和监理单位；（三）核查工程项目法定建设程序、建设各方主体及有关人员的资质或者资格，检查有关质量文件和技术资料是否符合规定、有关质量保证体系和质量责任制是否健全；（四）检查地基基础、主体结构和其他涉及结构安全的关键部位以及主要建筑材料、建筑构配件和设备的质量；（五）监督地基基础、主体结构和其他涉及结构安全的分部工程的质量验收以及工程的竣工验收。
按项核对办理要求
-/
def check_0fff5969e256_13 : Rule :=
  ⟨"质监机构应当按照下列规定实施建设工程质量监督管理：", .duty, ["受理建设单位申请办理建设工程质量监督手续", "制定工程质量监督工作方案，指定质量监督人员，并通知建设、勘察、设计、施工和监理单位", "核查工程项目法定建设程序、建设各方主体及有关人员的资质或者资格，检查有关质量文件和技术资料是否符合规定、有关质量保证体系和质量责任制是否健全", "检查地基基础、主体结构和其他涉及结构安全的关键部位以及主要建筑材料、建筑构配件和设备的质量", "监督地基基础、主体结构和其他涉及结构安全的分部工程的质量验收以及工程的竣工验收"]⟩
theorem rule_0fff5969e256_13 (i : Nat) (e : Evidence) :
    review check_0fff5969e256_13 i e = positive check_0fff5969e256_13.mode ↔
    e.scope check_0fff5969e256_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0fff5969e256_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0fff5969e256_13 i e
example : tests check_0fff5969e256_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第五十六条（节选）　房屋建筑工程竣工验收应当按照下列程序进行：（一）经施工单位自验、监理单位组织初验合格后，由施工单位向建设单位提交工程竣工报告；（二）建设单位收到建筑工程竣工报告后，应当组织设计、施工、工程监理等有关单位进行竣工验收。
按项核对办理要求
-/
def check_0fff5969e256_56 : Rule :=
  ⟨"房屋建筑工程竣工验收应当按照下列程序进行：", .duty, ["经施工单位自验、监理单位组织初验合格后，由施工单位向建设单位提交工程竣工报告", "建设单位收到建筑工程竣工报告后，应当组织设计、施工、工程监理等有关单位进行竣工验收"]⟩
theorem rule_0fff5969e256_56 (i : Nat) (e : Evidence) :
    review check_0fff5969e256_56 i e = positive check_0fff5969e256_56.mode ↔
    e.scope check_0fff5969e256_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0fff5969e256_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0fff5969e256_56 i e
example : tests check_0fff5969e256_56 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十九条（节选）　生活垃圾分类投放管理人按照下列规定确定：（一）国家机关、企业事业单位、群团组织以及其他社会组织委托物业服务企业或者专业机构负责办公和生产经营场所环境卫生管理的，受委托的物业服务企业或者专业机构为生活垃圾分类投放管理人，自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为生活垃圾分类投放管理人；（二）住宅区委托物业服务企业或者专业机构负责环境卫生管理的，受委托的物业服务企业或者专业机构为生活垃圾分类投放管理人，业主自行管理环境卫生的，业主委员会为生活垃圾分类投放管理人；（三）道路、广场、公园、沙滩、公共绿地等公共场所管理单位或者其委托的环境卫生管理单位为生活垃圾分类投放管理人；（四）车站、机场、码头以及旅游、文化、体育、娱乐、商业等公共场所经营管理单位或者其委托的环境卫生管理单位为生活垃圾分类投放管理人。
按项核对办理规定
-/
def check_c9757f2a337c_19 : Rule :=
  ⟨"生活垃圾分类投放管理人按照下列规定确定：", .standard, ["国家机关、企业事业单位、群团组织以及其他社会组织委托物业服务企业或者专业机构负责办公和生产经营场所环境卫生管理的，受委托的物业服务企业或者专业机构为生活垃圾分类投放管理人，自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为生活垃圾分类投放管理人", "住宅区委托物业服务企业或者专业机构负责环境卫生管理的，受委托的物业服务企业或者专业机构为生活垃圾分类投放管理人，业主自行管理环境卫生的，业主委员会为生活垃圾分类投放管理人", "道路、广场、公园、沙滩、公共绿地等公共场所管理单位或者其委托的环境卫生管理单位为生活垃圾分类投放管理人", "车站、机场、码头以及旅游、文化、体育、娱乐、商业等公共场所经营管理单位或者其委托的环境卫生管理单位为生活垃圾分类投放管理人"]⟩
theorem rule_c9757f2a337c_19 (i : Nat) (e : Evidence) :
    review check_c9757f2a337c_19 i e = positive check_c9757f2a337c_19.mode ↔
    e.scope check_c9757f2a337c_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9757f2a337c_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c9757f2a337c_19 i e
example : tests check_c9757f2a337c_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十三条（节选）　市场监管部门在查处侵犯深圳大运会知识产权违法行为时，可以行使下列职权：（一）询问当事人、利害关系人和证人；（二）查阅、复制与案件有关的档案、合同、图纸、账册及其他资料；（三）采用检查、拍照、摄录、测量等方式进行现场勘验；（四）对案件有关的物品依法进行证据登记保存；（五）调查与案件有关的其他情况；（六）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_dfaa6934c8e3_13 : Rule :=
  ⟨"市场监管部门在查处侵犯深圳大运会知识产权违法行为时，可以行使下列职权：", .role, ["询问当事人、利害关系人和证人", "查阅、复制与案件有关的档案、合同、图纸、账册及其他资料", "采用检查、拍照、摄录、测量等方式进行现场勘验", "对案件有关的物品依法进行证据登记保存", "调查与案件有关的其他情况", "法律、法规规定的其他职权"]⟩
theorem rule_dfaa6934c8e3_13 (i : Nat) (e : Evidence) :
    review check_dfaa6934c8e3_13 i e = positive check_dfaa6934c8e3_13.mode ↔
    e.scope check_dfaa6934c8e3_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfaa6934c8e3_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dfaa6934c8e3_13 i e
example : tests check_dfaa6934c8e3_13 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十一条（节选）　在节约用水规划确定的范围内，下列新建、扩建、改建建设项目应当按照规划配套建设中水利用设施：（一）建筑面积超过两万平方米的旅馆、饭店和高层住宅；（二）建筑面积超过四万平方米的其他建筑物和建筑群。
按项核对办理要求
-/
def check_cbe905faf8ac_41 : Rule :=
  ⟨"在节约用水规划确定的范围内，下列新建、扩建、改建建设项目应当按照规划配套建设中水利用设施：", .duty, ["建筑面积超过两万平方米的旅馆、饭店和高层住宅", "建筑面积超过四万平方米的其他建筑物和建筑群"]⟩
theorem rule_cbe905faf8ac_41 (i : Nat) (e : Evidence) :
    review check_cbe905faf8ac_41 i e = positive check_cbe905faf8ac_41.mode ↔
    e.scope check_cbe905faf8ac_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbe905faf8ac_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cbe905faf8ac_41 i e
example : tests check_cbe905faf8ac_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
