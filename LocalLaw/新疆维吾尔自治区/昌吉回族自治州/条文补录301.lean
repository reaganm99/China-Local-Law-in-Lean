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

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第十条　城市总体规划经本级人民代表大会常务委员会审议后，由自治州人民政府报自治区人民政府审批。县人民政府所在地镇的总体规划经县人民代表大会常务委员会审议后，由县人民政府报自治州人民政府审批。
自治州人民政府审批上报的总体规划应当符合下列要求：
（一）符合自治州城镇体系规划，并且与土地利用总体规划和跨区域专项规划相衔接；
（二）综合水、土地等资源和环境承载能力，合理确定城市、镇的性质与定位、发展规模、步骤、建设标准和中心城区各项建设用地布局；
（三）自然资源、生态环境、历史文化遗产保护和传统特色风貌保持，明确空间管制要求；
（四）统筹配置城乡基础设施和公共服务设施；
（五）健全综合防灾减灾体系；
（六）符合国家和自治区规定的其他强制性内容。
分项义务 · 「自治州人民政府审批上报的总体规划应当符合下列要求：」
-/
def check_da8b8b846083_10 := review .obligation 6
theorem rule_da8b8b846083_10 (xs : List Item) :
    check_da8b8b846083_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_da8b8b846083_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_da8b8b846083_10 (List.replicate 6 .yes) = .clear := by decide
example : check_da8b8b846083_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_da8b8b846083_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文
第十一条　城市和县人民政府所在地镇以外的镇总体规划经本级人民代表大会审议后，由县（市）人民政府审批；乡规划由县（市）人民政府审批。
县（市）人民政府对上报的镇总体规划、乡规划应当符合下列要求：
（一）符合县域村镇体系规划；
（二）合理确定镇、乡的发展目标、职能、规模和空间布局，促进农村剩余劳动力向非农产业转移，加快农村牧区城镇化进程；
（三）自然资源、生态环境、历史文化遗产保护和传统特色风貌保持，明确空间管制要求；
（四）合理配置基础设施、公共服务设施和防灾减灾系统；
（五）符合国家和自治区规定的其他强制性内容的要求。
村规划经村民会议或者村民代表会议讨论同意后，由县（市）人民政府审批。村规划在审批前，应当由县（市）城乡规划主管部门组织有关部门和专家，依据上一层级规划和相关规范、标准进行审查。
县（市）域村镇体系规划中确定近期内迁并撤销的镇、乡和村，可以不编制规划。
分项义务 · 「县（市）人民政府对上报的镇总体规划、乡规划应当符合下列要求：」
-/
def check_da8b8b846083_11 := review .obligation 5
theorem rule_da8b8b846083_11 (xs : List Item) :
    check_da8b8b846083_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da8b8b846083_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da8b8b846083_11 (List.replicate 5 .yes) = .clear := by decide
example : check_da8b8b846083_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_da8b8b846083_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文
第六条　天池管委会应当贯彻新发展理念，统筹好发展与保护、发展与安全、发展与民生的关系，具体履行下列职责：
（一）依法保护天山天池风景名胜区资源与生态环境，对土壤、水质、空气、地质、林草及野生动物等实施常态化监测，落实生态保护目标责任制和损害赔偿制度，严格管控污染与生态破坏行为，确保生态系统安全稳定；
（二）组织实施天山天池风景名胜区总体规划和详细规划，制定并落实天山天池风景名胜区的具体保护管理制度；
（三）建设、维护和管理天山天池风景名胜区基础设施、保护设施和其他公共设施，改善游览条件，维护正常的游览秩序，为游客提供优质服务；
（四）推进中华民族共同体建设，研究、发掘、保护和利用天山天池风景名胜区自然资源、人文景观、地域文化和科学价值，推进文化润疆工程，促进文旅融合发展；
（五）对天山天池风景名胜区内的旅游、建设和经营活动依法进行监督和管理；
（六）自治州、阜康市人民政府及其有关部门依法委托行使的其他职权。
分项义务 · 「天池管委会应当贯彻新发展理念，统筹好发展与保护、发展与安全、发展与民生的关系，具体履行下列职责：」
-/
def check_0ca042374963_6 := review .obligation 6
theorem rule_0ca042374963_6 (xs : List Item) :
    check_0ca042374963_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0ca042374963_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0ca042374963_6 (List.replicate 6 .yes) = .clear := by decide
example : check_0ca042374963_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_0ca042374963_6 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
