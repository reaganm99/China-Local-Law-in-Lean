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

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第二条　本省行政区域内的旅游活动以及旅游资源保护、规划建设、经营服务、监督管理，适用本条例。
地域和事项 · 「本省行政区域内的旅游活动以及旅游资源保护、规划建设、经营服务、监督管理，适用本条例。」
-/
def domain_a2d6edecef1c_2 : Domain := ⟨"河北省", "", "的旅游活动以及旅游资源保护、规划建设、经营服务、监督管理", false⟩
def check_a2d6edecef1c_2 := route domain_a2d6edecef1c_2
theorem rule_a2d6edecef1c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2d6edecef1c_2 p c fact other = .included ↔ territory domain_a2d6edecef1c_2 p c ∧
    fact domain_a2d6edecef1c_2.subject = .yes ∧ (domain_a2d6edecef1c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2d6edecef1c_2 p c fact other
example : check_a2d6edecef1c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a2d6edecef1c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2d6edecef1c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文
第二十五条　旅游者在旅游活动中应当履行下列义务：
（一）遵守公共秩序、社会公德和旅游文明行为规范，爱护旅游资源，保护生态环境；
（二）尊重当地风俗习惯和宗教信仰；
（三）对旅游经营者如实告知与旅游活动相关的个人健康信息，遵守旅游活动中的安全警示规定；
（四）遇到不可抗力和突发事件时，对有关部门、机构或者旅游经营者采取的安全防范和应急处置措施予以配合；
（五）配合有关组织和人员协商解决旅游活动中发生的纠纷，不得干扰他人的旅游活动，不得损害他人的合法权益；
（六）法律、法规规定的其他义务。
分项义务 · 「旅游者在旅游活动中应当履行下列义务：」
-/
def check_a2d6edecef1c_25 := review .obligation 6
theorem rule_a2d6edecef1c_25 (xs : List Item) :
    check_a2d6edecef1c_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a2d6edecef1c_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a2d6edecef1c_25 (List.replicate 6 .yes) = .clear := by decide
example : check_a2d6edecef1c_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_a2d6edecef1c_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文
第二条　本条例适用于本省行政区域内机动车和非道路移动机械排放大气污染物的防治。
地域和事项 · 「本条例适用于本省行政区域内机动车和非道路移动机械排放大气污染物的防治。」
-/
def domain_a72f1bb9e6b2_2 : Domain := ⟨"河北省", "", "机动车和非道路移动机械排放大气污染物的防治", false⟩
def check_a72f1bb9e6b2_2 := route domain_a72f1bb9e6b2_2
theorem rule_a72f1bb9e6b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a72f1bb9e6b2_2 p c fact other = .included ↔ territory domain_a72f1bb9e6b2_2 p c ∧
    fact domain_a72f1bb9e6b2_2.subject = .yes ∧ (domain_a72f1bb9e6b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a72f1bb9e6b2_2 p c fact other
example : check_a72f1bb9e6b2_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a72f1bb9e6b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a72f1bb9e6b2_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文
第二十九条　机动车维修单位应当遵守下列规定：
（一）严格按照机动车排放污染防治的要求和有关技术规范、标准进行维修，使维修后的机动车达到规定的排放标准，并提供相应的维修服务质量保证；
（二）与交通运输主管部门联网，实时传输维修车辆的机动车号牌、车辆识别代号、排放达标维修项目等信息，记录并备份维修情况；
（三）建立完整的维修档案，实行档案电子化管理。
机动车所有人不得以临时更换机动车污染控制装置等弄虚作假的方式通过机动车排放检验。机动车维修单位不得提供该类维修服务。禁止破坏机动车排放控制系统。机动车维修单位不得使用假冒伪劣配件维修机动车，不得承修已报废的机动车，不得擅自改装机动车。
分项义务 · 「机动车维修单位应当遵守下列规定：」
-/
def check_a72f1bb9e6b2_29 := review .obligation 3
theorem rule_a72f1bb9e6b2_29 (xs : List Item) :
    check_a72f1bb9e6b2_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a72f1bb9e6b2_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a72f1bb9e6b2_29 (List.replicate 3 .yes) = .clear := by decide
example : check_a72f1bb9e6b2_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_a72f1bb9e6b2_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文
第二条　本条例适用于本省行政区域内村集体经济组织或者村民委员会的财务管理。
地域和事项 · 「本条例适用于本省行政区域内村集体经济组织或者村民委员会的财务管理。」
-/
def domain_59bcded3f42a_2 : Domain := ⟨"河北省", "", "村集体经济组织或者村民委员会的财务管理", false⟩
def check_59bcded3f42a_2 := route domain_59bcded3f42a_2
theorem rule_59bcded3f42a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_59bcded3f42a_2 p c fact other = .included ↔ territory domain_59bcded3f42a_2 p c ∧
    fact domain_59bcded3f42a_2.subject = .yes ∧ (domain_59bcded3f42a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_59bcded3f42a_2 p c fact other
example : check_59bcded3f42a_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_59bcded3f42a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_59bcded3f42a_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文
第二条　本省行政区域内从事档案收集、整理、保护、利用、信息化建设等及其监督管理活动，适用本条例。
本条例所称档案，是指过去和现在的机关、团体、企业事业单位和其他组织以及个人从事经济、政治、文化、社会、生态文明、军事、外事、科技等方面活动直接形成的对国家和社会具有保存价值的各种文字、图表、声像、实物等不同形式的历史记录。
地域和事项 · 「本省行政区域内从事档案收集、整理、保护、利用、信息化建设等及其监督管理活动，适用本条例。」
-/
def domain_eba6ccc7c2d7_2 : Domain := ⟨"河北省", "", "从事档案收集、整理、保护、利用、信息化建设等及其监督管理活动", false⟩
def check_eba6ccc7c2d7_2 := route domain_eba6ccc7c2d7_2
theorem rule_eba6ccc7c2d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eba6ccc7c2d7_2 p c fact other = .included ↔ territory domain_eba6ccc7c2d7_2 p c ∧
    fact domain_eba6ccc7c2d7_2.subject = .yes ∧ (domain_eba6ccc7c2d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eba6ccc7c2d7_2 p c fact other
example : check_eba6ccc7c2d7_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_eba6ccc7c2d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eba6ccc7c2d7_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文
第十条　县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策；
（二）编制档案事业发展规划，制定档案工作制度，并组织实施；
（三）监督、指导档案工作，对有关法律、法规、规章和国家方针政策的实施情况进行监督检查，依法查处档案违法行为；
（四）组织、指导档案理论与科学技术研究、档案信息化建设、档案宣传教育、档案工作人员培训；
（五）统筹协调和监督、指导重大活动和突发事件档案工作；
（六）统筹协调和监督、指导档案开放工作；
（七）法律、法规规定的其他职责。
分项义务 · 「县级以上档案主管部门主管本行政区域内的档案工作，依法履行下列职责：」
-/
def check_eba6ccc7c2d7_10 := review .obligation 7
theorem rule_eba6ccc7c2d7_10 (xs : List Item) :
    check_eba6ccc7c2d7_10 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eba6ccc7c2d7_10 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eba6ccc7c2d7_10 (List.replicate 7 .yes) = .clear := by decide
example : check_eba6ccc7c2d7_10 (List.replicate 7 .unknown) = .pending := by decide
example : check_eba6ccc7c2d7_10 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文
第十一条　各级各类档案馆的设置和管理应当符合国家和本省有关规定。
本条例所称档案馆包括国家档案馆、部门档案馆、企业事业单位档案馆。国家档案馆分为综合档案馆和专门档案馆。
国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：
（一）接收本馆分管范围内的档案，通过接受捐献、购买、代存等方式收集档案；
（二）按照规定整理、保管档案，并依法向社会开放档案；
（三）采取各种形式研究、开发档案资源，提供档案利用服务；
（四）开展档案信息化建设；
（五）开展档案宣传教育；
（六）法律、法规规定的其他职责。
部门档案馆和企业事业单位档案馆，参照前款规定依法履行相应职责。
分项义务 · 「国家档案馆应当配备与其职责和规模相适应的专业人员，依法履行下列职责：」
-/
def check_eba6ccc7c2d7_11 := review .obligation 6
theorem rule_eba6ccc7c2d7_11 (xs : List Item) :
    check_eba6ccc7c2d7_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_eba6ccc7c2d7_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_eba6ccc7c2d7_11 (List.replicate 6 .yes) = .clear := by decide
example : check_eba6ccc7c2d7_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_eba6ccc7c2d7_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文
第十二条　乡镇人民政府（街道办事处）依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全档案工作制度；
（二）指定人员管理本机关档案，并按照规定向有关档案馆移交档案；
（三）监督、指导所属单位和辖区内基层群众性自治组织等的档案工作；
（四）法律、法规规定的其他职责。
分项义务 · 「乡镇人民政府（街道办事处）依法履行下列职责：」
-/
def check_eba6ccc7c2d7_12 := review .obligation 4
theorem rule_eba6ccc7c2d7_12 (xs : List Item) :
    check_eba6ccc7c2d7_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eba6ccc7c2d7_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eba6ccc7c2d7_12 (List.replicate 4 .yes) = .clear := by decide
example : check_eba6ccc7c2d7_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_eba6ccc7c2d7_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文
第十四条　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：
（一）贯彻执行有关法律、法规、规章和国家有关方针政策，建立健全本单位档案工作制度；
（二）统一管理本单位的档案，明确归档范围和保管期限，制定档案分类方案，指导相关材料的形成、积累、整理和归档，并按照规定向有关档案馆移交档案；
（三）按照有关规定配置适宜档案安全保存的库房和必要的设施、设备；
（四）编制档案检索工具，便于档案开发利用；
（五）开展档案信息化建设；
（六）监督、指导所属单位的档案工作；
（七）法律、法规规定的其他职责。
分项义务 · 「机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，依法履行下列职责：」
-/
def check_eba6ccc7c2d7_14 := review .obligation 7
theorem rule_eba6ccc7c2d7_14 (xs : List Item) :
    check_eba6ccc7c2d7_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_eba6ccc7c2d7_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_eba6ccc7c2d7_14 (List.replicate 7 .yes) = .clear := by decide
example : check_eba6ccc7c2d7_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_eba6ccc7c2d7_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文
第二条　本省行政区域内促进民营经济发展工作，适用本条例。
本条例所称民营经济组织，是指在中华人民共和国境内依法设立的由中国公民控股或者实际控制的营利法人、非法人组织和个体工商户，以及前述组织控股或者实际控制的营利法人、非法人组织。
地域和事项 · 「本省行政区域内促进民营经济发展工作，适用本条例。」
-/
def domain_f6a8a87281b7_2 : Domain := ⟨"河北省", "", "促进民营经济发展工作", false⟩
def check_f6a8a87281b7_2 := route domain_f6a8a87281b7_2
theorem rule_f6a8a87281b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f6a8a87281b7_2 p c fact other = .included ↔ territory domain_f6a8a87281b7_2 p c ∧
    fact domain_f6a8a87281b7_2.subject = .yes ∧ (domain_f6a8a87281b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f6a8a87281b7_2 p c fact other
example : check_f6a8a87281b7_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f6a8a87281b7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f6a8a87281b7_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文
第二条　本省行政区域内从事气候资源保护和开发利用活动，适用本条例。
本条例所称气候资源，是指气象要素中可被开发利用的太阳能、风能、热量、降水、云水和大气成分等资源。
地域和事项 · 「本省行政区域内从事气候资源保护和开发利用活动，适用本条例。」
-/
def domain_bae668b900a5_2 : Domain := ⟨"河北省", "", "从事气候资源保护和开发利用活动", false⟩
def check_bae668b900a5_2 := route domain_bae668b900a5_2
theorem rule_bae668b900a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bae668b900a5_2 p c fact other = .included ↔ territory domain_bae668b900a5_2 p c ∧
    fact domain_bae668b900a5_2.subject = .yes ∧ (domain_bae668b900a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bae668b900a5_2 p c fact other
example : check_bae668b900a5_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_bae668b900a5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bae668b900a5_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文
第二条　本省行政区域内的气象灾害防御活动，适用本条例。
本条例所称气象灾害，是指干旱、暴雨（雪）、连阴雨、雷电、冰雹、高温、低温、寒潮、霜冻、冰冻、冻雨、大风（沙尘暴）、台风、龙卷风、大雾和霾等所造成的灾害。
因气象因素引发的衍生、次生水旱灾害、地质灾害、海洋灾害、森林草原火灾等灾害的防御工作，法律、行政法规有规定的，从其规定。
地域和事项 · 「本省行政区域内的气象灾害防御活动，适用本条例。」
-/
def domain_4f4e48859405_2 : Domain := ⟨"河北省", "", "的气象灾害防御活动", false⟩
def check_4f4e48859405_2 := route domain_4f4e48859405_2
theorem rule_4f4e48859405_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f4e48859405_2 p c fact other = .included ↔ territory domain_4f4e48859405_2 p c ∧
    fact domain_4f4e48859405_2.subject = .yes ∧ (domain_4f4e48859405_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f4e48859405_2 p c fact other
example : check_4f4e48859405_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_4f4e48859405_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f4e48859405_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文
第十四条　边界水利工程管理，应当遵守下列规定：
（一）跨越行政区域的河道、渠道，未经有关各方共同的上一级水行政主管部门批准，任何单位和个人不得在边界河道、渠道上扩大排水、加大引水，设障阻水或者缩小河道、渠道断面及过水能力；
（二）未经有关各方共同的上一级水行政主管部门批准，任何单位和个人不得在河道、渠道内修建挑水、挡水、蓄水工程及有损相邻地区利益的工程；
（三）边界水利工程的有关各方因使用水利工程发生争议时，争议各方应当协商解决，协商不成的，由有关各方共同的人民政府裁决。
分项义务 · 「边界水利工程管理，应当遵守下列规定：」
-/
def check_7c2b09fcee1e_14 := review .obligation 3
theorem rule_7c2b09fcee1e_14 (xs : List Item) :
    check_7c2b09fcee1e_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7c2b09fcee1e_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7c2b09fcee1e_14 (List.replicate 3 .yes) = .clear := by decide
example : check_7c2b09fcee1e_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_7c2b09fcee1e_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文
第十五条　饮用水水源一级保护区内禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「饮用水水源一级保护区内禁止下列行为：」
-/
def check_2fc163dd2369_15 := review .prohibition 2
theorem rule_2fc163dd2369_15 (xs : List Item) :
    check_2fc163dd2369_15 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_2fc163dd2369_15 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_2fc163dd2369_15 (List.replicate 2 .no) = .clear := by decide
example : check_2fc163dd2369_15 (List.replicate 2 .unknown) = .pending := by decide
example : check_2fc163dd2369_15 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第二条　本省行政区域内的法律援助工作及其保障监督，适用本条例。
本条例所称法律援助，是指依法为经济困难公民和符合法定条件的其他当事人无偿提供法律咨询、代理、刑事辩护等法律服务的制度，是公共法律服务体系的组成部分。
地域和事项 · 「本省行政区域内的法律援助工作及其保障监督，适用本条例。」
-/
def domain_78fa0e06bc4f_2 : Domain := ⟨"河北省", "", "的法律援助工作及其保障监督", false⟩
def check_78fa0e06bc4f_2 := route domain_78fa0e06bc4f_2
theorem rule_78fa0e06bc4f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78fa0e06bc4f_2 p c fact other = .included ↔ territory domain_78fa0e06bc4f_2 p c ∧
    fact domain_78fa0e06bc4f_2.subject = .yes ∧ (domain_78fa0e06bc4f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78fa0e06bc4f_2 p c fact other
example : check_78fa0e06bc4f_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_78fa0e06bc4f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78fa0e06bc4f_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第三十二条　有下列情形之一的，法律援助机构可以决定先行提供法律援助，受援人应当在法律援助机构要求的时限内，补办有关手续，补充有关材料：
（一）距法定时效或者期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议；
（二）需要立即申请财产保全、证据保全或者先予执行；
（三）法律、法规、规章规定的其他情形。
法律援助机构对先行提供法律援助的事项应当及时审查。经审查不符合法律援助条件的，应当终止法律援助。
列举情形之一 · 「有下列情形之一的，法律援助机构可以决定先行提供法律援助，受援人应当在法律援助机构要求的时限内，补办有关手续，补充有关材料：」
-/
def check_78fa0e06bc4f_32 := review .alternative 3
theorem rule_78fa0e06bc4f_32 (xs : List Item) :
    check_78fa0e06bc4f_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_78fa0e06bc4f_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_78fa0e06bc4f_32 (List.replicate 3 .no) = .clear := by decide
example : check_78fa0e06bc4f_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_78fa0e06bc4f_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文
第三十三条　有下列情形之一的，法律援助机构应当作出终止法律援助的决定：
（一）受援人以欺骗或者其他不正当手段获得法律援助；
（二）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据；
（三）受援人利用法律援助从事违法活动；
（四）受援人的经济状况发生变化，不再符合法律援助条件；
（五）案件终止审理或者已经被撤销；
（六）受援人自行委托律师或者其他代理人；
（七）受援人有正当理由要求终止法律援助；
（八）受援人失去联系或者死亡，无法继续为其提供法律援助；
（九）法律、法规规定的其他情形。
法律援助人员发现有前款规定情形的，应当及时向法律援助机构报告。
列举情形之一 · 「有下列情形之一的，法律援助机构应当作出终止法律援助的决定：」
-/
def check_78fa0e06bc4f_33 := review .alternative 9
theorem rule_78fa0e06bc4f_33 (xs : List Item) :
    check_78fa0e06bc4f_33 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_78fa0e06bc4f_33 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_78fa0e06bc4f_33 (List.replicate 9 .no) = .clear := by decide
example : check_78fa0e06bc4f_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_78fa0e06bc4f_33 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文
第二条　本条例适用于本省行政区域内法治宣传教育活动。
地域和事项 · 「本条例适用于本省行政区域内法治宣传教育活动。」
-/
def domain_413d8c4abd9b_2 : Domain := ⟨"河北省", "", "法治宣传教育活动", false⟩
def check_413d8c4abd9b_2 := route domain_413d8c4abd9b_2
theorem rule_413d8c4abd9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_413d8c4abd9b_2 p c fact other = .included ↔ territory domain_413d8c4abd9b_2 p c ∧
    fact domain_413d8c4abd9b_2.subject = .yes ∧ (domain_413d8c4abd9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_413d8c4abd9b_2 p c fact other
example : check_413d8c4abd9b_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_413d8c4abd9b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_413d8c4abd9b_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第十七条　经营者提供商品或者服务不得有下列行为：
（一）销售或者提供不符合保障人身、财产安全要求的商品或者服务；
（二）销售失效、变质的商品；
（三）销售伪造产地、伪造或者冒用他人的厂名厂址、篡改生产日期的商品；
（四）销售伪造或者冒用认证标志等质量标志的商品；
（五）销售或者提供侵犯他人注册商标专用权的商品或者服务；
（六）销售伪造或者冒用知名商品特有的名称、包装、装潢的商品。
经营者有前款行为之一，且不能证明自己并非欺骗、误导消费者的，属于欺诈行为。
分项禁止 · 「经营者提供商品或者服务不得有下列行为：」
-/
def check_e832468b6ebf_17 := review .prohibition 6
theorem rule_e832468b6ebf_17 (xs : List Item) :
    check_e832468b6ebf_17 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_e832468b6ebf_17 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_e832468b6ebf_17 (List.replicate 6 .no) = .clear := by decide
example : check_e832468b6ebf_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_e832468b6ebf_17 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文
第二十一条　经营者按照法律、法规、规章有关商品退货、更换、修理（以下简称三包）责任规定，承担修理责任的，应当履行下列义务：
（一）零配件应当与原产品所用零配件一致；
（二）如实完整地在三包凭证上填写维修记录及修理者名称、地址和联系方式。
分项义务 · 「经营者按照法律、法规、规章有关商品退货、更换、修理（以下简称三包）责任规定，承担修理责任的，应当履行下列义务：」
-/
def check_e832468b6ebf_21 := review .obligation 2
theorem rule_e832468b6ebf_21 (xs : List Item) :
    check_e832468b6ebf_21 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e832468b6ebf_21 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e832468b6ebf_21 (List.replicate 2 .yes) = .clear := by decide
example : check_e832468b6ebf_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_e832468b6ebf_21 (List.replicate 1 .no) = .wrongCount := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第二条　本条例适用于本省行政区域内的消防安全活动和相关应急救援工作。
地域和事项 · 「本条例适用于本省行政区域内的消防安全活动和相关应急救援工作。」
-/
def domain_7f6d626aee9b_2 : Domain := ⟨"河北省", "", "的消防安全活动和相关应急救援工作", false⟩
def check_7f6d626aee9b_2 := route domain_7f6d626aee9b_2
theorem rule_7f6d626aee9b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7f6d626aee9b_2 p c fact other = .included ↔ territory domain_7f6d626aee9b_2 p c ∧
    fact domain_7f6d626aee9b_2.subject = .yes ∧ (domain_7f6d626aee9b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7f6d626aee9b_2 p c fact other
example : check_7f6d626aee9b_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_7f6d626aee9b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7f6d626aee9b_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文
第七十条　住房和城乡建设主管部门、消防救援机构的工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：
（一）对不符合国家工程建设消防技术标准强制性要求的消防设计、建设工程、场所准予审查、验收、备案抽查或者消防安全检查合格；
（二）不按法定程序履行消防设计审查、消防验收、备案抽查和消防安全检查职责；
（三）不依法实施临时查封；
（四）利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
各级人民政府及有关部门的工作人员在消防工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。
列举情形之一 · 「住房和城乡建设主管部门、消防救援机构的工作人员有下列行为之一，尚不构成犯罪的，依法给予处分：」
-/
def check_7f6d626aee9b_70 := review .alternative 5
theorem rule_7f6d626aee9b_70 (xs : List Item) :
    check_7f6d626aee9b_70 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_7f6d626aee9b_70 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_7f6d626aee9b_70 (List.replicate 5 .no) = .clear := by decide
example : check_7f6d626aee9b_70 (List.replicate 5 .unknown) = .pending := by decide
example : check_7f6d626aee9b_70 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二条　本省行政区域内的涉案财物价格认定及其监督管理，适用本条例。
本条例所称涉案财物价格认定（以下简称价格认定），是指县级以上人民政府价格主管部门根据纪检监察机关、司法机关、行政机关（以下统称提出机关）申请，对各类纪检监察、刑事、行政等案件所涉及的价格不明或者价格有争议的有形物品、无形资产和各类有偿服务等进行价格认定的行为。
地域和事项 · 「本省行政区域内的涉案财物价格认定及其监督管理，适用本条例。」
-/
def domain_a2ba1dbb9968_2 : Domain := ⟨"河北省", "", "的涉案财物价格认定及其监督管理", false⟩
def check_a2ba1dbb9968_2 := route domain_a2ba1dbb9968_2
theorem rule_a2ba1dbb9968_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2ba1dbb9968_2 p c fact other = .included ↔ territory domain_a2ba1dbb9968_2 p c ∧
    fact domain_a2ba1dbb9968_2.subject = .yes ∧ (domain_a2ba1dbb9968_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2ba1dbb9968_2 p c fact other
example : check_a2ba1dbb9968_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a2ba1dbb9968_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2ba1dbb9968_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第十一条　提出机关提出价格认定申请时，应当依照国家和本省有关规定出具价格认定协助书，并如实提供有关情况和材料。提出机关应当对价格认定协助书和相关材料的真实性、合法性负责。
价格认定协助书应当包括下列内容：
（一）价格认定的目的；
（二）价格认定标的的名称、数量以及质量等基本情况；
（三）价格内涵；
（四）价格认定基准日；
（五）提供材料的名称、份数；
（六）提出协助的日期；
（七）提出机关的名称、联系地址、联系人、联系方式；
（八）需要说明的其他情况。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_a2ba1dbb9968_11 := review .obligation 8
theorem rule_a2ba1dbb9968_11 (xs : List Item) :
    check_a2ba1dbb9968_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a2ba1dbb9968_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a2ba1dbb9968_11 (List.replicate 8 .yes) = .clear := by decide
example : check_a2ba1dbb9968_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第十三条　经审查有下列情形之一的，价格主管部门应当一次性书面告知提出机关补充相关材料：
（一）价格认定协助书内容不符合要求的；
（二）相关材料不齐全的；
（三）应当提供有效的财务审核报告，技术、质量、真伪等检测、鉴定报告或者意见而未提供的；
（四）提出价格认定申请时，价格认定标的已经灭失或者实物形态与价格认定基准日发生较大变化，提出机关未确定其在价格认定基准日的基本情况和实物形态的。
提出机关补足相关材料后，符合受理条件的，价格主管部门应当及时受理。补充材料的时间不计入受理期限。
列举情形之一 · 「经审查有下列情形之一的，价格主管部门应当一次性书面告知提出机关补充相关材料：」
-/
def check_a2ba1dbb9968_13 := review .alternative 4
theorem rule_a2ba1dbb9968_13 (xs : List Item) :
    check_a2ba1dbb9968_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a2ba1dbb9968_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a2ba1dbb9968_13 (List.replicate 4 .no) = .clear := by decide
example : check_a2ba1dbb9968_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第十六条　价格认定人员有下列情形之一的，应当回避：
（一）是本案件当事人、代理人或者当事人、代理人的近亲属的；
（二）本人或者近亲属与本案件有利害关系的；
（三）与本案件当事人有其他关系，可能影响价格认定客观公正的。
提出机关认为价格认定人员与本案件有利害关系或者有其他关系可能影响价格认定客观公正的，有权申请价格认定人员回避。
价格认定人员的回避由其所属价格主管部门决定。
列举情形之一 · 「价格认定人员有下列情形之一的，应当回避：」
-/
def check_a2ba1dbb9968_16 := review .alternative 3
theorem rule_a2ba1dbb9968_16 (xs : List Item) :
    check_a2ba1dbb9968_16 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a2ba1dbb9968_16 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a2ba1dbb9968_16 (List.replicate 3 .no) = .clear := by decide
example : check_a2ba1dbb9968_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二十三条　价格认定结论书应当包括下列内容：
（一）提出机关名称；
（二）价格认定的目的、内容、范围和基准日；
（三）价格认定的依据、方法和过程，并说明理由；
（四）价格认定结论；
（五）价格认定限定条件；
（六）价格认定结论复核申请期限；
（七）需要说明的其他情况。
价格主管部门作出的价格认定结论，经提出机关确认后，作为办理纪检监察、刑事、行政等案件的依据。
价格认定结论书以及县级以上人民政府价格主管部门在办理价格认定事项过程中直接形成以及获得的有保存价值的各种文字、图表、声像、电子数据等资料应当按照价格认定档案管理有关规定归档、管理和使用。
分项义务 · 「价格认定结论书应当包括下列内容：」
-/
def check_a2ba1dbb9968_23 := review .obligation 7
theorem rule_a2ba1dbb9968_23 (xs : List Item) :
    check_a2ba1dbb9968_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a2ba1dbb9968_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a2ba1dbb9968_23 (List.replicate 7 .yes) = .clear := by decide
example : check_a2ba1dbb9968_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二十五条　有下列情形之一的，价格主管部门应当中止价格认定：
（一）提出机关书面提出中止价格认定申请的；
（二）提出机关不能按照规定或者约定时间提供相关材料的；
（三）其他原因导致价格认定暂时无法正常进行的。
中止价格认定的，价格主管部门应当向提出机关出具价格认定中止通知书，并说明原因。中止价格认定的原因消除后，应当及时恢复价格认定程序。
列举情形之一 · 「有下列情形之一的，价格主管部门应当中止价格认定：」
-/
def check_a2ba1dbb9968_25 := review .alternative 3
theorem rule_a2ba1dbb9968_25 (xs : List Item) :
    check_a2ba1dbb9968_25 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_a2ba1dbb9968_25 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_a2ba1dbb9968_25 (List.replicate 3 .no) = .clear := by decide
example : check_a2ba1dbb9968_25 (List.replicate 3 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_25 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文
第二十六条　有下列情形之一的，价格主管部门应当终止价格认定：
（一）提出机关书面提出终止价格认定申请的；
（二）提出机关提供的材料不完整、不充分，且不能补正的；
（三）因不可抗力致使价格认定无法继续进行的；
（四）其他原因导致价格认定需要终止的。
终止价格认定的，价格主管部门应当向提出机关出具价格认定终止通知书，并退还相关材料。
列举情形之一 · 「有下列情形之一的，价格主管部门应当终止价格认定：」
-/
def check_a2ba1dbb9968_26 := review .alternative 4
theorem rule_a2ba1dbb9968_26 (xs : List Item) :
    check_a2ba1dbb9968_26 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a2ba1dbb9968_26 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a2ba1dbb9968_26 (List.replicate 4 .no) = .clear := by decide
example : check_a2ba1dbb9968_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_a2ba1dbb9968_26 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第十三条　申领养殖证应当符合下列条件：
（一）申领养殖的范围符合水域、滩涂综合利用规划；
（二）养殖品种、规模和方式符合养殖水域、滩涂规划；
（三）有相应的生产经营能力；
（四）利用水利工程水域从事养殖生产的，应当遵守水利工程管理和水源地保护的规定，并采取必要的防护措施；
（五）法律、法规规定的其他条件。
县级以上人民政府渔业行政主管部门应当对申请人提供的材料进行审核。符合条件的，报本级人民政府核发养殖证；不符合条件的，应当书面说明理由。
分项义务 · 「申领养殖证应当符合下列条件：」
-/
def check_02a90266dee8_13 := review .obligation 5
theorem rule_02a90266dee8_13 (xs : List Item) :
    check_02a90266dee8_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_02a90266dee8_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_02a90266dee8_13 (List.replicate 5 .yes) = .clear := by decide
example : check_02a90266dee8_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_02a90266dee8_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文
第三十条　从事捕捞生产的单位和个人应当遵守下列规定：
（一）服从国家有关禁渔期、禁渔区等保护渔业资源的规定；
（二）不得在航道、锚地设置碍航渔具；
（三）不得在作业时阻碍其他船舶航行；
（四）不得在渔业水域倾倒、遗弃副渔获物、渔具；
（五）大中型捕捞渔船应当填写渔捞日志，按规定使用船位监控装置；
（六）未经批准，不得进入他国管辖海域作业。
分项义务 · 「从事捕捞生产的单位和个人应当遵守下列规定：」
-/
def check_02a90266dee8_30 := review .obligation 6
theorem rule_02a90266dee8_30 (xs : List Item) :
    check_02a90266dee8_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_02a90266dee8_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_02a90266dee8_30 (List.replicate 6 .yes) = .clear := by decide
example : check_02a90266dee8_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_02a90266dee8_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第十四条　改造捕捞渔业船舶应当遵守下列规定：
（一）不得超过批准的主机功率指标；
（二）经批准增加主机功率指标的，应当通过淘汰旧捕捞渔业船舶解决，增加的船数和功率数不得超过淘汰渔业船舶的船数和功率数；
（三）不得擅自改变原船舶的作业性质和作业类型。
现有海洋捕捞渔业船舶经审批转为远洋捕捞作业的，其船网工具指标予以保留，因渔业船舶发生重大改造，导致渔业船舶主尺度、主机功率和作业类型发生变更的除外。
分项义务 · 「改造捕捞渔业船舶应当遵守下列规定：」
-/
def check_aadfa7586b43_14 := review .obligation 3
theorem rule_aadfa7586b43_14 (xs : List Item) :
    check_aadfa7586b43_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_aadfa7586b43_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_aadfa7586b43_14 (List.replicate 3 .yes) = .clear := by decide
example : check_aadfa7586b43_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_aadfa7586b43_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文
第二十五条　渔业船舶航行和作业应当遵守下列规定：
（一）标写船名、船籍港；
（二）随船携带渔业船舶证书、证件；
（三）配备持有有效渔业船员证书的船员；
（四）配备和使用消防、救生、号灯号型、通信、导航等安全设施设备；
（五）按照核定的乘员和载货限额合理配载；
（六）按照核准的航区、抗风等级航行和作业；
（七）依法投保安全生产责任保险；
（八）符合法律、法规，以及国家规定的其他安全生产条件。
分项义务 · 「渔业船舶航行和作业应当遵守下列规定：」
-/
def check_aadfa7586b43_25 := review .obligation 8
theorem rule_aadfa7586b43_25 (xs : List Item) :
    check_aadfa7586b43_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aadfa7586b43_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aadfa7586b43_25 (List.replicate 8 .yes) = .clear := by decide
example : check_aadfa7586b43_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_aadfa7586b43_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第二条　在本省行政区域内从事港口规划、建设、维护、经营、服务、管理及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事港口规划、建设、维护、经营、服务、管理及其相关活动，适用本条例。」
-/
def domain_eec7fa385f1c_2 : Domain := ⟨"河北省", "", "从事港口规划、建设、维护、经营、服务、管理及其相关活动", false⟩
def check_eec7fa385f1c_2 := route domain_eec7fa385f1c_2
theorem rule_eec7fa385f1c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eec7fa385f1c_2 p c fact other = .included ↔ territory domain_eec7fa385f1c_2 p c ∧
    fact domain_eec7fa385f1c_2.subject = .yes ∧ (domain_eec7fa385f1c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eec7fa385f1c_2 p c fact other
example : check_eec7fa385f1c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_eec7fa385f1c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eec7fa385f1c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第三十七条　取得港口经营许可，应当具备下列条件：
（一）有固定的经营场所；
（二）有与经营范围、经营规模相适应的设施、设备；
（三）有与经营范围、经营规模相适应的专业技术人员、管理人员；
（四）法律、法规规定的其他条件。
从事危险货物港口作业的港口经营人，还应当依法取得港口危险货物作业附证。
分项义务 · 「取得港口经营许可，应当具备下列条件：」
-/
def check_eec7fa385f1c_37 := review .obligation 4
theorem rule_eec7fa385f1c_37 (xs : List Item) :
    check_eec7fa385f1c_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_eec7fa385f1c_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_eec7fa385f1c_37 (List.replicate 4 .yes) = .clear := by decide
example : check_eec7fa385f1c_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_eec7fa385f1c_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文
第五十六条　有下列情形之一的，港口经营人应当立即采取应急措施，并及时报告港口所在地设区的市人民政府港口行政管理部门：
（一）发现未申报或者申报不实、申报有误的危险货物；
（二）在普通货物或者集装箱中发现夹带危险货物；
（三）在危险货物中发现性质相抵触的危险货物，且不满足国家标准及行业标准中有关积载、隔离、堆码要求；
（四）其他可能危及港口安全的情形。
港口所在地设区的市人民政府港口行政管理部门接到港口经营人报告后，应当按照相关预案和有关规定及时采取处置措施或者提出处理意见。
列举情形之一 · 「有下列情形之一的，港口经营人应当立即采取应急措施，并及时报告港口所在地设区的市人民政府港口行政管理部门：」
-/
def check_eec7fa385f1c_56 := review .alternative 4
theorem rule_eec7fa385f1c_56 (xs : List Item) :
    check_eec7fa385f1c_56 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_eec7fa385f1c_56 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_eec7fa385f1c_56 (List.replicate 4 .no) = .clear := by decide
example : check_eec7fa385f1c_56 (List.replicate 4 .unknown) = .pending := by decide
example : check_eec7fa385f1c_56 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省现代商贸物流发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ebadcf1e14aa6
原文
第二条　本省行政区域内现代商贸物流发展促进的相关活动，适用本条例。
本条例所称商贸物流是指包括商贸流通业和物流业在内的相关服务活动。
本条例所称商贸流通业是指商品流通和为商品流通提供服务的产业，主要包括批发和零售、进出口贸易、商品运输等服务活动。
本条例所称物流业是指按照用户要求，使物品从供应地向接收地实体流动中形成的复合型服务业，主要包括运输、储存、装卸、搬运、包装、流通加工、配送、信息处理等服务活动。
地域和事项 · 「本省行政区域内现代商贸物流发展促进的相关活动，适用本条例。」
-/
def domain_6271251644c5_2 : Domain := ⟨"河北省", "", "现代商贸物流发展促进的相关活动", false⟩
def check_6271251644c5_2 := route domain_6271251644c5_2
theorem rule_6271251644c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6271251644c5_2 p c fact other = .included ↔ territory domain_6271251644c5_2 p c ∧
    fact domain_6271251644c5_2.subject = .yes ∧ (domain_6271251644c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6271251644c5_2 p c fact other
example : check_6271251644c5_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_6271251644c5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6271251644c5_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文
第二条　本条例适用于本省行政区域内的生态环境保护及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的生态环境保护及其监督管理活动。」
-/
def domain_11bc839b1335_2 : Domain := ⟨"河北省", "", "的生态环境保护及其监督管理活动", false⟩
def check_11bc839b1335_2 := route domain_11bc839b1335_2
theorem rule_11bc839b1335_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_11bc839b1335_2 p c fact other = .included ↔ territory domain_11bc839b1335_2 p c ∧
    fact domain_11bc839b1335_2.subject = .yes ∧ (domain_11bc839b1335_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_11bc839b1335_2 p c fact other
example : check_11bc839b1335_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_11bc839b1335_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_11bc839b1335_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文
第二条　本省行政区域内电信设施的规划建设、安全保护以及监督检查活动，适用本条例。
本条例所称电信设施，是指为社会公众提供电信服务并实现电信功能的通信设备、通信线路和配套设备。
地域和事项 · 「本省行政区域内电信设施的规划建设、安全保护以及监督检查活动，适用本条例。」
-/
def domain_a9ba5b68939c_2 : Domain := ⟨"河北省", "", "电信设施的规划建设、安全保护以及监督检查活动", false⟩
def check_a9ba5b68939c_2 := route domain_a9ba5b68939c_2
theorem rule_a9ba5b68939c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9ba5b68939c_2 p c fact other = .included ↔ territory domain_a9ba5b68939c_2 p c ∧
    fact domain_a9ba5b68939c_2.subject = .yes ∧ (domain_a9ba5b68939c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9ba5b68939c_2 p c fact other
example : check_a9ba5b68939c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_a9ba5b68939c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9ba5b68939c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第二条　本省行政区域内的电力规划与建设、生产与运行、供应与使用、电力设施保护以及相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的电力规划与建设、生产与运行、供应与使用、电力设施保护以及相关监督管理活动，适用本条例。」
-/
def domain_7cba8fe9d43a_2 : Domain := ⟨"河北省", "", "的电力规划与建设、生产与运行、供应与使用、电力设施保护以及相关监督管理活动", false⟩
def check_7cba8fe9d43a_2 := route domain_7cba8fe9d43a_2
theorem rule_7cba8fe9d43a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7cba8fe9d43a_2 p c fact other = .included ↔ territory domain_7cba8fe9d43a_2 p c ∧
    fact domain_7cba8fe9d43a_2.subject = .yes ∧ (domain_7cba8fe9d43a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7cba8fe9d43a_2 p c fact other
example : check_7cba8fe9d43a_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_7cba8fe9d43a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7cba8fe9d43a_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文
第五十三条　任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为：
（一）在架空电力线路保护区内垂钓、燃放烟花爆竹，或者堆放谷物、草料、垃圾、矿渣、易燃物、易爆物及其他影响安全供电的物品；
（二）在架空电力线路导线两侧各三百米范围内放飞风筝、气球、孔明灯等空中漂浮物，放飞无人机和滑翔伞、进行翼装飞行等活动，或者未采取固定措施铺设塑料薄膜、彩钢瓦、镀铝反光膜等遮盖物；
（三）在地下电缆保护区内使用机械掘土，堆放垃圾、矿渣、易燃物、易爆物，或者倾倒酸、碱、盐及其他有害化学物品；
（四）法律、法规禁止的危害电力设施安全的其他行为。
因农业、水利、交通运输、生态环境保护、测绘等作业需要，在架空电力线路导线两侧各三百米范围内放飞无人机和滑翔伞、进行翼装飞行等活动的，应当征得电力设施所有权人、经营管理人同意。电力设施所有权人、经营管理人应当及时回复，并告知相关安全技术要求。
分项禁止 · 「任何单位和个人不得从事下列危害电力线路以及其他电力设施安全的行为：」
-/
def check_7cba8fe9d43a_53 := review .prohibition 4
theorem rule_7cba8fe9d43a_53 (xs : List Item) :
    check_7cba8fe9d43a_53 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_7cba8fe9d43a_53 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_7cba8fe9d43a_53 (List.replicate 4 .no) = .clear := by decide
example : check_7cba8fe9d43a_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_7cba8fe9d43a_53 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文
第二条　本省行政区域内电动自行车的生产、销售、使用、维修、登记、通行、租赁经营、停放、充电及其相关管理活动，适用本条例。
本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具备脚踏骑行功能，能实现电助动、电驱动功能的两轮自行车。
地域和事项 · 「本省行政区域内电动自行车的生产、销售、使用、维修、登记、通行、租赁经营、停放、充电及其相关管理活动，适用本条例。」
-/
def domain_5929cc01053f_2 : Domain := ⟨"河北省", "", "电动自行车的生产、销售、使用、维修、登记、通行、租赁经营、停放、充电及其相关管理活动", false⟩
def check_5929cc01053f_2 := route domain_5929cc01053f_2
theorem rule_5929cc01053f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5929cc01053f_2 p c fact other = .included ↔ territory domain_5929cc01053f_2 p c ∧
    fact domain_5929cc01053f_2.subject = .yes ∧ (domain_5929cc01053f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5929cc01053f_2 p c fact other
example : check_5929cc01053f_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_5929cc01053f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5929cc01053f_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文
第二条　本条例适用于本省行政区域内的畜禽屠宰及其监督管理活动。
本条例所称畜禽，是指人工饲养的猪、牛、羊、鸡、鸭。
本条例所称畜禽产品，是指畜禽屠宰后未经加工的胴体、肉、脂、脏器、血液、骨、头、蹄（爪）、尾、翅、皮等。
地域和事项 · 「本条例适用于本省行政区域内的畜禽屠宰及其监督管理活动。」
-/
def domain_66b50374a6d6_2 : Domain := ⟨"河北省", "", "的畜禽屠宰及其监督管理活动", false⟩
def check_66b50374a6d6_2 := route domain_66b50374a6d6_2
theorem rule_66b50374a6d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_66b50374a6d6_2 p c fact other = .included ↔ territory domain_66b50374a6d6_2 p c ∧
    fact domain_66b50374a6d6_2.subject = .yes ∧ (domain_66b50374a6d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_66b50374a6d6_2 p c fact other
example : check_66b50374a6d6_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_66b50374a6d6_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_66b50374a6d6_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文
第二条　本省行政区域内知识产权保护和促进以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法对下列客体享有的专有权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本省行政区域内知识产权保护和促进以及相关活动，适用本条例。」
-/
def domain_e6bc2931737d_2 : Domain := ⟨"河北省", "", "知识产权保护和促进以及相关活动", false⟩
def check_e6bc2931737d_2 := route domain_e6bc2931737d_2
theorem rule_e6bc2931737d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e6bc2931737d_2 p c fact other = .included ↔ territory domain_e6bc2931737d_2 p c ∧
    fact domain_e6bc2931737d_2.subject = .yes ∧ (domain_e6bc2931737d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e6bc2931737d_2 p c fact other
example : check_e6bc2931737d_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_e6bc2931737d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e6bc2931737d_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文
第二条　本条例适用于本省行政区域内社会信用信息的归集、披露、使用及其管理活动。
地域和事项 · 「本条例适用于本省行政区域内社会信用信息的归集、披露、使用及其管理活动。」
-/
def domain_c80fa973b298_2 : Domain := ⟨"河北省", "", "社会信用信息的归集、披露、使用及其管理活动", false⟩
def check_c80fa973b298_2 := route domain_c80fa973b298_2
theorem rule_c80fa973b298_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c80fa973b298_2 p c fact other = .included ↔ territory domain_c80fa973b298_2 p c ∧
    fact domain_c80fa973b298_2.subject = .yes ∧ (domain_c80fa973b298_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c80fa973b298_2 p c fact other
example : check_c80fa973b298_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_c80fa973b298_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c80fa973b298_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第二条　本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等活动，适用本条例。
本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺(冰毒)、氯胺酮(K粉)、吗啡、大麻、可卡因、芬太尼类物质，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等活动，适用本条例。」
-/
def domain_4797477adf6c_2 : Domain := ⟨"河北省", "", "的禁毒宣传教育、毒品和制毒物品管制、戒毒管理和服务以及禁毒工作保障等活动", false⟩
def check_4797477adf6c_2 := route domain_4797477adf6c_2
theorem rule_4797477adf6c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4797477adf6c_2 p c fact other = .included ↔ territory domain_4797477adf6c_2 p c ∧
    fact domain_4797477adf6c_2.subject = .yes ∧ (domain_4797477adf6c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4797477adf6c_2 p c fact other
example : check_4797477adf6c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_4797477adf6c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4797477adf6c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文
第六条　县级以上人民政府设立禁毒委员会，负责组织、协调、指导、检查本行政区域内的禁毒工作。主要履行下列职责：
（一）制定禁毒工作规划、年度工作目标；
（二）协调解决禁毒工作中的重大问题，评估毒品问题现状和变化趋势；
（三）宣传禁毒法律、法规和政策；
（四）督促禁毒委员会成员单位和下级人民政府完成年度禁毒工作任务；
（五）完成上级禁毒委员会和本级人民政府交办的其他禁毒工作。
禁毒委员会日常工作由本级人民政府确定的职能部门承担。
禁毒委员会成员单位应当按照各自职责协同做好禁毒工作，并定期向本级禁毒委员会和上级主管部门报告禁毒工作情况。其他有关部门和单位应当做好禁毒相关工作。
分项义务 · 「主要履行下列职责：」
-/
def check_4797477adf6c_6 := review .obligation 5
theorem rule_4797477adf6c_6 (xs : List Item) :
    check_4797477adf6c_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_4797477adf6c_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_4797477adf6c_6 (List.replicate 5 .yes) = .clear := by decide
example : check_4797477adf6c_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_4797477adf6c_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文
第二十七条　本省审定、认定、引种备案的农作物、林木品种有下列情形之一，经依法审核确认后，应当按照有关规定予以撤销、取消并公告：
（一）在使用过程中出现不可克服严重缺陷的；
（二）种性严重退化或者失去生产利用价值的；
（三）应当提供品种标准样品，未按照要求提供或者标准样品不真实的；
（四）以欺骗、伪造试验数据等不正当方式通过审定、认定和引种备案的；
（五）其他应当予以撤销、取消的情形。
引种备案品种被原品种审定委员会撤销的，由省人民政府农业农村、林业草原主管部门取消备案并公告。
列举情形之一 · 「本省审定、认定、引种备案的农作物、林木品种有下列情形之一，经依法审核确认后，应当按照有关规定予以撤销、取消并公告：」
-/
def check_072129e34398_27 := review .alternative 5
theorem rule_072129e34398_27 (xs : List Item) :
    check_072129e34398_27 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_072129e34398_27 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_072129e34398_27 (List.replicate 5 .no) = .clear := by decide
example : check_072129e34398_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_072129e34398_27 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文
第二十五条　担负科普工作的单位、团体和人员应当履行下列义务：
（一）坚持科学真理，宣传科学技术是第一生产力的思想；
（二）传播、普及科学技术知识，推广应用科学技术成果；
（三）开展或者参加科学技术教育活动；
（四）同封建迷信、愚昧落后现象作斗争，抵制反科学、伪科学行为；
（五）国家法律、法规规定的其他义务。
分项义务 · 「担负科普工作的单位、团体和人员应当履行下列义务：」
-/
def check_a84fe293e96d_25 := review .obligation 5
theorem rule_a84fe293e96d_25 (xs : List Item) :
    check_a84fe293e96d_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a84fe293e96d_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a84fe293e96d_25 (List.replicate 5 .yes) = .clear := by decide
example : check_a84fe293e96d_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_a84fe293e96d_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文
第二条　本条例适用于本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。
地域和事项 · 「本条例适用于本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。」
-/
def domain_1479882e7e1d_2 : Domain := ⟨"河北省", "", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", false⟩
def check_1479882e7e1d_2 := route domain_1479882e7e1d_2
theorem rule_1479882e7e1d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1479882e7e1d_2 p c fact other = .included ↔ territory domain_1479882e7e1d_2 p c ∧
    fact domain_1479882e7e1d_2.subject = .yes ∧ (domain_1479882e7e1d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1479882e7e1d_2 p c fact other
example : check_1479882e7e1d_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_1479882e7e1d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1479882e7e1d_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文
第二条　本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。
地域和事项 · 「本条例适用于本省行政区域内各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动。」
-/
def domain_874a5b5acecb_2 : Domain := ⟨"河北省", "", "各级人民政府、县级以上人民政府统计机构和有关部门组织实施的统计活动", false⟩
def check_874a5b5acecb_2 := route domain_874a5b5acecb_2
theorem rule_874a5b5acecb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_874a5b5acecb_2 p c fact other = .included ↔ territory domain_874a5b5acecb_2 p c ∧
    fact domain_874a5b5acecb_2.subject = .yes ∧ (domain_874a5b5acecb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_874a5b5acecb_2 p c fact other
example : check_874a5b5acecb_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_874a5b5acecb_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_874a5b5acecb_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文
第四十三条　各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：
（一）自行修改统计资料、编造虚假统计数据的；
（二）要求统计机构、统计人员或者其他机构、人员伪造、篡改统计资料的；
（三）明示、暗示下级单位及其人员或者统计调查对象填报虚假统计数据的；
（四）对本行政区域、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察的；
（五）有其他统计造假、弄虚作假行为的。
对依法履行职责或者拒绝、抵制统计违法行为的单位和个人打击报复的，依照前款规定给予处分和予以通报。
列举情形之一 · 「各级人民政府、县级以上人民政府统计机构或者有关部门、单位的负责人有下列行为之一的，由任免机关、单位或者监察机关依法给予处分，并由县级以上人民政府统计机构予以通报：」
-/
def check_874a5b5acecb_43 := review .alternative 5
theorem rule_874a5b5acecb_43 (xs : List Item) :
    check_874a5b5acecb_43 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_874a5b5acecb_43 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_874a5b5acecb_43 (List.replicate 5 .no) = .clear := by decide
example : check_874a5b5acecb_43 (List.replicate 5 .unknown) = .pending := by decide
example : check_874a5b5acecb_43 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文
第四十四条　县级以上人民政府统计机构或者有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分：
（一）违法公布统计资料的；
（二）泄露或者向他人非法提供统计调查对象的商业秘密、个人隐私、个人信息的；
（三）对外提供、泄露在统计调查中获得的能够识别或者推断单个统计调查对象身份的资料的；
（四）违反国家有关规定，造成统计资料毁损、灭失的。
统计人员有前款所列行为之一的，依法给予处分。
统计机构、统计人员泄露国家秘密、工作秘密的，依法追究法律责任。
列举情形之一 · 「县级以上人民政府统计机构或者有关部门有下列行为之一的，对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分：」
-/
def check_874a5b5acecb_44 := review .alternative 4
theorem rule_874a5b5acecb_44 (xs : List Item) :
    check_874a5b5acecb_44 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_874a5b5acecb_44 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_874a5b5acecb_44 (List.replicate 4 .no) = .clear := by decide
example : check_874a5b5acecb_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_874a5b5acecb_44 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文
第二条　本省行政区域内绿化的规划、建设、保护与监督管理，适用本条例。
本条例所称绿化，是指因地制宜种植和养护树木花草，恢复和增加植被，保护林草资源，改善生态环境的行为。
地域和事项 · 「本省行政区域内绿化的规划、建设、保护与监督管理，适用本条例。」
-/
def domain_9227b2ae6c0c_2 : Domain := ⟨"河北省", "", "绿化的规划、建设、保护与监督管理", false⟩
def check_9227b2ae6c0c_2 := route domain_9227b2ae6c0c_2
theorem rule_9227b2ae6c0c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9227b2ae6c0c_2 p c fact other = .included ↔ territory domain_9227b2ae6c0c_2 p c ∧
    fact domain_9227b2ae6c0c_2.subject = .yes ∧ (domain_9227b2ae6c0c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9227b2ae6c0c_2 p c fact other
example : check_9227b2ae6c0c_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_9227b2ae6c0c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9227b2ae6c0c_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文
第二条　本省行政区域内节约用水及其监督管理活动，适用本条例。
本条例所称节约用水，是指通过统筹生产、生活、生态用水，转变生产生活方式，控制用水总量，提高用水效率，降低水资源消耗和损失，集约节约利用水资源的活动。
地域和事项 · 「本省行政区域内节约用水及其监督管理活动，适用本条例。」
-/
def domain_353a25516855_2 : Domain := ⟨"河北省", "", "节约用水及其监督管理活动", false⟩
def check_353a25516855_2 := route domain_353a25516855_2
theorem rule_353a25516855_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_353a25516855_2 p c fact other = .included ↔ territory domain_353a25516855_2 p c ∧
    fact domain_353a25516855_2.subject = .yes ∧ (domain_353a25516855_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_353a25516855_2 p c fact other
example : check_353a25516855_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_353a25516855_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_353a25516855_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文
第二条　本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。
地域和事项 · 「本条例适用于本省行政区域内的节能管理、能源使用和节能技术的开发、利用等活动。」
-/
def domain_4c37fd95da13_2 : Domain := ⟨"河北省", "", "的节能管理、能源使用和节能技术的开发、利用等活动", false⟩
def check_4c37fd95da13_2 := route domain_4c37fd95da13_2
theorem rule_4c37fd95da13_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4c37fd95da13_2 p c fact other = .included ↔ territory domain_4c37fd95da13_2 p c ∧
    fact domain_4c37fd95da13_2.subject = .yes ∧ (domain_4c37fd95da13_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4c37fd95da13_2 p c fact other
example : check_4c37fd95da13_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_4c37fd95da13_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4c37fd95da13_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文
第十一条　本省设定的行政许可有下列情形之一的，应当予以调整：
（一）设定依据已经被废止的，该行政许可予以废止；
（二）设定依据已经修改或者调整的，该行政许可作相应修改或者调整。
省、设区的市人民政府对行政许可进行下放调整的，应当统筹协调，防止将同级人民政府两个以上部门分别办理的同一行政许可下放到不同级别人民政府所属部门办理。
列举情形之一 · 「本省设定的行政许可有下列情形之一的，应当予以调整：」
-/
def check_2575c7f92102_11 := review .alternative 2
theorem rule_2575c7f92102_11 (xs : List Item) :
    check_2575c7f92102_11 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2575c7f92102_11 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2575c7f92102_11 (List.replicate 2 .no) = .clear := by decide
example : check_2575c7f92102_11 (List.replicate 2 .unknown) = .pending := by decide
example : check_2575c7f92102_11 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务及其监督管理活动，适用本条例。
本条例所称道路运输经营包括城市公共汽电车客运、班车客运、包车客运、旅游客运、出租汽车客运、货运经营等活动。道路运输相关业务包括道路运输站（场）经营、机动车维修、机动车驾驶员培训、汽车租赁等活动。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务及其监督管理活动，适用本条例。」
-/
def domain_58bf283e4050_2 : Domain := ⟨"河北省", "", "从事道路运输经营、道路运输相关业务及其监督管理活动", false⟩
def check_58bf283e4050_2 := route domain_58bf283e4050_2
theorem rule_58bf283e4050_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_58bf283e4050_2 p c fact other = .included ↔ territory domain_58bf283e4050_2 p c ∧
    fact domain_58bf283e4050_2.subject = .yes ∧ (domain_58bf283e4050_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_58bf283e4050_2 p c fact other
example : check_58bf283e4050_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_58bf283e4050_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_58bf283e4050_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文
第十六条　乘客乘坐客运车辆不得有下列行为：
（一）携带易燃、易爆、剧毒等危险化学品；
（二）擅自操作、破坏车辆以及相关设施、设备；
（三）干扰驾驶员和乘务员正常工作影响行车安全；
（四）乘坐实行实名制管理的客运经营车辆，拒不提供有效身份证件；
（五）其他危害道路运输安全的行为。
驾驶员、乘务员发现乘客有上述行为的，有权劝阻和制止，对不听劝阻的乘客，应当拒绝为其提供客运服务。
分项禁止 · 「乘客乘坐客运车辆不得有下列行为：」
-/
def check_58bf283e4050_16 := review .prohibition 5
theorem rule_58bf283e4050_16 (xs : List Item) :
    check_58bf283e4050_16 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_58bf283e4050_16 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_58bf283e4050_16 (List.replicate 5 .no) = .clear := by decide
example : check_58bf283e4050_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_58bf283e4050_16 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第二条　本省行政区域内邮政业的规划、建设、服务、市场、安全及监督管理，适用本条例。
地域和事项 · 「本省行政区域内邮政业的规划、建设、服务、市场、安全及监督管理，适用本条例。」
-/
def domain_65ee4754b1f2_2 : Domain := ⟨"河北省", "", "邮政业的规划、建设、服务、市场、安全及监督管理", false⟩
def check_65ee4754b1f2_2 := route domain_65ee4754b1f2_2
theorem rule_65ee4754b1f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_65ee4754b1f2_2 p c fact other = .included ↔ territory domain_65ee4754b1f2_2 p c ∧
    fact domain_65ee4754b1f2_2.subject = .yes ∧ (domain_65ee4754b1f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_65ee4754b1f2_2 p c fact other
example : check_65ee4754b1f2_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_65ee4754b1f2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_65ee4754b1f2_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第二十四条　邮政企业及其从业人员不得实施下列行为：
（一）无故拒办邮政业务或者擅自中止对用户的服务；
（二）故意积压、延误投递邮件；
（三）延付、拒付、截留、挪用用户汇款；
（四）收寄禁止寄递物品，或者超限收寄限制寄递物品；
（五）限制用户支付邮政普遍服务业务范围内信件、印刷品、包裹等邮件资费的方式；
（六）限定用户使用指定的服务，向用户搭售商品、服务或者附加其他不合理条件；
（七）转让、出租、出借邮政专用标志、邮政专用品和带有邮政专用标志的车辆；
（八）其他违反法律、行政法规的行为。
分项禁止 · 「邮政企业及其从业人员不得实施下列行为：」
-/
def check_65ee4754b1f2_24 := review .prohibition 8
theorem rule_65ee4754b1f2_24 (xs : List Item) :
    check_65ee4754b1f2_24 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_65ee4754b1f2_24 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_65ee4754b1f2_24 (List.replicate 8 .no) = .clear := by decide
example : check_65ee4754b1f2_24 (List.replicate 8 .unknown) = .pending := by decide
example : check_65ee4754b1f2_24 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第三十二条　快递企业及其从业人员不得实施下列行为：
（一）收寄禁止寄递物品，或者超限收寄限制寄递物品；
（二）相互串通操纵快递市场价格，损害其他经营快递业务的企业或者用户的合法权益；
（三）冒用其他企业名称、企业标志和商标标识，扰乱市场经营秩序；
（四）故意积压、扣留、倒卖、延误用户快件；
（五）其他违反法律、行政法规的行为。
分项禁止 · 「快递企业及其从业人员不得实施下列行为：」
-/
def check_65ee4754b1f2_32 := review .prohibition 5
theorem rule_65ee4754b1f2_32 (xs : List Item) :
    check_65ee4754b1f2_32 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_65ee4754b1f2_32 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_65ee4754b1f2_32 (List.replicate 5 .no) = .clear := by decide
example : check_65ee4754b1f2_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_65ee4754b1f2_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文
第四十一条　任何单位和个人不得实施下列行为：
（一）在邮政营业场所、快递企业营业场所出入通道或者邮政设施周围设摊、堆物，妨害用户使用邮政服务、快递服务或者影响带有邮政专用标志的车辆和经邮政管理部门认定的快递车辆通行；
（二）扰乱邮政营业场所、快递企业营业场所正常秩序；
（三）冒用邮政企业、快递企业名义，或者伪造、冒用邮政专用标志、邮政用品用具生产监制证以及邮政管理部门对邮政普遍服务专用车辆和快递车辆的认定证件；
（四）私自开拆、隐匿、扣留、毁弃、盗窃、倒卖他人邮件、快件或者撕揭邮票；
（五）非法拦截、强登、扒乘、扣留带有邮政专用标志的车辆和经邮政管理部门认定的快递车辆，妨碍从业人员收寄、运输邮件、快件；
（六）其他违反法律、行政法规的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_65ee4754b1f2_41 := review .prohibition 6
theorem rule_65ee4754b1f2_41 (xs : List Item) :
    check_65ee4754b1f2_41 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_65ee4754b1f2_41 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_65ee4754b1f2_41 (List.replicate 6 .no) = .clear := by decide
example : check_65ee4754b1f2_41 (List.replicate 6 .unknown) = .pending := by decide
example : check_65ee4754b1f2_41 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文
第八条　稽察特派员履行下列职责：
（一）监督项目单位（含国家授权投资的机构、部门或者项目管理专业机构）和勘察、设计、施工、监理、招标代理机构等被稽察单位在项目建设中执行国家有关法律、法规的情况；
（二）检查被稽察单位有关项目建设的决定是否符合规定的权限和程序；
（三）检查被稽察单位建设资金的落实、使用以及投资概算控制的真实性、合法性；
（四）检查被稽察单位招标投标、工程质量管理、建设进度控制、竣工验收等情况；
（五）评价有关被稽察单位的项目建设管理绩效；
（六）监督检查项目建设环境；
（七）对项目投资效果进行后评价。
分项义务 · 「稽察特派员履行下列职责：」
-/
def check_a0af615bae36_8 := review .obligation 7
theorem rule_a0af615bae36_8 (xs : List Item) :
    check_a0af615bae36_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a0af615bae36_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a0af615bae36_8 (List.replicate 7 .yes) = .clear := by decide
example : check_a0af615bae36_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_a0af615bae36_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文
第十一条　稽察特派员应当遵守下列规定：
（一）不得参与或者干预被稽察单位的正常建设和日常生产经营等业务活动；
（二）不得利用职权谋取私利；
（三）不得参加被稽察单位安排、组织或者支付费用的任何有碍公正执法的活动；
（四）不得泄露被稽察单位的商业秘密。
分项义务 · 「稽察特派员应当遵守下列规定：」
-/
def check_a0af615bae36_11 := review .obligation 4
theorem rule_a0af615bae36_11 (xs : List Item) :
    check_a0af615bae36_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a0af615bae36_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a0af615bae36_11 (List.replicate 4 .yes) = .clear := by decide
example : check_a0af615bae36_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_a0af615bae36_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文
第二条　本省行政区域内长城的保护、利用及其监督管理，适用本条例。
本条例所称长城，包括长城的墙体、壕堑、界壕、单体建筑、关堡及其相关设施等各类遗存。
本条例所称长城点段，是指由国务院文物主管部门认定并公布的具有长城资源认定编码的长城遗存。
地域和事项 · 「本省行政区域内长城的保护、利用及其监督管理，适用本条例。」
-/
def domain_ef59704e481b_2 : Domain := ⟨"河北省", "", "长城的保护、利用及其监督管理", false⟩
def check_ef59704e481b_2 := route domain_ef59704e481b_2
theorem rule_ef59704e481b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ef59704e481b_2 p c fact other = .included ↔ territory domain_ef59704e481b_2 p c ∧
    fact domain_ef59704e481b_2.subject = .yes ∧ (domain_ef59704e481b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ef59704e481b_2 p c fact other
example : check_ef59704e481b_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_ef59704e481b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ef59704e481b_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文
第二条　本条例适用于本省行政区域内山洪灾害危险区、地质灾害隐患点、蓄滞洪区、河道行洪隐患区、水库周边及下游、尾矿库下游、可能受到暴雨和洪水灾害及其次生灾害威胁的其他区域的防汛避险人员转移工作。
地域和事项 · 「本条例适用于本省行政区域内山洪灾害危险区、地质灾害隐患点、蓄滞洪区、河道行洪隐患区、水库周边及下游、尾矿库下游、可能受到暴雨和洪水灾害及其次生灾害威胁的其他区域的防汛避险人员转移工作。」
-/
def domain_959df57371de_2 : Domain := ⟨"河北省", "", "山洪灾害危险区、地质灾害隐患点、蓄滞洪区、河道行洪隐患区、水库周边及下游、尾矿库下游、可能受到暴雨和洪水灾害及其次生灾害威胁的其他区域的防汛避险人员转移工作", false⟩
def check_959df57371de_2 := route domain_959df57371de_2
theorem rule_959df57371de_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_959df57371de_2 p c fact other = .included ↔ territory domain_959df57371de_2 p c ∧
    fact domain_959df57371de_2.subject = .yes ∧ (domain_959df57371de_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_959df57371de_2 p c fact other
example : check_959df57371de_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_959df57371de_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_959df57371de_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文
第二十三条　新建、扩建、改建建设工程的抗震设防要求，应当遵守下列规定：
（一）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求；
（二）重大建设工程、可能产生严重次生灾害的建设工程应当按照国务院和省人民政府有关规定进行地震安全性评价，并根据审定的地震安全性评价结果确定抗震设防要求；
（三）位于地震动参数区划分界线两侧和地震研究程度、资料详细程度较差地区的建设工程，应当进行地震动参数复核，并根据地震动参数复核结果确定抗震设防要求；
（四）学校、幼儿园、医院、商场、交通枢纽等人员密集场所的建设工程，应当按照高于当地抗震设防要求进行设计和施工。
分项义务 · 「新建、扩建、改建建设工程的抗震设防要求，应当遵守下列规定：」
-/
def check_61f683a2d737_23 := review .obligation 4
theorem rule_61f683a2d737_23 (xs : List Item) :
    check_61f683a2d737_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_61f683a2d737_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_61f683a2d737_23 (List.replicate 4 .yes) = .clear := by decide
example : check_61f683a2d737_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_61f683a2d737_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文
第二条　本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存工作，适用本条例。」
-/
def domain_0930f9e5febf_2 : Domain := ⟨"河北省", "", "非物质文化遗产的保护、保存工作", false⟩
def check_0930f9e5febf_2 := route domain_0930f9e5febf_2
theorem rule_0930f9e5febf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0930f9e5febf_2 p c fact other = .included ↔ territory domain_0930f9e5febf_2 p c ∧
    fact domain_0930f9e5febf_2.subject = .yes ∧ (domain_0930f9e5febf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0930f9e5febf_2 p c fact other
example : check_0930f9e5febf_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0930f9e5febf_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0930f9e5febf_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文
第二十条　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：
（一）采取收徒、培训、办学等方式传授技艺，培养新传承人；
（二）妥善整理、保存相关实物和资料；
（三）配合非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传活动；
（五）接受县级以上人民政府文化主管部门的业务指导和监督检查。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当履行下列义务：」
-/
def check_0930f9e5febf_20 := review .obligation 5
theorem rule_0930f9e5febf_20 (xs : List Item) :
    check_0930f9e5febf_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0930f9e5febf_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0930f9e5febf_20 (List.replicate 5 .yes) = .clear := by decide
example : check_0930f9e5febf_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_0930f9e5febf_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文
第三十三条　非物质文化遗产代表性项目保护单位应当履行下列职责：
（一）收集该项目的实物、资料，并登记、整理和建立档案；
（二）推荐该项目的代表性传承人；
（三）拟定并实施该项目保护措施，定期向本级人民政府文化主管部门报告保护措施落实情况，接受文化主管部门的业务指导和监督检查；
（四）组织开展该项目的研究和传承、传播活动或者为以上活动提供必要条件；
（五）本级人民政府文化主管部门规定的其他职责。
分项义务 · 「非物质文化遗产代表性项目保护单位应当履行下列职责：」
-/
def check_0930f9e5febf_33 := review .obligation 5
theorem rule_0930f9e5febf_33 (xs : List Item) :
    check_0930f9e5febf_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_0930f9e5febf_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_0930f9e5febf_33 (List.replicate 5 .yes) = .clear := by decide
example : check_0930f9e5febf_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_0930f9e5febf_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第十九条　预算草案应当符合下列要求：
（一）一般公共预算草案应当编列预算收支平衡表，同时详细列示预算收支情况、转移支付安排情况、基本支出安排情况、项目支出安排情况、基本建设支出安排情况、政府债务情况、“三公”经费安排情况等；
（二）政府性基金预算草案应当编列预算收支平衡表，并详细列示预算收支情况、转移支付安排情况、项目支出安排情况、政府债务情况等；
（三）国有资本经营预算草案应当编列预算收支平衡表，并详细列示预算收支情况、转移支付情况等，其中收入编列到行业或者企业，说明纳入预算的企业单位的上一年总体经营财务状况，支出编列到使用方向和用途，说明项目安排的依据和绩效目标；
（四）社会保险基金预算草案应当编列预算收支平衡表，按照统筹层次和社会保险项目分别编制，说明社会保险基金可持续运行情况。
预算草案应当说明编制原则、形势分析、政策变化等情况。
分项义务 · 「预算草案应当符合下列要求：」
-/
def check_7de628630cf4_19 := review .obligation 4
theorem rule_7de628630cf4_19 (xs : List Item) :
    check_7de628630cf4_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7de628630cf4_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7de628630cf4_19 (List.replicate 4 .yes) = .clear := by decide
example : check_7de628630cf4_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_7de628630cf4_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第二十二条　县级以上人大财政经济委员会在初步审查基础上，提出关于预算草案及上一年预算执行情况的审查结果报告。审查结果报告应当包括下列内容：
（一）对上一年预算执行和落实本级人民代表大会预算决议的情况作出评价；
（二）对本年度预算草案是否符合预算法的规定，是否可行作出评价；
（三）对本级人民代表大会批准预算草案和预算报告提出建议；
（四）对执行年度预算、改进预算管理、提高预算绩效、加强预算监督等提出意见和建议。
县级以上人民代表大会召开期间，未成立财政经济委员会的，可以成立临时的大会预算审查委员会，提出关于预算草案及上一年预算执行情况的审查结果报告。
县级以上人大财政经济委员会在本级人民代表大会会议举行前，应当会同本级人民政府财政部门为会议提供解读预算草案的有关资料。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_7de628630cf4_22 := review .obligation 4
theorem rule_7de628630cf4_22 (xs : List Item) :
    check_7de628630cf4_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7de628630cf4_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7de628630cf4_22 (List.replicate 4 .yes) = .clear := by decide
example : check_7de628630cf4_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7de628630cf4_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第三十一条　县级以上人大财政经济委员会在初步审查的基础上，提出关于预算调整方案的审查结果报告。审查结果报告应当包括下列内容：
（一）对预算调整方案是否符合预算法作出评价；
（二）预算调整收入和支出的基本情况；
（三）对调整的项目和资金安排等事项是否合理作出评价；
（四）对本级人民代表大会常务委员会批准预算调整方案提出建议；
（五）对执行调整后的预算提出意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_7de628630cf4_31 := review .obligation 5
theorem rule_7de628630cf4_31 (xs : List Item) :
    check_7de628630cf4_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7de628630cf4_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7de628630cf4_31 (List.replicate 5 .yes) = .clear := by decide
example : check_7de628630cf4_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_7de628630cf4_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文
第三十五条　县级以上人大财政经济委员会在初步审查的基础上，提出关于本级决算草案的审查结果报告。审查结果报告应当包括下列内容：
（一）对本级决算的总体评价；
（二）对本级人民代表大会常务委员会批准决算提出建议；
（三）对本级决算中存在的问题提出改进意见和建议。
分项义务 · 「审查结果报告应当包括下列内容：」
-/
def check_7de628630cf4_35 := review .obligation 3
theorem rule_7de628630cf4_35 (xs : List Item) :
    check_7de628630cf4_35 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_7de628630cf4_35 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_7de628630cf4_35 (List.replicate 3 .yes) = .clear := by decide
example : check_7de628630cf4_35 (List.replicate 3 .unknown) = .pending := by decide
example : check_7de628630cf4_35 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文
第二条　本省行政区域内未成年人犯罪的预防，适用本条例。
地域和事项 · 「本省行政区域内未成年人犯罪的预防，适用本条例。」
-/
def domain_b7359f663cf3_2 : Domain := ⟨"河北省", "", "未成年人犯罪的预防", false⟩
def check_b7359f663cf3_2 := route domain_b7359f663cf3_2
theorem rule_b7359f663cf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7359f663cf3_2 p c fact other = .included ↔ territory domain_b7359f663cf3_2 p c ∧
    fact domain_b7359f663cf3_2.subject = .yes ∧ (domain_b7359f663cf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7359f663cf3_2 p c fact other
example : check_b7359f663cf3_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7359f663cf3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7359f663cf3_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文
第二条　本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。」
-/
def domain_f177ee929501_2 : Domain := ⟨"河北省", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_f177ee929501_2 := route domain_f177ee929501_2
theorem rule_f177ee929501_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f177ee929501_2 p c fact other = .included ↔ territory domain_f177ee929501_2 p c ∧
    fact domain_f177ee929501_2.subject = .yes ∧ (domain_f177ee929501_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f177ee929501_2 p c fact other
example : check_f177ee929501_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_f177ee929501_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f177ee929501_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第二条　本省行政区域内食品小作坊、小餐饮、小摊点和其他小规模食品生产经营者的生产经营及其监督管理，适用本条例。
地域和事项 · 「本省行政区域内食品小作坊、小餐饮、小摊点和其他小规模食品生产经营者的生产经营及其监督管理，适用本条例。」
-/
def domain_aa22771d1c87_2 : Domain := ⟨"河北省", "", "食品小作坊、小餐饮、小摊点和其他小规模食品生产经营者的生产经营及其监督管理", false⟩
def check_aa22771d1c87_2 := route domain_aa22771d1c87_2
theorem rule_aa22771d1c87_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa22771d1c87_2 p c fact other = .included ↔ territory domain_aa22771d1c87_2 p c ∧
    fact domain_aa22771d1c87_2.subject = .yes ∧ (domain_aa22771d1c87_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa22771d1c87_2 p c fact other
example : check_aa22771d1c87_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_aa22771d1c87_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa22771d1c87_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第十二条　小作坊、小餐饮、小摊点从事生产经营应当遵守下列规定：
（一）食品原料、食品相关产品符合食品安全标准和国家相关规定；
（二）制作食品时生熟隔离；
（三）接触食品的包装材料无毒、无害、清洁；
（四）用水符合国家规定的生活饮用水卫生标准；
（五）生产、加工、贮存、运输、装卸和销售食品的环境、容器、工具、设备安全无害并保持清洁，有密闭的餐厨废弃物存放设备，不得将食品与有毒、有害物品一同存放、运输；
（六）使用食品添加剂符合国家标准和规定，并专区（柜）存放，专人保管；
（七）使用的洗涤剂、消毒剂对人体安全、无害；
（八）小餐饮、小摊点无专用餐饮具清洗消毒设施的，使用符合法律、法规规定的餐饮具或者采用集中式消毒餐饮具；
（九）生产经营场所与粪坑、污水池、暴露垃圾场（站）、旱厕等污染源保持二十五米以上距离，并设置在粉尘、有害气体、放射性物质和其他扩散性污染源的影响范围之外；
（十）法律、法规规定的其他要求。
分项义务 · 「小作坊、小餐饮、小摊点从事生产经营应当遵守下列规定：」
-/
def check_aa22771d1c87_12 := review .obligation 10
theorem rule_aa22771d1c87_12 (xs : List Item) :
    check_aa22771d1c87_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_aa22771d1c87_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_aa22771d1c87_12 (List.replicate 10 .yes) = .clear := by decide
example : check_aa22771d1c87_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_aa22771d1c87_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文
第三十一条　申请领取小摊点备案卡应当提交下列材料：
（一）备案信息采集表；
（二）从业人员健康证明；
（三）经营者的身份证明。
分项义务 · 「申请领取小摊点备案卡应当提交下列材料：」
-/
def check_aa22771d1c87_31 := review .obligation 3
theorem rule_aa22771d1c87_31 (xs : List Item) :
    check_aa22771d1c87_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_aa22771d1c87_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_aa22771d1c87_31 (List.replicate 3 .yes) = .clear := by decide
example : check_aa22771d1c87_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_aa22771d1c87_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文
第一条　本规定适用于本省行政区域内的餐饮服务从业人员佩戴口罩及其监督管理活动。
本规定所称餐饮服务，是指即时加工制作、商业销售和服务性劳动等向消费者提供食品的服务活动。
本规定所称餐饮服务从业人员，是指从事加工、制作、传菜、销售等餐饮服务工作的人员。
本规定所称餐饮服务提供者，是指酒店、饭店、餐馆、茶艺馆、饮品店、咖啡厅、酒吧、校外托管机构（小饭桌）、餐饮摊点等餐饮服务经营者以及单位食堂、中央厨房、集体用餐配送单位等。
地域和事项 · 「本规定适用于本省行政区域内的餐饮服务从业人员佩戴口罩及其监督管理活动。」
-/
def domain_cadbf7215281_1 : Domain := ⟨"河北省", "", "的餐饮服务从业人员佩戴口罩及其监督管理活动", false⟩
def check_cadbf7215281_1 := route domain_cadbf7215281_1
theorem rule_cadbf7215281_1 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cadbf7215281_1 p c fact other = .included ↔ territory domain_cadbf7215281_1 p c ∧
    fact domain_cadbf7215281_1.subject = .yes ∧ (domain_cadbf7215281_1.hasReferral = false ∨ other = .no) :=
  included_iff domain_cadbf7215281_1 p c fact other
example : check_cadbf7215281_1 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_cadbf7215281_1 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cadbf7215281_1 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第二条　本条例适用于本省行政区域内雄安新区至北京大兴国际机场快线及其支线（以下简称轨道快线）运营、安全、监督管理及其相关活动。
地域和事项 · 「本条例适用于本省行政区域内雄安新区至北京大兴国际机场快线及其支线（以下简称轨道快线）运营、安全、监督管理及其相关活动。」
-/
def domain_0c61d0d66c1f_2 : Domain := ⟨"河北省", "", "雄安新区至北京大兴国际机场快线及其支线（以下简称轨道快线）运营、安全、监督管理及其相关活动", false⟩
def check_0c61d0d66c1f_2 := route domain_0c61d0d66c1f_2
theorem rule_0c61d0d66c1f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0c61d0d66c1f_2 p c fact other = .included ↔ territory domain_0c61d0d66c1f_2 p c ∧
    fact domain_0c61d0d66c1f_2.subject = .yes ∧ (domain_0c61d0d66c1f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0c61d0d66c1f_2 p c fact other
example : check_0c61d0d66c1f_2 "河北省" "" (fun _ => .yes) .no = .included := by decide
example : check_0c61d0d66c1f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0c61d0d66c1f_2 "河北省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文
第二十八条　禁止下列危害或者可能危害轨道快线运营安全的行为：
（一）非法拦截车辆或者强行上下车；
（二）在车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（三）擅自进入隧道、轨道、车辆基地、控制中心（控制室）、车辆驾驶室或者其他禁止非工作人员进入的区域；
（四）在轨道线路上放置、丢弃障碍物，向车辆、维修工程车或者其他设施设备投掷物品；
（五）在非紧急状态下擅自操作有安全警示标志的安全设备；
（六）干扰、阻碍列车驾驶员安全驾驶；
（七）在通风口、车站出入口五十米范围内、高架线路桥下空间及站前广场存放、使用有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（八）攀爬或者跨越围栏、护栏、护网、站台门等，违规进出闸机；
（九）在通风亭周边排放粉尘、烟尘、腐蚀性气体；
（十）在安全保护区内烧荒、燃放烟花爆竹；
（十一）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和违规升放无人机等低空飞行器；
（十二）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十三）危害轨道快线运营安全的其他行为。
运营单位发现前款规定行为的，应当及时予以制止，并采取措施消除安全隐患，必要时报请有关部门依法处理。
分项禁止 · 「禁止下列危害或者可能危害轨道快线运营安全的行为：」
-/
def check_0c61d0d66c1f_28 := review .prohibition 13
theorem rule_0c61d0d66c1f_28 (xs : List Item) :
    check_0c61d0d66c1f_28 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_0c61d0d66c1f_28 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_0c61d0d66c1f_28 (List.replicate 13 .no) = .clear := by decide
example : check_0c61d0d66c1f_28 (List.replicate 13 .unknown) = .pending := by decide
example : check_0c61d0d66c1f_28 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文
第五条　自然保护区管理机构依法履行下列职责：
（一）贯彻执行有关自然资源、生态环境的法律法规和方针政策；
（二）制定自然保护区的各项管理制度，统一管理自然保护区；
（三）调查、监测自然资源并建立档案，组织开展环境监测，保护、恢复自然保护区内的自然资源和生态环境，开展湿地动态监测；
（四）组织或者协助有关部门开展自然保护区的科学研究工作；
（五）进行自然资源、生态环境保护的宣传教育；
（六）在不影响自然保护区的自然资源、生态环境和防洪安全的前提下，严格依法组织开展参观、旅游等活动；
（七）法律、法规规定的其他职责。
分项义务 · 「自然保护区管理机构依法履行下列职责：」
-/
def check_98953e5f8e97_5 := review .obligation 7
theorem rule_98953e5f8e97_5 (xs : List Item) :
    check_98953e5f8e97_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_98953e5f8e97_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_98953e5f8e97_5 (List.replicate 7 .yes) = .clear := by decide
example : check_98953e5f8e97_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_98953e5f8e97_5 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
