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

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第二条　本条例适用于本省行政区域内建设工程的新建、扩建、改建等活动以及对建设工程质量的监督管理。
本条例所称建设工程，是指土木工程、建筑工程、线路管道和设备安装工程及装修工程。
地域和事项 · 「本条例适用于本省行政区域内建设工程的新建、扩建、改建等活动以及对建设工程质量的监督管理。」
-/
def domain_fd2496bc8ea2_2 : Domain := ⟨"广东省", "", "建设工程的新建、扩建、改建等活动以及对建设工程质量的监督管理", false⟩
def check_fd2496bc8ea2_2 := route domain_fd2496bc8ea2_2
theorem rule_fd2496bc8ea2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd2496bc8ea2_2 p c fact other = .included ↔ territory domain_fd2496bc8ea2_2 p c ∧
    fact domain_fd2496bc8ea2_2.subject = .yes ∧ (domain_fd2496bc8ea2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd2496bc8ea2_2 p c fact other
example : check_fd2496bc8ea2_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fd2496bc8ea2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd2496bc8ea2_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文
第三十四条　住房城乡建设主管部门实施工程质量监督管理应当包括下列内容：
（一）抽查勘察文件、设计文件质量；
（二）抽查涉及主体结构安全和主要使用功能的工程实体质量；
（三）抽查主要建筑材料、建筑构配件质量；
（四）抽查有关单位和人员的工程质量行为；
（五）对工程竣工验收进行监督；
（六）组织或者参与工程质量事故的调查处理；
（七）定期对本地区工程质量状况进行统计分析；
（八）建立建设工程质量诚信制度；
（九）依法对违法违规行为实施行政强制和处罚；
（十）检查法律、法规和工程建设强制性标准的其他执行情况。
交通运输、水利等专业建设工程的质量监督管理内容，国家和省另有规定的，从其规定。
分项义务 · 「住房城乡建设主管部门实施工程质量监督管理应当包括下列内容：」
-/
def check_fd2496bc8ea2_34 := review .obligation 10
theorem rule_fd2496bc8ea2_34 (xs : List Item) :
    check_fd2496bc8ea2_34 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fd2496bc8ea2_34 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fd2496bc8ea2_34 (List.replicate 10 .yes) = .clear := by decide
example : check_fd2496bc8ea2_34 (List.replicate 10 .unknown) = .pending := by decide
example : check_fd2496bc8ea2_34 (List.replicate 9 .no) = .wrongCount := by decide

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文
第二条　本省行政区域内建设工程项目使用袋装水泥和现场搅拌混凝土的行政许可，适用本规定。
地域和事项 · 「本省行政区域内建设工程项目使用袋装水泥和现场搅拌混凝土的行政许可，适用本规定。」
-/
def domain_5213b25b3178_2 : Domain := ⟨"广东省", "", "建设工程项目使用袋装水泥和现场搅拌混凝土的行政许可", false⟩
def check_5213b25b3178_2 := route domain_5213b25b3178_2
theorem rule_5213b25b3178_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5213b25b3178_2 p c fact other = .included ↔ territory domain_5213b25b3178_2 p c ∧
    fact domain_5213b25b3178_2.subject = .yes ∧ (domain_5213b25b3178_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5213b25b3178_2 p c fact other
example : check_5213b25b3178_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_5213b25b3178_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5213b25b3178_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文
第二条　本条例适用于本省行政区域内开展的志愿服务以及与志愿服务有关的活动。
本条例所称志愿服务，是指志愿者、志愿服务组织和其他组织自愿、无偿向社会或者他人提供的公益服务。
本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
本条例所称志愿服务组织，是指依法成立，以开展志愿服务为宗旨的非营利性组织。
地域和事项 · 「本条例适用于本省行政区域内开展的志愿服务以及与志愿服务有关的活动。」
-/
def domain_2965f1952397_2 : Domain := ⟨"广东省", "", "开展的志愿服务以及与志愿服务有关的活动", false⟩
def check_2965f1952397_2 := route domain_2965f1952397_2
theorem rule_2965f1952397_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2965f1952397_2 p c fact other = .included ↔ territory domain_2965f1952397_2 p c ∧
    fact domain_2965f1952397_2.subject = .yes ∧ (domain_2965f1952397_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2965f1952397_2 p c fact other
example : check_2965f1952397_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2965f1952397_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2965f1952397_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文
第八条　志愿者应当履行下列义务：
（一）接受志愿服务组织安排参与志愿服务活动的，应当服从管理，接受必要的培训；
（二）按照约定提供志愿服务，因故不能按照约定提供志愿服务的，应当及时告知志愿服务组织或者志愿服务对象；
（三）不得泄露在志愿服务中获悉的国家秘密、商业秘密、个人隐私以及其他依法受保护的信息；
（四）尊重志愿服务对象的人格尊严，不得侵害其合法权益；
（五）维护志愿服务形象和声誉；
（六）法律、法规和志愿服务组织章程等规定的以及志愿服务协议约定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_2965f1952397_8 := review .obligation 6
theorem rule_2965f1952397_8 (xs : List Item) :
    check_2965f1952397_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2965f1952397_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2965f1952397_8 (List.replicate 6 .yes) = .clear := by decide
example : check_2965f1952397_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_2965f1952397_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第二条　本条例适用于本省行政区域内的成品油批发、仓储和零售以及相关的流通管理活动。
本条例所称成品油，是指汽油、煤油、柴油以及其他符合国家产品质量标准、具有相同用途的乙醇汽油和生物柴油等替代燃料。
地域和事项 · 「本条例适用于本省行政区域内的成品油批发、仓储和零售以及相关的流通管理活动。」
-/
def domain_c1cb9277218b_2 : Domain := ⟨"广东省", "", "的成品油批发、仓储和零售以及相关的流通管理活动", false⟩
def check_c1cb9277218b_2 := route domain_c1cb9277218b_2
theorem rule_c1cb9277218b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c1cb9277218b_2 p c fact other = .included ↔ territory domain_c1cb9277218b_2 p c ∧
    fact domain_c1cb9277218b_2.subject = .yes ∧ (domain_c1cb9277218b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c1cb9277218b_2 p c fact other
example : check_c1cb9277218b_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c1cb9277218b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c1cb9277218b_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文
第十四条　取得成品油零售经营许可，应当具备下列条件：
（一）申请主体为依法登记注册的企业；
（二）成品油零售网点建设符合成品油零售网点发展规划、国家相关标准和技术规范，并依法通过验收；
（三）成品油零售网点配备的设施设备符合国家有关规定。
利用船舶开展成品油零售经营的，应当符合前款规定的条件，且用于成品油零售经营的船舶符合国家相关法律、法规要求。
国家对成品油零售经营许可条件另有规定的，从其规定。
分项义务 · 「取得成品油零售经营许可，应当具备下列条件：」
-/
def check_c1cb9277218b_14 := review .obligation 3
theorem rule_c1cb9277218b_14 (xs : List Item) :
    check_c1cb9277218b_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c1cb9277218b_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c1cb9277218b_14 (List.replicate 3 .yes) = .clear := by decide
example : check_c1cb9277218b_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_c1cb9277218b_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文
第二条　在本省行政区域内依法取得土地使用权后从事房地产开发及其经营活动，适用本条例。
地域和事项 · 「在本省行政区域内依法取得土地使用权后从事房地产开发及其经营活动，适用本条例。」
-/
def domain_b412aa7e86aa_2 : Domain := ⟨"广东省", "", "依法取得土地使用权后从事房地产开发及其经营活动", false⟩
def check_b412aa7e86aa_2 := route domain_b412aa7e86aa_2
theorem rule_b412aa7e86aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b412aa7e86aa_2 p c fact other = .included ↔ territory domain_b412aa7e86aa_2 p c ∧
    fact domain_b412aa7e86aa_2.subject = .yes ∧ (domain_b412aa7e86aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b412aa7e86aa_2 p c fact other
example : check_b412aa7e86aa_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b412aa7e86aa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b412aa7e86aa_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文
第二条　本条例适用于本省行政区域内对建筑物、构筑物及其附属设施和所占用的土地的价格进行房地产评估的活动。
法律、法规另有规定的，从其规定。
地域及另有规定 · 「本条例适用于本省行政区域内对建筑物、构筑物及其附属设施和所占用的土地的价格进行房地产评估的活动。法律、法规另有规定的，从其规定。」
-/
def domain_975a2db0da3d_2 : Domain := ⟨"广东省", "", "对建筑物、构筑物及其附属设施和所占用的土地的价格进行房地产评估的活动", true⟩
def check_975a2db0da3d_2 := route domain_975a2db0da3d_2
theorem rule_975a2db0da3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_975a2db0da3d_2 p c fact other = .included ↔ territory domain_975a2db0da3d_2 p c ∧
    fact domain_975a2db0da3d_2.subject = .yes ∧ (domain_975a2db0da3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_975a2db0da3d_2 p c fact other
example : check_975a2db0da3d_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_975a2db0da3d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_975a2db0da3d_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_975a2db0da3d_2 "广东省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_975a2db0da3d_2 "广东省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文
第二条　本条例适用于本省行政区域内的技能人才培养、使用、评价、激励等工作。
本条例所称技能人才，是指依法取得技能类职业资格证书、职业技能等级证书、专项职业能力考核证书以及其他具有相应技能水平的人员。
本条例所称高技能人才，是指高级工以上以及其他具有相应技能水平的人员。
地域和事项 · 「本条例适用于本省行政区域内的技能人才培养、使用、评价、激励等工作。」
-/
def domain_eeaad685b987_2 : Domain := ⟨"广东省", "", "的技能人才培养、使用、评价、激励等工作", false⟩
def check_eeaad685b987_2 := route domain_eeaad685b987_2
theorem rule_eeaad685b987_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eeaad685b987_2 p c fact other = .included ↔ territory domain_eeaad685b987_2 p c ∧
    fact domain_eeaad685b987_2.subject = .yes ∧ (domain_eeaad685b987_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eeaad685b987_2 p c fact other
example : check_eeaad685b987_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_eeaad685b987_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eeaad685b987_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文
第二条　本条例适用于本省行政区域内政务服务数字化及其监督管理工作。
本条例所称政务服务数字化，是指将数字技术广泛应用于政务服务，推动政务服务更加智能、便捷、高效的活动。
地域和事项 · 「本条例适用于本省行政区域内政务服务数字化及其监督管理工作。」
-/
def domain_dfc53b17879f_2 : Domain := ⟨"广东省", "", "政务服务数字化及其监督管理工作", false⟩
def check_dfc53b17879f_2 := route domain_dfc53b17879f_2
theorem rule_dfc53b17879f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfc53b17879f_2 p c fact other = .included ↔ territory domain_dfc53b17879f_2 p c ∧
    fact domain_dfc53b17879f_2.subject = .yes ∧ (domain_dfc53b17879f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfc53b17879f_2 p c fact other
example : check_dfc53b17879f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_dfc53b17879f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfc53b17879f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文
第二条　本条例适用于本省行政区域内促进数字经济发展，以及为数字经济提供支撑保障等相关活动。
本条例所称数字经济，是指以数据资源为关键生产要素，以现代信息网络作为重要载体，以信息通信技术的有效使用作为效率提升和经济结构优化的重要推动力的一系列经济活动。
地域和事项 · 「本条例适用于本省行政区域内促进数字经济发展，以及为数字经济提供支撑保障等相关活动。」
-/
def domain_d52d99da2583_2 : Domain := ⟨"广东省", "", "促进数字经济发展，以及为数字经济提供支撑保障等相关活动", false⟩
def check_d52d99da2583_2 := route domain_d52d99da2583_2
theorem rule_d52d99da2583_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d52d99da2583_2 p c fact other = .included ↔ territory domain_d52d99da2583_2 p c ∧
    fact domain_d52d99da2583_2.subject = .yes ∧ (domain_d52d99da2583_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d52d99da2583_2 p c fact other
example : check_d52d99da2583_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_d52d99da2583_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d52d99da2583_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文
第三条　本省行政区域内文化设施的规划、建设、保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内文化设施的规划、建设、保护、利用和管理，适用本条例。」
-/
def domain_296539ecca20_3 : Domain := ⟨"广东省", "", "文化设施的规划、建设、保护、利用和管理", false⟩
def check_296539ecca20_3 := route domain_296539ecca20_3
theorem rule_296539ecca20_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_296539ecca20_3 p c fact other = .included ↔ territory domain_296539ecca20_3 p c ∧
    fact domain_296539ecca20_3.subject = .yes ∧ (domain_296539ecca20_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_296539ecca20_3 p c fact other
example : check_296539ecca20_3 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_296539ecca20_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_296539ecca20_3 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文
第二条　本条例适用于本省行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本省行政区域内的文明行为促进工作及相关活动。」
-/
def domain_74e9b18dd9da_2 : Domain := ⟨"广东省", "", "的文明行为促进工作及相关活动", false⟩
def check_74e9b18dd9da_2 := route domain_74e9b18dd9da_2
theorem rule_74e9b18dd9da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74e9b18dd9da_2 p c fact other = .included ↔ territory domain_74e9b18dd9da_2 p c ∧
    fact domain_74e9b18dd9da_2.subject = .yes ∧ (domain_74e9b18dd9da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74e9b18dd9da_2 p c fact other
example : check_74e9b18dd9da_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_74e9b18dd9da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74e9b18dd9da_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文
第二条　本条例适用于本省行政区域内促进农村集体经济组织通过构建产权明晰、分配合理的运行机制以及探索资源发包、物业出租、居间服务、经营性财产参股等多样化途径，发展新型农村集体经济的活动。
地域和事项 · 「本条例适用于本省行政区域内促进农村集体经济组织通过构建产权明晰、分配合理的运行机制以及探索资源发包、物业出租、居间服务、经营性财产参股等多样化途径，发展新型农村集体经济的活动。」
-/
def domain_dcaef41681b2_2 : Domain := ⟨"广东省", "", "促进农村集体经济组织通过构建产权明晰、分配合理的运行机制以及探索资源发包、物业出租、居间服务、经营性财产参股等多样化途径，发展新型农村集体经济的活动", false⟩
def check_dcaef41681b2_2 := route domain_dcaef41681b2_2
theorem rule_dcaef41681b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dcaef41681b2_2 p c fact other = .included ↔ territory domain_dcaef41681b2_2 p c ∧
    fact domain_dcaef41681b2_2.subject = .yes ∧ (domain_dcaef41681b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dcaef41681b2_2 p c fact other
example : check_dcaef41681b2_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_dcaef41681b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dcaef41681b2_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第二条　本条例适用于本省行政区域内的旅游活动以及旅游资源保护、规划建设、公共服务、产业促进、经营服务以及相关的监督管理。
地域和事项 · 「本条例适用于本省行政区域内的旅游活动以及旅游资源保护、规划建设、公共服务、产业促进、经营服务以及相关的监督管理。」
-/
def domain_42272f657f0e_2 : Domain := ⟨"广东省", "", "的旅游活动以及旅游资源保护、规划建设、公共服务、产业促进、经营服务以及相关的监督管理", false⟩
def check_42272f657f0e_2 := route domain_42272f657f0e_2
theorem rule_42272f657f0e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_42272f657f0e_2 p c fact other = .included ↔ territory domain_42272f657f0e_2 p c ∧
    fact domain_42272f657f0e_2.subject = .yes ∧ (domain_42272f657f0e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_42272f657f0e_2 p c fact other
example : check_42272f657f0e_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_42272f657f0e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_42272f657f0e_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第九条　旅游者进行旅游活动，应当履行下列义务：
（一）遵守公共秩序和社会公德，爱护旅游设施，保护旅游资源和生态环境，文明旅游；
（二）尊重当地民族风俗习惯、文化传统和宗教信仰；
（三）对旅游经营者如实告知与旅游活动相关的个人健康信息，履行旅游合同所约定的义务；
（四）在旅游活动中遵守安全警示等旅游安全有关规定，对国家和本省应对重大突发事件暂时限制旅游活动的措施以及有关部门、机构或者旅游经营者采取的安全防范和应急处置措施予以配合；
（五）法律、法规规定的其他义务。
分项义务 · 「旅游者进行旅游活动，应当履行下列义务：」
-/
def check_42272f657f0e_9 := review .obligation 5
theorem rule_42272f657f0e_9 (xs : List Item) :
    check_42272f657f0e_9 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_42272f657f0e_9 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_42272f657f0e_9 (List.replicate 5 .yes) = .clear := by decide
example : check_42272f657f0e_9 (List.replicate 5 .unknown) = .pending := by decide
example : check_42272f657f0e_9 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十二条　旅游经营者在旅游经营活动中应当履行下列义务：
（一）需要第三方提供游览、住宿、交通、餐饮、购物、娱乐等旅游服务的，从具有法定资质的经营者中选择；
（二）履行合同义务，根据法律、法规和相关标准要求提供规范化的旅游服务；
（三）建立和落实安全责任制度，保障旅游者的人身、财产安全；
（四）保护旅游资源和旅游环境，维护社会公共利益；
（五）为旅游者依法处理旅游纠纷提供必要的协助；
（六）对旅游从业人员进行法律、法规、职业道德、执业规范、业务技能和安全知识等培训；
（七）法律、法规规定的其他义务。
分项义务 · 「旅游经营者在旅游经营活动中应当履行下列义务：」
-/
def check_42272f657f0e_12 := review .obligation 7
theorem rule_42272f657f0e_12 (xs : List Item) :
    check_42272f657f0e_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_42272f657f0e_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_42272f657f0e_12 (List.replicate 7 .yes) = .clear := by decide
example : check_42272f657f0e_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_42272f657f0e_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文
第十五条　旅游从业人员从事旅游业务，应当履行下列义务：
（一）接受安全生产教育和培训，依法佩戴或者携带导游证等证件；
（二）遵守职业道德，尊重旅游者的民族风俗习惯和宗教信仰；
（三）依法向旅游者告知和解释旅游文明行为规范，引导旅游者安全、健康、文明、环保旅游；
（四）遵守旅游目的地法律和尊重当地民族风俗习惯，及时制止旅游者违背旅游目的地法律、风俗习惯的言行等不文明行为；
（五）法律、法规规定的其他义务。
分项义务 · 「旅游从业人员从事旅游业务，应当履行下列义务：」
-/
def check_42272f657f0e_15 := review .obligation 5
theorem rule_42272f657f0e_15 (xs : List Item) :
    check_42272f657f0e_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_42272f657f0e_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_42272f657f0e_15 (List.replicate 5 .yes) = .clear := by decide
example : check_42272f657f0e_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_42272f657f0e_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文
第十八条　机动车排放检验机构应当遵守下列规定：
（一）依据法定的检测方法、检测标准对机动车排气污染进行检测；
（二）检测使用的仪器、设备，应当按规定向市场监督管理部门申请计量检定；
（三）出具真实、准确的机动车排气污染检测结果；
（四）实时向当地地级以上市生态环境主管部门及公安机关交通管理部门传递相关检测数据，并接受其监督；
（五）建立机动车排气污染检测档案；
（六）不得以任何方式经营或者参与经营机动车维修业务。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_648788fd1c7e_18 := review .obligation 6
theorem rule_648788fd1c7e_18 (xs : List Item) :
    check_648788fd1c7e_18 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_648788fd1c7e_18 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_648788fd1c7e_18 (List.replicate 6 .yes) = .clear := by decide
example : check_648788fd1c7e_18 (List.replicate 6 .unknown) = .pending := by decide
example : check_648788fd1c7e_18 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第十一条　村民选举委员会履行下列职责：
（一）开展宣传动员工作，解答村民提出的有关选举的问题；
（二）制定本村换届选举工作实施方案，经村民会议或者村民代表会议通过，报乡、民族乡、镇村民委员会换届选举工作指导小组备案后公告；
（三）确定、公布选举方式、选举日和日程安排，准备村民委员会成员候选人提名表、选票和其他表格；
（四）培训监票人、计票人、唱票人、公共代写人等工作人员；
（五）审查、登记并公布登记参加选举的村民名单，处理村民对登记参加选举的村民名单有异议的申诉；
（六）审查村民委员会成员候选人资格，依法确定、公布候选人名单，审查所得票数符合当选要求者的资格；
（七）组织投票选举，公布选举结果，并报乡、民族乡、镇村民委员会换届选举工作指导小组备案；
（八）总结和上报选举工作情况，建立健全选举工作档案；
（九）主持村民委员会的工作移交；
（十）依法承办村民委员会换届选举工作中的其他事项。
分项义务 · 「村民选举委员会履行下列职责：」
-/
def check_d7af62f10d57_11 := review .obligation 10
theorem rule_d7af62f10d57_11 (xs : List Item) :
    check_d7af62f10d57_11 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_d7af62f10d57_11 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_d7af62f10d57_11 (List.replicate 10 .yes) = .clear := by decide
example : check_d7af62f10d57_11 (List.replicate 10 .unknown) = .pending := by decide
example : check_d7af62f10d57_11 (List.replicate 9 .no) = .wrongCount := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第三十六条　任何组织和个人不得有下列行为：
（一）以暴力、威胁、欺骗、诽谤等手段致使村民、候选人不能依法行使选举权、被选举权；
（二）用金钱收买或者其他手段贿赂村民、候选人或者选举工作人员；
（三）涂改、伪造选票或者虚报选票数；
（四）妨害村民选举委员会和选举工作人员履行职责。
村民对前款所列情形有权向乡、民族乡、镇的人民代表大会和人民政府或者县级人民代表大会常务委员会和人民政府及其有关主管部门举报，由乡级或者县级人民政府负责调查并依法处理。
候选人有本条第一款规定行为的，由乡、民族乡、镇村民委员会换届选举工作指导小组指导选举委员会取消其候选人资格。
分项禁止 · 「任何组织和个人不得有下列行为：」
-/
def check_d7af62f10d57_36 := review .prohibition 4
theorem rule_d7af62f10d57_36 (xs : List Item) :
    check_d7af62f10d57_36 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_d7af62f10d57_36 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_d7af62f10d57_36 (List.replicate 4 .no) = .clear := by decide
example : check_d7af62f10d57_36 (List.replicate 4 .unknown) = .pending := by decide
example : check_d7af62f10d57_36 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文
第四十四条　村民委员会成员有下列情形之一的，其职务自行终止：
（一）死亡的；
（二）被判处刑罚的；
（三）丧失行为能力的；
（四）连续两次民主评议不称职的。
村民委员会成员职务自行终止的，或者因罢免、辞职、其他原因发生职务变动的，村民委员会应当予以公告，并报乡、民族乡、镇人民政府和不设区的市、市辖区、县、自治县基层群众自治指导监督部门和人民政府民政部门备案。
列举情形之一 · 「村民委员会成员有下列情形之一的，其职务自行终止：」
-/
def check_d7af62f10d57_44 := review .alternative 4
theorem rule_d7af62f10d57_44 (xs : List Item) :
    check_d7af62f10d57_44 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_d7af62f10d57_44 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_d7af62f10d57_44 (List.replicate 4 .no) = .clear := by decide
example : check_d7af62f10d57_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_d7af62f10d57_44 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文
第二条　本条例适用于本省行政区域内林木林地权属争议（以下简称林权争议）的调解处理（以下简称调处）活动。
地域和事项 · 「本条例适用于本省行政区域内林木林地权属争议（以下简称林权争议）的调解处理（以下简称调处）活动。」
-/
def domain_49b213a3db02_2 : Domain := ⟨"广东省", "", "林木林地权属争议（以下简称林权争议）的调解处理（以下简称调处）活动", false⟩
def check_49b213a3db02_2 := route domain_49b213a3db02_2
theorem rule_49b213a3db02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_49b213a3db02_2 p c fact other = .included ↔ territory domain_49b213a3db02_2 p c ∧
    fact domain_49b213a3db02_2.subject = .yes ∧ (domain_49b213a3db02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_49b213a3db02_2 p c fact other
example : check_49b213a3db02_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_49b213a3db02_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_49b213a3db02_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文
第八条　县级林长履行下列职责：
（一）组织领导责任区域内林业资源保护发展工作，落实森林资源保护发展目标责任制；
（二）督促、协调有关部门和下级林长履行职责，协调解决责任区域内林业资源保护发展中的重点难点问题；
（三）督促落实绿美广东生态建设工作任务，推动国土绿化、生态修复、生物多样性保护、森林可持续经营等工作；
（四）推动加强野生动植物、古树名木、湿地等保护工作；
（五）组织落实森林防灭火、林业有害生物防治责任和措施；
（六）推动以国家公园为主体的自然保护地体系建设；
（七）推动深化林业改革，引导培育林业优势特色产业，发展绿色富民经济；
（八）林长制工作相关的其他职责。
分项义务 · 「县级林长履行下列职责：」
-/
def check_bbca3833c592_8 := review .obligation 8
theorem rule_bbca3833c592_8 (xs : List Item) :
    check_bbca3833c592_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bbca3833c592_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bbca3833c592_8 (List.replicate 8 .yes) = .clear := by decide
example : check_bbca3833c592_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_bbca3833c592_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文
第九条　镇级林长履行下列职责：
（一）组织领导责任区域内林业资源保护发展工作，落实森林资源保护发展目标责任制；
（二）督促、协调村级林长履行职责，协调解决责任区域内林业资源保护发展中的重点难点问题；
（三）督促落实绿美广东生态建设工作任务；
（四）推动加强野生动植物、古树名木、湿地等保护工作；
（五）组织落实森林防灭火、林业有害生物防治责任和措施；
（六）组织建设基层护林队伍，加强林业资源源头网格化管理；
（七）督促指导森林、林木、林地的所有者、使用者和经营者履行管护主体责任，指导经营主体科学发展林业生产；
（八）林长制工作相关的其他职责。
分项义务 · 「镇级林长履行下列职责：」
-/
def check_bbca3833c592_9 := review .obligation 8
theorem rule_bbca3833c592_9 (xs : List Item) :
    check_bbca3833c592_9 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bbca3833c592_9 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bbca3833c592_9 (List.replicate 8 .yes) = .clear := by decide
example : check_bbca3833c592_9 (List.replicate 8 .unknown) = .pending := by decide
example : check_bbca3833c592_9 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广东省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299ce672850ab
原文
第十条　村级林长履行下列职责：
（一）组织落实责任区域内林业资源保护发展具体工作；
（二）常态化开展巡查工作，及时发现、劝阻、报告破坏林业资源的行为；
（三）及时上报森林火灾、林业有害生物灾害等相关情况，协助做好森林防灭火、林业有害生物防治等防灾减灾工作；
（四）协助督促森林、林木、林地的所有者、使用者和经营者落实管护主体责任；
（五）组织开展相关法律法规宣传教育；
（六）林长制工作相关的其他职责。
分项义务 · 「村级林长履行下列职责：」
-/
def check_bbca3833c592_10 := review .obligation 6
theorem rule_bbca3833c592_10 (xs : List Item) :
    check_bbca3833c592_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bbca3833c592_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bbca3833c592_10 (List.replicate 6 .yes) = .clear := by decide
example : check_bbca3833c592_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_bbca3833c592_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第二条　本条例适用于本省行政区域内查处生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供服务的违法行为的活动。
地域和事项 · 「本条例适用于本省行政区域内查处生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供服务的违法行为的活动。」
-/
def domain_cc1bc7fc310f_2 : Domain := ⟨"广东省", "", "查处生产、销售假冒伪劣商品，以及为生产、销售假冒伪劣商品提供服务的违法行为的活动", false⟩
def check_cc1bc7fc310f_2 := route domain_cc1bc7fc310f_2
theorem rule_cc1bc7fc310f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cc1bc7fc310f_2 p c fact other = .included ↔ territory domain_cc1bc7fc310f_2 p c ∧
    fact domain_cc1bc7fc310f_2.subject = .yes ∧ (domain_cc1bc7fc310f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cc1bc7fc310f_2 p c fact other
example : check_cc1bc7fc310f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_cc1bc7fc310f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cc1bc7fc310f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文
第十条　有下列情形之一的，为假冒伪劣商品：
（一）不符合保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的；
（二）掺杂掺假，以假充真，以次充好，以旧充新，以不合格商品冒充合格商品的；
（三）未依法取得许可或者假冒许可证编号的；
（四）使用假冒伪劣原材料、零部件进行生产、加工、制作或者组装的；
（五）使用国家禁止使用的原料生产食品添加剂的；
（六）食品中有违反国家标准超范围、超限量使用的添加剂的；
（七）过期、失效、变质的；
（八）生产国家明令淘汰产品或者销售国家明令淘汰并停止销售产品的；
（九）篡改生产日期、安全使用期、有效期、失效日期或者保质期的；
（十）伪造商品产地、伪造或者冒用厂名、厂址的；
（十一）假冒认证标志、采用国际标准产品标志、名优标志、防伪标志、地理标志专用标志、保健食品专用标志、商品条码等标志标识，或者假冒合格证书、检验报告、质量保证书等质量证明文件的；
（十二）商品质量不符合标识、说明书表明的质量状况的；
（十三）盗版复制或者假冒注册商标、专利的；
（十四）法律、法规规定的其他假冒伪劣商品。
列举情形之一 · 「有下列情形之一的，为假冒伪劣商品：」
-/
def check_cc1bc7fc310f_10 := review .alternative 14
theorem rule_cc1bc7fc310f_10 (xs : List Item) :
    check_cc1bc7fc310f_10 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_cc1bc7fc310f_10 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_cc1bc7fc310f_10 (List.replicate 14 .no) = .clear := by decide
example : check_cc1bc7fc310f_10 (List.replicate 14 .unknown) = .pending := by decide
example : check_cc1bc7fc310f_10 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第二条　本省行政区域内标准的制定、实施及其监督管理等活动，适用本条例。
地域和事项 · 「本省行政区域内标准的制定、实施及其监督管理等活动，适用本条例。」
-/
def domain_847b7b9ab5dc_2 : Domain := ⟨"广东省", "", "标准的制定、实施及其监督管理等活动", false⟩
def check_847b7b9ab5dc_2 := route domain_847b7b9ab5dc_2
theorem rule_847b7b9ab5dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_847b7b9ab5dc_2 p c fact other = .included ↔ territory domain_847b7b9ab5dc_2 p c ∧
    fact domain_847b7b9ab5dc_2.subject = .yes ∧ (domain_847b7b9ab5dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_847b7b9ab5dc_2 p c fact other
example : check_847b7b9ab5dc_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_847b7b9ab5dc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_847b7b9ab5dc_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第六条　省人民政府标准化行政主管部门统一管理全省标准化工作，依法履行下列职责：
（一）组织制定本省标准化工作规划、计划；
（二）组织制定地方标准，负责地方标准的立项、编号、发布、备案；
（三）对标准的制定和有关行政主管部门组织实施标准进行指导和监督；
（四）管理标准化技术委员会；
（五）加强标准化工作的信息化建设；
（六）法律、法规规定的其他职责。
地级以上市、县级人民政府标准化行政主管部门依照法定职责统一管理本行政区域内的标准化工作。
分项义务 · 「省人民政府标准化行政主管部门统一管理全省标准化工作，依法履行下列职责：」
-/
def check_847b7b9ab5dc_6 := review .obligation 6
theorem rule_847b7b9ab5dc_6 (xs : List Item) :
    check_847b7b9ab5dc_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_847b7b9ab5dc_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_847b7b9ab5dc_6 (List.replicate 6 .yes) = .clear := by decide
example : check_847b7b9ab5dc_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_847b7b9ab5dc_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文
第七条　省人民政府有关行政主管部门分工管理本部门、本行业的标准化工作，履行下列职责：
（一）开展标准化研究，提出标准化需求，制定本部门、本行业的标准化工作计划，并建立标准化工作与本部门本行业业务工作同时规划、同时推进和同时落实工作机制；
（二）负责本部门、本行业地方标准的立项申请、组织起草、征求意见和技术审查；
（三）对本部门、本行业地方标准等标准的制定进行指导和监督；
（四）组织本部门、本行业地方标准等标准的宣传和实施，对标准实施进行监督检查；
（五）协助标准化行政主管部门管理本部门、本行业的标准化技术委员会；
（六）法律、法规规定的其他职责。
地级以上市、县级人民政府有关行政主管部门依照法定职责分工管理本行政区域内本部门、本行业的标准化工作。
分项义务 · 「省人民政府有关行政主管部门分工管理本部门、本行业的标准化工作，履行下列职责：」
-/
def check_847b7b9ab5dc_7 := review .obligation 6
theorem rule_847b7b9ab5dc_7 (xs : List Item) :
    check_847b7b9ab5dc_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_847b7b9ab5dc_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_847b7b9ab5dc_7 (List.replicate 6 .yes) = .clear := by decide
example : check_847b7b9ab5dc_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_847b7b9ab5dc_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文
第二条　本条例适用于本省行政区域内森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动。
地域和事项 · 「本条例适用于本省行政区域内森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动。」
-/
def domain_3dc273cf44ae_2 : Domain := ⟨"广东省", "", "森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动", false⟩
def check_3dc273cf44ae_2 := route domain_3dc273cf44ae_2
theorem rule_3dc273cf44ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3dc273cf44ae_2 p c fact other = .included ↔ territory domain_3dc273cf44ae_2 p c ∧
    fact domain_3dc273cf44ae_2.subject = .yes ∧ (domain_3dc273cf44ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3dc273cf44ae_2 p c fact other
example : check_3dc273cf44ae_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3dc273cf44ae_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3dc273cf44ae_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文
第二条　本条例适用于本省行政区域内婚前孕前保健、孕产期保健、婴儿保健等母婴保健技术服务以及相关监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内婚前孕前保健、孕产期保健、婴儿保健等母婴保健技术服务以及相关监督管理活动。」
-/
def domain_fadcd7aa31ed_2 : Domain := ⟨"广东省", "", "婚前孕前保健、孕产期保健、婴儿保健等母婴保健技术服务以及相关监督管理活动", false⟩
def check_fadcd7aa31ed_2 := route domain_fadcd7aa31ed_2
theorem rule_fadcd7aa31ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fadcd7aa31ed_2 p c fact other = .included ↔ territory domain_fadcd7aa31ed_2 p c ∧
    fact domain_fadcd7aa31ed_2.subject = .yes ∧ (domain_fadcd7aa31ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fadcd7aa31ed_2 p c fact other
example : check_fadcd7aa31ed_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fadcd7aa31ed_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fadcd7aa31ed_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文
第二条　本条例适用于本省行政区域内从事气候资源保护和开发利用活动。
本条例所称气候资源，是指能被生产、生活和生态利用的太阳光照、热量、降水、云水、风、大气成分等自然物质和能量。
地域和事项 · 「本条例适用于本省行政区域内从事气候资源保护和开发利用活动。」
-/
def domain_c97c41010556_2 : Domain := ⟨"广东省", "", "从事气候资源保护和开发利用活动", false⟩
def check_c97c41010556_2 := route domain_c97c41010556_2
theorem rule_c97c41010556_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c97c41010556_2 p c fact other = .included ↔ territory domain_c97c41010556_2 p c ∧
    fact domain_c97c41010556_2.subject = .yes ∧ (domain_c97c41010556_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c97c41010556_2 p c fact other
example : check_c97c41010556_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c97c41010556_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c97c41010556_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文
第二十九条　车用气瓶使用人应当遵守下列规定：
（一）需要安装或者更换车用气瓶的，应当选用符合相关安全技术规范和标准的车用气瓶；
（二）因安装车用气瓶导致机动车车辆技术数据发生变化的，应当向原登记的公安机关交通管理部门申请变更登记；
（三）按照安全技术规范的要求，在车用气瓶检验合格有效期届满前一个月向气瓶检验机构提出检验要求；
（四）配合车用气瓶充装单位办理车用气瓶登记和信息的更新，主动提交车用气瓶的出厂资料、安装合格证明、安装监督检验证书以及检验报告等；
（五）车辆报废时，车用气瓶应当随同车辆同时报废；
（六）车用气瓶达到报废条件的，应当及时送交气瓶检验机构进行破坏性处理。
分项义务 · 「车用气瓶使用人应当遵守下列规定：」
-/
def check_77abbe477540_29 := review .obligation 6
theorem rule_77abbe477540_29 (xs : List Item) :
    check_77abbe477540_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_77abbe477540_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_77abbe477540_29 (List.replicate 6 .yes) = .clear := by decide
example : check_77abbe477540_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_77abbe477540_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第二条　本条例适用于本省行政区域内的水土保持活动。
地域和事项 · 「本条例适用于本省行政区域内的水土保持活动。」
-/
def domain_ffbf3ebc24fb_2 : Domain := ⟨"广东省", "", "的水土保持活动", false⟩
def check_ffbf3ebc24fb_2 := route domain_ffbf3ebc24fb_2
theorem rule_ffbf3ebc24fb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ffbf3ebc24fb_2 p c fact other = .included ↔ territory domain_ffbf3ebc24fb_2 p c ∧
    fact domain_ffbf3ebc24fb_2.subject = .yes ∧ (domain_ffbf3ebc24fb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ffbf3ebc24fb_2 p c fact other
example : check_ffbf3ebc24fb_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ffbf3ebc24fb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ffbf3ebc24fb_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文
第三十四条　县级以上人民政府水行政主管部门依法对预防和治理水土流失工作情况进行监督管理，并履行下列职责：
（一）建立健全水土保持监督检查制度；
（二）依照确定的权限对水土保持方案进行审批；
（三）对生产建设单位实施水土保持方案和采取水土保持措施的情况进行监督检查；
（四）对监督检查中发现的水土流失问题，应当责令限期整改或者采取补救措施；
（五）依法查处违反水土保持法律、法规的行为，将查处情况记入信用记录并予以公开；
（六）法律、法规规定的其他水土保持监督管理职责。
县级以上人民政府水行政主管部门可以通过购买服务等方式辅助开展水土保持检查工作。
分项义务 · 「县级以上人民政府水行政主管部门依法对预防和治理水土流失工作情况进行监督管理，并履行下列职责：」
-/
def check_ffbf3ebc24fb_34 := review .obligation 6
theorem rule_ffbf3ebc24fb_34 (xs : List Item) :
    check_ffbf3ebc24fb_34 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ffbf3ebc24fb_34 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ffbf3ebc24fb_34 (List.replicate 6 .yes) = .clear := by decide
example : check_ffbf3ebc24fb_34 (List.replicate 6 .unknown) = .pending := by decide
example : check_ffbf3ebc24fb_34 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文
第二条　本条例适用于本省行政区域内水文站网规划与建设，水文水资源监测，水文情报预报，水文水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动。
地域和事项 · 「本条例适用于本省行政区域内水文站网规划与建设，水文水资源监测，水文情报预报，水文水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动。」
-/
def domain_a1b48d54ba55_2 : Domain := ⟨"广东省", "", "水文站网规划与建设，水文水资源监测，水文情报预报，水文水资源调查评价，水文监测资料汇交、管理与使用，水文设施与水文监测环境的保护等活动", false⟩
def check_a1b48d54ba55_2 := route domain_a1b48d54ba55_2
theorem rule_a1b48d54ba55_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a1b48d54ba55_2 p c fact other = .included ↔ territory domain_a1b48d54ba55_2 p c ∧
    fact domain_a1b48d54ba55_2.subject = .yes ∧ (domain_a1b48d54ba55_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a1b48d54ba55_2 p c fact other
example : check_a1b48d54ba55_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a1b48d54ba55_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a1b48d54ba55_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文
第四十二条　在饮用水水源保护区内禁止下列行为：
（一）设置排污口；
（二）设置油类及其他有毒有害物品的储存罐、仓库、堆栈和废弃物回收场、加工场；
（三）排放、倾倒、堆放、处置剧毒物品、放射性物质以及油类、酸碱类物质、工业废渣、生活垃圾、医疗废物及其他废弃物；
（四）从事船舶制造、修理、拆解作业；
（五）利用码头等设施或者船舶装卸油类、垃圾、粪便、煤、有毒有害物品；
（六）利用船舶运输剧毒物品、危险废物以及国家规定禁止运输的其他危险化学品；
（七）运输剧毒物品的车辆通行；
（八）其他污染饮用水水源的行为。
除前款规定外，饮用水水源一级保护区内还不得停泊与保护水源无关的船舶、木排、竹排，不得从事网箱养殖、旅游、游泳、垂钓、放养畜禽活动或者其他可能污染饮用水水体的活动。
在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取有效措施，防止污染饮用水水体。
分项禁止 · 「在饮用水水源保护区内禁止下列行为：」
-/
def check_fa0ffd2b5a0f_42 := review .prohibition 8
theorem rule_fa0ffd2b5a0f_42 (xs : List Item) :
    check_fa0ffd2b5a0f_42 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_fa0ffd2b5a0f_42 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_fa0ffd2b5a0f_42 (List.replicate 8 .no) = .clear := by decide
example : check_fa0ffd2b5a0f_42 (List.replicate 8 .unknown) = .pending := by decide
example : check_fa0ffd2b5a0f_42 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文
第二条　本省行政区域内河道入海河口滩涂（以下简称河口滩涂）的开发利用、整治和管理，适用本条例。
本条例所称河口滩涂开发利用，是指从事河口滩涂的促淤、圈围、围垦等活动。
地域和事项 · 「本省行政区域内河道入海河口滩涂（以下简称河口滩涂）的开发利用、整治和管理，适用本条例。」
-/
def domain_1097b28602ee_2 : Domain := ⟨"广东省", "", "河道入海河口滩涂（以下简称河口滩涂）的开发利用、整治和管理", false⟩
def check_1097b28602ee_2 := route domain_1097b28602ee_2
theorem rule_1097b28602ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1097b28602ee_2 p c fact other = .included ↔ territory domain_1097b28602ee_2 p c ∧
    fact domain_1097b28602ee_2.subject = .yes ∧ (domain_1097b28602ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1097b28602ee_2 p c fact other
example : check_1097b28602ee_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1097b28602ee_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1097b28602ee_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第七条　县级以上总河长负责组织领导本行政区域河湖管理保护和合理利用工作，是本行政区域河湖长制工作的第一责任人，履行下列职责：
（一）组织审定河湖管理保护和合理利用的重大事项、河湖长制重要制度文件等，推动建立区域间、部门间协调联动机制；
（二）组织研究部署河湖管理保护和合理利用的重点任务、重大专项行动，协调解决河湖长制推进过程中涉及全局性的重大问题；
（三）掌握河湖健康状况，开展河湖巡查调研；
（四）督导河湖长体系动态管理；
（五）组织督导落实河湖长制监督考核与激励问责制度；
（六）国家和省规定的其他职责。
镇级总河长负责组织实施本行政区域河湖长制工作，开展河湖巡查调研，协调解决河湖管理保护和合理利用的重大问题，监督指导本级和村级河长湖长履行职责。
分项义务 · 「县级以上总河长负责组织领导本行政区域河湖管理保护和合理利用工作，是本行政区域河湖长制工作的第一责任人，履行下列职责：」
-/
def check_acca8ae37184_7 := review .obligation 6
theorem rule_acca8ae37184_7 (xs : List Item) :
    check_acca8ae37184_7 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_acca8ae37184_7 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_acca8ae37184_7 (List.replicate 6 .yes) = .clear := by decide
example : check_acca8ae37184_7 (List.replicate 6 .unknown) = .pending := by decide
example : check_acca8ae37184_7 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第八条　县级以上河长湖长负责组织领导责任河湖的管理保护和合理利用工作，履行下列职责：
（一）审定并组织实施责任河湖一河一策、一湖一策方案；
（二）组织开展责任河湖突出问题专项整治，协调解决责任河湖管理保护和合理利用中的重大问题；
（三）明晰跨行政区域的河湖管理责任，确定责任河湖上下游、左右岸、干支流地区管理保护目标任务，推动建立流域统筹、区域协同、部门联动的河湖联防联治机制；
（四）掌握责任河湖健康状况，开展河湖巡查调研；
（五）对下一级河长湖长履职情况进行督导，对目标任务完成情况进行考核；
（六）国家和省规定的其他职责。
分项义务 · 「县级以上河长湖长负责组织领导责任河湖的管理保护和合理利用工作，履行下列职责：」
-/
def check_acca8ae37184_8 := review .obligation 6
theorem rule_acca8ae37184_8 (xs : List Item) :
    check_acca8ae37184_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_acca8ae37184_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_acca8ae37184_8 (List.replicate 6 .yes) = .clear := by decide
example : check_acca8ae37184_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_acca8ae37184_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第九条　镇级河长湖长负责组织领导责任河湖的管理保护和合理利用工作，履行下列职责：
（一）开展责任河湖经常性巡查，对巡查发现的问题组织整改，不能解决的问题及时向镇级总河长或者上一级河长湖长、河长制办公室、河湖长制相关成员单位报告；
（二）组织开展责任河湖日常清漂、保洁以及问题排查整治等工作；
（三）指导村级河长湖长开展工作；
（四）国家和省规定的其他职责。
分项义务 · 「镇级河长湖长负责组织领导责任河湖的管理保护和合理利用工作，履行下列职责：」
-/
def check_acca8ae37184_9 := review .obligation 4
theorem rule_acca8ae37184_9 (xs : List Item) :
    check_acca8ae37184_9 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_acca8ae37184_9 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_acca8ae37184_9 (List.replicate 4 .yes) = .clear := by decide
example : check_acca8ae37184_9 (List.replicate 4 .unknown) = .pending := by decide
example : check_acca8ae37184_9 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第十一条　县级以上河长制办公室履行下列职责：
（一）负责拟订和组织实施河湖长制有关政策、制度、计划等；
（二）承担本级河长湖长履职保障工作，履行组织、协调、分办、督办职责，推动落实河长湖长确定的事项，协调解决河湖长制工作中的问题；
（三）统筹推进幸福河湖建设和绿色水经济发展；
（四）组织开展河湖长制监督和考核工作；
（五）国家和省规定的其他职责。
分项义务 · 「县级以上河长制办公室履行下列职责：」
-/
def check_acca8ae37184_11 := review .obligation 5
theorem rule_acca8ae37184_11 (xs : List Item) :
    check_acca8ae37184_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_acca8ae37184_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_acca8ae37184_11 (List.replicate 5 .yes) = .clear := by decide
example : check_acca8ae37184_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_acca8ae37184_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文
第十二条　东江、西江、北江、韩江、鉴江流域河长制办公室协助省河长制办公室，承担相应流域管理范围内河湖长制组织实施的具体工作，履行下列职责：
（一）承担流域省级河长湖长履职保障工作，协调落实流域省级河长湖长确定和省河长制办公室交办的事项；
（二）负责建立流域管理范围内跨行政区域协作机制，推动落实河湖管理保护重点工作，协调处理河湖长制工作中的问题；
（三）协助省河长制办公室统筹推进流域管理范围内幸福河湖建设和绿色水经济发展；
（四）组织开展流域管理范围内河湖长制监督，参与省级河湖长制考核工作；
（五）交办、督办流域管理范围内的河湖问题；
（六）国家和省规定的其他职责。
分项义务 · 「东江、西江、北江、韩江、鉴江流域河长制办公室协助省河长制办公室，承担相应流域管理范围内河湖长制组织实施的具体工作，履行下列职责：」
-/
def check_acca8ae37184_12 := review .obligation 6
theorem rule_acca8ae37184_12 (xs : List Item) :
    check_acca8ae37184_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_acca8ae37184_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_acca8ae37184_12 (List.replicate 6 .yes) = .clear := by decide
example : check_acca8ae37184_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_acca8ae37184_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文
第二条　本条例适用于本省行政区域内河道的规划、保护、治理和利用及其管理活动。
本条例所称河道，包括河流、湖泊、水库库区、人工水道、行洪区和蓄滞洪区。
蓄滞洪区的管理依照《中华人民共和国防洪法》等法律法规规定执行。
地域和事项 · 「本条例适用于本省行政区域内河道的规划、保护、治理和利用及其管理活动。」
-/
def domain_0a4d2fb00dff_2 : Domain := ⟨"广东省", "", "河道的规划、保护、治理和利用及其管理活动", false⟩
def check_0a4d2fb00dff_2 := route domain_0a4d2fb00dff_2
theorem rule_0a4d2fb00dff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0a4d2fb00dff_2 p c fact other = .included ↔ territory domain_0a4d2fb00dff_2 p c ∧
    fact domain_0a4d2fb00dff_2.subject = .yes ∧ (domain_0a4d2fb00dff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0a4d2fb00dff_2 p c fact other
example : check_0a4d2fb00dff_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_0a4d2fb00dff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0a4d2fb00dff_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第三十七条　有下列情形之一的，法律援助机构可以决定先行提供法律援助：
（一）距法定时效或者期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议；
（二）需要立即申请财产保全、证据保全、行为保全或者先予执行；
（三）法律、法规、规章规定的其他紧急或者特殊情形。
受援人应当在法律援助机构确定的期限内补交规定的申请材料。受援人没有在规定的期限内补交申请材料，或者法律援助机构审查认为受援人不符合法律援助条件的，应当终止法律援助。
列举情形之一 · 「有下列情形之一的，法律援助机构可以决定先行提供法律援助：」
-/
def check_722b769ff7dd_37 := review .alternative 3
theorem rule_722b769ff7dd_37 (xs : List Item) :
    check_722b769ff7dd_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_722b769ff7dd_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_722b769ff7dd_37 (List.replicate 3 .no) = .clear := by decide
example : check_722b769ff7dd_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_722b769ff7dd_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文
第三十九条　有下列情形之一的，法律援助机构应当决定终止法律援助：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据、材料；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件依法终止审理或者被撤销；
（六）受援人自行委托其他代理人或者辩护人；
（七）受援人有正当理由要求终止法律援助；
（八）依申请提供法律援助的案件，受援人拒绝法律援助机构指派的法律援助人员为其辩护或者代理；
（九）受援人拒不签署应当由其本人签字的法律文书和有关材料，导致法律援助事项无法办理，但受援人属于本条例第十四条第一款规定情形的除外；
（十）受援人失去联系或者死亡，无法继续为其提供法律援助；
（十一）法律法规规定应当终止的其他情形。
法律援助机构决定终止法律援助的，除前款第十项规定的情形外，应当将终止法律援助决定书送达受援人。
列举情形之一 · 「有下列情形之一的，法律援助机构应当决定终止法律援助：」
-/
def check_722b769ff7dd_39 := review .alternative 11
theorem rule_722b769ff7dd_39 (xs : List Item) :
    check_722b769ff7dd_39 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_722b769ff7dd_39 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_722b769ff7dd_39 (List.replicate 11 .no) = .clear := by decide
example : check_722b769ff7dd_39 (List.replicate 11 .unknown) = .pending := by decide
example : check_722b769ff7dd_39 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文
第七条　有下列情形之一的，可以修改海洋功能区划：
（一）海域自然资源或者生态环境等发生重大变化，难以实施原确定功能的；
（二）公共利益、国防安全需要的；
（三）国家或者省进行重大能源、交通等基础设施建设需要的；
（四）法律、法规规定需要变更海洋功能区划的。
修改海洋功能区划，由海洋行政主管部门会同本级人民政府有关部门提出修改方案，报原批准机关批准。
列举情形之一 · 「有下列情形之一的，可以修改海洋功能区划：」
-/
def check_fc170a2f30e4_7 := review .alternative 4
theorem rule_fc170a2f30e4_7 (xs : List Item) :
    check_fc170a2f30e4_7 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_fc170a2f30e4_7 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_fc170a2f30e4_7 (List.replicate 4 .no) = .clear := by decide
example : check_fc170a2f30e4_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_fc170a2f30e4_7 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文
第二十六条　有下列情形之一的，原批准使用海域的人民政府依法收回海域使用权，不动产登记机构依法办理注销登记：
（一）公共利益或者国家安全需要的；
（二）海域自然资源或者自然条件发生重大变化，海域使用权人提出注销申请获批准的；
（三）严重破坏海域环境和生态平衡的；
（四）擅自改变海域用途并在限期内拒不改正的；
（五）经批准使用的海域无正当理由闲置或者荒废满二年的。
因前款第一项情形提前收回海域使用权的，应当根据海域使用年限和开发利用情况，对海域使用权人依法给予相应补偿。
海域使用权终止的，原海域使用权人应当拆除可能造成海域环境污染或者影响其他用海项目用海的设施或构筑物。
列举情形之一 · 「有下列情形之一的，原批准使用海域的人民政府依法收回海域使用权，不动产登记机构依法办理注销登记：」
-/
def check_fc170a2f30e4_26 := review .alternative 5
theorem rule_fc170a2f30e4_26 (xs : List Item) :
    check_fc170a2f30e4_26 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_fc170a2f30e4_26 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_fc170a2f30e4_26 (List.replicate 5 .no) = .clear := by decide
example : check_fc170a2f30e4_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc170a2f30e4_26 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文
第二十五条　渔业船舶有下列情形之一的，应当予以报废：
（一）船舶的安全性能已发生变化，无修复价值，经渔业船舶检验机构检验认定不得继续航行作业的；
（二）船舶所有人自愿要求报废的。
报废的渔业船舶不得继续用于渔业生产活动，不得在渔港水域内停泊。报废的渔业船舶应当在渔业主管部门监督下，在适当的场所予以拆解或者销毁。
生活困难的渔民报废渔业船舶的，所在地人民政府应当在就业、安居、技能培训、子女职业教育等方面予以扶持或者帮助。
列举情形之一 · 「渔业船舶有下列情形之一的，应当予以报废：」
-/
def check_1f04223f90c3_25 := review .alternative 2
theorem rule_1f04223f90c3_25 (xs : List Item) :
    check_1f04223f90c3_25 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_1f04223f90c3_25 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_1f04223f90c3_25 (List.replicate 2 .no) = .clear := by decide
example : check_1f04223f90c3_25 (List.replicate 2 .unknown) = .pending := by decide
example : check_1f04223f90c3_25 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文
第二条　在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事港口规划、建设、维护、经营、管理及其相关活动，适用本条例。」
-/
def domain_5cb5fa1f73a2_2 : Domain := ⟨"广东省", "", "从事港口规划、建设、维护、经营、管理及其相关活动", false⟩
def check_5cb5fa1f73a2_2 := route domain_5cb5fa1f73a2_2
theorem rule_5cb5fa1f73a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5cb5fa1f73a2_2 p c fact other = .included ↔ territory domain_5cb5fa1f73a2_2 p c ∧
    fact domain_5cb5fa1f73a2_2.subject = .yes ∧ (domain_5cb5fa1f73a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5cb5fa1f73a2_2 p c fact other
example : check_5cb5fa1f73a2_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_5cb5fa1f73a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5cb5fa1f73a2_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第十八条　从事瓶装燃气经营活动应当遵守下列规定：
（一）建立健全用户服务信息系统，推行实名制销售，建立用户档案，定期向燃气管理部门报送用户管理等信息；
（二）充气量的误差不超过国家规定标准；
（三）存放气瓶的瓶组站、供应站与公共建筑、居民住宅建筑等的距离符合国家规定的安全要求；
（四）瓶组站、供应站耐火等级、防火设施符合消防技术规范标准的要求；
（五）法律、法规的其他规定。
分项义务 · 「从事瓶装燃气经营活动应当遵守下列规定：」
-/
def check_73217265eb57_18 := review .obligation 5
theorem rule_73217265eb57_18 (xs : List Item) :
    check_73217265eb57_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_73217265eb57_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_73217265eb57_18 (List.replicate 5 .yes) = .clear := by decide
example : check_73217265eb57_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_73217265eb57_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文
第二十七条　有下列情形之一的，燃气用户应当安装可燃气体报警装置，并保障其正常使用：
（一）属于餐饮等行业的生产经营单位的；
（二）在符合用气条件的地下室、半地下室或通风不良场所使用管道燃气的；
（三）其他在人员聚集的室内公共场所长期使用燃气的。
鼓励前款规定以外的燃气用户安装可燃气体报警装置。
可燃气体报警装置应当具备燃气泄漏报警和自动切断等功能。
列举情形之一 · 「有下列情形之一的，燃气用户应当安装可燃气体报警装置，并保障其正常使用：」
-/
def check_73217265eb57_27 := review .alternative 3
theorem rule_73217265eb57_27 (xs : List Item) :
    check_73217265eb57_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_73217265eb57_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_73217265eb57_27 (List.replicate 3 .no) = .clear := by decide
example : check_73217265eb57_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_73217265eb57_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第二条　本条例适用于本省行政区域内的爱国卫生工作以及相关监督管理活动。
本条例所称爱国卫生工作是指动员全民参与，以改善社会卫生环境，倡导健康生活方式，控制危害健康因素，增强城乡居民体质，提高城乡居民健康素质为目的的社会性、群众性卫生活动，包括环境卫生治理和卫生健康创建、厕所建设管理、病媒生物预防控制、吸烟控制、健康促进与教育等工作。
地域和事项 · 「本条例适用于本省行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_27e71cb82a11_2 : Domain := ⟨"广东省", "", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_27e71cb82a11_2 := route domain_27e71cb82a11_2
theorem rule_27e71cb82a11_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27e71cb82a11_2 p c fact other = .included ↔ territory domain_27e71cb82a11_2 p c ∧
    fact domain_27e71cb82a11_2.subject = .yes ∧ (domain_27e71cb82a11_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27e71cb82a11_2 p c fact other
example : check_27e71cb82a11_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_27e71cb82a11_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27e71cb82a11_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第十三条　公共场所卫生应当符合下列要求：
（一）室内外的空气、通风、采光、照明、噪音、水质、顾客用具和卫生设施符合国家规定的有关标准和要求；
（二）有完善的卫生管理制度、定期检查制度；
（三）有专职或者兼职的卫生管理人员，健全的卫生责任制度。
公共场所直接为顾客服务的人员，应当接受卫生知识培训，持有健康合格证明，保持个人卫生；患有传染性疾病及其他有碍公共卫生疾病的，治愈前不得从事直接为顾客服务的工作。
分项义务 · 「公共场所卫生应当符合下列要求：」
-/
def check_27e71cb82a11_13 := review .obligation 3
theorem rule_27e71cb82a11_13 (xs : List Item) :
    check_27e71cb82a11_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_27e71cb82a11_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_27e71cb82a11_13 (List.replicate 3 .yes) = .clear := by decide
example : check_27e71cb82a11_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_27e71cb82a11_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文
第五十一条　公共场所设置的吸烟区，应当符合下列规定：
（一）远离行人必经的主要通道；
（二）设置吸烟区标识、引导标识，并在吸烟区设置吸烟危害健康的警示标识；
（三）放置收集烟灰、烟蒂等器具；
（四）符合消防安全要求。
分项义务 · 「公共场所设置的吸烟区，应当符合下列规定：」
-/
def check_27e71cb82a11_51 := review .obligation 4
theorem rule_27e71cb82a11_51 (xs : List Item) :
    check_27e71cb82a11_51 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_27e71cb82a11_51 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_27e71cb82a11_51 (List.replicate 4 .yes) = .clear := by decide
example : check_27e71cb82a11_51 (List.replicate 4 .unknown) = .pending := by decide
example : check_27e71cb82a11_51 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第二条　本条例适用于本省行政区域内物业管理活动。
本条例所称物业管理，是指业主通过选聘物业服务企业，由业主和物业服务企业按照物业服务合同约定，对房屋及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本条例适用于本省行政区域内物业管理活动。」
-/
def domain_ed8512bba398_2 : Domain := ⟨"广东省", "", "物业管理活动", false⟩
def check_ed8512bba398_2 := route domain_ed8512bba398_2
theorem rule_ed8512bba398_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed8512bba398_2 p c fact other = .included ↔ territory domain_ed8512bba398_2 p c ∧
    fact domain_ed8512bba398_2.subject = .yes ∧ (domain_ed8512bba398_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed8512bba398_2 p c fact other
example : check_ed8512bba398_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ed8512bba398_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed8512bba398_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第二十四条　业主委员会是业主大会的执行机构，履行下列职责：
（一）召集业主大会会议，向业主大会报告工作；
（二）代表业主与业主大会决定选聘或者续聘的物业服务企业签订物业服务合同；
（三）及时了解业主、物业使用人的意见和建议，监督和协助物业服务企业履行物业服务合同；
（四）督促业主、物业使用人遵守管理规约，协调处理物业管理活动中的相关问题；
（五）配合街道办事处、乡镇人民政府、居民委员会做好物业管理区域的社区建设工作；
（六）法律法规规定或者业主大会赋予的其他职责。
业主委员会对全体业主负责，接受业主监督。
分项义务 · 「业主委员会是业主大会的执行机构，履行下列职责：」
-/
def check_ed8512bba398_24 := review .obligation 6
theorem rule_ed8512bba398_24 (xs : List Item) :
    check_ed8512bba398_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ed8512bba398_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ed8512bba398_24 (List.replicate 6 .yes) = .clear := by decide
example : check_ed8512bba398_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_ed8512bba398_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第三十条　业主委员会委员应当遵守法律法规和管理规约，不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）索取、非法收受建设单位、物业服务企业或者有利害关系业主提供的利益或者报酬；
（三）利用职务之便要求物业服务企业减免物业服务费；
（四）泄露业主资料或者将业主资料用于与物业管理无关的活动；
（五）其他损害业主共同利益或者可能影响其公正履行职责的行为。
业主委员会委员违反前款规定的，经业主委员会会议决定中止其委员职务，并提请业主大会会议决定终止其委员职务。
分项禁止 · 「业主委员会委员应当遵守法律法规和管理规约，不得有下列行为：」
-/
def check_ed8512bba398_30 := review .prohibition 5
theorem rule_ed8512bba398_30 (xs : List Item) :
    check_ed8512bba398_30 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ed8512bba398_30 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ed8512bba398_30 (List.replicate 5 .no) = .clear := by decide
example : check_ed8512bba398_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_ed8512bba398_30 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文
第五十五条　物业管理区域内禁止下列行为：
（一）损坏或者擅自变动房屋承重结构、主体结构；
（二）违反法律法规以及管理规约，改变房屋用途，将住宅改变为经营性用房；
（三）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（四）破坏或者擅自改变房屋外观；
（五）违法搭建建筑物、构筑物；
（六）损坏或者擅自占用、改建物业共用部位；
（七）损坏或者擅自占用、移装共用设施设备；
（八）损毁树木、园林；
（九）存放不符合安全标准的易燃、易爆、剧毒、放射性等危险性物品，存放、铺设超负荷物品；
（十）乱丢垃圾，高空抛物；
（十一）发出超过规定标准的噪声或者影响邻居采光、通风；
（十二）法律法规和管理规约禁止的其他行为。
物业管理区域内发生上述行为时，业主、物业使用人有权投诉、举报，物业服务企业、业主委员会应当根据物业服务合同或者管理规约及时予以劝阻、制止；劝阻、制止无效的，物业服务企业、业主委员会应当及时报告有关行政主管部门，有关部门应当依法及时处理，相关业主和物业使用人应当积极予以配合。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_ed8512bba398_55 := review .prohibition 12
theorem rule_ed8512bba398_55 (xs : List Item) :
    check_ed8512bba398_55 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_ed8512bba398_55 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_ed8512bba398_55 (List.replicate 12 .no) = .clear := by decide
example : check_ed8512bba398_55 (List.replicate 12 .unknown) = .pending := by decide
example : check_ed8512bba398_55 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文
第二条　本条例适用于本省行政区域内保护和改善环境、防治污染和其他公害以及监督管理等活动。
地域和事项 · 「本条例适用于本省行政区域内保护和改善环境、防治污染和其他公害以及监督管理等活动。」
-/
def domain_64dad8361302_2 : Domain := ⟨"广东省", "", "保护和改善环境、防治污染和其他公害以及监督管理等活动", false⟩
def check_64dad8361302_2 := route domain_64dad8361302_2
theorem rule_64dad8361302_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_64dad8361302_2 p c fact other = .included ↔ territory domain_64dad8361302_2 p c ∧
    fact domain_64dad8361302_2.subject = .yes ∧ (domain_64dad8361302_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_64dad8361302_2 p c fact other
example : check_64dad8361302_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_64dad8361302_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_64dad8361302_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文
第二条　本条例适用于本省行政区域内宣传普及生态环境法律法规和知识，培养生态环境素养和行为习惯，提高生态环境保护技能等教育活动。
地域和事项 · 「本条例适用于本省行政区域内宣传普及生态环境法律法规和知识，培养生态环境素养和行为习惯，提高生态环境保护技能等教育活动。」
-/
def domain_0e0f04755d60_2 : Domain := ⟨"广东省", "", "宣传普及生态环境法律法规和知识，培养生态环境素养和行为习惯，提高生态环境保护技能等教育活动", false⟩
def check_0e0f04755d60_2 := route domain_0e0f04755d60_2
theorem rule_0e0f04755d60_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e0f04755d60_2 p c fact other = .included ↔ territory domain_0e0f04755d60_2 p c ∧
    fact domain_0e0f04755d60_2.subject = .yes ∧ (domain_0e0f04755d60_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e0f04755d60_2 p c fact other
example : check_0e0f04755d60_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_0e0f04755d60_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e0f04755d60_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十条　电梯乘用人应当遵守电梯乘用规范，安全使用电梯，不得有下列行为：
（一）使用明示停用的电梯；
（二）超过额定载荷使用电梯；
（三）在电梯内嬉戏、打闹、蹦跳，或者在运行的自动扶梯、自动人行道逆行以及在其出入口滞留；
（四）强行开启电梯层门、轿厢门；
（五）拆除、损坏电梯的零部件、附属设施或者标志、标识；
（六）其他危及人身安全或者电梯安全运行的行为。
电梯乘用人发现电梯运行异常的，应当立即告知电梯使用管理人或者其他相关人员。
电梯乘用安全规范由省特种设备安全监督管理部门制定。
分项禁止 · 「电梯乘用人应当遵守电梯乘用规范，安全使用电梯，不得有下列行为：」
-/
def check_14da31b3fd67_20 := review .prohibition 6
theorem rule_14da31b3fd67_20 (xs : List Item) :
    check_14da31b3fd67_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_14da31b3fd67_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_14da31b3fd67_20 (List.replicate 6 .no) = .clear := by decide
example : check_14da31b3fd67_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_14da31b3fd67_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文
第二十一条　电梯有下列情形之一，可能影响电梯使用安全的，电梯使用管理人应当委托电梯制造单位或者检验检测等专业服务机构进行安全评估，并根据评估结论对电梯进行更新、改造、修理：
（一）整机或者重要零部件使用年限即将届满的；
（二）因电梯故障导致人员伤亡的；
（三）受水灾、火灾、地震等灾害影响的；
（四）故障频率高，使用管理人认为需要安全评估且所有权人同意的。
有前款第一项情形的，使用管理人应当在使用年限届满之前完成安全评估；有前款第二、三项情形的，使用管理人应当在电梯恢复使用之前完成安全评估。
使用管理人委托制造单位对使用年限即将届满的电梯进行安全评估的，制造单位应当及时按照安全技术规范和标准组织评估并作出评估结论。
提倡制造单位将首次安全评估作为售后服务免费项目。
列举情形之一 · 「电梯有下列情形之一，可能影响电梯使用安全的，电梯使用管理人应当委托电梯制造单位或者检验检测等专业服务机构进行安全评估，并根据评估结论对电梯进行更新、改造、修理：」
-/
def check_14da31b3fd67_21 := review .alternative 4
theorem rule_14da31b3fd67_21 (xs : List Item) :
    check_14da31b3fd67_21 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_14da31b3fd67_21 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_14da31b3fd67_21 (List.replicate 4 .no) = .clear := by decide
example : check_14da31b3fd67_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_14da31b3fd67_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文
第二条　本条例适用于本省行政区域内知识产权保护及相关工作。
地域和事项 · 「本条例适用于本省行政区域内知识产权保护及相关工作。」
-/
def domain_8e1f04055e97_2 : Domain := ⟨"广东省", "", "知识产权保护及相关工作", false⟩
def check_8e1f04055e97_2 := route domain_8e1f04055e97_2
theorem rule_8e1f04055e97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e1f04055e97_2 p c fact other = .included ↔ territory domain_8e1f04055e97_2 p c ∧
    fact domain_8e1f04055e97_2.subject = .yes ∧ (domain_8e1f04055e97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e1f04055e97_2 p c fact other
example : check_8e1f04055e97_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_8e1f04055e97_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e1f04055e97_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文
第二条　本条例适用于本省行政区域内社会保险基金监督活动。
地域和事项 · 「本条例适用于本省行政区域内社会保险基金监督活动。」
-/
def domain_1f31acfacfe0_2 : Domain := ⟨"广东省", "", "社会保险基金监督活动", false⟩
def check_1f31acfacfe0_2 := route domain_1f31acfacfe0_2
theorem rule_1f31acfacfe0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f31acfacfe0_2 p c fact other = .included ↔ territory domain_1f31acfacfe0_2 p c ∧
    fact domain_1f31acfacfe0_2.subject = .yes ∧ (domain_1f31acfacfe0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f31acfacfe0_2 p c fact other
example : check_1f31acfacfe0_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1f31acfacfe0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f31acfacfe0_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文
第二条　本条例适用于本省行政区域内的社会力量参与自然灾害的救灾工作。
地域和事项 · 「本条例适用于本省行政区域内的社会力量参与自然灾害的救灾工作。」
-/
def domain_2602c837660d_2 : Domain := ⟨"广东省", "", "的社会力量参与自然灾害的救灾工作", false⟩
def check_2602c837660d_2 := route domain_2602c837660d_2
theorem rule_2602c837660d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2602c837660d_2 p c fact other = .included ↔ territory domain_2602c837660d_2 p c ∧
    fact domain_2602c837660d_2.subject = .yes ∧ (domain_2602c837660d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2602c837660d_2 p c fact other
example : check_2602c837660d_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2602c837660d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2602c837660d_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文
第二条　本省行政区域内的社会科学普及，适用本条例。
本条例所称社会科学普及，是指采取公众易于理解、接受和参与的方式，普及社会科学知识、传播科学思想、倡导科学方法、弘扬科学精神和人文精神的活动。
地域和事项 · 「本省行政区域内的社会科学普及，适用本条例。」
-/
def domain_c2e25f8bfe74_2 : Domain := ⟨"广东省", "", "的社会科学普及", false⟩
def check_c2e25f8bfe74_2 := route domain_c2e25f8bfe74_2
theorem rule_c2e25f8bfe74_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c2e25f8bfe74_2 p c fact other = .included ↔ territory domain_c2e25f8bfe74_2 p c ∧
    fact domain_c2e25f8bfe74_2.subject = .yes ∧ (domain_c2e25f8bfe74_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c2e25f8bfe74_2 p c fact other
example : check_c2e25f8bfe74_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c2e25f8bfe74_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c2e25f8bfe74_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文
第二条　本条例适用于本省行政区域内的科学技术普及工作及相关活动。
本条例所称科学技术普及（以下简称科普），是指采取公众易于理解、接受和参与的方式，普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本条例适用于本省行政区域内的科学技术普及工作及相关活动。」
-/
def domain_f0bfc5e30677_2 : Domain := ⟨"广东省", "", "的科学技术普及工作及相关活动", false⟩
def check_f0bfc5e30677_2 := route domain_f0bfc5e30677_2
theorem rule_f0bfc5e30677_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f0bfc5e30677_2 p c fact other = .included ↔ territory domain_f0bfc5e30677_2 p c ∧
    fact domain_f0bfc5e30677_2.subject = .yes ∧ (domain_f0bfc5e30677_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f0bfc5e30677_2 p c fact other
example : check_f0bfc5e30677_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f0bfc5e30677_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f0bfc5e30677_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文
第二条　本条例适用于本省行政区域内科技创新及其管理服务活动。
地域和事项 · 「本条例适用于本省行政区域内科技创新及其管理服务活动。」
-/
def domain_85cd4dd0c58e_2 : Domain := ⟨"广东省", "", "科技创新及其管理服务活动", false⟩
def check_85cd4dd0c58e_2 := route domain_85cd4dd0c58e_2
theorem rule_85cd4dd0c58e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_85cd4dd0c58e_2 p c fact other = .included ↔ territory domain_85cd4dd0c58e_2 p c ∧
    fact domain_85cd4dd0c58e_2.subject = .yes ∧ (domain_85cd4dd0c58e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_85cd4dd0c58e_2 p c fact other
example : check_85cd4dd0c58e_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_85cd4dd0c58e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_85cd4dd0c58e_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文
第二条　本条例适用于本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。
本条例所称突发事件，是指突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件。
法律、法规对突发公共卫生事件、社会安全事件应对作出规定的，适用其规定。有关法律、法规没有规定的，适用本条例。
地域和事项 · 「本条例适用于本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。」
-/
def domain_200647ffa78f_2 : Domain := ⟨"广东省", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_200647ffa78f_2 := route domain_200647ffa78f_2
theorem rule_200647ffa78f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_200647ffa78f_2 p c fact other = .included ↔ territory domain_200647ffa78f_2 p c ∧
    fact domain_200647ffa78f_2.subject = .yes ∧ (domain_200647ffa78f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_200647ffa78f_2 p c fact other
example : check_200647ffa78f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_200647ffa78f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_200647ffa78f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文
第十条　县级以上人民政府负责突发事件应急日常工作的机构应当履行下列职责：
（一）宣传、贯彻突发事件防范和应急处理的法律、法规、政策和应急预案；
（二）督促、指导有关部门建立健全疫情信息网络体系、疾病预防控制体系、医疗救治体系、环境卫生体系和卫生执法监督体系；
（三）督促、指导有关部门落实突发事件防范和应急措施；
（四）收集、分析和报告本行政区域内突发事件信息；
（五）根据应急预案，督促有关部门做好应急所必需的人才、物资、技术等准备工作；
（六）组织突发事件应急人员培训和应急演练。
分项义务 · 「县级以上人民政府负责突发事件应急日常工作的机构应当履行下列职责：」
-/
def check_e2a7e3873933_10 := review .obligation 6
theorem rule_e2a7e3873933_10 (xs : List Item) :
    check_e2a7e3873933_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e2a7e3873933_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e2a7e3873933_10 (List.replicate 6 .yes) = .clear := by decide
example : check_e2a7e3873933_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_e2a7e3873933_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文
第二条　本条例适用于本省行政区域内粮食生产、储备、流通、加工、应急及相关监督管理等粮食安全保障活动。
地域和事项 · 「本条例适用于本省行政区域内粮食生产、储备、流通、加工、应急及相关监督管理等粮食安全保障活动。」
-/
def domain_456221371312_2 : Domain := ⟨"广东省", "", "粮食生产、储备、流通、加工、应急及相关监督管理等粮食安全保障活动", false⟩
def check_456221371312_2 := route domain_456221371312_2
theorem rule_456221371312_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_456221371312_2 p c fact other = .included ↔ territory domain_456221371312_2 p c ∧
    fact domain_456221371312_2.subject = .yes ∧ (domain_456221371312_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_456221371312_2 p c fact other
example : check_456221371312_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_456221371312_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_456221371312_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文
第二条　本条例适用于本省行政区域内的红十字会工作及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内的红十字会工作及其相关活动。」
-/
def domain_fc2036c8f60a_2 : Domain := ⟨"广东省", "", "的红十字会工作及其相关活动", false⟩
def check_fc2036c8f60a_2 := route domain_fc2036c8f60a_2
theorem rule_fc2036c8f60a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fc2036c8f60a_2 p c fact other = .included ↔ territory domain_fc2036c8f60a_2 p c ∧
    fact domain_fc2036c8f60a_2.subject = .yes ∧ (domain_fc2036c8f60a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fc2036c8f60a_2 p c fact other
example : check_fc2036c8f60a_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_fc2036c8f60a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fc2036c8f60a_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文
第十四条　县级以上红十字会依法履行下列职责：
（一）宣传和执行《中华人民共和国红十字会法》等有关红十字方面的法律法规；
（二）开展救援、救灾的相关工作，建立红十字应急救援体系和红十字会备灾救灾信息系统；
（三）依法开展募捐活动；
（四）开展应急救护培训，普及应急救护、防灾避险和卫生健康知识，组织志愿者参与现场救护；
（五）参与、推动无偿献血、遗体和人体器官捐献工作，参与开展造血干细胞捐献的相关工作，开展艾滋病预防控制宣传和教育以及相关人道救助工作；
（六）组织开展红十字志愿服务、红十字青少年工作；
（七）完成人民政府委托事宜；
（八）协助人民政府开展与其职责相关的其他人道主义服务活动。
分项义务 · 「县级以上红十字会依法履行下列职责：」
-/
def check_fc2036c8f60a_14 := review .obligation 8
theorem rule_fc2036c8f60a_14 (xs : List Item) :
    check_fc2036c8f60a_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fc2036c8f60a_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fc2036c8f60a_14 (List.replicate 8 .yes) = .clear := by decide
example : check_fc2036c8f60a_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_fc2036c8f60a_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上地方人民政府统计机构和有关部门组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上地方人民政府统计机构和有关部门组织实施的统计活动。」
-/
def domain_61ad0282761c_2 : Domain := ⟨"广东省", "", "各级人民政府、县级以上地方人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_61ad0282761c_2 := route domain_61ad0282761c_2
theorem rule_61ad0282761c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61ad0282761c_2 p c fact other = .included ↔ territory domain_61ad0282761c_2 p c ∧
    fact domain_61ad0282761c_2.subject = .yes ∧ (domain_61ad0282761c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61ad0282761c_2 p c fact other
example : check_61ad0282761c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_61ad0282761c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61ad0282761c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文
第二条　本条例适用于本省行政区域内的各级各类职业学校教育和各种形式的职业培训及相关活动。
本条例所称的职业学校包括技工学校。
地域和事项 · 「本条例适用于本省行政区域内的各级各类职业学校教育和各种形式的职业培训及相关活动。」
-/
def domain_dcad5e46f835_2 : Domain := ⟨"广东省", "", "的各级各类职业学校教育和各种形式的职业培训及相关活动", false⟩
def check_dcad5e46f835_2 := route domain_dcad5e46f835_2
theorem rule_dcad5e46f835_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dcad5e46f835_2 p c fact other = .included ↔ territory domain_dcad5e46f835_2 p c ∧
    fact domain_dcad5e46f835_2.subject = .yes ∧ (domain_dcad5e46f835_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dcad5e46f835_2 p c fact other
example : check_dcad5e46f835_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_dcad5e46f835_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dcad5e46f835_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文
第二条　本条例适用于本省行政区域内设立的股份合作企业。
地域和事项 · 「本条例适用于本省行政区域内设立的股份合作企业。」
-/
def domain_6cddcc966663_2 : Domain := ⟨"广东省", "", "设立的股份合作企业", false⟩
def check_6cddcc966663_2 := route domain_6cddcc966663_2
theorem rule_6cddcc966663_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6cddcc966663_2 p c fact other = .included ↔ territory domain_6cddcc966663_2 p c ∧
    fact domain_6cddcc966663_2.subject = .yes ∧ (domain_6cddcc966663_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6cddcc966663_2 p c fact other
example : check_6cddcc966663_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6cddcc966663_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6cddcc966663_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文
第二条　本条例适用于本省行政区域内从事能源生产、流通、消费及其管理的各项活动。
地域和事项 · 「本条例适用于本省行政区域内从事能源生产、流通、消费及其管理的各项活动。」
-/
def domain_50409fafc431_2 : Domain := ⟨"广东省", "", "从事能源生产、流通、消费及其管理的各项活动", false⟩
def check_50409fafc431_2 := route domain_50409fafc431_2
theorem rule_50409fafc431_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_50409fafc431_2 p c fact other = .included ↔ territory domain_50409fafc431_2 p c ∧
    fact domain_50409fafc431_2.subject = .yes ∧ (domain_50409fafc431_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_50409fafc431_2 p c fact other
example : check_50409fafc431_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_50409fafc431_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_50409fafc431_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文
第二条　本条例适用于本省行政区域内荔枝种质资源保护、种植、贮藏、运输、加工、销售、品牌保护以及为其提供相关服务的活动。
地域和事项 · 「本条例适用于本省行政区域内荔枝种质资源保护、种植、贮藏、运输、加工、销售、品牌保护以及为其提供相关服务的活动。」
-/
def domain_d7155a6f3d66_2 : Domain := ⟨"广东省", "", "荔枝种质资源保护、种植、贮藏、运输、加工、销售、品牌保护以及为其提供相关服务的活动", false⟩
def check_d7155a6f3d66_2 := route domain_d7155a6f3d66_2
theorem rule_d7155a6f3d66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d7155a6f3d66_2 p c fact other = .included ↔ territory domain_d7155a6f3d66_2 p c ∧
    fact domain_d7155a6f3d66_2.subject = .yes ∧ (domain_d7155a6f3d66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d7155a6f3d66_2 p c fact other
example : check_d7155a6f3d66_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_d7155a6f3d66_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d7155a6f3d66_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第二条　本省行政区域内行业协会的成立、活动以及对其监督管理，适用本条例。
地域和事项 · 「本省行政区域内行业协会的成立、活动以及对其监督管理，适用本条例。」
-/
def domain_1ed78d4841c5_2 : Domain := ⟨"广东省", "", "行业协会的成立、活动以及对其监督管理", false⟩
def check_1ed78d4841c5_2 := route domain_1ed78d4841c5_2
theorem rule_1ed78d4841c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1ed78d4841c5_2 p c fact other = .included ↔ territory domain_1ed78d4841c5_2 p c ∧
    fact domain_1ed78d4841c5_2.subject = .yes ∧ (domain_1ed78d4841c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1ed78d4841c5_2 p c fact other
example : check_1ed78d4841c5_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_1ed78d4841c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1ed78d4841c5_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第十三条　行业协会的章程应当包括下列事项：
（一）名称、住所；
（二）宗旨、业务范围和活动地域；
（三）会员资格及其权利义务、会费缴纳标准；
（四）组织管理制度，会员（会员代表）大会、理事会、常务理事会、会长、监事会的产生、职权、任期和罢免的办法；
（五）财务预算、决算、清算等资产管理和使用办法；
（六）章程的修改程序；
（七）设立分支机构、代表机构的办法；
（八）协会变更、注销或者注销后资产的处理办法；
（九）应当由章程规定的其他事项。
分项义务 · 「行业协会的章程应当包括下列事项：」
-/
def check_1ed78d4841c5_13 := review .obligation 9
theorem rule_1ed78d4841c5_13 (xs : List Item) :
    check_1ed78d4841c5_13 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_1ed78d4841c5_13 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_1ed78d4841c5_13 (List.replicate 9 .yes) = .clear := by decide
example : check_1ed78d4841c5_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_1ed78d4841c5_13 (List.replicate 8 .no) = .wrongCount := by decide

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文
第二十一条　会员必须履行下列义务：
（一）遵守协会章程；
（二）执行协会决议；
（三）按期交纳会费。
分项义务 · 「会员必须履行下列义务：」
-/
def check_1ed78d4841c5_21 := review .obligation 3
theorem rule_1ed78d4841c5_21 (xs : List Item) :
    check_1ed78d4841c5_21 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_1ed78d4841c5_21 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_1ed78d4841c5_21 (List.replicate 3 .yes) = .clear := by decide
example : check_1ed78d4841c5_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_1ed78d4841c5_21 (List.replicate 2 .no) = .wrongCount := by decide

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文
第二条　本省行政区域内的行政事业性收费及其监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的行政事业性收费及其监督管理活动，适用本条例。」
-/
def domain_89d8cbfbea7f_2 : Domain := ⟨"广东省", "", "的行政事业性收费及其监督管理活动", false⟩
def check_89d8cbfbea7f_2 := route domain_89d8cbfbea7f_2
theorem rule_89d8cbfbea7f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89d8cbfbea7f_2 p c fact other = .included ↔ territory domain_89d8cbfbea7f_2 p c ∧
    fact domain_89d8cbfbea7f_2.subject = .yes ∧ (domain_89d8cbfbea7f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89d8cbfbea7f_2 p c fact other
example : check_89d8cbfbea7f_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_89d8cbfbea7f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89d8cbfbea7f_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文
第四条　设立行政事业性收费项目和制定行政事业性收费标准，应当遵循下列原则：
（一）公平、公正、公开和效率原则；
（二）满足社会公共管理需要，合理补偿管理或者服务成本，并与社会承受能力相适应原则；
（三）促进生态环境保护、资源节约和有效利用，以及经济和社会事业可持续发展原则；
（四）符合国际惯例和国际对等原则。
分项义务 · 「设立行政事业性收费项目和制定行政事业性收费标准，应当遵循下列原则：」
-/
def check_89d8cbfbea7f_4 := review .obligation 4
theorem rule_89d8cbfbea7f_4 (xs : List Item) :
    check_89d8cbfbea7f_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89d8cbfbea7f_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89d8cbfbea7f_4 (List.replicate 4 .yes) = .clear := by decide
example : check_89d8cbfbea7f_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_89d8cbfbea7f_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文
第二条　本条例适用于本省行政区域内对行政执法主体执行法律法规的监督工作。
本条例所称行政执法，是指行政执法主体依法履行行政处罚、行政许可、行政强制、行政征收、行政征用、行政给付、行政确认、行政登记、行政裁决、行政检查等行政职责的行为。
本条例所称行政执法主体，是指本省各级人民政府、各级行政执法部门和法律、法规授予行政执法权的组织。
行政复议、行政监察、审计等监督活动，依照有关法律法规的规定执行。
地域和事项 · 「本条例适用于本省行政区域内对行政执法主体执行法律法规的监督工作。」
-/
def domain_c63a87e21e80_2 : Domain := ⟨"广东省", "", "对行政执法主体执行法律法规的监督工作", false⟩
def check_c63a87e21e80_2 := route domain_c63a87e21e80_2
theorem rule_c63a87e21e80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c63a87e21e80_2 p c fact other = .included ↔ territory domain_c63a87e21e80_2 p c ∧
    fact domain_c63a87e21e80_2.subject = .yes ∧ (domain_c63a87e21e80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c63a87e21e80_2 p c fact other
example : check_c63a87e21e80_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_c63a87e21e80_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c63a87e21e80_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文
第三十三条　对行政机关实施行政许可的监督检查应当包括下列内容：
（一）依法实施行政许可的情况，是否变相实施行政许可或擅自增减行政许可条件；
（二）公开行政许可的实施主体、依据、条件、期限、流程、裁量标准和申请材料、申请办法、申请书格式文本等事项的情况；
（三）依法定程序审查行政许可申请及作出决定，以及向社会公开行政许可实施和结果的情况；
（四）根据法律、行政法规实施行政许可收费，以及向社会公布的情况；
（五）建立健全对被许可人从事行政许可事项活动的监督检查制度，以及依法有效实施监督检查的情况。
分项义务 · 「对行政机关实施行政许可的监督检查应当包括下列内容：」
-/
def check_dcb392ab084b_33 := review .obligation 5
theorem rule_dcb392ab084b_33 (xs : List Item) :
    check_dcb392ab084b_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dcb392ab084b_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dcb392ab084b_33 (List.replicate 5 .yes) = .clear := by decide
example : check_dcb392ab084b_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_dcb392ab084b_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第二条　本条例适用于本省行政区域内见义勇为人员的奖励和保障工作。
本条例所称见义勇为，是指不负有法定职责、法定义务的人员，为保护国家利益、社会公共利益或者他人的人身、财产安全，制止正在发生的违法犯罪行为或者实施救人、抢险、救灾等行为。
地域和事项 · 「本条例适用于本省行政区域内见义勇为人员的奖励和保障工作。」
-/
def domain_7bee37c14c0c_2 : Domain := ⟨"广东省", "", "见义勇为人员的奖励和保障工作", false⟩
def check_7bee37c14c0c_2 := route domain_7bee37c14c0c_2
theorem rule_7bee37c14c0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7bee37c14c0c_2 p c fact other = .included ↔ territory domain_7bee37c14c0c_2 p c ∧
    fact domain_7bee37c14c0c_2.subject = .yes ∧ (domain_7bee37c14c0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7bee37c14c0c_2 p c fact other
example : check_7bee37c14c0c_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_7bee37c14c0c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7bee37c14c0c_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文
第十一条　不负有法定职责、法定义务的人员具有下列情形之一的，可以确认为见义勇为：
（一）制止正在危害国家安全、公共安全或者扰乱社会秩序的违法犯罪行为；
（二）制止正在侵害国家、集体财产或者他人人身、财产安全的违法犯罪行为；
（三）实施救人、抢险、救灾等行为；
（四）法律法规以及国家和省有关规定明确可以确认为见义勇为的其他行为。
见义勇为的确认办法，由省人民政府统一制定并向社会公布。
列举情形之一 · 「不负有法定职责、法定义务的人员具有下列情形之一的，可以确认为见义勇为：」
-/
def check_7bee37c14c0c_11 := review .alternative 4
theorem rule_7bee37c14c0c_11 (xs : List Item) :
    check_7bee37c14c0c_11 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7bee37c14c0c_11 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7bee37c14c0c_11 (List.replicate 4 .no) = .clear := by decide
example : check_7bee37c14c0c_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_7bee37c14c0c_11 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文
第三条　本条例适用于本省行政区域内计算机信息系统的安全保护。
地域和事项 · 「本条例适用于本省行政区域内计算机信息系统的安全保护。」
-/
def domain_ff0f08617738_3 : Domain := ⟨"广东省", "", "计算机信息系统的安全保护", false⟩
def check_ff0f08617738_3 := route domain_ff0f08617738_3
theorem rule_ff0f08617738_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ff0f08617738_3 p c fact other = .included ↔ territory domain_ff0f08617738_3 p c ∧
    fact domain_ff0f08617738_3.subject = .yes ∧ (domain_ff0f08617738_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ff0f08617738_3 p c fact other
example : check_ff0f08617738_3 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ff0f08617738_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ff0f08617738_3 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第四十七条　本省依法设立道路交通事故社会救助基金。
有下列情形之一的，由交通事故发生地的道路交通事故社会救助基金垫付交通事故受害人人身伤亡的部分或者全部抢救费用、丧葬费用：
（一） 抢救费用超过机动车第三者责任强制保险责任限额的；
（二）肇事机动车未参加机动车第三者责任强制保险的；
（三）机动车肇事后逃逸的。
道路交通事故社会救助基金管理机构垫付抢救费用、丧葬费用的，有权向交通事故责任人追偿。
交通事故死亡人员身份无法确认的，其死亡赔偿金按照事故发生地的上一年度城镇居民人均可支配收入计算二十年，交由道路交通事故社会救助基金管理机构代为保存。
列举情形之一 · 「有下列情形之一的，由交通事故发生地的道路交通事故社会救助基金垫付交通事故受害人人身伤亡的部分或者全部抢救费用、丧葬费用：」
-/
def check_9798e26ad56c_47 := review .alternative 3
theorem rule_9798e26ad56c_47 (xs : List Item) :
    check_9798e26ad56c_47 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9798e26ad56c_47 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9798e26ad56c_47 (List.replicate 3 .no) = .clear := by decide
example : check_9798e26ad56c_47 (List.replicate 3 .unknown) = .pending := by decide
example : check_9798e26ad56c_47 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十七条　驾驶机动车有下列行为之一的，责令改正，处警告或者一百元罚款：
（一）违反依次交替通行规定或者让行规定的；
（二）遇前方机动车停车排队等候或者缓慢行驶时，在人行横道、网状线区域内停车等候的；
（三）载运超限物品行经铁路道口时未按照指定的道口、时间通过的；
（四）在单位院内、居民居住区内未低速行驶、避让行人的；
（五）未放置检验合格标志、保险标志，或者未携带行驶证、驾驶证的；
（六）违反规定会车或者倒车的；
（七）违反路口通行规定的；
（八）违反牵引故障机动车规定的；
（九）使用手持电话或者有其他妨碍安全驾驶行为的；
（十）未按照规定喷涂、粘贴标识或者放大牌号的；
（十一）从匝道驶入或者驶离高速公路未按照规定使用转向灯的；
（十二）从匝道驶入高速公路妨碍正常行驶车辆的；
（十三）非紧急情况时在高速公路应急车道上行驶的。
列举情形之一 · 「驾驶机动车有下列行为之一的，责令改正，处警告或者一百元罚款：」
-/
def check_9798e26ad56c_57 := review .alternative 13
theorem rule_9798e26ad56c_57 (xs : List Item) :
    check_9798e26ad56c_57 xs = .matched ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 13 xs
example : check_9798e26ad56c_57 (.yes :: List.replicate 12 .unknown) = .matched := by decide
example : check_9798e26ad56c_57 (List.replicate 13 .no) = .clear := by decide
example : check_9798e26ad56c_57 (List.replicate 13 .unknown) = .pending := by decide
example : check_9798e26ad56c_57 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第五十八条　驾驶机动车有下列行为之一的，责令改正，处警告或者一百五十元罚款：
（一）在划分机动车道、非机动车道和人行道的道路上未按照规定车道行驶的；
（二）在划设专用车道的道路上，违反规定使用专用车道的；
（三）载货长度、宽度、高度超过规定的；
（四）载物行驶时遗洒、飘散载运物的；
（五）运载影响交通安全的超限不可解体物品，未按照规定的时间、路线、速度行驶的，或者未悬挂明显标志的；
（六）在禁止鸣喇叭的区域或者路段鸣喇叭的；
（七）超过规定时速百分之五十以下的；
（八）违反规定牵引挂车的；
（九）未避让持盲杖的盲人的；
（十）驾驶摩托车手离车把或者在车把上悬挂物品的；
（十一） 拖拉机驶入禁止通行的道路，或者牵引多辆挂车的；
（十二） 在高速公路匝道、加速车道或者减速车道上超车的；
（十三）两轮摩托车在高速公路载人的；
（十四）机动车在高速公路发生故障，驾驶人没有组织车上人员迅速转移到右侧路肩上或者应急车道内的。
列举情形之一 · 「驾驶机动车有下列行为之一的，责令改正，处警告或者一百五十元罚款：」
-/
def check_9798e26ad56c_58 := review .alternative 14
theorem rule_9798e26ad56c_58 (xs : List Item) :
    check_9798e26ad56c_58 xs = .matched ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 14 xs
example : check_9798e26ad56c_58 (.yes :: List.replicate 13 .unknown) = .matched := by decide
example : check_9798e26ad56c_58 (List.replicate 14 .no) = .clear := by decide
example : check_9798e26ad56c_58 (List.replicate 14 .unknown) = .pending := by decide
example : check_9798e26ad56c_58 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第六十条　行为人有下列情形之一的，处五百元罚款：
（一）公路客运车辆载客超过额定乘员的；
（二）货运机动车超过核定载质量的；
（三）总质量大于三千五百千克的货车和挂车未按照国家标准在其侧面及后下部安装防护装置的；
（四）未按照规定安装、使用卫星定位汽车行驶记录仪的；
（五）擅自更改、删除或者伪造卫星定位汽车行驶记录仪信息资料的；
（六）非机动车违反交通管制的规定强行通行，不听劝阻的。
行为人有前款规定第一项、第二项情形之一的，应当扣留机动车至违法状态消除；有前款规定第三项、第四项、第五项情形之一的，应当责令改正。
列举情形之一 · 「行为人有下列情形之一的，处五百元罚款：」
-/
def check_9798e26ad56c_60 := review .alternative 6
theorem rule_9798e26ad56c_60 (xs : List Item) :
    check_9798e26ad56c_60 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9798e26ad56c_60 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9798e26ad56c_60 (List.replicate 6 .no) = .clear := by decide
example : check_9798e26ad56c_60 (List.replicate 6 .unknown) = .pending := by decide
example : check_9798e26ad56c_60 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第六十一条　行为人有下列情形之一的，处一千元罚款：
（一）非法安装警报器或者标志灯具的；
（二）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间，驾驶非汽车类机动车的；
（三） 驾驶非机动车造成交通事故后逃逸，尚未构成犯罪的；
（四）机动车行驶超过规定时速百分之五十不足百分之一百的；
（五）驾驶拼装或者已达报废标准的非汽车类机动车上道路行驶的；
（六）在高速公路、城市快速路和大中城市中心城区道路上发生未造成人身伤亡的交通事故，当事人应当即行撤离事故现场而未撤离，导致发生严重阻塞或者次生事故的。
行为人有前款第一项情形的，由公安机关交通管理部门强制拆除警报器或者标志灯具，予以收缴；有前款第四项情形的，可以并处吊销机动车驾驶证；有前款第五项情形的，应当收缴车辆，强制报废，并吊销机动车驾驶证；有前款第六项情形，情节严重的，可以并处吊销机动车驾驶证。
列举情形之一 · 「行为人有下列情形之一的，处一千元罚款：」
-/
def check_9798e26ad56c_61 := review .alternative 6
theorem rule_9798e26ad56c_61 (xs : List Item) :
    check_9798e26ad56c_61 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9798e26ad56c_61 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9798e26ad56c_61 (List.replicate 6 .no) = .clear := by decide
example : check_9798e26ad56c_61 (List.replicate 6 .unknown) = .pending := by decide
example : check_9798e26ad56c_61 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第六十二条　行为人有下列情形之一的，处一千五百元罚款：
（一）未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间，驾驶汽车类机动车的；
（二）将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的；
（三）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚未构成犯罪的；
（四）故意损毁、移动、涂改交通设施，造成危害后果，尚未构成犯罪的；
（五）驾驶拼装或者已达报废标准的汽车类机动车上道路行驶的。
行为人有前款第二项情形的，可以并处吊销机动车驾驶证；有前款第五项情形的，应当收缴车辆，强制报废，并吊销机动车驾驶证。
列举情形之一 · 「行为人有下列情形之一的，处一千五百元罚款：」
-/
def check_9798e26ad56c_62 := review .alternative 5
theorem rule_9798e26ad56c_62 (xs : List Item) :
    check_9798e26ad56c_62 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_9798e26ad56c_62 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_9798e26ad56c_62 (List.replicate 5 .no) = .clear := by decide
example : check_9798e26ad56c_62 (List.replicate 5 .unknown) = .pending := by decide
example : check_9798e26ad56c_62 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文
第六十三条　行为人有下列情形之一的，处二千元罚款：
（一）公路客运车辆载客超过额定乘员百分之二十或者违反规定载货的；
（二）货运机动车超过核定载质量百分之三十或者违反规定载客的；
（三）驾驶机动车造成交通事故后逃逸，尚未构成犯罪的；
（四）机动车行驶超过规定时速百分之一百以上，或者运输剧毒化学品超过规定时速百分之五十以上的；
（五）机动车违反交通管制的规定强行通行，不听劝阻的；
（六）非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的；
（七）参与未经批准的道路赛车的；
（八）在道路上驾驶机动车追逐竞驶的；
（九）驾驶人在三年内的任一记分周期内的道路交通安全违法行为记分超过规定分值继续驾驶校车的。
行为人有前款第一项、第二项情形之一的，由公安机关交通管理部门扣留机动车至违法状态消除；有前款第四项情形的，可以并处吊销机动车驾驶证；有前款第七项情形的，可以并处吊销机动车驾驶证，五年内不得重新取得机动车驾驶证；有前款第八项情形的，可以并处吊销机动车驾驶证，五年内不得重新取得机动车驾驶证，构成犯罪的，依法追究刑事责任。
列举情形之一 · 「行为人有下列情形之一的，处二千元罚款：」
-/
def check_9798e26ad56c_63 := review .alternative 9
theorem rule_9798e26ad56c_63 (xs : List Item) :
    check_9798e26ad56c_63 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_9798e26ad56c_63 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_9798e26ad56c_63 (List.replicate 9 .no) = .clear := by decide
example : check_9798e26ad56c_63 (List.replicate 9 .unknown) = .pending := by decide
example : check_9798e26ad56c_63 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文
第二条　本条例适用于本省行政区域内道路运输经营以及道路运输相关业务经营活动。
本条例所称道路运输经营包括道路旅客运输经营（以下简称客运经营）、道路货物运输经营（以下简称货运经营）。
本条例所称道路运输相关业务包括道路运输站场经营、机动车维修经营、机动车驾驶员培训、汽车租赁和客（货）运相关服务。
地域和事项 · 「本条例适用于本省行政区域内道路运输经营以及道路运输相关业务经营活动。」
-/
def domain_853061e5b1f4_2 : Domain := ⟨"广东省", "", "道路运输经营以及道路运输相关业务经营活动", false⟩
def check_853061e5b1f4_2 := route domain_853061e5b1f4_2
theorem rule_853061e5b1f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_853061e5b1f4_2 p c fact other = .included ↔ territory domain_853061e5b1f4_2 p c ∧
    fact domain_853061e5b1f4_2.subject = .yes ∧ (domain_853061e5b1f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_853061e5b1f4_2 p c fact other
example : check_853061e5b1f4_2 "广东省" "" (fun _ => .yes) .no = .included := by decide
example : check_853061e5b1f4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_853061e5b1f4_2 "广东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
