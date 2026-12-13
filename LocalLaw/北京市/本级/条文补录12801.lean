import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十七条（节选）　三山五园地区保护涵盖以北京西北郊清代皇家园林为代表的各历史时期文化遗产，重点保护下列内容：（一）古典园林；（二）山水相依的景观格局；（三）历史河湖水系和水文化遗产；（四）古村落、古道和传统地名；（五）优秀近现代教育传播地；（六）革命史迹；（七）稻田景观；（八）其他相关遗存。
列举事项的分项归属
-/
def check_dfbd274d6aa0_17 : Rule :=
  ⟨"三山五园地区保护涵盖以北京西北郊清代皇家园林为代表的各历史时期文化遗产，重点保护下列内容：", .candidate, ["古典园林", "山水相依的景观格局", "历史河湖水系和水文化遗产", "古村落、古道和传统地名", "优秀近现代教育传播地", "革命史迹", "稻田景观", "其他相关遗存"]⟩
theorem rule_dfbd274d6aa0_17 (e : Evidence) :
    confirmed check_dfbd274d6aa0_17 e = true ↔ e.sameCase = true ∧ e.common check_dfbd274d6aa0_17.head = .yes ∧
      (∃ s ∈ check_dfbd274d6aa0_17.items, matched check_dfbd274d6aa0_17 e s = true) ∧
      (requiresAll check_dfbd274d6aa0_17.mode = true → ∀ s ∈ check_dfbd274d6aa0_17.items, accounted check_dfbd274d6aa0_17 e s = true) :=
  confirmed_iff check_dfbd274d6aa0_17 e
set_option maxRecDepth 4096 in
example : tests check_dfbd274d6aa0_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第十八条（节选）　三条文化带重点保护下列内容：（一）元、明、清时期的大运河；（二）各历史时期的长城；（三）西山永定河沿线的历史文化资源密集区；（四）大运河、长城、西山永定河沿线的古村落、古道、山水格局以及其他保护对象。
列举事项的分项归属
-/
def check_dfbd274d6aa0_18 : Rule :=
  ⟨"三条文化带重点保护下列内容：", .candidate, ["元、明、清时期的大运河", "各历史时期的长城", "西山永定河沿线的历史文化资源密集区", "大运河、长城、西山永定河沿线的古村落、古道、山水格局以及其他保护对象"]⟩
theorem rule_dfbd274d6aa0_18 (e : Evidence) :
    confirmed check_dfbd274d6aa0_18 e = true ↔ e.sameCase = true ∧ e.common check_dfbd274d6aa0_18.head = .yes ∧
      (∃ s ∈ check_dfbd274d6aa0_18.items, matched check_dfbd274d6aa0_18 e s = true) ∧
      (requiresAll check_dfbd274d6aa0_18.mode = true → ∀ s ∈ check_dfbd274d6aa0_18.items, accounted check_dfbd274d6aa0_18 e s = true) :=
  confirmed_iff check_dfbd274d6aa0_18 e
set_option maxRecDepth 4096 in
example : tests check_dfbd274d6aa0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十四条（节选）　常务委员会加强对预算执行情况的监督，重点关注下列内容：（一）执行市人民代表大会批准的预算决议的情况；（二）预算的公开情况；（三）为实现预算安排采取的各项措施落实情况；（四）预算支出进度情况；（五）财政支出政策实施情况；（六）重点支出的预算执行进度和绩效目标实现情况；（七）重大投资项目预算执行进度和绩效目标实现情况；（八）重点领域财政资金分配和使用情况；（九）政府债务管理情况；（十）依法征收各项税费和其他财政收入情况；（十一）国库按照规定办理预算收入的收纳、划分、留解、退库等情况；（十二）中央转移支付资金的安排和使用情况、对各区转移支付情况；（十三）不同预算科目、预算级次或者项目间的预算资金的调剂情况；（十四）预备费、预算周转金、预算稳定调节基金和结余资金的使用情况；（十五）预算执行中的其他重要事项。
列举事项的分项归属
-/
def check_c1a93b6a9d2c_34 : Rule :=
  ⟨"常务委员会加强对预算执行情况的监督，重点关注下列内容：", .candidate, ["执行市人民代表大会批准的预算决议的情况", "预算的公开情况", "为实现预算安排采取的各项措施落实情况", "预算支出进度情况", "财政支出政策实施情况", "重点支出的预算执行进度和绩效目标实现情况", "重大投资项目预算执行进度和绩效目标实现情况", "重点领域财政资金分配和使用情况", "政府债务管理情况", "依法征收各项税费和其他财政收入情况", "国库按照规定办理预算收入的收纳、划分、留解、退库等情况", "中央转移支付资金的安排和使用情况、对各区转移支付情况", "不同预算科目、预算级次或者项目间的预算资金的调剂情况", "预备费、预算周转金、预算稳定调节基金和结余资金的使用情况", "预算执行中的其他重要事项"]⟩
theorem rule_c1a93b6a9d2c_34 (e : Evidence) :
    confirmed check_c1a93b6a9d2c_34 e = true ↔ e.sameCase = true ∧ e.common check_c1a93b6a9d2c_34.head = .yes ∧
      (∃ s ∈ check_c1a93b6a9d2c_34.items, matched check_c1a93b6a9d2c_34 e s = true) ∧
      (requiresAll check_c1a93b6a9d2c_34.mode = true → ∀ s ∈ check_c1a93b6a9d2c_34.items, accounted check_c1a93b6a9d2c_34 e s = true) :=
  confirmed_iff check_c1a93b6a9d2c_34 e
set_option maxRecDepth 4096 in
example : tests check_c1a93b6a9d2c_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第五十八条（节选）　常务委员会加强对国有资产管理情况的监督，重点关注下列内容：（一）贯彻落实党中央有关国有资产管理和国有企业改革发展相关重大方针政策、决策部署和市委工作要求情况；（二）有关法律法规实施情况；（三）常务委员会有关审议意见和决议落实情况；（四）改革完善各类国有资产管理体制情况；（五）企业国有资产（不含金融企业）推动高质量发展、提升首都功能服务保障能力、优化布局和结构调整、完善中国特色现代企业制度、支持高水平科技自立自强和自主创新能力建设、发挥国有经济战略支撑作用等情况；（六）金融企业国有资产支持“四个中心”功能建设、“两区”建设，优化国有金融资本布局，服务实体经济，支持绿色发展和战略性新兴产业、未来产业发展，支持民营企业、小微企业发展，推动金融改革创新，防范化解金融风险等情况；（七）行政事业性国有资产提高资产综合配置和使用效率、保障行政事业单位节约高效履职、存量资产盘活利用、增强基本公共服务的可及性和公平性等情况；（八）国有自然资源资产支持构建优势互补、高质量发展的区域经济格局和国土空间体系，推进国有自然资源资产清查和自然资源统一确权登记，落实资源保护利用、绿色低碳发展要求，推动生态文明建设等情况；（九）国有资本保值增值、国有资产处置和收益管理、防止国有资产流失、国有资产服务经济社会发展等情况；（十）有关审计查出问题整改情况；（十一）依法推进国有资产管理公开透明情况；（十二）其他与国有资产管理有关的重要情况。
列举事项的分项归属
-/
def check_c1a93b6a9d2c_58 : Rule :=
  ⟨"常务委员会加强对国有资产管理情况的监督，重点关注下列内容：", .candidate, ["贯彻落实党中央有关国有资产管理和国有企业改革发展相关重大方针政策、决策部署和市委工作要求情况", "有关法律法规实施情况", "常务委员会有关审议意见和决议落实情况", "改革完善各类国有资产管理体制情况", "企业国有资产（不含金融企业）推动高质量发展、提升首都功能服务保障能力、优化布局和结构调整、完善中国特色现代企业制度、支持高水平科技自立自强和自主创新能力建设、发挥国有经济战略支撑作用等情况", "金融企业国有资产支持“四个中心”功能建设、“两区”建设，优化国有金融资本布局，服务实体经济，支持绿色发展和战略性新兴产业、未来产业发展，支持民营企业、小微企业发展，推动金融改革创新，防范化解金融风险等情况", "行政事业性国有资产提高资产综合配置和使用效率、保障行政事业单位节约高效履职、存量资产盘活利用、增强基本公共服务的可及性和公平性等情况", "国有自然资源资产支持构建优势互补、高质量发展的区域经济格局和国土空间体系，推进国有自然资源资产清查和自然资源统一确权登记，落实资源保护利用、绿色低碳发展要求，推动生态文明建设等情况", "国有资本保值增值、国有资产处置和收益管理、防止国有资产流失、国有资产服务经济社会发展等情况", "有关审计查出问题整改情况", "依法推进国有资产管理公开透明情况", "其他与国有资产管理有关的重要情况"]⟩
theorem rule_c1a93b6a9d2c_58 (e : Evidence) :
    confirmed check_c1a93b6a9d2c_58 e = true ↔ e.sameCase = true ∧ e.common check_c1a93b6a9d2c_58.head = .yes ∧
      (∃ s ∈ check_c1a93b6a9d2c_58.items, matched check_c1a93b6a9d2c_58 e s = true) ∧
      (requiresAll check_c1a93b6a9d2c_58.mode = true → ∀ s ∈ check_c1a93b6a9d2c_58.items, accounted check_c1a93b6a9d2c_58 e s = true) :=
  confirmed_iff check_c1a93b6a9d2c_58 e
set_option maxRecDepth 4096 in
example : tests check_c1a93b6a9d2c_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十四条（节选）　常务委员会依法开展以下财政经济工作监督活动：（一）审查和批准本级决算；（二）监督国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况；（三）监督预算执行情况；（四）审查和批准国民经济和社会发展五年规划纲要、计划的调整方案；（五）审查和批准预算调整方案；（六）监督国有资产管理情况；（七）监督政府债务管理情况；（八）监督预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（九）监督财政经济领域其他重要事项。
列举事项的分项归属
-/
def check_40a96db71e92_24 : Rule :=
  ⟨"常务委员会依法开展以下财政经济工作监督活动：", .candidate, ["审查和批准本级决算", "监督国民经济和社会发展五年规划纲要实施情况，国民经济和社会发展计划执行情况", "监督预算执行情况", "审查和批准国民经济和社会发展五年规划纲要、计划的调整方案", "审查和批准预算调整方案", "监督国有资产管理情况", "监督政府债务管理情况", "监督预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "监督财政经济领域其他重要事项"]⟩
theorem rule_40a96db71e92_24 (e : Evidence) :
    confirmed check_40a96db71e92_24 e = true ↔ e.sameCase = true ∧ e.common check_40a96db71e92_24.head = .yes ∧
      (∃ s ∈ check_40a96db71e92_24.items, matched check_40a96db71e92_24 e s = true) ∧
      (requiresAll check_40a96db71e92_24.mode = true → ∀ s ∈ check_40a96db71e92_24.items, accounted check_40a96db71e92_24 e s = true) :=
  confirmed_iff check_40a96db71e92_24 e
set_option maxRecDepth 4096 in
example : tests check_40a96db71e92_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第十八条（节选）　下列地区禁止开凿机井：（一）地下水严重超采区；（二）集中供水管网覆盖范围地区。
列举禁令的行为命中
-/
def check_2799126a165f_18 : Rule :=
  ⟨"下列地区禁止开凿机井：", .prohibited, ["地下水严重超采区", "集中供水管网覆盖范围地区"]⟩
theorem rule_2799126a165f_18 (e : Evidence) :
    confirmed check_2799126a165f_18 e = true ↔ e.sameCase = true ∧ e.common check_2799126a165f_18.head = .yes ∧
      (∃ s ∈ check_2799126a165f_18.items, matched check_2799126a165f_18 e s = true) ∧
      (requiresAll check_2799126a165f_18.mode = true → ∀ s ∈ check_2799126a165f_18.items, accounted check_2799126a165f_18 e s = true) :=
  confirmed_iff check_2799126a165f_18 e
set_option maxRecDepth 4096 in
example : tests check_2799126a165f_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十七条（节选）　在公共卫生方面，重点治理下列不文明行为：（一）随地吐痰、便溺；（二）乱丢烟头、纸屑、塑料袋等废弃物；（三）在禁止吸烟场所或者排队等候队伍中吸烟；（四）在公共建筑物、公共设施设备上乱写乱画、乱贴小广告；（五）随意倾倒生活垃圾，不按规定进行垃圾分类。
列举事项的分项归属
-/
def check_f169fc7964b5_27 : Rule :=
  ⟨"在公共卫生方面，重点治理下列不文明行为：", .candidate, ["随地吐痰、便溺", "乱丢烟头、纸屑、塑料袋等废弃物", "在禁止吸烟场所或者排队等候队伍中吸烟", "在公共建筑物、公共设施设备上乱写乱画、乱贴小广告", "随意倾倒生活垃圾，不按规定进行垃圾分类"]⟩
theorem rule_f169fc7964b5_27 (e : Evidence) :
    confirmed check_f169fc7964b5_27 e = true ↔ e.sameCase = true ∧ e.common check_f169fc7964b5_27.head = .yes ∧
      (∃ s ∈ check_f169fc7964b5_27.items, matched check_f169fc7964b5_27 e s = true) ∧
      (requiresAll check_f169fc7964b5_27.mode = true → ∀ s ∈ check_f169fc7964b5_27.items, accounted check_f169fc7964b5_27 e s = true) :=
  confirmed_iff check_f169fc7964b5_27 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十二条（节选）　在网络电信方面，重点治理下列不文明行为：（一）编造、发布和传播虚假、低级庸俗、封建迷信等不良信息；（二）擅自泄露他人信息和隐私；（三）拨打骚扰电话，发送骚扰短信；（四）以发帖、跟帖、转发、评论等方式侮辱、诽谤他人。
列举事项的分项归属
-/
def check_f169fc7964b5_32 : Rule :=
  ⟨"在网络电信方面，重点治理下列不文明行为：", .candidate, ["编造、发布和传播虚假、低级庸俗、封建迷信等不良信息", "擅自泄露他人信息和隐私", "拨打骚扰电话，发送骚扰短信", "以发帖、跟帖、转发、评论等方式侮辱、诽谤他人"]⟩
theorem rule_f169fc7964b5_32 (e : Evidence) :
    confirmed check_f169fc7964b5_32 e = true ↔ e.sameCase = true ∧ e.common check_f169fc7964b5_32.head = .yes ∧
      (∃ s ∈ check_f169fc7964b5_32.items, matched check_f169fc7964b5_32 e s = true) ∧
      (requiresAll check_f169fc7964b5_32.mode = true → ∀ s ∈ check_f169fc7964b5_32.items, accounted check_f169fc7964b5_32 e s = true) :=
  confirmed_iff check_f169fc7964b5_32 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三条（节选）　本市对权利人依法就下列客体享有的知识产权予以保护：（一）作品；（二）发明、实用新型、外观设计；（三）商标；（四）地理标志；（五）商业秘密；（六）集成电路布图设计；（七）植物新品种；（八）法律规定的其他客体。
列举事项的分项归属
-/
def check_37cf4ece56e5_3 : Rule :=
  ⟨"本市对权利人依法就下列客体享有的知识产权予以保护：", .candidate, ["作品", "发明、实用新型、外观设计", "商标", "地理标志", "商业秘密", "集成电路布图设计", "植物新品种", "法律规定的其他客体"]⟩
theorem rule_37cf4ece56e5_3 (e : Evidence) :
    confirmed check_37cf4ece56e5_3 e = true ↔ e.sameCase = true ∧ e.common check_37cf4ece56e5_3.head = .yes ∧
      (∃ s ∈ check_37cf4ece56e5_3.items, matched check_37cf4ece56e5_3 e s = true) ∧
      (requiresAll check_37cf4ece56e5_3.mode = true → ∀ s ∈ check_37cf4ece56e5_3.items, accounted check_37cf4ece56e5_3 e s = true) :=
  confirmed_iff check_37cf4ece56e5_3 e
set_option maxRecDepth 4096 in
example : tests check_37cf4ece56e5_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
