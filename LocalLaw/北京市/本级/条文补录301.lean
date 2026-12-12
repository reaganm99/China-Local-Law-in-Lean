import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文
第二十七条　老城、三山五园地区、历史文化街区、名镇、名村保护和传统村落保护发展等规划，应当包括下列内容：
（一）保护范围、保护原则；
（二）城乡建设用地面积、国土空间规划用途；
（三）人口容量；
（四）需要保护的建筑物、构筑物和周边历史环境要素；
（五）传统风貌的建筑高度、体量、色彩等控制指标；
（六）建筑的分类保护和整治措施；
（七）保护利用和人居环境改善措施；
（八）实施保护规划的具体措施；
（九）其他应当纳入保护规划的内容。
历史文化街区、名镇、名村和传统村落的保护范围应当包括核心保护范围和建设控制地带。
分项义务 · 「老城、三山五园地区、历史文化街区、名镇、名村保护和传统村落保护发展等规划，应当包括下列内容：」
-/
def check_dfbd274d6aa0_27 := review .obligation 9
theorem rule_dfbd274d6aa0_27 (xs : List Item) :
    check_dfbd274d6aa0_27 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_dfbd274d6aa0_27 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_dfbd274d6aa0_27 (List.replicate 9 .yes) = .clear := by decide
example : check_dfbd274d6aa0_27 (List.replicate 9 .unknown) = .pending := by decide
example : check_dfbd274d6aa0_27 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文
第二条　本市行政区域内专利的保护、促进及相关活动，适用本条例。
地域和事项 · 「本市行政区域内专利的保护、促进及相关活动，适用本条例。」
-/
def domain_a8bf81800eda_2 : Domain := ⟨"北京市", "", "专利的保护、促进及相关活动", false⟩
def check_a8bf81800eda_2 := route domain_a8bf81800eda_2
theorem rule_a8bf81800eda_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8bf81800eda_2 p c fact other = .included ↔ territory domain_a8bf81800eda_2 p c ∧
    fact domain_a8bf81800eda_2.subject = .yes ∧ (domain_a8bf81800eda_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8bf81800eda_2 p c fact other
example : check_a8bf81800eda_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_a8bf81800eda_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8bf81800eda_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文
第三十八条　本市国有企事业单位应当按照规定建立专利管理制度，健全专利管理体系。有下列情形之一的，应当按照有关规定进行专利评估：
（一）以专利作价出资设立企业的；
（二）许可境外企业、其他组织或者个人使用专利权的；
（三）改制、上市、投资、转让、置换、拍卖、偿还债务等涉及专利的；
（四）合并、分立、解散、清算等涉及专利的；
（五）其他需要进行专利评估的。
国家和本市对政府设立的研发机构、高等院校的专利评估另有规定的，从其规定。
列举情形之一 · 「有下列情形之一的，应当按照有关规定进行专利评估：」
-/
def check_a8bf81800eda_38 := review .alternative 5
theorem rule_a8bf81800eda_38 (xs : List Item) :
    check_a8bf81800eda_38 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_a8bf81800eda_38 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_a8bf81800eda_38 (List.replicate 5 .no) = .clear := by decide
example : check_a8bf81800eda_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_a8bf81800eda_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文
第二条　本市行政区域内的中医药医疗、预防保健、科研、教育、文化、产业等活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的中医药医疗、预防保健、科研、教育、文化、产业等活动及其监督管理，适用本条例。」
-/
def domain_45fd5cbb52ca_2 : Domain := ⟨"北京市", "", "的中医药医疗、预防保健、科研、教育、文化、产业等活动及其监督管理", false⟩
def check_45fd5cbb52ca_2 := route domain_45fd5cbb52ca_2
theorem rule_45fd5cbb52ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45fd5cbb52ca_2 p c fact other = .included ↔ territory domain_45fd5cbb52ca_2 p c ∧
    fact domain_45fd5cbb52ca_2.subject = .yes ∧ (domain_45fd5cbb52ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45fd5cbb52ca_2 p c fact other
example : check_45fd5cbb52ca_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_45fd5cbb52ca_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45fd5cbb52ca_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第三十五条　主席团在召集和主持人民代表大会会议期间，履行下列职责：
（一）决定会议日期并向社会公布，将会议时间和主要事项通知代表；
（二）提出会议议程、主席团名单等草案，提请大会预备会议选举或者通过；
（三）决定列席会议人员名单；
（四）听取代表资格审查委员会关于上次人民代表大会会议以来的代表变化情况报告，并在预备会议上报告；
（五）向大会全体会议报告代表建议、批评和意见办理情况；
（六）向大会全体会议报告闭会期间主席团的工作；
（七）向大会提出议案，决定本级人民政府提出的议案提交大会会议审议，决定代表联名提出的议案是否列入大会会议议程，确定提出议案截止时间；
（八）提出选举办法草案，主持选举；
（九）提名乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的候选人；
（十）决定代表联名提出的质询案的处理，将主席团或者代表联名提出的罢免案提请大会审议；
（十一）提出各项决议、决定草案，提请大会审议和表决；
（十二）组织宪法宣誓；
（十三）发布公告向社会公布大会通过的决议、决定、有关报告和选举结果；
（十四）其他工作职责。
分项义务 · 「主席团在召集和主持人民代表大会会议期间，履行下列职责：」
-/
def check_e99c62bae113_35 := review .obligation 14
theorem rule_e99c62bae113_35 (xs : List Item) :
    check_e99c62bae113_35 xs = .unmet ↔ xs.length = 14 ∧ Item.no ∈ xs :=
  finding_iff .obligation 14 xs
example : check_e99c62bae113_35 (.no :: List.replicate 13 .unknown) = .unmet := by decide
example : check_e99c62bae113_35 (List.replicate 14 .yes) = .clear := by decide
example : check_e99c62bae113_35 (List.replicate 14 .unknown) = .pending := by decide
example : check_e99c62bae113_35 (List.replicate 13 .no) = .wrongCount := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第三十六条　主席团在人民代表大会闭会期间，履行下列职责：
（一）聚焦关系经济社会发展和人民群众切身利益、社会普遍关注的问题，制定年度工作计划；
（二）安排代表听取和讨论本级人民政府的专项工作报告，每年不得少于两项；
（三）组织代表在人民代表大会会议召开前就本级预算草案听取选民和社会各界的意见，监督本级预算的执行；
（四）组织代表检查法律、法规的实施情况，监督上级人民代表大会及其常务委员会和本级人民代表大会决议、决定的执行；
（五）组织安排代表对本级人民政府和有关单位的工作进行视察，根据代表的要求联系安排本级或者上级的代表持代表证就地进行视察；
（六）组织代表开展调研；
（七）将代表关于专项工作报告、执法检查的意见建议、视察和专题调研的报告，交由有关机关、组织研究处理，督促其及时向代表反馈；
（八）向上一级人民代表大会常务委员会报送本级人民代表大会通过的决议、决定及其他规范性文件，参照有关规定组织开展对本级人民政府规范性文件的备案审查；
（九）组织代表履职学习培训；
（十）定期组织和协助代表开展联系人民群众的活动，听取和反映人民群众的意见和要求；
（十一）将代表对各方面工作提出的建议、批评和意见交有关机关和组织研究办理并负责答复，加强督促办理；
（十二）记录代表履职情况，建立代表履职档案，定期组织代表向原选区选民报告履职情况，并公示代表基本信息和履职信息；
（十三）建设和管理代表之家、代表联络站、基层立法联系点等平台；
（十四）通过多种方式宣传宪法和法律法规、人民代表大会制度、全过程人民民主实践、代表依法履职和发挥作用的典型事迹；
（十五）其他工作职责。
分项义务 · 「主席团在人民代表大会闭会期间，履行下列职责：」
-/
def check_e99c62bae113_36 := review .obligation 15
theorem rule_e99c62bae113_36 (xs : List Item) :
    check_e99c62bae113_36 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_e99c62bae113_36 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_e99c62bae113_36 (List.replicate 15 .yes) = .clear := by decide
example : check_e99c62bae113_36 (List.replicate 15 .unknown) = .pending := by decide
example : check_e99c62bae113_36 (List.replicate 14 .no) = .wrongCount := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第三十八条　乡、民族乡、镇人民代表大会主席履行下列职责：
（一）召集并主持主席团会议，在人民代表大会闭会期间负责处理主席团的日常工作；
（二）联系本级人民代表大会代表，根据主席团的安排组织代表开展活动；
（三）反映代表和群众对本级人民政府工作的建议、批评和意见；
（四）组织实施主席团决定的事项。
乡、民族乡、镇人民代表大会副主席协助主席工作。
分项义务 · 「乡、民族乡、镇人民代表大会主席履行下列职责：」
-/
def check_e99c62bae113_38 := review .obligation 4
theorem rule_e99c62bae113_38 (xs : List Item) :
    check_e99c62bae113_38 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e99c62bae113_38 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e99c62bae113_38 (List.replicate 4 .yes) = .clear := by decide
example : check_e99c62bae113_38 (List.replicate 4 .unknown) = .pending := by decide
example : check_e99c62bae113_38 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文
第十八条　主席团常务主席履行下列职责：
（一）召集并主持主席团会议；
（二）对属于主席团职权范围内的事项向主席团提出建议，并可以对会议日程安排作必要的调整；
（三）召开代表团团长会议，就议案和有关报告的重大问题听取各代表团的审议意见，进行讨论，并将讨论的情况和意见向主席团报告；
（四）就重大的专门性问题，召集代表团推选的有关代表进行讨论，并将讨论的情况和意见向主席团报告；
（五）根据主席团授权，处理主席团职责范围内的其他事项。
分项义务 · 「主席团常务主席履行下列职责：」
-/
def check_0c0e9e376f6f_18 := review .obligation 5
theorem rule_0c0e9e376f6f_18 (xs : List Item) :
    check_0c0e9e376f6f_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0c0e9e376f6f_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0c0e9e376f6f_18 (List.replicate 5 .yes) = .clear := by decide
example : check_0c0e9e376f6f_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_0c0e9e376f6f_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第十三条　出租住房应当遵守下列规定：
（一）房屋符合国家和本市关于建筑、治安、室内空气质量等安全规定和标准；
（二）具备供水、供电等基本居住条件；
（三）以原规划设计的房间为最小出租单位，不得打隔断改变房屋内部结构；
（四）起居室不得单独出租，厨房、卫生间、阳台、储藏室以及其他非居住空间不得出租用于居住；
（五）人均使用面积和每个房间居住人数符合相关规定；
（六）法律、法规、规章的其他规定。
禁止将违法建设和其他依法不得出租的房屋出租。
分项义务 · 「出租住房应当遵守下列规定：」
-/
def check_22d355d9b812_13 := review .obligation 6
theorem rule_22d355d9b812_13 (xs : List Item) :
    check_22d355d9b812_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_22d355d9b812_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_22d355d9b812_13 (List.replicate 6 .yes) = .clear := by decide
example : check_22d355d9b812_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_22d355d9b812_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第十九条　出租人应当遵守下列规定：
（一）不得向未提供身份证明材料的人出租住房；
（二）依法履行租赁住房及其附属设施安全管理责任，与承租人约定定期检查租赁住房的使用情况；
（三）发现承租人涉嫌利用出租住房从事违法犯罪活动的，及时向公安机关等有关部门报告；
（四）不得采取停止供水、供电、供热、供燃气以及其他故意降低服务标准等方式，或者采取暴力、威胁等非法方式，强迫承租人变更、解除住房租赁合同，提前收回租赁住房；
（五）法律、法规、规章的其他规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_22d355d9b812_19 := review .obligation 5
theorem rule_22d355d9b812_19 (xs : List Item) :
    check_22d355d9b812_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_22d355d9b812_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_22d355d9b812_19 (List.replicate 5 .yes) = .clear := by decide
example : check_22d355d9b812_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_22d355d9b812_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第二十条　承租人应当遵守下列规定：
（一）向出租人提供身份证明材料；
（二）按照约定，配合出租人定期检查租赁住房的使用情况；
（三）按照规划用途、安全合理使用租赁住房及其附属设施；
（四）履行物业使用人义务，遵守物业管理和生活垃圾分类相关规定，遵守小区管理规约；
（五）法律、法规、规章的其他规定。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_22d355d9b812_20 := review .obligation 5
theorem rule_22d355d9b812_20 (xs : List Item) :
    check_22d355d9b812_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_22d355d9b812_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_22d355d9b812_20 (List.replicate 5 .yes) = .clear := by decide
example : check_22d355d9b812_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_22d355d9b812_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文
第二条　本市行政区域内体育设施的规划、建设和使用的管理，适用本条例。
本条例所称体育设施，是指用于开展体育训练、竞赛、教学和社会体育活动的场所及附属设备。
地域和事项 · 「本市行政区域内体育设施的规划、建设和使用的管理，适用本条例。」
-/
def domain_4ef847ad2add_2 : Domain := ⟨"北京市", "", "体育设施的规划、建设和使用的管理", false⟩
def check_4ef847ad2add_2 := route domain_4ef847ad2add_2
theorem rule_4ef847ad2add_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ef847ad2add_2 p c fact other = .included ↔ territory domain_4ef847ad2add_2 p c ∧
    fact domain_4ef847ad2add_2.subject = .yes ∧ (domain_4ef847ad2add_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ef847ad2add_2 p c fact other
example : check_4ef847ad2add_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_4ef847ad2add_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ef847ad2add_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文
第二条　本市行政区域内的科技成果转化及相关活动，适用本条例。
地域和事项 · 「本市行政区域内的科技成果转化及相关活动，适用本条例。」
-/
def domain_832c2986d018_2 : Domain := ⟨"北京市", "", "的科技成果转化及相关活动", false⟩
def check_832c2986d018_2 := route domain_832c2986d018_2
theorem rule_832c2986d018_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_832c2986d018_2 p c fact other = .included ↔ territory domain_832c2986d018_2 p c ∧
    fact domain_832c2986d018_2.subject = .yes ∧ (domain_832c2986d018_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_832c2986d018_2 p c fact other
example : check_832c2986d018_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_832c2986d018_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_832c2986d018_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文
第十七条　机关、单位使用计算机、存储介质、打印机、传真机、复印机、扫描仪、照相机、摄像机、移动终端等办公信息设备，应当遵守下列规定：
（一）严格区分涉密信息设备和非涉密信息设备，实行分类管理；
（二）涉密信息设备应当符合国家保密规定和标准要求，由机关、单位统一采购、登记、标识、配备；
（三）不得将涉密信息设备接入互联网以及其他公共信息网络；
（四）不得使用非涉密信息设备存储、处理、传输国家秘密信息；
（五）不得在涉密计算机和非涉密计算机之间交叉使用存储介质；
（六）国家规定的其他保密要求。
分项义务 · 「机关、单位使用计算机、存储介质、打印机、传真机、复印机、扫描仪、照相机、摄像机、移动终端等办公信息设备，应当遵守下列规定：」
-/
def check_b82d056c48b1_17 := review .obligation 6
theorem rule_b82d056c48b1_17 (xs : List Item) :
    check_b82d056c48b1_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b82d056c48b1_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b82d056c48b1_17 (List.replicate 6 .yes) = .clear := by decide
example : check_b82d056c48b1_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_b82d056c48b1_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第五条　本市信访工作应当遵循下列原则：
（一）属地管理、分级负责，谁主管、谁负责；
（二）依法、及时、就地解决问题与疏导教育相结合；
（三）有关的国家机关、基层组织、社会团体、企业事业单位相互配合；
（四）方便信访人。
分项义务 · 「本市信访工作应当遵循下列原则：」
-/
def check_dc11849470fc_5 := review .obligation 4
theorem rule_dc11849470fc_5 (xs : List Item) :
    check_dc11849470fc_5 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dc11849470fc_5 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dc11849470fc_5 (List.replicate 4 .yes) = .clear := by decide
example : check_dc11849470fc_5 (List.replicate 4 .unknown) = .pending := by decide
example : check_dc11849470fc_5 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第十七条　信访人在信访活动中应当依法履行下列义务：
（一）遵守法律、法规，尊重社会公德，自觉维护社会公共秩序和信访秩序，不得损害国家、社会、集体的利益和其他公民的合法权利；
（二）提出的信访请求客观真实，不得歪曲、捏造事实，不得诬告、陷害他人；
（三）依照法律、法规规定的方式和程序进行信访活动；
（四）履行符合法律、法规、规章、政策的处理决定；
（五）法律、法规规定的其他义务。
分项义务 · 「信访人在信访活动中应当依法履行下列义务：」
-/
def check_dc11849470fc_17 := review .obligation 5
theorem rule_dc11849470fc_17 (xs : List Item) :
    check_dc11849470fc_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dc11849470fc_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dc11849470fc_17 (List.replicate 5 .yes) = .clear := by decide
example : check_dc11849470fc_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_dc11849470fc_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第十九条　信访工作机构履行下列职责：
（一）处理信访请求；
（二）办理信访事项；
（三）协调、督促检查信访请求的处理和信访事项办理意见的落实，提出改进工作、追究责任的建议；
（四）提供与信访人提出的信访请求有关的咨询服务；
（五）研究、分析信访情况，开展调查研究，及时向有关国家机关提出完善政策和改进工作的建议；
（六）指导、督促、检查下级国家机关的信访工作，总结交流信访工作经验；
（七）宣传有关法律、法规、政策，引导信访人依法信访；
（八）其他依法应当履行的职责。
分项义务 · 「信访工作机构履行下列职责：」
-/
def check_dc11849470fc_19 := review .obligation 8
theorem rule_dc11849470fc_19 (xs : List Item) :
    check_dc11849470fc_19 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_dc11849470fc_19 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_dc11849470fc_19 (List.replicate 8 .yes) = .clear := by decide
example : check_dc11849470fc_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_dc11849470fc_19 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文
第四十三条　信访事项答复意见应当包括下列事项：
（一）信访人的投诉请求；
（二）对基本事实的认定；
（三）依据的法律、法规、规章及其他有关规定；
（四）对信访事项的处理意见；
（五）信访人不服答复意见寻求救济的法定途径和期限。
分项义务 · 「信访事项答复意见应当包括下列事项：」
-/
def check_dc11849470fc_43 := review .obligation 5
theorem rule_dc11849470fc_43 (xs : List Item) :
    check_dc11849470fc_43 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dc11849470fc_43 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dc11849470fc_43 (List.replicate 5 .yes) = .clear := by decide
example : check_dc11849470fc_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_dc11849470fc_43 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文
第十三条　乡镇人民政府、街道办事处应当统筹本辖区内的全民健身工作，履行下列职责：
（一）根据市、区人民政府的工作部署和本辖区公民健身需求，制定并落实本辖区全民健身工作的年度计划；
（二）统筹利用经费、场地设施等全民健身资源，建立相应的管理制度，为全民健身提供服务；
（三）健全全民健身工作协调机制，吸收辖区内单位、健身社会组织、健身团队的负责人参与建立本辖区的综合性健身社会组织，支持综合性健身社会组织为辖区内开展全民健身活动提供指导和帮助；
（四）主导健全辖区内全民健身的公共治理体制，整合利用辖区内场地设施资源，组织开展全民健身活动，有条件的，可以举办群众性健身赛事；
（五）指导、支持居民委员会、村民委员会组织开展全民健身活动，推动体育生活化社区建设。
分项义务 · 「乡镇人民政府、街道办事处应当统筹本辖区内的全民健身工作，履行下列职责：」
-/
def check_a0ef8dd9b933_13 := review .obligation 5
theorem rule_a0ef8dd9b933_13 (xs : List Item) :
    check_a0ef8dd9b933_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a0ef8dd9b933_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a0ef8dd9b933_13 (List.replicate 5 .yes) = .clear := by decide
example : check_a0ef8dd9b933_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_a0ef8dd9b933_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文
第十四条　市、区体育行政部门应当履行下列职责：
（一）组织、实施本级人民政府制定的有关全民健身的规划、计划；
（二）根据全民健身活动的特点和规律，推进本行政区域内全民健身公共治理体制建设，指导本级综合的和专项的健身社会组织履行服务全民健身的责任，培育并支持基层的健身社会组织和健身团队发展；
（三）监督公共体育设施的运营；
（四）组织或者指导健身社会组织举办全民健身体育节、运动会等活动；
（五）进行科学健身指导，组织实施公民体质监测，组织实施国家体育锻炼标准；
（六）管理、培训、评定社会体育指导员，组织社会力量开展全民健身志愿服务活动；
（七）通过购买服务等方式，支持健身社会组织开展全民健身活动；
（八）按照国家和本市规定，将一定比例的体育彩票公益金用于发展全民健身事业。
分项义务 · 「市、区体育行政部门应当履行下列职责：」
-/
def check_a0ef8dd9b933_14 := review .obligation 8
theorem rule_a0ef8dd9b933_14 (xs : List Item) :
    check_a0ef8dd9b933_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a0ef8dd9b933_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a0ef8dd9b933_14 (List.replicate 8 .yes) = .clear := by decide
example : check_a0ef8dd9b933_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_a0ef8dd9b933_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文
第二条　本市行政区域内公共文化服务及其保障活动，适用本条例。
本条例所称公共文化服务，是指由政府主导、社会力量参与，以满足公民基本文化需求为主要目的而提供的公共文化设施、文化产品、文化活动以及其他相关服务。
地域和事项 · 「本市行政区域内公共文化服务及其保障活动，适用本条例。」
-/
def domain_70b7445c1a91_2 : Domain := ⟨"北京市", "", "公共文化服务及其保障活动", false⟩
def check_70b7445c1a91_2 := route domain_70b7445c1a91_2
theorem rule_70b7445c1a91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70b7445c1a91_2 p c fact other = .included ↔ territory domain_70b7445c1a91_2 p c ∧
    fact domain_70b7445c1a91_2.subject = .yes ∧ (domain_70b7445c1a91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70b7445c1a91_2 p c fact other
example : check_70b7445c1a91_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_70b7445c1a91_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70b7445c1a91_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第三十四条　公园管理机构应当履行下列职责：
（一）依据规划进行建设；
（二）建立健全公园管理的各项制度；
（三）根据需要可以依法制定游园须知；
（四）保持园内设备、设施完好，加强安全管理，维护公园的正常游览秩序；
（五）依法管理、保护公园的财产和景观，对破坏公园财产及景观的行为有权制止，并要求赔偿或者补偿；
（六）按照价格主管部门批准的项目、标准收费；
（七）园林绿化部门规定的其他职责。
分项义务 · 「公园管理机构应当履行下列职责：」
-/
def check_ddf273c16e37_34 := review .obligation 7
theorem rule_ddf273c16e37_34 (xs : List Item) :
    check_ddf273c16e37_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ddf273c16e37_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ddf273c16e37_34 (List.replicate 7 .yes) = .clear := by decide
example : check_ddf273c16e37_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_ddf273c16e37_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文
第三十六条　公园园容应当符合下列要求：
（一）清新、整洁、美观；
（二）绿化植被长势良好；
（三）建筑物、构筑物外观完好；
（四）设施完好；
（五）水体清洁，符合观赏标准，并保持一定水位；
（六）无外露垃圾，无积水、无污物、无痰迹及烟头。
分项义务 · 「公园园容应当符合下列要求：」
-/
def check_ddf273c16e37_36 := review .obligation 6
theorem rule_ddf273c16e37_36 (xs : List Item) :
    check_ddf273c16e37_36 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ddf273c16e37_36 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ddf273c16e37_36 (List.replicate 6 .yes) = .clear := by decide
example : check_ddf273c16e37_36 (List.replicate 6 .unknown) = .pending := by decide
example : check_ddf273c16e37_36 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第二条　本条例适用于本市行政区域内公路的规划、建设、养护、收费、使用以及其他相关管理活动。
本条例所称公路，包括公路桥梁、隧道和涵洞。按其在公路路网中的地位分为国道、市道、县道、乡道和村道。
地域和事项 · 「本条例适用于本市行政区域内公路的规划、建设、养护、收费、使用以及其他相关管理活动。」
-/
def domain_45c91a7b44e6_2 : Domain := ⟨"北京市", "", "公路的规划、建设、养护、收费、使用以及其他相关管理活动", false⟩
def check_45c91a7b44e6_2 := route domain_45c91a7b44e6_2
theorem rule_45c91a7b44e6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45c91a7b44e6_2 p c fact other = .included ↔ territory domain_45c91a7b44e6_2 p c ∧
    fact domain_45c91a7b44e6_2.subject = .yes ∧ (domain_45c91a7b44e6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45c91a7b44e6_2 p c fact other
example : check_45c91a7b44e6_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_45c91a7b44e6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45c91a7b44e6_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第三十二条　在公路及公路用地范围内不得从事下列行为：
（一）破坏、损坏、污染公路及公路附属设施；
（二）擅自移动、涂改、遮挡公路附属设施；
（三）设置障碍、打场晒粮、堆放物品、倾倒垃圾、抛撒遗撒或焚烧物品、放养牲畜；
（四）挖沟引水或利用边沟排放污物；
（五）在公路上试刹车；
（六）从事修车、洗车、摆摊设点等服务；
（七）在市公路管理机构设定的场所以外从事加水降温等活动；
（八）法律、法规和规章禁止的其他行为。
分项禁止 · 「在公路及公路用地范围内不得从事下列行为：」
-/
def check_45c91a7b44e6_32 := review .prohibition 8
theorem rule_45c91a7b44e6_32 (xs : List Item) :
    check_45c91a7b44e6_32 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_45c91a7b44e6_32 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_45c91a7b44e6_32 (List.replicate 8 .no) = .clear := by decide
example : check_45c91a7b44e6_32 (List.replicate 8 .unknown) = .pending := by decide
example : check_45c91a7b44e6_32 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第三十七条　公路监督检查人员进行监督检查时，应当遵守下列规定：
（一）佩戴标志；
（二）持证上岗；
（三）按照规定着装；
（四）严格执行法定程序。
公路监督检查的专用车辆，应当按照国家有关规定设置标志和示警灯。
分项义务 · 「公路监督检查人员进行监督检查时，应当遵守下列规定：」
-/
def check_45c91a7b44e6_37 := review .obligation 4
theorem rule_45c91a7b44e6_37 (xs : List Item) :
    check_45c91a7b44e6_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_45c91a7b44e6_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_45c91a7b44e6_37 (List.replicate 4 .yes) = .clear := by decide
example : check_45c91a7b44e6_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_45c91a7b44e6_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第四十二条　收费公路经营管理者应当遵守下列规定：
（一）按照规定的收费标准和收费方式收取车辆通行费；
（二）按照规定开具收费票据；
（三）按照公示规范设置公示牌；
（四）及时提示路况、通行和预警信息；
（五）按照标准规范，加强服务区的建设和管理。
遇有交通流量过大影响车辆通行的情形时，收费公路经营管理者应当及时采取提高车辆通行效率的措施。
分项义务 · 「收费公路经营管理者应当遵守下列规定：」
-/
def check_45c91a7b44e6_42 := review .obligation 5
theorem rule_45c91a7b44e6_42 (xs : List Item) :
    check_45c91a7b44e6_42 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_45c91a7b44e6_42 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_45c91a7b44e6_42 (List.replicate 5 .yes) = .clear := by decide
example : check_45c91a7b44e6_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_45c91a7b44e6_42 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文
第十七条　养犬人应当遵守下列规定：
（一）不得携犬进入市场、商店、商业街区、饭店、公园、公共绿地、学校、医院、展览馆、影剧院、体育场馆、社区公共健身场所、游乐场、候车室等公共场所；
（二）不得携犬乘坐除小型出租汽车以外的公共交通工具；携犬乘坐小型出租汽车时，应当征得驾驶员同意，并为犬戴嘴套，或者将犬装入犬袋、犬笼，或者怀抱；
（三）携犬乘坐电梯的，应当避开乘坐电梯的高峰时间，并为犬戴嘴套，或者将犬装入犬袋、犬笼；居民委员会、村民委员会、业主委员会可以根据实际情况确定禁止携犬乘坐电梯的具体时间；
（四）携犬出户时，应当对犬束犬链，由成年人牵领，携犬人应当携带养犬登记证，并应当避让老年人、残疾人、孕妇和儿童；
（五）对烈性犬、大型犬实行拴养或者圈养，不得出户遛犬；因登记、年检、免疫、诊疗等出户的，应当将犬装入犬笼或者为犬戴嘴套、束犬链，由成年人牵领；
（六）携犬出户时，对犬在户外排泄的粪便，携犬人应当立即清除；
（七）养犬不得干扰他人正常生活；犬吠影响他人休息时，养犬人应当采取有效措施予以制止；
（八）定期为犬注射预防狂犬病疫苗；
（九）不得虐待、遗弃所养犬；
（十）严格履行养犬义务保证书规定的其他义务。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_c6ae6edc5ea8_17 := review .obligation 10
theorem rule_c6ae6edc5ea8_17 (xs : List Item) :
    check_c6ae6edc5ea8_17 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c6ae6edc5ea8_17 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c6ae6edc5ea8_17 (List.replicate 10 .yes) = .clear := by decide
example : check_c6ae6edc5ea8_17 (List.replicate 10 .unknown) = .pending := by decide
example : check_c6ae6edc5ea8_17 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文
第二十一条　养殖、销售犬类的单位和个人，应当遵守下列规定：
（一）对养殖的犬应当进行犬类狂犬病的预防接种，经预防接种后，由动物防疫监督机构出具动物健康免疫证；
（二）销售的犬有动物健康免疫证和检疫证明；
（三）不得将养殖的犬带出饲养场地。
分项义务 · 「养殖、销售犬类的单位和个人，应当遵守下列规定：」
-/
def check_c6ae6edc5ea8_21 := review .obligation 3
theorem rule_c6ae6edc5ea8_21 (xs : List Item) :
    check_c6ae6edc5ea8_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c6ae6edc5ea8_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c6ae6edc5ea8_21 (List.replicate 3 .yes) = .clear := by decide
example : check_c6ae6edc5ea8_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6ae6edc5ea8_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文
第二条　本条例适用于本市行政区域内的养老服务和有关的规划建设、保障促进、监督管理等。
地域和事项 · 「本条例适用于本市行政区域内的养老服务和有关的规划建设、保障促进、监督管理等。」
-/
def domain_a5d1e412c3da_2 : Domain := ⟨"北京市", "", "的养老服务和有关的规划建设、保障促进、监督管理等", false⟩
def check_a5d1e412c3da_2 := route domain_a5d1e412c3da_2
theorem rule_a5d1e412c3da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a5d1e412c3da_2 p c fact other = .included ↔ territory domain_a5d1e412c3da_2 p c ∧
    fact domain_a5d1e412c3da_2.subject = .yes ∧ (domain_a5d1e412c3da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a5d1e412c3da_2 p c fact other
example : check_a5d1e412c3da_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_a5d1e412c3da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a5d1e412c3da_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第二条　本条例适用于本市行政区域内乡、镇合作经济联合社或者村经济合作社及其社员共同投资，并可依法吸纳其他投资，按照本条例设立的农村股份合作企业。
地域和事项 · 「本条例适用于本市行政区域内乡、镇合作经济联合社或者村经济合作社及其社员共同投资，并可依法吸纳其他投资，按照本条例设立的农村股份合作企业。」
-/
def domain_60370634f57d_2 : Domain := ⟨"北京市", "", "乡、镇合作经济联合社或者村经济合作社及其社员共同投资，并可依法吸纳其他投资，按照本条例设立的农村股份合作企业", false⟩
def check_60370634f57d_2 := route domain_60370634f57d_2
theorem rule_60370634f57d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_60370634f57d_2 p c fact other = .included ↔ territory domain_60370634f57d_2 p c ∧
    fact domain_60370634f57d_2.subject = .yes ∧ (domain_60370634f57d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_60370634f57d_2 p c fact other
example : check_60370634f57d_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_60370634f57d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_60370634f57d_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十九条　有下列情形之一的，不得担任企业的理事长、理事、监事、经理：
（一）无民事行为能力或者限制民事行为能力；
（二）因犯有贪污、贿赂、侵占财产、挪用财产罪或者破坏社会主义市场经济秩序罪，被判处刑罚，执行期满未逾五年，或者因犯罪被剥夺政治权利，执行期满未逾五年；
（三）担任因经营不善破产清算的公司、企业的董事或者厂长、经理，并对该公司、企业的破产负有个人责任的，自该公司、企业破产清算完结之日起未逾三年；
（四）担任因违法被吊销营业执照的公司、企业的法定代表人，并负有个人责任的，自该公司、企业被吊销营业执照之日起未逾三年；
（五）个人所负数额较大的债务到期尚未清偿。
企业违反前款规定选举、委派理事长、理事、监事或者聘任经理的，该选举、委派或者聘任无效。
列举情形之一 · 「有下列情形之一的，不得担任企业的理事长、理事、监事、经理：」
-/
def check_60370634f57d_39 := review .alternative 5
theorem rule_60370634f57d_39 (xs : List Item) :
    check_60370634f57d_39 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_60370634f57d_39 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_60370634f57d_39 (List.replicate 5 .no) = .clear := by decide
example : check_60370634f57d_39 (List.replicate 5 .unknown) = .pending := by decide
example : check_60370634f57d_39 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第十二条　出租汽车营运车辆应当符合下列要求：
（一）经公安、公安交通管理机关检验合格；
（二）符合本市规定的车型、车身颜色、车身装饰和使用年限；
（三）按照规定安装出租汽车标志灯、安全防护装置和计价器；
（四）按照规定在车辆前风挡玻璃右侧上方张贴营运证，在车内规定位置张贴车辆收费标准，并具有空车待租标志和停运标志；
（五）旅游客运汽车在车内规定位置放置旅游准运证、旅游通行证等营运证件；在车内明显位置张贴旅游客运说明；
（六）车辆整洁。
分项义务 · 「出租汽车营运车辆应当符合下列要求：」
-/
def check_c78ade3f8e20_12 := review .obligation 6
theorem rule_c78ade3f8e20_12 (xs : List Item) :
    check_c78ade3f8e20_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c78ade3f8e20_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_12 (List.replicate 6 .yes) = .clear := by decide
example : check_c78ade3f8e20_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_c78ade3f8e20_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第十三条　出租汽车经营者应当遵守下列规定：
（一）遵守法律、法规和规章，接受交通行政主管部门和工商行政、税务、物价、劳动、公安、公安交通、技术监督等管理机关的监督检查；
（二）执行物价管理机关制定的收费标准，使用经税务机关监制的专用收费凭证，不得擅自改变收费标准或者使用其他收费凭证；
（三）制定服务标准、规程和驾驶员、乘务员守则以及车辆检修、安全行车、治安保卫等规章制度；
（四）依法与驾驶员签订劳动合同、承包合同，明确双方权利义务；
（五）建立实施治安保卫责任制，对从业人员进行法制教育，建立学习和业务培训制度；
（六）对乘客提出的服务质量问题及时调查处理，并应当自乘客提出之日起10天内作出答复；
（七）执行交通行政主管部门协调营运业务的措施；
（八）法定代表人和管理人员按照规定参加市交通行政主管部门组织的培训，经培训合格后方可上岗；
（九）按照规定期限和要求向交通行政主管部门如实报送营运报表及其他营运资料，接受交通行政主管部门对营运资料和票证的查阅；
（十）不得使用无营运资格证件、被暂扣营运资格证件的驾驶员或者非本单位的驾驶员驾驶车辆营运；
（十一）不得擅自在出租汽车内或者在车身上张贴、设置商业性广告。
分项义务 · 「出租汽车经营者应当遵守下列规定：」
-/
def check_c78ade3f8e20_13 := review .obligation 11
theorem rule_c78ade3f8e20_13 (xs : List Item) :
    check_c78ade3f8e20_13 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_c78ade3f8e20_13 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_13 (List.replicate 11 .yes) = .clear := by decide
example : check_c78ade3f8e20_13 (List.replicate 11 .unknown) = .pending := by decide
example : check_c78ade3f8e20_13 (List.replicate 10 .no) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第十四条　旅游客运汽车经营者及其从业人员还应当遵守下列规定：
（一）在售票地点公布发车地点、时间和行驶路线；
（二）因故变更发车地点、时间和行驶路线的，应当提前通知乘客，允许乘客退票；
（三）旅游高峰期间，按照规定向公安交通管理机关申领旅游景点通行证；
（四）乘务员具有相应的旅游客运服务知识，向乘客提供相应的旅游客运服务；
（五）不得流动揽客；
（六）不得强行为乘客代买旅游景点门票或者参观券；
（七）不得擅自将旅游客运业务转让其他单位或者个人经营；
（八）不得违反乘客意愿强行将乘客载至旅游景点、旅馆、饭店、商店等处参观、住宿、用餐、购物；
（九）不得索取、收受回扣；
（十）从事涉外旅游的，应当遵守国家和本市的有关规定。
分项义务 · 「旅游客运汽车经营者及其从业人员还应当遵守下列规定：」
-/
def check_c78ade3f8e20_14 := review .obligation 10
theorem rule_c78ade3f8e20_14 (xs : List Item) :
    check_c78ade3f8e20_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_c78ade3f8e20_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_14 (List.replicate 10 .yes) = .clear := by decide
example : check_c78ade3f8e20_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_c78ade3f8e20_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第十七条　乘客在乘坐出租汽车时应当遵守下列规定：
（一）文明乘车，不得损坏车内设施，维护车内清洁卫生；
（二）按照计价器显示的金额交付乘车费用或者按照规定购买车票，不与驾驶员议价；
（三）不向驾驶员提出违反出租汽车管理、道路交通管理、治安管理的要求；
（四）不在车内进行违法活动。
分项义务 · 「乘客在乘坐出租汽车时应当遵守下列规定：」
-/
def check_c78ade3f8e20_17 := review .obligation 4
theorem rule_c78ade3f8e20_17 (xs : List Item) :
    check_c78ade3f8e20_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c78ade3f8e20_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_17 (List.replicate 4 .yes) = .clear := by decide
example : check_c78ade3f8e20_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_c78ade3f8e20_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第二十二条　设立出租汽车营业站的单位应当遵守下列规定：
（一）建立管理责任制度，维护营运秩序，保障乘客用车，制止和纠正扰乱营业站管理秩序的行为；
（二）所设的车站对所有出租汽车和乘客开放，做到公正调派车辆；
（三）对调度员进行法制教育、职业道德教育和业务培训；
（四）发生重大或者紧急情况时，应当妥善处理并及时向交通行政主管部门及有关部门报告；
（五）接受交通行政主管部门的监督和指导。
分项义务 · 「设立出租汽车营业站的单位应当遵守下列规定：」
-/
def check_c78ade3f8e20_22 := review .obligation 5
theorem rule_c78ade3f8e20_22 (xs : List Item) :
    check_c78ade3f8e20_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c78ade3f8e20_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_22 (List.replicate 5 .yes) = .clear := by decide
example : check_c78ade3f8e20_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_c78ade3f8e20_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第二十三条　出租汽车营业站调度员应当遵守下列规定：
（一）经市交通行政主管部门考核并取得调度员证件后持证上岗；
（二）服饰整洁、文明礼貌、服务规范；
（三）按序派车，做好派车记录；
（四）维护营业站秩序，对出租汽车驾驶员扰乱营运秩序的行为进行制止和纠正；
（五）对出本市或者夜间到远郊区、县营运的出租汽车进行登记；
（六）发现违法犯罪活动或者违法犯罪嫌疑人，应当及时向公安机关报告；
（七）不得为出租汽车驾驶员私揽业务或者利用职务牟取私利。
分项义务 · 「出租汽车营业站调度员应当遵守下列规定：」
-/
def check_c78ade3f8e20_23 := review .obligation 7
theorem rule_c78ade3f8e20_23 (xs : List Item) :
    check_c78ade3f8e20_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c78ade3f8e20_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c78ade3f8e20_23 (List.replicate 7 .yes) = .clear := by decide
example : check_c78ade3f8e20_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_c78ade3f8e20_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第二条　本规定适用于本市行政区域内各级各类医院的安全秩序管理工作。
地域和事项 · 「本规定适用于本市行政区域内各级各类医院的安全秩序管理工作。」
-/
def domain_407049c81aa3_2 : Domain := ⟨"北京市", "", "各级各类医院的安全秩序管理工作", false⟩
def check_407049c81aa3_2 := route domain_407049c81aa3_2
theorem rule_407049c81aa3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_407049c81aa3_2 p c fact other = .included ↔ territory domain_407049c81aa3_2 p c ∧
    fact domain_407049c81aa3_2.subject = .yes ∧ (domain_407049c81aa3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_407049c81aa3_2 p c fact other
example : check_407049c81aa3_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_407049c81aa3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_407049c81aa3_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第六条　卫生健康部门应当履行下列职责：
（一）完善医疗卫生服务措施，提高医疗服务质量，指导、监督医院预防和妥善处置医疗纠纷；
（二）制定医院安全秩序管理工作规范，建立健全医院安全秩序管理考核评价机制，开展医院安全秩序管理工作检查；
（三）指导、监督医院制定安全保卫、风险管理制度和应急预案，开展安全教育培训和应急处置演练；
（四）会同有关部门及时处理涉医投诉举报，组织、指导医院处置重大涉医安全事件，及时发布信息。
分项义务 · 「卫生健康部门应当履行下列职责：」
-/
def check_407049c81aa3_6 := review .obligation 4
theorem rule_407049c81aa3_6 (xs : List Item) :
    check_407049c81aa3_6 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_407049c81aa3_6 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_407049c81aa3_6 (List.replicate 4 .yes) = .clear := by decide
example : check_407049c81aa3_6 (List.replicate 4 .unknown) = .pending := by decide
example : check_407049c81aa3_6 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第七条　公安机关应当履行下列职责：
（一）指导医院制定内部安全保卫制度，督促医院落实治安防范措施；
（二）检查、指导医院人防、物防、技防建设和安全检查工作；
（三）组织开展对医院的日常巡逻防控，对涉医违法犯罪行为及时出警、快速处置、依法惩治。
市公安机关会同市卫生健康部门制定并公布医院禁止、限制携带物品名录。
分项义务 · 「公安机关应当履行下列职责：」
-/
def check_407049c81aa3_7 := review .obligation 3
theorem rule_407049c81aa3_7 (xs : List Item) :
    check_407049c81aa3_7 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_407049c81aa3_7 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_407049c81aa3_7 (List.replicate 3 .yes) = .clear := by decide
example : check_407049c81aa3_7 (List.replicate 3 .unknown) = .pending := by decide
example : check_407049c81aa3_7 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第八条　医院举办者应当履行下列职责：
（一）加强医院安全防范设施建设投入，为医院安全秩序管理提供必要保障，监督、检查医院落实安全管理措施，消除和减少医院安全秩序隐患；
（二）督促医院开展安全教育培训，提高应急处置和风险防范能力；
（三）协助有关部门处置重大涉医安全事件。
分项义务 · 「医院举办者应当履行下列职责：」
-/
def check_407049c81aa3_8 := review .obligation 3
theorem rule_407049c81aa3_8 (xs : List Item) :
    check_407049c81aa3_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_407049c81aa3_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_407049c81aa3_8 (List.replicate 3 .yes) = .clear := by decide
example : check_407049c81aa3_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_407049c81aa3_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文
第九条　医院应当履行下列职责：
（一）推行实名就诊和非急诊预约挂号，改善诊疗环境，提升就诊体验，提高医疗服务质量；
（二）建立健全医院安全管理制度，完善涉医安全事件分级处置机制和预案，组织开展应急处置演练；
（三）建立医务人员安全防范制度，加强对医务人员的教育培训和管理，提高医务人员的职业道德、业务素质、医疗服务水平，增强医务人员自身安全防范意识和能力；
（四）建立医疗纠纷风险评估制度，定期对医疗纠纷进行摸排分析，预防、减少和妥善化解医疗纠纷；
（五）明确治安保卫专门机构，组织开展日常安全秩序维护工作；
（六）发生涉医安全事件时，立即启动应急预案，迅速开展应急处置。
分项义务 · 「医院应当履行下列职责：」
-/
def check_407049c81aa3_9 := review .obligation 6
theorem rule_407049c81aa3_9 (xs : List Item) :
    check_407049c81aa3_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_407049c81aa3_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_407049c81aa3_9 (List.replicate 6 .yes) = .clear := by decide
example : check_407049c81aa3_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_407049c81aa3_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第二条　本条例适用于本市行政区域内危险废物污染环境的防治。
地域和事项 · 「本条例适用于本市行政区域内危险废物污染环境的防治。」
-/
def domain_e7a45bffd17e_2 : Domain := ⟨"北京市", "", "危险废物污染环境的防治", false⟩
def check_e7a45bffd17e_2 := route domain_e7a45bffd17e_2
theorem rule_e7a45bffd17e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e7a45bffd17e_2 p c fact other = .included ↔ territory domain_e7a45bffd17e_2 p c ∧
    fact domain_e7a45bffd17e_2.subject = .yes ∧ (domain_e7a45bffd17e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e7a45bffd17e_2 p c fact other
example : check_e7a45bffd17e_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_e7a45bffd17e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e7a45bffd17e_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第二十一条　产生、收集、贮存、运输、利用、处置危险废物的企业事业单位和其他生产经营者应当遵守下列规定：
（一）采取措施安全处理危险废物，不得擅自丢弃、倾倒、堆放或者遗撒；
（二）对不同特性的危险废物分类收集、贮存，不得将危险废物混入非危险废物中收集、贮存、运输；
（三）贮存暂时不利用或者不处置的危险废物，应当建设符合国家标准的贮存设施、场所，并采取相应的防护措施；
（四）加强对收集、贮存、运输、利用、处置危险废物的场所、设施和设备的管理和维护，保证其正常运行和使用；
（五）按照规定及时在本市环境信息公开平台上如实公开产生、收集、贮存、运输、利用、处置危险废物的种类、数量及去向等信息，但涉密单位或者涉密项目除外；
（六）对收集、贮存、运输、利用、处置危险废物的场所、设施、设备和容器、包装物及其他物品，经消除污染转作他用的，如实记录其数量、用途和去向；
（七）搬迁、转产、关闭的，安全处置已经产生或者贮存的危险废物，依法开展环境调查、风险评估和治理修复，并承担相应费用。
分项义务 · 「产生、收集、贮存、运输、利用、处置危险废物的企业事业单位和其他生产经营者应当遵守下列规定：」
-/
def check_e7a45bffd17e_21 := review .obligation 7
theorem rule_e7a45bffd17e_21 (xs : List Item) :
    check_e7a45bffd17e_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e7a45bffd17e_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e7a45bffd17e_21 (List.replicate 7 .yes) = .clear := by decide
example : check_e7a45bffd17e_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_e7a45bffd17e_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第二十四条　工业企业新建、改建、扩建产生危险废物的建设项目具有下列情形之一的，应当建设符合国家和本市有关标准的自行利用、处置设施：
（一）年度同一种类危险废物产生量超过5000吨；
（二）本市对产生的危险废物不具备安全处置能力且危险废物不适宜跨省转移的。
前款规定的自行利用、处置设施，应当纳入建设项目环境影响评价，并与主体工程同时设计，同时施工，同时投入使用。
列举情形之一 · 「工业企业新建、改建、扩建产生危险废物的建设项目具有下列情形之一的，应当建设符合国家和本市有关标准的自行利用、处置设施：」
-/
def check_e7a45bffd17e_24 := review .alternative 2
theorem rule_e7a45bffd17e_24 (xs : List Item) :
    check_e7a45bffd17e_24 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_e7a45bffd17e_24 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_e7a45bffd17e_24 (List.replicate 2 .no) = .clear := by decide
example : check_e7a45bffd17e_24 (List.replicate 2 .unknown) = .pending := by decide
example : check_e7a45bffd17e_24 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文
第二条　本条例适用于本市行政区域内太阳能、地热能、风能、水能、生物质能、空气能等可再生能源的开发利用及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内太阳能、地热能、风能、水能、生物质能、空气能等可再生能源的开发利用及相关管理活动。」
-/
def domain_b70f2588d1a3_2 : Domain := ⟨"北京市", "", "太阳能、地热能、风能、水能、生物质能、空气能等可再生能源的开发利用及相关管理活动", false⟩
def check_b70f2588d1a3_2 := route domain_b70f2588d1a3_2
theorem rule_b70f2588d1a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b70f2588d1a3_2 p c fact other = .included ↔ territory domain_b70f2588d1a3_2 p c ∧
    fact domain_b70f2588d1a3_2.subject = .yes ∧ (domain_b70f2588d1a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b70f2588d1a3_2 p c fact other
example : check_b70f2588d1a3_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_b70f2588d1a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b70f2588d1a3_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第二十三条　人民法院要求司法鉴定人出庭作证的，应当在开庭审理3日前书面通知司法鉴定机构和司法鉴定人，司法鉴定人应当出庭作证。有下列情形之一的，经人民法院许可，司法鉴定人可以通过书面证言、视听传输技术或者视听资料等方式作证：
（一）因健康原因不能出庭的；
（二）因路途遥远，交通不便不能出庭的；
（三）因自然灾害等不可抗力不能出庭的；
（四）其他有正当理由不能出庭的。
人民法院应当为司法鉴定人出庭提供特定通道、庭审席位等便利条件，并采取措施保障参加庭审的司法鉴定人的人身安全和其他合法权益。
司法鉴定人按照人民法院指定日期出庭发生的交通费、住宿费、生活费和误工补贴，应当按照国家规定的标准，由诉讼当事人向人民法院交纳，人民法院代为收取后向司法鉴定机构支付。
列举情形之一 · 「有下列情形之一的，经人民法院许可，司法鉴定人可以通过书面证言、视听传输技术或者视听资料等方式作证：」
-/
def check_366595abd7c7_23 := review .alternative 4
theorem rule_366595abd7c7_23 (xs : List Item) :
    check_366595abd7c7_23 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_366595abd7c7_23 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_366595abd7c7_23 (List.replicate 4 .no) = .clear := by decide
example : check_366595abd7c7_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_366595abd7c7_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第二十四条　有下列情形之一的，司法鉴定机构应当中止鉴定，并及时书面通知办案机关：
（一）被鉴定人或者鉴定材料处于不稳定状态，可能影响鉴定结论的；
（二）被鉴定人不能在规定的时间、地点接受检验的；
（三）因特殊检验需预约时间或者等待检验结果的；
（四）需见证人员到场见证的情况下，见证人员未到场的；
（五）需补充或者重新提取鉴定材料的；
（六）司法鉴定机构与办案机关书面约定的其他中止鉴定的情形。
前款规定情形消失后，司法鉴定机构应当恢复鉴定，并及时书面通知办案机关。
中止鉴定的时间不计算在鉴定时限内。
列举情形之一 · 「有下列情形之一的，司法鉴定机构应当中止鉴定，并及时书面通知办案机关：」
-/
def check_366595abd7c7_24 := review .alternative 6
theorem rule_366595abd7c7_24 (xs : List Item) :
    check_366595abd7c7_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_366595abd7c7_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_366595abd7c7_24 (List.replicate 6 .no) = .clear := by decide
example : check_366595abd7c7_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_366595abd7c7_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文
第五十八条　有下列情形之一的，常务委员会可以对相关规范性文件进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及人民群众切身利益和社会普遍关注的重大问题；
（四）上级人民代表大会及其常务委员会要求开展专项审查；
（五）特定领域或者相关类别的规范性文件存在共性问题；
（六）需要进行专项审查的其他情形。
审查结束后，备案审查工作机构应当向主任会议报告有关情况，并根据主任会议的意见形成处理意见，交由制定机关办理。制定机关应当按照处理意见办理并报告相关情况。
列举情形之一 · 「有下列情形之一的，常务委员会可以对相关规范性文件进行专项审查：」
-/
def check_40a96db71e92_58 := review .alternative 6
theorem rule_40a96db71e92_58 (xs : List Item) :
    check_40a96db71e92_58 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_40a96db71e92_58 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_40a96db71e92_58 (List.replicate 6 .no) = .clear := by decide
example : check_40a96db71e92_58 (List.replicate 6 .unknown) = .pending := by decide
example : check_40a96db71e92_58 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第二条　本条例适用于本市行政区域内的土壤污染防治及相关活动。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「本条例适用于本市行政区域内的土壤污染防治及相关活动。」
-/
def domain_d51425112e1d_2 : Domain := ⟨"北京市", "", "的土壤污染防治及相关活动", false⟩
def check_d51425112e1d_2 := route domain_d51425112e1d_2
theorem rule_d51425112e1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d51425112e1d_2 p c fact other = .included ↔ territory domain_d51425112e1d_2 p c ∧
    fact domain_d51425112e1d_2.subject = .yes ∧ (domain_d51425112e1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d51425112e1d_2 p c fact other
example : check_d51425112e1d_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_d51425112e1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d51425112e1d_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第二十六条　加油站、储油库等具有储存、输送含有毒有害物质的埋地管道和设施的所有者和运营者，应当按照国家和本市有关规定采取防渗漏措施。
埋地储罐的所有者或者运营者，应当遵守下列规定：
（一）向区生态环境部门报告储存含有毒有害物质的埋地储罐的基本信息，包括数量、位置、使用年限、贮存有毒有害物质的种类等；情况发生变化时，应当及时更新；本条例实施前已建成的，应当在本条例实施后一年内报告；
（二）定期巡查、检修，进行防渗漏监测和地下水监测，发现物料泄漏或者地下水受到污染的，应当及时妥善处置。
分项义务 · 「埋地储罐的所有者或者运营者，应当遵守下列规定：」
-/
def check_d51425112e1d_26 := review .obligation 2
theorem rule_d51425112e1d_26 (xs : List Item) :
    check_d51425112e1d_26 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_d51425112e1d_26 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_d51425112e1d_26 (List.replicate 2 .yes) = .clear := by decide
example : check_d51425112e1d_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_d51425112e1d_26 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第四十二条　涉及转运污染土壤的风险管控、修复活动，土壤污染责任人、土地使用权人申请将原址地块移出建设用地土壤污染风险管控和修复名录的，应当具备下列条件：
（一）地块原址完成污染土壤清除，达到风险管控、修复目标；
（二）承诺在合理时限内完成转运污染土壤处置及效果评估。
市生态环境部门应当会同市规划自然资源等部门组织评审，及时将符合条件的原址地块移出建设用地土壤污染风险管控和修复名录。
土壤污染责任人、土地使用权人应当按照承诺的时限和措施完成转运污染土壤处置和效果评估，并将效果评估报告报区生态环境部门备案。
分项义务 · 「涉及转运污染土壤的风险管控、修复活动，土壤污染责任人、土地使用权人申请将原址地块移出建设用地土壤污染风险管控和修复名录的，应当具备下列条件：」
-/
def check_d51425112e1d_42 := review .obligation 2
theorem rule_d51425112e1d_42 (xs : List Item) :
    check_d51425112e1d_42 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_d51425112e1d_42 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_d51425112e1d_42 (List.replicate 2 .yes) = .clear := by decide
example : check_d51425112e1d_42 (List.replicate 2 .unknown) = .pending := by decide
example : check_d51425112e1d_42 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第七十三条　本市各级人民政府和规划自然资源及其他相关主管部门有下列行为之一的，由上级行政机关依法责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）依法应当编制城乡规划而未组织编制，或者未按法定程序编制、审批、修改城乡规划的；
（二）超越职权或者对不符合法定条件的申请人核发选址意见书、临时建设用地批准文件、建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证的；
（三）对符合法定条件的申请人未在法定期限内核发选址意见书、临时建设用地批准文件、建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证的；
（四）对未依法取得选址意见书的建设项目核发建设项目批准文件的；
（五）同意修改建设工程规划许可证附图前未依法听取利害关系人的意见的；
（六）发现未依法取得规划许可或者违反规划许可的规定进行建设的行为，不予查处或者接到举报后不依法处理的；
（七）对涉及房屋的用途与不动产登记簿记载的用途不一致的申请许可事项，核发行政许可证件的。
市政公用服务单位违反规定对违法建设提供公用服务且拒不改正的，由相关主管部门依法责令改正、通报批评，有关涉嫌职务违法或者职务犯罪的问题线索移送监察机关依法处理。
列举情形之一 · 「本市各级人民政府和规划自然资源及其他相关主管部门有下列行为之一的，由上级行政机关依法责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_6265f046b122_73 := review .alternative 7
theorem rule_6265f046b122_73 (xs : List Item) :
    check_6265f046b122_73 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_6265f046b122_73 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_6265f046b122_73 (List.replicate 7 .no) = .clear := by decide
example : check_6265f046b122_73 (List.replicate 7 .unknown) = .pending := by decide
example : check_6265f046b122_73 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文
第九条　城市基础设施特许经营项目确定后，实施机关应当拟定实施方案。
城市基础设施特许经营项目实施方案应当包括下列内容：
（一）项目名称；
（二）项目的实施机关；
（三）特许经营者应当具备的条件及选择方式；
（四）项目基本经济技术指标；
（五）选址和其他规划条件；
（六）特许经营权条款及特许经营期限；
（七）投资回报和价格的测算；
（八）特许经营权使用费及其减免；
（九）保障措施；
（十）其他政府承诺。
分项义务 · 「城市基础设施特许经营项目实施方案应当包括下列内容：」
-/
def check_fa34ceb6e8d4_9 := review .obligation 10
theorem rule_fa34ceb6e8d4_9 (xs : List Item) :
    check_fa34ceb6e8d4_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fa34ceb6e8d4_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fa34ceb6e8d4_9 (List.replicate 10 .yes) = .clear := by decide
example : check_fa34ceb6e8d4_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_fa34ceb6e8d4_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文
第十二条　特许经营协议应当包括下列内容：
（一）项目名称、内容；
（二）特许经营方式、区域、范围、期限；
（三）是否成立项目公司以及项目公司的经营范围、注册资本、股东出资方式、出资比例、股权转让等；
（四）产品或者服务的数量、质量和标准；
（五）投融资期限和方式；
（六）投资回报方式以及确定、调整机制；
（七）特许经营权使用费及其减免；
（八）特许经营者的权利和义务；
（九）履约担保；
（十）特许经营期内的风险分担；
（十一）政府承诺和保障；
（十二）应急预案；
（十三）特许经营期满后，项目移交的方式、程序；
（十四）违约责任；
（十五）争议解决方式；
（十六）需要约定的其他事项。
特许经营协议内容应当符合城市基础设施特许经营项目实施方案。
分项义务 · 「特许经营协议应当包括下列内容：」
-/
def check_fa34ceb6e8d4_12 := review .obligation 16
theorem rule_fa34ceb6e8d4_12 (xs : List Item) :
    check_fa34ceb6e8d4_12 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_fa34ceb6e8d4_12 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_fa34ceb6e8d4_12 (List.replicate 16 .yes) = .clear := by decide
example : check_fa34ceb6e8d4_12 (List.replicate 16 .unknown) = .pending := by decide
example : check_fa34ceb6e8d4_12 (List.replicate 15 .no) = .wrongCount := by decide

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文
第三条　本条例适用于本市行政区域内基本农田的划定、保护、建设和监督管理。
地域和事项 · 「本条例适用于本市行政区域内基本农田的划定、保护、建设和监督管理。」
-/
def domain_afff081e271e_3 : Domain := ⟨"北京市", "", "基本农田的划定、保护、建设和监督管理", false⟩
def check_afff081e271e_3 := route domain_afff081e271e_3
theorem rule_afff081e271e_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_afff081e271e_3 p c fact other = .included ↔ territory domain_afff081e271e_3 p c ∧
    fact domain_afff081e271e_3.subject = .yes ∧ (domain_afff081e271e_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_afff081e271e_3 p c fact other
example : check_afff081e271e_3 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_afff081e271e_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_afff081e271e_3 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文
第二条　本条例适用于本市行政区域内的外商投资及其促进、保护、服务、管理等活动。
地域和事项 · 「本条例适用于本市行政区域内的外商投资及其促进、保护、服务、管理等活动。」
-/
def domain_2139762f0f55_2 : Domain := ⟨"北京市", "", "的外商投资及其促进、保护、服务、管理等活动", false⟩
def check_2139762f0f55_2 := route domain_2139762f0f55_2
theorem rule_2139762f0f55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2139762f0f55_2 p c fact other = .included ↔ territory domain_2139762f0f55_2 p c ∧
    fact domain_2139762f0f55_2.subject = .yes ∧ (domain_2139762f0f55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2139762f0f55_2 p c fact other
example : check_2139762f0f55_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_2139762f0f55_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2139762f0f55_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第十三条　公安机关在大型活动安全监督管理工作中应当履行下列职责：
（一）制定大型活动安全许可和安全监督管理的工作规范和标准，并向社会公布；
（二）制定大型活动安全监督方案和突发事件应急处置预案；
（三）建立大型活动不良安全信息记录制度，并向社会公布；
（四）审核许可申请材料，实地勘验活动场所；
（五）在大型活动举办前，对活动场所组织专项安全检查，发现安全隐患的责令改正；
（六）在大型活动举办过程中，对安全工作的落实进行指导、监督和检查，发现安全隐患的责令改正；
（七）对安全工作人员进行宣传、教育；
（八）根据公共安全需要组织相应警力，维持活动现场周边的治安、交通秩序；
（九）对现场秩序混乱，可能导致安全事故或者危害公共安全的紧急情况和其他突发事件，及时进行处置；
（十）依法查处大型活动中的违法犯罪行为。
分项义务 · 「公安机关在大型活动安全监督管理工作中应当履行下列职责：」
-/
def check_6975d7e377d9_13 := review .obligation 10
theorem rule_6975d7e377d9_13 (xs : List Item) :
    check_6975d7e377d9_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6975d7e377d9_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6975d7e377d9_13 (List.replicate 10 .yes) = .clear := by decide
example : check_6975d7e377d9_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_6975d7e377d9_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第十五条　大型活动有下列情形之一的，承办者应当向市公安机关申请安全许可：
（一）举办场所跨区、县的；
（二）预计参加人数一万以上的文艺演出、体育竞赛；
（三）展位总数在二千以上的展览、展销。
前款规定以外的其他大型活动，承办者应当向举办所在地区、县公安机关申请安全许可。
列举情形之一 · 「大型活动有下列情形之一的，承办者应当向市公安机关申请安全许可：」
-/
def check_6975d7e377d9_15 := review .alternative 3
theorem rule_6975d7e377d9_15 (xs : List Item) :
    check_6975d7e377d9_15 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_6975d7e377d9_15 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_6975d7e377d9_15 (List.replicate 3 .no) = .clear := by decide
example : check_6975d7e377d9_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_6975d7e377d9_15 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第十八条　大型活动安全工作方案应当包括下列内容：
（一）安全风险预测或者评估报告、现场平面图；
（二）安全工作人员的数量、任务分配和识别标志；
（三）活动场所消防安全措施；
（四）活动场所可容纳的人员数量以及活动预计参加人数；
（五）治安缓冲区域的设定及其标志；
（六）票证管理方案和样本、入场人员的票证查验和安全检查措施；
（七）车辆停放、疏导措施；
（八）现场秩序维护、人员疏导措施；
（九）突发事件应急预案；
（十）安全协议文本。
分项义务 · 「大型活动安全工作方案应当包括下列内容：」
-/
def check_6975d7e377d9_18 := review .obligation 10
theorem rule_6975d7e377d9_18 (xs : List Item) :
    check_6975d7e377d9_18 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6975d7e377d9_18 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6975d7e377d9_18 (List.replicate 10 .yes) = .clear := by decide
example : check_6975d7e377d9_18 (List.replicate 10 .unknown) = .pending := by decide
example : check_6975d7e377d9_18 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第二十六条　大型活动承办者应当遵守下列规定：
（一）不得将大型活动转让他人举办；
（二）按照安全许可的时间、地点和内容举办大型活动；
（三）按照公安机关核准的安全容量印制、发放、出售票证；
（四）公开售票的，采取票证防伪、现场验票等安全措施；
（五）根据安全需要在场所入口设置安全、有效的机读验票设施、设备。
大型活动承办者可以投保公众责任险。
分项义务 · 「大型活动承办者应当遵守下列规定：」
-/
def check_6975d7e377d9_26 := review .obligation 5
theorem rule_6975d7e377d9_26 (xs : List Item) :
    check_6975d7e377d9_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6975d7e377d9_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6975d7e377d9_26 (List.replicate 5 .yes) = .clear := by decide
example : check_6975d7e377d9_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_6975d7e377d9_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第二十九条　大型活动现场安全工作人员应当遵守下列规定：
（一）掌握安全保卫工作方案和处置突发事件应急预案的全部内容；
（二）能够熟练使用应急广播和指挥系统；
（三）能够熟练使用消防器材，熟知安全出口和疏散通道位置，掌握本岗位应急救援措施；
（四）掌握和运用其他安全工作措施。
分项义务 · 「大型活动现场安全工作人员应当遵守下列规定：」
-/
def check_6975d7e377d9_29 := review .obligation 4
theorem rule_6975d7e377d9_29 (xs : List Item) :
    check_6975d7e377d9_29 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6975d7e377d9_29 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6975d7e377d9_29 (List.replicate 4 .yes) = .clear := by decide
example : check_6975d7e377d9_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_6975d7e377d9_29 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文
第三十条　参加大型活动的人员应当遵守下列规定：
（一）遵守有关法律、法规、规章；
（二）遵守大型活动现场的管理制度；
（三）自觉接受安全检查，服从管理；
（四）不得影响大型活动正常秩序、妨碍公共安全；
（五）遵守社会公德。
分项义务 · 「参加大型活动的人员应当遵守下列规定：」
-/
def check_6975d7e377d9_30 := review .obligation 5
theorem rule_6975d7e377d9_30 (xs : List Item) :
    check_6975d7e377d9_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6975d7e377d9_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6975d7e377d9_30 (List.replicate 5 .yes) = .clear := by decide
example : check_6975d7e377d9_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_6975d7e377d9_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文
第二条　本条例适用于本市行政区域内大气污染防治。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治。」
-/
def domain_070b03337fb1_2 : Domain := ⟨"北京市", "", "大气污染防治", false⟩
def check_070b03337fb1_2 := route domain_070b03337fb1_2
theorem rule_070b03337fb1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_070b03337fb1_2 p c fact other = .included ↔ territory domain_070b03337fb1_2 p c ∧
    fact domain_070b03337fb1_2.subject = .yes ∧ (domain_070b03337fb1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_070b03337fb1_2 p c fact other
example : check_070b03337fb1_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_070b03337fb1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_070b03337fb1_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文
第二条　本条例适用于本市行政区域内各种形式的学前教育。
本条例所称学前教育是指对学龄前儿童实施的教育。
本条例所称学前教育机构是指幼儿园、托儿所以及其他对学龄前儿童实施教育的机构。
地域和事项 · 「本条例适用于本市行政区域内各种形式的学前教育。」
-/
def domain_6d5ae69b36cc_2 : Domain := ⟨"北京市", "", "各种形式的学前教育", false⟩
def check_6d5ae69b36cc_2 := route domain_6d5ae69b36cc_2
theorem rule_6d5ae69b36cc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d5ae69b36cc_2 p c fact other = .included ↔ territory domain_6d5ae69b36cc_2 p c ∧
    fact domain_6d5ae69b36cc_2.subject = .yes ∧ (domain_6d5ae69b36cc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d5ae69b36cc_2 p c fact other
example : check_6d5ae69b36cc_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_6d5ae69b36cc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d5ae69b36cc_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文
第二条　本条例适用于本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产和有关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产和有关监督管理活动。」
-/
def domain_714a6aeecc12_2 : Domain := ⟨"北京市", "", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产和有关监督管理活动", false⟩
def check_714a6aeecc12_2 := route domain_714a6aeecc12_2
theorem rule_714a6aeecc12_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_714a6aeecc12_2 p c fact other = .included ↔ territory domain_714a6aeecc12_2 p c ∧
    fact domain_714a6aeecc12_2.subject = .yes ∧ (domain_714a6aeecc12_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_714a6aeecc12_2 p c fact other
example : check_714a6aeecc12_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_714a6aeecc12_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_714a6aeecc12_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文
第二十九条　生产经营单位进行悬吊、挖掘、油罐清洗、建设工程拆除、高处作业、临近高压输电线路作业、有限空间作业等，应当遵守下列规定：
（一）制定作业方案，按照本单位内部批准权限审批；
（二）安排负责现场管理的专门人员，确认现场作业条件、作业人员的上岗资质、身体状况符合安全作业要求；
（三）落实安全交底和技术交底，向作业人员详细说明作业内容、主要危险因素、作业安全要求和应急措施等内容；
（四）配备与现场作业活动相适应的劳动防护用品，以及相应的安全警示标志、安全防护设备、应急救援装备；
（五）发现直接危及人身安全的紧急情况，立即采取应急措施，停止作业或者撤出作业人员。
分项义务 · 「生产经营单位进行悬吊、挖掘、油罐清洗、建设工程拆除、高处作业、临近高压输电线路作业、有限空间作业等，应当遵守下列规定：」
-/
def check_714a6aeecc12_29 := review .obligation 5
theorem rule_714a6aeecc12_29 (xs : List Item) :
    check_714a6aeecc12_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_714a6aeecc12_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_714a6aeecc12_29 (List.replicate 5 .yes) = .clear := by decide
example : check_714a6aeecc12_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_714a6aeecc12_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文
第三十一条　同一建筑物内的多个生产经营单位共同委托物业服务企业或者其他管理人进行管理的，由物业服务企业或者其他管理人按照委托协议承担管理范围内的安全生产管理职责。
受委托对商务楼宇、商业综合体进行管理的物业服务企业或者其他管理人应当遵守下列规定：
（一）协调、配合物业管理区域内的生产经营单位做好安全生产工作，及时告知安全使用物业的注意事项；
（二）对消防设施、充电桩、电梯等易于发生安全风险的共用设备、设施和部位开展日常巡查，发现有安全风险隐患的，及时设置警示标志，采取必要措施排除隐患或者向有关单位报告；
（三）发现安全生产违法行为的，及时劝阻、制止，并按照有关规定报告。
分项义务 · 「受委托对商务楼宇、商业综合体进行管理的物业服务企业或者其他管理人应当遵守下列规定：」
-/
def check_714a6aeecc12_31 := review .obligation 3
theorem rule_714a6aeecc12_31 (xs : List Item) :
    check_714a6aeecc12_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_714a6aeecc12_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_714a6aeecc12_31 (List.replicate 3 .yes) = .clear := by decide
example : check_714a6aeecc12_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_714a6aeecc12_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文
第三十四条　歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游区（点）、客运车站、网吧等公众聚集场所，电动车集中充电场所，以及室内体验、竞技类新业态，其生产经营单位应当遵守下列规定：
（一）不得改变经营场所建筑的主体、承重结构和消防设施；
（二）按照有关规定在经营场所设置安全出口和疏散通道并确保畅通；
（三）按照有关规定在经营场所配备应急广播、应急照明设施、消防器材，安装必要的安全监控系统，并确保完好、有效；
（四）制定可靠的安全措施和生产安全事故应急救援预案，配备应急救援人员；
（五）有关负责人能够熟练使用应急广播，掌握应急救援预案的全部内容；
（六）从业人员能够熟练使用消防器材，了解安全出口和疏散通道的位置以及本岗位的应急救援职责；
（七）经营场所实际容纳的人员不超过规定的容纳人数。
分项义务 · 「歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游区（点）、客运车站、网吧等公众聚集场所，电动车集中充电场所，以及室内体验、竞技类新业态，其生产经营单位应当遵守下列规定：」
-/
def check_714a6aeecc12_34 := review .obligation 7
theorem rule_714a6aeecc12_34 (xs : List Item) :
    check_714a6aeecc12_34 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_714a6aeecc12_34 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_714a6aeecc12_34 (List.replicate 7 .yes) = .clear := by decide
example : check_714a6aeecc12_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_714a6aeecc12_34 (List.replicate 6 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第八条　代表应当履行下列义务：
（一）模范地遵守宪法和法律，保守国家秘密，在自己参加的生产、工作和社会活动中，协助宪法和法律的实施；
（二）按时出席本级人民代表大会会议，认真审议各项议案、报告和其他议题，发表意见，参加选举和表决，遵守会议纪律，做好会议期间的各项工作；
（三）带头宣传贯彻本级人民代表大会会议精神；
（四）积极参加统一组织的视察、专题调研、执法检查等履职活动；
（五）加强履职学习和调查研究，不断提高履职能力；
（六）与原选区选民或者原选举单位和人民群众保持密切联系，听取和反映他们的意见和要求，努力为人民服务；
（七）带头践行社会主义核心价值观，铸牢中华民族共同体意识，自觉遵守社会公德，廉洁自律，公道正派，勤勉尽责；
（八）法律规定的其他义务。
分项义务 · 「代表应当履行下列义务：」
-/
def check_c2c574d595ee_8 := review .obligation 8
theorem rule_c2c574d595ee_8 (xs : List Item) :
    check_c2c574d595ee_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c2c574d595ee_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c2c574d595ee_8 (List.replicate 8 .yes) = .clear := by decide
example : check_c2c574d595ee_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_c2c574d595ee_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第五十四条　代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：」
-/
def check_c2c574d595ee_54 := review .alternative 2
theorem rule_c2c574d595ee_54 (xs : List Item) :
    check_c2c574d595ee_54 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_c2c574d595ee_54 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_c2c574d595ee_54 (List.replicate 2 .no) = .clear := by decide
example : check_c2c574d595ee_54 (List.replicate 2 .unknown) = .pending := by decide
example : check_c2c574d595ee_54 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第五十五条　代表有下列情形之一的，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准两次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
代表资格的终止，由代表资格审查委员会报本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会予以公告。
列举情形之一 · 「代表有下列情形之一的，其代表资格终止：」
-/
def check_c2c574d595ee_55 := review .alternative 7
theorem rule_c2c574d595ee_55 (xs : List Item) :
    check_c2c574d595ee_55 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_c2c574d595ee_55 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_c2c574d595ee_55 (List.replicate 7 .no) = .clear := by decide
example : check_c2c574d595ee_55 (List.replicate 7 .unknown) = .pending := by decide
example : check_c2c574d595ee_55 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文
第二条　本办法适用于本市行政区域内农民专业合作社的设立、生产经营，以及相关的规范管理、指导、扶持和服务活动。
地域和事项 · 「本办法适用于本市行政区域内农民专业合作社的设立、生产经营，以及相关的规范管理、指导、扶持和服务活动。」
-/
def domain_964a54902e2e_2 : Domain := ⟨"北京市", "", "农民专业合作社的设立、生产经营，以及相关的规范管理、指导、扶持和服务活动", false⟩
def check_964a54902e2e_2 := route domain_964a54902e2e_2
theorem rule_964a54902e2e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_964a54902e2e_2 p c fact other = .included ↔ territory domain_964a54902e2e_2 p c ∧
    fact domain_964a54902e2e_2.subject = .yes ∧ (domain_964a54902e2e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_964a54902e2e_2 p c fact other
example : check_964a54902e2e_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_964a54902e2e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_964a54902e2e_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文
第四条　农民专业合作社应当遵循下列原则：
（一）成员以农民为主体；
（二）以服务成员为宗旨，谋求全体成员的共同利益；
（三）入社自愿，退社自由；
（四）成员地位平等，实行民主管理；
（五）盈余主要按照成员与农民专业合作社的交易量（额）比例返还。
分项义务 · 「农民专业合作社应当遵循下列原则：」
-/
def check_964a54902e2e_4 := review .obligation 5
theorem rule_964a54902e2e_4 (xs : List Item) :
    check_964a54902e2e_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_964a54902e2e_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_964a54902e2e_4 (List.replicate 5 .yes) = .clear := by decide
example : check_964a54902e2e_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_964a54902e2e_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文
第四十七条　国家行政机关和负有管理职责的机构及其工作人员有下列行为之一的，根据情节轻重对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）非法干预农民专业合作社及其成员生产经营活动的；
（二）侵占、挪用、截留农民专业合作社及其成员财产或者应当属于农民专业合作社及其成员财产的；
（三）非法向农民专业合作社及其成员收费或者摊派的；
（四）强迫农民专业合作社及其成员接受有偿服务的；
（五）其他玩忽职守、滥用职权、徇私舞弊侵害农民专业合作社及其成员合法权益的。
前款所列行为构成犯罪的，由司法机关依法追究刑事责任；给农民专业合作社造成损失的，依法承担民事责任。
列举情形之一 · 「国家行政机关和负有管理职责的机构及其工作人员有下列行为之一的，根据情节轻重对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_964a54902e2e_47 := review .alternative 5
theorem rule_964a54902e2e_47 (xs : List Item) :
    check_964a54902e2e_47 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_964a54902e2e_47 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_964a54902e2e_47 (List.replicate 5 .no) = .clear := by decide
example : check_964a54902e2e_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_964a54902e2e_47 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文
第十五条　生猪定点屠宰的管理，按照国务院《生猪屠宰管理条例》和本市有关规定执行。
牛、羊、鸡、鸭定点屠宰厂（场）应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的用水供应条件；
（二）有符合国家规定的待宰间、屠宰间、急宰间、检疫检验室以及低温储存、清洗消毒、畜禽屠宰等设施设备和运载工具；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合环境保护要求的污染防治设施；
（六）依法取得动物防疫条件合格证和其他法律法规规定的证明文件。
开办牛、羊、鸡、鸭定点屠宰厂（场），应当向区动物防疫部门提出书面申请。经区动物防疫部门审查合格的，发给定点屠宰证；不合格的，应当书面通知申请人并说明理由。定点屠宰证不得出借、转让。
牛、羊、鸡、鸭的定点屠宰管理办法由市农业农村部门制定。
分项义务 · 「牛、羊、鸡、鸭定点屠宰厂（场）应当具备下列条件：」
-/
def check_d211d8a36e15_15 := review .obligation 6
theorem rule_d211d8a36e15_15 (xs : List Item) :
    check_d211d8a36e15_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d211d8a36e15_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d211d8a36e15_15 (List.replicate 6 .yes) = .clear := by decide
example : check_d211d8a36e15_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_d211d8a36e15_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文
第二条　本市行政区域内开展反恐怖主义工作，适用本办法。
地域和事项 · 「本市行政区域内开展反恐怖主义工作，适用本办法。」
-/
def domain_51829f9577e9_2 : Domain := ⟨"北京市", "", "开展反恐怖主义工作", false⟩
def check_51829f9577e9_2 := route domain_51829f9577e9_2
theorem rule_51829f9577e9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_51829f9577e9_2 p c fact other = .included ↔ territory domain_51829f9577e9_2 p c ∧
    fact domain_51829f9577e9_2.subject = .yes ∧ (domain_51829f9577e9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_51829f9577e9_2 p c fact other
example : check_51829f9577e9_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_51829f9577e9_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_51829f9577e9_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文
第二条　本办法适用于本市行政区域内的国防教育活动及其保障。
地域和事项 · 「本办法适用于本市行政区域内的国防教育活动及其保障。」
-/
def domain_18b6bf551313_2 : Domain := ⟨"北京市", "", "的国防教育活动及其保障", false⟩
def check_18b6bf551313_2 := route domain_18b6bf551313_2
theorem rule_18b6bf551313_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18b6bf551313_2 p c fact other = .included ↔ territory domain_18b6bf551313_2 p c ∧
    fact domain_18b6bf551313_2.subject = .yes ∧ (domain_18b6bf551313_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18b6bf551313_2 p c fact other
example : check_18b6bf551313_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_18b6bf551313_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18b6bf551313_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第十条　居民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动居民履行法律规定的义务，维护居民的合法权益；
（二）支持和引导居民践行社会主义核心价值观，铸牢中华民族共同体意识，倡导良好社会风俗和文明健康、绿色环保的生活方式；
（三）办理本社区居民的公共事务和公益事业，开展便民利民的社区服务活动，关心关爱老年人、儿童、残疾人和困难居民；
（四）调解民间纠纷，促进家庭和睦、邻里和谐、社区安宁；
（五）协助维护社会治安，组织居民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（六）支持和引导社会组织、社会工作者、志愿者等社会力量参与社区治理，提供社区服务；
（七）指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷；
（八）协助人民政府或者街道办事处做好与居民利益有关的其他工作；
（九）向人民政府或者街道办事处反映居民的意见、要求和提出建议。
多民族居住地区的居民委员会，应当支持和引导居民增进团结、互相尊重、互相帮助。
分项义务 · 「居民委员会履行下列职责：」
-/
def check_d951e40849cc_10 := review .obligation 9
theorem rule_d951e40849cc_10 (xs : List Item) :
    check_d951e40849cc_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_d951e40849cc_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_d951e40849cc_10 (List.replicate 9 .yes) = .clear := by decide
example : check_d951e40849cc_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_d951e40849cc_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第十四条　居民选举委员会履行下列职责：
（一）宣传选举的目的、意义和有关法律、法规，动员居民依法参加选举；
（二）制定选举工作实施方案；
（三）确定和培训选举工作人员；
（四）依法对参加选举的人员进行审查、登记并公布选民名单；
（五）主持居民委员会成员候选人提名，确定并公布候选人名单，组织宣传介绍候选人；
（六）确定并公告选举日期、投票方式、投票地点和投票时间；
（七）主持投票选举，组织无记名投票、公开计票，确认选举效力，当场公布选举结果，并报街道办事处备案；
（八）受理有关选举工作的申诉；
（九）总结选举工作，整理、建立选举工作档案；
（十）办理其他选举工作事项。
居民选举委员会遵循少数服从多数的议事原则。
居民选举委员会履行职责，从组成之日起至完成居民委员会工作交接之日止。
居民选举委员会成员不依法履行职责的，经推选其为居民选举委员会成员的居民会议或者居民代表会议讨论决定，予以免职。街道换届选举工作指导机构对不依法履行职责的居民选举委员会成员，可以提出免职建议。
分项义务 · 「居民选举委员会履行下列职责：」
-/
def check_d951e40849cc_14 := review .obligation 10
theorem rule_d951e40849cc_14 (xs : List Item) :
    check_d951e40849cc_14 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d951e40849cc_14 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d951e40849cc_14 (List.replicate 10 .yes) = .clear := by decide
example : check_d951e40849cc_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_d951e40849cc_14 (List.replicate 9 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第十条　村民委员会履行下列职责：
（一）宣传宪法、法律、法规，宣传党和国家的政策，支持和推动村民履行纳税、服兵役、拥军优属、抢险救灾等法律规定的义务，爱护公共财产，开展爱国卫生运动，维护村民的合法权益；
（二）支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，发展文化教育，开展健康有益的文体娱乐活动，普及科技知识，提高村民思想道德素质和科学文化水平，促进男女平等和家庭和睦，关心关爱老年人、儿童、残疾人和困难村民，推进移风易俗，培育文明乡风，促进村和村之间的团结、互助；
（三）办理本村的公共事务和公益事业，调解民间纠纷，维护生产、生活秩序，向人民政府反映村民的意见、要求和提出建议；
（四）协助维护社会治安，组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；
（五）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设；
（六）尊重并支持农村集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障农村集体经济组织和村民、承包经营户、联户或者合伙的财产权和其他合法权益；未设立农村集体经济组织的，村民委员会、村民小组可以依法代行农村集体经济组织的职能；
（七）组织开展公益服务和便民利民服务，鼓励和引导村民建立服务性、公益性和互助性社会组织，支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务；
（八）遵守并组织实施村民自治章程、村规民约，执行村民会议、村民代表会议的决定、决议，接受村民监督。
多民族居住地区的村民委员会，应当支持和引导村民增进团结、互相尊重、互相帮助。
分项义务 · 「村民委员会履行下列职责：」
-/
def check_7a1c3c943ebe_10 := review .obligation 8
theorem rule_7a1c3c943ebe_10 (xs : List Item) :
    check_7a1c3c943ebe_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7a1c3c943ebe_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7a1c3c943ebe_10 (List.replicate 8 .yes) = .clear := by decide
example : check_7a1c3c943ebe_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_7a1c3c943ebe_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第十三条　村民选举委员会履行下列职责：
（一）宣传选举的目的、意义和有关法律、法规，动员村民依法参加选举；
（二）制定选举工作实施方案；
（三）确定和培训选举工作人员；
（四）依法对参加选举的人员进行审查、登记并公布参加选举的村民名单；
（五）主持村民委员会成员候选人提名，确定并公布候选人名单，组织宣传介绍候选人；
（六）确定并公告选举日期、投票方式、投票地点和投票时间；
（七）主持投票选举，组织无记名投票、公开计票，确认选举效力，当场公布选举结果，并报乡、民族乡、镇人民政府备案；
（八）受理有关选举工作的申诉；
（九）主持村民委员会的工作移交；
（十）总结选举工作，整理、建立选举工作档案；
（十一）办理其他选举工作事项。
村民选举委员会遵循少数服从多数的议事原则。
村民选举委员会履行职责，从组成之日起至完成村民委员会工作交接之日止。
村民选举委员会成员不依法履行职责的，经推选其为村民选举委员会成员的村民会议、村民代表会议或者村民小组会议讨论决定，予以免职。乡、民族乡、镇换届选举工作指导机构对不依法履行职责的村民选举委员会成员，可以提出免职建议。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_7a1c3c943ebe_13 := review .obligation 11
theorem rule_7a1c3c943ebe_13 (xs : List Item) :
    check_7a1c3c943ebe_13 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_7a1c3c943ebe_13 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_7a1c3c943ebe_13 (List.replicate 11 .yes) = .clear := by decide
example : check_7a1c3c943ebe_13 (List.replicate 11 .unknown) = .pending := by decide
example : check_7a1c3c943ebe_13 (List.replicate 10 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文
第十九条　采伐林地上的林木，应当向园林绿化部门申请采伐许可证。
采伐非林地上的林木，应当遵守下列规定：
（一）采伐城镇林木、公路用地上的护路林林木，应当依法分别向园林绿化、交通部门申请办理相关手续；
（二）采伐农田防护林、防风固沙林、护岸护堤林、水源涵养林、水土保持林等防护林林木，应当依法办理相关手续，并在采伐前向园林绿化部门报告采伐方案，园林绿化部门应当提供技术指导和服务。
采挖移植林木应当遵守国家有关规定，并采取有效措施保证移植林木的成活率。
分项义务 · 「采伐非林地上的林木，应当遵守下列规定：」
-/
def check_663cc1b16af1_19 := review .obligation 2
theorem rule_663cc1b16af1_19 (xs : List Item) :
    check_663cc1b16af1_19 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_663cc1b16af1_19 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_663cc1b16af1_19 (List.replicate 2 .yes) = .clear := by decide
example : check_663cc1b16af1_19 (List.replicate 2 .unknown) = .pending := by decide
example : check_663cc1b16af1_19 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文
第六条　乡、镇人民政府负责本乡、镇矿山企业安全工作的监督管理，履行下列职责：
（一）检查、督促乡、镇矿山企业贯彻执行矿山安全法律、法规；
（二）检查、督促乡、镇矿山企业对职工进行安全教育和培训；
（三）检查、督促乡、镇矿山企业矿山建设工程施工、开采的作业规程和安全技术措施的制定和实施；
（四）组织乡、镇矿山企业制定矿山事故隐患的防范措施；
（五）检查、督促乡、镇矿山企业按照规定及时、如数提取和使用安全技术措施专项费用；
（六）督促乡、镇矿山企业定期检查、维修安全检测仪器、机电设备及其防护装置；
（七）组织本乡、镇矿山安全联合抢险、救护工作；
（八）参加本乡、镇矿山事故的调查处理。
矿点较多或者以采矿收益为主的乡、镇，必须有一名乡、镇级领导主管矿山安全工作。
分项义务 · 「乡、镇人民政府负责本乡、镇矿山企业安全工作的监督管理，履行下列职责：」
-/
def check_290ebfbcc630_6 := review .obligation 8
theorem rule_290ebfbcc630_6 (xs : List Item) :
    check_290ebfbcc630_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_290ebfbcc630_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_290ebfbcc630_6 (List.replicate 8 .yes) = .clear := by decide
example : check_290ebfbcc630_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_290ebfbcc630_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文
第八条　政府各主管部门、行业组织应当履行下列职责：
（一）制定本部门、本行业职业教育发展规划，并组织实施；
（二）按照国家有关规定举办或者联合举办职业学校和职业培训机构；
（三）对本部门、本行业的企业、事业组织的职业教育工作进行管理、组织、协调和指导；
（四）参与编订本部门、本行业专业（工种）的教学计划、教学大纲和教材；
（五）改善所属职业学校和职业培训机构的办学条件，对其教育质量和办学效益进行检查监督。
分项义务 · 「政府各主管部门、行业组织应当履行下列职责：」
-/
def check_27499f068498_8 := review .obligation 5
theorem rule_27499f068498_8 (xs : List Item) :
    check_27499f068498_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_27499f068498_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_27499f068498_8 (List.replicate 5 .yes) = .clear := by decide
example : check_27499f068498_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_27499f068498_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文
第九条　企业、事业组织应当履行下列职责：
（一）提供条件，依法保障本单位职工和准备录用人员接受职业教育的权利；
（二）建立、健全本单位职业教育规章制度；
（三）按照本单位中、长期发展规划和年度计划，制定职业教育计划，并组织实施；
（四）把职业培训工作纳入本单位负责人的工作目标责任制，并进行考核；
（五）建立培训、考核、使用与待遇相结合的制度；
（六）按照国家和本市的有关规定，承担对本单位职工和准备录用人员进行职业教育的费用。
分项义务 · 「企业、事业组织应当履行下列职责：」
-/
def check_27499f068498_9 := review .obligation 6
theorem rule_27499f068498_9 (xs : List Item) :
    check_27499f068498_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_27499f068498_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_27499f068498_9 (List.replicate 6 .yes) = .clear := by decide
example : check_27499f068498_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_27499f068498_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文
第二条　本办法适用于本市行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。
地域和事项 · 「本办法适用于本市行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。」
-/
def domain_5f0023bddd78_2 : Domain := ⟨"北京市", "", "的节能管理、能源使用和节能技术的开发、利用等活动", false⟩
def check_5f0023bddd78_2 := route domain_5f0023bddd78_2
theorem rule_5f0023bddd78_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f0023bddd78_2 p c fact other = .included ↔ territory domain_5f0023bddd78_2 p c ∧
    fact domain_5f0023bddd78_2.subject = .yes ∧ (domain_5f0023bddd78_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f0023bddd78_2 p c fact other
example : check_5f0023bddd78_2 "北京市" "" (fun _ => .yes) .no = .included := by decide
example : check_5f0023bddd78_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f0023bddd78_2 "北京市" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第十五条　上道路行驶的机动车，应当符合下列规定：
（一）在机动车前后的规定位置，各安装一面号牌，不得倒置或者反向安装；
（二）在前窗右上角粘贴机动车检验合格标志、保险标志、环境保护合格标志；
（三）货运机动车及挂车车厢后部喷涂放大的本车牌号；
（四）大、中型客运机动车驾驶室两侧喷涂准乘人数，从事营运的，应当喷涂经营单位名称和营运编号；
（五）总质量在3.5吨以上的货运汽车、挂车，按照规定安装侧、后防护装置；
（六）配备有效的灭火器具、反光的故障车警告标志；
（七）车身两侧的车窗和前后窗，不得粘贴、喷涂妨碍驾驶视线的文字、图案，不得使用镜面反光遮阳膜；
（八）道路施工养护、环卫清扫、设施维修及绿化等专业作业车辆，符合国家和本市的道路作业车辆安全标准；
（九）用于公路营运的载客汽车、重型载货汽车、半挂牵引车应当安装、使用符合国家标准的行驶记录仪。
分项义务 · 「上道路行驶的机动车，应当符合下列规定：」
-/
def check_b63be49b9f98_15 := review .obligation 9
theorem rule_b63be49b9f98_15 (xs : List Item) :
    check_b63be49b9f98_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b63be49b9f98_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b63be49b9f98_15 (List.replicate 9 .yes) = .clear := by decide
example : check_b63be49b9f98_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_b63be49b9f98_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第三十五条　车辆变更车道不得影响其他车辆、行人的正常通行，并应当遵守下列规定：
（一）让所借车道内行驶的车辆或者行人先行；
（二）按顺序依次行驶，不得频繁变更机动车道；
（三）不得一次连续变更二条以上机动车道；
（四）左右两侧车道的车辆向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行。
分项义务 · 「车辆变更车道不得影响其他车辆、行人的正常通行，并应当遵守下列规定：」
-/
def check_b63be49b9f98_35 := review .obligation 4
theorem rule_b63be49b9f98_35 (xs : List Item) :
    check_b63be49b9f98_35 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b63be49b9f98_35 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b63be49b9f98_35 (List.replicate 4 .yes) = .clear := by decide
example : check_b63be49b9f98_35 (List.replicate 4 .unknown) = .pending := by decide
example : check_b63be49b9f98_35 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第四十八条　牵引机动车应当遵守下列规定：
（一）牵引车与被牵引车均应当由取得机动车驾驶证一年以上的驾驶人驾驶；
（二）夜间使用软连接牵引时，牵引装置上设置反光标识物；
（三）道路设有二条以上机动车道的，在慢速车道内行驶；
（四）道路设有主路、辅路的，在辅路上行驶；
（五）全挂拖斗车、运载危险化学品的车辆不得牵引车辆；
（六）不得牵引轮式专用机械车及其他轮式机械。
分项义务 · 「牵引机动车应当遵守下列规定：」
-/
def check_b63be49b9f98_48 := review .obligation 6
theorem rule_b63be49b9f98_48 (xs : List Item) :
    check_b63be49b9f98_48 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b63be49b9f98_48 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b63be49b9f98_48 (List.replicate 6 .yes) = .clear := by decide
example : check_b63be49b9f98_48 (List.replicate 6 .unknown) = .pending := by decide
example : check_b63be49b9f98_48 (List.replicate 5 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第四十九条　机动车停放应当遵守下列规定：
（一）在停车场或者交通标志、标线规定的道路停车泊位内停放；
（二）在道路停车泊位内，按顺行方向停放，车身不得超出停车泊位；
（三）借道进出停车场或者道路停车泊位的，不得妨碍其他车辆或者行人正常通行。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_b63be49b9f98_49 := review .obligation 3
theorem rule_b63be49b9f98_49 (xs : List Item) :
    check_b63be49b9f98_49 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b63be49b9f98_49 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b63be49b9f98_49 (List.replicate 3 .yes) = .clear := by decide
example : check_b63be49b9f98_49 (List.replicate 3 .unknown) = .pending := by decide
example : check_b63be49b9f98_49 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十条　机动车在道路上临时停车时，应当遵守下列规定：
（一）按顺行方向，车身右侧紧靠道路边缘，不得超过30厘米，同时开启危险报警闪光灯；
（二）夜间或者遇风、雨、雪、雾等低能见度气象条件时，开启示廓灯、后位灯、雾灯。
分项义务 · 「机动车在道路上临时停车时，应当遵守下列规定：」
-/
def check_b63be49b9f98_50 := review .obligation 2
theorem rule_b63be49b9f98_50 (xs : List Item) :
    check_b63be49b9f98_50 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_b63be49b9f98_50 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_b63be49b9f98_50 (List.replicate 2 .yes) = .clear := by decide
example : check_b63be49b9f98_50 (List.replicate 2 .unknown) = .pending := by decide
example : check_b63be49b9f98_50 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十一条　公共汽车、电车驶入停靠站应当遵守下列规定：
（一）在停靠站一侧单排靠边停车；
（二）不得在停靠站以外的地点停车上下乘客；
（三）不得在停靠站内待客、揽客。
分项义务 · 「公共汽车、电车驶入停靠站应当遵守下列规定：」
-/
def check_b63be49b9f98_51 := review .obligation 3
theorem rule_b63be49b9f98_51 (xs : List Item) :
    check_b63be49b9f98_51 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b63be49b9f98_51 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b63be49b9f98_51 (List.replicate 3 .yes) = .clear := by decide
example : check_b63be49b9f98_51 (List.replicate 3 .unknown) = .pending := by decide
example : check_b63be49b9f98_51 (List.replicate 2 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十二条　机动车试车应当遵守下列规定：
（一）按照规定悬挂公安机关交通管理部门核发的试车号牌；
（二）由取得机动车驾驶证一年以上的驾驶人驾驶；
（三）按照公安机关交通管理部门规定的时间、路线进行；
（四）不得搭乘与试车无关的人员；
（五）不得在道路上进行制动测试。
分项义务 · 「机动车试车应当遵守下列规定：」
-/
def check_b63be49b9f98_52 := review .obligation 5
theorem rule_b63be49b9f98_52 (xs : List Item) :
    check_b63be49b9f98_52 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b63be49b9f98_52 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b63be49b9f98_52 (List.replicate 5 .yes) = .clear := by decide
example : check_b63be49b9f98_52 (List.replicate 5 .unknown) = .pending := by decide
example : check_b63be49b9f98_52 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十四条　非机动车通过有交通信号灯控制的交叉路口时，应当遵守下列规定：
（一）遇放行信号时，让先于本放行信号放行的车辆先行；
（二）左转弯时，沿非机动车禁驶区边缘或者路口中心右侧转弯；
（三）不得在非机动车禁驶区内行驶或者停车；
（四）未被交通信号放行的非机动车不得进入路口。
分项义务 · 「非机动车通过有交通信号灯控制的交叉路口时，应当遵守下列规定：」
-/
def check_b63be49b9f98_54 := review .obligation 4
theorem rule_b63be49b9f98_54 (xs : List Item) :
    check_b63be49b9f98_54 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b63be49b9f98_54 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b63be49b9f98_54 (List.replicate 4 .yes) = .clear := by decide
example : check_b63be49b9f98_54 (List.replicate 4 .unknown) = .pending := by decide
example : check_b63be49b9f98_54 (List.replicate 3 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十六条　驾驶残疾人机动轮椅车应当遵守下列规定：
（一）携带公安机关交通管理部门核发的残疾人机动轮椅车行驶证；
（二）可以载一名陪护人员，但不得从事营运。
分项义务 · 「驾驶残疾人机动轮椅车应当遵守下列规定：」
-/
def check_b63be49b9f98_56 := review .obligation 2
theorem rule_b63be49b9f98_56 (xs : List Item) :
    check_b63be49b9f98_56 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_b63be49b9f98_56 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_b63be49b9f98_56 (List.replicate 2 .yes) = .clear := by decide
example : check_b63be49b9f98_56 (List.replicate 2 .unknown) = .pending := by decide
example : check_b63be49b9f98_56 (List.replicate 1 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第五十七条　行人和乘车人应当遵守下列规定：
（一）行人应当在人行道上行走，没有人行道的，应当在距离道路右侧边缘线向左1米的范围内行走；
（二）行人不得进入高速公路、城市快速路或者其他封闭的机动车专用道；
（三）行人不得在车行道上行走或者兜售、发送物品；
（四）不得在车行道上等候车辆或者招呼营运车辆；
（五）遇有交通信号放行机动车时，未被放行的行人不得进入路口；
（六）乘坐公共汽车、电车和长途汽车，在停靠站或者指定地点依次候车，待车停稳后，先下后上；
（七）乘坐机动车不得影响驾驶人安全驾驶；
（八）明知驾驶人无驾驶证、饮酒或者身体疲劳不宜驾驶的，不得乘坐；
（九）乘坐货运机动车时，不得站立或者坐在车厢栏板上；
（十）乘坐二轮摩托车时，只准在后座正向骑坐；
（十一）不得搭乘人力货运三轮车、轻便摩托车；不得违反规定搭乘自行车、电动自行车、残疾人机动轮椅车。
分项义务 · 「行人和乘车人应当遵守下列规定：」
-/
def check_b63be49b9f98_57 := review .obligation 11
theorem rule_b63be49b9f98_57 (xs : List Item) :
    check_b63be49b9f98_57 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_b63be49b9f98_57 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_b63be49b9f98_57 (List.replicate 11 .yes) = .clear := by decide
example : check_b63be49b9f98_57 (List.replicate 11 .unknown) = .pending := by decide
example : check_b63be49b9f98_57 (List.replicate 10 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第七十六条　本市建立道路交通安全防范责任制度。单位应当遵守下列规定：
（一）建立对本单位所属机动车的使用、保养、维修、检查制度，保持车辆符合国家安全技术标准；
（二）教育本单位人员遵守道路交通安全法律、法规，建立对本单位专职机动车驾驶人的道路交通安全教育培训、考核制度；
（三）专业运输单位录用驾驶人员驾驶机动车的，应当对驾驶人员进行资质审查和专门的道路交通安全培训考核，建立档案，并向当地公安机关交通管理部门登记备案；
（四）专业运输单位由其法定代表人负责交通安全工作，设置交通安全工作机构，并配备交通安全专职人员；
（五）接受所在地人民政府和公安机关交通管理部门的监督、检查，实现交通安全目标。
分项义务 · 「单位应当遵守下列规定：」
-/
def check_b63be49b9f98_76 := review .obligation 5
theorem rule_b63be49b9f98_76 (xs : List Item) :
    check_b63be49b9f98_76 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b63be49b9f98_76 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b63be49b9f98_76 (List.replicate 5 .yes) = .clear := by decide
example : check_b63be49b9f98_76 (List.replicate 5 .unknown) = .pending := by decide
example : check_b63be49b9f98_76 (List.replicate 4 .no) = .wrongCount := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十九条　非机动车驾驶人、行人和乘车人有下列行为之一的，处50元罚款：
（一）非机动车、行人进入高速公路、城市快速路或者其他封闭的机动车专用道的；
（二）醉酒驾驶非机动车的；
（三）驾驶残疾人机动轮椅车、电动自行车最高时速超过15公里的；
（四）非下肢残疾的人驾驶残疾人机动轮椅车的；
（五）乘坐摩托车未按照规定佩戴安全头盔的；
（六）乘车人携带易燃易爆危险品的；
（七）明知驾驶人无驾驶证、饮酒或者身体疲劳不宜驾驶机动车而乘坐的；
（八）自行车、三轮车加装动力装置。
对自行车、三轮车加装动力装置的，除给予罚款处罚外，责令拆除加装的动力装置并予以收缴。
列举情形之一 · 「非机动车驾驶人、行人和乘车人有下列行为之一的，处50元罚款：」
-/
def check_b63be49b9f98_89 := review .alternative 8
theorem rule_b63be49b9f98_89 (xs : List Item) :
    check_b63be49b9f98_89 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_b63be49b9f98_89 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_b63be49b9f98_89 (List.replicate 8 .no) = .clear := by decide
example : check_b63be49b9f98_89 (List.replicate 8 .unknown) = .pending := by decide
example : check_b63be49b9f98_89 (List.replicate 7 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
