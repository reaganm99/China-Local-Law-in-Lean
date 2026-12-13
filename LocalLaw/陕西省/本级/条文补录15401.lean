import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第二十六条（节选）　县级以上中医药主管部门应当加强对中医药服务的监督检查，并将下列事项作为监督检查的重点：（一）中医医疗机构、中医医师是否超出规定的范围开展医疗活动；（二）开展中医药服务是否符合国务院中医药主管部门制定的中医药服务基本要求；（三）中医医疗广告发布行为是否符合相关法律法规的规定。
连续编号分项核对·列举事项的分项归属
-/
def check_c552c996af78_26 : Rule :=
  ⟨"县级以上中医药主管部门应当加强对中医药服务的监督检查，并将下列事项作为监督检查的重点：", .candidate, ["中医医疗机构、中医医师是否超出规定的范围开展医疗活动", "开展中医药服务是否符合国务院中医药主管部门制定的中医药服务基本要求", "中医医疗广告发布行为是否符合相关法律法规的规定"]⟩
theorem rule_c552c996af78_26 (e : Evidence) :
    confirmed check_c552c996af78_26 e = true ↔ e.sameCase = true ∧ e.common check_c552c996af78_26.head = .yes ∧
      (∃ s ∈ check_c552c996af78_26.items, matched check_c552c996af78_26 e s = true) ∧
      (requiresAll check_c552c996af78_26.mode = true → ∀ s ∈ check_c552c996af78_26.items, accounted check_c552c996af78_26 e s = true) :=
  confirmed_iff check_c552c996af78_26 e
set_option maxRecDepth 4096 in
example : tests check_c552c996af78_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第五条（节选）　国家行政机关中的下列人员由常务委员会决定任免:（一）省人民政府组成人员中的秘书长、厅长、委员会主任，由省长提请常务委员会决定任免，并由省人民政府报国务院备案；（二）在省人民代表大会闭会期间，根据省长提名，由常务委员会决定副省长的个别任免；在省长因故不能担任职务的时候，根据主任会议提名，由常务委员会从副省长中决定代理省长。
连续编号分项核对·列举事项的分项归属
-/
def check_c57462ae784f_5 : Rule :=
  ⟨"国家行政机关中的下列人员由常务委员会决定任免:", .candidate, ["省人民政府组成人员中的秘书长、厅长、委员会主任，由省长提请常务委员会决定任免，并由省人民政府报国务院备案", "在省人民代表大会闭会期间，根据省长提名，由常务委员会决定副省长的个别任免；在省长因故不能担任职务的时候，根据主任会议提名，由常务委员会从副省长中决定代理省长"]⟩
theorem rule_c57462ae784f_5 (e : Evidence) :
    confirmed check_c57462ae784f_5 e = true ↔ e.sameCase = true ∧ e.common check_c57462ae784f_5.head = .yes ∧
      (∃ s ∈ check_c57462ae784f_5.items, matched check_c57462ae784f_5 e s = true) ∧
      (requiresAll check_c57462ae784f_5.mode = true → ∀ s ∈ check_c57462ae784f_5.items, accounted check_c57462ae784f_5 e s = true) :=
  confirmed_iff check_c57462ae784f_5 e
set_option maxRecDepth 4096 in
example : tests check_c57462ae784f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第六条（节选）　国家监察机关中的下列人员由常务委员会任免：（一）省监察委员会副主任、委员，由省监察委员会主任提名，常务委员会会议通过；（二）在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，根据主任会议的提名，从省监察委员会副主任中决定代理主任。
连续编号分项核对·列举事项的分项归属
-/
def check_c57462ae784f_6 : Rule :=
  ⟨"国家监察机关中的下列人员由常务委员会任免：", .candidate, ["省监察委员会副主任、委员，由省监察委员会主任提名，常务委员会会议通过", "在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务的时候，根据主任会议的提名，从省监察委员会副主任中决定代理主任"]⟩
theorem rule_c57462ae784f_6 (e : Evidence) :
    confirmed check_c57462ae784f_6 e = true ↔ e.sameCase = true ∧ e.common check_c57462ae784f_6.head = .yes ∧
      (∃ s ∈ check_c57462ae784f_6.items, matched check_c57462ae784f_6 e s = true) ∧
      (requiresAll check_c57462ae784f_6.mode = true → ∀ s ∈ check_c57462ae784f_6.items, accounted check_c57462ae784f_6 e s = true) :=
  confirmed_iff check_c57462ae784f_6 e
set_option maxRecDepth 4096 in
example : tests check_c57462ae784f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第七条（节选）　国家审判机关中的下列人员由常务委员会任免：（一）省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，铁路运输中级法院、铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，由省高级人民法院院长提名，常务委员会会议通过；（二）在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，根据主任会议提名，从副院长中决定代理院长。
连续编号分项核对·列举事项的分项归属
-/
def check_c57462ae784f_7 : Rule :=
  ⟨"国家审判机关中的下列人员由常务委员会任免：", .candidate, ["省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，铁路运输中级法院、铁路运输基层法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，由省高级人民法院院长提名，常务委员会会议通过", "在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务的时候，根据主任会议提名，从副院长中决定代理院长"]⟩
theorem rule_c57462ae784f_7 (e : Evidence) :
    confirmed check_c57462ae784f_7 e = true ↔ e.sameCase = true ∧ e.common check_c57462ae784f_7.head = .yes ∧
      (∃ s ∈ check_c57462ae784f_7.items, matched check_c57462ae784f_7 e s = true) ∧
      (requiresAll check_c57462ae784f_7.mode = true → ∀ s ∈ check_c57462ae784f_7.items, accounted check_c57462ae784f_7 e s = true) :=
  confirmed_iff check_c57462ae784f_7 e
set_option maxRecDepth 4096 in
example : tests check_c57462ae784f_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第八条（节选）　国家检察机关中的下列人员由常务委员会任免：（一）省人民检察院副检察长、检察委员会委员、检察员，省人民检察院铁路运输分院、派出的基层检察院检察长、副检察长、检察委员会委员、检察员，由省人民检察院检察长提名，常务委员会会议通过；（二）设区的市人民检察院检察长，经本级人民代表大会选出或者免职后，由市人民代表大会通知本级人民检察院报省人民检察院检察长提请常务委员会批准。
连续编号分项核对·列举事项的分项归属
-/
def check_c57462ae784f_8 : Rule :=
  ⟨"国家检察机关中的下列人员由常务委员会任免：", .candidate, ["省人民检察院副检察长、检察委员会委员、检察员，省人民检察院铁路运输分院、派出的基层检察院检察长、副检察长、检察委员会委员、检察员，由省人民检察院检察长提名，常务委员会会议通过", "设区的市人民检察院检察长，经本级人民代表大会选出或者免职后，由市人民代表大会通知本级人民检察院报省人民检察院检察长提请常务委员会批准"]⟩
theorem rule_c57462ae784f_8 (e : Evidence) :
    confirmed check_c57462ae784f_8 e = true ↔ e.sameCase = true ∧ e.common check_c57462ae784f_8.head = .yes ∧
      (∃ s ∈ check_c57462ae784f_8.items, matched check_c57462ae784f_8 e s = true) ∧
      (requiresAll check_c57462ae784f_8.mode = true → ∀ s ∈ check_c57462ae784f_8.items, accounted check_c57462ae784f_8 e s = true) :=
  confirmed_iff check_c57462ae784f_8 e
set_option maxRecDepth 4096 in
example : tests check_c57462ae784f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第五条（节选）　下列重大事项，应当向省人民代表大会常务委员会报告，必要时省人民代表大会常务委员会可以作出决议或者决定：（一）法律、法规和省人民代表大会及其常务委员会决议、决定的执行情况；（二）本省法治政府建设情况；（三）本省国民经济和社会发展五年规划实施的中期评估情况以及国民经济和社会发展计划的执行情况；（四）省级财政预算执行情况和债务管理；（五）省级财政预算执行和其他财政收支的审计情况以及审计查出问题的整改情况；（六）年度环境状况和环境保护目标完成情况；（七）自然资源开发利用及保护的重要工作情况；（八）教育、科学技术、文化、卫生、就业、社会保障、扶贫、物价、食品安全等社会事业和涉及群众切身利益的重大决策、重要工作情况；（九）区域发展规划变更、城乡建设规划调整、大额财政资金使用、重点建设项目计划、大宗土地和矿产资源配置、重大公共设施建设、重大民生工程实施等重大决策；（十）国有资产监督管理情况及有关重大决策；（十一）给国家、集体财产和公民生命财产造成严重损失的重大自然灾害、突发公共卫生事件、特大污染事故、特大安全事故及其处理情况；（十二）审判工作、检察工作、监察工作、司法改革的重要情况，创新社会管理的重大措施；（十三）省人民代表大会及其常务委员会选举或者任命的国家机关工作人员严重违法违纪案件的处理情况；（十四）与外国地方缔结省际友好关系；（十五）省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院认为应当报告的重要事项；（十六）省人民代表大会代表议案建议的办理情况；（十七）法律、法规规定应当报告的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_27f331869016_5 : Rule :=
  ⟨"下列重大事项，应当向省人民代表大会常务委员会报告，必要时省人民代表大会常务委员会可以作出决议或者决定：", .candidate, ["法律、法规和省人民代表大会及其常务委员会决议、决定的执行情况", "本省法治政府建设情况", "本省国民经济和社会发展五年规划实施的中期评估情况以及国民经济和社会发展计划的执行情况", "省级财政预算执行情况和债务管理", "省级财政预算执行和其他财政收支的审计情况以及审计查出问题的整改情况", "年度环境状况和环境保护目标完成情况", "自然资源开发利用及保护的重要工作情况", "教育、科学技术、文化、卫生、就业、社会保障、扶贫、物价、食品安全等社会事业和涉及群众切身利益的重大决策、重要工作情况", "区域发展规划变更、城乡建设规划调整、大额财政资金使用、重点建设项目计划、大宗土地和矿产资源配置、重大公共设施建设、重大民生工程实施等重大决策", "国有资产监督管理情况及有关重大决策", "给国家、集体财产和公民生命财产造成严重损失的重大自然灾害、突发公共卫生事件、特大污染事故、特大安全事故及其处理情况", "审判工作、检察工作、监察工作、司法改革的重要情况，创新社会管理的重大措施", "省人民代表大会及其常务委员会选举或者任命的国家机关工作人员严重违法违纪案件的处理情况", "与外国地方缔结省际友好关系", "省人民代表大会常务委员会、省人民政府、省高级人民法院、省人民检察院认为应当报告的重要事项", "省人民代表大会代表议案建议的办理情况", "法律、法规规定应当报告的其他事项"]⟩
theorem rule_27f331869016_5 (e : Evidence) :
    confirmed check_27f331869016_5 e = true ↔ e.sameCase = true ∧ e.common check_27f331869016_5.head = .yes ∧
      (∃ s ∈ check_27f331869016_5.items, matched check_27f331869016_5 e s = true) ∧
      (requiresAll check_27f331869016_5.mode = true → ∀ s ∈ check_27f331869016_5.items, accounted check_27f331869016_5 e s = true) :=
  confirmed_iff check_27f331869016_5 e
set_option maxRecDepth 4096 in
example : tests check_27f331869016_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第六条（节选）　下列重大事项，应当向省人民代表大会常务委员会备案：（一）省人民政府工作部门的设立、增加、减少或者合并；（二）省人民政府汇总的下一级财政总预算；（三）本省行政区划调整情况；（四）省人民检察院依法提出的抗诉案件、省高级人民法院对抗诉案件的审理结果；（五）省人民政府作出的应对突发事件的决定、命令；（六）法律、法规规定应当向省人民代表大会常务委员会备案的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_27f331869016_6 : Rule :=
  ⟨"下列重大事项，应当向省人民代表大会常务委员会备案：", .candidate, ["省人民政府工作部门的设立、增加、减少或者合并", "省人民政府汇总的下一级财政总预算", "本省行政区划调整情况", "省人民检察院依法提出的抗诉案件、省高级人民法院对抗诉案件的审理结果", "省人民政府作出的应对突发事件的决定、命令", "法律、法规规定应当向省人民代表大会常务委员会备案的其他事项"]⟩
theorem rule_27f331869016_6 (e : Evidence) :
    confirmed check_27f331869016_6 e = true ↔ e.sameCase = true ∧ e.common check_27f331869016_6.head = .yes ∧
      (∃ s ∈ check_27f331869016_6.items, matched check_27f331869016_6 e s = true) ∧
      (requiresAll check_27f331869016_6.mode = true → ∀ s ∈ check_27f331869016_6.items, accounted check_27f331869016_6 e s = true) :=
  confirmed_iff check_27f331869016_6 e
set_option maxRecDepth 4096 in
example : tests check_27f331869016_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第二十条（节选）　人民调解委员会不得调解下列纠纷：（一）法律、法规规定只能由国家机关管辖处理的；（二）人民法院、公安机关或者其他行政机关已经依法处理的；（三）法律、法规规定的其他排除采用人民调解方式解决的。
连续编号分项核对·列举禁令的行为命中
-/
def check_5f75d21c9deb_20 : Rule :=
  ⟨"人民调解委员会不得调解下列纠纷：", .prohibited, ["法律、法规规定只能由国家机关管辖处理的", "人民法院、公安机关或者其他行政机关已经依法处理的", "法律、法规规定的其他排除采用人民调解方式解决的"]⟩
theorem rule_5f75d21c9deb_20 (e : Evidence) :
    confirmed check_5f75d21c9deb_20 e = true ↔ e.sameCase = true ∧ e.common check_5f75d21c9deb_20.head = .yes ∧
      (∃ s ∈ check_5f75d21c9deb_20.items, matched check_5f75d21c9deb_20 e s = true) ∧
      (requiresAll check_5f75d21c9deb_20.mode = true → ∀ s ∈ check_5f75d21c9deb_20.items, accounted check_5f75d21c9deb_20 e s = true) :=
  confirmed_iff check_5f75d21c9deb_20 e
set_option maxRecDepth 4096 in
example : tests check_5f75d21c9deb_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第十八条（节选）　下列商品和服务价格实行政府指导价或者政府定价：（一）与国民经济、社会发展和人民生活关系重大的极少数商品价格；（二）资源稀缺的少数商品价格；（三）自然垄断经营的商品价格；（四）重要的公用事业价格和公益性服务价格。
连续编号分项核对·列举事项的分项归属
-/
def check_1a4f310e09fc_18 : Rule :=
  ⟨"下列商品和服务价格实行政府指导价或者政府定价：", .candidate, ["与国民经济、社会发展和人民生活关系重大的极少数商品价格", "资源稀缺的少数商品价格", "自然垄断经营的商品价格", "重要的公用事业价格和公益性服务价格"]⟩
theorem rule_1a4f310e09fc_18 (e : Evidence) :
    confirmed check_1a4f310e09fc_18 e = true ↔ e.sameCase = true ∧ e.common check_1a4f310e09fc_18.head = .yes ∧
      (∃ s ∈ check_1a4f310e09fc_18.items, matched check_1a4f310e09fc_18 e s = true) ∧
      (requiresAll check_1a4f310e09fc_18.mode = true → ∀ s ∈ check_1a4f310e09fc_18.items, accounted check_1a4f310e09fc_18 e s = true) :=
  confirmed_iff check_1a4f310e09fc_18 e
set_option maxRecDepth 4096 in
example : tests check_1a4f310e09fc_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十四条（节选）　有下列情形之一的,用人单位支付给劳动者的工资不得低于当地最低工资标准:(一)劳动者在试用期内的;(二)劳动者违反劳动纪律被用人单位降低或者扣除工资的;(三)劳动者给用人单位造成经济损失,从工资中扣除赔偿费的;(四)用人单位因生产经营困难,无法按工资标准支付工资,且集体合同、工资协议或者劳动合同未作约定,经与本单位工会或者职工代表协商一致降低工资支付标准的。
连续编号分项核对·列举禁令的行为命中
-/
def check_0abbfd823baa_24 : Rule :=
  ⟨"有下列情形之一的,用人单位支付给劳动者的工资不得低于当地最低工资标准:", .prohibited, ["劳动者在试用期内的", "劳动者违反劳动纪律被用人单位降低或者扣除工资的", "劳动者给用人单位造成经济损失,从工资中扣除赔偿费的", "用人单位因生产经营困难,无法按工资标准支付工资,且集体合同、工资协议或者劳动合同未作约定,经与本单位工会或者职工代表协商一致降低工资支付标准的"]⟩
theorem rule_0abbfd823baa_24 (e : Evidence) :
    confirmed check_0abbfd823baa_24 e = true ↔ e.sameCase = true ∧ e.common check_0abbfd823baa_24.head = .yes ∧
      (∃ s ∈ check_0abbfd823baa_24.items, matched check_0abbfd823baa_24 e s = true) ∧
      (requiresAll check_0abbfd823baa_24.mode = true → ∀ s ∈ check_0abbfd823baa_24.items, accounted check_0abbfd823baa_24 e s = true) :=
  confirmed_iff check_0abbfd823baa_24 e
set_option maxRecDepth 4096 in
example : tests check_0abbfd823baa_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第三十条（节选）　〔公开形式〕厂务公开可以采用下列形式：（一）向职工代表大会或者职工大会报告、通报；（二）在职工议事会、联席会议、企业情况发布会上公布；（三）设立固定的厂务公开栏；（四）企业内部信息网络、企业报刊、广播、黑板报等便于职工知晓的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_e69b71c6de7d_30 : Rule :=
  ⟨"〔公开形式〕厂务公开可以采用下列形式：", .candidate, ["向职工代表大会或者职工大会报告、通报", "在职工议事会、联席会议、企业情况发布会上公布", "设立固定的厂务公开栏", "企业内部信息网络、企业报刊、广播、黑板报等便于职工知晓的其他形式"]⟩
theorem rule_e69b71c6de7d_30 (e : Evidence) :
    confirmed check_e69b71c6de7d_30 e = true ↔ e.sameCase = true ∧ e.common check_e69b71c6de7d_30.head = .yes ∧
      (∃ s ∈ check_e69b71c6de7d_30.items, matched check_e69b71c6de7d_30 e s = true) ∧
      (requiresAll check_e69b71c6de7d_30.mode = true → ∀ s ∈ check_e69b71c6de7d_30.items, accounted check_e69b71c6de7d_30 e s = true) :=
  confirmed_iff check_e69b71c6de7d_30 e
set_option maxRecDepth 4096 in
example : tests check_e69b71c6de7d_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第三十三条（节选）　县级以上食品药品监督管理部门查处保健用品生产经营违法行为时，可以行使下列职权：（一）进入违法生产经营场所现场检查；（二）调查违法生产经营情况；（三）查阅、复制有关合同、发票、账簿以及其他有关资料；（四）查封或者暂扣不合格和其他对人体有严重危害的保健用品，以及用于生产经营该项产品的原料、包装物、生产工具。
连续编号分项核对·列举事项的分项归属
-/
def check_96f5d98f296a_33 : Rule :=
  ⟨"县级以上食品药品监督管理部门查处保健用品生产经营违法行为时，可以行使下列职权：", .candidate, ["进入违法生产经营场所现场检查", "调查违法生产经营情况", "查阅、复制有关合同、发票、账簿以及其他有关资料", "查封或者暂扣不合格和其他对人体有严重危害的保健用品，以及用于生产经营该项产品的原料、包装物、生产工具"]⟩
theorem rule_96f5d98f296a_33 (e : Evidence) :
    confirmed check_96f5d98f296a_33 e = true ↔ e.sameCase = true ∧ e.common check_96f5d98f296a_33.head = .yes ∧
      (∃ s ∈ check_96f5d98f296a_33.items, matched check_96f5d98f296a_33 e s = true) ∧
      (requiresAll check_96f5d98f296a_33.mode = true → ∀ s ∈ check_96f5d98f296a_33.items, accounted check_96f5d98f296a_33 e s = true) :=
  confirmed_iff check_96f5d98f296a_33 e
set_option maxRecDepth 4096 in
example : tests check_96f5d98f296a_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十五条（节选）　〔企业信用信息公开〕公共信用信息工作机构通过信用陕西网站、新闻媒体等方式向社会公开部分企业信用信息，包括下列信息：（一）企业工商登记信息中的企业名称、住所、法定代表人姓名、经营范围；（二）组织机构代码；（三）专项许可和资质信息；（四）认证认可信息和商标注册信息；（五）逾期未履行法院生效的民事判决、裁定、调解的信息；（六）行政处罚、刑罚信息；（七）荣誉信息；（八）其他应当公开的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_dc5012fa6e24_25 : Rule :=
  ⟨"〔企业信用信息公开〕公共信用信息工作机构通过信用陕西网站、新闻媒体等方式向社会公开部分企业信用信息，包括下列信息：", .candidate, ["企业工商登记信息中的企业名称、住所、法定代表人姓名、经营范围", "组织机构代码", "专项许可和资质信息", "认证认可信息和商标注册信息", "逾期未履行法院生效的民事判决、裁定、调解的信息", "行政处罚、刑罚信息", "荣誉信息", "其他应当公开的信息"]⟩
theorem rule_dc5012fa6e24_25 (e : Evidence) :
    confirmed check_dc5012fa6e24_25 e = true ↔ e.sameCase = true ∧ e.common check_dc5012fa6e24_25.head = .yes ∧
      (∃ s ∈ check_dc5012fa6e24_25.items, matched check_dc5012fa6e24_25 e s = true) ∧
      (requiresAll check_dc5012fa6e24_25.mode = true → ∀ s ∈ check_dc5012fa6e24_25.items, accounted check_dc5012fa6e24_25 e s = true) :=
  confirmed_iff check_dc5012fa6e24_25 e
set_option maxRecDepth 4096 in
example : tests check_dc5012fa6e24_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十七条（节选）　本条例中下列用语的含义：（一）公路，是指本省行政区域内的国道、省道、县道、乡道，包括公路桥梁，公路隧道和公路渡口，并按技术等级分为高速公路、一级公路、二级公路、三级公路和四级公路；（二）收费公路，是指符合《中华人民共和国公路法》和《收费公路管理条例》规定，经批准依法收取车辆通行费的公路（含桥梁和隧道）；（三）农村公路，是指县道、乡道和村道。
连续编号分项核对·列举事项的分项归属
-/
def check_d932bb9df816_67 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["公路，是指本省行政区域内的国道、省道、县道、乡道，包括公路桥梁，公路隧道和公路渡口，并按技术等级分为高速公路、一级公路、二级公路、三级公路和四级公路", "收费公路，是指符合《中华人民共和国公路法》和《收费公路管理条例》规定，经批准依法收取车辆通行费的公路（含桥梁和隧道）", "农村公路，是指县道、乡道和村道"]⟩
theorem rule_d932bb9df816_67 (e : Evidence) :
    confirmed check_d932bb9df816_67 e = true ↔ e.sameCase = true ∧ e.common check_d932bb9df816_67.head = .yes ∧
      (∃ s ∈ check_d932bb9df816_67.items, matched check_d932bb9df816_67 e s = true) ∧
      (requiresAll check_d932bb9df816_67.mode = true → ∀ s ∈ check_d932bb9df816_67.items, accounted check_d932bb9df816_67 e s = true) :=
  confirmed_iff check_d932bb9df816_67 e
set_option maxRecDepth 4096 in
example : tests check_d932bb9df816_67 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十一条（节选）　出租汽车经营企业具备下列条件的，由核发出租汽车经营许可证件的出租汽车行业管理机构配发车辆营运证件：（一）具有独立承担民事责任的能力；（二）有与其经营规模相适应的停车场地和固定的办公场所；（三）有符合规定的车辆、驾驶人员和管理人员；（四）有健全的安全生产和管理制度；（五）法律、法规规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_10a1aa0ae19d_21 : Rule :=
  ⟨"出租汽车经营企业具备下列条件的，由核发出租汽车经营许可证件的出租汽车行业管理机构配发车辆营运证件：", .candidate, ["具有独立承担民事责任的能力", "有与其经营规模相适应的停车场地和固定的办公场所", "有符合规定的车辆、驾驶人员和管理人员", "有健全的安全生产和管理制度", "法律、法规规定的其他条件"]⟩
theorem rule_10a1aa0ae19d_21 (e : Evidence) :
    confirmed check_10a1aa0ae19d_21 e = true ↔ e.sameCase = true ∧ e.common check_10a1aa0ae19d_21.head = .yes ∧
      (∃ s ∈ check_10a1aa0ae19d_21.items, matched check_10a1aa0ae19d_21 e s = true) ∧
      (requiresAll check_10a1aa0ae19d_21.mode = true → ∀ s ∈ check_10a1aa0ae19d_21.items, accounted check_10a1aa0ae19d_21 e s = true) :=
  confirmed_iff check_10a1aa0ae19d_21 e
set_option maxRecDepth 4096 in
example : tests check_10a1aa0ae19d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第十三条（节选）　发生医疗纠纷，医患双方可以通过下列途径解决：（一）双方自愿协商；（二）向医疗纠纷人民调解委员会申请人民调解；（三）向县级卫生健康主管部门申请行政调解；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_de60116f8dbe_13 : Rule :=
  ⟨"发生医疗纠纷，医患双方可以通过下列途径解决：", .candidate, ["双方自愿协商", "向医疗纠纷人民调解委员会申请人民调解", "向县级卫生健康主管部门申请行政调解", "向人民法院提起诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_de60116f8dbe_13 (e : Evidence) :
    confirmed check_de60116f8dbe_13 e = true ↔ e.sameCase = true ∧ e.common check_de60116f8dbe_13.head = .yes ∧
      (∃ s ∈ check_de60116f8dbe_13.items, matched check_de60116f8dbe_13 e s = true) ∧
      (requiresAll check_de60116f8dbe_13.mode = true → ∀ s ∈ check_de60116f8dbe_13.items, accounted check_de60116f8dbe_13 e s = true) :=
  confirmed_iff check_de60116f8dbe_13 e
set_option maxRecDepth 4096 in
example : tests check_de60116f8dbe_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十一条（节选）　具备下列条件的村庄，可以申报省级传统村落：（一）历史文化积淀较为深厚、村落活态保护基础良好；（二）选址格局肌理保存较完整；（三）传统建筑具有一定保护价值；（四）非物质文化遗产传承良好。
连续编号分项核对·列举事项的分项归属
-/
def check_d3e0ed22b841_11 : Rule :=
  ⟨"具备下列条件的村庄，可以申报省级传统村落：", .candidate, ["历史文化积淀较为深厚、村落活态保护基础良好", "选址格局肌理保存较完整", "传统建筑具有一定保护价值", "非物质文化遗产传承良好"]⟩
theorem rule_d3e0ed22b841_11 (e : Evidence) :
    confirmed check_d3e0ed22b841_11 e = true ↔ e.sameCase = true ∧ e.common check_d3e0ed22b841_11.head = .yes ∧
      (∃ s ∈ check_d3e0ed22b841_11.items, matched check_d3e0ed22b841_11 e s = true) ∧
      (requiresAll check_d3e0ed22b841_11.mode = true → ∀ s ∈ check_d3e0ed22b841_11.items, accounted check_d3e0ed22b841_11 e s = true) :=
  confirmed_iff check_d3e0ed22b841_11 e
set_option maxRecDepth 4096 in
example : tests check_d3e0ed22b841_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十二条（节选）　具备下列条件的区域，可以申报历史文化街区：（一）保存文物特别丰富；（二）历史建筑集中成片；（三）较完整和真实地保留着传统格局和历史风貌；（四）规模达到本省规定的标准。
连续编号分项核对·列举事项的分项归属
-/
def check_d3e0ed22b841_12 : Rule :=
  ⟨"具备下列条件的区域，可以申报历史文化街区：", .candidate, ["保存文物特别丰富", "历史建筑集中成片", "较完整和真实地保留着传统格局和历史风貌", "规模达到本省规定的标准"]⟩
theorem rule_d3e0ed22b841_12 (e : Evidence) :
    confirmed check_d3e0ed22b841_12 e = true ↔ e.sameCase = true ∧ e.common check_d3e0ed22b841_12.head = .yes ∧
      (∃ s ∈ check_d3e0ed22b841_12.items, matched check_d3e0ed22b841_12 e s = true) ∧
      (requiresAll check_d3e0ed22b841_12.mode = true → ∀ s ∈ check_d3e0ed22b841_12.items, accounted check_d3e0ed22b841_12 e s = true) :=
  confirmed_iff check_d3e0ed22b841_12 e
set_option maxRecDepth 4096 in
example : tests check_d3e0ed22b841_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十七条（节选）　古树名木实行日常养护责任制，按照下列情形确定日常养护责任人：（一）机关、部队、学校、团体、企业事业单位用地范围内的古树名木，由所在单位负责养护；（二）铁路、公路、机场、江河堤坝、水库湖渠用地范围内的古树名木，由其管理单位负责养护；（三）城镇住宅小区、居民院落的古树名木，由所有权人负责养护，所有权人可以委托物业服务企业或者专业机构养护；（四）城市街巷、绿地、公园以及其他公共设施用地范围内的古树名木，由城市园林绿化管理单位负责养护；（五）国有林场、自然保护地范围内的古树名木，由其管理机构负责养护；（六）文物保护单位、宗教活动场所用地范围内的古树名木，由其管理单位负责养护；（七）农村集体所有的古树名木，由村民委员会或者村民小组负责养护；（八）承包经营土地上的古树名木，由古树名木的所有权人负责养护，所有权不明确的由土地承包经营权人负责养护；（九）个人所有的古树名木，由个人负责养护。
连续编号分项核对·列举事项的分项归属
-/
def check_b81869629ec6_27 : Rule :=
  ⟨"古树名木实行日常养护责任制，按照下列情形确定日常养护责任人：", .candidate, ["机关、部队、学校、团体、企业事业单位用地范围内的古树名木，由所在单位负责养护", "铁路、公路、机场、江河堤坝、水库湖渠用地范围内的古树名木，由其管理单位负责养护", "城镇住宅小区、居民院落的古树名木，由所有权人负责养护，所有权人可以委托物业服务企业或者专业机构养护", "城市街巷、绿地、公园以及其他公共设施用地范围内的古树名木，由城市园林绿化管理单位负责养护", "国有林场、自然保护地范围内的古树名木，由其管理机构负责养护", "文物保护单位、宗教活动场所用地范围内的古树名木，由其管理单位负责养护", "农村集体所有的古树名木，由村民委员会或者村民小组负责养护", "承包经营土地上的古树名木，由古树名木的所有权人负责养护，所有权不明确的由土地承包经营权人负责养护", "个人所有的古树名木，由个人负责养护"]⟩
theorem rule_b81869629ec6_27 (e : Evidence) :
    confirmed check_b81869629ec6_27 e = true ↔ e.sameCase = true ∧ e.common check_b81869629ec6_27.head = .yes ∧
      (∃ s ∈ check_b81869629ec6_27.items, matched check_b81869629ec6_27 e s = true) ∧
      (requiresAll check_b81869629ec6_27.mode = true → ∀ s ∈ check_b81869629ec6_27.items, accounted check_b81869629ec6_27 e s = true) :=
  confirmed_iff check_b81869629ec6_27 e
set_option maxRecDepth 4096 in
example : tests check_b81869629ec6_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四条（节选）　本省按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_081fce7e2528_4 : Rule :=
  ⟨"本省按照国家有关规定，对从事下列司法鉴定业务的鉴定机构和鉴定人实行登记管理制度：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项"]⟩
theorem rule_081fce7e2528_4 (e : Evidence) :
    confirmed check_081fce7e2528_4 e = true ↔ e.sameCase = true ∧ e.common check_081fce7e2528_4.head = .yes ∧
      (∃ s ∈ check_081fce7e2528_4.items, matched check_081fce7e2528_4 e s = true) ∧
      (requiresAll check_081fce7e2528_4.mode = true → ∀ s ∈ check_081fce7e2528_4.items, accounted check_081fce7e2528_4 e s = true) :=
  confirmed_iff check_081fce7e2528_4 e
set_option maxRecDepth 4096 in
example : tests check_081fce7e2528_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十七条（节选）　有下列情形之一的，县级以上人民代表大会常务委员会对国有资产管理相关部门主要负责人及有关责任人员，依法启动追责程序：（一）不履行国有资产管理、监督职责，造成国有资产重大损失的；（二）违反法律、法规和有关规定处置国有资产，造成国有资产重大损失的；（三）违反法律、法规和有关规定，造成国有自然资源资产重大损失或者严重破坏生态环境等问题的;（四）其他违反国有资产监督管理法律、法规，造成国有资产重大损失的行为。
连续编号分项核对·择一事由的触发
-/
def check_b507347d699a_47 : Rule :=
  ⟨"有下列情形之一的，县级以上人民代表大会常务委员会对国有资产管理相关部门主要负责人及有关责任人员，依法启动追责程序：", .reason, ["不履行国有资产管理、监督职责，造成国有资产重大损失的", "违反法律、法规和有关规定处置国有资产，造成国有资产重大损失的", "违反法律、法规和有关规定，造成国有自然资源资产重大损失或者严重破坏生态环境等问题的", "其他违反国有资产监督管理法律、法规，造成国有资产重大损失的行为"]⟩
theorem rule_b507347d699a_47 (e : Evidence) :
    confirmed check_b507347d699a_47 e = true ↔ e.sameCase = true ∧ e.common check_b507347d699a_47.head = .yes ∧
      (∃ s ∈ check_b507347d699a_47.items, matched check_b507347d699a_47 e s = true) ∧
      (requiresAll check_b507347d699a_47.mode = true → ∀ s ∈ check_b507347d699a_47.items, accounted check_b507347d699a_47 e s = true) :=
  confirmed_iff check_b507347d699a_47 e
set_option maxRecDepth 4096 in
example : tests check_b507347d699a_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第十九条（节选）　对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：（一）违反《中华人民共和国立法法》等有关法律关于立法权限的规定；（二）违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变；（三）与法律法规规定相抵触；（四）与法律法规规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定；（五）与上级或者本级人大及其常委会的决议、决定相违背；（六）具有司法解释性质；（七）超越权限，减损公民、法人和其他组织权利，或者增加其义务；（八）超越权限，违法设定国家机关职责；（九）违背法定程序；（十）其他违背法律、法规规定的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_94ecc577ad9b_19 : Rule :=
  ⟨"对规范性文件进行审查，发现存在下列合法性问题的，应当提出意见：", .candidate, ["违反《中华人民共和国立法法》等有关法律关于立法权限的规定", "违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变", "与法律法规规定相抵触", "与法律法规规定明显不一致，或者与法律法规的立法目的、原则明显相违背，旨在抵消、改变或者规避法律法规规定", "与上级或者本级人大及其常委会的决议、决定相违背", "具有司法解释性质", "超越权限，减损公民、法人和其他组织权利，或者增加其义务", "超越权限，违法设定国家机关职责", "违背法定程序", "其他违背法律、法规规定的情形"]⟩
theorem rule_94ecc577ad9b_19 (e : Evidence) :
    confirmed check_94ecc577ad9b_19 e = true ↔ e.sameCase = true ∧ e.common check_94ecc577ad9b_19.head = .yes ∧
      (∃ s ∈ check_94ecc577ad9b_19.items, matched check_94ecc577ad9b_19 e s = true) ∧
      (requiresAll check_94ecc577ad9b_19.mode = true → ∀ s ∈ check_94ecc577ad9b_19.items, accounted check_94ecc577ad9b_19 e s = true) :=
  confirmed_iff check_94ecc577ad9b_19 e
set_option maxRecDepth 4096 in
example : tests check_94ecc577ad9b_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第九条（节选）　土地使用权出让最高年限按照下列用途确定：（一）普通标准住宅用地七十年；（二）工业用地五十年；（三）教育、科技、文化、卫生、体育用地五十年；（四）商业、旅游、娱乐和别墅用地四十年；（五）综合用地或者其他用地五十年。
连续编号分项核对·列举事项的分项归属
-/
def check_550fe6edd2e0_9 : Rule :=
  ⟨"土地使用权出让最高年限按照下列用途确定：", .candidate, ["普通标准住宅用地七十年", "工业用地五十年", "教育、科技、文化、卫生、体育用地五十年", "商业、旅游、娱乐和别墅用地四十年", "综合用地或者其他用地五十年"]⟩
theorem rule_550fe6edd2e0_9 (e : Evidence) :
    confirmed check_550fe6edd2e0_9 e = true ↔ e.sameCase = true ∧ e.common check_550fe6edd2e0_9.head = .yes ∧
      (∃ s ∈ check_550fe6edd2e0_9.items, matched check_550fe6edd2e0_9 e s = true) ∧
      (requiresAll check_550fe6edd2e0_9.mode = true → ∀ s ∈ check_550fe6edd2e0_9.items, accounted check_550fe6edd2e0_9 e s = true) :=
  confirmed_iff check_550fe6edd2e0_9 e
set_option maxRecDepth 4096 in
example : tests check_550fe6edd2e0_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十八条（节选）　符合下列条件的，经县级以上土地管理部门审查同意，报同级人民政府批准，其划拨土地使用权可以转让、出租、抵押：（一）土地使用者为公司、企业、其他经济组织和个人；（二）领有国有土地使用证；（三）具有合法的地上建筑物、其他附着物产权证明；（四）依照本办法第三十条规定补办了出让手续；（五）符合法律、法规规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_550fe6edd2e0_28 : Rule :=
  ⟨"符合下列条件的，经县级以上土地管理部门审查同意，报同级人民政府批准，其划拨土地使用权可以转让、出租、抵押：", .candidate, ["土地使用者为公司、企业、其他经济组织和个人", "领有国有土地使用证", "具有合法的地上建筑物、其他附着物产权证明", "依照本办法第三十条规定补办了出让手续", "符合法律、法规规定的其他条件"]⟩
theorem rule_550fe6edd2e0_28 (e : Evidence) :
    confirmed check_550fe6edd2e0_28 e = true ↔ e.sameCase = true ∧ e.common check_550fe6edd2e0_28.head = .yes ∧
      (∃ s ∈ check_550fe6edd2e0_28.items, matched check_550fe6edd2e0_28 e s = true) ∧
      (requiresAll check_550fe6edd2e0_28.mode = true → ∀ s ∈ check_550fe6edd2e0_28.items, accounted check_550fe6edd2e0_28 e s = true) :=
  confirmed_iff check_550fe6edd2e0_28 e
set_option maxRecDepth 4096 in
example : tests check_550fe6edd2e0_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十六条（节选）　下列区域应当划定为地下水限制开采区：（一）地下水开采量接近可开采量的区域；（二）开采地下水可能引发地质灾害或者生态损害的区域；（三）一般文物保护区和风景名胜区；（四）法律、法规规定限制开采地下水的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_5cbe3c1717c0_16 : Rule :=
  ⟨"下列区域应当划定为地下水限制开采区：", .candidate, ["地下水开采量接近可开采量的区域", "开采地下水可能引发地质灾害或者生态损害的区域", "一般文物保护区和风景名胜区", "法律、法规规定限制开采地下水的其他区域"]⟩
theorem rule_5cbe3c1717c0_16 (e : Evidence) :
    confirmed check_5cbe3c1717c0_16 e = true ↔ e.sameCase = true ∧ e.common check_5cbe3c1717c0_16.head = .yes ∧
      (∃ s ∈ check_5cbe3c1717c0_16.items, matched check_5cbe3c1717c0_16 e s = true) ∧
      (requiresAll check_5cbe3c1717c0_16.mode = true → ∀ s ∈ check_5cbe3c1717c0_16.items, accounted check_5cbe3c1717c0_16 e s = true) :=
  confirmed_iff check_5cbe3c1717c0_16 e
set_option maxRecDepth 4096 in
example : tests check_5cbe3c1717c0_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十八条（节选）　县级以上水行政主管部门统一行使地下水监督管理职责，其所属的地下水管理机构具体负责下列日常监督管理工作：（一）组织开展地下水调查评价，拟定地下水保护与利用规划；（二）地下水取水工程的监督管理；（三）实施地下水监测站网及其信息化建设，收集整理监测信息；（四）依法查处违反地下水管理法律、法规的行为；（五）法律、法规规定的其他监督管理职责。
连续编号分项核对·列举事项的分项归属
-/
def check_5cbe3c1717c0_48 : Rule :=
  ⟨"县级以上水行政主管部门统一行使地下水监督管理职责，其所属的地下水管理机构具体负责下列日常监督管理工作：", .candidate, ["组织开展地下水调查评价，拟定地下水保护与利用规划", "地下水取水工程的监督管理", "实施地下水监测站网及其信息化建设，收集整理监测信息", "依法查处违反地下水管理法律、法规的行为", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_5cbe3c1717c0_48 (e : Evidence) :
    confirmed check_5cbe3c1717c0_48 e = true ↔ e.sameCase = true ∧ e.common check_5cbe3c1717c0_48.head = .yes ∧
      (∃ s ∈ check_5cbe3c1717c0_48.items, matched check_5cbe3c1717c0_48 e s = true) ∧
      (requiresAll check_5cbe3c1717c0_48.mode = true → ∀ s ∈ check_5cbe3c1717c0_48.items, accounted check_5cbe3c1717c0_48 e s = true) :=
  confirmed_iff check_5cbe3c1717c0_48 e
set_option maxRecDepth 4096 in
example : tests check_5cbe3c1717c0_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十六条（节选）　下列公共建筑未按照国家和本省停车场的设置标准和设计规范配套建设停车场的，应当在改建、扩建时补建：（一）机场、火车站、港口客运站、省际道路客运站以及公共交通与自用机动车换乘的枢纽站；（二）体育（场）馆、影（剧）院、图书馆、医院、会展场所、旅游景点、商务办公楼以及对外承办行政事务的办公场所；（三）建筑面积在5000平方米以上的商场、旅馆、餐饮、娱乐等经营性场所；（四）城市人民政府规定的其他公共建筑和场所。
连续编号分项核对·列举事项的分项归属
-/
def check_36bb073df22f_26 : Rule :=
  ⟨"下列公共建筑未按照国家和本省停车场的设置标准和设计规范配套建设停车场的，应当在改建、扩建时补建：", .candidate, ["机场、火车站、港口客运站、省际道路客运站以及公共交通与自用机动车换乘的枢纽站", "体育（场）馆、影（剧）院、图书馆、医院、会展场所、旅游景点、商务办公楼以及对外承办行政事务的办公场所", "建筑面积在5000平方米以上的商场、旅馆、餐饮、娱乐等经营性场所", "城市人民政府规定的其他公共建筑和场所"]⟩
theorem rule_36bb073df22f_26 (e : Evidence) :
    confirmed check_36bb073df22f_26 e = true ↔ e.sameCase = true ∧ e.common check_36bb073df22f_26.head = .yes ∧
      (∃ s ∈ check_36bb073df22f_26.items, matched check_36bb073df22f_26 e s = true) ∧
      (requiresAll check_36bb073df22f_26.mode = true → ∀ s ∈ check_36bb073df22f_26.items, accounted check_36bb073df22f_26 e s = true) :=
  confirmed_iff check_36bb073df22f_26 e
set_option maxRecDepth 4096 in
example : tests check_36bb073df22f_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十八条（节选）　当事人有下列情形之一的，应当依法从轻或者减轻行政处罚:（一）主动消除或者减轻违法行为危害后果的；（二）受他人胁迫有违法行为的；（三）配合行政机关查处违法行为有立功表现的；（四）其他依法从轻或者减轻行政处罚的。
连续编号分项核对·择一事由的触发
-/
def check_472d861e4bd9_28 : Rule :=
  ⟨"当事人有下列情形之一的，应当依法从轻或者减轻行政处罚:", .reason, ["主动消除或者减轻违法行为危害后果的", "受他人胁迫有违法行为的", "配合行政机关查处违法行为有立功表现的", "其他依法从轻或者减轻行政处罚的"]⟩
theorem rule_472d861e4bd9_28 (e : Evidence) :
    confirmed check_472d861e4bd9_28 e = true ↔ e.sameCase = true ∧ e.common check_472d861e4bd9_28.head = .yes ∧
      (∃ s ∈ check_472d861e4bd9_28.items, matched check_472d861e4bd9_28 e s = true) ∧
      (requiresAll check_472d861e4bd9_28.mode = true → ∀ s ∈ check_472d861e4bd9_28.items, accounted check_472d861e4bd9_28 e s = true) :=
  confirmed_iff check_472d861e4bd9_28 e
set_option maxRecDepth 4096 in
example : tests check_472d861e4bd9_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十七条（节选）　城镇绿地按照下列分工负责建设：（一）城镇的公园绿地、道路广场绿地、市政设施绿地，由设区的市、县（市、区）绿化主管部门或者镇人民政府负责；（二）居住区的绿地，由建设单位负责；（三）铁路、公路、机场、河道管理范围内的防护绿地，分别由铁路、公路、机场、水利管理单位负责；（四）企业、事业、机关附属绿地由所属单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_71781dd3b785_17 : Rule :=
  ⟨"城镇绿地按照下列分工负责建设：", .candidate, ["城镇的公园绿地、道路广场绿地、市政设施绿地，由设区的市、县（市、区）绿化主管部门或者镇人民政府负责", "居住区的绿地，由建设单位负责", "铁路、公路、机场、河道管理范围内的防护绿地，分别由铁路、公路、机场、水利管理单位负责", "企业、事业、机关附属绿地由所属单位负责"]⟩
theorem rule_71781dd3b785_17 (e : Evidence) :
    confirmed check_71781dd3b785_17 e = true ↔ e.sameCase = true ∧ e.common check_71781dd3b785_17.head = .yes ∧
      (∃ s ∈ check_71781dd3b785_17.items, matched check_71781dd3b785_17 e s = true) ∧
      (requiresAll check_71781dd3b785_17.mode = true → ∀ s ∈ check_71781dd3b785_17.items, accounted check_71781dd3b785_17 e s = true) :=
  confirmed_iff check_71781dd3b785_17 e
set_option maxRecDepth 4096 in
example : tests check_71781dd3b785_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十八条（节选）　生产经营单位的从业人员享有下列权利：（一）在劳动合同中，载明劳动安全保障、职业危害防护和工伤保险办理等事项；（二）了解其作业场所、工作岗位存在的危险因素以及防范、应急措施；（三）对本单位安全生产工作中存在的问题提出建议、批评、检举和控告；（四）拒绝违章指挥和强令冒险作业；（五）发现直接危及人身安全的紧急情况时，停止作业或者在采取可能的应急措施后撤离作业场所；（六）因生产安全事故受到损害后的依法赔偿；（七）因职业危害造成健康损害后的依法赔偿；（八）获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品；（九）职业健康体检；（十）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_a97f9804cb12_38 : Rule :=
  ⟨"生产经营单位的从业人员享有下列权利：", .candidate, ["在劳动合同中，载明劳动安全保障、职业危害防护和工伤保险办理等事项", "了解其作业场所、工作岗位存在的危险因素以及防范、应急措施", "对本单位安全生产工作中存在的问题提出建议、批评、检举和控告", "拒绝违章指挥和强令冒险作业", "发现直接危及人身安全的紧急情况时，停止作业或者在采取可能的应急措施后撤离作业场所", "因生产安全事故受到损害后的依法赔偿", "因职业危害造成健康损害后的依法赔偿", "获得生产经营单位提供的符合国家和行业标准的劳动条件和劳动防护用品", "职业健康体检", "法律、法规规定的其他权利"]⟩
theorem rule_a97f9804cb12_38 (e : Evidence) :
    confirmed check_a97f9804cb12_38 e = true ↔ e.sameCase = true ∧ e.common check_a97f9804cb12_38.head = .yes ∧
      (∃ s ∈ check_a97f9804cb12_38.items, matched check_a97f9804cb12_38 e s = true) ∧
      (requiresAll check_a97f9804cb12_38.mode = true → ∀ s ∈ check_a97f9804cb12_38.items, accounted check_a97f9804cb12_38 e s = true) :=
  confirmed_iff check_a97f9804cb12_38 e
set_option maxRecDepth 4096 in
example : tests check_a97f9804cb12_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十一条（节选）　下列情形，应当以普通话为基本用语：（一）电影、电视剧用语；（二）汉语文音像制品、有声电子出版物用语；（三）运动会、博览会、演唱会、庆典活动等的解说；（四）展览馆、博物馆、纪念馆、科技馆等的讲解；（五）面向公众服务的导游、播音、话务等。
连续编号分项核对·列举事项的分项归属
-/
def check_c41f018e438d_11 : Rule :=
  ⟨"下列情形，应当以普通话为基本用语：", .candidate, ["电影、电视剧用语", "汉语文音像制品、有声电子出版物用语", "运动会、博览会、演唱会、庆典活动等的解说", "展览馆、博物馆、纪念馆、科技馆等的讲解", "面向公众服务的导游、播音、话务等"]⟩
theorem rule_c41f018e438d_11 (e : Evidence) :
    confirmed check_c41f018e438d_11 e = true ↔ e.sameCase = true ∧ e.common check_c41f018e438d_11.head = .yes ∧
      (∃ s ∈ check_c41f018e438d_11.items, matched check_c41f018e438d_11 e s = true) ∧
      (requiresAll check_c41f018e438d_11.mode = true → ∀ s ∈ check_c41f018e438d_11.items, accounted check_c41f018e438d_11 e s = true) :=
  confirmed_iff check_c41f018e438d_11 e
set_option maxRecDepth 4096 in
example : tests check_c41f018e438d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十二条（节选）　下列人员的普通话水平应当达到国家规定的等级标准：（一）广播电台、电视台的播音员、节目主持人和影视话剧演员达到一级乙等以上，其中省级广播电台、电视台的播音员和节目主持人达到一级甲等；（二）教师达到二级乙等以上，其中语文教师、幼儿园教师和对外汉语教学教师达到二级甲等以上，普通话教师和语音教师达到一级乙等；学校其他人员达到三级甲等以上；（三）公共服务行业中从事播音、解说、话务、导游等以普通话为工作语言的人员达到二级甲等以上；（四）国家机关工作人员达到三级甲等以上。
连续编号分项核对·列举事项的分项归属
-/
def check_c41f018e438d_12 : Rule :=
  ⟨"下列人员的普通话水平应当达到国家规定的等级标准：", .candidate, ["广播电台、电视台的播音员、节目主持人和影视话剧演员达到一级乙等以上，其中省级广播电台、电视台的播音员和节目主持人达到一级甲等", "教师达到二级乙等以上，其中语文教师、幼儿园教师和对外汉语教学教师达到二级甲等以上，普通话教师和语音教师达到一级乙等；学校其他人员达到三级甲等以上", "公共服务行业中从事播音、解说、话务、导游等以普通话为工作语言的人员达到二级甲等以上", "国家机关工作人员达到三级甲等以上"]⟩
theorem rule_c41f018e438d_12 (e : Evidence) :
    confirmed check_c41f018e438d_12 e = true ↔ e.sameCase = true ∧ e.common check_c41f018e438d_12.head = .yes ∧
      (∃ s ∈ check_c41f018e438d_12.items, matched check_c41f018e438d_12 e s = true) ∧
      (requiresAll check_c41f018e438d_12.mode = true → ∀ s ∈ check_c41f018e438d_12.items, accounted check_c41f018e438d_12 e s = true) :=
  confirmed_iff check_c41f018e438d_12 e
set_option maxRecDepth 4096 in
example : tests check_c41f018e438d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三条（节选）　本办法所称慈善活动，是指自然人、法人和其他组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：（一）扶贫、济困；（二）扶老、救孤、恤病、助残、优抚；（三）救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害；（四）促进教育、科学、文化、卫生、体育等事业的发展；（五）防治污染和其他公害，保护和改善生态环境；（六）符合《中华人民共和国慈善法》规定的其他公益活动。
连续编号分项核对·列举事项的分项归属
-/
def check_ede803ddb212_3 : Rule :=
  ⟨"本办法所称慈善活动，是指自然人、法人和其他组织以捐赠财产或者提供服务等方式，自愿开展的下列公益活动：", .candidate, ["扶贫、济困", "扶老、救孤、恤病、助残、优抚", "救助自然灾害、事故灾难和公共卫生事件等突发事件造成的损害", "促进教育、科学、文化、卫生、体育等事业的发展", "防治污染和其他公害，保护和改善生态环境", "符合《中华人民共和国慈善法》规定的其他公益活动"]⟩
theorem rule_ede803ddb212_3 (e : Evidence) :
    confirmed check_ede803ddb212_3 e = true ↔ e.sameCase = true ∧ e.common check_ede803ddb212_3.head = .yes ∧
      (∃ s ∈ check_ede803ddb212_3.items, matched check_ede803ddb212_3 e s = true) ∧
      (requiresAll check_ede803ddb212_3.mode = true → ∀ s ∈ check_ede803ddb212_3.items, accounted check_ede803ddb212_3 e s = true) :=
  confirmed_iff check_ede803ddb212_3 e
set_option maxRecDepth 4096 in
example : tests check_ede803ddb212_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十三条（节选）　政府和社会采取下列措施，丰富残疾人的精神文化生活：（一）通过广播、电影、电视、报刊、图书、网络等形式，及时宣传报道残疾人的工作、生活情况，为残疾人服务；（二）组织和扶持盲文读物、盲人有声读物及其他残疾人读物的编写和出版，在公共图书馆设盲文及盲人有声读物图书室；（三）开办电视手语节目和残疾人专题广播栏目，推进电视栏目、影视作品加配字幕、解说；（四）组织和扶持残疾人开展群众性文化、体育、娱乐活动，举办特殊艺术演出和残疾人体育运动会，参加国际性比赛和交流；（五）扶持面向残疾人的文化产业，支持残疾人文化创业。
连续编号分项核对·列举事项的分项归属
-/
def check_bed25dc007e5_33 : Rule :=
  ⟨"政府和社会采取下列措施，丰富残疾人的精神文化生活：", .candidate, ["通过广播、电影、电视、报刊、图书、网络等形式，及时宣传报道残疾人的工作、生活情况，为残疾人服务", "组织和扶持盲文读物、盲人有声读物及其他残疾人读物的编写和出版，在公共图书馆设盲文及盲人有声读物图书室", "开办电视手语节目和残疾人专题广播栏目，推进电视栏目、影视作品加配字幕、解说", "组织和扶持残疾人开展群众性文化、体育、娱乐活动，举办特殊艺术演出和残疾人体育运动会，参加国际性比赛和交流", "扶持面向残疾人的文化产业，支持残疾人文化创业"]⟩
theorem rule_bed25dc007e5_33 (e : Evidence) :
    confirmed check_bed25dc007e5_33 e = true ↔ e.sameCase = true ∧ e.common check_bed25dc007e5_33.head = .yes ∧
      (∃ s ∈ check_bed25dc007e5_33.items, matched check_bed25dc007e5_33 e s = true) ∧
      (requiresAll check_bed25dc007e5_33.mode = true → ∀ s ∈ check_bed25dc007e5_33.items, accounted check_bed25dc007e5_33 e s = true) :=
  confirmed_iff check_bed25dc007e5_33 e
set_option maxRecDepth 4096 in
example : tests check_bed25dc007e5_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十二条（节选）　母婴保健服务机构按照当地卫生健康主管部门划定的服务区域和职责，为孕产妇提供下列各项孕产期保健服务：（一）为孕产妇建立保健手册（卡），定期进行产前检查；（二）为孕产妇提供卫生、营养、心理等方面的医学指导与咨询；（三）对高危孕妇进行重点监护、随访和医疗保健服务；（四）为孕产妇提供安全分娩技术服务；（五）定期进行产后访视，指导产妇科学喂养婴儿；（六）提供避孕咨询指导和技术服务；（七）对产妇及其家属进行生殖健康教育和科学育儿知识教育；（八）其他孕产期保健服务。
连续编号分项核对·列举事项的分项归属
-/
def check_9bcc500c60e1_12 : Rule :=
  ⟨"母婴保健服务机构按照当地卫生健康主管部门划定的服务区域和职责，为孕产妇提供下列各项孕产期保健服务：", .candidate, ["为孕产妇建立保健手册（卡），定期进行产前检查", "为孕产妇提供卫生、营养、心理等方面的医学指导与咨询", "对高危孕妇进行重点监护、随访和医疗保健服务", "为孕产妇提供安全分娩技术服务", "定期进行产后访视，指导产妇科学喂养婴儿", "提供避孕咨询指导和技术服务", "对产妇及其家属进行生殖健康教育和科学育儿知识教育", "其他孕产期保健服务"]⟩
theorem rule_9bcc500c60e1_12 (e : Evidence) :
    confirmed check_9bcc500c60e1_12 e = true ↔ e.sameCase = true ∧ e.common check_9bcc500c60e1_12.head = .yes ∧
      (∃ s ∈ check_9bcc500c60e1_12.items, matched check_9bcc500c60e1_12 e s = true) ∧
      (requiresAll check_9bcc500c60e1_12.mode = true → ∀ s ∈ check_9bcc500c60e1_12.items, accounted check_9bcc500c60e1_12 e s = true) :=
  confirmed_iff check_9bcc500c60e1_12 e
set_option maxRecDepth 4096 in
example : tests check_9bcc500c60e1_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十四条（节选）　下列区域应当划定为地下水限制开采区：（一）地下水开采量接近可开采量的区域；（二）开采地下水可能引发地质灾害或者生态损害的区域；（三）一般文物保护区和风景名胜区；（四）法律、法规规定限制开采地下水的其他区域。
连续编号分项核对·列举事项的分项归属
-/
def check_c8ac1cd755d4_24 : Rule :=
  ⟨"下列区域应当划定为地下水限制开采区：", .candidate, ["地下水开采量接近可开采量的区域", "开采地下水可能引发地质灾害或者生态损害的区域", "一般文物保护区和风景名胜区", "法律、法规规定限制开采地下水的其他区域"]⟩
theorem rule_c8ac1cd755d4_24 (e : Evidence) :
    confirmed check_c8ac1cd755d4_24 e = true ↔ e.sameCase = true ∧ e.common check_c8ac1cd755d4_24.head = .yes ∧
      (∃ s ∈ check_c8ac1cd755d4_24.items, matched check_c8ac1cd755d4_24 e s = true) ∧
      (requiresAll check_c8ac1cd755d4_24.mode = true → ∀ s ∈ check_c8ac1cd755d4_24.items, accounted check_c8ac1cd755d4_24 e s = true) :=
  confirmed_iff check_c8ac1cd755d4_24 e
set_option maxRecDepth 4096 in
example : tests check_c8ac1cd755d4_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十五条（节选）　造成人员伤亡或者较大财产损失的交通事故发生后，当事人未立即停车保护现场、有条件报案而不报案或者不即时报案，致使事故基本事实无法查清的，应当按照下列规定承担事故责任：（一）一方当事人有上述行为的，承担全部责任；（二）各方当事人均有上述行为的，共同承担责任，但是机动车与非机动车、行人发生交通事故的，由机动车一方承担事故主要责任。
连续编号分项核对·列举事项的分项归属
-/
def check_d4eb0b0ee6bd_65 : Rule :=
  ⟨"造成人员伤亡或者较大财产损失的交通事故发生后，当事人未立即停车保护现场、有条件报案而不报案或者不即时报案，致使事故基本事实无法查清的，应当按照下列规定承担事故责任：", .candidate, ["一方当事人有上述行为的，承担全部责任", "各方当事人均有上述行为的，共同承担责任，但是机动车与非机动车、行人发生交通事故的，由机动车一方承担事故主要责任"]⟩
theorem rule_d4eb0b0ee6bd_65 (e : Evidence) :
    confirmed check_d4eb0b0ee6bd_65 e = true ↔ e.sameCase = true ∧ e.common check_d4eb0b0ee6bd_65.head = .yes ∧
      (∃ s ∈ check_d4eb0b0ee6bd_65.items, matched check_d4eb0b0ee6bd_65 e s = true) ∧
      (requiresAll check_d4eb0b0ee6bd_65.mode = true → ∀ s ∈ check_d4eb0b0ee6bd_65.items, accounted check_d4eb0b0ee6bd_65 e s = true) :=
  confirmed_iff check_d4eb0b0ee6bd_65 e
set_option maxRecDepth 4096 in
example : tests check_d4eb0b0ee6bd_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十八条（节选）　机动车之间发生交通事故的，超出机动车交通事故责任强制保险责任限额的部分，按照下列规定承担赔偿责任：（一）负全部责任者承担百分之百；（二）负主要责任者承担百分之七十至百分之八十；（三）负同等责任者承担百分之五十；（四）负次要责任者承担百分之二十至百分之三十；（五）无责任者不承担。
连续编号分项核对·列举事项的分项归属
-/
def check_d4eb0b0ee6bd_68 : Rule :=
  ⟨"机动车之间发生交通事故的，超出机动车交通事故责任强制保险责任限额的部分，按照下列规定承担赔偿责任：", .candidate, ["负全部责任者承担百分之百", "负主要责任者承担百分之七十至百分之八十", "负同等责任者承担百分之五十", "负次要责任者承担百分之二十至百分之三十", "无责任者不承担"]⟩
theorem rule_d4eb0b0ee6bd_68 (e : Evidence) :
    confirmed check_d4eb0b0ee6bd_68 e = true ↔ e.sameCase = true ∧ e.common check_d4eb0b0ee6bd_68.head = .yes ∧
      (∃ s ∈ check_d4eb0b0ee6bd_68.items, matched check_d4eb0b0ee6bd_68 e s = true) ∧
      (requiresAll check_d4eb0b0ee6bd_68.mode = true → ∀ s ∈ check_d4eb0b0ee6bd_68.items, accounted check_d4eb0b0ee6bd_68 e s = true) :=
  confirmed_iff check_d4eb0b0ee6bd_68 e
set_option maxRecDepth 4096 in
example : tests check_d4eb0b0ee6bd_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十九条（节选）　机动车与非机动车、行人发生交通事故超出机动车交通事故责任强制保险责任限额的部分，机动车一方赔偿责任按照下列规定承担：（一）全部责任承担百分之百；（二）主要责任承担百分之九十；（三）同等责任承担百分之六十；（四）次要责任承担百分之四十；（五）在高速公路、汽车专用公路等封闭道路上发生交通事故的，无责任承担百分之五，但赔偿金额最高不超过五千元；在其他道路上发生交通事故的，无责任承担百分之十，但赔偿金额最高不超过一万元。
连续编号分项核对·列举事项的分项归属
-/
def check_d4eb0b0ee6bd_69 : Rule :=
  ⟨"机动车与非机动车、行人发生交通事故超出机动车交通事故责任强制保险责任限额的部分，机动车一方赔偿责任按照下列规定承担：", .candidate, ["全部责任承担百分之百", "主要责任承担百分之九十", "同等责任承担百分之六十", "次要责任承担百分之四十", "在高速公路、汽车专用公路等封闭道路上发生交通事故的，无责任承担百分之五，但赔偿金额最高不超过五千元；在其他道路上发生交通事故的，无责任承担百分之十，但赔偿金额最高不超过一万元"]⟩
theorem rule_d4eb0b0ee6bd_69 (e : Evidence) :
    confirmed check_d4eb0b0ee6bd_69 e = true ↔ e.sameCase = true ∧ e.common check_d4eb0b0ee6bd_69.head = .yes ∧
      (∃ s ∈ check_d4eb0b0ee6bd_69.items, matched check_d4eb0b0ee6bd_69 e s = true) ∧
      (requiresAll check_d4eb0b0ee6bd_69.mode = true → ∀ s ∈ check_d4eb0b0ee6bd_69.items, accounted check_d4eb0b0ee6bd_69 e s = true) :=
  confirmed_iff check_d4eb0b0ee6bd_69 e
set_option maxRecDepth 4096 in
example : tests check_d4eb0b0ee6bd_69 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十三条（节选）　有下列行为之一的，由县级以上公安机关交通管理部门予以处罚：（一）机动车驾驶证被暂扣期间驾驶摩托车的处二百元罚款，驾驶营运载客汽车的处一千元罚款，驾驶其他机动车的处五百元罚款；（二）机动车驾驶证被吊销后驾驶摩托车的处三百元罚款，驾驶营运载客汽车的处一千五百元罚款，驾驶其他机动车的处一千元罚款；（三）未取得机动车驾驶证驾驶摩托车的处五百元罚款，驾驶营运载客汽车的处二千元罚款，驾驶其他机动车的处一千五百元罚款；（四）将机动车交由未取得机动车驾驶证或者机动车驾驶证被暂扣、被吊销的人驾驶的，处一千元罚款，可以并处吊销机动车驾驶证。
连续编号分项核对·择一事由的触发
-/
def check_d4eb0b0ee6bd_93 : Rule :=
  ⟨"有下列行为之一的，由县级以上公安机关交通管理部门予以处罚：", .reason, ["机动车驾驶证被暂扣期间驾驶摩托车的处二百元罚款，驾驶营运载客汽车的处一千元罚款，驾驶其他机动车的处五百元罚款", "机动车驾驶证被吊销后驾驶摩托车的处三百元罚款，驾驶营运载客汽车的处一千五百元罚款，驾驶其他机动车的处一千元罚款", "未取得机动车驾驶证驾驶摩托车的处五百元罚款，驾驶营运载客汽车的处二千元罚款，驾驶其他机动车的处一千五百元罚款", "将机动车交由未取得机动车驾驶证或者机动车驾驶证被暂扣、被吊销的人驾驶的，处一千元罚款，可以并处吊销机动车驾驶证"]⟩
theorem rule_d4eb0b0ee6bd_93 (e : Evidence) :
    confirmed check_d4eb0b0ee6bd_93 e = true ↔ e.sameCase = true ∧ e.common check_d4eb0b0ee6bd_93.head = .yes ∧
      (∃ s ∈ check_d4eb0b0ee6bd_93.items, matched check_d4eb0b0ee6bd_93 e s = true) ∧
      (requiresAll check_d4eb0b0ee6bd_93.mode = true → ∀ s ∈ check_d4eb0b0ee6bd_93.items, accounted check_d4eb0b0ee6bd_93 e s = true) :=
  confirmed_iff check_d4eb0b0ee6bd_93 e
set_option maxRecDepth 4096 in
example : tests check_d4eb0b0ee6bd_93 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十条（节选）　本省下列区域实行封山禁牧：（一）特种用途林地、防护林地，幼林地、未成林造林地，封育期内的林地和退耕还林地；（二）省人民政府防沙治沙规划划定的沙化土地；（三）荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原，以及生态脆弱区的草原，退耕（牧）还草地；（四）国家公园，自然保护区，风景名胜区、森林公园、湿地公园、地质公园等各类自然公园，省人民政府公布的重要湿地；（五）法律、法规规定的其他禁牧区域。
连续编号分项核对·列举事项的分项归属
-/
def check_75cde207c4a6_10 : Rule :=
  ⟨"本省下列区域实行封山禁牧：", .candidate, ["特种用途林地、防护林地，幼林地、未成林造林地，封育期内的林地和退耕还林地", "省人民政府防沙治沙规划划定的沙化土地", "荒漠、半荒漠和严重退化、沙化、盐碱化、石漠化、水土流失的草原，以及生态脆弱区的草原，退耕（牧）还草地", "国家公园，自然保护区，风景名胜区、森林公园、湿地公园、地质公园等各类自然公园，省人民政府公布的重要湿地", "法律、法规规定的其他禁牧区域"]⟩
theorem rule_75cde207c4a6_10 (e : Evidence) :
    confirmed check_75cde207c4a6_10 e = true ↔ e.sameCase = true ∧ e.common check_75cde207c4a6_10.head = .yes ∧
      (∃ s ∈ check_75cde207c4a6_10.items, matched check_75cde207c4a6_10 e s = true) ∧
      (requiresAll check_75cde207c4a6_10.mode = true → ∀ s ∈ check_75cde207c4a6_10.items, accounted check_75cde207c4a6_10 e s = true) :=
  confirmed_iff check_75cde207c4a6_10 e
set_option maxRecDepth 4096 in
example : tests check_75cde207c4a6_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第三十五条（节选）　创业人员享受以下优惠扶持政策：（一）税费减免；（二）小额担保贷款；（三）创业培训补贴；（四）场地安排；（五）免费提供开业指导；（六）为劳动密集型小企业提供资金支持；（七）各级人民政府和部门制定的其他扶持政策。
连续编号分项核对·列举事项的分项归属
-/
def check_561be661a124_35 : Rule :=
  ⟨"创业人员享受以下优惠扶持政策：", .candidate, ["税费减免", "小额担保贷款", "创业培训补贴", "场地安排", "免费提供开业指导", "为劳动密集型小企业提供资金支持", "各级人民政府和部门制定的其他扶持政策"]⟩
theorem rule_561be661a124_35 (e : Evidence) :
    confirmed check_561be661a124_35 e = true ↔ e.sameCase = true ∧ e.common check_561be661a124_35.head = .yes ∧
      (∃ s ∈ check_561be661a124_35.items, matched check_561be661a124_35 e s = true) ∧
      (requiresAll check_561be661a124_35.mode = true → ∀ s ∈ check_561be661a124_35.items, accounted check_561be661a124_35 e s = true) :=
  confirmed_iff check_561be661a124_35 e
set_option maxRecDepth 4096 in
example : tests check_561be661a124_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十四条（节选）　工会劳动法律监督包括下列内容：（一）国家有关就业规定的执行情况；（二）劳动合同的订立、履行、变更、解除和终止情况；（三）集体协商和集体合同的签订、履行情况；（四）工资支付、最低工资、加班工资、福利待遇规定落实情况；（五）工作时间、休息、休假制度的执行情况；（六）安全生产、职业病防治规定和强制性国家标准执行情况，依法参与安全生产、职业病危害等事故的调查处理；（七）养老、医疗、工伤、失业、生育等社会保险规定执行情况；（八）女职工、未成年工、残疾职工等劳动特殊保护规定执行情况；（九）企事业单位民主管理有关规定的执行情况；（十）职工职业培训及其经费提取、使用情况；（十一）劳务派遣人员合法权益保障情况；（十二）直接涉及劳动者利益的用人单位内部管理制度的制定、修改和执行情况或者重大事项的决定和执行情况；（十三）法律、法规规定的其他劳动法律监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_30978083a6d0_14 : Rule :=
  ⟨"工会劳动法律监督包括下列内容：", .candidate, ["国家有关就业规定的执行情况", "劳动合同的订立、履行、变更、解除和终止情况", "集体协商和集体合同的签订、履行情况", "工资支付、最低工资、加班工资、福利待遇规定落实情况", "工作时间、休息、休假制度的执行情况", "安全生产、职业病防治规定和强制性国家标准执行情况，依法参与安全生产、职业病危害等事故的调查处理", "养老、医疗、工伤、失业、生育等社会保险规定执行情况", "女职工、未成年工、残疾职工等劳动特殊保护规定执行情况", "企事业单位民主管理有关规定的执行情况", "职工职业培训及其经费提取、使用情况", "劳务派遣人员合法权益保障情况", "直接涉及劳动者利益的用人单位内部管理制度的制定、修改和执行情况或者重大事项的决定和执行情况", "法律、法规规定的其他劳动法律监督事项"]⟩
theorem rule_30978083a6d0_14 (e : Evidence) :
    confirmed check_30978083a6d0_14 e = true ↔ e.sameCase = true ∧ e.common check_30978083a6d0_14.head = .yes ∧
      (∃ s ∈ check_30978083a6d0_14.items, matched check_30978083a6d0_14 e s = true) ∧
      (requiresAll check_30978083a6d0_14.mode = true → ∀ s ∈ check_30978083a6d0_14.items, accounted check_30978083a6d0_14 e s = true) :=
  confirmed_iff check_30978083a6d0_14 e
set_option maxRecDepth 4096 in
example : tests check_30978083a6d0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第八条（节选）　建成五十年以上，并具备下列条件之一的建筑，可以认定为重点保护建筑：（一）建筑类型、空间、样式、施工工艺和工程技术等具有建筑艺术特色或者科学研究价值的；（二）反映本省历史文化和民俗传统，具有时代特征、地域特色的；（三）在产业发展史上具有代表性的作坊、商铺、厂房和仓库等；（四）历史名人故居、旧居；（五）其他具有历史、科学、文化、教育、艺术价值的。
连续编号分项核对·择一事由的触发
-/
def check_08393770acca_8 : Rule :=
  ⟨"建成五十年以上，并具备下列条件之一的建筑，可以认定为重点保护建筑：", .reason, ["建筑类型、空间、样式、施工工艺和工程技术等具有建筑艺术特色或者科学研究价值的", "反映本省历史文化和民俗传统，具有时代特征、地域特色的", "在产业发展史上具有代表性的作坊、商铺、厂房和仓库等", "历史名人故居、旧居", "其他具有历史、科学、文化、教育、艺术价值的"]⟩
theorem rule_08393770acca_8 (e : Evidence) :
    confirmed check_08393770acca_8 e = true ↔ e.sameCase = true ∧ e.common check_08393770acca_8.head = .yes ∧
      (∃ s ∈ check_08393770acca_8.items, matched check_08393770acca_8 e s = true) ∧
      (requiresAll check_08393770acca_8.mode = true → ∀ s ∈ check_08393770acca_8.items, accounted check_08393770acca_8 e s = true) :=
  confirmed_iff check_08393770acca_8 e
set_option maxRecDepth 4096 in
example : tests check_08393770acca_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十四条（节选）　重点保护建筑按照下列规定确定保护管理责任人：（一）重点保护建筑为私有的，所有人为保护管理责任人；（二）重点保护建筑为非私有的，使用人为保护管理责任人；作为民居使用的，管理单位为第一保护管理责任人，使用人为第二保护管理责任人；管理单位不明确的，由所在地设区的市、县（市）人民政府确定。
连续编号分项核对·列举事项的分项归属
-/
def check_08393770acca_14 : Rule :=
  ⟨"重点保护建筑按照下列规定确定保护管理责任人：", .candidate, ["重点保护建筑为私有的，所有人为保护管理责任人", "重点保护建筑为非私有的，使用人为保护管理责任人；作为民居使用的，管理单位为第一保护管理责任人，使用人为第二保护管理责任人；管理单位不明确的，由所在地设区的市、县（市）人民政府确定"]⟩
theorem rule_08393770acca_14 (e : Evidence) :
    confirmed check_08393770acca_14 e = true ↔ e.sameCase = true ∧ e.common check_08393770acca_14.head = .yes ∧
      (∃ s ∈ check_08393770acca_14.items, matched check_08393770acca_14 e s = true) ∧
      (requiresAll check_08393770acca_14.mode = true → ∀ s ∈ check_08393770acca_14.items, accounted check_08393770acca_14 e s = true) :=
  confirmed_iff check_08393770acca_14 e
set_option maxRecDepth 4096 in
example : tests check_08393770acca_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十五条（节选）　下列人员必须依照《中华人民共和国建筑法》并按照国家有关规定，经全国统一考试取得相应的执业资格证书：（一）注册建筑师、注册结构工程师、注册土木工程师、注册公用设备工程师；（二）注册建造师；（三）注册监理工程师、注册造价工程师。
连续编号分项核对·列举事项的分项归属
-/
def check_7e62a9b07b49_15 : Rule :=
  ⟨"下列人员必须依照《中华人民共和国建筑法》并按照国家有关规定，经全国统一考试取得相应的执业资格证书：", .candidate, ["注册建筑师、注册结构工程师、注册土木工程师、注册公用设备工程师", "注册建造师", "注册监理工程师、注册造价工程师"]⟩
theorem rule_7e62a9b07b49_15 (e : Evidence) :
    confirmed check_7e62a9b07b49_15 e = true ↔ e.sameCase = true ∧ e.common check_7e62a9b07b49_15.head = .yes ∧
      (∃ s ∈ check_7e62a9b07b49_15.items, matched check_7e62a9b07b49_15 e s = true) ∧
      (requiresAll check_7e62a9b07b49_15.mode = true → ∀ s ∈ check_7e62a9b07b49_15.items, accounted check_7e62a9b07b49_15 e s = true) :=
  confirmed_iff check_7e62a9b07b49_15 e
set_option maxRecDepth 4096 in
example : tests check_7e62a9b07b49_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第九条（节选）　旅游者享有下列权利：（一）对相关旅游产品和服务的内容、标准、价格、注意事项等信息享有知情权；（二）有自主选择旅游产品、旅游经营者、旅游服务方式和旅游服务项目的权利；（三）有权利拒绝旅游经营者的强制交易行为，人身自由不受侵犯；（四）有权利要求旅游经营者按照合同约定提供旅游产品和服务、获取相关合同文本以及旅游过程中相关的发票等支付凭证；（五）人身、财产遇有危险时，有请求救助和保护的权利；（六）人身、财产受到侵害的，有依法获得赔偿的权利；（七）人格尊严、民族风俗习惯和宗教信仰应当得到尊重；（八）残疾人、老年人、未成年人、现役军人等旅游者在旅游活动中依照法律、法规和有关规定享受便利和优惠；（九）旅游合同和法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_115f71d614de_9 : Rule :=
  ⟨"旅游者享有下列权利：", .candidate, ["对相关旅游产品和服务的内容、标准、价格、注意事项等信息享有知情权", "有自主选择旅游产品、旅游经营者、旅游服务方式和旅游服务项目的权利", "有权利拒绝旅游经营者的强制交易行为，人身自由不受侵犯", "有权利要求旅游经营者按照合同约定提供旅游产品和服务、获取相关合同文本以及旅游过程中相关的发票等支付凭证", "人身、财产遇有危险时，有请求救助和保护的权利", "人身、财产受到侵害的，有依法获得赔偿的权利", "人格尊严、民族风俗习惯和宗教信仰应当得到尊重", "残疾人、老年人、未成年人、现役军人等旅游者在旅游活动中依照法律、法规和有关规定享受便利和优惠", "旅游合同和法律、法规规定的其他权利"]⟩
theorem rule_115f71d614de_9 (e : Evidence) :
    confirmed check_115f71d614de_9 e = true ↔ e.sameCase = true ∧ e.common check_115f71d614de_9.head = .yes ∧
      (∃ s ∈ check_115f71d614de_9.items, matched check_115f71d614de_9 e s = true) ∧
      (requiresAll check_115f71d614de_9.mode = true → ∀ s ∈ check_115f71d614de_9.items, accounted check_115f71d614de_9 e s = true) :=
  confirmed_iff check_115f71d614de_9 e
set_option maxRecDepth 4096 in
example : tests check_115f71d614de_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十一条（节选）　旅游者与旅游经营者发生纠纷时，旅游者可以通过下列途径解决：（一）与旅游经营者协商；（二）向消费者协会、旅游投诉受理机构投诉或者向有关调解组织申请调解；（三）旅游合同中约定有仲裁条款或者有书面仲裁协议的，申请仲裁；（四）向人民法院提起诉讼；（五）法律、法规规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_115f71d614de_11 : Rule :=
  ⟨"旅游者与旅游经营者发生纠纷时，旅游者可以通过下列途径解决：", .candidate, ["与旅游经营者协商", "向消费者协会、旅游投诉受理机构投诉或者向有关调解组织申请调解", "旅游合同中约定有仲裁条款或者有书面仲裁协议的，申请仲裁", "向人民法院提起诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_115f71d614de_11 (e : Evidence) :
    confirmed check_115f71d614de_11 e = true ↔ e.sameCase = true ∧ e.common check_115f71d614de_11.head = .yes ∧
      (∃ s ∈ check_115f71d614de_11.items, matched check_115f71d614de_11 e s = true) ∧
      (requiresAll check_115f71d614de_11.mode = true → ∀ s ∈ check_115f71d614de_11.items, accounted check_115f71d614de_11 e s = true) :=
  confirmed_iff check_115f71d614de_11 e
set_option maxRecDepth 4096 in
example : tests check_115f71d614de_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十八条（节选）　在水文测站上下游各二十公里（平原地区上下游各十公里）河道管理范围内，新建、改建、扩建下列工程影响水文监测的，建设单位应当提出避免或减少对水文监测影响的相应措施和方案，在征得对该水文测站有管理权限的水行政主管部门同意后方可建设：（一）水工程；（二）桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，或者铺设跨河管道、电缆；（三）取水、排污等其他可能影响水文监测的工程。
连续编号分项核对·列举事项的分项归属
-/
def check_8b6c80f213af_28 : Rule :=
  ⟨"在水文测站上下游各二十公里（平原地区上下游各十公里）河道管理范围内，新建、改建、扩建下列工程影响水文监测的，建设单位应当提出避免或减少对水文监测影响的相应措施和方案，在征得对该水文测站有管理权限的水行政主管部门同意后方可建设：", .candidate, ["水工程", "桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，或者铺设跨河管道、电缆", "取水、排污等其他可能影响水文监测的工程"]⟩
theorem rule_8b6c80f213af_28 (e : Evidence) :
    confirmed check_8b6c80f213af_28 e = true ↔ e.sameCase = true ∧ e.common check_8b6c80f213af_28.head = .yes ∧
      (∃ s ∈ check_8b6c80f213af_28.items, matched check_8b6c80f213af_28 e s = true) ∧
      (requiresAll check_8b6c80f213af_28.mode = true → ∀ s ∈ check_8b6c80f213af_28.items, accounted check_8b6c80f213af_28 e s = true) :=
  confirmed_iff check_8b6c80f213af_28 e
set_option maxRecDepth 4096 in
example : tests check_8b6c80f213af_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第十九条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬、经济补偿金、赔偿金；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿；（八）请求环境污染、生态破坏损害赔偿；（九）因农村集体经济组织、村民委员会或者其负责人作出的决定侵害集体成员合法权益请求相关权益保护；（十）因农作物、养殖产品等受到损害，或者使用伪劣农药、化肥、种子等农资产品造成严重经济损失请求赔偿；（十一）因农村土地承包经营权纠纷、土地权属纠纷、林权纠纷、宅基地纠纷请求民事权益保护；（十二）因婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益；（十三）法律、法规、规章以及国家和本省规定的其他法律援助事项。
连续编号分项核对·列举事项的分项归属
-/
def check_2567c2f6331b_19 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬、经济补偿金、赔偿金", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、医疗事故人身损害赔偿", "请求环境污染、生态破坏损害赔偿", "因农村集体经济组织、村民委员会或者其负责人作出的决定侵害集体成员合法权益请求相关权益保护", "因农作物、养殖产品等受到损害，或者使用伪劣农药、化肥、种子等农资产品造成严重经济损失请求赔偿", "因农村土地承包经营权纠纷、土地权属纠纷、林权纠纷、宅基地纠纷请求民事权益保护", "因婚姻关系中一方重婚或者与他人同居，另一方要求离婚或者主张相关权益", "法律、法规、规章以及国家和本省规定的其他法律援助事项"]⟩
theorem rule_2567c2f6331b_19 (e : Evidence) :
    confirmed check_2567c2f6331b_19 e = true ↔ e.sameCase = true ∧ e.common check_2567c2f6331b_19.head = .yes ∧
      (∃ s ∈ check_2567c2f6331b_19.items, matched check_2567c2f6331b_19 e s = true) ∧
      (requiresAll check_2567c2f6331b_19.mode = true → ∀ s ∈ check_2567c2f6331b_19.items, accounted check_2567c2f6331b_19 e s = true) :=
  confirmed_iff check_2567c2f6331b_19 e
set_option maxRecDepth 4096 in
example : tests check_2567c2f6331b_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十六条（节选）　利用属于国家秘密基础测绘成果的，应当按照审批权限报测绘地理信息主管部门审批，并提交下列材料：（一）国家秘密基础测绘成果使用申请表；（二）法人或者其他组织有效证明材料；（三）经办人有效身份证件；（四）具备保密条件的有效证明材料和保密承诺书；（五）利用基础测绘成果的项目设计书、合同书或者有关部门的项目委托、批准文件。
连续编号分项核对·列举事项的分项归属
-/
def check_089c427b2d2f_16 : Rule :=
  ⟨"利用属于国家秘密基础测绘成果的，应当按照审批权限报测绘地理信息主管部门审批，并提交下列材料：", .candidate, ["国家秘密基础测绘成果使用申请表", "法人或者其他组织有效证明材料", "经办人有效身份证件", "具备保密条件的有效证明材料和保密承诺书", "利用基础测绘成果的项目设计书、合同书或者有关部门的项目委托、批准文件"]⟩
theorem rule_089c427b2d2f_16 (e : Evidence) :
    confirmed check_089c427b2d2f_16 e = true ↔ e.sameCase = true ∧ e.common check_089c427b2d2f_16.head = .yes ∧
      (∃ s ∈ check_089c427b2d2f_16.items, matched check_089c427b2d2f_16 e s = true) ∧
      (requiresAll check_089c427b2d2f_16.mode = true → ∀ s ∈ check_089c427b2d2f_16.items, accounted check_089c427b2d2f_16 e s = true) :=
  confirmed_iff check_089c427b2d2f_16 e
set_option maxRecDepth 4096 in
example : tests check_089c427b2d2f_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十七条（节选）　申请利用下列属于国家秘密基础测绘成果的，由省测绘地理信息主管部门负责审批：（一）国家四等（含四等）以上平面、高程控制网以及C级（含C级）以上空间定位网（含卫星连续跟踪站网）的数据、图件；（二）1∶5000、1∶10000国家基本比例尺地形图、影像图及其数字产品；（三）基础航空摄影、遥感卫星和其他航天飞行器等获取的对地观测的基础地理信息遥感资料；（四）省级基础地理信息系统以及地理信息公共服务平台的数据、信息；（五）地理国情普查及监测成果；（六）国家测绘地理信息主管部门委托管理的属于国家秘密的基础测绘成果。
连续编号分项核对·列举事项的分项归属
-/
def check_089c427b2d2f_17 : Rule :=
  ⟨"申请利用下列属于国家秘密基础测绘成果的，由省测绘地理信息主管部门负责审批：", .candidate, ["国家四等（含四等）以上平面、高程控制网以及C级（含C级）以上空间定位网（含卫星连续跟踪站网）的数据、图件", "1∶5000、1∶10000国家基本比例尺地形图、影像图及其数字产品", "基础航空摄影、遥感卫星和其他航天飞行器等获取的对地观测的基础地理信息遥感资料", "省级基础地理信息系统以及地理信息公共服务平台的数据、信息", "地理国情普查及监测成果", "国家测绘地理信息主管部门委托管理的属于国家秘密的基础测绘成果"]⟩
theorem rule_089c427b2d2f_17 (e : Evidence) :
    confirmed check_089c427b2d2f_17 e = true ↔ e.sameCase = true ∧ e.common check_089c427b2d2f_17.head = .yes ∧
      (∃ s ∈ check_089c427b2d2f_17.items, matched check_089c427b2d2f_17 e s = true) ∧
      (requiresAll check_089c427b2d2f_17.mode = true → ∀ s ∈ check_089c427b2d2f_17.items, accounted check_089c427b2d2f_17 e s = true) :=
  confirmed_iff check_089c427b2d2f_17 e
set_option maxRecDepth 4096 in
example : tests check_089c427b2d2f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三十三条（节选）　经营者提供商品或者服务，不得有下列欺诈行为：（一）在商品中掺杂、掺假、以假充真、以次充好，以不合格商品冒充合格商品;（二）销售国家明令淘汰并停止销售的商品；（三）提供商品或者服务中故意使用不合格的计量器具或者破坏计量器具准确度；（四）骗取消费者价款或者费用而不提供或者不按照约定提供商品或者服务；（五）不以真实名称和标记提供商品或者服务；（六）以虚假或者引人误解的商品说明、商品标准、实物样品等方式销售商品或者提供服务;（七）作虚假或者引人误解的现场说明和演示;（八）采用虚构交易、虚标成交量、虚假评论等方式进行欺骗性销售诱导;（九）以虚假的“清仓价”、“甩卖价”、“最低价”、“优惠价”或者其它欺骗性价格表示销售商品或者服务；（十）以虚假的有奖销售、还本销售、体验销售等方式销售商品或者服务；（十一）销售处理品、残次品、等外品等商品，谎称正品；（十二）夸大、隐瞒所提供的商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者；（十三）以其他虚假或者引人误解的宣传方式误导消费者；（十四）为消费者提供修理、加工、安装、装饰装修等服务，谎报用工用料，故意损坏、偷换零部件或者材料，使用不符合国家质量标准或者与约定不相符的零部件或者材料，更换不需要更换的零部件，或者偷工减料、加收费用；（十五）从事房屋租赁、家政服务等中介服务，提供虚假信息或者采取恶意串通等手段欺骗消费者；（十六）法律、法规规定的其他欺诈行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_79513a30ca8f_33 : Rule :=
  ⟨"经营者提供商品或者服务，不得有下列欺诈行为：", .prohibited, ["在商品中掺杂、掺假、以假充真、以次充好，以不合格商品冒充合格商品", "销售国家明令淘汰并停止销售的商品", "提供商品或者服务中故意使用不合格的计量器具或者破坏计量器具准确度", "骗取消费者价款或者费用而不提供或者不按照约定提供商品或者服务", "不以真实名称和标记提供商品或者服务", "以虚假或者引人误解的商品说明、商品标准、实物样品等方式销售商品或者提供服务", "作虚假或者引人误解的现场说明和演示", "采用虚构交易、虚标成交量、虚假评论等方式进行欺骗性销售诱导", "以虚假的“清仓价”、“甩卖价”、“最低价”、“优惠价”或者其它欺骗性价格表示销售商品或者服务", "以虚假的有奖销售、还本销售、体验销售等方式销售商品或者服务", "销售处理品、残次品、等外品等商品，谎称正品", "夸大、隐瞒所提供的商品或者服务的数量、质量、性能等与消费者有重大利害关系的信息误导消费者", "以其他虚假或者引人误解的宣传方式误导消费者", "为消费者提供修理、加工、安装、装饰装修等服务，谎报用工用料，故意损坏、偷换零部件或者材料，使用不符合国家质量标准或者与约定不相符的零部件或者材料，更换不需要更换的零部件，或者偷工减料、加收费用", "从事房屋租赁、家政服务等中介服务，提供虚假信息或者采取恶意串通等手段欺骗消费者", "法律、法规规定的其他欺诈行为"]⟩
theorem rule_79513a30ca8f_33 (e : Evidence) :
    confirmed check_79513a30ca8f_33 e = true ↔ e.sameCase = true ∧ e.common check_79513a30ca8f_33.head = .yes ∧
      (∃ s ∈ check_79513a30ca8f_33.items, matched check_79513a30ca8f_33 e s = true) ∧
      (requiresAll check_79513a30ca8f_33.mode = true → ∀ s ∈ check_79513a30ca8f_33.items, accounted check_79513a30ca8f_33 e s = true) :=
  confirmed_iff check_79513a30ca8f_33 e
set_option maxRecDepth 4096 in
example : tests check_79513a30ca8f_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十六条（节选）　县级以上公安机关履行下列消防工作职责：（一）协助维护消防救援现场秩序，开展交通疏导，保护火灾现场；（二）查处职责范围内的消防安全违法及犯罪行为；（三）协助火灾事故调查处理；（四）法律法规规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_a983eb2c3aed_16 : Rule :=
  ⟨"县级以上公安机关履行下列消防工作职责：", .role, ["协助维护消防救援现场秩序，开展交通疏导，保护火灾现场", "查处职责范围内的消防安全违法及犯罪行为", "协助火灾事故调查处理", "法律法规规定的其他消防工作职责"]⟩
theorem rule_a983eb2c3aed_16 (e : Evidence) :
    confirmed check_a983eb2c3aed_16 e = true ↔ e.sameCase = true ∧ e.common check_a983eb2c3aed_16.head = .yes ∧
      (∃ s ∈ check_a983eb2c3aed_16.items, matched check_a983eb2c3aed_16 e s = true) ∧
      (requiresAll check_a983eb2c3aed_16.mode = true → ∀ s ∈ check_a983eb2c3aed_16.items, accounted check_a983eb2c3aed_16 e s = true) :=
  confirmed_iff check_a983eb2c3aed_16 e
set_option maxRecDepth 4096 in
example : tests check_a983eb2c3aed_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第七条（节选）　对下列情形中的涉案财物，经提出机关提出后，由价格认定机构进行价格认定：（一）违纪、职务违法案件；（二）刑事案件；（三）行政处罚、行政征收、行政征用等行政执法案件；（四）行政诉讼、行政复议案件；（五）国家赔偿、国家补偿；（六）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_9667a1721f6c_7 : Rule :=
  ⟨"对下列情形中的涉案财物，经提出机关提出后，由价格认定机构进行价格认定：", .candidate, ["违纪、职务违法案件", "刑事案件", "行政处罚、行政征收、行政征用等行政执法案件", "行政诉讼、行政复议案件", "国家赔偿、国家补偿", "法律、法规规定的其他情形"]⟩
theorem rule_9667a1721f6c_7 (e : Evidence) :
    confirmed check_9667a1721f6c_7 e = true ↔ e.sameCase = true ∧ e.common check_9667a1721f6c_7.head = .yes ∧
      (∃ s ∈ check_9667a1721f6c_7.items, matched check_9667a1721f6c_7 e s = true) ∧
      (requiresAll check_9667a1721f6c_7.mode = true → ∀ s ∈ check_9667a1721f6c_7.items, accounted check_9667a1721f6c_7 e s = true) :=
  confirmed_iff check_9667a1721f6c_7 e
set_option maxRecDepth 4096 in
example : tests check_9667a1721f6c_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第五十二条（节选）　本条例下列用语的含义是：（一）燃气设施是指燃气生产、储运、输配、供应的各种设备及其附属设施和计量装置；（二）燃气工程是指燃气设施和燃气供应站点的新建、改建、扩建工程；（三）燃气器具是指燃气灶具、公用燃气炊事器具、燃气烘烤器具、燃气热水和开水器具、燃气取暖器具、燃气交通运输工具、燃气冷暖机、燃气计量器具、钢瓶及调压器等；（四）燃气燃烧器具是指民用的燃气热水器具、燃气开水器具、燃气灶具、燃气烘烤器具、燃气取暖器具、燃气制冷器具等。
连续编号分项核对·列举事项的分项归属
-/
def check_5a07a741cbbe_52 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["燃气设施是指燃气生产、储运、输配、供应的各种设备及其附属设施和计量装置", "燃气工程是指燃气设施和燃气供应站点的新建、改建、扩建工程", "燃气器具是指燃气灶具、公用燃气炊事器具、燃气烘烤器具、燃气热水和开水器具、燃气取暖器具、燃气交通运输工具、燃气冷暖机、燃气计量器具、钢瓶及调压器等", "燃气燃烧器具是指民用的燃气热水器具、燃气开水器具、燃气灶具、燃气烘烤器具、燃气取暖器具、燃气制冷器具等"]⟩
theorem rule_5a07a741cbbe_52 (e : Evidence) :
    confirmed check_5a07a741cbbe_52 e = true ↔ e.sameCase = true ∧ e.common check_5a07a741cbbe_52.head = .yes ∧
      (∃ s ∈ check_5a07a741cbbe_52.items, matched check_5a07a741cbbe_52 e s = true) ∧
      (requiresAll check_5a07a741cbbe_52.mode = true → ∀ s ∈ check_5a07a741cbbe_52.items, accounted check_5a07a741cbbe_52 e s = true) :=
  confirmed_iff check_5a07a741cbbe_52 e
set_option maxRecDepth 4096 in
example : tests check_5a07a741cbbe_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三条（节选）　本条例所称的爱国卫生工作是指由政府组织、群众参与，旨在改善城乡卫生环境，除害防病，提高全民卫生素质和健康水平的社会卫生活动，包括以下内容：（一）环境卫生、食品和饮水卫生、公共卫生，卫生基础设施建设，创建卫生城镇，卫生村和卫生单位；（二）农村改善饮用水卫生条件、改造厕所和环境综合治理工作；（三）卫生宣传和健康教育工作；（四）以消灭病媒生物为主的除害防病工作；（五）其他与爱国卫生有关的各项工作。
连续编号分项核对·列举事项的分项归属
-/
def check_ac633ebc2004_3 : Rule :=
  ⟨"本条例所称的爱国卫生工作是指由政府组织、群众参与，旨在改善城乡卫生环境，除害防病，提高全民卫生素质和健康水平的社会卫生活动，包括以下内容：", .candidate, ["环境卫生、食品和饮水卫生、公共卫生，卫生基础设施建设，创建卫生城镇，卫生村和卫生单位", "农村改善饮用水卫生条件、改造厕所和环境综合治理工作", "卫生宣传和健康教育工作", "以消灭病媒生物为主的除害防病工作", "其他与爱国卫生有关的各项工作"]⟩
theorem rule_ac633ebc2004_3 (e : Evidence) :
    confirmed check_ac633ebc2004_3 e = true ↔ e.sameCase = true ∧ e.common check_ac633ebc2004_3.head = .yes ∧
      (∃ s ∈ check_ac633ebc2004_3.items, matched check_ac633ebc2004_3 e s = true) ∧
      (requiresAll check_ac633ebc2004_3.mode = true → ∀ s ∈ check_ac633ebc2004_3.items, accounted check_ac633ebc2004_3 e s = true) :=
  confirmed_iff check_ac633ebc2004_3 e
set_option maxRecDepth 4096 in
example : tests check_ac633ebc2004_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十八条（节选）　本条例所称业主还包括：（一）尚未登记取得所有权，但是基于买卖、赠与、拆迁补偿等转移所有权的行为并已经合法占有建筑物专有部分的单位或者个人；（二）因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人；（三）因继承取得建筑物专有部分所有权的个人；（四）因合法建造取得建筑物专有部分所有权的单位或者个人；（五）其他符合法律、法规规定的单位或者个人。
连续编号分项核对·列举事项的分项归属
-/
def check_8fbd45f5ed53_28 : Rule :=
  ⟨"本条例所称业主还包括：", .candidate, ["尚未登记取得所有权，但是基于买卖、赠与、拆迁补偿等转移所有权的行为并已经合法占有建筑物专有部分的单位或者个人", "因人民法院、仲裁机构的生效法律文书取得建筑物专有部分所有权的单位或者个人", "因继承取得建筑物专有部分所有权的个人", "因合法建造取得建筑物专有部分所有权的单位或者个人", "其他符合法律、法规规定的单位或者个人"]⟩
theorem rule_8fbd45f5ed53_28 (e : Evidence) :
    confirmed check_8fbd45f5ed53_28 e = true ↔ e.sameCase = true ∧ e.common check_8fbd45f5ed53_28.head = .yes ∧
      (∃ s ∈ check_8fbd45f5ed53_28.items, matched check_8fbd45f5ed53_28 e s = true) ∧
      (requiresAll check_8fbd45f5ed53_28.mode = true → ∀ s ∈ check_8fbd45f5ed53_28.items, accounted check_8fbd45f5ed53_28 e s = true) :=
  confirmed_iff check_8fbd45f5ed53_28 e
set_option maxRecDepth 4096 in
example : tests check_8fbd45f5ed53_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十四条（节选）　特种设备安全监督管理部门应当对下列特种设备生产、使用单位和检验检测机构进行重点监察：（一）发生安全事故或者违反特种设备安全管理法律、法规和安全、节能技术规范的；（二）学校、幼儿园、车站、客运码头、机场、商场、体育场馆、展览馆、公园等公众聚集场所使用特种设备的；（三）开展大型活动的场所使用特种设备的。
连续编号分项核对·列举事项的分项归属
-/
def check_0d63188a0bfd_34 : Rule :=
  ⟨"特种设备安全监督管理部门应当对下列特种设备生产、使用单位和检验检测机构进行重点监察：", .candidate, ["发生安全事故或者违反特种设备安全管理法律、法规和安全、节能技术规范的", "学校、幼儿园、车站、客运码头、机场、商场、体育场馆、展览馆、公园等公众聚集场所使用特种设备的", "开展大型活动的场所使用特种设备的"]⟩
theorem rule_0d63188a0bfd_34 (e : Evidence) :
    confirmed check_0d63188a0bfd_34 e = true ↔ e.sameCase = true ∧ e.common check_0d63188a0bfd_34.head = .yes ∧
      (∃ s ∈ check_0d63188a0bfd_34.items, matched check_0d63188a0bfd_34 e s = true) ∧
      (requiresAll check_0d63188a0bfd_34.mode = true → ∀ s ∈ check_0d63188a0bfd_34.items, accounted check_0d63188a0bfd_34 e s = true) :=
  confirmed_iff check_0d63188a0bfd_34 e
set_option maxRecDepth 4096 in
example : tests check_0d63188a0bfd_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物采用资源化回收、利用方式处理；（二）厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用或者无害化处理；（三）有害垃圾按照国家和本省有关规定进行无害化处理，其中属于危险废物的，按照危险废物处理；（四）其他垃圾采用焚烧、卫生填埋等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_8c4495325ef9_30 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物采用资源化回收、利用方式处理", "厨余垃圾采用生化处理、脱水后焚烧等方式进行资源化利用或者无害化处理", "有害垃圾按照国家和本省有关规定进行无害化处理，其中属于危险废物的，按照危险废物处理", "其他垃圾采用焚烧、卫生填埋等方式进行无害化处理"]⟩
theorem rule_8c4495325ef9_30 (e : Evidence) :
    confirmed check_8c4495325ef9_30 e = true ↔ e.sameCase = true ∧ e.common check_8c4495325ef9_30.head = .yes ∧
      (∃ s ∈ check_8c4495325ef9_30.items, matched check_8c4495325ef9_30 e s = true) ∧
      (requiresAll check_8c4495325ef9_30.mode = true → ∀ s ∈ check_8c4495325ef9_30.items, accounted check_8c4495325ef9_30 e s = true) :=
  confirmed_iff check_8c4495325ef9_30 e
set_option maxRecDepth 4096 in
example : tests check_8c4495325ef9_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十四条（节选）　本条例所称的窃电，是指以非法占用电能为目的，采用秘密手段实施下列不计或者少计电量的行为：（一）在供电企业的供电设施或者其他用户的用电设施上擅自接线用电；（二）绕越用电计量装置用电；（三）伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印用电；（四）故意损坏用电计量装置用电；（五）故意导致用电计量装置计量不准或者失效用电；（六）使用窃电装置用电；（七）使用非法充值的用电充值卡用电；（八）采用其他方式窃电。
连续编号分项核对·列举事项的分项归属
-/
def check_4fd6db380f87_24 : Rule :=
  ⟨"本条例所称的窃电，是指以非法占用电能为目的，采用秘密手段实施下列不计或者少计电量的行为：", .candidate, ["在供电企业的供电设施或者其他用户的用电设施上擅自接线用电", "绕越用电计量装置用电", "伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印用电", "故意损坏用电计量装置用电", "故意导致用电计量装置计量不准或者失效用电", "使用窃电装置用电", "使用非法充值的用电充值卡用电", "采用其他方式窃电"]⟩
theorem rule_4fd6db380f87_24 (e : Evidence) :
    confirmed check_4fd6db380f87_24 e = true ↔ e.sameCase = true ∧ e.common check_4fd6db380f87_24.head = .yes ∧
      (∃ s ∈ check_4fd6db380f87_24.items, matched check_4fd6db380f87_24 e s = true) ∧
      (requiresAll check_4fd6db380f87_24.mode = true → ∀ s ∈ check_4fd6db380f87_24.items, accounted check_4fd6db380f87_24 e s = true) :=
  confirmed_iff check_4fd6db380f87_24 e
set_option maxRecDepth 4096 in
example : tests check_4fd6db380f87_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第三十条（节选）　有下列情形之一的，供电企业应当在24小时内恢复供电：（一）被中断供电的用户停止窃电行为，并已补交电费及按照合同约定支付了违约金；（二）被中断供电的用户提供了担保；（三）电力行政主管部门对供电企业中断供电做出了恢复供电的决定。
连续编号分项核对·择一事由的触发
-/
def check_4fd6db380f87_30 : Rule :=
  ⟨"有下列情形之一的，供电企业应当在24小时内恢复供电：", .reason, ["被中断供电的用户停止窃电行为，并已补交电费及按照合同约定支付了违约金", "被中断供电的用户提供了担保", "电力行政主管部门对供电企业中断供电做出了恢复供电的决定"]⟩
theorem rule_4fd6db380f87_30 (e : Evidence) :
    confirmed check_4fd6db380f87_30 e = true ↔ e.sameCase = true ∧ e.common check_4fd6db380f87_30.head = .yes ∧
      (∃ s ∈ check_4fd6db380f87_30.items, matched check_4fd6db380f87_30 e s = true) ∧
      (requiresAll check_4fd6db380f87_30.mode = true → ∀ s ∈ check_4fd6db380f87_30.items, accounted check_4fd6db380f87_30 e s = true) :=
  confirmed_iff check_4fd6db380f87_30 e
set_option maxRecDepth 4096 in
example : tests check_4fd6db380f87_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第三十四条（节选）　电力设施和电能保护监察人员依法履行职责时，可以行使下列职权：（一）检查电力设施安全及用户用电情况；（二）要求用电单位提供与用电相关的文件和资料；（三）查阅、复制必要的资料，询问有关人员；（四）采用笔录、录音、照相、录像、检测等方式取得证据；（五）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_4fd6db380f87_34 : Rule :=
  ⟨"电力设施和电能保护监察人员依法履行职责时，可以行使下列职权：", .candidate, ["检查电力设施安全及用户用电情况", "要求用电单位提供与用电相关的文件和资料", "查阅、复制必要的资料，询问有关人员", "采用笔录、录音、照相、录像、检测等方式取得证据", "法律、法规规定的其他职权"]⟩
theorem rule_4fd6db380f87_34 (e : Evidence) :
    confirmed check_4fd6db380f87_34 e = true ↔ e.sameCase = true ∧ e.common check_4fd6db380f87_34.head = .yes ∧
      (∃ s ∈ check_4fd6db380f87_34.items, matched check_4fd6db380f87_34 e s = true) ∧
      (requiresAll check_4fd6db380f87_34.mode = true → ∀ s ∈ check_4fd6db380f87_34.items, accounted check_4fd6db380f87_34 e s = true) :=
  confirmed_iff check_4fd6db380f87_34 e
set_option maxRecDepth 4096 in
example : tests check_4fd6db380f87_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三条（节选）　本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：（一）作品；（二）发明、实用新型、外观设计；（三）商标；（四）地理标志；（五）商业秘密；（六）集成电路布图设计；（七）植物新品种；（八）法律规定的其他客体。
连续编号分项核对·列举事项的分项归属
-/
def check_4c67cd539f8b_3 : Rule :=
  ⟨"本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：", .candidate, ["作品", "发明、实用新型、外观设计", "商标", "地理标志", "商业秘密", "集成电路布图设计", "植物新品种", "法律规定的其他客体"]⟩
theorem rule_4c67cd539f8b_3 (e : Evidence) :
    confirmed check_4c67cd539f8b_3 e = true ↔ e.sameCase = true ∧ e.common check_4c67cd539f8b_3.head = .yes ∧
      (∃ s ∈ check_4c67cd539f8b_3.items, matched check_4c67cd539f8b_3 e s = true) ∧
      (requiresAll check_4c67cd539f8b_3.mode = true → ∀ s ∈ check_4c67cd539f8b_3.items, accounted check_4c67cd539f8b_3 e s = true) :=
  confirmed_iff check_4c67cd539f8b_3 e
set_option maxRecDepth 4096 in
example : tests check_4c67cd539f8b_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十四条（节选）　国家机关、法律法规授权组织应当按照规定在下列工作中查询使用信用信息：（一）实施行政许可、行政检查和重大行政处罚；（二）政府采购、国家投资工程招标投标、国有土地使用权出让、矿业权出让等公共资源交易活动，财政资金和项目支持、科研项目管理等；（三）国家工作人员招录、聘用、调任等；（四）选优评先、表彰奖励等；（五）其他按照规定需要查询使用的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_4f2315f8572f_24 : Rule :=
  ⟨"国家机关、法律法规授权组织应当按照规定在下列工作中查询使用信用信息：", .candidate, ["实施行政许可、行政检查和重大行政处罚", "政府采购、国家投资工程招标投标、国有土地使用权出让、矿业权出让等公共资源交易活动，财政资金和项目支持、科研项目管理等", "国家工作人员招录、聘用、调任等", "选优评先、表彰奖励等", "其他按照规定需要查询使用的情形"]⟩
theorem rule_4f2315f8572f_24 (e : Evidence) :
    confirmed check_4f2315f8572f_24 e = true ↔ e.sameCase = true ∧ e.common check_4f2315f8572f_24.head = .yes ∧
      (∃ s ∈ check_4f2315f8572f_24.items, matched check_4f2315f8572f_24 e s = true) ∧
      (requiresAll check_4f2315f8572f_24.mode = true → ∀ s ∈ check_4f2315f8572f_24.items, accounted check_4f2315f8572f_24 e s = true) :=
  confirmed_iff check_4f2315f8572f_24 e
set_option maxRecDepth 4096 in
example : tests check_4f2315f8572f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十九条（节选）　认定失信行为应当以下列具有法律效力的文书为依据：（一）生效的司法裁判文书；（二）生效的仲裁文书；（三）生效的行政处罚和行政裁决等行政行为决定文书；（四）法律、法规或者国家规定的其他文书。
连续编号分项核对·列举事项的分项归属
-/
def check_4f2315f8572f_29 : Rule :=
  ⟨"认定失信行为应当以下列具有法律效力的文书为依据：", .candidate, ["生效的司法裁判文书", "生效的仲裁文书", "生效的行政处罚和行政裁决等行政行为决定文书", "法律、法规或者国家规定的其他文书"]⟩
theorem rule_4f2315f8572f_29 (e : Evidence) :
    confirmed check_4f2315f8572f_29 e = true ↔ e.sameCase = true ∧ e.common check_4f2315f8572f_29.head = .yes ∧
      (∃ s ∈ check_4f2315f8572f_29.items, matched check_4f2315f8572f_29 e s = true) ∧
      (requiresAll check_4f2315f8572f_29.mode = true → ∀ s ∈ check_4f2315f8572f_29.items, accounted check_4f2315f8572f_29 e s = true) :=
  confirmed_iff check_4f2315f8572f_29 e
set_option maxRecDepth 4096 in
example : tests check_4f2315f8572f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第五十三条（节选）　本条例下列用语的含义：（一）本条例所称法律法规授权组织，是指法律、法规授权的具有管理公共事务职能的组织；（二）本条例所称信用服务机构，是指依法设立，向社会提供信用信息产品和信用管理咨询服务的机构；（三）本条例所称信用记录，是指能够客观反映信用主体信用状况的行为信息；（四）本条例所称信用档案，是指信用记录和信用评价等信用信息的集合；（五）本条例所称公共信用信息报告，是指由信用信息工作机构出具的，记载信用主体公共信用信息，反映信用主体基本信用状况的书面报告；（六）本条例所称信用报告，是指由信用服务机构出具的，记载信用主体信用信息，分析评价信用主体信用状况的书面报告。
连续编号分项核对·列举事项的分项归属
-/
def check_4f2315f8572f_53 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["本条例所称法律法规授权组织，是指法律、法规授权的具有管理公共事务职能的组织", "本条例所称信用服务机构，是指依法设立，向社会提供信用信息产品和信用管理咨询服务的机构", "本条例所称信用记录，是指能够客观反映信用主体信用状况的行为信息", "本条例所称信用档案，是指信用记录和信用评价等信用信息的集合", "本条例所称公共信用信息报告，是指由信用信息工作机构出具的，记载信用主体公共信用信息，反映信用主体基本信用状况的书面报告", "本条例所称信用报告，是指由信用服务机构出具的，记载信用主体信用信息，分析评价信用主体信用状况的书面报告"]⟩
theorem rule_4f2315f8572f_53 (e : Evidence) :
    confirmed check_4f2315f8572f_53 e = true ↔ e.sameCase = true ∧ e.common check_4f2315f8572f_53.head = .yes ∧
      (∃ s ∈ check_4f2315f8572f_53.items, matched check_4f2315f8572f_53 e s = true) ∧
      (requiresAll check_4f2315f8572f_53.mode = true → ∀ s ∈ check_4f2315f8572f_53.items, accounted check_4f2315f8572f_53 e s = true) :=
  confirmed_iff check_4f2315f8572f_53 e
set_option maxRecDepth 4096 in
example : tests check_4f2315f8572f_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第九条（节选）　各级社会治安综合治理委员会负责组织、指导、监督、协调本行政区域内的社会治安综合治理工作，其具体职责是：（一）贯彻执行国家有关社会治安综合治理的法律、法规；（二）部署本行政区域内的社会治安综合治理工作；（三）对本行政区域内的社会治安综合治理目标管理责任制的执行情况进行检查、考核；（四）总结推广社会治安综合治理经验，表彰先进；（五）处理社会治安综合治理的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_ef23a25d815c_9 : Rule :=
  ⟨"各级社会治安综合治理委员会负责组织、指导、监督、协调本行政区域内的社会治安综合治理工作，其具体职责是：", .role, ["贯彻执行国家有关社会治安综合治理的法律、法规", "部署本行政区域内的社会治安综合治理工作", "对本行政区域内的社会治安综合治理目标管理责任制的执行情况进行检查、考核", "总结推广社会治安综合治理经验，表彰先进", "处理社会治安综合治理的其他事项"]⟩
theorem rule_ef23a25d815c_9 (e : Evidence) :
    confirmed check_ef23a25d815c_9 e = true ↔ e.sameCase = true ∧ e.common check_ef23a25d815c_9.head = .yes ∧
      (∃ s ∈ check_ef23a25d815c_9.items, matched check_ef23a25d815c_9 e s = true) ∧
      (requiresAll check_ef23a25d815c_9.mode = true → ∀ s ∈ check_ef23a25d815c_9.items, accounted check_ef23a25d815c_9 e s = true) :=
  confirmed_iff check_ef23a25d815c_9 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三十一条（节选）　在社会治安综合治理工作中，符合下列条件之一的单位或者个人，由人民政府或者社会治安综合治理委员会给予表彰和奖励，有突出贡献的，由人民政府或者主管部门给予立功、晋级或者授予荣誉称号：（一）在社会治安综合治理工作中，落实目标管理责任制，成绩显著的；（二）检举揭发违法犯罪行为或者与违法犯罪行为作斗争，对维护社会秩序和公共安全有功的；（三）预防、制止违法犯罪和治安灾害事故有功的；（四）教育、挽救、改造违法犯罪人员，安置刑满释放人员成绩突出的；（五）疏导、调解民间纠纷，避免重大案（事）件发生，成绩显著的；（六）在社会治安综合治理工作中有其他重大贡献的。
连续编号分项核对·择一事由的触发
-/
def check_ef23a25d815c_31 : Rule :=
  ⟨"在社会治安综合治理工作中，符合下列条件之一的单位或者个人，由人民政府或者社会治安综合治理委员会给予表彰和奖励，有突出贡献的，由人民政府或者主管部门给予立功、晋级或者授予荣誉称号：", .reason, ["在社会治安综合治理工作中，落实目标管理责任制，成绩显著的", "检举揭发违法犯罪行为或者与违法犯罪行为作斗争，对维护社会秩序和公共安全有功的", "预防、制止违法犯罪和治安灾害事故有功的", "教育、挽救、改造违法犯罪人员，安置刑满释放人员成绩突出的", "疏导、调解民间纠纷，避免重大案（事）件发生，成绩显著的", "在社会治安综合治理工作中有其他重大贡献的"]⟩
theorem rule_ef23a25d815c_31 (e : Evidence) :
    confirmed check_ef23a25d815c_31 e = true ↔ e.sameCase = true ∧ e.common check_ef23a25d815c_31.head = .yes ∧
      (∃ s ∈ check_ef23a25d815c_31.items, matched check_ef23a25d815c_31 e s = true) ∧
      (requiresAll check_ef23a25d815c_31.mode = true → ∀ s ∈ check_ef23a25d815c_31.items, accounted check_ef23a25d815c_31 e s = true) :=
  confirmed_iff check_ef23a25d815c_31 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第二十九条（节选）　辅警因公（工）负伤、致残、死亡的，依法享受工伤保险待遇，并依照下列规定享受相关待遇：（一）因与违法犯罪行为作斗争，参与抢救、保护国家财产和人民生命财产以及处置突发事件等情形牺牲的，其遗属参照因公牺牲人民警察遗属享受抚恤待遇；致残的辅警参照伤残人民警察享受抚恤待遇；（二）依法评定为烈士的，其遗属享受《烈士褒扬条例》规定的待遇；（三）烈士家属、因公（工）伤亡辅警及其家属纳入公安机关慰问范围。
连续编号分项核对·列举事项的分项归属
-/
def check_e4fbd3fe73ca_29 : Rule :=
  ⟨"辅警因公（工）负伤、致残、死亡的，依法享受工伤保险待遇，并依照下列规定享受相关待遇：", .candidate, ["因与违法犯罪行为作斗争，参与抢救、保护国家财产和人民生命财产以及处置突发事件等情形牺牲的，其遗属参照因公牺牲人民警察遗属享受抚恤待遇；致残的辅警参照伤残人民警察享受抚恤待遇", "依法评定为烈士的，其遗属享受《烈士褒扬条例》规定的待遇", "烈士家属、因公（工）伤亡辅警及其家属纳入公安机关慰问范围"]⟩
theorem rule_e4fbd3fe73ca_29 (e : Evidence) :
    confirmed check_e4fbd3fe73ca_29 e = true ↔ e.sameCase = true ∧ e.common check_e4fbd3fe73ca_29.head = .yes ∧
      (∃ s ∈ check_e4fbd3fe73ca_29.items, matched check_e4fbd3fe73ca_29 e s = true) ∧
      (requiresAll check_e4fbd3fe73ca_29.mode = true → ∀ s ∈ check_e4fbd3fe73ca_29.items, accounted check_e4fbd3fe73ca_29 e s = true) :=
  confirmed_iff check_e4fbd3fe73ca_29 e
set_option maxRecDepth 4096 in
example : tests check_e4fbd3fe73ca_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门违反本条例规定，有下列情形之一的，由本级人民代表大会常务委员会给予通报，并责令限期改正：（一）违反本级人民代表大会及其常务委员会关于预算、决算、预算调整的决议或者决定的；（二）违反法律、法规和有关规定，调整预算或者举借债务的；（三）未按照规定对本级人民代表大会常务委员会就决算、预算执行、预算调整、审计工作报告、审计查出突出问题整改情况报告、专项审计报告提出的审议意见进行处理的；（四）未按照规定对审计工作报告中提出问题进行整改的；（五）未按照规定编制预算绩效目标、实施预算绩效管理以及预算绩效管理中隐瞒情况、弄虚作假的；（六）项目支出预算的执行未实现绩效目标，并造成重大损失的；（七）未按照规定对预算联网监督中发现问题进行整改的；（八）未依法公开预算相关信息的；（九）未将派出机关(机构)编制的预算纳入设立该派出机关(机构)的人民政府本级预算的;（十）其他违反预算审查监督规定的行为。
连续编号分项核对·择一事由的触发
-/
def check_6fa6cdae210a_56 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，有下列情形之一的，由本级人民代表大会常务委员会给予通报，并责令限期改正：", .reason, ["违反本级人民代表大会及其常务委员会关于预算、决算、预算调整的决议或者决定的", "违反法律、法规和有关规定，调整预算或者举借债务的", "未按照规定对本级人民代表大会常务委员会就决算、预算执行、预算调整、审计工作报告、审计查出突出问题整改情况报告、专项审计报告提出的审议意见进行处理的", "未按照规定对审计工作报告中提出问题进行整改的", "未按照规定编制预算绩效目标、实施预算绩效管理以及预算绩效管理中隐瞒情况、弄虚作假的", "项目支出预算的执行未实现绩效目标，并造成重大损失的", "未按照规定对预算联网监督中发现问题进行整改的", "未依法公开预算相关信息的", "未将派出机关(机构)编制的预算纳入设立该派出机关(机构)的人民政府本级预算的", "其他违反预算审查监督规定的行为"]⟩
theorem rule_6fa6cdae210a_56 (e : Evidence) :
    confirmed check_6fa6cdae210a_56 e = true ↔ e.sameCase = true ∧ e.common check_6fa6cdae210a_56.head = .yes ∧
      (∃ s ∈ check_6fa6cdae210a_56.items, matched check_6fa6cdae210a_56 e s = true) ∧
      (requiresAll check_6fa6cdae210a_56.mode = true → ∀ s ∈ check_6fa6cdae210a_56.items, accounted check_6fa6cdae210a_56 e s = true) :=
  confirmed_iff check_6fa6cdae210a_56 e
set_option maxRecDepth 4096 in
example : tests check_6fa6cdae210a_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
