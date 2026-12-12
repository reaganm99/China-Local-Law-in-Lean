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

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文
第三十八条　申报抗震设防专项审查，应当提交下列材料：
（一）设计的主要内容、技术依据、可行性论证报告；
（二）主要的抗震措施；
（三）建设工程勘察文件；
（四）结构设计计算的主要结果；
（五）结构抗震薄弱部位分析和相应措施；
（六）初步设计文件；
（七）法律、法规规定需要提交的其他材料。
分项义务 · 「申报抗震设防专项审查，应当提交下列材料：」
-/
def check_a1f0a083c243_38 := review .obligation 7
theorem rule_a1f0a083c243_38 (xs : List Item) :
    check_a1f0a083c243_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a1f0a083c243_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a1f0a083c243_38 (List.replicate 7 .yes) = .clear := by decide
example : check_a1f0a083c243_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_a1f0a083c243_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文
第二条　本省行政区域内的建设工程抗震设防及其监督管理和服务，适用本条例。
地域和事项 · 「本省行政区域内的建设工程抗震设防及其监督管理和服务，适用本条例。」
-/
def domain_6d8e39b17234_2 : Domain := ⟨"山东省", "", "的建设工程抗震设防及其监督管理和服务", false⟩
def check_6d8e39b17234_2 := route domain_6d8e39b17234_2
theorem rule_6d8e39b17234_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d8e39b17234_2 p c fact other = .included ↔ territory domain_6d8e39b17234_2 p c ∧
    fact domain_6d8e39b17234_2.subject = .yes ∧ (domain_6d8e39b17234_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d8e39b17234_2 p c fact other
example : check_6d8e39b17234_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6d8e39b17234_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d8e39b17234_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文
第八条　开发区管理机构履行下列职责：
（一）贯彻执行法律、法规、规章，制定和实施开发区各项管理制度；
（二）组织编制开发区产业发展规划，统筹产业布局；
（三）建立健全招商引资机制，整合招商引资资源，搭建招商引资平台；
（四）建立健全创新创业制度，搭建招才引智平台，加强创新资源集聚，促进产才融合；
（五）依法落实安全生产、生态环境保护等各项要求；
（六）组织实施区域内基础设施和公共服务设施的建设和管理；
（七）开发区所在地县级以上人民政府赋予的其他职责。
分项义务 · 「开发区管理机构履行下列职责：」
-/
def check_18d6218f977b_8 := review .obligation 7
theorem rule_18d6218f977b_8 (xs : List Item) :
    check_18d6218f977b_8 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_18d6218f977b_8 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_18d6218f977b_8 (List.replicate 7 .yes) = .clear := by decide
example : check_18d6218f977b_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_18d6218f977b_8 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文
第二条　本条例适用于本省行政区域内的归侨、侨眷权益保护。
地域和事项 · 「本条例适用于本省行政区域内的归侨、侨眷权益保护。」
-/
def domain_91da483a32ec_2 : Domain := ⟨"山东省", "", "的归侨、侨眷权益保护", false⟩
def check_91da483a32ec_2 := route domain_91da483a32ec_2
theorem rule_91da483a32ec_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_91da483a32ec_2 p c fact other = .included ↔ territory domain_91da483a32ec_2 p c ∧
    fact domain_91da483a32ec_2.subject = .yes ∧ (domain_91da483a32ec_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_91da483a32ec_2 p c fact other
example : check_91da483a32ec_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_91da483a32ec_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_91da483a32ec_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文
第十三条　志愿者应当履行下列义务：
（一）履行志愿服务承诺，按照约定提供志愿服务；
（二）尊重志愿服务对象的人格尊严，不得侵害志愿服务对象的个人隐私；
（三）不得向志愿服务对象收取或者变相收取报酬，不得以志愿服务名义从事营利性活动；
（四）保守志愿服务中知悉的国家秘密、商业秘密；
（五）参与志愿服务组织安排的志愿服务活动时，服从志愿服务组织管理并接受必要的培训；
6.  法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_bc1e5508ad48_13 := review .obligation 5
theorem rule_bc1e5508ad48_13 (xs : List Item) :
    check_bc1e5508ad48_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bc1e5508ad48_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bc1e5508ad48_13 (List.replicate 5 .yes) = .clear := by decide
example : check_bc1e5508ad48_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc1e5508ad48_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文
第二十条　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，明确当事人的权利和义务，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等。有下列情形之一的，鼓励志愿者、志愿服务组织和志愿服务对象签订志愿服务书面协议：
（一）志愿服务活动对人身安全、身心健康有较高风险的；
（二）开展涉外志愿服务活动的；
（三）志愿服务期限在一个月以上的；
（四）为大型活动、应急救援等提供志愿服务的；
（五）组织志愿者在本省行政区域外开展志愿服务活动的。
志愿服务协议示范文本由省人民政府民政部门负责制定。
列举情形之一 · 「有下列情形之一的，鼓励志愿者、志愿服务组织和志愿服务对象签订志愿服务书面协议：」
-/
def check_bc1e5508ad48_20 := review .alternative 5
theorem rule_bc1e5508ad48_20 (xs : List Item) :
    check_bc1e5508ad48_20 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_bc1e5508ad48_20 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_bc1e5508ad48_20 (List.replicate 5 .no) = .clear := by decide
example : check_bc1e5508ad48_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_bc1e5508ad48_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文
第四十五条　有下列情形之一的，慈善信托终止：
（一）信托文件规定的终止事由出现；
（二）信托的存续违反信托目的；
（三）信托目的已经实现或者不能实现；
（四）信托当事人协商同意终止；
（五）信托被撤销；
（六）信托被解除。
慈善信托终止，受托人应当按照国家有关规定办理备案、清算、公告等手续。
列举情形之一 · 「有下列情形之一的，慈善信托终止：」
-/
def check_5f75e283cdf8_45 := review .alternative 6
theorem rule_5f75e283cdf8_45 (xs : List Item) :
    check_5f75e283cdf8_45 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_5f75e283cdf8_45 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_5f75e283cdf8_45 (List.replicate 6 .no) = .clear := by decide
example : check_5f75e283cdf8_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f75e283cdf8_45 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文
第七条　教育督导机构履行下列职责：
（一）统筹规划、组织实施教育督导工作，拟订教育督导、评估工作的实施方案和规章制度；
（二）对本级人民政府的有关部门和下级人民政府及其有关部门落实教育法律、法规、规章以及国家和省教育政策、工作部署情况进行督导；
（三）对《教育督导条例》规定的实施素质教育、教育投入的管理和使用、各级各类教育的协调发展等事项进行督导；
（四）对学校贯彻国家教育方针、坚持社会主义办学方向、进行社会主义核心价值观教育等情况进行督导；
（五）对教育工作中的重大问题进行调查研究，向本级人民政府或者上级教育督导机构提出意见和建议；
（六）参与教育先进单位的评审，对被督导学校主要负责人的奖惩、任免向有关部门提出建议；
（七）约谈被督导单位的负责人，并督促整改；
（八）法律、法规规定的其他职责。
分项义务 · 「教育督导机构履行下列职责：」
-/
def check_f565d27448f3_7 := review .obligation 8
theorem rule_f565d27448f3_7 (xs : List Item) :
    check_f565d27448f3_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f565d27448f3_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f565d27448f3_7 (List.replicate 8 .yes) = .clear := by decide
example : check_f565d27448f3_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_f565d27448f3_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文
第二条　本省行政区域内促进数字经济发展等相关活动，适用本条例。
本条例所称数字经济，是指以数据资源为关键要素，以现代信息网络为主要载体，以信息通信技术融合应用、全要素数字化转型为重要推动力，促进公平与效率更加统一的新经济形态。
地域和事项 · 「本省行政区域内促进数字经济发展等相关活动，适用本条例。」
-/
def domain_81e5af9cff7a_2 : Domain := ⟨"山东省", "", "促进数字经济发展等相关活动", false⟩
def check_81e5af9cff7a_2 := route domain_81e5af9cff7a_2
theorem rule_81e5af9cff7a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81e5af9cff7a_2 p c fact other = .included ↔ territory domain_81e5af9cff7a_2 p c ∧
    fact domain_81e5af9cff7a_2.subject = .yes ∧ (domain_81e5af9cff7a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81e5af9cff7a_2 p c fact other
example : check_81e5af9cff7a_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_81e5af9cff7a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81e5af9cff7a_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文
第二条　本省行政区域内文物的保护、研究、利用及其保障与监督等活动，适用本条例。
地域和事项 · 「本省行政区域内文物的保护、研究、利用及其保障与监督等活动，适用本条例。」
-/
def domain_bf4fbe9dcf81_2 : Domain := ⟨"山东省", "", "文物的保护、研究、利用及其保障与监督等活动", false⟩
def check_bf4fbe9dcf81_2 := route domain_bf4fbe9dcf81_2
theorem rule_bf4fbe9dcf81_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bf4fbe9dcf81_2 p c fact other = .included ↔ territory domain_bf4fbe9dcf81_2 p c ∧
    fact domain_bf4fbe9dcf81_2.subject = .yes ∧ (domain_bf4fbe9dcf81_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bf4fbe9dcf81_2 p c fact other
example : check_bf4fbe9dcf81_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_bf4fbe9dcf81_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bf4fbe9dcf81_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文
第二条　本省行政区域内的旅游综合协调、旅游规划和促进、旅游公共服务、旅游者的旅游活动、旅游经营者的经营活动以及相关的监督管理，适用本条例。
地域和事项 · 「本省行政区域内的旅游综合协调、旅游规划和促进、旅游公共服务、旅游者的旅游活动、旅游经营者的经营活动以及相关的监督管理，适用本条例。」
-/
def domain_09bd5585ebde_2 : Domain := ⟨"山东省", "", "的旅游综合协调、旅游规划和促进、旅游公共服务、旅游者的旅游活动、旅游经营者的经营活动以及相关的监督管理", false⟩
def check_09bd5585ebde_2 := route domain_09bd5585ebde_2
theorem rule_09bd5585ebde_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09bd5585ebde_2 p c fact other = .included ↔ territory domain_09bd5585ebde_2 p c ∧
    fact domain_09bd5585ebde_2.subject = .yes ∧ (domain_09bd5585ebde_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09bd5585ebde_2 p c fact other
example : check_09bd5585ebde_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_09bd5585ebde_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09bd5585ebde_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文
第十条　未成年人的父母或者其他监护人应当依法履行法律、行政法规规定的抚养、教育、保护等监护职责，不得有下列行为：
（一）虐待、遗弃、非法送养未成年人；
（二）放任、教唆或者利用未成年人实施违法犯罪行为；
（三）放任、唆使未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害；
（四）放任、唆使未成年人与社会上具有不良习性的人交往或者组织、参加实施不良行为的团伙；
（五）放任、唆使未成年人吸烟（含电子烟，下同）、饮酒、文身、赌博、流浪乞讨或者欺凌他人；
（六）放任未成年人旷课、逃学，或者放任、迫使应当接受义务教育的未成年人失学、辍学；
（七）放任未成年人沉迷网络、电子游戏，放任未成年人接触危害或者可能影响其身心健康的图书、报刊、电影、广播电视节目、音像制品、电子出版物和网络信息等；
（八）放任未成年人无故夜不归宿、离家出走；
（九）放任未成年人进入营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所；
（十）允许、迫使未成年人从事国家规定以外的劳动；
（十一）允许、迫使未成年人与他人结婚或者为未成年人订立婚约；
（十二）违法处分、侵吞未成年人的财产或者利用未成年人牟取不正当利益；
（十三）歧视女性未成年人、残疾未成年人、孤独症未成年人以及有违法犯罪行为的未成年人；
（十四）其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
分项禁止 · 「未成年人的父母或者其他监护人应当依法履行法律、行政法规规定的抚养、教育、保护等监护职责，不得有下列行为：」
-/
def check_bb709dcc5de3_10 := review .prohibition 14
theorem rule_bb709dcc5de3_10 (xs : List Item) :
    check_bb709dcc5de3_10 xs = .prohibited ↔ xs.length = 14 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 14 xs
example : check_bb709dcc5de3_10 (.yes :: List.replicate 13 .unknown) = .prohibited := by decide
example : check_bb709dcc5de3_10 (List.replicate 14 .no) = .clear := by decide
example : check_bb709dcc5de3_10 (List.replicate 14 .unknown) = .pending := by decide
example : check_bb709dcc5de3_10 (List.replicate 13 .yes) = .wrongCount := by decide

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文
第十九条　机动车排放检验机构应当遵守下列规定：
（一）按照省确定的排气污染检验方法、技术规范和排放标准进行检验，出具真实、准确的检验报告；
（二）检验设备经依法检定或者校准合格；
（三）向生态环境主管部门实时传送检验数据；
（四）按照国家规范建立并保存机动车排放检验检测原始记录和报告；
（五）不得从事机动车排气污染维修治理业务。
机动车排放检验机构应当公开检验资格、制度、程序、检验方法、污染物排放限值、收费标准、监督投诉电话，接受社会监督。
分项义务 · 「机动车排放检验机构应当遵守下列规定：」
-/
def check_8020718a9deb_19 := review .obligation 5
theorem rule_8020718a9deb_19 (xs : List Item) :
    check_8020718a9deb_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8020718a9deb_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8020718a9deb_19 (List.replicate 5 .yes) = .clear := by decide
example : check_8020718a9deb_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_8020718a9deb_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文
第二条　本条例适用于本省行政区域内农村村务公开工作。
地域和事项 · 「本条例适用于本省行政区域内农村村务公开工作。」
-/
def domain_73c4da83116c_2 : Domain := ⟨"山东省", "", "农村村务公开工作", false⟩
def check_73c4da83116c_2 := route domain_73c4da83116c_2
theorem rule_73c4da83116c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73c4da83116c_2 p c fact other = .included ↔ territory domain_73c4da83116c_2 p c ∧
    fact domain_73c4da83116c_2.subject = .yes ∧ (domain_73c4da83116c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73c4da83116c_2 p c fact other
example : check_73c4da83116c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_73c4da83116c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73c4da83116c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文
第二条　本省行政区域内的农业、工业、服务业以及社会事业等领域标准制定、实施及其监督和服务等活动，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内的农业、工业、服务业以及社会事业等领域标准制定、实施及其监督和服务等活动，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_9a2c971c9263_2 : Domain := ⟨"山东省", "", "的农业、工业、服务业以及社会事业等领域标准制定、实施及其监督和服务等活动", true⟩
def check_9a2c971c9263_2 := route domain_9a2c971c9263_2
theorem rule_9a2c971c9263_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9a2c971c9263_2 p c fact other = .included ↔ territory domain_9a2c971c9263_2 p c ∧
    fact domain_9a2c971c9263_2.subject = .yes ∧ (domain_9a2c971c9263_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9a2c971c9263_2 p c fact other
example : check_9a2c971c9263_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_9a2c971c9263_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9a2c971c9263_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_9a2c971c9263_2 "山东省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_9a2c971c9263_2 "山东省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文
第二条　本条例适用于本省行政区域内残疾预防、残疾人康复和相关监督保障等活动。
本条例所称残疾预防，是指针对各种致残因素，采取有效措施，避免个人心理、生理、人体结构上某种组织、功能的丧失或者异常，防止全部或者部分丧失正常参与社会活动的能力。
本条例所称残疾人康复，是指在残疾发生后综合运用医学、教育、职业、社会、心理和辅助器具等措施，帮助残疾人恢复或者补偿功能，减轻功能障碍，增强生活自理和社会参与能力。
地域和事项 · 「本条例适用于本省行政区域内残疾预防、残疾人康复和相关监督保障等活动。」
-/
def domain_3fb46c567450_2 : Domain := ⟨"山东省", "", "残疾预防、残疾人康复和相关监督保障等活动", false⟩
def check_3fb46c567450_2 := route domain_3fb46c567450_2
theorem rule_3fb46c567450_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fb46c567450_2 p c fact other = .included ↔ territory domain_3fb46c567450_2 p c ∧
    fact domain_3fb46c567450_2.subject = .yes ∧ (domain_3fb46c567450_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fb46c567450_2 p c fact other
example : check_3fb46c567450_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3fb46c567450_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fb46c567450_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文
第二条　本省行政区域内促进民族团结进步、保障少数民族合法权益、发展少数民族经济和社会事业等活动，适用本条例。
地域和事项 · 「本省行政区域内促进民族团结进步、保障少数民族合法权益、发展少数民族经济和社会事业等活动，适用本条例。」
-/
def domain_a9a5c0a9a0a5_2 : Domain := ⟨"山东省", "", "促进民族团结进步、保障少数民族合法权益、发展少数民族经济和社会事业等活动", false⟩
def check_a9a5c0a9a0a5_2 := route domain_a9a5c0a9a0a5_2
theorem rule_a9a5c0a9a0a5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a9a5c0a9a0a5_2 p c fact other = .included ↔ territory domain_a9a5c0a9a0a5_2 p c ∧
    fact domain_a9a5c0a9a0a5_2.subject = .yes ∧ (domain_a9a5c0a9a0a5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a9a5c0a9a0a5_2 p c fact other
example : check_a9a5c0a9a0a5_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a9a5c0a9a0a5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a9a5c0a9a0a5_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文
第二条　本省行政区域内的民用建筑节能及其相关监督管理活动，适用本条例。
地域和事项 · 「本省行政区域内的民用建筑节能及其相关监督管理活动，适用本条例。」
-/
def domain_0962f592862f_2 : Domain := ⟨"山东省", "", "的民用建筑节能及其相关监督管理活动", false⟩
def check_0962f592862f_2 := route domain_0962f592862f_2
theorem rule_0962f592862f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0962f592862f_2 p c fact other = .included ↔ territory domain_0962f592862f_2 p c ∧
    fact domain_0962f592862f_2.subject = .yes ∧ (domain_0962f592862f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0962f592862f_2 p c fact other
example : check_0962f592862f_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_0962f592862f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0962f592862f_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文
第二条　本省行政区域内气候资源保护、开发利用以及相关监督管理活动，适用本条例。
本条例所称气候资源，是指能被生产、生活、生态利用的太阳光照、热量、降水、云水、风、大气成分等自然物质和能量。
地域和事项 · 「本省行政区域内气候资源保护、开发利用以及相关监督管理活动，适用本条例。」
-/
def domain_a4432ed75afa_2 : Domain := ⟨"山东省", "", "气候资源保护、开发利用以及相关监督管理活动", false⟩
def check_a4432ed75afa_2 := route domain_a4432ed75afa_2
theorem rule_a4432ed75afa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a4432ed75afa_2 p c fact other = .included ↔ territory domain_a4432ed75afa_2 p c ∧
    fact domain_a4432ed75afa_2.subject = .yes ∧ (domain_a4432ed75afa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a4432ed75afa_2 p c fact other
example : check_a4432ed75afa_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_a4432ed75afa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a4432ed75afa_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文
第二条　本省行政区域内气象设施和气象探测环境保护、监督管理以及相关活动，适用本条例。
本条例所称气象设施，是指气象主管机构所属的气象探测设施、气象信息专用传输设施和大型气象专用技术装备等；气象探测环境，是指为避开各种干扰，保证气象探测设施准确获得气象探测信息所必需的最小距离构成的环境空间。
地域和事项 · 「本省行政区域内气象设施和气象探测环境保护、监督管理以及相关活动，适用本条例。」
-/
def domain_ccd185ade6df_2 : Domain := ⟨"山东省", "", "气象设施和气象探测环境保护、监督管理以及相关活动", false⟩
def check_ccd185ade6df_2 := route domain_ccd185ade6df_2
theorem rule_ccd185ade6df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccd185ade6df_2 p c fact other = .included ↔ territory domain_ccd185ade6df_2 p c ∧
    fact domain_ccd185ade6df_2.subject = .yes ∧ (domain_ccd185ade6df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccd185ade6df_2 p c fact other
example : check_ccd185ade6df_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ccd185ade6df_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccd185ade6df_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文
第二条　在本省行政区域内从事水土保持规划、水土流失预防和治理、监测和监督以及相关活动的，适用本条例。
本条例所称水土保持，是指对自然因素和人为活动造成水土流失所采取的预防和治理措施。
地域和事项 · 「在本省行政区域内从事水土保持规划、水土流失预防和治理、监测和监督以及相关活动的，适用本条例。」
-/
def domain_30cb59a90895_2 : Domain := ⟨"山东省", "", "从事水土保持规划、水土流失预防和治理、监测和监督以及相关活动的", false⟩
def check_30cb59a90895_2 := route domain_30cb59a90895_2
theorem rule_30cb59a90895_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30cb59a90895_2 p c fact other = .included ↔ territory domain_30cb59a90895_2 p c ∧
    fact domain_30cb59a90895_2.subject = .yes ∧ (domain_30cb59a90895_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30cb59a90895_2 p c fact other
example : check_30cb59a90895_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_30cb59a90895_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30cb59a90895_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第六十三条　在饮用水水源二级保护区内，除禁止本条例第六十二条规定的行为以外，禁止从事下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物集中贮存、处置设施、场所或者生活垃圾填埋场；
（四）设立装卸垃圾、粪便、油类和有毒物品的码头；
（五）围垦河道、滩地，或者在河道、水库等采石、采砂、取土、弃置砂石；
（六）法律、法规禁止的其他行为。
在饮用水水源二级保护区内已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源二级保护区内，除禁止本条例第六十二条规定的行为以外，禁止从事下列行为：」
-/
def check_8979e7549857_63 := review .prohibition 6
theorem rule_8979e7549857_63 (xs : List Item) :
    check_8979e7549857_63 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_8979e7549857_63 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_8979e7549857_63 (List.replicate 6 .no) = .clear := by decide
example : check_8979e7549857_63 (List.replicate 6 .unknown) = .pending := by decide
example : check_8979e7549857_63 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文
第六十四条　在饮用水水源一级保护区内，除禁止本条例第六十二条、第六十三条规定的行为以外，禁止从事下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）堆置和存放工业废渣、城乡垃圾、粪便或者其他废弃物；
（三）设置与供水需要无关的码头；
（四）建设畜禽养殖场；
（五）新增农业种植和经济林；
（六）从事畜禽养殖、网箱养殖、餐饮、旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（七）法律、法规禁止的其他行为。
在饮用水水源一级保护区内已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除禁止本条例第六十二条、第六十三条规定的行为以外，禁止从事下列行为：」
-/
def check_8979e7549857_64 := review .prohibition 7
theorem rule_8979e7549857_64 (xs : List Item) :
    check_8979e7549857_64 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_8979e7549857_64 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_8979e7549857_64 (List.replicate 7 .no) = .clear := by decide
example : check_8979e7549857_64 (List.replicate 7 .unknown) = .pending := by decide
example : check_8979e7549857_64 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文
第二条　在本省行政区域内从事航道、港口、渡口的规划、建设、管理和水路运输经营、船舶与船员管理、水路交通安全管理以及其他相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事航道、港口、渡口的规划、建设、管理和水路运输经营、船舶与船员管理、水路交通安全管理以及其他相关活动，适用本条例。」
-/
def domain_be691cf34257_2 : Domain := ⟨"山东省", "", "从事航道、港口、渡口的规划、建设、管理和水路运输经营、船舶与船员管理、水路交通安全管理以及其他相关活动", false⟩
def check_be691cf34257_2 := route domain_be691cf34257_2
theorem rule_be691cf34257_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_be691cf34257_2 p c fact other = .included ↔ territory domain_be691cf34257_2 p c ∧
    fact domain_be691cf34257_2.subject = .yes ∧ (domain_be691cf34257_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_be691cf34257_2 p c fact other
example : check_be691cf34257_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_be691cf34257_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_be691cf34257_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文
第二条　本省行政区域内货物运输车辆超限超载的治理活动，适用本条例。
本条例所称货物运输车辆超限超载，是指货物运输车辆的车货外廓尺寸、轴荷、总质量超过国家规定的标准或者超过公路、公路桥梁、公路隧道交通标志标明的限载、限高、限宽、限长标准。
地域和事项 · 「本省行政区域内货物运输车辆超限超载的治理活动，适用本条例。」
-/
def domain_766ff4c17d8e_2 : Domain := ⟨"山东省", "", "货物运输车辆超限超载的治理活动", false⟩
def check_766ff4c17d8e_2 := route domain_766ff4c17d8e_2
theorem rule_766ff4c17d8e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_766ff4c17d8e_2 p c fact other = .included ↔ territory domain_766ff4c17d8e_2 p c ∧
    fact domain_766ff4c17d8e_2.subject = .yes ∧ (domain_766ff4c17d8e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_766ff4c17d8e_2 p c fact other
example : check_766ff4c17d8e_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_766ff4c17d8e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_766ff4c17d8e_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文
第二条　本省行政区域内的法治宣传教育，适用本条例。
地域和事项 · 「本省行政区域内的法治宣传教育，适用本条例。」
-/
def domain_4a81bc7ce7e2_2 : Domain := ⟨"山东省", "", "的法治宣传教育", false⟩
def check_4a81bc7ce7e2_2 := route domain_4a81bc7ce7e2_2
theorem rule_4a81bc7ce7e2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a81bc7ce7e2_2 p c fact other = .included ↔ territory domain_4a81bc7ce7e2_2 p c ∧
    fact domain_4a81bc7ce7e2_2.subject = .yes ∧ (domain_4a81bc7ce7e2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a81bc7ce7e2_2 p c fact other
example : check_4a81bc7ce7e2_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a81bc7ce7e2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a81bc7ce7e2_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文
第九条　建设卫星导航定位基准站的，建设单位应当按照国家规定报国务院自然资源主管部门或者省自然资源主管部门备案。向省自然资源主管部门备案的，建设单位应当提交下列材料：
（一）备案表；
（二）建设、运行维护和服务方案；
（三）数据安全保障措施。
卫星导航定位基准站的建设、运行维护和服务，应当符合国家标准和保密规定，不得危害国家安全。
分项义务 · 「向省自然资源主管部门备案的，建设单位应当提交下列材料：」
-/
def check_c01ec17fe3ce_9 := review .obligation 3
theorem rule_c01ec17fe3ce_9 (xs : List Item) :
    check_c01ec17fe3ce_9 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c01ec17fe3ce_9 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c01ec17fe3ce_9 (List.replicate 3 .yes) = .clear := by decide
example : check_c01ec17fe3ce_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_c01ec17fe3ce_9 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文
第十一条　海上搜救中心在本级人民政府的领导下，具体履行下列职责：
（一）拟订海上搜寻救助应急预案和相关制度；
（二）组织开展海上搜寻救助应急值守；
（三）组织海上搜寻救助训练、演习和相关培训；
（四）指导社会搜寻救助力量能力建设；
（五）组织、协调、指挥海上搜寻救助行动；
（六）组织实施海上搜寻救助补偿和奖励；
（七）开展跨搜寻救助责任区域的工作协作；
（八）本级人民政府确定的其他职责。
海上搜救中心的日常工作由海事管理机构负责；没有海事管理机构的，由当地人民政府指定的部门负责。
分项义务 · 「海上搜救中心在本级人民政府的领导下，具体履行下列职责：」
-/
def check_b778c354ebb3_11 := review .obligation 8
theorem rule_b778c354ebb3_11 (xs : List Item) :
    check_b778c354ebb3_11 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b778c354ebb3_11 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b778c354ebb3_11 (List.replicate 8 .yes) = .clear := by decide
example : check_b778c354ebb3_11 (List.replicate 8 .unknown) = .pending := by decide
example : check_b778c354ebb3_11 (List.replicate 7 .no) = .wrongCount := by decide

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文
第四十条　商品房经营者应当遵守有关商品房销售的法律、法规，全面履行与消费者订立的商品房买卖合同。有下列情形之一，导致合同无效或者被撤销、解除的，经营者应当退还消费者已付全部购房款及其利息，并赔偿消费者因此受到的损失：
（一）故意隐瞒未取得商品房预售许可证的事实或者提供虚假的商品房预售许可证订立商品房买卖合同的；
（二）故意隐瞒所售房屋已经被抵押、查封、出卖或者为拆迁补偿安置房屋等禁止或者限制转让的事实订立商品房买卖合同的；
（三）订立商品房买卖合同后又将该房屋抵押或者出卖的；
（四）将未经竣工综合验收备案的商品房交付使用的；
（五）违反合同约定，迟延交付，经催告后在三个月的合理期限内仍未交付的；
（六）房屋主体结构质量经核验确属不合格或者因其他质量问题严重影响正常居住使用的；
（七）交付的房屋实际面积误差比绝对值超过百分之三的；
（八）由于经营者的原因导致未在合同约定期限内办理不动产权证书的。
有前款第一项至三项规定情形之一的，商品房经营者应当按照消费者的要求依法增加赔偿其受到的损失。
因商品房发生债权债务争议的，已交付购买商品房全部或者大部分款项的消费者，其房屋交付请求权或者购房款返还请求权依法受保护。
列举情形之一 · 「有下列情形之一，导致合同无效或者被撤销、解除的，经营者应当退还消费者已付全部购房款及其利息，并赔偿消费者因此受到的损失：」
-/
def check_4ff885f9e29d_40 := review .alternative 8
theorem rule_4ff885f9e29d_40 (xs : List Item) :
    check_4ff885f9e29d_40 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_4ff885f9e29d_40 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_4ff885f9e29d_40 (List.replicate 8 .no) = .clear := by decide
example : check_4ff885f9e29d_40 (List.replicate 8 .unknown) = .pending := by decide
example : check_4ff885f9e29d_40 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第二条　本省行政区域内的火灾预防、灭火救援、消防组织建设以及相关监督管理等工作，适用本条例。
地域和事项 · 「本省行政区域内的火灾预防、灭火救援、消防组织建设以及相关监督管理等工作，适用本条例。」
-/
def domain_ca9dd422bfcd_2 : Domain := ⟨"山东省", "", "的火灾预防、灭火救援、消防组织建设以及相关监督管理等工作", false⟩
def check_ca9dd422bfcd_2 := route domain_ca9dd422bfcd_2
theorem rule_ca9dd422bfcd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca9dd422bfcd_2 p c fact other = .included ↔ territory domain_ca9dd422bfcd_2 p c ∧
    fact domain_ca9dd422bfcd_2.subject = .yes ∧ (domain_ca9dd422bfcd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca9dd422bfcd_2 p c fact other
example : check_ca9dd422bfcd_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ca9dd422bfcd_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca9dd422bfcd_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第十一条　县级以上人民政府消防救援机构依法承担消防安全综合监督管理职能，履行下列职责：
（一）检查、督促单位落实消防安全责任制，依法确定消防安全重点单位；
（二）依法实施消防行政许可、监督检查、火灾调查、行政处罚、行政强制；
（三）承担火灾扑救和国家规定的应急救援任务；
（四）推广先进消防科学技术研究成果；
（五）开展消防业务指导、宣传教育和培训；
（六）开展消防调查研究和安全评价；
（七）法律、法规规定的其他职责。
开发区、工业园区、保税区、农业示范区、风景区等功能区内的消防救援机构，按照前款规定履行相应职责。
分项义务 · 「县级以上人民政府消防救援机构依法承担消防安全综合监督管理职能，履行下列职责：」
-/
def check_ca9dd422bfcd_11 := review .obligation 7
theorem rule_ca9dd422bfcd_11 (xs : List Item) :
    check_ca9dd422bfcd_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ca9dd422bfcd_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ca9dd422bfcd_11 (List.replicate 7 .yes) = .clear := by decide
example : check_ca9dd422bfcd_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_ca9dd422bfcd_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文
第二十六条　电动自行车、电动摩托车以及电力驱动三轮车、四轮车的使用者，应当遵守消防安全有关法律、法规等规定，不得有下列行为：
（一）在建筑物内的公共门厅、楼梯间、疏散通道、安全出口等公共区域停放或者充电；
（二）在不符合消防安全规定的建筑物架空层、地下车库、地下室以及非集中充电的室内停放或者充电；
（三）违反安全用电规定私拉电线和插座充电；
（四）携带电动自行车或者其蓄电池进入乘客电梯；
（五）携带电动自行车或者其蓄电池进入公共汽车、轨道交通等公共交通工具；
（六）其他违反消防安全法律、法规规定的行为。
对前款规定的区域或者场所，物业服务企业或者其他管理人应当在醒目位置设置相关警示标识。
分项禁止 · 「电动自行车、电动摩托车以及电力驱动三轮车、四轮车的使用者，应当遵守消防安全有关法律、法规等规定，不得有下列行为：」
-/
def check_ca9dd422bfcd_26 := review .prohibition 6
theorem rule_ca9dd422bfcd_26 (xs : List Item) :
    check_ca9dd422bfcd_26 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_ca9dd422bfcd_26 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_ca9dd422bfcd_26 (List.replicate 6 .no) = .clear := by decide
example : check_ca9dd422bfcd_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_ca9dd422bfcd_26 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第二条　本省行政区域内的涉案财物价格认定工作，适用本条例。法律、行政法规另有规定的，从其规定。
地域及另有规定 · 「本省行政区域内的涉案财物价格认定工作，适用本条例。法律、行政法规另有规定的，从其规定。」
-/
def domain_34e1f9b0d3fe_2 : Domain := ⟨"山东省", "", "的涉案财物价格认定工作", true⟩
def check_34e1f9b0d3fe_2 := route domain_34e1f9b0d3fe_2
theorem rule_34e1f9b0d3fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_34e1f9b0d3fe_2 p c fact other = .included ↔ territory domain_34e1f9b0d3fe_2 p c ∧
    fact domain_34e1f9b0d3fe_2.subject = .yes ∧ (domain_34e1f9b0d3fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_34e1f9b0d3fe_2 p c fact other
example : check_34e1f9b0d3fe_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_34e1f9b0d3fe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_34e1f9b0d3fe_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide
example : check_34e1f9b0d3fe_2 "山东省" "" (fun _ => .yes) .yes = .refer := by decide
example : check_34e1f9b0d3fe_2 "山东省" "" (fun _ => .yes) .unknown = .unconfirmed := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第九条　价格认定人员在涉案财物价格认定中有下列情形之一的，应当回避：
（一）是本案当事人或者其近亲属的；
（二）本人或者其近亲属与本案有利害关系的；
（三）与本案当事人有其他关系，可能影响价格认定公正的。
价格认定人员的回避，由价格认定机构负责人决定；价格认定机构负责人的回避，由价格主管部门负责人决定。
列举情形之一 · 「价格认定人员在涉案财物价格认定中有下列情形之一的，应当回避：」
-/
def check_34e1f9b0d3fe_9 := review .alternative 3
theorem rule_34e1f9b0d3fe_9 (xs : List Item) :
    check_34e1f9b0d3fe_9 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_34e1f9b0d3fe_9 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_34e1f9b0d3fe_9 (List.replicate 3 .no) = .clear := by decide
example : check_34e1f9b0d3fe_9 (List.replicate 3 .unknown) = .pending := by decide
example : check_34e1f9b0d3fe_9 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第十三条　价格认定提出机关提出价格认定协助申请，应当出具价格认定协助书，并提供相关资料。
价格认定协助书应当包括下列内容：
（一）价格认定目的；
（二）价格认定标的名称、规格、数量以及质量等基本情况；
（三）价格内涵、价格认定基准日；
（四）提供材料的名称、份数；
（五）价格认定提出机关名称、地址、联系人、联系方式和提出协助申请的日期；
（六）其他需要说明的事项。
价格认定协助书和相关材料应当加盖价格认定提出机关单位公章。
分项义务 · 「价格认定协助书应当包括下列内容：」
-/
def check_34e1f9b0d3fe_13 := review .obligation 6
theorem rule_34e1f9b0d3fe_13 (xs : List Item) :
    check_34e1f9b0d3fe_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_34e1f9b0d3fe_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_34e1f9b0d3fe_13 (List.replicate 6 .yes) = .clear := by decide
example : check_34e1f9b0d3fe_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_34e1f9b0d3fe_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第十五条　有下列情形之一的，价格认定机构应当书面通知价格认定提出机关补充相关材料：
（一）价格认定协助书内容不符合要求的；
（二）价格认定所需相关材料不齐全的；
（三）应当提供有效的真伪、质量、技术等鉴定或者检测报告而未提供的；
（四）提出涉案财物价格认定时，涉案财物已经灭失或者其状态与价格认定基准日相比发生较大变化，价格认定提出机关未确定其在价格认定基准日状态的。
价格认定提出机关补充相关材料后，价格认定机构应当按照有关规定及时受理。
列举情形之一 · 「有下列情形之一的，价格认定机构应当书面通知价格认定提出机关补充相关材料：」
-/
def check_34e1f9b0d3fe_15 := review .alternative 4
theorem rule_34e1f9b0d3fe_15 (xs : List Item) :
    check_34e1f9b0d3fe_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_34e1f9b0d3fe_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_34e1f9b0d3fe_15 (List.replicate 4 .no) = .clear := by decide
example : check_34e1f9b0d3fe_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_34e1f9b0d3fe_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文
第二十条　价格认定结论书应当载明下列内容：
（一）价格认定目的、内容、范围和基准日；
（二）价格认定的依据、过程以及方法；
（三）价格认定结论；
（四）价格认定限定条件；
（五）价格认定结论的复核申请期限；
（六）其他需要说明的问题。
价格认定结论书应当加盖价格认定机构公章。
分项义务 · 「价格认定结论书应当载明下列内容：」
-/
def check_34e1f9b0d3fe_20 := review .obligation 6
theorem rule_34e1f9b0d3fe_20 (xs : List Item) :
    check_34e1f9b0d3fe_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_34e1f9b0d3fe_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_34e1f9b0d3fe_20 (List.replicate 6 .yes) = .clear := by decide
example : check_34e1f9b0d3fe_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_34e1f9b0d3fe_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文
第二条　本省行政区域内湖泊的保护、管理和利用活动，适用本条例。
地域和事项 · 「本省行政区域内湖泊的保护、管理和利用活动，适用本条例。」
-/
def domain_b88a6d440bb4_2 : Domain := ⟨"山东省", "", "湖泊的保护、管理和利用活动", false⟩
def check_b88a6d440bb4_2 := route domain_b88a6d440bb4_2
theorem rule_b88a6d440bb4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b88a6d440bb4_2 p c fact other = .included ↔ territory domain_b88a6d440bb4_2 p c ∧
    fact domain_b88a6d440bb4_2.subject = .yes ∧ (domain_b88a6d440bb4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b88a6d440bb4_2 p c fact other
example : check_b88a6d440bb4_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b88a6d440bb4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b88a6d440bb4_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第二条　本省行政区域内燃气的规划、工程建设、经营、使用、设施保护和燃气燃烧器具的销售、安装与维修，以及相关的管理活动，适用本条例。
地域和事项 · 「本省行政区域内燃气的规划、工程建设、经营、使用、设施保护和燃气燃烧器具的销售、安装与维修，以及相关的管理活动，适用本条例。」
-/
def domain_ed4cfe40233d_2 : Domain := ⟨"山东省", "", "燃气的规划、工程建设、经营、使用、设施保护和燃气燃烧器具的销售、安装与维修，以及相关的管理活动", false⟩
def check_ed4cfe40233d_2 := route domain_ed4cfe40233d_2
theorem rule_ed4cfe40233d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed4cfe40233d_2 p c fact other = .included ↔ territory domain_ed4cfe40233d_2 p c ∧
    fact domain_ed4cfe40233d_2.subject = .yes ∧ (domain_ed4cfe40233d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed4cfe40233d_2 p c fact other
example : check_ed4cfe40233d_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_ed4cfe40233d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed4cfe40233d_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文
第二十八条　燃气用户应当配合燃气经营企业入户进行燃气安全检查，遵守安全用气规则，并不得实施下列行为：
（一）盗用燃气、损坏燃气设施；
（二）用燃气管道作为负重支架或者接地引线；
（三）从事危害室内燃气设施安全的装饰、装修活动；
（四）安装、使用明令淘汰的燃气燃烧器具；
（五）使用超期限未检验、检验不合格或者报废的钢瓶；　　（六）擅自拆卸、安装、改装燃气计量装置和燃气设施；
（七）加热、挤压、摔、砸燃气钢瓶或者在使用时倒卧燃气钢瓶；
（八）倾倒燃气钢瓶残液；
（九）擅自改换燃气钢瓶检验标志和漆色；
（十）在不具备安全使用条件的场所使用瓶装燃气；
（十一）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户应当配合燃气经营企业入户进行燃气安全检查，遵守安全用气规则，并不得实施下列行为：」
-/
def check_ed4cfe40233d_28 := review .prohibition 11
theorem rule_ed4cfe40233d_28 (xs : List Item) :
    check_ed4cfe40233d_28 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_ed4cfe40233d_28 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_ed4cfe40233d_28 (List.replicate 11 .no) = .clear := by decide
example : check_ed4cfe40233d_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_ed4cfe40233d_28 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三条　本条例适用于本省行政区域内物业的管理、使用、维护、服务及监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内物业的管理、使用、维护、服务及监督管理活动。」
-/
def domain_4a45af942e52_3 : Domain := ⟨"山东省", "", "物业的管理、使用、维护、服务及监督管理活动", false⟩
def check_4a45af942e52_3 := route domain_4a45af942e52_3
theorem rule_4a45af942e52_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a45af942e52_3 p c fact other = .included ↔ territory domain_4a45af942e52_3 p c ∧
    fact domain_4a45af942e52_3.subject = .yes ∧ (domain_4a45af942e52_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a45af942e52_3 p c fact other
example : check_4a45af942e52_3 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a45af942e52_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a45af942e52_3 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第十二条　物业服务用房的配置应当符合下列规定：
（一）建筑面积按照建设工程项目总建筑面积的千分之三至千分之五配置，最少不低于一百平方米；
（二）具备水、电、采光、通风等正常使用功能。
业主委员会办公用房从物业服务用房中调剂，其建筑面积不低于二十平方米。
物业服务用房由建设单位无偿提供，属于全体业主共有。
分项义务 · 「物业服务用房的配置应当符合下列规定：」
-/
def check_4a45af942e52_12 := review .obligation 2
theorem rule_4a45af942e52_12 (xs : List Item) :
    check_4a45af942e52_12 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_4a45af942e52_12 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_4a45af942e52_12 (List.replicate 2 .yes) = .clear := by decide
example : check_4a45af942e52_12 (List.replicate 2 .unknown) = .pending := by decide
example : check_4a45af942e52_12 (List.replicate 1 .no) = .wrongCount := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第二十八条　业主大会会议由业主委员会负责召集，每年至少召开一次。
有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约规定的其他情形。
业主委员会不履行召集义务的，经业主申请，由街道办事处、乡镇人民政府负责组织业主召开业主大会会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_4a45af942e52_28 := review .alternative 3
theorem rule_4a45af942e52_28 (xs : List Item) :
    check_4a45af942e52_28 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_4a45af942e52_28 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_4a45af942e52_28 (List.replicate 3 .no) = .clear := by decide
example : check_4a45af942e52_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_4a45af942e52_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第二十九条　业主委员会是业主大会的执行机构，业主委员会依照国家有关法律、法规和业主大会的授权开展活动。
业主委员会履行下列职责：
（一）召集并主持业主大会会议，报告物业管理的实施情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（三）执行业主大会的决议、决定；
（四）及时了解业主、物业使用人的意见和建议，督促业主按时交纳物业服务费，监督和协助物业服务人履行物业服务合同；
（五）监督管理规约的实施；
（六）业主大会赋予的其他职责。
分项义务 · 「业主委员会履行下列职责：」
-/
def check_4a45af942e52_29 := review .obligation 6
theorem rule_4a45af942e52_29 (xs : List Item) :
    check_4a45af942e52_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_4a45af942e52_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_4a45af942e52_29 (List.replicate 6 .yes) = .clear := by decide
example : check_4a45af942e52_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_4a45af942e52_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文
第三十六条　业主或者物业使用人使用物业应当遵守有关法律、法规和管理规约、临时管理规约的规定，不得有下列行为：
（一）损坏房屋承重结构等违反房屋装饰装修规定的行为；
（二）违章搭建建筑物和构筑物、私开门窗等违反规划规定的行为；
（三）侵占、损坏楼道、绿地等物业共用部位、共用设施设备等违反物业管理规定的行为；
（四）擅自改变房屋用途等违反房屋管理规定的行为；
（五）随意倾倒垃圾、杂物等违反市容环境卫生规定的行为；
（六）堆放易燃、易爆、剧毒、放射性物品，排放有毒、有害物质或者超过规定标准的噪声等违反环境保护规定的行为；
（七）占用消防通道等违反消防管理规定的行为；
（八）赌博、利用迷信活动危害社会、饲养动物干扰他人正常生活等违反治安管理规定的行为；
（九）从建筑物中抛掷物品的行为；
（十）法律、法规和管理规约、临时管理规约禁止的其他行为。
业主大会或者业主委员会发现有前款规定行为的，有权依照法律、法规以及管理规约，请求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；物业服务人发现有前款规定行为的，应当及时采取合理措施制止、向有关行政主管部门报告并协助处理。
分项禁止 · 「业主或者物业使用人使用物业应当遵守有关法律、法规和管理规约、临时管理规约的规定，不得有下列行为：」
-/
def check_4a45af942e52_36 := review .prohibition 10
theorem rule_4a45af942e52_36 (xs : List Item) :
    check_4a45af942e52_36 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_4a45af942e52_36 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_4a45af942e52_36 (List.replicate 10 .no) = .clear := by decide
example : check_4a45af942e52_36 (List.replicate 10 .unknown) = .pending := by decide
example : check_4a45af942e52_36 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文
第二条　在本省行政区域内实施特殊教育以及相关保障监督等活动，适用本条例。
本条例所称特殊教育，是指面向残疾儿童、青少年以及其他特殊需要儿童、青少年实施的教育。
地域和事项 · 「在本省行政区域内实施特殊教育以及相关保障监督等活动，适用本条例。」
-/
def domain_8055cd1bac91_2 : Domain := ⟨"山东省", "", "实施特殊教育以及相关保障监督等活动", false⟩
def check_8055cd1bac91_2 := route domain_8055cd1bac91_2
theorem rule_8055cd1bac91_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8055cd1bac91_2 p c fact other = .included ↔ territory domain_8055cd1bac91_2 p c ∧
    fact domain_8055cd1bac91_2.subject = .yes ∧ (domain_8055cd1bac91_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8055cd1bac91_2 p c fact other
example : check_8055cd1bac91_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_8055cd1bac91_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8055cd1bac91_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文
第二条　本条例适用于本省行政区域内生活垃圾的源头减量、投放、收集、运输、处理及其监督管理活动。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
居民装饰装修垃圾、废弃电器电子产品依照有关法律、法规进行管理。
地域和事项 · 「本条例适用于本省行政区域内生活垃圾的源头减量、投放、收集、运输、处理及其监督管理活动。」
-/
def domain_199caf521fb5_2 : Domain := ⟨"山东省", "", "生活垃圾的源头减量、投放、收集、运输、处理及其监督管理活动", false⟩
def check_199caf521fb5_2 := route domain_199caf521fb5_2
theorem rule_199caf521fb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_199caf521fb5_2 p c fact other = .included ↔ territory domain_199caf521fb5_2 p c ∧
    fact domain_199caf521fb5_2.subject = .yes ∧ (domain_199caf521fb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_199caf521fb5_2 p c fact other
example : check_199caf521fb5_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_199caf521fb5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_199caf521fb5_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文
第二十三条　生活垃圾收集、运输单位应当遵守下列规定：
（一）配备符合要求的专用车辆和人员，车辆应当密闭、整洁、完好、防渗漏，并标明生活垃圾类别标志；
（二）按照生活垃圾类别、数量、作业时间等要求，将生活垃圾运输至集中收集设施或者符合规定的转运设施，不得混装混运，不得随意倾倒、丢弃、遗撒、滴漏；
（三）及时清理作业场地、复位收集容器，保持生活垃圾收集、转运设施和周边环境干净整洁；
（四）建立生活垃圾分类收集、分类运输管理台账，记录生活垃圾的来源、种类、数量、去向等，并定期向生活垃圾主管部门报送相关信息。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_199caf521fb5_23 := review .obligation 4
theorem rule_199caf521fb5_23 (xs : List Item) :
    check_199caf521fb5_23 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_199caf521fb5_23 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_199caf521fb5_23 (List.replicate 4 .yes) = .clear := by decide
example : check_199caf521fb5_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_199caf521fb5_23 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文
第二十八条　生活垃圾处理单位应当遵守下列规定：
（一）按照国家相关标准规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等；
（二）配备符合要求的生活垃圾分类处理设施、设备，并保持正常运转；
（三）建立处理台账，记录生活垃圾的种类、数量、运输单位等，并定期向生活垃圾主管部门报送相关信息；
（四）按照国家有关规定安装使用监测设备，并与所在地生态环境主管部门监测设备联网，实时监测污染物的排放情况，将污染物排放数据实时公开。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_199caf521fb5_28 := review .obligation 4
theorem rule_199caf521fb5_28 (xs : List Item) :
    check_199caf521fb5_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_199caf521fb5_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_199caf521fb5_28 (List.replicate 4 .yes) = .clear := by decide
example : check_199caf521fb5_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_199caf521fb5_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文
第十二条　任何单位和个人不得从事下列危害发电设施、变电设施、电力交易设施的行为：
（一）扰乱发电、变电、电力交易场所生产和工作秩序；
（二）利用发电、变电场所修建建筑物、构筑物，堆放易燃易爆等危险物品；
（三）影响电力专用铁路、公路、桥梁、码头的使用；
（四）破坏输水、输油、供热、冲灰管道（沟）、水井、电厂灰坝、水库、泵站等设施；
（五）在电厂灰坝、水库大坝上挖掘、取土，修建建筑物、构筑物或者种植农作物；
（六）在用于水力发电的水库、电力专用码头内，进入距水工建筑物三百米区域和火力发电循环水入口和出口划定区域游泳、划船以及从事捕捞、养殖等作业；
（七）其他危害发电设施、变电设施、电力交易设施及其辅助设施的行为。
分项禁止 · 「任何单位和个人不得从事下列危害发电设施、变电设施、电力交易设施的行为：」
-/
def check_eb386d22c9e8_12 := review .prohibition 7
theorem rule_eb386d22c9e8_12 (xs : List Item) :
    check_eb386d22c9e8_12 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_eb386d22c9e8_12 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_eb386d22c9e8_12 (List.replicate 7 .no) = .clear := by decide
example : check_eb386d22c9e8_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_eb386d22c9e8_12 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文
第二条　本条例适用于本省行政区域内的知识产权创造、运用、保护、管理、服务等活动。
本条例所称知识产权，是指权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本条例适用于本省行政区域内的知识产权创造、运用、保护、管理、服务等活动。」
-/
def domain_b7e696fad17c_2 : Domain := ⟨"山东省", "", "的知识产权创造、运用、保护、管理、服务等活动", false⟩
def check_b7e696fad17c_2 := route domain_b7e696fad17c_2
theorem rule_b7e696fad17c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7e696fad17c_2 p c fact other = .included ↔ territory domain_b7e696fad17c_2 p c ∧
    fact domain_b7e696fad17c_2.subject = .yes ∧ (domain_b7e696fad17c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7e696fad17c_2 p c fact other
example : check_b7e696fad17c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b7e696fad17c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7e696fad17c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文
第四十条　县级以上人民政府有关部门对本行政区域内的管道保护工作履行下列职责：
（一）公安机关指导、监督管道企业内部治安保卫工作，维护管道企业周边、管道沿线、管道建设中的治安秩序，依法查处非法占有、破坏管道和盗窃、哄抢管道输送的石油、天然气以及其他危害管道安全的违法犯罪行为；
（二）应急管理部门负责管道建设项目安全审查工作，组织管道生产安全事故的调查处理，监督事故查处和责任追究落实情况；
（三）市场监督管理部门依法做好压力管道设计、管道元件制造、管道安装单位资质的行政许可，对压力管道元件制造和管道安装、使用过程中的法定检验进行监督检查；
（四）住房城乡建设部门应当加强管道周边建设项目的审批和日常监督管理，依法查处管道周边的违法建设、施工行为；
（五）自然资源部门负责管道临时用地和建设用地的审批工作，依法查处管道周边违法采矿、采砂和改变土地使用性质等行为；
（六）林业部门依法做好管道建设使用林地的审核审批，指导管道上方深根植物的鉴别和清理工作，规范管道保护范围内的植树造林活动；
（七）水利部门依法对在河道管理范围内管道工程跨河、穿河、跨堤、穿堤方案的河（洪）道防洪评价报告组织技术评审，提出有关防洪安全要求的保护措施；依法查处河道管理范围内危害管道安全的违法采砂等行为；
（八）生态环境部门指导、监督做好管道建设项目的环境影响评价，协调做好管道重大突发环境事件的调查处理，依法查处管道周边的环境违法行为；
（九）交通运输、通信、铁路、电力、民航等部门和单位，应当制定并落实本行业建设项目与管道相遇的保护措施，保障管道安全运行。
分项义务 · 「县级以上人民政府有关部门对本行政区域内的管道保护工作履行下列职责：」
-/
def check_f8adb0b432aa_40 := review .obligation 9
theorem rule_f8adb0b432aa_40 (xs : List Item) :
    check_f8adb0b432aa_40 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_f8adb0b432aa_40 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_f8adb0b432aa_40 (List.replicate 9 .yes) = .clear := by decide
example : check_f8adb0b432aa_40 (List.replicate 9 .unknown) = .pending := by decide
example : check_f8adb0b432aa_40 (List.replicate 8 .no) = .wrongCount := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第二条　本省行政区域内社会信用信息采集归集和披露、信用激励和惩戒、信用主体权益保护、信用服务行业规范发展等活动，适用本条例。
本条例所称社会信用,是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），履行法定义务或者约定义务的行为和状态。
本条例所称社会信用信息，是指用以识别、分析、判断信用主体履行法定义务或者约定义务的客观数据和资料。
地域和事项 · 「本省行政区域内社会信用信息采集归集和披露、信用激励和惩戒、信用主体权益保护、信用服务行业规范发展等活动，适用本条例。」
-/
def domain_f9a29fdd18d4_2 : Domain := ⟨"山东省", "", "社会信用信息采集归集和披露、信用激励和惩戒、信用主体权益保护、信用服务行业规范发展等活动", false⟩
def check_f9a29fdd18d4_2 := route domain_f9a29fdd18d4_2
theorem rule_f9a29fdd18d4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9a29fdd18d4_2 p c fact other = .included ↔ territory domain_f9a29fdd18d4_2 p c ∧
    fact domain_f9a29fdd18d4_2.subject = .yes ∧ (domain_f9a29fdd18d4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9a29fdd18d4_2 p c fact other
example : check_f9a29fdd18d4_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_f9a29fdd18d4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9a29fdd18d4_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文
第二十四条　公共信用信息机构和公共信用信息提供单位、市场信用信息采集单位及其工作人员，不得实施下列行为：
（一）虚构、篡改、违规删除社会信用信息；
（二）泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息；
（三）未经信用主体授权擅自将非公开的社会信用信息提供给第三方使用；
（四）法律、行政法规禁止的其他行为。
分项禁止 · 「公共信用信息机构和公共信用信息提供单位、市场信用信息采集单位及其工作人员，不得实施下列行为：」
-/
def check_f9a29fdd18d4_24 := review .prohibition 4
theorem rule_f9a29fdd18d4_24 (xs : List Item) :
    check_f9a29fdd18d4_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_f9a29fdd18d4_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_f9a29fdd18d4_24 (List.replicate 4 .no) = .clear := by decide
example : check_f9a29fdd18d4_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_f9a29fdd18d4_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文
第二条　本省行政区域内的机关、团体、企业事业单位、民办非企业单位、基层群众性自治组织以及其他组织和个人开展社会科学普及活动，适用本条例。
地域和事项 · 「本省行政区域内的机关、团体、企业事业单位、民办非企业单位、基层群众性自治组织以及其他组织和个人开展社会科学普及活动，适用本条例。」
-/
def domain_43925676c8d7_2 : Domain := ⟨"山东省", "", "的机关、团体、企业事业单位、民办非企业单位、基层群众性自治组织以及其他组织和个人开展社会科学普及活动", false⟩
def check_43925676c8d7_2 := route domain_43925676c8d7_2
theorem rule_43925676c8d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43925676c8d7_2 p c fact other = .included ↔ territory domain_43925676c8d7_2 p c ∧
    fact domain_43925676c8d7_2.subject = .yes ∧ (domain_43925676c8d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43925676c8d7_2 p c fact other
example : check_43925676c8d7_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_43925676c8d7_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43925676c8d7_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文
第二条　本省行政区域内对社区矫正对象的监督管理、教育帮扶以及对社区矫正工作的保障与监督等，适用本条例。
本条例所称社区矫正对象，包括被判处管制、宣告缓刑、假释和暂予监外执行的罪犯。
地域和事项 · 「本省行政区域内对社区矫正对象的监督管理、教育帮扶以及对社区矫正工作的保障与监督等，适用本条例。」
-/
def domain_510e976a94a3_2 : Domain := ⟨"山东省", "", "对社区矫正对象的监督管理、教育帮扶以及对社区矫正工作的保障与监督等", false⟩
def check_510e976a94a3_2 := route domain_510e976a94a3_2
theorem rule_510e976a94a3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_510e976a94a3_2 p c fact other = .included ↔ territory domain_510e976a94a3_2 p c ∧
    fact domain_510e976a94a3_2.subject = .yes ∧ (domain_510e976a94a3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_510e976a94a3_2 p c fact other
example : check_510e976a94a3_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_510e976a94a3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_510e976a94a3_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文
第十五条　除教学、科研机构因教学、科研需要外，购置、使用超声诊断仪应当具备下列条件：
（一）取得《医疗机构执业许可证》或者《计划生育技术服务机构执业许可证》；
（二）诊断科目设有超声诊断项目；
（三）超声诊断人员应当具有执业医师或者执业助理医师资格。
医疗保健机构、计划生育技术服务机构购置、使用超声诊断仪必须分别向所在地县级人民政府卫生、人口和计划生育行政部门备案。
分项义务 · 「除教学、科研机构因教学、科研需要外，购置、使用超声诊断仪应当具备下列条件：」
-/
def check_5dbd15b1fc65_15 := review .obligation 3
theorem rule_5dbd15b1fc65_15 (xs : List Item) :
    check_5dbd15b1fc65_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5dbd15b1fc65_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5dbd15b1fc65_15 (List.replicate 3 .yes) = .clear := by decide
example : check_5dbd15b1fc65_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_5dbd15b1fc65_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第二条　本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒措施和禁毒工作保障等，适用本条例。
本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、氯胺酮（K粉）、吗啡、大麻、可卡因以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
地域和事项 · 「本省行政区域内的禁毒宣传教育、毒品和制毒物品管制、戒毒措施和禁毒工作保障等，适用本条例。」
-/
def domain_6858842852fa_2 : Domain := ⟨"山东省", "", "的禁毒宣传教育、毒品和制毒物品管制、戒毒措施和禁毒工作保障等", false⟩
def check_6858842852fa_2 := route domain_6858842852fa_2
theorem rule_6858842852fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6858842852fa_2 p c fact other = .included ↔ territory domain_6858842852fa_2 p c ∧
    fact domain_6858842852fa_2.subject = .yes ∧ (domain_6858842852fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6858842852fa_2 p c fact other
example : check_6858842852fa_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_6858842852fa_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6858842852fa_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文
第六条　县级以上人民政府设立禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：
  （一）制定禁毒工作规划、计划和工作措施；
（二）组织实施禁毒法律、法规和规章，并对实施情况进行检查；
（三）建立健全毒情监测评估、药物滥用预警和毒情通报机制，定期发布毒情形势和变化动态；
（四）建立禁毒工作述职讲评制度；
（五）协调解决禁毒工作中的重大问题；
（六）执行上级人民政府、禁毒委员会和本级人民政府的禁毒工作部署，定期向上级禁毒委员会和本级人民政府汇报禁毒工作；
（七）建立禁毒工作考评制度，对下一级禁毒委员会、本级人民政府有关部门和单位禁毒工作情况进行督促、考核。
禁毒委员会办公室承担禁毒委员会的日常工作。
分项义务 · 「县级以上人民政府设立禁毒委员会，负责组织、协调、指导本行政区域禁毒工作，履行下列职责：」
-/
def check_6858842852fa_6 := review .obligation 7
theorem rule_6858842852fa_6 (xs : List Item) :
    check_6858842852fa_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6858842852fa_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6858842852fa_6 (List.replicate 7 .yes) = .clear := by decide
example : check_6858842852fa_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_6858842852fa_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第二条　在本省行政区域内从事种质资源保护与利用，品种选育、审定与登记，以及种子生产经营和监督管理等活动，适用本条例。
本条例所称种子，是指农作物和林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等。
地域和事项 · 「在本省行政区域内从事种质资源保护与利用，品种选育、审定与登记，以及种子生产经营和监督管理等活动，适用本条例。」
-/
def domain_d9e5e12fe0d8_2 : Domain := ⟨"山东省", "", "从事种质资源保护与利用，品种选育、审定与登记，以及种子生产经营和监督管理等活动", false⟩
def check_d9e5e12fe0d8_2 := route domain_d9e5e12fe0d8_2
theorem rule_d9e5e12fe0d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9e5e12fe0d8_2 p c fact other = .included ↔ territory domain_d9e5e12fe0d8_2 p c ∧
    fact domain_d9e5e12fe0d8_2.subject = .yes ∧ (domain_d9e5e12fe0d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9e5e12fe0d8_2 p c fact other
example : check_d9e5e12fe0d8_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_d9e5e12fe0d8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9e5e12fe0d8_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文
第二十七条　主要农作物品种有下列情形之一的，不得发布广告、推广、销售：
（一）未通过品种审定的；
（二）通过审定但不在适宜种植区域内的；
（三）已经撤销审定或者撤销引种备案的。
应当审定的林木品种未经审定通过的，不得作为良种发布广告、推广、销售，但生产确需使用的，应当经林木品种审定委员会认定。
列举情形之一 · 「主要农作物品种有下列情形之一的，不得发布广告、推广、销售：」
-/
def check_d9e5e12fe0d8_27 := review .alternative 3
theorem rule_d9e5e12fe0d8_27 (xs : List Item) :
    check_d9e5e12fe0d8_27 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d9e5e12fe0d8_27 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d9e5e12fe0d8_27 (List.replicate 3 .no) = .clear := by decide
example : check_d9e5e12fe0d8_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_d9e5e12fe0d8_27 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文
第二条　本条例适用于本省行政区域内科学技术协会的组织建设、工作开展以及相关服务保障等活动。
本条例所称科学技术协会，包括省、设区的市和县（市、区）科学技术协会。
地域和事项 · 「本条例适用于本省行政区域内科学技术协会的组织建设、工作开展以及相关服务保障等活动。」
-/
def domain_cdb8732df41e_2 : Domain := ⟨"山东省", "", "科学技术协会的组织建设、工作开展以及相关服务保障等活动", false⟩
def check_cdb8732df41e_2 := route domain_cdb8732df41e_2
theorem rule_cdb8732df41e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cdb8732df41e_2 p c fact other = .included ↔ territory domain_cdb8732df41e_2 p c ∧
    fact domain_cdb8732df41e_2.subject = .yes ∧ (domain_cdb8732df41e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cdb8732df41e_2 p c fact other
example : check_cdb8732df41e_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_cdb8732df41e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cdb8732df41e_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文
第二条　本条例适用于本省行政区域内普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。
地域和事项 · 「本条例适用于本省行政区域内普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动。」
-/
def domain_26cb8dfb4534_2 : Domain := ⟨"山东省", "", "普及科学技术知识、倡导科学方法、传播科学思想、弘扬科学精神的活动", false⟩
def check_26cb8dfb4534_2 := route domain_26cb8dfb4534_2
theorem rule_26cb8dfb4534_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_26cb8dfb4534_2 p c fact other = .included ↔ territory domain_26cb8dfb4534_2 p c ∧
    fact domain_26cb8dfb4534_2.subject = .yes ∧ (domain_26cb8dfb4534_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_26cb8dfb4534_2 p c fact other
example : check_26cb8dfb4534_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_26cb8dfb4534_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_26cb8dfb4534_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文
第二条　在本省行政区域内从事基础研究、应用研究、成果转化、科学技术人才队伍建设等与科学技术进步有关的活动，适用本条例。
地域和事项 · 「在本省行政区域内从事基础研究、应用研究、成果转化、科学技术人才队伍建设等与科学技术进步有关的活动，适用本条例。」
-/
def domain_4b91f803c4ce_2 : Domain := ⟨"山东省", "", "从事基础研究、应用研究、成果转化、科学技术人才队伍建设等与科学技术进步有关的活动", false⟩
def check_4b91f803c4ce_2 := route domain_4b91f803c4ce_2
theorem rule_4b91f803c4ce_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b91f803c4ce_2 p c fact other = .included ↔ territory domain_4b91f803c4ce_2 p c ∧
    fact domain_4b91f803c4ce_2.subject = .yes ∧ (domain_4b91f803c4ce_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b91f803c4ce_2 p c fact other
example : check_4b91f803c4ce_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4b91f803c4ce_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b91f803c4ce_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文
第二条　在本省行政区域内从事税收服务、税收协助、信息共享、监督保障等税收保障活动，适用本条例。
地域和事项 · 「在本省行政区域内从事税收服务、税收协助、信息共享、监督保障等税收保障活动，适用本条例。」
-/
def domain_9dc624140249_2 : Domain := ⟨"山东省", "", "从事税收服务、税收协助、信息共享、监督保障等税收保障活动", false⟩
def check_9dc624140249_2 := route domain_9dc624140249_2
theorem rule_9dc624140249_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9dc624140249_2 p c fact other = .included ↔ territory domain_9dc624140249_2 p c ∧
    fact domain_9dc624140249_2.subject = .yes ∧ (domain_9dc624140249_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9dc624140249_2 p c fact other
example : check_9dc624140249_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_9dc624140249_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9dc624140249_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文
第二条　本省行政区域内各类突发事件应急保障体系建设的规划编制与实施、组织与人员保障、物资与资金保障、科技与信息保障、运输与通信保障、社会秩序保障等活动，适用本条例。
本条例所称突发事件，是指突然发生，造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的自然灾害、事故灾难、公共卫生事件和社会安全事件。
本条例所称应急保障，是指为了保证突发事件应对工作的需要和应急管理措施的实施，对突发事件应对所需各种资源进行的规划、储备、调配、使用以及相关的管理、服务等活动。
地域和事项 · 「本省行政区域内各类突发事件应急保障体系建设的规划编制与实施、组织与人员保障、物资与资金保障、科技与信息保障、运输与通信保障、社会秩序保障等活动，适用本条例。」
-/
def domain_b3e14f148fa0_2 : Domain := ⟨"山东省", "", "各类突发事件应急保障体系建设的规划编制与实施、组织与人员保障、物资与资金保障、科技与信息保障、运输与通信保障、社会秩序保障等活动", false⟩
def check_b3e14f148fa0_2 := route domain_b3e14f148fa0_2
theorem rule_b3e14f148fa0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b3e14f148fa0_2 p c fact other = .included ↔ territory domain_b3e14f148fa0_2 p c ∧
    fact domain_b3e14f148fa0_2.subject = .yes ∧ (domain_b3e14f148fa0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b3e14f148fa0_2 p c fact other
example : check_b3e14f148fa0_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b3e14f148fa0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b3e14f148fa0_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文
第二条　本省行政区域内粮食生产、储备、流通、加工、应急、节约、监督管理等粮食安全保障活动，适用本条例。
地域和事项 · 「本省行政区域内粮食生产、储备、流通、加工、应急、节约、监督管理等粮食安全保障活动，适用本条例。」
-/
def domain_3d89f5a2f877_2 : Domain := ⟨"山东省", "", "粮食生产、储备、流通、加工、应急、节约、监督管理等粮食安全保障活动", false⟩
def check_3d89f5a2f877_2 := route domain_3d89f5a2f877_2
theorem rule_3d89f5a2f877_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3d89f5a2f877_2 p c fact other = .included ↔ territory domain_3d89f5a2f877_2 p c ∧
    fact domain_3d89f5a2f877_2.subject = .yes ∧ (domain_3d89f5a2f877_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3d89f5a2f877_2 p c fact other
example : check_3d89f5a2f877_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3d89f5a2f877_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3d89f5a2f877_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文
第三十二条　有下列情形之一的，经本级人民政府批准，可以动用本级政府粮食储备：
（一）发生重大自然灾害等突发事件，需要动用政府粮食储备应急的；
（二）本行政区域粮食市场供给明显紧张或者价格出现异常波动的；
（三）县级以上人民政府认为需要动用的其他情形。
上级人民政府可以根据粮食调控和应急需要，指令下级人民政府动用、调用政府粮食储备。
列举情形之一 · 「有下列情形之一的，经本级人民政府批准，可以动用本级政府粮食储备：」
-/
def check_3d89f5a2f877_32 := review .alternative 3
theorem rule_3d89f5a2f877_32 (xs : List Item) :
    check_3d89f5a2f877_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_3d89f5a2f877_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_3d89f5a2f877_32 (List.replicate 3 .no) = .clear := by decide
example : check_3d89f5a2f877_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_3d89f5a2f877_32 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文
第二条　本省行政区域内公民心理健康维护和增进、精神障碍预防和治疗、精神障碍患者康复、严重精神障碍服务管理等活动，适用本条例。
地域和事项 · 「本省行政区域内公民心理健康维护和增进、精神障碍预防和治疗、精神障碍患者康复、严重精神障碍服务管理等活动，适用本条例。」
-/
def domain_2ea357cf28ea_2 : Domain := ⟨"山东省", "", "公民心理健康维护和增进、精神障碍预防和治疗、精神障碍患者康复、严重精神障碍服务管理等活动", false⟩
def check_2ea357cf28ea_2 := route domain_2ea357cf28ea_2
theorem rule_2ea357cf28ea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ea357cf28ea_2 p c fact other = .included ↔ territory domain_2ea357cf28ea_2 p c ∧
    fact domain_2ea357cf28ea_2.subject = .yes ∧ (domain_2ea357cf28ea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ea357cf28ea_2 p c fact other
example : check_2ea357cf28ea_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_2ea357cf28ea_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ea357cf28ea_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文
第二条　本条例适用于本省行政区域内的红十字会工作以及其他相关活动。
本条例所称红十字会，是在县级以上行政区域建立的中国红十字会地方组织，是从事人道主义工作的社会救助团体。
地域和事项 · 「本条例适用于本省行政区域内的红十字会工作以及其他相关活动。」
-/
def domain_4a2b9f1a077d_2 : Domain := ⟨"山东省", "", "的红十字会工作以及其他相关活动", false⟩
def check_4a2b9f1a077d_2 := route domain_4a2b9f1a077d_2
theorem rule_4a2b9f1a077d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4a2b9f1a077d_2 p c fact other = .included ↔ territory domain_4a2b9f1a077d_2 p c ∧
    fact domain_4a2b9f1a077d_2.subject = .yes ∧ (domain_4a2b9f1a077d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4a2b9f1a077d_2 p c fact other
example : check_4a2b9f1a077d_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_4a2b9f1a077d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4a2b9f1a077d_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第二条　本省行政区域内红色文化的保护管理和传承弘扬，适用本条例。
本条例所称红色文化，是指五四运动以来，中国共产党把马克思主义基本原理同中国具体实际相结合，领导团结中国各族人民在革命、建设、改革过程中形成的具有历史价值、教育意义、纪念意义的物质财富和精神财富的总和。
地域和事项 · 「本省行政区域内红色文化的保护管理和传承弘扬，适用本条例。」
-/
def domain_da4d6a09815e_2 : Domain := ⟨"山东省", "", "红色文化的保护管理和传承弘扬", false⟩
def check_da4d6a09815e_2 := route domain_da4d6a09815e_2
theorem rule_da4d6a09815e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_da4d6a09815e_2 p c fact other = .included ↔ territory domain_da4d6a09815e_2 p c ∧
    fact domain_da4d6a09815e_2.subject = .yes ∧ (domain_da4d6a09815e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_da4d6a09815e_2 p c fact other
example : check_da4d6a09815e_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_da4d6a09815e_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_da4d6a09815e_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文
第二十三条　红色文化遗存保护责任人应当履行下列职责：
（一）制定工作方案，进行日常巡查、保养、维护；
（二）制定安全预案，采取防火、防盗、防损毁等安全措施；
（三）发现重大险情或者隐患，立即向有关部门报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修保养、宣传教育等工作；
（五）法律、法规规定的其他保护责任。
分项义务 · 「红色文化遗存保护责任人应当履行下列职责：」
-/
def check_da4d6a09815e_23 := review .obligation 5
theorem rule_da4d6a09815e_23 (xs : List Item) :
    check_da4d6a09815e_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_da4d6a09815e_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_da4d6a09815e_23 (List.replicate 5 .yes) = .clear := by decide
example : check_da4d6a09815e_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_da4d6a09815e_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文
第二条　本条例适用于本省行政区域内绿色低碳高质量发展促进以及相关活动。
地域和事项 · 「本条例适用于本省行政区域内绿色低碳高质量发展促进以及相关活动。」
-/
def domain_74e2876335f4_2 : Domain := ⟨"山东省", "", "绿色低碳高质量发展促进以及相关活动", false⟩
def check_74e2876335f4_2 := route domain_74e2876335f4_2
theorem rule_74e2876335f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_74e2876335f4_2 p c fact other = .included ↔ territory domain_74e2876335f4_2 p c ∧
    fact domain_74e2876335f4_2.subject = .yes ∧ (domain_74e2876335f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_74e2876335f4_2 p c fact other
example : check_74e2876335f4_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_74e2876335f4_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_74e2876335f4_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文
第二条　本省行政区域内老年人的家庭赡养与扶养、社会保障与服务、社会优待、宜居环境建设、参与社会发展等权益保障，适用本条例。
地域和事项 · 「本省行政区域内老年人的家庭赡养与扶养、社会保障与服务、社会优待、宜居环境建设、参与社会发展等权益保障，适用本条例。」
-/
def domain_e3e16226b9ab_2 : Domain := ⟨"山东省", "", "老年人的家庭赡养与扶养、社会保障与服务、社会优待、宜居环境建设、参与社会发展等权益保障", false⟩
def check_e3e16226b9ab_2 := route domain_e3e16226b9ab_2
theorem rule_e3e16226b9ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e3e16226b9ab_2 p c fact other = .included ↔ territory domain_e3e16226b9ab_2 p c ∧
    fact domain_e3e16226b9ab_2.subject = .yes ∧ (domain_e3e16226b9ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e3e16226b9ab_2 p c fact other
example : check_e3e16226b9ab_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_e3e16226b9ab_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e3e16226b9ab_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文
第二条　在本省行政区域内从事老年教育以及相关服务管理等活动，适用本条例。
本条例所称老年教育，是指以老年人为对象，为满足老年人终身学习需求所开展的教育活动。
本条例所称老年教育机构，是指由政府、企业事业单位、社会组织或者公民个人举办的，从事老年教育活动的机构。
地域和事项 · 「在本省行政区域内从事老年教育以及相关服务管理等活动，适用本条例。」
-/
def domain_eee2441a15a0_2 : Domain := ⟨"山东省", "", "从事老年教育以及相关服务管理等活动", false⟩
def check_eee2441a15a0_2 := route domain_eee2441a15a0_2
theorem rule_eee2441a15a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eee2441a15a0_2 p c fact other = .included ↔ territory domain_eee2441a15a0_2 p c ∧
    fact domain_eee2441a15a0_2.subject = .yes ∧ (domain_eee2441a15a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eee2441a15a0_2 p c fact other
example : check_eee2441a15a0_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_eee2441a15a0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eee2441a15a0_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文
第二条　本条例适用于本省行政区域内有职业危害作业（以下简称有害作业）的企业、事业单位和个体经济组织（以下统称用人单位）以及与之形成劳动关系从事有害作业的劳动者。
地域和事项 · 「本条例适用于本省行政区域内有职业危害作业（以下简称有害作业）的企业、事业单位和个体经济组织（以下统称用人单位）以及与之形成劳动关系从事有害作业的劳动者。」
-/
def domain_35c975c35eb8_2 : Domain := ⟨"山东省", "", "有职业危害作业（以下简称有害作业）的企业、事业单位和个体经济组织（以下统称用人单位）以及与之形成劳动关系从事有害作业的劳动者", false⟩
def check_35c975c35eb8_2 := route domain_35c975c35eb8_2
theorem rule_35c975c35eb8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_35c975c35eb8_2 p c fact other = .included ↔ territory domain_35c975c35eb8_2 p c ∧
    fact domain_35c975c35eb8_2.subject = .yes ∧ (domain_35c975c35eb8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_35c975c35eb8_2 p c fact other
example : check_35c975c35eb8_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_35c975c35eb8_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_35c975c35eb8_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文
第三条　在本省行政区域内从事胶东调水工程管理、水质保护、水量调配、监督保障等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事胶东调水工程管理、水质保护、水量调配、监督保障等活动，适用本条例。」
-/
def domain_9575b7730ced_3 : Domain := ⟨"山东省", "", "从事胶东调水工程管理、水质保护、水量调配、监督保障等活动", false⟩
def check_9575b7730ced_3 := route domain_9575b7730ced_3
theorem rule_9575b7730ced_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9575b7730ced_3 p c fact other = .included ↔ territory domain_9575b7730ced_3 p c ∧
    fact domain_9575b7730ced_3.subject = .yes ∧ (domain_9575b7730ced_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_9575b7730ced_3 p c fact other
example : check_9575b7730ced_3 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_9575b7730ced_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9575b7730ced_3 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文
第四十一条　节能主管部门和其他有关部门进行节能监督检查，不得实施下列行为：
（一）干扰监督检查对象的合法生产经营活动；
（二）泄露监督检查对象的商业秘密；
（三）向监督检查对象收取费用或者谋取其他非法利益。
分项禁止 · 「节能主管部门和其他有关部门进行节能监督检查，不得实施下列行为：」
-/
def check_62624f09fc8b_41 := review .prohibition 3
theorem rule_62624f09fc8b_41 (xs : List Item) :
    check_62624f09fc8b_41 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_62624f09fc8b_41 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_62624f09fc8b_41 (List.replicate 3 .no) = .clear := by decide
example : check_62624f09fc8b_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_62624f09fc8b_41 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文
第二条　本省行政区域内的行政事业性收费及其监督管理活动，适用本条例。
本条例所称行政事业性收费，是指国家机关、事业单位、代行政府职能的社会团体以及其他组织根据法律、法规有关规定，依照规定程序批准，在实施社会公共管理、提供特定公共服务过程中，向特定对象收取的费用。
地域和事项 · 「本省行政区域内的行政事业性收费及其监督管理活动，适用本条例。」
-/
def domain_31db93e940da_2 : Domain := ⟨"山东省", "", "的行政事业性收费及其监督管理活动", false⟩
def check_31db93e940da_2 := route domain_31db93e940da_2
theorem rule_31db93e940da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_31db93e940da_2 p c fact other = .included ↔ territory domain_31db93e940da_2 p c ∧
    fact domain_31db93e940da_2.subject = .yes ∧ (domain_31db93e940da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_31db93e940da_2 p c fact other
example : check_31db93e940da_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_31db93e940da_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_31db93e940da_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第三十一条　行政执法机关的行政执法文书有下列情形之一的，由行政执法监督机关责令其补正或者改正：
（一）未说明事实、依据或者理由，当事人、利害关系人没有异议的；
（二）文字表述错误或者计算错误的；
（三）未载明决定作出日期的；
（四）需要补正或者改正的其他情形。
行政执法机关作出补正或者改正，应当采用书面方式。
列举情形之一 · 「行政执法机关的行政执法文书有下列情形之一的，由行政执法监督机关责令其补正或者改正：」
-/
def check_127d0f78f220_31 := review .alternative 4
theorem rule_127d0f78f220_31 (xs : List Item) :
    check_127d0f78f220_31 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_127d0f78f220_31 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_127d0f78f220_31 (List.replicate 4 .no) = .clear := by decide
example : check_127d0f78f220_31 (List.replicate 4 .unknown) = .pending := by decide
example : check_127d0f78f220_31 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第三十二条　行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关予以撤销：
（一）主要事实不清、证据不足的；
（二）适用依据错误的；
（三）违反法定程序，但是可以补正或者改正的除外；
（四）超越或者滥用职权的；
（五）行政执法行为明显不当的；
（六）法律、法规、规章规定的其他应当撤销的情形。
行政执法行为被撤销的，行政执法机关可以依法重新作出行政执法行为。
列举情形之一 · 「行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关予以撤销：」
-/
def check_127d0f78f220_32 := review .alternative 6
theorem rule_127d0f78f220_32 (xs : List Item) :
    check_127d0f78f220_32 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_127d0f78f220_32 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_127d0f78f220_32 (List.replicate 6 .no) = .clear := by decide
example : check_127d0f78f220_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_127d0f78f220_32 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第三十三条　行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关确认违法：
（一）不履行法定职责，但是责令其履行已没有意义的；
（二）行政执法行为违法，但是不具有可撤销内容的；
（三）行政执法行为违法，但是撤销可能对公民、法人和其他组织或者社会公共利益造成重大损害的；
（四）法律、法规、规章规定确认违法的其他情形。
前款规定的行政执法行为不予撤销的，行政执法机关应当自行采取补救措施。
列举情形之一 · 「行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关确认违法：」
-/
def check_127d0f78f220_33 := review .alternative 4
theorem rule_127d0f78f220_33 (xs : List Item) :
    check_127d0f78f220_33 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_127d0f78f220_33 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_127d0f78f220_33 (List.replicate 4 .no) = .clear := by decide
example : check_127d0f78f220_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_127d0f78f220_33 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文
第三十四条　行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关确认无效：
（一）行政执法机关没有法定依据作出的；
（二）行政执法决定未加盖本行政执法机关有效印章的；
（三）行政执法决定不具有可执行内容的；
（四）法律、法规、规章规定确认无效的其他情形。
无效的行政执法行为，自始不发生法律效力。
列举情形之一 · 「行政执法机关的行政执法行为有下列情形之一的，由行政执法监督机关确认无效：」
-/
def check_127d0f78f220_34 := review .alternative 4
theorem rule_127d0f78f220_34 (xs : List Item) :
    check_127d0f78f220_34 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_127d0f78f220_34 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_127d0f78f220_34 (List.replicate 4 .no) = .clear := by decide
example : check_127d0f78f220_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_127d0f78f220_34 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文
第二条　在本省行政区域内从事规划的生态环境影响评价与审查、规划实施后的跟踪评价以及其他相关管理活动，适用本条例。
地域和事项 · 「在本省行政区域内从事规划的生态环境影响评价与审查、规划实施后的跟踪评价以及其他相关管理活动，适用本条例。」
-/
def domain_93c4d81f64b3_2 : Domain := ⟨"山东省", "", "从事规划的生态环境影响评价与审查、规划实施后的跟踪评价以及其他相关管理活动", false⟩
def check_93c4d81f64b3_2 := route domain_93c4d81f64b3_2
theorem rule_93c4d81f64b3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_93c4d81f64b3_2 p c fact other = .included ↔ territory domain_93c4d81f64b3_2 p c ∧
    fact domain_93c4d81f64b3_2.subject = .yes ∧ (domain_93c4d81f64b3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_93c4d81f64b3_2 p c fact other
example : check_93c4d81f64b3_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_93c4d81f64b3_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_93c4d81f64b3_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文
第十三条　生态环境影响报告书除包括本条例第十二条规定的内容外，还应当包括生态环境影响评价结论。生态环境影响评价结论主要包括规划草案的环境合理性与可行性、预防或者减轻不良生态环境影响的对策和措施的合理性与有效性、规划草案的调整建议等内容。
预防或者减轻不良生态环境影响的对策和措施应当包括下列内容：
（一）现有生态环境问题解决方案，规划区域整体性污染治理、生态修复与建设、生态补偿等生态环境保护方案，以及与周边区域开展联防联控等对策、措施；
（二）规划区域资源能源可持续开发利用、环境质量改善等目标、指标性管控要求；
（三）从空间布局约束、污染物排放管控、环境风险防控、资源开发利用等方面，以清单方式列出产业园区或者其他区域的生态环境准入要求，并按照有关规定制定跟踪监测计划。
分项义务 · 「预防或者减轻不良生态环境影响的对策和措施应当包括下列内容：」
-/
def check_93c4d81f64b3_13 := review .obligation 3
theorem rule_93c4d81f64b3_13 (xs : List Item) :
    check_93c4d81f64b3_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_93c4d81f64b3_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_93c4d81f64b3_13 (List.replicate 3 .yes) = .clear := by decide
example : check_93c4d81f64b3_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_93c4d81f64b3_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文
第十二条　制造、修理计量器具不得实施下列行为：
（一）制造国家明令淘汰的计量器具；
（二）以假充真、以次充好、使用残次零配件制造或者修理计量器具；
（三）为计量器具增加作弊装置或者作弊功能；
（四）伪造或者冒用厂名、厂址。
分项禁止 · 「制造、修理计量器具不得实施下列行为：」
-/
def check_aa7b921a7565_12 := review .prohibition 4
theorem rule_aa7b921a7565_12 (xs : List Item) :
    check_aa7b921a7565_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_aa7b921a7565_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_aa7b921a7565_12 (List.replicate 4 .no) = .clear := by decide
example : check_aa7b921a7565_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_aa7b921a7565_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第二十六条　被监督主体在接受监督检查中，应当履行下列义务：
（一）签收监督检查通知书、监督检查结论、处理和处罚决定书等监督检查文书；
（二）真实、完整、及时提供与监督检查有关的资料；
（三）如实提供有关情况，回答财政监督人员提出的询问；
（四）在财政检查工作底稿及有关证明材料上签字或者盖章；
（五）法律、法规规定的其他义务。
分项义务 · 「被监督主体在接受监督检查中，应当履行下列义务：」
-/
def check_cd437c1825a7_26 := review .obligation 5
theorem rule_cd437c1825a7_26 (xs : List Item) :
    check_cd437c1825a7_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cd437c1825a7_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cd437c1825a7_26 (List.replicate 5 .yes) = .clear := by decide
example : check_cd437c1825a7_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_cd437c1825a7_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文
第二十八条　被监督主体有下列情形之一的，应当从轻或者减轻处罚：
（一）主动自查并及时纠正的；
（二）对查出的问题及时纠正的；
（三）其他依法从轻或者减轻处罚的。
财政违法行为轻微并及时纠正，没有造成危害后果的，不予处罚。
列举情形之一 · 「被监督主体有下列情形之一的，应当从轻或者减轻处罚：」
-/
def check_cd437c1825a7_28 := review .alternative 3
theorem rule_cd437c1825a7_28 (xs : List Item) :
    check_cd437c1825a7_28 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_cd437c1825a7_28 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_cd437c1825a7_28 (List.replicate 3 .no) = .clear := by decide
example : check_cd437c1825a7_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_cd437c1825a7_28 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文
第二条　本省行政区域内退役军人接收安置、教育培训、就业创业、抚恤优待、褒扬激励以及服务管理等工作，适用本条例。
本条例所称退役军人，是指从中国人民解放军依法退出现役的军官、军士和义务兵等人员。
地域和事项 · 「本省行政区域内退役军人接收安置、教育培训、就业创业、抚恤优待、褒扬激励以及服务管理等工作，适用本条例。」
-/
def domain_264d51e8f2ad_2 : Domain := ⟨"山东省", "", "退役军人接收安置、教育培训、就业创业、抚恤优待、褒扬激励以及服务管理等工作", false⟩
def check_264d51e8f2ad_2 := route domain_264d51e8f2ad_2
theorem rule_264d51e8f2ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_264d51e8f2ad_2 p c fact other = .included ↔ territory domain_264d51e8f2ad_2 p c ∧
    fact domain_264d51e8f2ad_2.subject = .yes ∧ (domain_264d51e8f2ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_264d51e8f2ad_2 p c fact other
example : check_264d51e8f2ad_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_264d51e8f2ad_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_264d51e8f2ad_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第二十三条　通信基础设施建设过程中，任何单位和个人不得实施下列行为：
（一）阻挠建设单位进出建设场所；
（二）破坏或者封堵施工现场、道路，故意中断施工电源、水源；
（三）擅自移动或者损坏施工现场的通信设备、线路、配套设施及相关器材；
（四）法律、法规、规章规定的其他禁止行为。
分项禁止 · 「通信基础设施建设过程中，任何单位和个人不得实施下列行为：」
-/
def check_4df7a8190f50_23 := review .prohibition 4
theorem rule_4df7a8190f50_23 (xs : List Item) :
    check_4df7a8190f50_23 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_4df7a8190f50_23 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_4df7a8190f50_23 (List.replicate 4 .no) = .clear := by decide
example : check_4df7a8190f50_23 (List.replicate 4 .unknown) = .pending := by decide
example : check_4df7a8190f50_23 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文
第四十条　任何单位和个人不得实施下列行为：
（一）盗窃、损毁、哄抢、侵占通信基础设施；
（二）擅自切断或者中断通信基础设施的电源线、电源；
（三）擅自接入通信基础设施的供电系统取电；
（四）涂改、移动、拆除、遮挡或者损毁通信基础设施警示标识；
（五）阻挠、妨碍电信业务经营者对通信基础设施进行维护或者维修；
（六）其他危害通信基础设施安全的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_4df7a8190f50_40 := review .prohibition 6
theorem rule_4df7a8190f50_40 (xs : List Item) :
    check_4df7a8190f50_40 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_4df7a8190f50_40 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_4df7a8190f50_40 (List.replicate 6 .no) = .clear := by decide
example : check_4df7a8190f50_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_4df7a8190f50_40 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文
第二条　在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。
本条例所称道路运输经营包括道路班车客运、包车客运、旅游客运、城市公共交通客运、出租汽车客运等客运经营（以下简称客运经营）和道路货物运输经营（以下简称货运经营）；道路运输相关业务包括道路运输站（场）经营、机动车维修经营和机动车驾驶员培训等经营业务。
地域和事项 · 「在本省行政区域内从事道路运输经营、道路运输相关业务和道路运输管理活动，适用本条例。」
-/
def domain_9086c9792e3b_2 : Domain := ⟨"山东省", "", "从事道路运输经营、道路运输相关业务和道路运输管理活动", false⟩
def check_9086c9792e3b_2 := route domain_9086c9792e3b_2
theorem rule_9086c9792e3b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9086c9792e3b_2 p c fact other = .included ↔ territory domain_9086c9792e3b_2 p c ∧
    fact domain_9086c9792e3b_2.subject = .yes ∧ (domain_9086c9792e3b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9086c9792e3b_2 p c fact other
example : check_9086c9792e3b_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_9086c9792e3b_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9086c9792e3b_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文
第十二条　办理遗体捐献手续需要填写遗体捐献登记表。遗体捐献登记表应当载明下列事项：
（一）捐献人的姓名、性别、年龄、工作单位或者居住地的居（村）民委员会名称及联系方式；
（二）捐献遗体的用途或者捐献部分遗体的名称及其用途；
（三）捐献执行人的姓名、联系方式；
（四）捐献遗体的接受单位；
（五）遗体利用后的火化及处理；
（六）其他事项。
捐献人可以在遗体捐献登记表上注明保密和有关的其他事项；捐献人在登记时没有注明保护个人隐私的，登记机构和接受单位应当为其保守秘密。
遗体捐献登记结束后，由登记机构向捐献人颁发捐献卡。
分项义务 · 「遗体捐献登记表应当载明下列事项：」
-/
def check_f5adfa62d31a_12 := review .obligation 6
theorem rule_f5adfa62d31a_12 (xs : List Item) :
    check_f5adfa62d31a_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f5adfa62d31a_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f5adfa62d31a_12 (List.replicate 6 .yes) = .clear := by decide
example : check_f5adfa62d31a_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_f5adfa62d31a_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第二条　本省行政区域内铁路的安全及其相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内铁路的安全及其相关管理活动，适用本条例。」
-/
def domain_643007594580_2 : Domain := ⟨"山东省", "", "铁路的安全及其相关管理活动", false⟩
def check_643007594580_2 := route domain_643007594580_2
theorem rule_643007594580_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_643007594580_2 p c fact other = .included ↔ territory domain_643007594580_2 p c ∧
    fact domain_643007594580_2.subject = .yes ∧ (domain_643007594580_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_643007594580_2 p c fact other
example : check_643007594580_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_643007594580_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_643007594580_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文
第二十六条　任何单位和个人不得实施下列危害铁路电气化设施、设备的行为：
（一）向铁路电气化设施、设备抛掷物品；
（二）在铁路电气化线路导线两侧各五百米范围内升放风筝、气球、孔明灯等低空飘浮物体；
（三）攀爬铁路供电杆塔、支柱，或者在杆塔、支柱上架设其他设施、设备；
（四）在铁路供电杆塔、支柱、拉线周围二十米范围内取土、打桩、钻探或者倾倒有害化学物品；
（五）利用铁路供电杆塔、拉线作起重牵引地锚；
（六）在铁路供电杆塔、拉线上栓牲畜、悬挂物品，或者拆卸杆塔、拉线上的器材；
（七）法律、法规规定的其他禁止行为。
任何单位和个人不得在铁路电气化线路导线两侧各五百米范围内升放无人机；确因现场勘查、施工作业等需要升放无人机的，应当征得铁路运输企业同意，并采取必要的安全防范措施。法律、法规另有规定的，依照其规定执行。
分项禁止 · 「任何单位和个人不得实施下列危害铁路电气化设施、设备的行为：」
-/
def check_643007594580_26 := review .prohibition 7
theorem rule_643007594580_26 (xs : List Item) :
    check_643007594580_26 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_643007594580_26 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_643007594580_26 (List.replicate 7 .no) = .clear := by decide
example : check_643007594580_26 (List.replicate 7 .unknown) = .pending := by decide
example : check_643007594580_26 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文
第二条　本省行政区域内有关防震减灾的活动，适用本条例。
地域和事项 · 「本省行政区域内有关防震减灾的活动，适用本条例。」
-/
def domain_b9015641e74c_2 : Domain := ⟨"山东省", "", "有关防震减灾的活动", false⟩
def check_b9015641e74c_2 := route domain_b9015641e74c_2
theorem rule_b9015641e74c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b9015641e74c_2 p c fact other = .included ↔ territory domain_b9015641e74c_2 p c ∧
    fact domain_b9015641e74c_2.subject = .yes ∧ (domain_b9015641e74c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b9015641e74c_2 p c fact other
example : check_b9015641e74c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_b9015641e74c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b9015641e74c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文
第二条　本省行政区域内院前急救及其保障、监督管理等活动，适用本条例。
本条例所称院前急救，包括院前医疗急救和社会公众现场救护。院前医疗急救，是指院前医疗急救机构按照统一指挥调度，在急危重症患者送达医疗机构救治前开展的现场抢救、转运途中紧急救治、医疗监护以及与院内急诊交接等医疗活动。社会公众现场救护，是指社会公众自愿对急危重症患者实施的现场看护、急救等活动。
院前医疗急救机构包括承担院前医疗急救任务的急救（指挥）中心、纳入院前医疗急救网络的医疗机构（以下统称急救网络医院）、急救站点和本条例规定的其他医疗机构。
地域和事项 · 「本省行政区域内院前急救及其保障、监督管理等活动，适用本条例。」
-/
def domain_3e6fad004101_2 : Domain := ⟨"山东省", "", "院前急救及其保障、监督管理等活动", false⟩
def check_3e6fad004101_2 := route domain_3e6fad004101_2
theorem rule_3e6fad004101_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3e6fad004101_2 p c fact other = .included ↔ territory domain_3e6fad004101_2 p c ∧
    fact domain_3e6fad004101_2.subject = .yes ∧ (domain_3e6fad004101_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3e6fad004101_2 p c fact other
example : check_3e6fad004101_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_3e6fad004101_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3e6fad004101_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文
第七条　保税港区管委会履行下列职责：
（一）组织编制保税港区总体规划，并按法定程序报经批准；
（二）制定保税港区经济发展规划和年度计划并组织实施；
（三）根据国家和省有关产业政策，组织编制产业发展目录，统筹产业布局，对投资项目实施管理；
（四）管理保税港区的发展改革、科技、财政、建设、交通运输、人力资源和社会保障、环境保护、商务和安全生产等工作；
（五）根据省和所在市人民政府授权或者接受有关部门的委托，负责土地、规划等方面的管理工作；
（六）协调配合海关、检验检疫、边防检查、海事、外汇管理以及工商行政管理、税务、质量技术监督等有关部门的工作；
（七）省和所在市人民政府赋予的其他行政管理职责。
分项义务 · 「保税港区管委会履行下列职责：」
-/
def check_39e54b726faf_7 := review .obligation 7
theorem rule_39e54b726faf_7 (xs : List Item) :
    check_39e54b726faf_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_39e54b726faf_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_39e54b726faf_7 (List.replicate 7 .yes) = .clear := by decide
example : check_39e54b726faf_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_39e54b726faf_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文
第二条　本省行政区域内非物质文化遗产的保护、保存，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护、保存，适用本条例。」
-/
def domain_362e5db5185c_2 : Domain := ⟨"山东省", "", "非物质文化遗产的保护、保存", false⟩
def check_362e5db5185c_2 := route domain_362e5db5185c_2
theorem rule_362e5db5185c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_362e5db5185c_2 p c fact other = .included ↔ territory domain_362e5db5185c_2 p c ∧
    fact domain_362e5db5185c_2.subject = .yes ∧ (domain_362e5db5185c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_362e5db5185c_2 p c fact other
example : check_362e5db5185c_2 "山东省" "" (fun _ => .yes) .no = .included := by decide
example : check_362e5db5185c_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_362e5db5185c_2 "山东省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文
第五条　各级人民政府应当履行下列职责：
（一）制定预防未成年人犯罪工作规划和年度实施计划；
（二）组织有关部门开展预防未成年人犯罪工作；
（三）为预防未成年人犯罪工作提供政策支持和经费保障，将相关经费纳入本级财政预算；
（四）对预防未成年人犯罪法律法规的实施情况和相关工作规划、年度实施计划的执行情况进行检查；
（五）组织开展预防未成年人犯罪宣传教育，总结、推广预防未成年人犯罪工作的经验；
（六）其他预防未成年人犯罪工作职责。
公安、教育、司法行政、民政、财政、人力资源社会保障、文化和旅游、商务、市场监督管理、网信、卫生健康、新闻出版、电影、广播电视、通信管理等有关部门，人民检察院、人民法院，按照各自职责做好预防未成年人犯罪工作。
居民委员会、村民委员会在街道办事处、乡镇人民政府的指导下做好预防未成年人犯罪工作。
分项义务 · 「各级人民政府应当履行下列职责：」
-/
def check_0384efc776c0_5 := review .obligation 6
theorem rule_0384efc776c0_5 (xs : List Item) :
    check_0384efc776c0_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_0384efc776c0_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_0384efc776c0_5 (List.replicate 6 .yes) = .clear := by decide
example : check_0384efc776c0_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_0384efc776c0_5 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
