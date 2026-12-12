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

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文
第十二条　具体行政行为有下列情形之一的，县级以上人民政府的法制工作机构及其所属部门的法制工作机构经本级人民政府或者本部门的授权，可以向下级人民政府或者所属部门发出《行政执法督查书》，责成限期纠正或者经本级人民政府或者本部门决定依法予以撤销或者变更：
（一）违法要求公民、法人和其他组织履行义务的；
（二）未依法履行保护公民、法人和其他组织的人身权、财产权职责以及其他法定职责的；
（三）超越法定职权、违反法定程序的；
（四）行政行为明显不适当的；
（五）其他违反法律、法规、规章规定作出具体行政行为的。
行政机关应当自收到《行政执法督查书》的15日内将改进情况书面报告发出《行政执法督查书》的法制工作机构。
行政机关对《行政执法督查书》有异议的，可以在前款规定的时间内向发出《行政执法督查书》的法制工作机构提出书面意见，要求重新调查处理。
列举情形之一 · 「具体行政行为有下列情形之一的，县级以上人民政府的法制工作机构及其所属部门的法制工作机构经本级人民政府或者本部门的授权，可以向下级人民政府或者所属部门发出《行政执法督查书》，责成限期纠正或者经本级人民政府或者本部门决定依法予以撤销或者变更：」
-/
def check_c082dad216e7_12 := review .alternative 5
theorem rule_c082dad216e7_12 (xs : List Item) :
    check_c082dad216e7_12 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_c082dad216e7_12 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_c082dad216e7_12 (List.replicate 5 .no) = .clear := by decide
example : check_c082dad216e7_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_c082dad216e7_12 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文
第十三条　有下列情形之一的，县级以上人民政府应当组织协调：
（一）不同的行政机关发布的规范性文件之间相互矛盾的；
（二）不同的行政机关对同一法律、法规、规章执行不一致的；
（三）有关行政机关对同一违法行为处理意见不一致的；
（四）其他需要协调的情形。
具体协调工作由县级以上人民政府的法制工作机构负责；法制工作机构协调不成的，报请本级人民政府决定。
经协调发出的《行政协调决定书》，有关行政机关应当执行。
列举情形之一 · 「有下列情形之一的，县级以上人民政府应当组织协调：」
-/
def check_c082dad216e7_13 := review .alternative 4
theorem rule_c082dad216e7_13 (xs : List Item) :
    check_c082dad216e7_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_c082dad216e7_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_c082dad216e7_13 (List.replicate 4 .no) = .clear := by decide
example : check_c082dad216e7_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_c082dad216e7_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文
第十五条　省人民政府负责组织领导自贸试验区建设和管理工作。
省自贸试验区工作机构负责组织推进、统筹协调自贸试验区建设和发展工作，履行下列职责：
（一）贯彻执行国家有关自由贸易试验区建设的方针政策和法律、法规；
（二）研究拟定自贸试验区的发展规划、政策措施和相关制度；
（三）推进落实自贸试验区各项改革试点任务，总结评估、复制推广自贸试验区形成的改革创新经验；
（四）统计发布自贸试验区相关公共信息；
（五）开展对外宣传交流；
（六）协调、研究和解决自贸试验区建设和发展中的难点和问题；
（七）调度、监督、检查、考核各片区工作进展情况；
（八）完成省委、省人民政府交办的其他任务。
分项义务 · 「省自贸试验区工作机构负责组织推进、统筹协调自贸试验区建设和发展工作，履行下列职责：」
-/
def check_91637a509686_15 := review .obligation 8
theorem rule_91637a509686_15 (xs : List Item) :
    check_91637a509686_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_91637a509686_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_91637a509686_15 (List.replicate 8 .yes) = .clear := by decide
example : check_91637a509686_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_91637a509686_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文
第十七条　片区管理机构负责本片区建设和管理的具体工作，履行下列职责：
（一）贯彻落实国家和本省有关自由贸易试验区的决策部署和改革措施，围绕沿边和跨境特色，根据片区实际开展自主创新改革；
（二）组织实施片区发展规划，统筹片区产业布局和开发建设；
（三）统筹推进片区贸易、投资、资金流动、交通运输、人员往来自由便利、数据安全有序流动和产业发展等工作；
（四）统筹协调片区综合监管和行政管理工作，完善事中事后监管，优化营商环境；
（五）统筹开展片区招商引资，为企业和相关机构提供指导、咨询和服务；
（六）履行省、片区所在地州（市）人民政府赋予的其他职责。
分项义务 · 「片区管理机构负责本片区建设和管理的具体工作，履行下列职责：」
-/
def check_91637a509686_17 := review .obligation 6
theorem rule_91637a509686_17 (xs : List Item) :
    check_91637a509686_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_91637a509686_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_91637a509686_17 (List.replicate 6 .yes) = .clear := by decide
example : check_91637a509686_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_91637a509686_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文
第二条　本省行政区域内的专利促进与保护活动，适用本条例。
本条例所称的专利促进与保护活动包括：专利的创造、运用、保护、管理以及与其相关的活动。
地域和事项 · 「本省行政区域内的专利促进与保护活动，适用本条例。」
-/
def domain_8db0bf5a8a17_2 : Domain := ⟨"云南省", "", "的专利促进与保护活动", false⟩
def check_8db0bf5a8a17_2 := route domain_8db0bf5a8a17_2
theorem rule_8db0bf5a8a17_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8db0bf5a8a17_2 p c fact other = .included ↔ territory domain_8db0bf5a8a17_2 p c ∧
    fact domain_8db0bf5a8a17_2.subject = .yes ∧ (domain_8db0bf5a8a17_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8db0bf5a8a17_2 p c fact other
example : check_8db0bf5a8a17_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_8db0bf5a8a17_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8db0bf5a8a17_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文
第二十条　有下列情形之一的，国有企业、事业单位应当进行专利资产评估：
（一）以专利技术作价入股的；
（二）专利权质押的；
（三）重组、变更、上市、清算、破产涉及专利权的；
（四）引进、输出专利技术的；
（五）法律、法规规定需要进行专利资产评估的其他情形。
鼓励非国有资产占有单位在发生变更、终止、产权变动及专利权转让、质押等涉及专利时，进行专利资产评估。
省人民政府管理专利工作的部门会同有关部门制定专利资产评估管理办法，对专利资产评估给予指导和监督。
列举情形之一 · 「有下列情形之一的，国有企业、事业单位应当进行专利资产评估：」
-/
def check_8db0bf5a8a17_20 := review .alternative 5
theorem rule_8db0bf5a8a17_20 (xs : List Item) :
    check_8db0bf5a8a17_20 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_8db0bf5a8a17_20 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_8db0bf5a8a17_20 (List.replicate 5 .no) = .clear := by decide
example : check_8db0bf5a8a17_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_8db0bf5a8a17_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文
第二条　本省行政区域内中医药事业发展以及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内中医药事业发展以及相关监督管理活动，适用本条例。」
-/
def domain_e0158d0e7f7b_2 : Domain := ⟨"云南省", "", "中医药事业发展以及相关监督管理活动", false⟩
def check_e0158d0e7f7b_2 := route domain_e0158d0e7f7b_2
theorem rule_e0158d0e7f7b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0158d0e7f7b_2 p c fact other = .included ↔ territory domain_e0158d0e7f7b_2 p c ∧
    fact domain_e0158d0e7f7b_2.subject = .yes ∧ (domain_e0158d0e7f7b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0158d0e7f7b_2 p c fact other
example : check_e0158d0e7f7b_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e0158d0e7f7b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0158d0e7f7b_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文
第二条　本条例适用于本省行政区域内促进中小企业发展的活动。
本条例所称中小企业，是指依法设立，依据国务院批准的中小企业划分标准确定的中型企业、小型企业和微型企业。
地域和事项 · 「本条例适用于本省行政区域内促进中小企业发展的活动。」
-/
def domain_4c7f832d92d2_2 : Domain := ⟨"云南省", "", "促进中小企业发展的活动", false⟩
def check_4c7f832d92d2_2 := route domain_4c7f832d92d2_2
theorem rule_4c7f832d92d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c7f832d92d2_2 p c fact other = .included ↔ territory domain_4c7f832d92d2_2 p c ∧
    fact domain_4c7f832d92d2_2.subject = .yes ∧ (domain_4c7f832d92d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c7f832d92d2_2 p c fact other
example : check_4c7f832d92d2_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4c7f832d92d2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c7f832d92d2_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文
第二十条　举办人才招聘洽谈会必须遵守下列规定：
（一）主办单位应当对招聘单位进行资格审查；
（二）洽谈会名称、内容符合主办单位的业务范围；
（三）有固定的场所、严密的组织方案和安全保卫措施。
严禁以人才招聘为名谋取不正当利益。
分项义务 · 「举办人才招聘洽谈会必须遵守下列规定：」
-/
def check_0f5246af47fb_20 := review .obligation 3
theorem rule_0f5246af47fb_20 (xs : List Item) :
    check_0f5246af47fb_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0f5246af47fb_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0f5246af47fb_20 (List.replicate 3 .yes) = .clear := by decide
example : check_0f5246af47fb_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_0f5246af47fb_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文
第二条　本条例适用于本省行政区域内的各类企业及其职工、城镇个体经济组织及其从业人员和其他从业人员（以下统称用人单位及其从业人员），以及离退休人员。
地域和事项 · 「本条例适用于本省行政区域内的各类企业及其职工、城镇个体经济组织及其从业人员和其他从业人员（以下统称用人单位及其从业人员），以及离退休人员。」
-/
def domain_b22d08aeb300_2 : Domain := ⟨"云南省", "", "的各类企业及其职工、城镇个体经济组织及其从业人员和其他从业人员（以下统称用人单位及其从业人员），以及离退休人员", false⟩
def check_b22d08aeb300_2 := route domain_b22d08aeb300_2
theorem rule_b22d08aeb300_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b22d08aeb300_2 p c fact other = .included ↔ territory domain_b22d08aeb300_2 p c ∧
    fact domain_b22d08aeb300_2.subject = .yes ∧ (domain_b22d08aeb300_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b22d08aeb300_2 p c fact other
example : check_b22d08aeb300_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b22d08aeb300_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b22d08aeb300_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第二条　本省行政区域内优化营商环境活动，适用本条例。
本条例所称营商环境，是指企业、个体工商户等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
本条例对优化营商环境未作出规定的，依照法律、行政法规的有关规定执行。
地域和事项 · 「本省行政区域内优化营商环境活动，适用本条例。」
-/
def domain_dbcf27b4b922_2 : Domain := ⟨"云南省", "", "优化营商环境活动", false⟩
def check_dbcf27b4b922_2 := route domain_dbcf27b4b922_2
theorem rule_dbcf27b4b922_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dbcf27b4b922_2 p c fact other = .included ↔ territory domain_dbcf27b4b922_2 p c ∧
    fact domain_dbcf27b4b922_2.subject = .yes ∧ (domain_dbcf27b4b922_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dbcf27b4b922_2 p c fact other
example : check_dbcf27b4b922_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_dbcf27b4b922_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dbcf27b4b922_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第二十一条　办理政务服务事项，应当根据实际情况，实行首问负责、首办负责、一次告知、一窗受理、当场办结、一次办结、限时办结等工作制度，推行预约服务、延时服务、帮办代办、并联审批、联合审批、集成办理等优化服务举措。
政务服务实施机构办理政务服务事项应当遵守下列规定：
（一）按照统一公布的办事指南实施政务服务，不得对申请人提出超出办事指南范围的要求；
（二）办事指南应当对法律、法规、规章的兜底条款所指具体要求进行明确，凡无法明确的，不得列入办事指南；
（三）需要申请人补正有关材料、手续的，一次性告知需要补正的内容；
（四）能够通过信息共享或者网络核验获取的信息以及前序环节已收取的材料，不得要求申请人重复提供；
（五）已经在线收取规范化电子材料的，不得要求申请人再提供纸质材料；
（六）应当由政务服务实施机构调查核实的信息，不得要求申请人提供；
（七）需要实施现场踏勘、现场核查、技术审查、听证论证等特殊程序的，应当及时安排、限时办结。
加快推动电子证照、电子证明、电子印章、电子签名、电子档案等在政务服务工作中的推广应用和互信互认，符合法律、法规规定的，与纸质版本具有同等法律效力。
分项义务 · 「政务服务实施机构办理政务服务事项应当遵守下列规定：」
-/
def check_dbcf27b4b922_21 := review .obligation 7
theorem rule_dbcf27b4b922_21 (xs : List Item) :
    check_dbcf27b4b922_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_dbcf27b4b922_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_dbcf27b4b922_21 (List.replicate 7 .yes) = .clear := by decide
example : check_dbcf27b4b922_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_dbcf27b4b922_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文
第四十五条　商业银行等金融机构应当按照向社会公开的服务标准、资费标准和办理时限等开展服务，不得实施下列行为：
（一）在授信中设置不合理条件，对民营企业、中小企业设置歧视性要求、限制性门槛；
（二）在授信中以贷转存、存贷挂钩，强制搭售保险、理财等产品；
（三）无正当理由抽贷、断贷、压贷；
（四）违规向市场主体收取不合理费用；
（五）转嫁依法依规应当由金融机构承担的费用；
（六）设置其他不合理限制条件。
分项禁止 · 「商业银行等金融机构应当按照向社会公开的服务标准、资费标准和办理时限等开展服务，不得实施下列行为：」
-/
def check_dbcf27b4b922_45 := review .prohibition 6
theorem rule_dbcf27b4b922_45 (xs : List Item) :
    check_dbcf27b4b922_45 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_dbcf27b4b922_45 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_dbcf27b4b922_45 (List.replicate 6 .no) = .clear := by decide
example : check_dbcf27b4b922_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_dbcf27b4b922_45 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文
第二条　本省行政区域内的公共体育设施以及机关、团体、学校和企业、事业单位的专用体育设施的建设和管理，适用本条例。
地域和事项 · 「本省行政区域内的公共体育设施以及机关、团体、学校和企业、事业单位的专用体育设施的建设和管理，适用本条例。」
-/
def domain_700b1c6fe47b_2 : Domain := ⟨"云南省", "", "的公共体育设施以及机关、团体、学校和企业、事业单位的专用体育设施的建设和管理", false⟩
def check_700b1c6fe47b_2 := route domain_700b1c6fe47b_2
theorem rule_700b1c6fe47b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_700b1c6fe47b_2 p c fact other = .included ↔ territory domain_700b1c6fe47b_2 p c ∧
    fact domain_700b1c6fe47b_2.subject = .yes ∧ (domain_700b1c6fe47b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_700b1c6fe47b_2 p c fact other
example : check_700b1c6fe47b_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_700b1c6fe47b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_700b1c6fe47b_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文
第二条　本省行政区域内的信息资源开发利用、信息技术推广应用、信息产业发展以及信息安全保障和相关管理等活动，适用本条例。
地域和事项 · 「本省行政区域内的信息资源开发利用、信息技术推广应用、信息产业发展以及信息安全保障和相关管理等活动，适用本条例。」
-/
def domain_e153af2ce67c_2 : Domain := ⟨"云南省", "", "的信息资源开发利用、信息技术推广应用、信息产业发展以及信息安全保障和相关管理等活动", false⟩
def check_e153af2ce67c_2 := route domain_e153af2ce67c_2
theorem rule_e153af2ce67c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e153af2ce67c_2 p c fact other = .included ↔ territory domain_e153af2ce67c_2 p c ∧
    fact domain_e153af2ce67c_2.subject = .yes ∧ (domain_e153af2ce67c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e153af2ce67c_2 p c fact other
example : check_e153af2ce67c_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e153af2ce67c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e153af2ce67c_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文
第五条　县级以上人民政府体育行政主管部门负责本行政区域内的全民健身工作，履行下列职责：
（一）宣传贯彻全民健身的法律、法规和规章；
（二）编制全民健身中长期规划和年度计划；
（三）组织指导体育健身活动，实施国家体育锻炼标准，研究和推广科学的体育健身方法；
（四）组织实施国民体质监测和检测，定期公布国民体质状况；
（五）管理、培训、考核、评定社会体育指导员；
（六）参与有关部门新建公共体育设施规划的编制，对居民住宅区体育设施的建设进行指导和监督；
（七）对全民健身活动实施监督管理；
（八）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府体育行政主管部门负责本行政区域内的全民健身工作，履行下列职责：」
-/
def check_f94b97ff836f_5 := review .obligation 8
theorem rule_f94b97ff836f_5 (xs : List Item) :
    check_f94b97ff836f_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f94b97ff836f_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f94b97ff836f_5 (List.replicate 8 .yes) = .clear := by decide
example : check_f94b97ff836f_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_f94b97ff836f_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文
第三条　本省行政区域内公共图书馆的设立、运行与服务等活动，适用本条例。
地域和事项 · 「本省行政区域内公共图书馆的设立、运行与服务等活动，适用本条例。」
-/
def domain_3da02191aee0_3 : Domain := ⟨"云南省", "", "公共图书馆的设立、运行与服务等活动", false⟩
def check_3da02191aee0_3 := route domain_3da02191aee0_3
theorem rule_3da02191aee0_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3da02191aee0_3 p c fact other = .included ↔ territory domain_3da02191aee0_3 p c ∧
    fact domain_3da02191aee0_3.subject = .yes ∧ (domain_3da02191aee0_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_3da02191aee0_3 p c fact other
example : check_3da02191aee0_3 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_3da02191aee0_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3da02191aee0_3 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文
第三十七条　读者在公共图书馆应当遵守下列规定：
（一）遵守公共图书馆相关规定，自觉维护公共图书馆秩序；
（二）爱护公共图书馆的文献信息和设施设备；
（三）合法利用公共图书馆文献信息；
（四）妥善保管并按照规定期限归还所借文献信息；
（五）法律、法规规定的其他义务。
分项义务 · 「读者在公共图书馆应当遵守下列规定：」
-/
def check_3da02191aee0_37 := review .obligation 5
theorem rule_3da02191aee0_37 (xs : List Item) :
    check_3da02191aee0_37 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3da02191aee0_37 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3da02191aee0_37 (List.replicate 5 .yes) = .clear := by decide
example : check_3da02191aee0_37 (List.replicate 5 .unknown) = .pending := by decide
example : check_3da02191aee0_37 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190389da1c64849
原文
第二十二条　警务辅助人员应当履行下列义务：
（一）遵守法律、法规和规章；
（二）服从公安机关管理和监督，听从人民警察指挥；
（三）执行工作规范，遵守警务纪律和工作纪律；
（四）遵守保密规定，服从保密管理；
（五）爱岗敬业、忠于职守、廉洁奉公；
（六）遵守社会公德，尊重社会公序良俗；
（七）法律、法规、规章规定和劳动合同约定的其他义务。
分项义务 · 「警务辅助人员应当履行下列义务：」
-/
def check_78a7762085a8_22 := review .obligation 7
theorem rule_78a7762085a8_22 (xs : List Item) :
    check_78a7762085a8_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_78a7762085a8_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_78a7762085a8_22 (List.replicate 7 .yes) = .clear := by decide
example : check_78a7762085a8_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_78a7762085a8_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第二条　本省行政区域内国道、省道、县道、乡道和纳入农村公路规划的村道的公路路政管理和服务，适用本条例。
本条例所称公路路政，是指对公路、公路用地、公路附属设施（以下统称公路路产）和公路建筑控制区及其周边公路保护规定区域（以下统称公路路域）依法实施保护和管理的行政活动。
地域和事项 · 「本省行政区域内国道、省道、县道、乡道和纳入农村公路规划的村道的公路路政管理和服务，适用本条例。」
-/
def domain_cf49fd4f3a54_2 : Domain := ⟨"云南省", "", "国道、省道、县道、乡道和纳入农村公路规划的村道的公路路政管理和服务", false⟩
def check_cf49fd4f3a54_2 := route domain_cf49fd4f3a54_2
theorem rule_cf49fd4f3a54_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cf49fd4f3a54_2 p c fact other = .included ↔ territory domain_cf49fd4f3a54_2 p c ∧
    fact domain_cf49fd4f3a54_2.subject = .yes ∧ (domain_cf49fd4f3a54_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cf49fd4f3a54_2 p c fact other
example : check_cf49fd4f3a54_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_cf49fd4f3a54_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cf49fd4f3a54_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第八条　公路路政管理机构依法履行下列职责：
（一）宣传、贯彻公路路政管理的法律、法规和规章；
（二）保护公路路产，监督管理公路路域；
（三）实施公路路政巡查；
（四）参与公路工程交工、竣工验收；
（五）查处违反路政管理法律法规的行为；
（六）法律法规规定的其他职责。
分项义务 · 「公路路政管理机构依法履行下列职责：」
-/
def check_cf49fd4f3a54_8 := review .obligation 6
theorem rule_cf49fd4f3a54_8 (xs : List Item) :
    check_cf49fd4f3a54_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cf49fd4f3a54_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cf49fd4f3a54_8 (List.replicate 6 .yes) = .clear := by decide
example : check_cf49fd4f3a54_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_cf49fd4f3a54_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文
第十条　公路路政管理执法人员在履行路政管理职责时，应当遵守下列规定：
（一）遵循便民原则，提高办事效率，提供优质服务；
（二）规范着装、佩戴标志、持证上岗；
（三）遵守执法程序和要求，公正文明执法。
分项义务 · 「公路路政管理执法人员在履行路政管理职责时，应当遵守下列规定：」
-/
def check_cf49fd4f3a54_10 := review .obligation 3
theorem rule_cf49fd4f3a54_10 (xs : List Item) :
    check_cf49fd4f3a54_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cf49fd4f3a54_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cf49fd4f3a54_10 (List.replicate 3 .yes) = .clear := by decide
example : check_cf49fd4f3a54_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_cf49fd4f3a54_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文
第二条　本省行政区域内从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动，适用本条例。
本条例所称农作物种子（以下简称种子），是指农作物的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「本省行政区域内从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动，适用本条例。」
-/
def domain_013ccef456ad_2 : Domain := ⟨"云南省", "", "从事农作物种质资源保护利用、品种选育、种子生产经营和管理等活动", false⟩
def check_013ccef456ad_2 := route domain_013ccef456ad_2
theorem rule_013ccef456ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_013ccef456ad_2 p c fact other = .included ↔ territory domain_013ccef456ad_2 p c ∧
    fact domain_013ccef456ad_2.subject = .yes ∧ (domain_013ccef456ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_013ccef456ad_2 p c fact other
example : check_013ccef456ad_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_013ccef456ad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_013ccef456ad_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文
第二条　本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。
本条例所称农村公路,是指纳入农村公路规划，并按照国家和本省制定的公路建设技术标准修建的县道、乡道和村道。
地域和事项 · 「本省行政区域内农村公路的规划、建设、养护和管理，适用本条例。」
-/
def domain_d68e3d3cfcfe_2 : Domain := ⟨"云南省", "", "农村公路的规划、建设、养护和管理", false⟩
def check_d68e3d3cfcfe_2 := route domain_d68e3d3cfcfe_2
theorem rule_d68e3d3cfcfe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d68e3d3cfcfe_2 p c fact other = .included ↔ territory domain_d68e3d3cfcfe_2 p c ∧
    fact domain_d68e3d3cfcfe_2.subject = .yes ∧ (domain_d68e3d3cfcfe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d68e3d3cfcfe_2 p c fact other
example : check_d68e3d3cfcfe_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d68e3d3cfcfe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d68e3d3cfcfe_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文
第二条　本省行政区域内的农村扶贫开发及其管理活动，适用本条例。
本条例所称农村扶贫开发，是指国家机关、社会各界和个人帮助农村贫困地区和贫困人口提高发展能力，实现脱贫致富的活动。
地域和事项 · 「本省行政区域内的农村扶贫开发及其管理活动，适用本条例。」
-/
def domain_ec6f9c60497f_2 : Domain := ⟨"云南省", "", "的农村扶贫开发及其管理活动", false⟩
def check_ec6f9c60497f_2 := route domain_ec6f9c60497f_2
theorem rule_ec6f9c60497f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec6f9c60497f_2 p c fact other = .included ↔ territory domain_ec6f9c60497f_2 p c ∧
    fact domain_ec6f9c60497f_2.subject = .yes ∧ (domain_ec6f9c60497f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec6f9c60497f_2 p c fact other
example : check_ec6f9c60497f_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ec6f9c60497f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec6f9c60497f_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文
第三十三条　从事出版物发行经营活动的单位和个人应当遵守下列规定：
（一）亮证经营；
（二）不得经营非法出版物或者含有法律、法规禁止内容的出版物；
（三）不得张贴法律、法规禁止的或者有欺诈内容的文字广告、宣传画；
（四）不得涂改、复制、租借、转让出版物经营许可证；
（五）不得超越经营范围，自行变更经营方式。
分项义务 · 「从事出版物发行经营活动的单位和个人应当遵守下列规定：」
-/
def check_2599469c35d0_33 := review .obligation 5
theorem rule_2599469c35d0_33 (xs : List Item) :
    check_2599469c35d0_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2599469c35d0_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2599469c35d0_33 (List.replicate 5 .yes) = .clear := by decide
example : check_2599469c35d0_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_2599469c35d0_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文
第二条　本省行政区域内创建生态文明建设排头兵的相关活动，适用本条例。
本条例所称生态文明建设排头兵，是指以习近平生态文明思想为指导，把生态文明建设放在突出的战略位置，融入经济建设、政治建设、文化建设、社会建设各方面和全过程，建立健全生态文明体系，全面提升全社会的生态文明意识，弘扬民族优秀生态文化，推动我省生态文明建设达到全国领先水平。
地域和事项 · 「本省行政区域内创建生态文明建设排头兵的相关活动，适用本条例。」
-/
def domain_289c28b8adbc_2 : Domain := ⟨"云南省", "", "创建生态文明建设排头兵的相关活动", false⟩
def check_289c28b8adbc_2 := route domain_289c28b8adbc_2
theorem rule_289c28b8adbc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_289c28b8adbc_2 p c fact other = .included ↔ territory domain_289c28b8adbc_2 p c ∧
    fact domain_289c28b8adbc_2.subject = .yes ∧ (domain_289c28b8adbc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_289c28b8adbc_2 p c fact other
example : check_289c28b8adbc_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_289c28b8adbc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_289c28b8adbc_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第二条　本省行政区域内医疗机构的设置、登记、校验、执业以及对其监督管理和医疗纠纷预防处置等活动，适用本条例。
本条例所称医疗机构，是指综合医院、中医医院、中西医结合医院、民族医医院、专科医院、康复医院，妇幼保健院、社区卫生服务中心（站）、卫生院（站、所、室）、疗养院、门诊部、诊所、医务室、卫生保健所、急救中心（站）、临床检验中心，专科疾病防治院（站、所）、护理院（站）和国家规定的其他诊疗机构。
地域和事项 · 「本省行政区域内医疗机构的设置、登记、校验、执业以及对其监督管理和医疗纠纷预防处置等活动，适用本条例。」
-/
def domain_eb51bd8a8dac_2 : Domain := ⟨"云南省", "", "医疗机构的设置、登记、校验、执业以及对其监督管理和医疗纠纷预防处置等活动", false⟩
def check_eb51bd8a8dac_2 := route domain_eb51bd8a8dac_2
theorem rule_eb51bd8a8dac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb51bd8a8dac_2 p c fact other = .included ↔ territory domain_eb51bd8a8dac_2 p c ∧
    fact domain_eb51bd8a8dac_2.subject = .yes ∧ (domain_eb51bd8a8dac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb51bd8a8dac_2 p c fact other
example : check_eb51bd8a8dac_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_eb51bd8a8dac_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb51bd8a8dac_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第七条　申请设置医疗机构，应当提交下列材料：
（一）设置申请书；
（二）设置可行性研究报告；
（三）选址报告和建筑设计平面图；
（四）拟设置医疗机构的法定代表人或者负责人身份证明和银行出具的资信证明。
分项义务 · 「申请设置医疗机构，应当提交下列材料：」
-/
def check_eb51bd8a8dac_7 := review .obligation 4
theorem rule_eb51bd8a8dac_7 (xs : List Item) :
    check_eb51bd8a8dac_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eb51bd8a8dac_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eb51bd8a8dac_7 (List.replicate 4 .yes) = .clear := by decide
example : check_eb51bd8a8dac_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_eb51bd8a8dac_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文
第十四条　设置医疗机构申请人在完成《设置医疗机构批准书》核准的事项后，应当向批准其设置的卫生行政部门办理执业登记。
办理执业登记，应当提交下列材料：
（一）《设置医疗机构批准书》；
（二）符合规定的医疗机构基本标准说明和规章制度；
（三）符合规定的名称、组织机构、场所的证明材料；
（四）与开展业务相适应的专业卫生技术人员资格证书、执业证书、聘用合同的复印件；
（五）与开展业务相适应的经费证明、设施设备购进证明，以及符合规定的消防、供电供水、医疗废物和污水处理等必要设施的证明材料；
（六）新建、改建或者扩建的建筑设施竣工验收报告。
分项义务 · 「办理执业登记，应当提交下列材料：」
-/
def check_eb51bd8a8dac_14 := review .obligation 6
theorem rule_eb51bd8a8dac_14 (xs : List Item) :
    check_eb51bd8a8dac_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eb51bd8a8dac_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eb51bd8a8dac_14 (List.replicate 6 .yes) = .clear := by decide
example : check_eb51bd8a8dac_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_eb51bd8a8dac_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第三条　本省行政区域内历史文化名城、名镇、名村、名街的保护和管理，适用本条例。
地域和事项 · 「本省行政区域内历史文化名城、名镇、名村、名街的保护和管理，适用本条例。」
-/
def domain_de6d0d43c97f_3 : Domain := ⟨"云南省", "", "历史文化名城、名镇、名村、名街的保护和管理", false⟩
def check_de6d0d43c97f_3 := route domain_de6d0d43c97f_3
theorem rule_de6d0d43c97f_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_de6d0d43c97f_3 p c fact other = .included ↔ territory domain_de6d0d43c97f_3 p c ∧
    fact domain_de6d0d43c97f_3.subject = .yes ∧ (domain_de6d0d43c97f_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_de6d0d43c97f_3 p c fact other
example : check_de6d0d43c97f_3 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_de6d0d43c97f_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_de6d0d43c97f_3 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文
第二十三条　历史文化名城、名镇、名村、名街所在地县级人民政府规划（建设）、文物行政主管部门应当对保护区内的建筑物、构筑物进行全面调查，对重要的建筑物、构筑物建立档案，档案应当包括下列内容：
（一）建筑物、构筑物的有关技术资料；
（二）建筑物、构筑物的使用现状和权属变化情况；
（三）修缮、装饰装修形成的文字、图纸、图片、影像等资料；
（四）规划、测绘信息记录和相关资料。
分项义务 · 「历史文化名城、名镇、名村、名街所在地县级人民政府规划（建设）、文物行政主管部门应当对保护区内的建筑物、构筑物进行全面调查，对重要的建筑物、构筑物建立档案，档案应当包括下列内容：」
-/
def check_de6d0d43c97f_23 := review .obligation 4
theorem rule_de6d0d43c97f_23 (xs : List Item) :
    check_de6d0d43c97f_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_de6d0d43c97f_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_de6d0d43c97f_23 (List.replicate 4 .yes) = .clear := by decide
example : check_de6d0d43c97f_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_de6d0d43c97f_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文
第十条　选举委员会履行下列职责：
（一）主持本级人大代表的选举；
（二）宣传贯彻执行有关选举的法律、法规，及时公布选举信息；
（三）制定选举工作计划，培训选举工作人员；划分选区，分配各选区应选代表的名额，确定选举日期；
（四）指导各选区进行选民登记，审查选民资格，公布选民名单，受理对于选民名单不同意见的申诉，并作出决定；
（五）了解核实并组织介绍代表候选人的情况；根据较多数选民的意见，确定和公布正式代表候选人名单；
（六）确定选举结果是否有效，公布当选代表名单；
（七）负责选举工作文书档案的整理和移交工作；
（八）法律法规规定的其他职责。
分项义务 · 「选举委员会履行下列职责：」
-/
def check_dbd3652ddcc7_10 := review .obligation 8
theorem rule_dbd3652ddcc7_10 (xs : List Item) :
    check_dbd3652ddcc7_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_dbd3652ddcc7_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_dbd3652ddcc7_10 (List.replicate 8 .yes) = .clear := by decide
example : check_dbd3652ddcc7_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_dbd3652ddcc7_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019added802934f8
原文
第四条　人大街道工委依法履行下列职责：
（一）宣传贯彻宪法、法律、法规和县级以上人民代表大会及其常务委员会的决议、决定；
（二）联系街道辖区内的各级人大代表，负责街道辖区内人大代表活动阵地管理运行、人大代表履职服务平台推广使用以及设有人大基层立法联系点的日常联络工作，组织和协助街道辖区内的各级人大代表开展联系人民群众的活动，听取和反映街道辖区内各级人大代表和人民群众的意见和要求；
（三）组织街道辖区内的各级人大代表，围绕经济社会发展和关系人民群众切身利益、社会普遍关注的重大问题开展活动，提出意见和建议；
（四）为街道辖区内的县级人大代表出席人民代表大会会议、参加闭会期间履职活动提供服务保障，协助县级人大代表提出议案与建议、批评和意见，协调和督促涉及本街道工作的各级人大代表建议、批评和意见办理工作；
（五）指导街道辖区内人民群众有序参与民主管理；
（六）依法应当履行的其他职责。
分项义务 · 「人大街道工委依法履行下列职责：」
-/
def check_e59ace26e153_4 := review .obligation 6
theorem rule_e59ace26e153_4 (xs : List Item) :
    check_e59ace26e153_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e59ace26e153_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e59ace26e153_4 (List.replicate 6 .yes) = .clear := by decide
example : check_e59ace26e153_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_e59ace26e153_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第二条　本条例适用于本省行政区域内家庭暴力的预防、处置、救助等相关活动。
地域和事项 · 「本条例适用于本省行政区域内家庭暴力的预防、处置、救助等相关活动。」
-/
def domain_169c35ea7c19_2 : Domain := ⟨"云南省", "", "家庭暴力的预防、处置、救助等相关活动", false⟩
def check_169c35ea7c19_2 := route domain_169c35ea7c19_2
theorem rule_169c35ea7c19_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_169c35ea7c19_2 p c fact other = .included ↔ territory domain_169c35ea7c19_2 p c ∧
    fact domain_169c35ea7c19_2.subject = .yes ∧ (domain_169c35ea7c19_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_169c35ea7c19_2 p c fact other
example : check_169c35ea7c19_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_169c35ea7c19_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_169c35ea7c19_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文
第七条　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：
（一）组织开展反家庭暴力法律法规的宣传、实施和督促检查工作；
（二）负责同级人民政府反家庭暴力工作协调机制的组织实施，研究解决反家庭暴力工作的重大问题；
（三）建立健全家庭暴力预防、处置、救助多部门联动工作机制；
（四）建立健全反家庭暴力监测和信息共享制度；
（五）组织开展与反家庭暴力相关的其他工作。
分项义务 · 「县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促有关部门做好反家庭暴力工作，履行下列职责：」
-/
def check_169c35ea7c19_7 := review .obligation 5
theorem rule_169c35ea7c19_7 (xs : List Item) :
    check_169c35ea7c19_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_169c35ea7c19_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_169c35ea7c19_7 (List.replicate 5 .yes) = .clear := by decide
example : check_169c35ea7c19_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_169c35ea7c19_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文
第二条　本省行政区域内新型墙体材料的研究、开发、生产、销售、使用和监督管理，适用本条例。
本条例所称的新型墙体材料，是指符合国家产业政策，有利于资源综合利用、环境保护、节约土地资源和能源，以非粘土为原料生产的，用于建筑物墙体的建材产品。
新型墙体材料的范围按照国家和本省公布的新型墙体材料目录确定。
地域和事项 · 「本省行政区域内新型墙体材料的研究、开发、生产、销售、使用和监督管理，适用本条例。」
-/
def domain_224995b3831f_2 : Domain := ⟨"云南省", "", "新型墙体材料的研究、开发、生产、销售、使用和监督管理", false⟩
def check_224995b3831f_2 := route domain_224995b3831f_2
theorem rule_224995b3831f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_224995b3831f_2 p c fact other = .included ↔ territory domain_224995b3831f_2 p c ∧
    fact domain_224995b3831f_2.subject = .yes ∧ (domain_224995b3831f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_224995b3831f_2 p c fact other
example : check_224995b3831f_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_224995b3831f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_224995b3831f_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文
第二条　本省行政区域内发展规划的制定、实施及其管理，适用本条例。
本条例所称发展规划，是指县级以上人民政府对一定时期、范围内的国民经济和社会发展以及空间秩序的战略谋划与总体部署，包括国民经济和社会发展规划纲要（以下简称规划纲要）、主体功能区规划、区域发展规划和专项发展规划。
地域和事项 · 「本省行政区域内发展规划的制定、实施及其管理，适用本条例。」
-/
def domain_d41f376829e3_2 : Domain := ⟨"云南省", "", "发展规划的制定、实施及其管理", false⟩
def check_d41f376829e3_2 := route domain_d41f376829e3_2
theorem rule_d41f376829e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d41f376829e3_2 p c fact other = .included ↔ territory domain_d41f376829e3_2 p c ∧
    fact domain_d41f376829e3_2.subject = .yes ∧ (domain_d41f376829e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d41f376829e3_2 p c fact other
example : check_d41f376829e3_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d41f376829e3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d41f376829e3_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文
第二十四条　县级以上人民政府及其有关部门在发展规划实施过程中应当遵守下列规定：
（一）依据发展规划审批、核准项目；
（二）采取措施确保发展规划约束性指标完成；
（三）对不符合发展规划政策导向的建设项目，不得审批、核准和备案；
（四）制定政策、开发利用资源、安排财政支出时，不得违反发展规划的强制性规定；
（五）对列入发展规划的重大项目，在土地、资金和人才等方面优先保障。
分项义务 · 「县级以上人民政府及其有关部门在发展规划实施过程中应当遵守下列规定：」
-/
def check_d41f376829e3_24 := review .obligation 5
theorem rule_d41f376829e3_24 (xs : List Item) :
    check_d41f376829e3_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d41f376829e3_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d41f376829e3_24 (List.replicate 5 .yes) = .clear := by decide
example : check_d41f376829e3_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_d41f376829e3_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文
第二条　本省行政区域内口岸开放与建设、运行与发展、通关服务优化、环境保障等工作，适用本条例。
本条例所称口岸，是指供人员、货物、物品和交通工具直接出入国（关、边）境的港口、机场、车站、跨境通道等，包括航空口岸、水运口岸、公路口岸、铁路口岸。
地域和事项 · 「本省行政区域内口岸开放与建设、运行与发展、通关服务优化、环境保障等工作，适用本条例。」
-/
def domain_0d599cdc0152_2 : Domain := ⟨"云南省", "", "口岸开放与建设、运行与发展、通关服务优化、环境保障等工作", false⟩
def check_0d599cdc0152_2 := route domain_0d599cdc0152_2
theorem rule_0d599cdc0152_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d599cdc0152_2 p c fact other = .included ↔ territory domain_0d599cdc0152_2 p c ∧
    fact domain_0d599cdc0152_2.subject = .yes ∧ (domain_0d599cdc0152_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d599cdc0152_2 p c fact other
example : check_0d599cdc0152_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_0d599cdc0152_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d599cdc0152_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第二条　本省行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。
地域和事项 · 「本省行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。」
-/
def domain_1e78d0a27883_2 : Domain := ⟨"云南省", "", "司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理", false⟩
def check_1e78d0a27883_2 := route domain_1e78d0a27883_2
theorem rule_1e78d0a27883_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1e78d0a27883_2 p c fact other = .included ↔ territory domain_1e78d0a27883_2 p c ∧
    fact domain_1e78d0a27883_2.subject = .yes ∧ (domain_1e78d0a27883_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1e78d0a27883_2 p c fact other
example : check_1e78d0a27883_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_1e78d0a27883_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1e78d0a27883_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第十九条　司法鉴定机构应当履行下列职责：
（一）建立健全执业、收费、公示、鉴定材料、业务档案、财务、投诉处理等管理制度；
（二）在登记的业务范围内接受司法鉴定委托，指派司法鉴定人并组织实施司法鉴定，按照规定或者约定的时限完成司法鉴定；
（三）管理本机构人员，监督司法鉴定人执业活动；
（四）为司法鉴定人执业活动提供必要的工作条件和物质保障；
（五）组织本机构人员的业务培训；
（六）接受司法行政部门的监督检查，按照要求提供有关材料；
（七）协助、配合司法行政部门和有关部门调查、处理涉及本机构的举报、投诉；
（八）依法减免法律援助案件受援人司法鉴定费用；
（九）按规定统一收取鉴定费用，出具合法票据。
分项义务 · 「司法鉴定机构应当履行下列职责：」
-/
def check_1e78d0a27883_19 := review .obligation 9
theorem rule_1e78d0a27883_19 (xs : List Item) :
    check_1e78d0a27883_19 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1e78d0a27883_19 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1e78d0a27883_19 (List.replicate 9 .yes) = .clear := by decide
example : check_1e78d0a27883_19 (List.replicate 9 .unknown) = .pending := by decide
example : check_1e78d0a27883_19 (List.replicate 8 .no) = .wrongCount := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第二十一条　司法鉴定人执业应当履行下列义务：
（一）受所在司法鉴定机构指派，按时完成司法鉴定事项，出具司法鉴定意见，并对鉴定意见负责；
（二）依法回避；
（三）妥善保管送鉴材料、样本；
（四）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；
（五）依法出庭作证，回答与司法鉴定有关的询问；
（六）接受司法行政部门和所在机构的监督管理；
（七）参加司法鉴定业务培训和继续教育。
分项义务 · 「司法鉴定人执业应当履行下列义务：」
-/
def check_1e78d0a27883_21 := review .obligation 7
theorem rule_1e78d0a27883_21 (xs : List Item) :
    check_1e78d0a27883_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_1e78d0a27883_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_1e78d0a27883_21 (List.replicate 7 .yes) = .clear := by decide
example : check_1e78d0a27883_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e78d0a27883_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第二十六条　司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：
（一）委托事项超出本机构业务范围；
（二）发现鉴定材料不真实、不完整、不充分或者取得方式不合法；
（三）鉴定用途不合法或者违背社会公德；
（四）鉴定要求不符合司法鉴定执业规则或者相关鉴定技术规范；
（五）鉴定要求超出本机构技术条件或者鉴定能力；
（六）委托人就同一鉴定事项同时委托其他司法鉴定机构进行鉴定；
（七）法律、法规、规章规定不得受理的其他情形。
对不予受理的，应当向委托人书面说明理由，退还鉴定材料。
列举情形之一 · 「司法鉴定委托有下列情形之一的，司法鉴定机构不得受理：」
-/
def check_1e78d0a27883_26 := review .alternative 7
theorem rule_1e78d0a27883_26 (xs : List Item) :
    check_1e78d0a27883_26 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_1e78d0a27883_26 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_1e78d0a27883_26 (List.replicate 7 .no) = .clear := by decide
example : check_1e78d0a27883_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_1e78d0a27883_26 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第二十七条　司法鉴定人有下列情形之一的，应当回避：
（一）本人或者其近亲属与委托人、委托鉴定事项或者鉴定事项涉及案件有利害关系；
（二）担任过该鉴定事项涉及案件的证人、辩护人或者诉讼代理人；
（三）曾经参加过同一案件鉴定事项或者为其提供过咨询意见；
（四）法律、法规、规章规定应当回避的其他情形。
司法鉴定人回避，由其所在的司法鉴定机构负责人决定。司法鉴定机构负责人有前款规定情形之一的，应当告知委托人另行选择司法鉴定机构。
列举情形之一 · 「司法鉴定人有下列情形之一的，应当回避：」
-/
def check_1e78d0a27883_27 := review .alternative 4
theorem rule_1e78d0a27883_27 (xs : List Item) :
    check_1e78d0a27883_27 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_1e78d0a27883_27 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_1e78d0a27883_27 (List.replicate 4 .no) = .clear := by decide
example : check_1e78d0a27883_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_1e78d0a27883_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第三十三条　有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：
（一）原委托鉴定事项有遗漏；
（二）委托人就原委托鉴定事项提供新的鉴定材料；
（三）其他需要补充鉴定的情形。
补充鉴定是原委托鉴定的组成部分，应当由原司法鉴定人进行。
列举情形之一 · 「有下列情形之一的，司法鉴定机构可以根据委托人的要求进行补充鉴定：」
-/
def check_1e78d0a27883_33 := review .alternative 3
theorem rule_1e78d0a27883_33 (xs : List Item) :
    check_1e78d0a27883_33 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_1e78d0a27883_33 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_1e78d0a27883_33 (List.replicate 3 .no) = .clear := by decide
example : check_1e78d0a27883_33 (List.replicate 3 .unknown) = .pending := by decide
example : check_1e78d0a27883_33 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文
第四十五条　司法鉴定机构有下列情形之一的，由省或者设区的市、自治州司法行政部门根据情节轻重给予警告、停止执业3个月以上1年以下的处罚：
（一）超出登记的业务范围执业；
（二）登记事项发生变化，未依法办理变更登记；
（三）涂改、出借、出租、转让《司法鉴定许可证》；
（四）以支付介绍费、进行虚假宣传等不正当手段招揽业务；
（五）违法接受委托、收取费用；
（六）受理委托后，无正当理由拒绝或者不按时出具司法鉴定意见书；
（七）组织未经登记的人员从事司法鉴定业务或者指派司法鉴定人超出本人登记的业务范围执业；
（八）组织司法鉴定人违反司法鉴定程序、技术标准和操作规范进行鉴定；
（九）拒绝接受司法行政部门监督、检查或者提供虚假材料；
（十）对司法鉴定活动疏于管理，造成严重后果。
司法鉴定机构受到处罚的，对其负责人根据情节轻重给予警告、停止执业3个月以上1年以下的处罚。
列举情形之一 · 「司法鉴定机构有下列情形之一的，由省或者设区的市、自治州司法行政部门根据情节轻重给予警告、停止执业3个月以上1年以下的处罚：」
-/
def check_1e78d0a27883_45 := review .alternative 10
theorem rule_1e78d0a27883_45 (xs : List Item) :
    check_1e78d0a27883_45 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_1e78d0a27883_45 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_1e78d0a27883_45 (List.replicate 10 .no) = .clear := by decide
example : check_1e78d0a27883_45 (List.replicate 10 .unknown) = .pending := by decide
example : check_1e78d0a27883_45 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文
第二条　本省行政区域内国家公园的设立、规划、保护、管理、利用等活动，适用本条例。
地域和事项 · 「本省行政区域内国家公园的设立、规划、保护、管理、利用等活动，适用本条例。」
-/
def domain_2a1f5f75a109_2 : Domain := ⟨"云南省", "", "国家公园的设立、规划、保护、管理、利用等活动", false⟩
def check_2a1f5f75a109_2 := route domain_2a1f5f75a109_2
theorem rule_2a1f5f75a109_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2a1f5f75a109_2 p c fact other = .included ↔ territory domain_2a1f5f75a109_2 p c ∧
    fact domain_2a1f5f75a109_2.subject = .yes ∧ (domain_2a1f5f75a109_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2a1f5f75a109_2 p c fact other
example : check_2a1f5f75a109_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_2a1f5f75a109_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2a1f5f75a109_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文
第十六条　社会用字的书写、印刷、制作应当符合下列要求：
（一）规范、工整；
（二）横行的排列由左至右、由上向下，竖行的排列由上至下、由右向左；
（三）招牌使用繁体字、异体字的，应当以适当形式标注规范汉字；
（四）广告、宣传使用的手书体字、美术字、变体字等应当易于辨认，不得引起误导、误解；
（五）名称牌、标志牌、指示牌、公告牌等确需使用外文的，上为中文，下为外文，竖行排列右为中文，左为外文。
分项义务 · 「社会用字的书写、印刷、制作应当符合下列要求：」
-/
def check_9425964b76fa_16 := review .obligation 5
theorem rule_9425964b76fa_16 (xs : List Item) :
    check_9425964b76fa_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9425964b76fa_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9425964b76fa_16 (List.replicate 5 .yes) = .clear := by decide
example : check_9425964b76fa_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_9425964b76fa_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文
第二条　本条例适用于本省行政区域内的国防教育。
本条例所称的国防教育，是指使公民增强国防观念，掌握基本的国防知识，学习必要的军事技能，激发爱国热情，自觉履行国防义务的全民性终身教育。
地域和事项 · 「本条例适用于本省行政区域内的国防教育。」
-/
def domain_d16edf810fe1_2 : Domain := ⟨"云南省", "", "的国防教育", false⟩
def check_d16edf810fe1_2 := route domain_d16edf810fe1_2
theorem rule_d16edf810fe1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d16edf810fe1_2 p c fact other = .included ↔ territory domain_d16edf810fe1_2 p c ∧
    fact domain_d16edf810fe1_2.subject = .yes ∧ (domain_d16edf810fe1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d16edf810fe1_2 p c fact other
example : check_d16edf810fe1_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d16edf810fe1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d16edf810fe1_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文
第二条　本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内土地的保护、开发、利用及相关监督管理活动，适用本条例。」
-/
def domain_05f6355fd45e_2 : Domain := ⟨"云南省", "", "土地的保护、开发、利用及相关监督管理活动", false⟩
def check_05f6355fd45e_2 := route domain_05f6355fd45e_2
theorem rule_05f6355fd45e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05f6355fd45e_2 p c fact other = .included ↔ territory domain_05f6355fd45e_2 p c ∧
    fact domain_05f6355fd45e_2.subject = .yes ∧ (domain_05f6355fd45e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05f6355fd45e_2 p c fact other
example : check_05f6355fd45e_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_05f6355fd45e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05f6355fd45e_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文
第二条　在本省行政区域内从事土壤污染防治及相关活动，适用本条例。
本条例所称土壤污染，是指因人为因素导致某种物质进入陆地表层土壤，引起土壤化学、物理、生物等方面特性的改变，影响土壤功能和有效利用，危害公众健康或者破坏生态环境的现象。
地域和事项 · 「在本省行政区域内从事土壤污染防治及相关活动，适用本条例。」
-/
def domain_ab2f3d2a2ddd_2 : Domain := ⟨"云南省", "", "从事土壤污染防治及相关活动", false⟩
def check_ab2f3d2a2ddd_2 := route domain_ab2f3d2a2ddd_2
theorem rule_ab2f3d2a2ddd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab2f3d2a2ddd_2 p c fact other = .included ↔ territory domain_ab2f3d2a2ddd_2 p c ∧
    fact domain_ab2f3d2a2ddd_2.subject = .yes ∧ (domain_ab2f3d2a2ddd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab2f3d2a2ddd_2 p c fact other
example : check_ab2f3d2a2ddd_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_ab2f3d2a2ddd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab2f3d2a2ddd_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文
第十七条　土壤污染重点监管单位应当依法履行下列义务：
（一）严格控制有毒有害物质排放，按年度向所在地生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，发现污染隐患的，应当采取相应处置措施，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）依照法律法规和监测规范，制定、实施自行监测方案，对监测数据的真实性和准确性负责，不得篡改、伪造监测数据，并将监测数据报所在地生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送生态环境主管部门；
（五）法律法规规定的其他义务。
分项义务 · 「土壤污染重点监管单位应当依法履行下列义务：」
-/
def check_ab2f3d2a2ddd_17 := review .obligation 5
theorem rule_ab2f3d2a2ddd_17 (xs : List Item) :
    check_ab2f3d2a2ddd_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ab2f3d2a2ddd_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ab2f3d2a2ddd_17 (List.replicate 5 .yes) = .clear := by decide
example : check_ab2f3d2a2ddd_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_ab2f3d2a2ddd_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文
第二条　本省行政区域内地方志的组织编纂、管理和开发利用工作，适用本条例。
地域和事项 · 「本省行政区域内地方志的组织编纂、管理和开发利用工作，适用本条例。」
-/
def domain_d100e2576239_2 : Domain := ⟨"云南省", "", "地方志的组织编纂、管理和开发利用工作", false⟩
def check_d100e2576239_2 := route domain_d100e2576239_2
theorem rule_d100e2576239_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d100e2576239_2 p c fact other = .included ↔ territory domain_d100e2576239_2 p c ∧
    fact domain_d100e2576239_2.subject = .yes ∧ (domain_d100e2576239_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d100e2576239_2 p c fact other
example : check_d100e2576239_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d100e2576239_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d100e2576239_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文
第六条　县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，履行下列职责：
（一）组织、指导、督促、检查地方志工作；
（二）拟定地方志工作规划和编纂方案；
（三）组织编纂地方综合志书、地方综合年鉴，组织审查验收地方志；
（四）搜集、保存地方志文献和资料，组织开展旧志整理、地情调查研究、地方志资料年报等工作；
（五）组织开发利用地方志资源；
（六）负责地方志信息化建设和方志馆建设相关工作；
（七）组织开展地方志业务培训、理论研究、宣传教育和对外交流；
（八）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府负责地方志工作的机构主管本行政区域的地方志工作，履行下列职责：」
-/
def check_d100e2576239_6 := review .obligation 8
theorem rule_d100e2576239_6 (xs : List Item) :
    check_d100e2576239_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_d100e2576239_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_d100e2576239_6 (List.replicate 8 .yes) = .clear := by decide
example : check_d100e2576239_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_d100e2576239_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文
第十一条　对地方志进行审查验收，应当符合下列规定：
（一）省志由省人民政府负责地方志工作的机构组织审查验收；
（二）州（市）志由州（市）人民政府负责地方志工作的机构审核，报省人民政府负责地方志工作的机构组织审查验收；
（三）县（市、区）志由县（市、区）人民政府负责地方志工作的机构审核，报州（市）人民政府负责地方志工作的机构组织审查验收，同时报省人民政府负责地方志工作的机构备案；
（四）以县级以上行政区域名称冠名的地方综合年鉴由本级人民政府负责地方志工作的机构组织审查验收；
（五）部门志、行业志、专题志等，由编纂主体审核，报本级人民政府负责地方志工作的机构组织审查验收；
（六）部门年鉴、行业年鉴、专题年鉴等，在本级人民政府负责地方志工作的机构指导下，由编纂主体审查验收。
省、州（市）、县（市、区）负责地方志工作的机构组织开展审查验收工作，应当出具审查验收意见。审查验收应当组织有关保密、档案、历史、法律、经济、宗教、外事、统计、民族、军事等方面专家参加。
地方志的编纂单位应当按照审查验收意见对地方志文稿涉及的重大质量问题进行修改，其他单位或者个人不得修改。
分项义务 · 「对地方志进行审查验收，应当符合下列规定：」
-/
def check_d100e2576239_11 := review .obligation 6
theorem rule_d100e2576239_11 (xs : List Item) :
    check_d100e2576239_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d100e2576239_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d100e2576239_11 (List.replicate 6 .yes) = .clear := by decide
example : check_d100e2576239_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_d100e2576239_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文
第二十条　经批准的城乡规划具有法定效力，任何单位和个人不得擅自修改。
有下列情形之一的，组织编制机关方可按照规定的权限、程序修改控制性详细规划：
（一）总体规划修改对用地布局和功能产生重大影响的；
（二）实施国家和本省重点工程需要修改的；
（三）实施州（市）、县（市、区）重点基础设施和公共服务设施、防灾减灾工程等建设需要修改的；
（四）法律、法规规定的其他情形。
因前款规定的情形，对控制性详细规划进行修改的，组织编制机关应当对修改的必要性进行论证，征求规划地段内利害关系人的意见。
其他城乡规划的修改按照城乡规划法律、法规的规定执行。
列举情形之一 · 「有下列情形之一的，组织编制机关方可按照规定的权限、程序修改控制性详细规划：」
-/
def check_bba0e05a6b9b_20 := review .alternative 4
theorem rule_bba0e05a6b9b_20 (xs : List Item) :
    check_bba0e05a6b9b_20 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_bba0e05a6b9b_20 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_bba0e05a6b9b_20 (List.replicate 4 .no) = .clear := by decide
example : check_bba0e05a6b9b_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_bba0e05a6b9b_20 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《云南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284761a00676
原文
第二条　本条例适用于本省行政区域内基本农田的保护和基本农田保护区的划定及监督管理。
地域和事项 · 「本条例适用于本省行政区域内基本农田的保护和基本农田保护区的划定及监督管理。」
-/
def domain_9db4b5cfef9b_2 : Domain := ⟨"云南省", "", "基本农田的保护和基本农田保护区的划定及监督管理", false⟩
def check_9db4b5cfef9b_2 := route domain_9db4b5cfef9b_2
theorem rule_9db4b5cfef9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9db4b5cfef9b_2 p c fact other = .included ↔ territory domain_9db4b5cfef9b_2 p c ∧
    fact domain_9db4b5cfef9b_2.subject = .yes ∧ (domain_9db4b5cfef9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9db4b5cfef9b_2 p c fact other
example : check_9db4b5cfef9b_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_9db4b5cfef9b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9db4b5cfef9b_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第二十九条　劳动保障行政部门履行下列职责：
（一）组织宣传和实施失业保险法律、法规；
（二）负责失业保险基金风险预测预报工作；
（三）指导监督失业保险机构开展失业保险工作；
（四）监督检查失业保险费的申报、核定、征收和失业保险基金的支付、管理；
（五）法律、法规规定的其他职责。
分项义务 · 「劳动保障行政部门履行下列职责：」
-/
def check_5613db692789_29 := review .obligation 5
theorem rule_5613db692789_29 (xs : List Item) :
    check_5613db692789_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5613db692789_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5613db692789_29 (List.replicate 5 .yes) = .clear := by decide
example : check_5613db692789_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_5613db692789_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第三十条　失业保险机构履行下列职责：
（一）负责失业人员的登记、调查和统计工作；
（二）核定用人单位及其职工应当缴纳的失业保险费；
（三）审核失业人员申领失业保险待遇资格，落实失业人员应当享受的失业保险待遇；
（四）管理失业保险基金，编制失业保险基金预算、决算草案；
（五）建立用人单位和职工个人缴纳失业保险费以及失业人员享受失业保险待遇的数据库；
（六）为用人单位和失业人员提供失业保险免费咨询服务；
（七）法律、法规规定的其他职责。
分项义务 · 「失业保险机构履行下列职责：」
-/
def check_5613db692789_30 := review .obligation 7
theorem rule_5613db692789_30 (xs : List Item) :
    check_5613db692789_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5613db692789_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5613db692789_30 (List.replicate 7 .yes) = .clear := by decide
example : check_5613db692789_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_5613db692789_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文
第三十一条　相关部门分别履行下列职责：
（一）地方税务机关统一依法征收失业保险费，及时将征收的失业保险费足额缴入财政社会保障基金专户，向财政部门和劳动保障行政部门提供失业保险费的征收情况；
（二）财政部门依法做好社会保障基金专户内的失业保险基金管理工作，办理失业保险金的拨付和监督失业保险金的使用；
（三）审计部门依法做好失业保险费征收、基金使用和管理的审计工作；
（四）工商行政管理部门依法协助做好企业和有雇工的个体工商户参加失业保险的工作；
（五）人事部门依法协助做好国家机关、事业单位参加失业保险的工作；
（六）民政部门依法协助做好社会团体、民办非企业单位参加失业保险的工作；
（七）监察部门依法对失业保险基金的征收、管理、使用单位的履职情况进行监察。
分项义务 · 「相关部门分别履行下列职责：」
-/
def check_5613db692789_31 := review .obligation 7
theorem rule_5613db692789_31 (xs : List Item) :
    check_5613db692789_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5613db692789_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5613db692789_31 (List.replicate 7 .yes) = .clear := by decide
example : check_5613db692789_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_5613db692789_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第二条　本条例适用于本省行政区域内学前教育的实施与管理。
本条例所称学前教育，是指为3---6周岁儿童提供保育和教育服务活动的总称。
本条例所称学前教育机构，是指招收3---6周岁儿童进行集体保育和教育的全日制或者半日制的幼儿园。
地域和事项 · 「本条例适用于本省行政区域内学前教育的实施与管理。」
-/
def domain_f8a63c1ff232_2 : Domain := ⟨"云南省", "", "学前教育的实施与管理", false⟩
def check_f8a63c1ff232_2 := route domain_f8a63c1ff232_2
theorem rule_f8a63c1ff232_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8a63c1ff232_2 p c fact other = .included ↔ territory domain_f8a63c1ff232_2 p c ∧
    fact domain_f8a63c1ff232_2.subject = .yes ∧ (domain_f8a63c1ff232_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8a63c1ff232_2 p c fact other
example : check_f8a63c1ff232_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_f8a63c1ff232_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8a63c1ff232_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文
第十五条　第十四条第一项所指固定场所、配套设施，应当符合下列要求：
（一）举办者对办学场所拥有所有权或者使用权；
（二）办学地点符合国家规定的安全和卫生标准；
（三）符合建设标准的活动室、寝室、卫生间等学前教育设施，并具备与办学规模相适应的户外活动场地；
（四）配备符合安全卫生要求和儿童年龄特点的桌、椅、床、玩具、图书等设备和用品；
（五）符合规定的取暖、降温、供水、消毒、消防等设施与设备；
（六）寄宿制学前教育机构应当配备隔离室、浴室、洗衣房、教职工值班室。
分项义务 · 「第十四条第一项所指固定场所、配套设施，应当符合下列要求：」
-/
def check_f8a63c1ff232_15 := review .obligation 6
theorem rule_f8a63c1ff232_15 (xs : List Item) :
    check_f8a63c1ff232_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f8a63c1ff232_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f8a63c1ff232_15 (List.replicate 6 .yes) = .clear := by decide
example : check_f8a63c1ff232_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_f8a63c1ff232_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第二条　本省行政区域内学校安全保障与风险防控、教育与管理、事故处理等，适用本条例。
本条例所称学校，包括幼儿园、中小学校、中等职业学校（含技工院校）、高等学校、特殊教育学校和专门学校。
本条例所称学生（含幼儿园幼儿），是指在学校中就读的受教育者。
本条例所称教职员工，是指在学校中工作的教师和其他工作人员。
本条例所称学校安全，包括学生和教职员工的人身财产安全、教育教学设施和生活设施安全以及学校正常教育教学秩序。
地域和事项 · 「本省行政区域内学校安全保障与风险防控、教育与管理、事故处理等，适用本条例。」
-/
def domain_97b28c9ae061_2 : Domain := ⟨"云南省", "", "学校安全保障与风险防控、教育与管理、事故处理等", false⟩
def check_97b28c9ae061_2 := route domain_97b28c9ae061_2
theorem rule_97b28c9ae061_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97b28c9ae061_2 p c fact other = .included ↔ territory domain_97b28c9ae061_2 p c ∧
    fact domain_97b28c9ae061_2.subject = .yes ∧ (domain_97b28c9ae061_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97b28c9ae061_2 p c fact other
example : check_97b28c9ae061_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_97b28c9ae061_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97b28c9ae061_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第十二条　教育行政部门履行下列职责：
（一）制定并组织实施学校安全管理工作责任制和考核办法，督促学校建立并落实安全教育、管理工作制度；
（二）制定学校安全突发事件应急预案，建立健全学校安全事故的报告、处置和协调机制，指导学校处理安全事故；
（三）指导并督促学校制定完善各类应急预案，定期开展应急演练；
（四）组织开展学校风险隐患排查和安全检查，督促学校及时消除安全隐患；
（五）组织学校负责人、安全管理有关人员开展安全培训；
（六）协调其他有关部门共同做好学校安全管理工作，协助当地人民政府开展学校安全事故救援和调查处理；
（七）法律、法规规定的其他职责。
除教育行政部门外，学校有其他行业主管部门的，行业主管部门依照前款规定履行学校安全管理职责。
分项义务 · 「教育行政部门履行下列职责：」
-/
def check_97b28c9ae061_12 := review .obligation 7
theorem rule_97b28c9ae061_12 (xs : List Item) :
    check_97b28c9ae061_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_97b28c9ae061_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_97b28c9ae061_12 (List.replicate 7 .yes) = .clear := by decide
example : check_97b28c9ae061_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_97b28c9ae061_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第十三条　公安机关履行下列职责：
（一）指导和监督学校做好校园内部安全保卫工作；
（二）指导和监督学校根据安全防范国家标准完善防护设施建设；
（三）组织开展学校周边的日常巡逻防控，维护学校及周边治安和交通秩序；
（四）接到校内发生治安案件、涉嫌刑事犯罪案件的报警，及时出警，依法处置；
（五）协助学校及教育行政部门开展学校安全宣传教育等工作；
（六）法律、法规规定的其他职责。
分项义务 · 「公安机关履行下列职责：」
-/
def check_97b28c9ae061_13 := review .obligation 6
theorem rule_97b28c9ae061_13 (xs : List Item) :
    check_97b28c9ae061_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_97b28c9ae061_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_97b28c9ae061_13 (List.replicate 6 .yes) = .clear := by decide
example : check_97b28c9ae061_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_97b28c9ae061_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第十四条　市场监管部门履行下列职责：
（一）加强学校食品安全监督管理，依法查处涉及学校食品安全的违法行为；
（二）建立学校食品安全信用档案，及时向教育行政部门通报学校食品安全相关信息；
（三）会同教育行政部门对本行政区域内学校食堂、供餐单位和校园食品经营者开展监督检查及抽检监测，督促、指导学校落实食品安全责任；
（四）配合教育行政部门对学校采购教学仪器设备、教学物品、校服以及学生宿舍纤维制品等产品质量安全进行监督管理；
（五）对学校及周边特种设备安全、食品生产经营活动进行监督管理；
（六）会同有关部门依法开展学校食品安全、产品质量安全事故调查处理；
（七）法律、法规规定的其他职责。
分项义务 · 「市场监管部门履行下列职责：」
-/
def check_97b28c9ae061_14 := review .obligation 7
theorem rule_97b28c9ae061_14 (xs : List Item) :
    check_97b28c9ae061_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_97b28c9ae061_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_97b28c9ae061_14 (List.replicate 7 .yes) = .clear := by decide
example : check_97b28c9ae061_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_97b28c9ae061_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文
第十五条　卫生健康和疾病预防控制部门履行下列职责：
（一）指导学校开展卫生健康工作、制定传染病疫情应急预案并督促定期开展演练，对学校教学、生活环境及饮用水的卫生状况、传染病预防控制措施实行卫生监督，组织学校突发公共卫生事件的调查、处置和医疗救治工作；
（二）配合教育行政部门开展心理危机干预、心理健康科普宣传等工作；
（三）法律、法规规定的其他职责。
分项义务 · 「卫生健康和疾病预防控制部门履行下列职责：」
-/
def check_97b28c9ae061_15 := review .obligation 3
theorem rule_97b28c9ae061_15 (xs : List Item) :
    check_97b28c9ae061_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_97b28c9ae061_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_97b28c9ae061_15 (List.replicate 3 .yes) = .clear := by decide
example : check_97b28c9ae061_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_97b28c9ae061_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第十七条　生产经营单位的主要负责人除履行安全生产法规定的职责外，还应当履行下列职责：
（一）签订安全生产责任书，并组织落实；
（二）组织制定和实施安全生产工作计划；
（三）定期召开安全生产工作会议，研究解决相关重大问题；
（四）组织开展事故应急救援演练。
分项义务 · 「生产经营单位的主要负责人除履行安全生产法规定的职责外，还应当履行下列职责：」
-/
def check_2f23ad7f1a9c_17 := review .obligation 4
theorem rule_2f23ad7f1a9c_17 (xs : List Item) :
    check_2f23ad7f1a9c_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2f23ad7f1a9c_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_17 (List.replicate 4 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第十八条　生产经营单位的安全生产管理机构以及安全生产管理人员除履行安全生产法规定的职责外，还应当履行下列职责：
（一）督促落实安全生产规章制度和操作规程；
（二）组织开展安全风险分析和安全评估；
（三）督促设施、设备管理者和使用者定期进行安全检测、检验、检查；
（四）督促从业人员依法持证上岗、正确佩戴和使用劳动防护用品；
（五）及时报告事故隐患排查治理信息和安全生产情况。
生产经营单位可以设置专职安全生产分管负责人，协助本单位主要负责人履行安全生产管理职责。
分项义务 · 「生产经营单位的安全生产管理机构以及安全生产管理人员除履行安全生产法规定的职责外，还应当履行下列职责：」
-/
def check_2f23ad7f1a9c_18 := review .obligation 5
theorem rule_2f23ad7f1a9c_18 (xs : List Item) :
    check_2f23ad7f1a9c_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2f23ad7f1a9c_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_18 (List.replicate 5 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第二十五条　车站（含轨道交通、铁路）、码头、机场、歌舞厅、影剧院（会堂）、体育场（馆）、宾馆、饭店、商（市）场、旅游景区（点）、网吧等经营单位应当遵守下列规定：
（一）不得擅自改变经营场所建筑物的主体和承重结构；
（二）按照规定设置标志明显的安全出口和符合疏散要求的疏散通道并确保畅通；
（三）按照规定配备应急广播、应急照明设施、消防器材，并确保完好、有效；
（四）制定安全措施和生产安全事故应急救援预案；
（五）从业人员能够熟练使用消防器材等应急设施，了解安全出口和疏散通道的位置以及本岗位的应急救援职责；
（六）经营场所实际容纳的人员不超过规定的容纳人数；
（七）法律、法规有关安全生产的其他规定。
分项义务 · 「车站（含轨道交通、铁路）、码头、机场、歌舞厅、影剧院（会堂）、体育场（馆）、宾馆、饭店、商（市）场、旅游景区（点）、网吧等经营单位应当遵守下列规定：」
-/
def check_2f23ad7f1a9c_25 := review .obligation 7
theorem rule_2f23ad7f1a9c_25 (xs : List Item) :
    check_2f23ad7f1a9c_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2f23ad7f1a9c_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_25 (List.replicate 7 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_25 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第四十条　县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门应当实施安全生产监督检查，按照各自的职责，履行下列监督管理职责：
（一）对本行业、本领域生产经营单位执行有关安全生产法律、法规和标准的情况进行监督管理；
（二）指导、监督、检查生产经营单位落实安全生产主体责任；
（三）督促、指导生产经营单位开展事故隐患排查治理，对挂牌督办的重大事故隐患进行跟踪督办；
（四）依法开展生产安全事故调查处理；
（五）查处本行业、本领域的安全生产违法行为；
（六）法律、法规规定的其他职责。
分项义务 · 「县级以上人民政府应急管理部门和其他负有安全生产监督管理职责的部门应当实施安全生产监督检查，按照各自的职责，履行下列监督管理职责：」
-/
def check_2f23ad7f1a9c_40 := review .obligation 6
theorem rule_2f23ad7f1a9c_40 (xs : List Item) :
    check_2f23ad7f1a9c_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2f23ad7f1a9c_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_40 (List.replicate 6 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第四十一条　乡（镇）人民政府和街道办事处，以及负责功能区安全生产监督管理的有关机构应当履行下列职责：
（一）宣传、贯彻安全生产法律、法规、规章和政策；
（二）执行和督促落实上级人民政府和有关部门作出的安全生产决定；
（三）对辖区或者管理范围内的生产经营单位实施安全生产监督检查，发现重大事故隐患或者安全生产违法行为的，应当责令改正，并及时向上一级人民政府和负有安全生产监督管理职责的部门报告。
村民委员会、居民委员会发现其所在区域内存在事故隐患或者安全生产违法行为的，应当向当地人民政府或者有关部门报告。
分项义务 · 「乡（镇）人民政府和街道办事处，以及负责功能区安全生产监督管理的有关机构应当履行下列职责：」
-/
def check_2f23ad7f1a9c_41 := review .obligation 3
theorem rule_2f23ad7f1a9c_41 (xs : List Item) :
    check_2f23ad7f1a9c_41 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f23ad7f1a9c_41 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_41 (List.replicate 3 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_41 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文
第四十七条　县级以上人民政府以及负有安全生产监督管理职责的部门、乡（镇）人民政府和街道办事处、负责功能区安全生产监督管理的有关机构的工作人员在履行安全生产监督管理工作职责时，应当遵守下列规定：
（一）遵循依法便民的原则，提高办事效率，提供优质服务；
（二）组织安全生产监督检查不得妨碍被检查单位的正常生产经营活动；
（三）监督检查的时间、地点、内容、发现的问题及其处理情况应当形成书面记录，并存档。
对安全生产监督检查人员依法履行监督检查职责，生产经营单位应当予以配合，不得提供虚假情况，不得拒绝、阻挠。
分项义务 · 「县级以上人民政府以及负有安全生产监督管理职责的部门、乡（镇）人民政府和街道办事处、负责功能区安全生产监督管理的有关机构的工作人员在履行安全生产监督管理工作职责时，应当遵守下列规定：」
-/
def check_2f23ad7f1a9c_47 := review .obligation 3
theorem rule_2f23ad7f1a9c_47 (xs : List Item) :
    check_2f23ad7f1a9c_47 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2f23ad7f1a9c_47 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2f23ad7f1a9c_47 (List.replicate 3 .yes) = .clear := by decide
example : check_2f23ad7f1a9c_47 (List.replicate 3 .unknown) = .pending := by decide
example : check_2f23ad7f1a9c_47 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文
第二条　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内的宗教事务及其管理活动。」
-/
def domain_e4e4c62831a2_2 : Domain := ⟨"云南省", "", "的宗教事务及其管理活动", false⟩
def check_e4e4c62831a2_2 := route domain_e4e4c62831a2_2
theorem rule_e4e4c62831a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e4e4c62831a2_2 p c fact other = .included ↔ territory domain_e4e4c62831a2_2 p c ∧
    fact domain_e4e4c62831a2_2.subject = .yes ∧ (domain_e4e4c62831a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e4e4c62831a2_2 p c fact other
example : check_e4e4c62831a2_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_e4e4c62831a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e4e4c62831a2_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285292031240
原文
第十七条　为保证人民防空设施的安全和使用效能，任何单位和个人不得从事下列行为：
（一）在危及人民防空工程安全的范围内进行打桩、采石、伐木、取土或者其他损害人民防空工程的作业；
（二）在危及人民防空工程安全的范围内埋设各种管道和修建地面工程设施；向人民防空工程及其孔口附近排泄废水、废气、倾倒废弃物；
（三）在人民防空工程周边的100米范围内建盖易燃、易爆和剧毒品仓库；在人民防空公用工程内存放易燃、易爆、剧毒、放射性、腐蚀性和其他有害物品；
（四）损害和擅自拆除防空通信、警报设施；
（五）其它损害人民防空设施安全和使用效能的行为。
人民防空设施遭受损害的范围和程度，由人民防空主管部门会同有关部门评估确认。
分项禁止 · 「为保证人民防空设施的安全和使用效能，任何单位和个人不得从事下列行为：」
-/
def check_18edefbcb7cf_17 := review .prohibition 5
theorem rule_18edefbcb7cf_17 (xs : List Item) :
    check_18edefbcb7cf_17 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_18edefbcb7cf_17 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_18edefbcb7cf_17 (List.replicate 5 .no) = .clear := by decide
example : check_18edefbcb7cf_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_18edefbcb7cf_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文
第四十八条　代表有下列情形之一，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一，暂时停止执行代表职务，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告：」
-/
def check_45c62a798ac7_48 := review .alternative 2
theorem rule_45c62a798ac7_48 (xs : List Item) :
    check_45c62a798ac7_48 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_45c62a798ac7_48 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_45c62a798ac7_48 (List.replicate 2 .no) = .clear := by decide
example : check_45c62a798ac7_48 (List.replicate 2 .unknown) = .pending := by decide
example : check_45c62a798ac7_48 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文
第五十条　代表有下列情形之一，其代表资格终止：
（一）迁出或者调离本行政区域的；
（二）辞职或者责令辞职被接受的；
（三）未经批准2次不出席本级人民代表大会会议的；
（四）被罢免的；
（五）丧失中华人民共和国国籍的；
（六）依照法律被剥夺政治权利的；
（七）丧失行为能力的。
代表去世的，其代表资格自然终止。
列举情形之一 · 「代表有下列情形之一，其代表资格终止：」
-/
def check_45c62a798ac7_50 := review .alternative 7
theorem rule_45c62a798ac7_50 (xs : List Item) :
    check_45c62a798ac7_50 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_45c62a798ac7_50 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_45c62a798ac7_50 (List.replicate 7 .no) = .clear := by decide
example : check_45c62a798ac7_50 (List.replicate 7 .unknown) = .pending := by decide
example : check_45c62a798ac7_50 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第七条　反恐怖主义工作领导机构应当履行下列工作职责：
（一）制定和组织实施反恐怖主义工作规划、方案、预案；
（二）建立和组织实施反恐怖主义工作责任制，明确反恐怖主义工作领导机构成员单位以及其他有关单位反恐怖主义工作职责；
（三）组织、指挥本地区反恐怖主义专项行动和恐怖主义事件的处置工作；
（四）监督、检查工作职责落实情况，完善考评机制；
（五）组织、协调、指导反恐怖主义情报信息工作，完善本级反恐怖主义情报信息机制；
（六）协调、指导反恐怖主义综合治理工作，组织反恐怖主义宣传教育；
（七）在国家反恐怖主义工作领导机构的领导和指挥下，开展地区性和国际性的反恐怖主义合作；
（八）国家和省规定的其他职责。
分项义务 · 「反恐怖主义工作领导机构应当履行下列工作职责：」
-/
def check_476f89d34f92_7 := review .obligation 8
theorem rule_476f89d34f92_7 (xs : List Item) :
    check_476f89d34f92_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_476f89d34f92_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_476f89d34f92_7 (List.replicate 8 .yes) = .clear := by decide
example : check_476f89d34f92_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_476f89d34f92_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第八条　反恐怖主义工作领导机构成员单位应当履行下列工作职责：
（一）落实反恐怖主义工作责任制；
（二）制定本行业和本单位恐怖事件应对处置预案，开展反恐怖主义宣传教育、防范技能培训和应对处置演练；
（三）制定本行业和本单位反恐怖主义安全防范规范，并报同级反恐怖主义工作领导机构备案；
（四）开展反恐怖主义安全隐患排查和风险评估；
（五）指导和督促本行业重点目标的管理单位落实安全防范措施；
（六）在反恐怖主义预警与响应、重大活动和敏感时期实施应对处置预案；
（七）根据反恐怖主义工作领导机构部署，参与本地区恐怖事件的应对处置；
（八）国家和省规定的其他职责。
分项义务 · 「反恐怖主义工作领导机构成员单位应当履行下列工作职责：」
-/
def check_476f89d34f92_8 := review .obligation 8
theorem rule_476f89d34f92_8 (xs : List Item) :
    check_476f89d34f92_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_476f89d34f92_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_476f89d34f92_8 (List.replicate 8 .yes) = .clear := by decide
example : check_476f89d34f92_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_476f89d34f92_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文
第十条　公安机关除履行反恐怖主义工作领导机构成员单位的职责外，还应当履行下列工作职责：
（一）组织、推动有关部门做好反恐怖主义安全防范工作，会同有关部门指导和督促重点目标的管理单位落实反恐怖主义安全防范措施；
（二）开展日常巡逻防控，加强对重点目标的巡逻、检查；
（三）开展反恐怖主义情报信息的搜集、分析、研判，通报、预警恐怖事件风险；
（四）预防、制止恐怖主义违法犯罪活动，开展涉嫌恐怖活动调查、恐怖事件立案侦查；
（五）开展恐怖事件的应对处置；
（六）国家和省规定的其他职责。
分项义务 · 「公安机关除履行反恐怖主义工作领导机构成员单位的职责外，还应当履行下列工作职责：」
-/
def check_476f89d34f92_10 := review .obligation 6
theorem rule_476f89d34f92_10 (xs : List Item) :
    check_476f89d34f92_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_476f89d34f92_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_476f89d34f92_10 (List.replicate 6 .yes) = .clear := by decide
example : check_476f89d34f92_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_476f89d34f92_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文
第十一条　居民委员会在换届选举时，应当在选举指导小组的指导下成立选举工作委员会。
选举工作委员会履行下列职责：
（一）对有选举权的居民进行登记并张榜公布；
（二）确定和张榜公布居民委员会成员正式候选人名单；
（三）组织召开选举大会；
（四）确认选举结果是否有效，公布当选居民委员会成员名单。
分项义务 · 「选举工作委员会履行下列职责：」
-/
def check_ec663dc1983d_11 := review .obligation 4
theorem rule_ec663dc1983d_11 (xs : List Item) :
    check_ec663dc1983d_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ec663dc1983d_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ec663dc1983d_11 (List.replicate 4 .yes) = .clear := by decide
example : check_ec663dc1983d_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec663dc1983d_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文
第五条　县级以上人民政府设立的妇女儿童工作委员会在妇女工作方面履行下列职责：
（一）组织宣传、检查督促男女平等基本国策以及有关保障妇女权益的法律、法规和政策的贯彻实施；
（二）推动中国妇女发展纲要的落实，实施妇女发展规划；
（三）研究、决定妇女权益保障工作中的重大事项，参与涉及妇女权益的地方性法规、规章及政策的制定；
（四）组织、协调、指导、督促有关部门做好妇女权益保障工作；
（五）其他应当由妇女儿童工作委员会履行的职责。
妇女儿童工作委员会下设的办事机构，具体处理妇女儿童工作委员会的日常工作。
分项义务 · 「县级以上人民政府设立的妇女儿童工作委员会在妇女工作方面履行下列职责：」
-/
def check_8db231baf677_5 := review .obligation 5
theorem rule_8db231baf677_5 (xs : List Item) :
    check_8db231baf677_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8db231baf677_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8db231baf677_5 (List.replicate 5 .yes) = .clear := by decide
example : check_8db231baf677_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_8db231baf677_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文
第二十一条　有未成年人进入宾馆、酒店、旅馆、租赁式公寓、民宿、客栈、洗浴等场所的，经营者应当履行下列义务：
（一）查验、如实登记入住未成年人身份，并向公安机关报送相关信息；
（二）询问未成年人父母或者其他监护人的联系方式，并记录备查；
（三）询问、核实同住人员身份关系等情况，并记录备查；
（四）加强安全巡查和访客管理，预防针对未成年人的不法侵害；
（五）发现有违法犯罪嫌疑的，应当立即向公安机关报告，并及时联系未成年人的父母或者其他监护人，同时采取相应安全保护措施；
（六）法律、法规规定的其他义务。
分项义务 · 「有未成年人进入宾馆、酒店、旅馆、租赁式公寓、民宿、客栈、洗浴等场所的，经营者应当履行下列义务：」
-/
def check_56303d26da9f_21 := review .obligation 6
theorem rule_56303d26da9f_21 (xs : List Item) :
    check_56303d26da9f_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56303d26da9f_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56303d26da9f_21 (List.replicate 6 .yes) = .clear := by decide
example : check_56303d26da9f_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_56303d26da9f_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文
第二条　在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本办法。
地域和事项 · 「在本省行政区域内开发、利用、节约、保护和管理水资源，防治水害，适用本办法。」
-/
def domain_69744c08ff10_2 : Domain := ⟨"云南省", "", "开发、利用、节约、保护和管理水资源，防治水害", false⟩
def check_69744c08ff10_2 := route domain_69744c08ff10_2
theorem rule_69744c08ff10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_69744c08ff10_2 p c fact other = .included ↔ territory domain_69744c08ff10_2 p c ∧
    fact domain_69744c08ff10_2.subject = .yes ∧ (domain_69744c08ff10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_69744c08ff10_2 p c fact other
example : check_69744c08ff10_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_69744c08ff10_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_69744c08ff10_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文
第三条　本省行政区域内家庭教育的实施、指导、支持、服务等活动，适用本条例。
地域和事项 · 「本省行政区域内家庭教育的实施、指导、支持、服务等活动，适用本条例。」
-/
def domain_d0a85bb772f3_3 : Domain := ⟨"云南省", "", "家庭教育的实施、指导、支持、服务等活动", false⟩
def check_d0a85bb772f3_3 := route domain_d0a85bb772f3_3
theorem rule_d0a85bb772f3_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d0a85bb772f3_3 p c fact other = .included ↔ territory domain_d0a85bb772f3_3 p c ∧
    fact domain_d0a85bb772f3_3.subject = .yes ∧ (domain_d0a85bb772f3_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_d0a85bb772f3_3 p c fact other
example : check_d0a85bb772f3_3 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_d0a85bb772f3_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d0a85bb772f3_3 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文
第十三条　未成年人的父母或者其他监护人，因外出务工等原因在一定期限内不能完全履行监护职责的，应当依法委托具有照护能力的完全民事行为能力人代为照护；无正当理由的，不得委托他人代为照护。委托他人代为照护的，未成年人的父母或者其他监护人应当履行下列义务：
（一）及时对未成年人做好心理疏导，将委托情况、外出地点和联系方式等信息书面告知未成年人就读学校、幼儿园和实际居住地的村（居）民委员会，加强和未成年人就读学校、幼儿园的沟通；
（二）至少每周与未成年人、被委托人联系和交流一次，及时了解未成年人的生活、身体、学习、心理等情况，与被委托人共同履行家庭教育责任，积极创造条件与未成年人团聚；
（三）接到被委托人、村（居）民委员会、学校、幼儿园等关于未成年人心理、行为异常的通知后，应当及时采取干预措施。
分项义务 · 「委托他人代为照护的，未成年人的父母或者其他监护人应当履行下列义务：」
-/
def check_d0a85bb772f3_13 := review .obligation 3
theorem rule_d0a85bb772f3_13 (xs : List Item) :
    check_d0a85bb772f3_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d0a85bb772f3_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d0a85bb772f3_13 (List.replicate 3 .yes) = .clear := by decide
example : check_d0a85bb772f3_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_d0a85bb772f3_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文
第二十一条　教育行政部门应当履行下列职责：
（一）推动学校、幼儿园将家庭教育指导服务纳入工作计划，作为教师业务培训的内容，综合利用家长学校、家长委员会、家长开放日等，定期开展家庭教育指导服务工作；
（二）鼓励有条件的高等学校设置家庭教育相关专业，开设家庭教育相关课程，培养家庭教育服务专业人才，开展家庭教育理论和应用研究；
（三）加强未成年人的心理健康教育，建立未成年人心理问题的早期发现和及时干预机制；
（四）开展与未成年人年龄相适应的性与生殖健康科普教育，增强未成年人的性安全意识及自我保护能力。
分项义务 · 「教育行政部门应当履行下列职责：」
-/
def check_d0a85bb772f3_21 := review .obligation 4
theorem rule_d0a85bb772f3_21 (xs : List Item) :
    check_d0a85bb772f3_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d0a85bb772f3_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d0a85bb772f3_21 (List.replicate 4 .yes) = .clear := by decide
example : check_d0a85bb772f3_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_d0a85bb772f3_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文
第二十二条　妇女联合会应当履行下列职责：
（一）组织开展家庭教育宣传、培训；
（二）通过家庭教育指导机构、社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动，提供家庭教育指导服务；
（三）推进社区家长学校等家庭教育指导服务站点建设，并对其运行和发展进行指导。
分项义务 · 「妇女联合会应当履行下列职责：」
-/
def check_d0a85bb772f3_22 := review .obligation 3
theorem rule_d0a85bb772f3_22 (xs : List Item) :
    check_d0a85bb772f3_22 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d0a85bb772f3_22 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d0a85bb772f3_22 (List.replicate 3 .yes) = .clear := by decide
example : check_d0a85bb772f3_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_d0a85bb772f3_22 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文
第二条　本省行政区域内各级工会实施劳动法律监督活动，适用本条例。
本条例所称工会劳动法律监督，是指各级工会依法对用人单位遵守劳动法律、法规，保障职工合法权益情况进行的有组织的群众监督。
地域和事项 · 「本省行政区域内各级工会实施劳动法律监督活动，适用本条例。」
-/
def domain_b1b055269ebd_2 : Domain := ⟨"云南省", "", "各级工会实施劳动法律监督活动", false⟩
def check_b1b055269ebd_2 := route domain_b1b055269ebd_2
theorem rule_b1b055269ebd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1b055269ebd_2 p c fact other = .included ↔ territory domain_b1b055269ebd_2 p c ∧
    fact domain_b1b055269ebd_2.subject = .yes ∧ (domain_b1b055269ebd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1b055269ebd_2 p c fact other
example : check_b1b055269ebd_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_b1b055269ebd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1b055269ebd_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文
第二条　本省行政区域内广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输和网络视听节目管理等活动，适用本条例。
地域和事项 · 「本省行政区域内广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输和网络视听节目管理等活动，适用本条例。」
-/
def domain_729dd2e81900_2 : Domain := ⟨"云南省", "", "广播电视机构的设立，广播电视传输覆盖网的建设，以及广播电视节目的采编、制作、播放、接收、传输和网络视听节目管理等活动", false⟩
def check_729dd2e81900_2 := route domain_729dd2e81900_2
theorem rule_729dd2e81900_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_729dd2e81900_2 p c fact other = .included ↔ territory domain_729dd2e81900_2 p c ∧
    fact domain_729dd2e81900_2.subject = .yes ∧ (domain_729dd2e81900_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_729dd2e81900_2 p c fact other
example : check_729dd2e81900_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_729dd2e81900_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_729dd2e81900_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文
第二条　在本省行政区域内从事建设工程抗震设防活动及其监督管理，适用本条例。
地域和事项 · 「在本省行政区域内从事建设工程抗震设防活动及其监督管理，适用本条例。」
-/
def domain_6f45621a6835_2 : Domain := ⟨"云南省", "", "从事建设工程抗震设防活动及其监督管理", false⟩
def check_6f45621a6835_2 := route domain_6f45621a6835_2
theorem rule_6f45621a6835_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f45621a6835_2 p c fact other = .included ↔ territory domain_6f45621a6835_2 p c ∧
    fact domain_6f45621a6835_2.subject = .yes ∧ (domain_6f45621a6835_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f45621a6835_2 p c fact other
example : check_6f45621a6835_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_6f45621a6835_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f45621a6835_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文
第九条　招标单位应当具备下列条件：
（一）具有法人资格；
（二）拥有与招标工程相适应的技术、经济管理人员；
（三）具有编制招标文件和组织开标、评标、定标的能力。
不具备前款规定条件的招标单位，应当委托具有相应资质的招标代理机构代理招标。
分项义务 · 「招标单位应当具备下列条件：」
-/
def check_573adf6dec53_9 := review .obligation 3
theorem rule_573adf6dec53_9 (xs : List Item) :
    check_573adf6dec53_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_573adf6dec53_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_573adf6dec53_9 (List.replicate 3 .yes) = .clear := by decide
example : check_573adf6dec53_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_573adf6dec53_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文
第二条　本条例适用于本省行政区域内从事土木工程、建筑安装、管线敷设、建筑装饰等工程建设和管理。
地域和事项 · 「本条例适用于本省行政区域内从事土木工程、建筑安装、管线敷设、建筑装饰等工程建设和管理。」
-/
def domain_4b13c7f8c6f2_2 : Domain := ⟨"云南省", "", "从事土木工程、建筑安装、管线敷设、建筑装饰等工程建设和管理", false⟩
def check_4b13c7f8c6f2_2 := route domain_4b13c7f8c6f2_2
theorem rule_4b13c7f8c6f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b13c7f8c6f2_2 p c fact other = .included ↔ territory domain_4b13c7f8c6f2_2 p c ∧
    fact domain_4b13c7f8c6f2_2.subject = .yes ∧ (domain_4b13c7f8c6f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b13c7f8c6f2_2 p c fact other
example : check_4b13c7f8c6f2_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b13c7f8c6f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b13c7f8c6f2_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文
第二条　在本省行政区域内自然人、法人和非法人组织开展慈善活动以及与慈善有关的活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「在本省行政区域内自然人、法人和非法人组织开展慈善活动以及与慈善有关的活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_df51939f6279_2 : Domain := ⟨"云南省", "", "自然人、法人和非法人组织开展慈善活动以及与慈善有关的活动", true⟩
def check_df51939f6279_2 := route domain_df51939f6279_2
theorem rule_df51939f6279_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_df51939f6279_2 p c fact other = .included ↔ territory domain_df51939f6279_2 p c ∧
    fact domain_df51939f6279_2.subject = .yes ∧ (domain_df51939f6279_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_df51939f6279_2 p c fact other
example : check_df51939f6279_2 "云南省" "" (fun _ => .yes) .no = .included := by decide
example : check_df51939f6279_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_df51939f6279_2 "云南省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_df51939f6279_2 "云南省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_df51939f6279_2 "云南省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文
第七条　县级以上科学技术行政主管部门是同级人民政府主管技术市场的职能部门，履行下列职责：
（一）贯彻实施有关技术市场管理的法律、法规，并进行监督、检查；
（二）负责技术合同的认定登记的管理工作；
（三）负责技术市场综合统计分析，提供技术市场信息；
（四）组织和协调重大技术贸易活动；
（五）负责技术市场管理人员和经营人员的培训、考核工作；
（六）组织对在技术市场管理和技术贸易活动中作出成绩的单位和个人进行表彰、奖励，依法会同有关部门对技术贸易中的违法行为进行查处；
（七）技术市场其他管理工作。
分项义务 · 「县级以上科学技术行政主管部门是同级人民政府主管技术市场的职能部门，履行下列职责：」
-/
def check_082ac1a05497_7 := review .obligation 7
theorem rule_082ac1a05497_7 (xs : List Item) :
    check_082ac1a05497_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_082ac1a05497_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_082ac1a05497_7 (List.replicate 7 .yes) = .clear := by decide
example : check_082ac1a05497_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_082ac1a05497_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第十一条　玉溪市人民政府承担抚仙湖保护治理主体责任，统筹推进抚仙湖生态环境保护与经济社会的协调发展，履行下列职责：
（一）批准抚仙湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（二）安排下达抚仙湖保护治理目标任务，组织实施抚仙湖保护目标责任制、评估考核制、责任追究等制度；
（三）统筹安排抚仙湖保护治理项目建设和资金使用；
（四）组织领导玉溪市人民政府有关部门和澄江市、江川区、华宁县人民政府（以下简称有关县级人民政府）履行抚仙湖保护治理职责；
（五）法律、法规和省人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府承担抚仙湖保护治理主体责任，统筹推进抚仙湖生态环境保护与经济社会的协调发展，履行下列职责：」
-/
def check_825220ef7a38_11 := review .obligation 5
theorem rule_825220ef7a38_11 (xs : List Item) :
    check_825220ef7a38_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_825220ef7a38_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_825220ef7a38_11 (List.replicate 5 .yes) = .clear := by decide
example : check_825220ef7a38_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_825220ef7a38_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第十二条　有关县级人民政府负责本行政区域内抚仙湖保护工作，履行下列职责：
（一）编制抚仙湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划，报玉溪市人民政府批准后实施；
（二）制定规划管控、资源保护和管理、生态环境治理、污染防治、生态修复、监管执法等方面的具体措施，并组织实施；
（三）组织领导县级有关部门、抚仙湖流域内镇人民政府、街道办事处履行抚仙湖保护治理职责；
（四）法律、法规和玉溪市人民政府规定的其他职责。
分项义务 · 「有关县级人民政府负责本行政区域内抚仙湖保护工作，履行下列职责：」
-/
def check_825220ef7a38_12 := review .obligation 4
theorem rule_825220ef7a38_12 (xs : List Item) :
    check_825220ef7a38_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_825220ef7a38_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_825220ef7a38_12 (List.replicate 4 .yes) = .clear := by decide
example : check_825220ef7a38_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_825220ef7a38_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第十三条　抚仙湖流域内的镇人民政府、街道办事处应当加强抚仙湖的保护，实施网格化、精细化管理，履行下列职责：
（一）落实抚仙湖保护治理的相关规划、方案和措施；
（二）协助开展抚仙湖保护行政执法工作，制止并配合查处有关违法行为；
（三）防治面源污染、控制抚仙湖及入湖河道沿岸污染源；
（四）按照规定处置污水、生活垃圾及其他固体废物；
（五）负责辖区内入湖河道、沟渠、滩地等区域的日常管护；
（六）法律、法规和有关县级人民政府规定的其他职责。
鼓励抚仙湖流域内的村（居）民委员会将抚仙湖保护内容纳入村规民约、居民公约，引导村（居）民遵守相关法律法规，参与抚仙湖保护。
分项义务 · 「抚仙湖流域内的镇人民政府、街道办事处应当加强抚仙湖的保护，实施网格化、精细化管理，履行下列职责：」
-/
def check_825220ef7a38_13 := review .obligation 6
theorem rule_825220ef7a38_13 (xs : List Item) :
    check_825220ef7a38_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_825220ef7a38_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_825220ef7a38_13 (List.replicate 6 .yes) = .clear := by decide
example : check_825220ef7a38_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_825220ef7a38_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文
第十四条　玉溪市人民政府湖泊管理机构履行下列职责：
（一）宣传和贯彻执行有关法律、法规、规章和政策；
（二）审查抚仙湖流域国土空间保护和科学利用专项规划、水环境保护治理规划等相关规划；
（三）审查生态保护核心区的建设项目；
（四）按照省人民政府批准的范围和权限以及玉溪市人民政府的规定，查处重大或者跨县（市、区）违法行为；
（五）研究制定抚仙湖保护治理目标，协调、督促玉溪市有关部门和有关县级人民政府履行抚仙湖保护职责，对有关县级人民政府湖泊管理机构进行业务指导和监督检查；
（六）组织开展抚仙湖保护治理调查分析、科学研究，为玉溪市人民政府提供决策建议；
（七）制定抚仙湖年度水量调度计划，由玉溪市人民政府审核，报省人民政府批准；
（八）玉溪市人民政府规定的其他职责。
分项义务 · 「玉溪市人民政府湖泊管理机构履行下列职责：」
-/
def check_825220ef7a38_14 := review .obligation 8
theorem rule_825220ef7a38_14 (xs : List Item) :
    check_825220ef7a38_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_825220ef7a38_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_825220ef7a38_14 (List.replicate 8 .yes) = .clear := by decide
example : check_825220ef7a38_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_825220ef7a38_14 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement
