import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十八条（节选）　当事人对下列专利纠纷，可以请求县级以上人民政府专利管理部门调解：（一）专利申请权和专利权归属纠纷；（二）发明人、设计人资格纠纷；（三）职务发明创造的发明人、设计人的奖励和报酬纠纷；（四）在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷；（五）侵犯专利权的赔偿数额纠纷；（六）专利实施许可纠纷；（七）其他专利纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_51601a62dbff_18 : Rule :=
  ⟨"当事人对下列专利纠纷，可以请求县级以上人民政府专利管理部门调解：", .candidate, ["专利申请权和专利权归属纠纷", "发明人、设计人资格纠纷", "职务发明创造的发明人、设计人的奖励和报酬纠纷", "在发明专利申请公布后专利权授予前使用发明而未支付适当费用的纠纷", "侵犯专利权的赔偿数额纠纷", "专利实施许可纠纷", "其他专利纠纷"]⟩
theorem rule_51601a62dbff_18 (e : Evidence) :
    confirmed check_51601a62dbff_18 e = true ↔ e.sameCase = true ∧ e.common check_51601a62dbff_18.head = .yes ∧
      (∃ s ∈ check_51601a62dbff_18.items, matched check_51601a62dbff_18 e s = true) ∧
      (requiresAll check_51601a62dbff_18.mode = true → ∀ s ∈ check_51601a62dbff_18.items, accounted check_51601a62dbff_18 e s = true) :=
  confirmed_iff check_51601a62dbff_18 e
set_option maxRecDepth 4096 in
example : tests check_51601a62dbff_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第五十五条（节选）　交通建设工程质量监督机构履行监督检查职责时，可以采取下列措施：（一）进入被检查单位和施工现场进行检查；（二）询问被检查的单位、利害关系人，要求其说明有关情况；（三）要求被检查的单位提供有关工程质量安全的文件和资料；（四）发现有影响工程质量和违反安全生产要求的行为时，责令改正；（五）发现有安全事故隐患时，责令立即排除；重大安全事故隐患排除前或者排除过程中无法保证安全的，责令暂时停止施工并撤出危险区域人员；（六）对不符合质量安全要求的原材料、半成品、成品等，可以抽样取证、先行登记保存；（七）对检查中发现的重大质量和安全隐患实行挂牌督办；（八）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_847767d81c15_55 : Rule :=
  ⟨"交通建设工程质量监督机构履行监督检查职责时，可以采取下列措施：", .candidate, ["进入被检查单位和施工现场进行检查", "询问被检查的单位、利害关系人，要求其说明有关情况", "要求被检查的单位提供有关工程质量安全的文件和资料", "发现有影响工程质量和违反安全生产要求的行为时，责令改正", "发现有安全事故隐患时，责令立即排除；重大安全事故隐患排除前或者排除过程中无法保证安全的，责令暂时停止施工并撤出危险区域人员", "对不符合质量安全要求的原材料、半成品、成品等，可以抽样取证、先行登记保存", "对检查中发现的重大质量和安全隐患实行挂牌督办", "法律、法规规定的其他措施"]⟩
theorem rule_847767d81c15_55 (e : Evidence) :
    confirmed check_847767d81c15_55 e = true ↔ e.sameCase = true ∧ e.common check_847767d81c15_55.head = .yes ∧
      (∃ s ∈ check_847767d81c15_55.items, matched check_847767d81c15_55 e s = true) ∧
      (requiresAll check_847767d81c15_55.mode = true → ∀ s ∈ check_847767d81c15_55.items, accounted check_847767d81c15_55 e s = true) :=
  confirmed_iff check_847767d81c15_55 e
set_option maxRecDepth 4096 in
example : tests check_847767d81c15_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第十七条（节选）　产品质量监督检查中发生的检验费用按下列规定处理：（一）监督抽查检验费用由同级财政列支；（二）定期监督检验按国家有关规定收取检验成本费；（三）监督检查中不合格产品复查检验费用由受检单位承担；（四）复验费用由责任方承担；（五）委托检验费用由委托方承担。
连续编号分项核对·列举事项的分项归属
-/
def check_aa7ebbb6ff91_17 : Rule :=
  ⟨"产品质量监督检查中发生的检验费用按下列规定处理：", .candidate, ["监督抽查检验费用由同级财政列支", "定期监督检验按国家有关规定收取检验成本费", "监督检查中不合格产品复查检验费用由受检单位承担", "复验费用由责任方承担", "委托检验费用由委托方承担"]⟩
theorem rule_aa7ebbb6ff91_17 (e : Evidence) :
    confirmed check_aa7ebbb6ff91_17 e = true ↔ e.sameCase = true ∧ e.common check_aa7ebbb6ff91_17.head = .yes ∧
      (∃ s ∈ check_aa7ebbb6ff91_17.items, matched check_aa7ebbb6ff91_17 e s = true) ∧
      (requiresAll check_aa7ebbb6ff91_17.mode = true → ∀ s ∈ check_aa7ebbb6ff91_17.items, accounted check_aa7ebbb6ff91_17 e s = true) :=
  confirmed_iff check_aa7ebbb6ff91_17 e
set_option maxRecDepth 4096 in
example : tests check_aa7ebbb6ff91_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第八条（节选）　下列事项不应当作为议案提出:（一）全国人民代表大会及其常务委员会和国务院职权范围内的事项；（二）应当由省以下各级人民代表大会及其常务委员会和各级人民政府处理的地方性事务；（三）监察委员会监察权、人民法院审判权、人民检察院检察权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于省人民代表大会及其常务委员会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_50fde4d989b9_8 : Rule :=
  ⟨"下列事项不应当作为议案提出:", .candidate, ["全国人民代表大会及其常务委员会和国务院职权范围内的事项", "应当由省以下各级人民代表大会及其常务委员会和各级人民政府处理的地方性事务", "监察委员会监察权、人民法院审判权、人民检察院检察权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于省人民代表大会及其常务委员会职权范围内的事项"]⟩
theorem rule_50fde4d989b9_8 (e : Evidence) :
    confirmed check_50fde4d989b9_8 e = true ↔ e.sameCase = true ∧ e.common check_50fde4d989b9_8.head = .yes ∧
      (∃ s ∈ check_50fde4d989b9_8.items, matched check_50fde4d989b9_8 e s = true) ∧
      (requiresAll check_50fde4d989b9_8.mode = true → ∀ s ∈ check_50fde4d989b9_8.items, accounted check_50fde4d989b9_8 e s = true) :=
  confirmed_iff check_50fde4d989b9_8 e
set_option maxRecDepth 4096 in
example : tests check_50fde4d989b9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第二十条（节选）　议案审查委员会根据审查情况,对代表提出的议案分别提出以下处理意见:（一）建议列入本次省人民代表大会会议议程；（二）建议交由省人大常委会或者省人大有关专门委员会审议并提出处理意见；（三）建议作为代表建议办理。
连续编号分项核对·列举事项的分项归属
-/
def check_50fde4d989b9_20 : Rule :=
  ⟨"议案审查委员会根据审查情况,对代表提出的议案分别提出以下处理意见:", .candidate, ["建议列入本次省人民代表大会会议议程", "建议交由省人大常委会或者省人大有关专门委员会审议并提出处理意见", "建议作为代表建议办理"]⟩
theorem rule_50fde4d989b9_20 (e : Evidence) :
    confirmed check_50fde4d989b9_20 e = true ↔ e.sameCase = true ∧ e.common check_50fde4d989b9_20.head = .yes ∧
      (∃ s ∈ check_50fde4d989b9_20.items, matched check_50fde4d989b9_20 e s = true) ∧
      (requiresAll check_50fde4d989b9_20.mode = true → ∀ s ∈ check_50fde4d989b9_20.items, accounted check_50fde4d989b9_20 e s = true) :=
  confirmed_iff check_50fde4d989b9_20 e
set_option maxRecDepth 4096 in
example : tests check_50fde4d989b9_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886bb49f7f0c44
原文节选
第五条（节选）　下列重大事项，应当向省人大常委会报告，必要时省人大常委会可以作出决议、决定：（一）贯彻执行宪法、法律、法规以及全国人民代表大会及其常务委员会和省人民代表大会及其常务委员会决议、决定的情况；（二）本省国民经济和社会发展规划、计划的执行情况，省级预算执行情况、省级预算执行和其他财政收支审计及整改情况；（三）贯彻《国务院关于支持贵州在新时代西部大开发上闯新路的意见》、推动高质量发展、优化营商环境、完善法治保障等重大措施的情况；（四）国有资产的保值增值和管理情况；（五）涉及面广、影响深远、投资巨大的关系国计民生的重大建设项目情况；（六）就业、养老、住房、医疗、就学等涉及人民群众切身利益的重要情况及重大改革措施；（七）教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、安全生产、社会保障、社会治理等工作的重要情况；（八）铸牢中华民族共同体意识，推动少数民族地区经济社会发展，促进民族团结繁荣进步方面的重要情况；（九）农村改革、农业发展、农民增收、巩固拓展脱贫攻坚成果、全面推进乡村振兴的重要情况以及重大涉农政策的贯彻实施情况；（十）省级人民政府机构改革的重大措施；（十一）突发事件应对管理、重大自然灾害救济救助的情况；（十二）人大代表建议、批评和意见的办理情况；（十三）省人大常委会依法交办的公民控告、申诉和社会反映强烈的重大案件的调查、处理情况；（十四）法律、法规规定或者省人大常委会认为需要报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a4ac14d3c07d_5 : Rule :=
  ⟨"下列重大事项，应当向省人大常委会报告，必要时省人大常委会可以作出决议、决定：", .candidate, ["贯彻执行宪法、法律、法规以及全国人民代表大会及其常务委员会和省人民代表大会及其常务委员会决议、决定的情况", "本省国民经济和社会发展规划、计划的执行情况，省级预算执行情况、省级预算执行和其他财政收支审计及整改情况", "贯彻《国务院关于支持贵州在新时代西部大开发上闯新路的意见》、推动高质量发展、优化营商环境、完善法治保障等重大措施的情况", "国有资产的保值增值和管理情况", "涉及面广、影响深远、投资巨大的关系国计民生的重大建设项目情况", "就业、养老、住房、医疗、就学等涉及人民群众切身利益的重要情况及重大改革措施", "教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、安全生产、社会保障、社会治理等工作的重要情况", "铸牢中华民族共同体意识，推动少数民族地区经济社会发展，促进民族团结繁荣进步方面的重要情况", "农村改革、农业发展、农民增收、巩固拓展脱贫攻坚成果、全面推进乡村振兴的重要情况以及重大涉农政策的贯彻实施情况", "省级人民政府机构改革的重大措施", "突发事件应对管理、重大自然灾害救济救助的情况", "人大代表建议、批评和意见的办理情况", "省人大常委会依法交办的公民控告、申诉和社会反映强烈的重大案件的调查、处理情况", "法律、法规规定或者省人大常委会认为需要报告的其他事项"]⟩
theorem rule_a4ac14d3c07d_5 (e : Evidence) :
    confirmed check_a4ac14d3c07d_5 e = true ↔ e.sameCase = true ∧ e.common check_a4ac14d3c07d_5.head = .yes ∧
      (∃ s ∈ check_a4ac14d3c07d_5.items, matched check_a4ac14d3c07d_5 e s = true) ∧
      (requiresAll check_a4ac14d3c07d_5.mode = true → ∀ s ∈ check_a4ac14d3c07d_5.items, accounted check_a4ac14d3c07d_5 e s = true) :=
  confirmed_iff check_a4ac14d3c07d_5 e
set_option maxRecDepth 4096 in
example : tests check_a4ac14d3c07d_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十九条（节选）　经营者不得有下列价格行为：（一）使用欺骗性或者误导性的语言、文字、图片、计量单位等方式标价；（二）标示的市场最低价、出厂价、批发价、特价、极品价等价格无依据或者无从比较；（三）对同一商品或者服务，在同一交易场所同时使用标价不一的标价签或者价目表；（四）降价销售所标示的折扣商品或者服务与实际不符；（五）虚构原价、虚构降价原因、虚假优惠折扣、谎称降价或者将要提价等；（六）采取价外馈赠方式销售商品和提供服务时，不如实标示馈赠物品的品名、规格、等级、数量和服务项目、服务内容；（七）在标价之外加价出售商品或者收取未标明的费用，或者巧立名目变相提高商品价格或者加收费用；（八）无服务事实收取费用；（九）对实行市场调节价的商品价格和服务收费，谎称为政府指导价或者政府定价；（十）违反规定以保证金、抵押金等形式变相收费；（十一）未按照规定申领《收费许可证》或者《收费许可证》未经年度审验而收费；（十二）擅自设立属于政府指导价或者政府定价范围的服务收费项目，收取《收费许可证》上未标明的收费或者提高收费标准，未按照规定填写收费票据，延长收费时限，增加收费频次；（十三）利用行政性垄断或者行业性垄断的优势，违反规定收费或者强制性销售高价商品或者强制性提供服务，强制性收购或者变相压价收购；（十四）联合固定价格或者限制转售价格；（十五）利用自然灾害或者突发性事件哄抬物价、违反规定收费；（十六）涂改、伪造、买卖政府价格批文；（十七）法律、法规、规章禁止的其他不正当价格行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_8eee5ecba6a4_19 : Rule :=
  ⟨"经营者不得有下列价格行为：", .prohibited, ["使用欺骗性或者误导性的语言、文字、图片、计量单位等方式标价", "标示的市场最低价、出厂价、批发价、特价、极品价等价格无依据或者无从比较", "对同一商品或者服务，在同一交易场所同时使用标价不一的标价签或者价目表", "降价销售所标示的折扣商品或者服务与实际不符", "虚构原价、虚构降价原因、虚假优惠折扣、谎称降价或者将要提价等", "采取价外馈赠方式销售商品和提供服务时，不如实标示馈赠物品的品名、规格、等级、数量和服务项目、服务内容", "在标价之外加价出售商品或者收取未标明的费用，或者巧立名目变相提高商品价格或者加收费用", "无服务事实收取费用", "对实行市场调节价的商品价格和服务收费，谎称为政府指导价或者政府定价", "违反规定以保证金、抵押金等形式变相收费", "未按照规定申领《收费许可证》或者《收费许可证》未经年度审验而收费", "擅自设立属于政府指导价或者政府定价范围的服务收费项目，收取《收费许可证》上未标明的收费或者提高收费标准，未按照规定填写收费票据，延长收费时限，增加收费频次", "利用行政性垄断或者行业性垄断的优势，违反规定收费或者强制性销售高价商品或者强制性提供服务，强制性收购或者变相压价收购", "联合固定价格或者限制转售价格", "利用自然灾害或者突发性事件哄抬物价、违反规定收费", "涂改、伪造、买卖政府价格批文", "法律、法规、规章禁止的其他不正当价格行为"]⟩
theorem rule_8eee5ecba6a4_19 (e : Evidence) :
    confirmed check_8eee5ecba6a4_19 e = true ↔ e.sameCase = true ∧ e.common check_8eee5ecba6a4_19.head = .yes ∧
      (∃ s ∈ check_8eee5ecba6a4_19.items, matched check_8eee5ecba6a4_19 e s = true) ∧
      (requiresAll check_8eee5ecba6a4_19.mode = true → ∀ s ∈ check_8eee5ecba6a4_19.items, accounted check_8eee5ecba6a4_19 e s = true) :=
  confirmed_iff check_8eee5ecba6a4_19 e
set_option maxRecDepth 4096 in
example : tests check_8eee5ecba6a4_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第十九条（节选）　开展工资集体协商应当以下列因素作为协商依据：（一）政府发布的工资指导线、人力资源市场工资指导价位；（二）本县（市、区）城镇居民消费价格指数；（三）本县（市、区）、本行业的职工平均工资水平；（四）上年度企业职工平均工资水平；（五）企业劳动生产率和经济效益；（六）其他与工资集体协商有关的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_4b1ba96c0783_19 : Rule :=
  ⟨"开展工资集体协商应当以下列因素作为协商依据：", .candidate, ["政府发布的工资指导线、人力资源市场工资指导价位", "本县（市、区）城镇居民消费价格指数", "本县（市、区）、本行业的职工平均工资水平", "上年度企业职工平均工资水平", "企业劳动生产率和经济效益", "其他与工资集体协商有关的情况"]⟩
theorem rule_4b1ba96c0783_19 (e : Evidence) :
    confirmed check_4b1ba96c0783_19 e = true ↔ e.sameCase = true ∧ e.common check_4b1ba96c0783_19.head = .yes ∧
      (∃ s ∈ check_4b1ba96c0783_19.items, matched check_4b1ba96c0783_19 e s = true) ∧
      (requiresAll check_4b1ba96c0783_19.mode = true → ∀ s ∈ check_4b1ba96c0783_19.items, accounted check_4b1ba96c0783_19 e s = true) :=
  confirmed_iff check_4b1ba96c0783_19 e
set_option maxRecDepth 4096 in
example : tests check_4b1ba96c0783_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十三条（节选）　国有企业、集体企业及其控股企业以外的企业，其职工（代表）大会行使下列职权：（一）听取和审议企业经营管理情况的报告，提出意见和建议；（二）审议通过企业集体合同草案以及劳动安全卫生和女职工、未成年工特殊权益保护措施；（三）监督企业签订劳动合同、集体合同以及社会保险费用的缴纳和工会经费的拨缴；（四）听取和审议职工奖惩办法、职工生活福利和其他重要规章制度；（五）选举、罢免、变更职工董事、职工监事、职工协商代表；（六）推荐劳动模范和先进生产（工作）者候选人；（七）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_4217b32fbe9f_23 : Rule :=
  ⟨"国有企业、集体企业及其控股企业以外的企业，其职工（代表）大会行使下列职权：", .candidate, ["听取和审议企业经营管理情况的报告，提出意见和建议", "审议通过企业集体合同草案以及劳动安全卫生和女职工、未成年工特殊权益保护措施", "监督企业签订劳动合同、集体合同以及社会保险费用的缴纳和工会经费的拨缴", "听取和审议职工奖惩办法、职工生活福利和其他重要规章制度", "选举、罢免、变更职工董事、职工监事、职工协商代表", "推荐劳动模范和先进生产（工作）者候选人", "法律、法规规定的其他职权"]⟩
theorem rule_4217b32fbe9f_23 (e : Evidence) :
    confirmed check_4217b32fbe9f_23 e = true ↔ e.sameCase = true ∧ e.common check_4217b32fbe9f_23.head = .yes ∧
      (∃ s ∈ check_4217b32fbe9f_23.items, matched check_4217b32fbe9f_23 e s = true) ∧
      (requiresAll check_4217b32fbe9f_23.mode = true → ∀ s ∈ check_4217b32fbe9f_23.items, accounted check_4217b32fbe9f_23 e s = true) :=
  confirmed_iff check_4217b32fbe9f_23 e
set_option maxRecDepth 4096 in
example : tests check_4217b32fbe9f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第五十一条（节选）　税务、人力资源社会保障、医保、住房城乡建设等部门在确保信息安全的前提下，应当为市场主体缴纳税费、公积金采取下列便利措施：（一）推动涉税（费）事项全省通办；（二）简化增值税等税收优惠政策申报程序，在法定要求外原则上不再设置流转环节；（三）推行使用财税辅助申报系统，为市场主体提供财务报表与税费申报表数据自动转换服务；（四）推动社会保险、医疗保险、住房公积金工资基数合并申报，实现网上缴纳，减少市场主体缴纳次数，压缩办理时间；（五）推行增值税电子专用发票、增值税电子普通发票、缴费凭证以及其他电子票据、凭证的使用；（六）推进税费事项网上办、掌上办，拓展非接触式办税缴费服务；（七）充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示。
连续编号分项核对·逐项要求的履行记录
-/
def check_dfdc5c01499e_51 : Rule :=
  ⟨"税务、人力资源社会保障、医保、住房城乡建设等部门在确保信息安全的前提下，应当为市场主体缴纳税费、公积金采取下列便利措施：", .duty, ["推动涉税（费）事项全省通办", "简化增值税等税收优惠政策申报程序，在法定要求外原则上不再设置流转环节", "推行使用财税辅助申报系统，为市场主体提供财务报表与税费申报表数据自动转换服务", "推动社会保险、医疗保险、住房公积金工资基数合并申报，实现网上缴纳，减少市场主体缴纳次数，压缩办理时间", "推行增值税电子专用发票、增值税电子普通发票、缴费凭证以及其他电子票据、凭证的使用", "推进税费事项网上办、掌上办，拓展非接触式办税缴费服务", "充分运用信息化手段，及时对市场主体进行纳税提醒和风险提示"]⟩
theorem rule_dfdc5c01499e_51 (e : Evidence) :
    confirmed check_dfdc5c01499e_51 e = true ↔ e.sameCase = true ∧ e.common check_dfdc5c01499e_51.head = .yes ∧
      (∃ s ∈ check_dfdc5c01499e_51.items, matched check_dfdc5c01499e_51 e s = true) ∧
      (requiresAll check_dfdc5c01499e_51.mode = true → ∀ s ∈ check_dfdc5c01499e_51.items, accounted check_dfdc5c01499e_51 e s = true) :=
  confirmed_iff check_dfdc5c01499e_51 e
set_option maxRecDepth 4096 in
example : tests check_dfdc5c01499e_51 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十四条（节选）　辅警享有下列权利：（一）获得履行职责应当具备的工作条件和安全保护等职业保障；（二）获取薪酬，加入工会组织，参加社会保险，享受休息休假等；（三）参加政治理论和业务技能等培训；（四）对所在公安机关提出意见和建议；（五）对劳动争议依法申请调解、仲裁或者提起诉讼；（六）提出解除劳动关系；（七）法律、法规、国家有关规定和劳动合同依法约定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_0eed7c43ff5b_14 : Rule :=
  ⟨"辅警享有下列权利：", .candidate, ["获得履行职责应当具备的工作条件和安全保护等职业保障", "获取薪酬，加入工会组织，参加社会保险，享受休息休假等", "参加政治理论和业务技能等培训", "对所在公安机关提出意见和建议", "对劳动争议依法申请调解、仲裁或者提起诉讼", "提出解除劳动关系", "法律、法规、国家有关规定和劳动合同依法约定的其他权利"]⟩
theorem rule_0eed7c43ff5b_14 (e : Evidence) :
    confirmed check_0eed7c43ff5b_14 e = true ↔ e.sameCase = true ∧ e.common check_0eed7c43ff5b_14.head = .yes ∧
      (∃ s ∈ check_0eed7c43ff5b_14.items, matched check_0eed7c43ff5b_14 e s = true) ∧
      (requiresAll check_0eed7c43ff5b_14.mode = true → ∀ s ∈ check_0eed7c43ff5b_14.items, accounted check_0eed7c43ff5b_14 e s = true) :=
  confirmed_iff check_0eed7c43ff5b_14 e
set_option maxRecDepth 4096 in
example : tests check_0eed7c43ff5b_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第十五条（节选）　辅警应当履行下列义务：（一）遵守法律、法规和公安机关相关规章制度;（二）服从管理、听从指挥;（三）保守国家秘密和工作秘密，维护公安机关的荣誉、形象;（四）爱岗敬业、忠于职守、文明执勤、廉洁奉公;（五）遵守社会公德、职业道德和工作纪律;（六）法律、法规、国家有关规定和劳动合同依法约定的其他义务。
连续编号分项核对·逐项要求的履行记录
-/
def check_0eed7c43ff5b_15 : Rule :=
  ⟨"辅警应当履行下列义务：", .duty, ["遵守法律、法规和公安机关相关规章制度", "服从管理、听从指挥", "保守国家秘密和工作秘密，维护公安机关的荣誉、形象", "爱岗敬业、忠于职守、文明执勤、廉洁奉公", "遵守社会公德、职业道德和工作纪律", "法律、法规、国家有关规定和劳动合同依法约定的其他义务"]⟩
theorem rule_0eed7c43ff5b_15 (e : Evidence) :
    confirmed check_0eed7c43ff5b_15 e = true ↔ e.sameCase = true ∧ e.common check_0eed7c43ff5b_15.head = .yes ∧
      (∃ s ∈ check_0eed7c43ff5b_15.items, matched check_0eed7c43ff5b_15 e s = true) ∧
      (requiresAll check_0eed7c43ff5b_15.mode = true → ∀ s ∈ check_0eed7c43ff5b_15.items, accounted check_0eed7c43ff5b_15 e s = true) :=
  confirmed_iff check_0eed7c43ff5b_15 e
set_option maxRecDepth 4096 in
example : tests check_0eed7c43ff5b_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第三十五条（节选）　辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：（一）本人是案（事）件的当事人或者当事人的近亲属的；（二）本人或者其近亲属与案（事）件有利害关系的；（三）本人与案（事）件当事人有其他关系，可能影响公正处理的。
连续编号分项核对·择一事由的触发
-/
def check_0eed7c43ff5b_35 : Rule :=
  ⟨"辅警在履行职责过程中，遇有下列情形之一的，应当主动申请回避，当事人或者其法定代理人有权提出回避申请：", .reason, ["本人是案（事）件的当事人或者当事人的近亲属的", "本人或者其近亲属与案（事）件有利害关系的", "本人与案（事）件当事人有其他关系，可能影响公正处理的"]⟩
theorem rule_0eed7c43ff5b_35 (e : Evidence) :
    confirmed check_0eed7c43ff5b_35 e = true ↔ e.sameCase = true ∧ e.common check_0eed7c43ff5b_35.head = .yes ∧
      (∃ s ∈ check_0eed7c43ff5b_35.items, matched check_0eed7c43ff5b_35 e s = true) ∧
      (requiresAll check_0eed7c43ff5b_35.mode = true → ∀ s ∈ check_0eed7c43ff5b_35.items, accounted check_0eed7c43ff5b_35 e s = true) :=
  confirmed_iff check_0eed7c43ff5b_35 e
set_option maxRecDepth 4096 in
example : tests check_0eed7c43ff5b_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第七条（节选）　当事人可以申请公证机构证明下列有法律意义的事实、文书：（一）公民、法人或者其他组织享有的民事权利；（二）亲属关系；（三）出生、生存、居住、死亡、婚姻状况、是否受过刑事处分等；（四）学历、经历、职称、职务、国籍；（五）继承权的确认；（六）法人及其他组织的资格、章程、资信、债权债务情况；（七）企业的承包、租赁合同；（八）文书、证件的作成日期及签名、印鉴属实；（九）文书的副本、节本、译本、影印本、复印本与原本相符；（十）不可抗力事件；（十一）其他有法律意义的事实和文书。
连续编号分项核对·列举事项的分项归属
-/
def check_a9b8c7ab3dbf_7 : Rule :=
  ⟨"当事人可以申请公证机构证明下列有法律意义的事实、文书：", .candidate, ["公民、法人或者其他组织享有的民事权利", "亲属关系", "出生、生存、居住、死亡、婚姻状况、是否受过刑事处分等", "学历、经历、职称、职务、国籍", "继承权的确认", "法人及其他组织的资格、章程、资信、债权债务情况", "企业的承包、租赁合同", "文书、证件的作成日期及签名、印鉴属实", "文书的副本、节本、译本、影印本、复印本与原本相符", "不可抗力事件", "其他有法律意义的事实和文书"]⟩
theorem rule_a9b8c7ab3dbf_7 (e : Evidence) :
    confirmed check_a9b8c7ab3dbf_7 e = true ↔ e.sameCase = true ∧ e.common check_a9b8c7ab3dbf_7.head = .yes ∧
      (∃ s ∈ check_a9b8c7ab3dbf_7.items, matched check_a9b8c7ab3dbf_7 e s = true) ∧
      (requiresAll check_a9b8c7ab3dbf_7.mode = true → ∀ s ∈ check_a9b8c7ab3dbf_7.items, accounted check_a9b8c7ab3dbf_7 e s = true) :=
  confirmed_iff check_a9b8c7ab3dbf_7 e
set_option maxRecDepth 4096 in
example : tests check_a9b8c7ab3dbf_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第十三条（节选）　公证机构办理下列与公证相关的法律事务：（一）清点、保管遗产，保管遗嘱或者其他文书；（二）封存样品；（三）代写法律文书；（四）法律咨询；（五）根据当事人的申请，调解公证事项在履行过程中发生的纠纷；（六）为国家机关、社会团体、企业事业单位和其他组织提供常年公证服务。
连续编号分项核对·列举事项的分项归属
-/
def check_a9b8c7ab3dbf_13 : Rule :=
  ⟨"公证机构办理下列与公证相关的法律事务：", .candidate, ["清点、保管遗产，保管遗嘱或者其他文书", "封存样品", "代写法律文书", "法律咨询", "根据当事人的申请，调解公证事项在履行过程中发生的纠纷", "为国家机关、社会团体、企业事业单位和其他组织提供常年公证服务"]⟩
theorem rule_a9b8c7ab3dbf_13 (e : Evidence) :
    confirmed check_a9b8c7ab3dbf_13 e = true ↔ e.sameCase = true ∧ e.common check_a9b8c7ab3dbf_13.head = .yes ∧
      (∃ s ∈ check_a9b8c7ab3dbf_13.items, matched check_a9b8c7ab3dbf_13 e s = true) ∧
      (requiresAll check_a9b8c7ab3dbf_13.mode = true → ∀ s ∈ check_a9b8c7ab3dbf_13.items, accounted check_a9b8c7ab3dbf_13 e s = true) :=
  confirmed_iff check_a9b8c7ab3dbf_13 e
set_option maxRecDepth 4096 in
example : tests check_a9b8c7ab3dbf_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十一条（节选）　县级以上人民政府农业行政主管部门应当在下列区域设置农产品产地安全监测点：（一）工矿企业周边的农产品生产区；（二）污水灌溉区；（三）城市郊区农产品生产区；（四）重要农产品生产区、无公害农产品产地及地方特色农产品生产区；（五）其他需要监测的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_3e277fbdb6ae_11 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门应当在下列区域设置农产品产地安全监测点：", .candidate, ["工矿企业周边的农产品生产区", "污水灌溉区", "城市郊区农产品生产区", "重要农产品生产区、无公害农产品产地及地方特色农产品生产区", "其他需要监测的区域"]⟩
theorem rule_3e277fbdb6ae_11 (e : Evidence) :
    confirmed check_3e277fbdb6ae_11 e = true ↔ e.sameCase = true ∧ e.common check_3e277fbdb6ae_11.head = .yes ∧
      (∃ s ∈ check_3e277fbdb6ae_11.items, matched check_3e277fbdb6ae_11 e s = true) ∧
      (requiresAll check_3e277fbdb6ae_11.mode = true → ∀ s ∈ check_3e277fbdb6ae_11.items, accounted check_3e277fbdb6ae_11 e s = true) :=
  confirmed_iff check_3e277fbdb6ae_11 e
set_option maxRecDepth 4096 in
example : tests check_3e277fbdb6ae_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第二十六条（节选）　违反本条例，有下列行为之一尚不构成犯罪的，由县级人民政府农业行政部门或者其他有关部门责令其限期改正或者恢复原状，造成损失的应当依法赔偿，可以对主管人员和其他直接责任人员处以损失金额10％至30％的罚款：（一）平调、挪用、截留集体资产的；（二）侵占、哄抢、私分、损坏集体资产的；（三）非法以集体资产担保的；（四）非法改变集体资产产权的；（五）违反有关规定低价处理、转让集体资产的；（六）在发包、折股、租赁和出售集体资产时徇私舞弊的。
连续编号分项核对·择一事由的触发
-/
def check_32375b969118_26 : Rule :=
  ⟨"违反本条例，有下列行为之一尚不构成犯罪的，由县级人民政府农业行政部门或者其他有关部门责令其限期改正或者恢复原状，造成损失的应当依法赔偿，可以对主管人员和其他直接责任人员处以损失金额10％至30％的罚款：", .reason, ["平调、挪用、截留集体资产的", "侵占、哄抢、私分、损坏集体资产的", "非法以集体资产担保的", "非法改变集体资产产权的", "违反有关规定低价处理、转让集体资产的", "在发包、折股、租赁和出售集体资产时徇私舞弊的"]⟩
theorem rule_32375b969118_26 (e : Evidence) :
    confirmed check_32375b969118_26 e = true ↔ e.sameCase = true ∧ e.common check_32375b969118_26.head = .yes ∧
      (∃ s ∈ check_32375b969118_26.items, matched check_32375b969118_26 e s = true) ∧
      (requiresAll check_32375b969118_26.mode = true → ∀ s ∈ check_32375b969118_26.items, accounted check_32375b969118_26 e s = true) :=
  confirmed_iff check_32375b969118_26 e
set_option maxRecDepth 4096 in
example : tests check_32375b969118_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二条（节选）　本条例所称窃电是指以非法占用电能为目的，不计量用电或者少计量用电的下列行为：（一）在供电企业的供电设施上擅自接线用电；（二）绕越用电计量装置用电；（三）伪造或者开启用电计量装置的法定封印用电；（四）故意损坏用电计量装置用电；（五）故意致使用电计量装置计量不准或者失效用电；（六）安装窃电装置用电；（七）采取其他方式窃电。
连续编号分项核对·列举事项的分项归属
-/
def check_2774958a63df_2 : Rule :=
  ⟨"本条例所称窃电是指以非法占用电能为目的，不计量用电或者少计量用电的下列行为：", .candidate, ["在供电企业的供电设施上擅自接线用电", "绕越用电计量装置用电", "伪造或者开启用电计量装置的法定封印用电", "故意损坏用电计量装置用电", "故意致使用电计量装置计量不准或者失效用电", "安装窃电装置用电", "采取其他方式窃电"]⟩
theorem rule_2774958a63df_2 (e : Evidence) :
    confirmed check_2774958a63df_2 e = true ↔ e.sameCase = true ∧ e.common check_2774958a63df_2.head = .yes ∧
      (∃ s ∈ check_2774958a63df_2.items, matched check_2774958a63df_2 e s = true) ∧
      (requiresAll check_2774958a63df_2.mode = true → ∀ s ∈ check_2774958a63df_2.items, accounted check_2774958a63df_2 e s = true) :=
  confirmed_iff check_2774958a63df_2 e
set_option maxRecDepth 4096 in
example : tests check_2774958a63df_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十条（节选）　省人民政府司法行政部门依法对从事下列司法鉴定事项的司法鉴定人和司法鉴定机构进行登记管理：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他应当对司法鉴定人和司法鉴定机构实行登记管理的鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7c4598d5db53_10 : Rule :=
  ⟨"省人民政府司法行政部门依法对从事下列司法鉴定事项的司法鉴定人和司法鉴定机构进行登记管理：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他应当对司法鉴定人和司法鉴定机构实行登记管理的鉴定事项"]⟩
theorem rule_7c4598d5db53_10 (e : Evidence) :
    confirmed check_7c4598d5db53_10 e = true ↔ e.sameCase = true ∧ e.common check_7c4598d5db53_10.head = .yes ∧
      (∃ s ∈ check_7c4598d5db53_10.items, matched check_7c4598d5db53_10 e s = true) ∧
      (requiresAll check_7c4598d5db53_10.mode = true → ∀ s ∈ check_7c4598d5db53_10.items, accounted check_7c4598d5db53_10 e s = true) :=
  confirmed_iff check_7c4598d5db53_10 e
set_option maxRecDepth 4096 in
example : tests check_7c4598d5db53_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十一条（节选）　司法鉴定机构有下列情形之一的，由省或者市州人民政府司法行政部门依法给予警告，并责令其改正：（一）超出登记的司法鉴定业务范围开展司法鉴定活动的；（二）未经依法登记擅自设立分支机构的；（三）未依法办理变更登记的；（四）出借司法鉴定许可证的；（五）组织未取得司法鉴定人执业证的人员从事司法鉴定业务的；（六）无正当理由拒绝接受司法鉴定委托的；（七）违反司法鉴定收费管理办法的；（八）支付回扣、介绍费，进行虚假宣传等不正当行为的；（九）拒绝接受司法行政机关监督、检查或者向其提供虚假材料的；（十）接受委托后转委托的；（十一）接受办案机关办案人个人委托，进行司法鉴定的；（十二）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_7c4598d5db53_51 : Rule :=
  ⟨"司法鉴定机构有下列情形之一的，由省或者市州人民政府司法行政部门依法给予警告，并责令其改正：", .reason, ["超出登记的司法鉴定业务范围开展司法鉴定活动的", "未经依法登记擅自设立分支机构的", "未依法办理变更登记的", "出借司法鉴定许可证的", "组织未取得司法鉴定人执业证的人员从事司法鉴定业务的", "无正当理由拒绝接受司法鉴定委托的", "违反司法鉴定收费管理办法的", "支付回扣、介绍费，进行虚假宣传等不正当行为的", "拒绝接受司法行政机关监督、检查或者向其提供虚假材料的", "接受委托后转委托的", "接受办案机关办案人个人委托，进行司法鉴定的", "法律、法规规定的其他情形"]⟩
theorem rule_7c4598d5db53_51 (e : Evidence) :
    confirmed check_7c4598d5db53_51 e = true ↔ e.sameCase = true ∧ e.common check_7c4598d5db53_51.head = .yes ∧
      (∃ s ∈ check_7c4598d5db53_51.items, matched check_7c4598d5db53_51 e s = true) ∧
      (requiresAll check_7c4598d5db53_51.mode = true → ∀ s ∈ check_7c4598d5db53_51.items, accounted check_7c4598d5db53_51 e s = true) :=
  confirmed_iff check_7c4598d5db53_51 e
set_option maxRecDepth 4096 in
example : tests check_7c4598d5db53_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第五十二条（节选）　司法鉴定人有下列情形之一的，由省或者市州人民政府司法行政部门依法给予警告，并责令其改正：（一）同时在两个以上司法鉴定机构执业的；（二）超出登记的执业类别执业的；（三）私自接受司法鉴定委托的；（四）违反保密和回避规定的；（五）拒绝接受司法行政机关监督、检查或者向其提供虚假材料的；（六）不按照规定执行技术标准或者技术规范的；（七）不按照约定或者规定时限作出鉴定意见，并制作司法鉴定文书的；（八）未妥善保管送鉴的鉴定材料的；（九）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_7c4598d5db53_52 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由省或者市州人民政府司法行政部门依法给予警告，并责令其改正：", .reason, ["同时在两个以上司法鉴定机构执业的", "超出登记的执业类别执业的", "私自接受司法鉴定委托的", "违反保密和回避规定的", "拒绝接受司法行政机关监督、检查或者向其提供虚假材料的", "不按照规定执行技术标准或者技术规范的", "不按照约定或者规定时限作出鉴定意见，并制作司法鉴定文书的", "未妥善保管送鉴的鉴定材料的", "法律、法规规定的其他情形"]⟩
theorem rule_7c4598d5db53_52 (e : Evidence) :
    confirmed check_7c4598d5db53_52 e = true ↔ e.sameCase = true ∧ e.common check_7c4598d5db53_52.head = .yes ∧
      (∃ s ∈ check_7c4598d5db53_52.items, matched check_7c4598d5db53_52 e s = true) ∧
      (requiresAll check_7c4598d5db53_52.mode = true → ∀ s ∈ check_7c4598d5db53_52.items, accounted check_7c4598d5db53_52 e s = true) :=
  confirmed_iff check_7c4598d5db53_52 e
set_option maxRecDepth 4096 in
example : tests check_7c4598d5db53_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第十七条（节选）　本条例所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）地方金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_dd21c7ed0347_17 : Rule :=
  ⟨"本条例所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "地方金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_dd21c7ed0347_17 (e : Evidence) :
    confirmed check_dd21c7ed0347_17 e = true ↔ e.sameCase = true ∧ e.common check_dd21c7ed0347_17.head = .yes ∧
      (∃ s ∈ check_dd21c7ed0347_17.items, matched check_dd21c7ed0347_17 e s = true) ∧
      (requiresAll check_dd21c7ed0347_17.mode = true → ∀ s ∈ check_dd21c7ed0347_17.items, accounted check_dd21c7ed0347_17 e s = true) :=
  confirmed_iff check_dd21c7ed0347_17 e
set_option maxRecDepth 4096 in
example : tests check_dd21c7ed0347_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十条（节选）　经审查，认为规范性文件不存在本条例第十五条、第十六条、第十七条规定问题，但存在下列情形的，可以函告制定机关予以提醒，或者提出有关意见建议：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_934a29169caa_40 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第十五条、第十六条、第十七条规定问题，但存在下列情形的，可以函告制定机关予以提醒，或者提出有关意见建议：", .candidate, ["引用的法律、法规已经修改或者废止", "条文序号错误", "规定的事项不明确", "可能造成理解歧义、执行不当等问题", "其他可能影响规范性文件适用的情形"]⟩
theorem rule_934a29169caa_40 (e : Evidence) :
    confirmed check_934a29169caa_40 e = true ↔ e.sameCase = true ∧ e.common check_934a29169caa_40.head = .yes ∧
      (∃ s ∈ check_934a29169caa_40.items, matched check_934a29169caa_40 e s = true) ∧
      (requiresAll check_934a29169caa_40.mode = true → ∀ s ∈ check_934a29169caa_40.items, accounted check_934a29169caa_40 e s = true) :=
  confirmed_iff check_934a29169caa_40 e
set_option maxRecDepth 4096 in
example : tests check_934a29169caa_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第四十一条（节选）　制定机关未按照书面审查意见或者处理计划对规范性文件及时予以修改、废止的，备案审查工作机构、专门委员会、常委会其他工作机构依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销；（四）要求本级人民政府对其工作部门制定的有关规范性文件予以撤销。
连续编号分项核对·列举事项的分项归属
-/
def check_934a29169caa_41 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划对规范性文件及时予以修改、废止的，备案审查工作机构、专门委员会、常委会其他工作机构依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：", .candidate, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销", "要求本级人民政府对其工作部门制定的有关规范性文件予以撤销"]⟩
theorem rule_934a29169caa_41 (e : Evidence) :
    confirmed check_934a29169caa_41 e = true ↔ e.sameCase = true ∧ e.common check_934a29169caa_41.head = .yes ∧
      (∃ s ∈ check_934a29169caa_41.items, matched check_934a29169caa_41 e s = true) ∧
      (requiresAll check_934a29169caa_41.mode = true → ∀ s ∈ check_934a29169caa_41.items, accounted check_934a29169caa_41 e s = true) :=
  confirmed_iff check_934a29169caa_41 e
set_option maxRecDepth 4096 in
example : tests check_934a29169caa_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十七条（节选）　格式条款不得含有免除格式合同提供方下列责任的内容：（一）造成对方人身伤害的责任；（二）因故意或者重大过失造成对方财产损失的责任；（三）对提供的商品或者服务依法应当承担的保修、承诺责任；（四）因违约依法应当承担的违约责任；（五）其他依法应当承担的责任。
连续编号分项核对·列举事项的分项归属
-/
def check_a9fce0a19e17_17 : Rule :=
  ⟨"格式条款不得含有免除格式合同提供方下列责任的内容：", .candidate, ["造成对方人身伤害的责任", "因故意或者重大过失造成对方财产损失的责任", "对提供的商品或者服务依法应当承担的保修、承诺责任", "因违约依法应当承担的违约责任", "其他依法应当承担的责任"]⟩
theorem rule_a9fce0a19e17_17 (e : Evidence) :
    confirmed check_a9fce0a19e17_17 e = true ↔ e.sameCase = true ∧ e.common check_a9fce0a19e17_17.head = .yes ∧
      (∃ s ∈ check_a9fce0a19e17_17.items, matched check_a9fce0a19e17_17 e s = true) ∧
      (requiresAll check_a9fce0a19e17_17.mode = true → ∀ s ∈ check_a9fce0a19e17_17.items, accounted check_a9fce0a19e17_17 e s = true) :=
  confirmed_iff check_a9fce0a19e17_17 e
set_option maxRecDepth 4096 in
example : tests check_a9fce0a19e17_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十八条（节选）　格式条款不得含有加重对方下列责任的内容：（一）违约金或者损害赔偿金超过合理数额；（二）承担应当由格式合同提供方承担的经营风险责任；（三）违反法律、法规加重对方责任的其他内容。
连续编号分项核对·列举禁令的行为命中
-/
def check_a9fce0a19e17_18 : Rule :=
  ⟨"格式条款不得含有加重对方下列责任的内容：", .prohibited, ["违约金或者损害赔偿金超过合理数额", "承担应当由格式合同提供方承担的经营风险责任", "违反法律、法规加重对方责任的其他内容"]⟩
theorem rule_a9fce0a19e17_18 (e : Evidence) :
    confirmed check_a9fce0a19e17_18 e = true ↔ e.sameCase = true ∧ e.common check_a9fce0a19e17_18.head = .yes ∧
      (∃ s ∈ check_a9fce0a19e17_18.items, matched check_a9fce0a19e17_18 e s = true) ∧
      (requiresAll check_a9fce0a19e17_18.mode = true → ∀ s ∈ check_a9fce0a19e17_18.items, accounted check_a9fce0a19e17_18 e s = true) :=
  confirmed_iff check_a9fce0a19e17_18 e
set_option maxRecDepth 4096 in
example : tests check_a9fce0a19e17_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十九条（节选）　格式条款不得含有排除对方下列主要权利的内容：（一）依法变更或者解除合同的权利；（二）请求支付违约金或者请求损害赔偿的权利；（三）解释合同的权利；（四）就合同争议提起仲裁或者诉讼的权利。
连续编号分项核对·列举事项的分项归属
-/
def check_a9fce0a19e17_19 : Rule :=
  ⟨"格式条款不得含有排除对方下列主要权利的内容：", .candidate, ["依法变更或者解除合同的权利", "请求支付违约金或者请求损害赔偿的权利", "解释合同的权利", "就合同争议提起仲裁或者诉讼的权利"]⟩
theorem rule_a9fce0a19e17_19 (e : Evidence) :
    confirmed check_a9fce0a19e17_19 e = true ↔ e.sameCase = true ∧ e.common check_a9fce0a19e17_19.head = .yes ∧
      (∃ s ∈ check_a9fce0a19e17_19.items, matched check_a9fce0a19e17_19 e s = true) ∧
      (requiresAll check_a9fce0a19e17_19.mode = true → ∀ s ∈ check_a9fce0a19e17_19.items, accounted check_a9fce0a19e17_19 e s = true) :=
  confirmed_iff check_a9fce0a19e17_19 e
set_option maxRecDepth 4096 in
example : tests check_a9fce0a19e17_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第四十一条（节选）　禁止在下列区域内建设排放噪声的工业设施：（一）居住区和其他人口密集区；（二）医院、疗养院、学校、图书馆、幼儿园、老年公寓、机关、科研等单位所在的区域；（三）风景名胜区、自然保护区、野生动植物保护区；（四）县级以上人民政府确定的其他重点保护区域。
连续编号分项核对·列举事项的分项归属
-/
def check_b581e6e7ef0b_41 : Rule :=
  ⟨"禁止在下列区域内建设排放噪声的工业设施：", .candidate, ["居住区和其他人口密集区", "医院、疗养院、学校、图书馆、幼儿园、老年公寓、机关、科研等单位所在的区域", "风景名胜区、自然保护区、野生动植物保护区", "县级以上人民政府确定的其他重点保护区域"]⟩
theorem rule_b581e6e7ef0b_41 (e : Evidence) :
    confirmed check_b581e6e7ef0b_41 e = true ↔ e.sameCase = true ∧ e.common check_b581e6e7ef0b_41.head = .yes ∧
      (∃ s ∈ check_b581e6e7ef0b_41.items, matched check_b581e6e7ef0b_41 e s = true) ∧
      (requiresAll check_b581e6e7ef0b_41.mode = true → ∀ s ∈ check_b581e6e7ef0b_41.items, accounted check_b581e6e7ef0b_41 e s = true) :=
  confirmed_iff check_b581e6e7ef0b_41 e
set_option maxRecDepth 4096 in
example : tests check_b581e6e7ef0b_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第九条（节选）　下列情形，应当以普通话为基本用语：（一）国家机关公务活动；（二）学校及其他教育机构的教育教学活动；（三）广播电台、电视台的播音、主持和采访活动，制作的电影、电视剧、汉语文音像制品、有声电子出版物；（四）商业、金融、旅游、文化、体育、卫生、铁路、民航、交通、邮政、电信等公共服务行业直接面向公众的服务活动；（五）会议、展览、庆典等活动；（六）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_16e2b46b2076_9 : Rule :=
  ⟨"下列情形，应当以普通话为基本用语：", .candidate, ["国家机关公务活动", "学校及其他教育机构的教育教学活动", "广播电台、电视台的播音、主持和采访活动，制作的电影、电视剧、汉语文音像制品、有声电子出版物", "商业、金融、旅游、文化、体育、卫生、铁路、民航、交通、邮政、电信等公共服务行业直接面向公众的服务活动", "会议、展览、庆典等活动", "法律、法规规定的其他情形"]⟩
theorem rule_16e2b46b2076_9 (e : Evidence) :
    confirmed check_16e2b46b2076_9 e = true ↔ e.sameCase = true ∧ e.common check_16e2b46b2076_9.head = .yes ∧
      (∃ s ∈ check_16e2b46b2076_9.items, matched check_16e2b46b2076_9 e s = true) ∧
      (requiresAll check_16e2b46b2076_9.mode = true → ∀ s ∈ check_16e2b46b2076_9.items, accounted check_16e2b46b2076_9 e s = true) :=
  confirmed_iff check_16e2b46b2076_9 e
set_option maxRecDepth 4096 in
example : tests check_16e2b46b2076_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十四条（节选）　下列事项可以不办理取水许可和缴纳水资源费：（一）农村家庭生活和零星散养、圈养畜禽饮用等少量取水的；（二）农业抗旱临时应急取水的；（三）防御和消除对公共安全或者公共利益的危害，临时应急取水的；（四）维护生态环境临时应急取水的；（五）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_76fa98a93921_24 : Rule :=
  ⟨"下列事项可以不办理取水许可和缴纳水资源费：", .candidate, ["农村家庭生活和零星散养、圈养畜禽饮用等少量取水的", "农业抗旱临时应急取水的", "防御和消除对公共安全或者公共利益的危害，临时应急取水的", "维护生态环境临时应急取水的", "法律、法规规定的其他事项"]⟩
theorem rule_76fa98a93921_24 (e : Evidence) :
    confirmed check_76fa98a93921_24 e = true ↔ e.sameCase = true ∧ e.common check_76fa98a93921_24.head = .yes ∧
      (∃ s ∈ check_76fa98a93921_24.items, matched check_76fa98a93921_24 e s = true) ∧
      (requiresAll check_76fa98a93921_24.mode = true → ∀ s ∈ check_76fa98a93921_24.items, accounted check_76fa98a93921_24 e s = true) :=
  confirmed_iff check_76fa98a93921_24 e
set_option maxRecDepth 4096 in
example : tests check_76fa98a93921_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十二条（节选）　举行集会、游行、示威，有下列情形之一的，公安机关应当予以制止：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）出现危害公共安全或者严重破坏交通秩序和社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_e270f298d61e_22 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，公安机关应当予以制止：", .reason, ["未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "出现危害公共安全或者严重破坏交通秩序和社会秩序情况的"]⟩
theorem rule_e270f298d61e_22 (e : Evidence) :
    confirmed check_e270f298d61e_22 e = true ↔ e.sameCase = true ∧ e.common check_e270f298d61e_22.head = .yes ∧
      (∃ s ∈ check_e270f298d61e_22.items, matched check_e270f298d61e_22 e s = true) ∧
      (requiresAll check_e270f298d61e_22.mode = true → ∀ s ∈ check_e270f298d61e_22.items, accounted check_e270f298d61e_22 e s = true) :=
  confirmed_iff check_e270f298d61e_22 e
set_option maxRecDepth 4096 in
example : tests check_e270f298d61e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二条（节选）　本省行政区域内的下列市政公用事业，实施特许经营的，适用本条例：（一）城市供水、供气、集中供热；（二）城市污水处理、垃圾处理；（三）城市道路、桥梁隧道、路灯、园林绿化、广场的养护；（四）城市生活垃圾清扫、清运和道路保洁；（五）县级以上人民政府确定的其他市政公用事业项目。
连续编号分项核对·列举事项的分项归属
-/
def check_68dfe638cb55_2 : Rule :=
  ⟨"本省行政区域内的下列市政公用事业，实施特许经营的，适用本条例：", .candidate, ["城市供水、供气、集中供热", "城市污水处理、垃圾处理", "城市道路、桥梁隧道、路灯、园林绿化、广场的养护", "城市生活垃圾清扫、清运和道路保洁", "县级以上人民政府确定的其他市政公用事业项目"]⟩
theorem rule_68dfe638cb55_2 (e : Evidence) :
    confirmed check_68dfe638cb55_2 e = true ↔ e.sameCase = true ∧ e.common check_68dfe638cb55_2.head = .yes ∧
      (∃ s ∈ check_68dfe638cb55_2.items, matched check_68dfe638cb55_2 e s = true) ∧
      (requiresAll check_68dfe638cb55_2.mode = true → ∀ s ∈ check_68dfe638cb55_2.items, accounted check_68dfe638cb55_2 e s = true) :=
  confirmed_iff check_68dfe638cb55_2 e
set_option maxRecDepth 4096 in
example : tests check_68dfe638cb55_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十九条（节选）　建设工程有下列情形之一的可以直接发包，报住房城乡建设主管部门或者其他有关主管部门备案：（一）全部使用非国有资金投资的房地产开发项目、中小型基础设施、中小型公用事业项目；（二）勘察、设计、施工、监理单位自行投资建设、自行使用且其资质等级符合工程要求；（三）在建工程增加的附属小型工程或者主体加层工程，承包人未发生变更且其资质等级符合工程要求；（四）涉及国家安全、国家秘密的项目。
连续编号分项核对·择一事由的触发
-/
def check_314e16b7b217_19 : Rule :=
  ⟨"建设工程有下列情形之一的可以直接发包，报住房城乡建设主管部门或者其他有关主管部门备案：", .reason, ["全部使用非国有资金投资的房地产开发项目、中小型基础设施、中小型公用事业项目", "勘察、设计、施工、监理单位自行投资建设、自行使用且其资质等级符合工程要求", "在建工程增加的附属小型工程或者主体加层工程，承包人未发生变更且其资质等级符合工程要求", "涉及国家安全、国家秘密的项目"]⟩
theorem rule_314e16b7b217_19 (e : Evidence) :
    confirmed check_314e16b7b217_19 e = true ↔ e.sameCase = true ∧ e.common check_314e16b7b217_19.head = .yes ∧
      (∃ s ∈ check_314e16b7b217_19.items, matched check_314e16b7b217_19 e s = true) ∧
      (requiresAll check_314e16b7b217_19.mode = true → ∀ s ∈ check_314e16b7b217_19.items, accounted check_314e16b7b217_19 e s = true) :=
  confirmed_iff check_314e16b7b217_19 e
set_option maxRecDepth 4096 in
example : tests check_314e16b7b217_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十六条（节选）　处理林地纠纷，应当有利于保护森林资源，并遵守下列规定：（一）争议各方只有一方持有有效证据的，争议的林地应当明确给持有有效证据的一方；证据中面积与四至不相符的，以四至为准；（二）对同一争议有数次协议或者决定的，以最后一次协议或者决定为准；（三）争议各方都持有有效证据或者都无有效证据的，在争议林地内，按照公平、合理、有利于生产管理和林地资源的综合开发利用的原则处理。
连续编号分项核对·逐项要求的履行记录
-/
def check_8c6fef6b2cdb_16 : Rule :=
  ⟨"处理林地纠纷，应当有利于保护森林资源，并遵守下列规定：", .duty, ["争议各方只有一方持有有效证据的，争议的林地应当明确给持有有效证据的一方；证据中面积与四至不相符的，以四至为准", "对同一争议有数次协议或者决定的，以最后一次协议或者决定为准", "争议各方都持有有效证据或者都无有效证据的，在争议林地内，按照公平、合理、有利于生产管理和林地资源的综合开发利用的原则处理"]⟩
theorem rule_8c6fef6b2cdb_16 (e : Evidence) :
    confirmed check_8c6fef6b2cdb_16 e = true ↔ e.sameCase = true ∧ e.common check_8c6fef6b2cdb_16.head = .yes ∧
      (∃ s ∈ check_8c6fef6b2cdb_16.items, matched check_8c6fef6b2cdb_16 e s = true) ∧
      (requiresAll check_8c6fef6b2cdb_16.mode = true → ∀ s ∈ check_8c6fef6b2cdb_16.items, accounted check_8c6fef6b2cdb_16 e s = true) :=
  confirmed_iff check_8c6fef6b2cdb_16 e
set_option maxRecDepth 4096 in
example : tests check_8c6fef6b2cdb_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第四十条（节选）　由于不可抗力原因，为生产需要必须使用低于国家或者地方规定标准林木种苗的，应当具备以下条件之一，并报省人民政府批准：（一）种苗严重短缺，所用种苗在一定区域内有较高使用价值，且技术指标至少有一项达到质量分级标准；（二）优良种源区内优良林分或者种苗生产基地生产的种苗；（三）有特殊使用价值的。
连续编号分项核对·择一事由的触发
-/
def check_bf9b91065aed_40 : Rule :=
  ⟨"由于不可抗力原因，为生产需要必须使用低于国家或者地方规定标准林木种苗的，应当具备以下条件之一，并报省人民政府批准：", .reason, ["种苗严重短缺，所用种苗在一定区域内有较高使用价值，且技术指标至少有一项达到质量分级标准", "优良种源区内优良林分或者种苗生产基地生产的种苗", "有特殊使用价值的"]⟩
theorem rule_bf9b91065aed_40 (e : Evidence) :
    confirmed check_bf9b91065aed_40 e = true ↔ e.sameCase = true ∧ e.common check_bf9b91065aed_40.head = .yes ∧
      (∃ s ∈ check_bf9b91065aed_40.items, matched check_bf9b91065aed_40 e s = true) ∧
      (requiresAll check_bf9b91065aed_40.mode = true → ∀ s ∈ check_bf9b91065aed_40.items, accounted check_bf9b91065aed_40 e s = true) :=
  confirmed_iff check_bf9b91065aed_40 e
set_option maxRecDepth 4096 in
example : tests check_bf9b91065aed_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第四十三条（节选）　档案主管部门依照法律、行政法规有关档案管理的规定，可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位等的档案工作监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_97a7792f7b11_43 : Rule :=
  ⟨"档案主管部门依照法律、行政法规有关档案管理的规定，可以对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位等的档案工作监督和指导情况"]⟩
theorem rule_97a7792f7b11_43 (e : Evidence) :
    confirmed check_97a7792f7b11_43 e = true ↔ e.sameCase = true ∧ e.common check_97a7792f7b11_43.head = .yes ∧
      (∃ s ∈ check_97a7792f7b11_43.items, matched check_97a7792f7b11_43 e s = true) ∧
      (requiresAll check_97a7792f7b11_43.mode = true → ∀ s ∈ check_97a7792f7b11_43.items, accounted check_97a7792f7b11_43 e s = true) :=
  confirmed_iff check_97a7792f7b11_43 e
set_option maxRecDepth 4096 in
example : tests check_97a7792f7b11_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十九条（节选）　禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响电磁环境的活动：（一）修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站；（二）存放金属堆积物；（三）种植高大植物或者安置高大物体；（四）从事掘土、采砂、采石等改变地形地貌的活动；（五）国务院民用航空主管部门、无线电主管部门规定的其他影响机场电磁环境的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_c16980c9bd82_49 : Rule :=
  ⟨"禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响电磁环境的活动：", .candidate, ["修建架空高压输电线、架空金属线、铁塔、铁路、公路、电力排灌站", "存放金属堆积物", "种植高大植物或者安置高大物体", "从事掘土、采砂、采石等改变地形地貌的活动", "国务院民用航空主管部门、无线电主管部门规定的其他影响机场电磁环境的行为"]⟩
theorem rule_c16980c9bd82_49 (e : Evidence) :
    confirmed check_c16980c9bd82_49 e = true ↔ e.sameCase = true ∧ e.common check_c16980c9bd82_49.head = .yes ∧
      (∃ s ∈ check_c16980c9bd82_49.items, matched check_c16980c9bd82_49 e s = true) ∧
      (requiresAll check_c16980c9bd82_49.mode = true → ∀ s ∈ check_c16980c9bd82_49.items, accounted check_c16980c9bd82_49 e s = true) :=
  confirmed_iff check_c16980c9bd82_49 e
set_option maxRecDepth 4096 in
example : tests check_c16980c9bd82_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十条（节选）　下列气象探测环境和设施依法受到保护：（一）国家基准气候站、基本气象站、一般气象站、自动气象站、太阳辐射观测站、酸雨监测站、生态气象监测站（含农业、林业气象站）；（二）高空气象探测站、气象雷达站、气象卫星地面接收站、卫星测控站、卫星测距站、环境气象监测站、遥感卫星辐射校正场、闪电探测站；（三）GPS气象探测站外场环境和气象专用频道、频率、线路、网络及相应的设施；（四）其他需要保护的气象探测环境和设施。
连续编号分项核对·列举事项的分项归属
-/
def check_f284913e1242_10 : Rule :=
  ⟨"下列气象探测环境和设施依法受到保护：", .candidate, ["国家基准气候站、基本气象站、一般气象站、自动气象站、太阳辐射观测站、酸雨监测站、生态气象监测站（含农业、林业气象站）", "高空气象探测站、气象雷达站、气象卫星地面接收站、卫星测控站、卫星测距站、环境气象监测站、遥感卫星辐射校正场、闪电探测站", "GPS气象探测站外场环境和气象专用频道、频率、线路、网络及相应的设施", "其他需要保护的气象探测环境和设施"]⟩
theorem rule_f284913e1242_10 (e : Evidence) :
    confirmed check_f284913e1242_10 e = true ↔ e.sameCase = true ∧ e.common check_f284913e1242_10.head = .yes ∧
      (∃ s ∈ check_f284913e1242_10.items, matched check_f284913e1242_10 e s = true) ∧
      (requiresAll check_f284913e1242_10.mode = true → ∀ s ∈ check_f284913e1242_10.items, accounted check_f284913e1242_10 e s = true) :=
  confirmed_iff check_f284913e1242_10 e
set_option maxRecDepth 4096 in
example : tests check_f284913e1242_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十一条（节选）　省人民政府自然资源主管部门负责组织实施下列基础测绘项目：（一）全省与国家测绘系统相统一的平面控制网、高程控制网和空间定位网的建设与维护；（二）全省自然资源与地理空间数据库服务平台和地理信息公共服务平台的建设、维护与更新；（三）全省卫星导航定位基准站、永久性测量标志等测绘地理信息基础设施的建设、管理及运行维护；（四）全省航天航空遥感影像统筹，实景三维建设与更新；（五）全省地理国情监测及其数据库的更新与维护；（六）全省省域（含水域水下）1∶1万至1∶5000国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新；（七）省级标准地图、地图集、地图册、专题地图等公益性地图的编制；（八）国家确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_67148e06e594_11 : Rule :=
  ⟨"省人民政府自然资源主管部门负责组织实施下列基础测绘项目：", .candidate, ["全省与国家测绘系统相统一的平面控制网、高程控制网和空间定位网的建设与维护", "全省自然资源与地理空间数据库服务平台和地理信息公共服务平台的建设、维护与更新", "全省卫星导航定位基准站、永久性测量标志等测绘地理信息基础设施的建设、管理及运行维护", "全省航天航空遥感影像统筹，实景三维建设与更新", "全省地理国情监测及其数据库的更新与维护", "全省省域（含水域水下）1∶1万至1∶5000国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新", "省级标准地图、地图集、地图册、专题地图等公益性地图的编制", "国家确定的其他基础测绘项目"]⟩
theorem rule_67148e06e594_11 (e : Evidence) :
    confirmed check_67148e06e594_11 e = true ↔ e.sameCase = true ∧ e.common check_67148e06e594_11.head = .yes ∧
      (∃ s ∈ check_67148e06e594_11.items, matched check_67148e06e594_11 e s = true) ∧
      (requiresAll check_67148e06e594_11.mode = true → ∀ s ∈ check_67148e06e594_11.items, accounted check_67148e06e594_11 e s = true) :=
  confirmed_iff check_67148e06e594_11 e
set_option maxRecDepth 4096 in
example : tests check_67148e06e594_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十二条（节选）　市州、县级人民政府自然资源主管部门负责组织实施下列基础测绘项目：（一）本行政区域内与国家测绘系统相统一的平面控制网、高程控制网和空间定位网的建设与维护；（二）本行政区域内自然资源与地理空间数据库服务平台和地理信息公共服务平台的建设、维护与更新；（三）本行政区域内地下空间和地下管线调查测绘及其数据库建立、维护与更新；（四）本行政区域内永久性测量标志等测绘地理信息基础设施的建设、管理及运行维护；（五）本行政区域内航天航空遥感影像统筹，实景三维建设与更新；（六）本行政区域内地理国情监测及其数据库的更新与维护；（七）本行政区域内（含水域水下）1∶2000至1∶500国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新；（八）本行政区域内标准地图、地图集、地图册、专题地图等公益性地图的编制；（九）法规、规章确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_67148e06e594_12 : Rule :=
  ⟨"市州、县级人民政府自然资源主管部门负责组织实施下列基础测绘项目：", .candidate, ["本行政区域内与国家测绘系统相统一的平面控制网、高程控制网和空间定位网的建设与维护", "本行政区域内自然资源与地理空间数据库服务平台和地理信息公共服务平台的建设、维护与更新", "本行政区域内地下空间和地下管线调查测绘及其数据库建立、维护与更新", "本行政区域内永久性测量标志等测绘地理信息基础设施的建设、管理及运行维护", "本行政区域内航天航空遥感影像统筹，实景三维建设与更新", "本行政区域内地理国情监测及其数据库的更新与维护", "本行政区域内（含水域水下）1∶2000至1∶500国家基本比例尺地图、影像图、数字化产品的测绘、制作与更新", "本行政区域内标准地图、地图集、地图册、专题地图等公益性地图的编制", "法规、规章确定的其他基础测绘项目"]⟩
theorem rule_67148e06e594_12 (e : Evidence) :
    confirmed check_67148e06e594_12 e = true ↔ e.sameCase = true ∧ e.common check_67148e06e594_12.head = .yes ∧
      (∃ s ∈ check_67148e06e594_12.items, matched check_67148e06e594_12 e s = true) ∧
      (requiresAll check_67148e06e594_12.mode = true → ∀ s ∈ check_67148e06e594_12.items, accounted check_67148e06e594_12 e s = true) :=
  confirmed_iff check_67148e06e594_12 e
set_option maxRecDepth 4096 in
example : tests check_67148e06e594_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第五十三条（节选）　消费者和经营者发生消费者权益争议的，可以通过下列途径解决：（一）与经营者协商和解；（二）请求消费者协会或者依法成立的其他调解组织调解；（三）向有关行政部门投诉；（四）根据与经营者达成的仲裁协议提请仲裁机构仲裁；向人民法院提起诉讼。
连续编号分项核对·列举事项的分项归属
-/
def check_e89378e5bdcf_53 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议的，可以通过下列途径解决：", .candidate, ["与经营者协商和解", "请求消费者协会或者依法成立的其他调解组织调解", "向有关行政部门投诉", "根据与经营者达成的仲裁协议提请仲裁机构仲裁；向人民法院提起诉讼"]⟩
theorem rule_e89378e5bdcf_53 (e : Evidence) :
    confirmed check_e89378e5bdcf_53 e = true ↔ e.sameCase = true ∧ e.common check_e89378e5bdcf_53.head = .yes ∧
      (∃ s ∈ check_e89378e5bdcf_53.items, matched check_e89378e5bdcf_53 e s = true) ∧
      (requiresAll check_e89378e5bdcf_53.mode = true → ∀ s ∈ check_e89378e5bdcf_53.items, accounted check_e89378e5bdcf_53 e s = true) :=
  confirmed_iff check_e89378e5bdcf_53 e
set_option maxRecDepth 4096 in
example : tests check_e89378e5bdcf_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十六条（节选）　县级以上人民政府公安机关履行下列消防工作职责：（一）协助消防救援现场秩序维护和火灾事故调查处理；（二）依法查处职责范围内涉及消防安全的违法犯罪行为；（三）法律、法规规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_662daf1c56b6_16 : Rule :=
  ⟨"县级以上人民政府公安机关履行下列消防工作职责：", .role, ["协助消防救援现场秩序维护和火灾事故调查处理", "依法查处职责范围内涉及消防安全的违法犯罪行为", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_662daf1c56b6_16 (e : Evidence) :
    confirmed check_662daf1c56b6_16 e = true ↔ e.sameCase = true ∧ e.common check_662daf1c56b6_16.head = .yes ∧
      (∃ s ∈ check_662daf1c56b6_16.items, matched check_662daf1c56b6_16 e s = true) ∧
      (requiresAll check_662daf1c56b6_16.mode = true → ∀ s ∈ check_662daf1c56b6_16.items, accounted check_662daf1c56b6_16 e s = true) :=
  confirmed_iff check_662daf1c56b6_16 e
set_option maxRecDepth 4096 in
example : tests check_662daf1c56b6_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第六条（节选）　编制可用于养殖业的水域等的规划，按照下列分工进行，经本级人民政府批准并公告后，报上一级人民政府渔业行政主管部门备案：（一）省内跨市、州可用于养殖业的水域等的规划，由省人民政府渔业行政主管部门会同同级有关部门和有关地方人民政府编制；（二）跨县（市、区、特区）可用于养殖业的水域等的规划，由有关县级人民政府共同协商编制，或者由其共同的上一级人民政府渔业行政主管部门会同同级有关部门和有关地方人民政府编制；（三）县（市、区、特区）内可用于养殖业的水域等的规划，由所在地县级人民政府渔业行政主管部门会同同级有关部门编制。
连续编号分项核对·列举事项的分项归属
-/
def check_b1f26de35566_6 : Rule :=
  ⟨"编制可用于养殖业的水域等的规划，按照下列分工进行，经本级人民政府批准并公告后，报上一级人民政府渔业行政主管部门备案：", .candidate, ["省内跨市、州可用于养殖业的水域等的规划，由省人民政府渔业行政主管部门会同同级有关部门和有关地方人民政府编制", "跨县（市、区、特区）可用于养殖业的水域等的规划，由有关县级人民政府共同协商编制，或者由其共同的上一级人民政府渔业行政主管部门会同同级有关部门和有关地方人民政府编制", "县（市、区、特区）内可用于养殖业的水域等的规划，由所在地县级人民政府渔业行政主管部门会同同级有关部门编制"]⟩
theorem rule_b1f26de35566_6 (e : Evidence) :
    confirmed check_b1f26de35566_6 e = true ↔ e.sameCase = true ∧ e.common check_b1f26de35566_6.head = .yes ∧
      (∃ s ∈ check_b1f26de35566_6.items, matched check_b1f26de35566_6 e s = true) ∧
      (requiresAll check_b1f26de35566_6.mode = true → ∀ s ∈ check_b1f26de35566_6.items, accounted check_b1f26de35566_6 e s = true) :=
  confirmed_iff check_b1f26de35566_6 e
set_option maxRecDepth 4096 in
example : tests check_b1f26de35566_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十六条（节选）　对不具备条件建立湿地自然保护区，但符合下列条件的，可以申请建立湿地公园：（一）符合湿地保护规划；（二）湿地生态系统具有典型性或者区域地位重要；（三）湿地主体生态功能具有典型示范性；（四）湿地生物多样性丰富或者生物物种独特；（五）具有一定的科学研究、科普教育和文化价值；（六）具有生态展示、生态旅游等功能。
连续编号分项核对·列举事项的分项归属
-/
def check_e9596a42e5c3_16 : Rule :=
  ⟨"对不具备条件建立湿地自然保护区，但符合下列条件的，可以申请建立湿地公园：", .candidate, ["符合湿地保护规划", "湿地生态系统具有典型性或者区域地位重要", "湿地主体生态功能具有典型示范性", "湿地生物多样性丰富或者生物物种独特", "具有一定的科学研究、科普教育和文化价值", "具有生态展示、生态旅游等功能"]⟩
theorem rule_e9596a42e5c3_16 (e : Evidence) :
    confirmed check_e9596a42e5c3_16 e = true ↔ e.sameCase = true ∧ e.common check_e9596a42e5c3_16.head = .yes ∧
      (∃ s ∈ check_e9596a42e5c3_16.items, matched check_e9596a42e5c3_16 e s = true) ∧
      (requiresAll check_e9596a42e5c3_16.mode = true → ∀ s ∈ check_e9596a42e5c3_16.items, accounted check_e9596a42e5c3_16 e s = true) :=
  confirmed_iff check_e9596a42e5c3_16 e
set_option maxRecDepth 4096 in
example : tests check_e9596a42e5c3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十一条（节选）　城市在下列场所除指定地点外禁止吸烟，并设置明显的禁烟标志：（一）影剧院、录像放映室、歌舞厅、图书馆、展览厅、体育馆等公共活动场所；（二）车站、机场、港口等的候车（机、船）室以及公共交通工具内；（三）学校、幼儿园的教室、活动室以及其他未成年人集中活动的场所；（四）医院病房、大中型商场、礼堂、大型会议室等场所；（五）其他应当禁止吸烟的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_75633743746a_11 : Rule :=
  ⟨"城市在下列场所除指定地点外禁止吸烟，并设置明显的禁烟标志：", .candidate, ["影剧院、录像放映室、歌舞厅、图书馆、展览厅、体育馆等公共活动场所", "车站、机场、港口等的候车（机、船）室以及公共交通工具内", "学校、幼儿园的教室、活动室以及其他未成年人集中活动的场所", "医院病房、大中型商场、礼堂、大型会议室等场所", "其他应当禁止吸烟的场所"]⟩
theorem rule_75633743746a_11 (e : Evidence) :
    confirmed check_75633743746a_11 e = true ↔ e.sameCase = true ∧ e.common check_75633743746a_11.head = .yes ∧
      (∃ s ∈ check_75633743746a_11.items, matched check_75633743746a_11 e s = true) ∧
      (requiresAll check_75633743746a_11.mode = true → ∀ s ∈ check_75633743746a_11.items, accounted check_75633743746a_11 e s = true) :=
  confirmed_iff check_75633743746a_11 e
set_option maxRecDepth 4096 in
example : tests check_75633743746a_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第八十三条（节选）　本条例规定的面积和人数，按照下列方式计算：（一）专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算；（二）业主人数，按照专有部分的数量计算，一个专有部分按照一人计算。
连续编号分项核对·列举事项的分项归属
-/
def check_6294190bf7d2_83 : Rule :=
  ⟨"本条例规定的面积和人数，按照下列方式计算：", .candidate, ["专有部分面积，按照不动产登记簿记载的面积计算；尚未进行物权登记的，暂按测绘机构的实测面积计算；尚未进行实测的，暂按房屋买卖合同记载的面积计算", "业主人数，按照专有部分的数量计算，一个专有部分按照一人计算"]⟩
theorem rule_6294190bf7d2_83 (e : Evidence) :
    confirmed check_6294190bf7d2_83 e = true ↔ e.sameCase = true ∧ e.common check_6294190bf7d2_83.head = .yes ∧
      (∃ s ∈ check_6294190bf7d2_83.items, matched check_6294190bf7d2_83 e s = true) ∧
      (requiresAll check_6294190bf7d2_83.mode = true → ∀ s ∈ check_6294190bf7d2_83.items, accounted check_6294190bf7d2_83 e s = true) :=
  confirmed_iff check_6294190bf7d2_83 e
set_option maxRecDepth 4096 in
example : tests check_6294190bf7d2_83 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十七条（节选）　县级以上人民政府应当建立生态文明建设信息共享平台，重点公开下列信息：（一）生态文明建设规划及其执行情况；（二）生态功能区的范围及规范要求；（三）生态文明建设指标体系及绩效考核结果；（四）财政资金保障的生态文明建设项目及实施情况；（五）生态文明建设资金、生态补偿资金使用和管理情况；（六）社会反映强烈的违法行为查处情况；（七）生态文明建设成果；（八）生态保护红线的范围和内容；（九）其他相关信息。
连续编号分项核对·逐项要求的履行记录
-/
def check_7dcdcdea39ef_57 : Rule :=
  ⟨"县级以上人民政府应当建立生态文明建设信息共享平台，重点公开下列信息：", .duty, ["生态文明建设规划及其执行情况", "生态功能区的范围及规范要求", "生态文明建设指标体系及绩效考核结果", "财政资金保障的生态文明建设项目及实施情况", "生态文明建设资金、生态补偿资金使用和管理情况", "社会反映强烈的违法行为查处情况", "生态文明建设成果", "生态保护红线的范围和内容", "其他相关信息"]⟩
theorem rule_7dcdcdea39ef_57 (e : Evidence) :
    confirmed check_7dcdcdea39ef_57 e = true ↔ e.sameCase = true ∧ e.common check_7dcdcdea39ef_57.head = .yes ∧
      (∃ s ∈ check_7dcdcdea39ef_57.items, matched check_7dcdcdea39ef_57 e s = true) ∧
      (requiresAll check_7dcdcdea39ef_57.mode = true → ∀ s ∈ check_7dcdcdea39ef_57.items, accounted check_7dcdcdea39ef_57 e s = true) :=
  confirmed_iff check_7dcdcdea39ef_57 e
set_option maxRecDepth 4096 in
example : tests check_7dcdcdea39ef_57 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第四十一条（节选）　电梯检验检测机构不得对存在以下情形的电梯实施监督检验或者定期检验，并立即书面向电梯所在地的县级人民政府市场监管部门报告：（一）未由电梯制造单位或者其委托的单位进行安装、改造、修理的；（二）未办理使用登记的。
连续编号分项核对·列举禁令的行为命中
-/
def check_66b9ba44518c_41 : Rule :=
  ⟨"电梯检验检测机构不得对存在以下情形的电梯实施监督检验或者定期检验，并立即书面向电梯所在地的县级人民政府市场监管部门报告：", .prohibited, ["未由电梯制造单位或者其委托的单位进行安装、改造、修理的", "未办理使用登记的"]⟩
theorem rule_66b9ba44518c_41 (e : Evidence) :
    confirmed check_66b9ba44518c_41 e = true ↔ e.sameCase = true ∧ e.common check_66b9ba44518c_41.head = .yes ∧
      (∃ s ∈ check_66b9ba44518c_41.items, matched check_66b9ba44518c_41 e s = true) ∧
      (requiresAll check_66b9ba44518c_41.mode = true → ∀ s ∈ check_66b9ba44518c_41.items, accounted check_66b9ba44518c_41 e s = true) :=
  confirmed_iff check_66b9ba44518c_41 e
set_option maxRecDepth 4096 in
example : tests check_66b9ba44518c_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十三条（节选）　发展改革部门、公共信用信息提供单位、市场信用信息提供单位应当履行下列社会信用信息安全管理职责：（一）建立社会信用信息安全管理和应急处理机制，确定责任人员；（二）建立社会信用信息查询制度规范，明确本单位工作人员的查询权限和程序；（三）建立社会信用信息管理保密审查制度；（四）确保数据保存设备符合国家有关计算机系统安全要求，保障数据和信息安全；（五）遵守国家和本省有关信息安全的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_12718b360098_23 : Rule :=
  ⟨"发展改革部门、公共信用信息提供单位、市场信用信息提供单位应当履行下列社会信用信息安全管理职责：", .role, ["建立社会信用信息安全管理和应急处理机制，确定责任人员", "建立社会信用信息查询制度规范，明确本单位工作人员的查询权限和程序", "建立社会信用信息管理保密审查制度", "确保数据保存设备符合国家有关计算机系统安全要求，保障数据和信息安全", "遵守国家和本省有关信息安全的其他规定"]⟩
theorem rule_12718b360098_23 (e : Evidence) :
    confirmed check_12718b360098_23 e = true ↔ e.sameCase = true ∧ e.common check_12718b360098_23.head = .yes ∧
      (∃ s ∈ check_12718b360098_23.items, matched check_12718b360098_23 e s = true) ∧
      (requiresAll check_12718b360098_23.mode = true → ∀ s ∈ check_12718b360098_23.items, accounted check_12718b360098_23 e s = true) :=
  confirmed_iff check_12718b360098_23 e
set_option maxRecDepth 4096 in
example : tests check_12718b360098_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十一条（节选）　社会科学普及采取下列形式：（一）举办社会科学讲座、论坛、研讨会、座谈会、培训、展览、知识竞赛、服务咨询等活动；（二）编写、制作、出版社会科学普及图书、音像制品、应用软件、电子出版物和网络出版物，制作和发布社会科学公益广告；（三）利用图书报刊、广播电视、电影、互联网、新媒体和传统口头传承，以及公共场所开展社会科学普及活动；（四）利用各类社会科学普及基地，举办多种群众性文化活动；（五）与社会科学普及活动相关的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_fe6b11dfd193_11 : Rule :=
  ⟨"社会科学普及采取下列形式：", .candidate, ["举办社会科学讲座、论坛、研讨会、座谈会、培训、展览、知识竞赛、服务咨询等活动", "编写、制作、出版社会科学普及图书、音像制品、应用软件、电子出版物和网络出版物，制作和发布社会科学公益广告", "利用图书报刊、广播电视、电影、互联网、新媒体和传统口头传承，以及公共场所开展社会科学普及活动", "利用各类社会科学普及基地，举办多种群众性文化活动", "与社会科学普及活动相关的其他形式"]⟩
theorem rule_fe6b11dfd193_11 (e : Evidence) :
    confirmed check_fe6b11dfd193_11 e = true ↔ e.sameCase = true ∧ e.common check_fe6b11dfd193_11.head = .yes ∧
      (∃ s ∈ check_fe6b11dfd193_11.items, matched check_fe6b11dfd193_11 e s = true) ∧
      (requiresAll check_fe6b11dfd193_11.mode = true → ∀ s ∈ check_fe6b11dfd193_11.items, accounted check_fe6b11dfd193_11 e s = true) :=
  confirmed_iff check_fe6b11dfd193_11 e
set_option maxRecDepth 4096 in
example : tests check_fe6b11dfd193_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十三条（节选）　科协应当引导科技工作者践行社会主义核心价值观，为科技工作者提供下列服务：（一）引导科技工作者弘扬科学家精神，激发创新创造激情，涵养求实求真学风，恪守科技职业道德，遵守学术和伦理规范，自觉反对、抵制和谴责学术不端行为；（二）开展科学技术工作者状况调查，综合运用现代信息技术等方式，客观反映科技工作者的意见建议；（三）搭建多形式、多层次的科技人才培养、引进、交流和使用平台，推动科技工作者之间的交流与合作；（四）加强拔尖创新人才和专门人才的选拔培养，举荐优秀科学技术人才，支持贵州科技领军人才到全国学会、国际民间科技组织任职；（五）组织科技工作者开展科技下基层活动，拓宽基层一线科技工作者联系渠道；（六）举办全国科技工作者日活动以及其他服务科技工作者活动。
连续编号分项核对·列举事项的分项归属
-/
def check_bd5939e331e1_13 : Rule :=
  ⟨"科协应当引导科技工作者践行社会主义核心价值观，为科技工作者提供下列服务：", .candidate, ["引导科技工作者弘扬科学家精神，激发创新创造激情，涵养求实求真学风，恪守科技职业道德，遵守学术和伦理规范，自觉反对、抵制和谴责学术不端行为", "开展科学技术工作者状况调查，综合运用现代信息技术等方式，客观反映科技工作者的意见建议", "搭建多形式、多层次的科技人才培养、引进、交流和使用平台，推动科技工作者之间的交流与合作", "加强拔尖创新人才和专门人才的选拔培养，举荐优秀科学技术人才，支持贵州科技领军人才到全国学会、国际民间科技组织任职", "组织科技工作者开展科技下基层活动，拓宽基层一线科技工作者联系渠道", "举办全国科技工作者日活动以及其他服务科技工作者活动"]⟩
theorem rule_bd5939e331e1_13 (e : Evidence) :
    confirmed check_bd5939e331e1_13 e = true ↔ e.sameCase = true ∧ e.common check_bd5939e331e1_13.head = .yes ∧
      (∃ s ∈ check_bd5939e331e1_13.items, matched check_bd5939e331e1_13 e s = true) ∧
      (requiresAll check_bd5939e331e1_13.mode = true → ∀ s ∈ check_bd5939e331e1_13.items, accounted check_bd5939e331e1_13 e s = true) :=
  confirmed_iff check_bd5939e331e1_13 e
set_option maxRecDepth 4096 in
example : tests check_bd5939e331e1_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十条（节选）　科普的主要内容：（一）宣传科学思想，普及科学知识，倡导科学方法，提倡科学决策；（二）介绍当代科学技术发展的新思想、新理论、新方法和新成果；（三）推广先进适用的新技术、新工艺、新材料、新能源、新产品；（四）普及信息技术知识；（五）推广农业适用技术知识；（六）普及生态建设与环境保护、资源合理开发与综合利用和抵御自然灾害等方面的科技知识；（七）普及有关医药卫生保健、优生优育、婚姻、殡葬、商品使用等日常生活中的科技知识；（八）其他科普知识。
连续编号分项核对·列举事项的分项归属
-/
def check_6256590e2fc5_10 : Rule :=
  ⟨"科普的主要内容：", .candidate, ["宣传科学思想，普及科学知识，倡导科学方法，提倡科学决策", "介绍当代科学技术发展的新思想、新理论、新方法和新成果", "推广先进适用的新技术、新工艺、新材料、新能源、新产品", "普及信息技术知识", "推广农业适用技术知识", "普及生态建设与环境保护、资源合理开发与综合利用和抵御自然灾害等方面的科技知识", "普及有关医药卫生保健、优生优育、婚姻、殡葬、商品使用等日常生活中的科技知识", "其他科普知识"]⟩
theorem rule_6256590e2fc5_10 (e : Evidence) :
    confirmed check_6256590e2fc5_10 e = true ↔ e.sameCase = true ∧ e.common check_6256590e2fc5_10.head = .yes ∧
      (∃ s ∈ check_6256590e2fc5_10.items, matched check_6256590e2fc5_10 e s = true) ∧
      (requiresAll check_6256590e2fc5_10.mode = true → ∀ s ∈ check_6256590e2fc5_10.items, accounted check_6256590e2fc5_10 e s = true) :=
  confirmed_iff check_6256590e2fc5_10 e
set_option maxRecDepth 4096 in
example : tests check_6256590e2fc5_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第二十五条（节选）　违反本条例，有下列行为之一者，由其所在单位或者上级主管部门依法给予行政处分：（一）挪用、克扣和截留科技资金的；（二）骗取享受国家有关科技资金优惠政策的；（三）违反国家科技资金管理和使用规定的。
连续编号分项核对·择一事由的触发
-/
def check_4f9d5559754f_25 : Rule :=
  ⟨"违反本条例，有下列行为之一者，由其所在单位或者上级主管部门依法给予行政处分：", .reason, ["挪用、克扣和截留科技资金的", "骗取享受国家有关科技资金优惠政策的", "违反国家科技资金管理和使用规定的"]⟩
theorem rule_4f9d5559754f_25 (e : Evidence) :
    confirmed check_4f9d5559754f_25 e = true ↔ e.sameCase = true ∧ e.common check_4f9d5559754f_25.head = .yes ∧
      (∃ s ∈ check_4f9d5559754f_25.items, matched check_4f9d5559754f_25 e s = true) ∧
      (requiresAll check_4f9d5559754f_25.mode = true → ∀ s ∈ check_4f9d5559754f_25.items, accounted check_4f9d5559754f_25 e s = true) :=
  confirmed_iff check_4f9d5559754f_25 e
set_option maxRecDepth 4096 in
example : tests check_4f9d5559754f_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十八条（节选）　县级以上人民政府卫生健康主管部门应当根据本行政区域居住人口、医疗资源、医疗需求、现有医疗机构的分布状况，按照医疗机构设置规划和医疗机构基本标准，分级分类设置下列精神卫生医疗机构：（一）省设置精神专科医院；（二）市、州至少设置一所精神专科医院或者依托综合医院设置精神专科和病房；（三）二级以上综合医院应当根据医疗需求设置精神心理门诊、病房；（四）市、州精神卫生医疗机构覆盖不到的县可以根据需要设置精神卫生医疗机构，或者按照国家规定至少在一所县级公立医院设置有病房的精神科或者精神心理门诊。
连续编号分项核对·列举事项的分项归属
-/
def check_5022c4c628c6_38 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门应当根据本行政区域居住人口、医疗资源、医疗需求、现有医疗机构的分布状况，按照医疗机构设置规划和医疗机构基本标准，分级分类设置下列精神卫生医疗机构：", .candidate, ["省设置精神专科医院", "市、州至少设置一所精神专科医院或者依托综合医院设置精神专科和病房", "二级以上综合医院应当根据医疗需求设置精神心理门诊、病房", "市、州精神卫生医疗机构覆盖不到的县可以根据需要设置精神卫生医疗机构，或者按照国家规定至少在一所县级公立医院设置有病房的精神科或者精神心理门诊"]⟩
theorem rule_5022c4c628c6_38 (e : Evidence) :
    confirmed check_5022c4c628c6_38 e = true ↔ e.sameCase = true ∧ e.common check_5022c4c628c6_38.head = .yes ∧
      (∃ s ∈ check_5022c4c628c6_38.items, matched check_5022c4c628c6_38 e s = true) ∧
      (requiresAll check_5022c4c628c6_38.mode = true → ∀ s ∈ check_5022c4c628c6_38.items, accounted check_5022c4c628c6_38 e s = true) :=
  confirmed_iff check_5022c4c628c6_38 e
set_option maxRecDepth 4096 in
example : tests check_5022c4c628c6_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第六条（节选）　从事下列活动必须使用国家法定计量单位：（一）制发公文、文件、公报、统计报表，发表学术论文和报告；（二）编制、播放广播电视节目，出版发行图书、报刊、音像制品，制作发布广告、电子信息；（三）生产、销售产品，标注标识，编制产品使用说明书；（四）印制票据、票证、账册、证书；（五）制定标准、检定规程、技术规范及其他技术文件；（六）出具产品质量检验、计量检定、计量测试、计量校准数据；（七）国家规定应当使用法定计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_ecb8dece76b6_6 : Rule :=
  ⟨"从事下列活动必须使用国家法定计量单位：", .candidate, ["制发公文、文件、公报、统计报表，发表学术论文和报告", "编制、播放广播电视节目，出版发行图书、报刊、音像制品，制作发布广告、电子信息", "生产、销售产品，标注标识，编制产品使用说明书", "印制票据、票证、账册、证书", "制定标准、检定规程、技术规范及其他技术文件", "出具产品质量检验、计量检定、计量测试、计量校准数据", "国家规定应当使用法定计量单位的其他活动"]⟩
theorem rule_ecb8dece76b6_6 (e : Evidence) :
    confirmed check_ecb8dece76b6_6 e = true ↔ e.sameCase = true ∧ e.common check_ecb8dece76b6_6.head = .yes ∧
      (∃ s ∈ check_ecb8dece76b6_6.items, matched check_ecb8dece76b6_6 e s = true) ∧
      (requiresAll check_ecb8dece76b6_6.mode = true → ∀ s ∈ check_ecb8dece76b6_6.items, accounted check_ecb8dece76b6_6 e s = true) :=
  confirmed_iff check_ecb8dece76b6_6 e
set_option maxRecDepth 4096 in
example : tests check_ecb8dece76b6_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第二十四条（节选）　在建水库（水电站）工程符合下列情形的，工程建设单位应当编制汛期安全度汛方案：（一）位于城市或者县城上游的中型水库或者跨市、州中型水库；（二）导流工程、围堰已按照设计要求完成；（三）已按照规范进行截流验收；（四）大坝主体工程已开工建设。
连续编号分项核对·列举事项的分项归属
-/
def check_a817a50ad380_24 : Rule :=
  ⟨"在建水库（水电站）工程符合下列情形的，工程建设单位应当编制汛期安全度汛方案：", .candidate, ["位于城市或者县城上游的中型水库或者跨市、州中型水库", "导流工程、围堰已按照设计要求完成", "已按照规范进行截流验收", "大坝主体工程已开工建设"]⟩
theorem rule_a817a50ad380_24 (e : Evidence) :
    confirmed check_a817a50ad380_24 e = true ↔ e.sameCase = true ∧ e.common check_a817a50ad380_24.head = .yes ∧
      (∃ s ∈ check_a817a50ad380_24.items, matched check_a817a50ad380_24 e s = true) ∧
      (requiresAll check_a817a50ad380_24.mode = true → ∀ s ∈ check_a817a50ad380_24.items, accounted check_a817a50ad380_24 e s = true) :=
  confirmed_iff check_a817a50ad380_24 e
set_option maxRecDepth 4096 in
example : tests check_a817a50ad380_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c1b766f2b
原文节选
第二十五条（节选）　非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：（一）开展传艺、技艺展示、讲学以及艺术创作、学术研究等活动；（二）享受人民政府规定的传承补贴；（三）按照师承形式或者其他方式选择、培养传承人；（四）依法提供有关原始资料、实物、场所等；（五）参加有关活动取得相应的报酬；（六）其他与非物质文化遗产保护相关的权利。
连续编号分项核对·列举事项的分项归属
-/
def check_7fb59c48724e_25 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：", .candidate, ["开展传艺、技艺展示、讲学以及艺术创作、学术研究等活动", "享受人民政府规定的传承补贴", "按照师承形式或者其他方式选择、培养传承人", "依法提供有关原始资料、实物、场所等", "参加有关活动取得相应的报酬", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_7fb59c48724e_25 (e : Evidence) :
    confirmed check_7fb59c48724e_25 e = true ↔ e.sameCase = true ∧ e.common check_7fb59c48724e_25.head = .yes ∧
      (∃ s ∈ check_7fb59c48724e_25.items, matched check_7fb59c48724e_25 e s = true) ∧
      (requiresAll check_7fb59c48724e_25.mode = true → ∀ s ∈ check_7fb59c48724e_25.items, accounted check_7fb59c48724e_25 e s = true) :=
  confirmed_iff check_7fb59c48724e_25 e
set_option maxRecDepth 4096 in
example : tests check_7fb59c48724e_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当组织、指导村（居）民委员会做好下列预防未成年人犯罪工作：（一）积极开展有针对性的预防未成年人犯罪宣传活动；（二）组织网格员、社会组织等参与预防未成年人犯罪工作；（三）建立健全本辖区未成年人的就学、就业、监护等信息台账，对出现失学、失业等情况的，及时上报并给予帮助；（四）协助公安机关维护学校周围治安、开展校园周边综合治理，协助司法机关以及有关部门对接受社区矫正或者刑满释放的未成年人做好安置帮教工作；（五）发现未成年人有不良行为的，及时予以制止，并督促监护人依法履行监护职责；（六）发现教唆、胁迫、引诱未成年人实施严重不良行为的，立即向公安机关报告；（七）协助公安机关对有严重不良行为的未成年人进行矫治教育。
连续编号分项核对·列举事项的分项归属
-/
def check_6cdc7d1cd61b_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当组织、指导村（居）民委员会做好下列预防未成年人犯罪工作：", .candidate, ["积极开展有针对性的预防未成年人犯罪宣传活动", "组织网格员、社会组织等参与预防未成年人犯罪工作", "建立健全本辖区未成年人的就学、就业、监护等信息台账，对出现失学、失业等情况的，及时上报并给予帮助", "协助公安机关维护学校周围治安、开展校园周边综合治理，协助司法机关以及有关部门对接受社区矫正或者刑满释放的未成年人做好安置帮教工作", "发现未成年人有不良行为的，及时予以制止，并督促监护人依法履行监护职责", "发现教唆、胁迫、引诱未成年人实施严重不良行为的，立即向公安机关报告", "协助公安机关对有严重不良行为的未成年人进行矫治教育"]⟩
theorem rule_6cdc7d1cd61b_7 (e : Evidence) :
    confirmed check_6cdc7d1cd61b_7 e = true ↔ e.sameCase = true ∧ e.common check_6cdc7d1cd61b_7.head = .yes ∧
      (∃ s ∈ check_6cdc7d1cd61b_7.items, matched check_6cdc7d1cd61b_7 e s = true) ∧
      (requiresAll check_6cdc7d1cd61b_7.mode = true → ∀ s ∈ check_6cdc7d1cd61b_7.items, accounted check_6cdc7d1cd61b_7 e s = true) :=
  confirmed_iff check_6cdc7d1cd61b_7 e
set_option maxRecDepth 4096 in
example : tests check_6cdc7d1cd61b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第二十二条（节选）　市场监管部门依法履行监督检查职责，可以釆取下列措施：（一）向有关单位和个人了解情况；（二）进入生产经营场所实施现场检查；（三）对生产经营的食盐进行抽样检验；（四）查阅或者复制有关合同、票据、账薄、购销记录及其他有关资料；（五）查封、扣押与涉嫌盐业违法行为有关的食盐及原材料，以及用于违法生产或者销售食盐的工具、设备；（六）查封涉嫌违法生产或者销售食盐的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_573fc46674df_22 : Rule :=
  ⟨"市场监管部门依法履行监督检查职责，可以釆取下列措施：", .candidate, ["向有关单位和个人了解情况", "进入生产经营场所实施现场检查", "对生产经营的食盐进行抽样检验", "查阅或者复制有关合同、票据、账薄、购销记录及其他有关资料", "查封、扣押与涉嫌盐业违法行为有关的食盐及原材料，以及用于违法生产或者销售食盐的工具、设备", "查封涉嫌违法生产或者销售食盐的场所"]⟩
theorem rule_573fc46674df_22 (e : Evidence) :
    confirmed check_573fc46674df_22 e = true ↔ e.sameCase = true ∧ e.common check_573fc46674df_22.head = .yes ∧
      (∃ s ∈ check_573fc46674df_22.items, matched check_573fc46674df_22 e s = true) ∧
      (requiresAll check_573fc46674df_22.mode = true → ∀ s ∈ check_573fc46674df_22.items, accounted check_573fc46674df_22 e s = true) :=
  confirmed_iff check_573fc46674df_22 e
set_option maxRecDepth 4096 in
example : tests check_573fc46674df_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
