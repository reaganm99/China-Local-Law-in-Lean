import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二十六条（节选）　乡镇人民代表大会会议举行前，由乡镇的上一次人民代表大会主席团负责下列准备工作：（一）确定会议召开日期，提出会议议程草案；（二）提出主席团成员名单草案；（三）每届乡镇人民代表大会第一次会议举行前提出代表资格审查委员会名单草案；（四）提出预算审查委员会和议案审查委员会名单草案，提请大会预备会议通过；（五）审议乡镇人民代表大会主席团工作报告稿；（六）决定列席会议人员名单；（七）其他应当由主席团准备的事项。
列举事项的分项归属
-/
def check_3763467d367c_26 : Rule :=
  ⟨"乡镇人民代表大会会议举行前，由乡镇的上一次人民代表大会主席团负责下列准备工作：", .candidate, ["确定会议召开日期，提出会议议程草案", "提出主席团成员名单草案", "每届乡镇人民代表大会第一次会议举行前提出代表资格审查委员会名单草案", "提出预算审查委员会和议案审查委员会名单草案，提请大会预备会议通过", "审议乡镇人民代表大会主席团工作报告稿", "决定列席会议人员名单", "其他应当由主席团准备的事项"]⟩
theorem rule_3763467d367c_26 (e : Evidence) :
    confirmed check_3763467d367c_26 e = true ↔ e.sameCase = true ∧ e.common check_3763467d367c_26.head = .yes ∧
      (∃ s ∈ check_3763467d367c_26.items, matched check_3763467d367c_26 e s = true) ∧
      (requiresAll check_3763467d367c_26.mode = true → ∀ s ∈ check_3763467d367c_26.items, accounted check_3763467d367c_26 e s = true) :=
  confirmed_iff check_3763467d367c_26 e
set_option maxRecDepth 4096 in
example : tests check_3763467d367c_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十一条（节选）　乡镇人民政府和街道办事处具体组织实施下列居家社区养老服务工作：（一）组织指导村（居）民委员会、企业事业单位、社会组织和个人参与居家社区养老服务，做好监督管理工作；（二）组织对老年人的健康状况、家庭情况和服务需求等进行调查，将调查结果录入养老服务综合信息平台；（三）组织老年人开展文体娱乐、社会交往、互助养老等活动；（四）在社区推行为老年人服务志愿者登记和激励制度，组织开展为老年人志愿服务活动。
列举事项的分项归属
-/
def check_0fd56186d8c8_11 : Rule :=
  ⟨"乡镇人民政府和街道办事处具体组织实施下列居家社区养老服务工作：", .candidate, ["组织指导村（居）民委员会、企业事业单位、社会组织和个人参与居家社区养老服务，做好监督管理工作", "组织对老年人的健康状况、家庭情况和服务需求等进行调查，将调查结果录入养老服务综合信息平台", "组织老年人开展文体娱乐、社会交往、互助养老等活动", "在社区推行为老年人服务志愿者登记和激励制度，组织开展为老年人志愿服务活动"]⟩
theorem rule_0fd56186d8c8_11 (e : Evidence) :
    confirmed check_0fd56186d8c8_11 e = true ↔ e.sameCase = true ∧ e.common check_0fd56186d8c8_11.head = .yes ∧
      (∃ s ∈ check_0fd56186d8c8_11.items, matched check_0fd56186d8c8_11 e s = true) ∧
      (requiresAll check_0fd56186d8c8_11.mode = true → ∀ s ∈ check_0fd56186d8c8_11.items, accounted check_0fd56186d8c8_11 e s = true) :=
  confirmed_iff check_0fd56186d8c8_11 e
set_option maxRecDepth 4096 in
example : tests check_0fd56186d8c8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第六条（节选）　劳动保障行政部门依法对下列实施劳动合同制度和社会保险制度的情况进行监督检查：（一）用人单位制定直接涉及劳动者切身利益的规章制度及其执行的情况；（二）用人单位与劳动者订立、履行和解除劳动合同或用工书面协议的情况；（三）劳务派遣单位和用工单位遵守劳务派遣相关规定的情况；（四）用人单位遵守国家关于劳动者工作时间和休息休假规定的情况；（五）用人单位支付劳动合同或用工书面协议约定的劳动报酬和执行最低工资标准的情况；（六）用人单位参加各项社会保险和缴纳社会保险费的情况；（七）集体协商劳动报酬、劳动条件等事项以及集体合同制度的建立运行情况；（八）法律、法规规定的其他实施劳动合同制度和社会保险制度的情况。
列举事项的分项归属
-/
def check_5222498be841_6 : Rule :=
  ⟨"劳动保障行政部门依法对下列实施劳动合同制度和社会保险制度的情况进行监督检查：", .candidate, ["用人单位制定直接涉及劳动者切身利益的规章制度及其执行的情况", "用人单位与劳动者订立、履行和解除劳动合同或用工书面协议的情况", "劳务派遣单位和用工单位遵守劳务派遣相关规定的情况", "用人单位遵守国家关于劳动者工作时间和休息休假规定的情况", "用人单位支付劳动合同或用工书面协议约定的劳动报酬和执行最低工资标准的情况", "用人单位参加各项社会保险和缴纳社会保险费的情况", "集体协商劳动报酬、劳动条件等事项以及集体合同制度的建立运行情况", "法律、法规规定的其他实施劳动合同制度和社会保险制度的情况"]⟩
theorem rule_5222498be841_6 (e : Evidence) :
    confirmed check_5222498be841_6 e = true ↔ e.sameCase = true ∧ e.common check_5222498be841_6.head = .yes ∧
      (∃ s ∈ check_5222498be841_6.items, matched check_5222498be841_6 e s = true) ∧
      (requiresAll check_5222498be841_6.mode = true → ∀ s ∈ check_5222498be841_6.items, accounted check_5222498be841_6 e s = true) :=
  confirmed_iff check_5222498be841_6 e
set_option maxRecDepth 4096 in
example : tests check_5222498be841_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十二条（节选）　对预算草案初步方案重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算编制与预算安排贯彻落实党中央重大方针政策和决策部署、省委工作要求情况；是否符合预算法等法律法规规定；是否贯彻落实国家以及本地区国民经济和社会发展的方针政策，收支政策是否切实可行；（三）重点支出和重大项目的预算安排是否适当，绩效目标是否合理；重大投资项目与国民经济和社会发展规划是否衔接；（四）对下级政府的转移支付是否规范、适当；（五）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否统筹衔接；（六）预算安排举借的债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源；（七）审计查出突出问题及整改情况是否作为优化财政资源配置和完善政策的重要参考；（八）绩效评价结果与预算安排和政策调整是否挂钩；（九）加强预算管理、实现预算目标安排的措施是否明确；（十）与预算有关重要事项的说明是否清晰。
列举事项的分项归属
-/
def check_3becb9c2f46d_12 : Rule :=
  ⟨"对预算草案初步方案重点审查下列内容：", .candidate, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算编制与预算安排贯彻落实党中央重大方针政策和决策部署、省委工作要求情况；是否符合预算法等法律法规规定；是否贯彻落实国家以及本地区国民经济和社会发展的方针政策，收支政策是否切实可行", "重点支出和重大项目的预算安排是否适当，绩效目标是否合理；重大投资项目与国民经济和社会发展规划是否衔接", "对下级政府的转移支付是否规范、适当", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否统筹衔接", "预算安排举借的债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源", "审计查出突出问题及整改情况是否作为优化财政资源配置和完善政策的重要参考", "绩效评价结果与预算安排和政策调整是否挂钩", "加强预算管理、实现预算目标安排的措施是否明确", "与预算有关重要事项的说明是否清晰"]⟩
theorem rule_3becb9c2f46d_12 (e : Evidence) :
    confirmed check_3becb9c2f46d_12 e = true ↔ e.sameCase = true ∧ e.common check_3becb9c2f46d_12.head = .yes ∧
      (∃ s ∈ check_3becb9c2f46d_12.items, matched check_3becb9c2f46d_12 e s = true) ∧
      (requiresAll check_3becb9c2f46d_12.mode = true → ∀ s ∈ check_3becb9c2f46d_12.items, accounted check_3becb9c2f46d_12 e s = true) :=
  confirmed_iff check_3becb9c2f46d_12 e
set_option maxRecDepth 4096 in
example : tests check_3becb9c2f46d_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十六条（节选）　下列证据材料经查证属实后，可以作为确定土地权属的依据：（一）人民政府依法颁发的确定土地权属的凭证；（二）人民政府或者主管部门依法批准征收、征用、划拨、出让土地或者以其他方式批准使用土地的文件；（三）县级以上人民政府及有关部门关于组建、合并、分立国有农场的批准文件；（四）国有农场与周边农村集体经济组织签订的用地协议书；（五）土地权属争议双方当事人依法达成的书面协议；（六）人民政府和有关部门、司法机关、仲裁机构处理权属争议的调解书、处理决定书、判决书、裁决书等文书或者附图；（七）地形图、航片、影像资料及其他有关证明文件；（八）法律、法规规定的其他证据。
列举事项的分项归属
-/
def check_21ef2179a007_26 : Rule :=
  ⟨"下列证据材料经查证属实后，可以作为确定土地权属的依据：", .candidate, ["人民政府依法颁发的确定土地权属的凭证", "人民政府或者主管部门依法批准征收、征用、划拨、出让土地或者以其他方式批准使用土地的文件", "县级以上人民政府及有关部门关于组建、合并、分立国有农场的批准文件", "国有农场与周边农村集体经济组织签订的用地协议书", "土地权属争议双方当事人依法达成的书面协议", "人民政府和有关部门、司法机关、仲裁机构处理权属争议的调解书、处理决定书、判决书、裁决书等文书或者附图", "地形图、航片、影像资料及其他有关证明文件", "法律、法规规定的其他证据"]⟩
theorem rule_21ef2179a007_26 (e : Evidence) :
    confirmed check_21ef2179a007_26 e = true ↔ e.sameCase = true ∧ e.common check_21ef2179a007_26.head = .yes ∧
      (∃ s ∈ check_21ef2179a007_26.items, matched check_21ef2179a007_26 e s = true) ∧
      (requiresAll check_21ef2179a007_26.mode = true → ∀ s ∈ check_21ef2179a007_26.items, accounted check_21ef2179a007_26 e s = true) :=
  confirmed_iff check_21ef2179a007_26 e
set_option maxRecDepth 4096 in
example : tests check_21ef2179a007_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第十条（节选）　省、市、县、自治县、市辖区在征兵期间成立征兵工作领导小组，其职责是：(一)贯彻执行国家有关征兵工作的法律、法规和政策；(二)在本级人民政府领导下，组织实施本行政区域内的征兵工作，并进行监督检查；(三)处理本行政区域内征兵工作的重大问题；(四)协调有关部门共同做好征兵工作。
职责清单中适用项目的记录
-/
def check_01ae8465a5f7_10 : Rule :=
  ⟨"省、市、县、自治县、市辖区在征兵期间成立征兵工作领导小组，其职责是：", .role, ["贯彻执行国家有关征兵工作的法律、法规和政策", "在本级人民政府领导下，组织实施本行政区域内的征兵工作，并进行监督检查", "处理本行政区域内征兵工作的重大问题", "协调有关部门共同做好征兵工作"]⟩
theorem rule_01ae8465a5f7_10 (e : Evidence) :
    confirmed check_01ae8465a5f7_10 e = true ↔ e.sameCase = true ∧ e.common check_01ae8465a5f7_10.head = .yes ∧
      (∃ s ∈ check_01ae8465a5f7_10.items, matched check_01ae8465a5f7_10 e s = true) ∧
      (requiresAll check_01ae8465a5f7_10.mode = true → ∀ s ∈ check_01ae8465a5f7_10.items, accounted check_01ae8465a5f7_10 e s = true) :=
  confirmed_iff check_01ae8465a5f7_10 e
set_option maxRecDepth 4096 in
example : tests check_01ae8465a5f7_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十三条（节选）　下列重点生态区域列入生态保护补偿范围：（一）重点生态功能区；（二）国家公园；（三）自然保护区；（四）自然公园；（五）生态保护红线确定的区域；（六）饮用水水源保护区；（七）国家和本省确定的其他重点生态区域。
列举事项的分项归属
-/
def check_edc8d98f497f_13 : Rule :=
  ⟨"下列重点生态区域列入生态保护补偿范围：", .candidate, ["重点生态功能区", "国家公园", "自然保护区", "自然公园", "生态保护红线确定的区域", "饮用水水源保护区", "国家和本省确定的其他重点生态区域"]⟩
theorem rule_edc8d98f497f_13 (e : Evidence) :
    confirmed check_edc8d98f497f_13 e = true ↔ e.sameCase = true ∧ e.common check_edc8d98f497f_13.head = .yes ∧
      (∃ s ∈ check_edc8d98f497f_13.items, matched check_edc8d98f497f_13 e s = true) ∧
      (requiresAll check_edc8d98f497f_13.mode = true → ∀ s ∈ check_edc8d98f497f_13.items, accounted check_edc8d98f497f_13 e s = true) :=
  confirmed_iff check_edc8d98f497f_13 e
set_option maxRecDepth 4096 in
example : tests check_edc8d98f497f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第七条（节选）　经营者必须对其所销售计量器具的质量负责，下列计量器具不得销售：（一）经检定不合格的；（二）无产品合格标识或者伪造、盗用产品合格标识的；（三）无厂名、厂址或者伪造、冒用厂名、厂址的；（四）法律、法规和规章禁止使用或者明令淘汰的；（五）无正规供货发票的。
列举禁令的行为命中
-/
def check_80853f44d315_7 : Rule :=
  ⟨"经营者必须对其所销售计量器具的质量负责，下列计量器具不得销售：", .prohibited, ["经检定不合格的", "无产品合格标识或者伪造、盗用产品合格标识的", "无厂名、厂址或者伪造、冒用厂名、厂址的", "法律、法规和规章禁止使用或者明令淘汰的", "无正规供货发票的"]⟩
theorem rule_80853f44d315_7 (e : Evidence) :
    confirmed check_80853f44d315_7 e = true ↔ e.sameCase = true ∧ e.common check_80853f44d315_7.head = .yes ∧
      (∃ s ∈ check_80853f44d315_7.items, matched check_80853f44d315_7 e s = true) ∧
      (requiresAll check_80853f44d315_7.mode = true → ∀ s ∈ check_80853f44d315_7.items, accounted check_80853f44d315_7 e s = true) :=
  confirmed_iff check_80853f44d315_7 e
set_option maxRecDepth 4096 in
example : tests check_80853f44d315_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第九条（节选）　下列船舶可以办理国际船舶登记：（一）在海南自由贸易港有住所的中国公民所有或者融资租赁、光船租赁的船舶；（二）在海南自由贸易港依法成立的法人所有或者融资租赁、光船租赁的船舶;（三）在海南自由贸易港依法成立的非法人组织所有或者融资租赁、光船租赁的船舶。
列举事项的分项归属
-/
def check_b4a055744cc3_9 : Rule :=
  ⟨"下列船舶可以办理国际船舶登记：", .candidate, ["在海南自由贸易港有住所的中国公民所有或者融资租赁、光船租赁的船舶", "在海南自由贸易港依法成立的法人所有或者融资租赁、光船租赁的船舶", "在海南自由贸易港依法成立的非法人组织所有或者融资租赁、光船租赁的船舶"]⟩
theorem rule_b4a055744cc3_9 (e : Evidence) :
    confirmed check_b4a055744cc3_9 e = true ↔ e.sameCase = true ∧ e.common check_b4a055744cc3_9.head = .yes ∧
      (∃ s ∈ check_b4a055744cc3_9.items, matched check_b4a055744cc3_9 e s = true) ∧
      (requiresAll check_b4a055744cc3_9.mode = true → ∀ s ∈ check_b4a055744cc3_9.items, accounted check_b4a055744cc3_9 e s = true) :=
  confirmed_iff check_b4a055744cc3_9 e
set_option maxRecDepth 4096 in
example : tests check_b4a055744cc3_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
