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

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文
第七条　宗教活动场所实行民主管理。
管理组织一般由本场所宗教教职人员或者符合本宗教规定的主持宗教活动的其他人员和信教公民代表等人员组成，其成员应当具备下列条件：
（一）热爱祖国，拥护中国共产党的领导和社会主义制度；
（二）遵守宪法、法律、法规；
（三）遵守本宗教的教规教仪和宗教活动场所制订的各项规章制度；
（四）具有一定的宗教学识和组织管理能力；
（五）热心承担宗教活动场所的事务。
管理组织成员在相应宗教团体的业务指导下经民主协商推选产生，并报该场所的登记管理机关备案。
分项义务 · 「管理组织一般由本场所宗教教职人员或者符合本宗教规定的主持宗教活动的其他人员和信教公民代表等人员组成，其成员应当具备下列条件：」
-/
def check_6703b884312d_7 := review .obligation 5
theorem rule_6703b884312d_7 (xs : List Item) :
    check_6703b884312d_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6703b884312d_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6703b884312d_7 (List.replicate 5 .yes) = .clear := by decide
example : check_6703b884312d_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_6703b884312d_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文
第十二条　国土空间规划应当充分考虑河道的防洪、生态等需要。河道的整治与建设，应当符合下列要求：
（一）服从流域、防洪、抗旱等规划，符合国家、省、市规定的防洪标准、通航标准和其他有关技术要求；
（二）涉及生态保护红线、自然保护地、水生生物重要栖息地水域，应当经科学论证，并依法办理相关手续；
（三）涉及水源地、排污口、航道、渔业等管理活动的，应当征求生态环境、交通运输、农业农村等部门的意见；
（四）河道清淤应当合理选用清淤方式，规范淤泥处置，推进淤泥的减量化、无害化处理和资源化利用；
（五）河道堤岸整治应当保障防洪安全，优先采用生态治理方式；
（六）注重河道历史传承与水生态保护，确保河道安全、河势稳定、行洪和航运通畅；
（七）河道整治情况应当及时向社会公布。
规划与建设有河道的城市新区，应当结合城市国土空间规划和防洪规划的要求，制定防御洪水、水资源调度等方案，满足防洪泄洪、居民用水等需求。
分项义务 · 「河道的整治与建设，应当符合下列要求：」
-/
def check_69225fb6b000_12 := review .obligation 7
theorem rule_69225fb6b000_12 (xs : List Item) :
    check_69225fb6b000_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_69225fb6b000_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_69225fb6b000_12 (List.replicate 7 .yes) = .clear := by decide
example : check_69225fb6b000_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_69225fb6b000_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第二条　本条例适用于本市行政区域内的专利保护和促进工作。
地域和事项 · 「本条例适用于本市行政区域内的专利保护和促进工作。」
-/
def domain_44591fc634ca_2 : Domain := ⟨"四川省", "成都市", "的专利保护和促进工作", false⟩
def check_44591fc634ca_2 := route domain_44591fc634ca_2
theorem rule_44591fc634ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_44591fc634ca_2 p c fact other = .included ↔ territory domain_44591fc634ca_2 p c ∧
    fact domain_44591fc634ca_2.subject = .yes ∧ (domain_44591fc634ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_44591fc634ca_2 p c fact other
example : check_44591fc634ca_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_44591fc634ca_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_44591fc634ca_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文
第二十一条　从事专利代理、专利评估等专利服务的中介机构应当具备国家规定的相应资质，并依法办理注册登记手续。
从事专利服务的中介机构及其工作人员应当遵守法律、法规和规章，独立、客观、公正地开展专利中介服务，加强行业自律，不得从事下列行为：
（一）出具虚假报告；
（二）泄露或者剽窃委托人的发明创造内容；
（三）与当事人串通牟取非法利益；
（四）以欺骗、贿赂等不正当手段招揽业务；
（五）其他损害专利权人、利害关系人或者社会公共利益的行为。
分项禁止 · 「从事专利服务的中介机构及其工作人员应当遵守法律、法规和规章，独立、客观、公正地开展专利中介服务，加强行业自律，不得从事下列行为：」
-/
def check_44591fc634ca_21 := review .prohibition 5
theorem rule_44591fc634ca_21 (xs : List Item) :
    check_44591fc634ca_21 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_44591fc634ca_21 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_44591fc634ca_21 (List.replicate 5 .no) = .clear := by decide
example : check_44591fc634ca_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_44591fc634ca_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
本条例所称营商环境，是指市场主体在市场经济活动中所涉及的体制机制性因素和条件，包括市场环境、政务环境、法治环境等方面。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_aafa900937ca_2 : Domain := ⟨"四川省", "成都市", "的优化营商环境工作", false⟩
def check_aafa900937ca_2 := route domain_aafa900937ca_2
theorem rule_aafa900937ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aafa900937ca_2 p c fact other = .included ↔ territory domain_aafa900937ca_2 p c ∧
    fact domain_aafa900937ca_2.subject = .yes ∧ (domain_aafa900937ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aafa900937ca_2 p c fact other
example : check_aafa900937ca_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_aafa900937ca_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aafa900937ca_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文
第十九条　商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：
（一）未按规定向社会公开开设企业账户的服务标准、资费标准和办理时限；
（二）向市场主体违规收取服务费用；
（三）在授信中对民营企业和中小微企业设置歧视性规定或者限制性条件；
（四）设置其他不合理的限制条件。
政府性融资担保机构的担保费率以及各类政府性投融资平台收取的费用应当符合国家、四川省、本市的有关规定。
分项禁止 · 「商业银行等金融机构应当依法开展金融服务，规范收费行为，接受社会监督，不得实施下列行为：」
-/
def check_aafa900937ca_19 := review .prohibition 4
theorem rule_aafa900937ca_19 (xs : List Item) :
    check_aafa900937ca_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_aafa900937ca_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_aafa900937ca_19 (List.replicate 4 .no) = .clear := by decide
example : check_aafa900937ca_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_aafa900937ca_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文
第二条　本条例适用于本市行政区域内会展业的促进、服务和规范等活动。
地域和事项 · 「本条例适用于本市行政区域内会展业的促进、服务和规范等活动。」
-/
def domain_4043a63a668d_2 : Domain := ⟨"四川省", "成都市", "会展业的促进、服务和规范等活动", false⟩
def check_4043a63a668d_2 := route domain_4043a63a668d_2
theorem rule_4043a63a668d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4043a63a668d_2 p c fact other = .included ↔ territory domain_4043a63a668d_2 p c ∧
    fact domain_4043a63a668d_2.subject = .yes ∧ (domain_4043a63a668d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4043a63a668d_2 p c fact other
example : check_4043a63a668d_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_4043a63a668d_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4043a63a668d_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第九条　用于出租的住房应当符合下列规定：
（一）符合建筑、消防、燃气、室内装饰装修、环保、卫生等方面的法律、法规、规章和强制性标准，不得危及人身安全和健康；
（二）具备供水、供电等必要居住条件；
（三）以原始设计的房间为最小出租单位，不得隔断室内空间出租，不得按床位出租；
（四）起居室（厅）不得单独出租，厨房、卫生间、阳台、过道、地下室、储藏室、车库以及其他非居住空间，不得单独出租用于居住；
（五）租赁住房单间租住人数上限和人均最低租住面积，应当符合市人民政府规定的标准；
（六）法律、法规的其他规定。
分项义务 · 「用于出租的住房应当符合下列规定：」
-/
def check_5fd4f1b8ea7f_9 := review .obligation 6
theorem rule_5fd4f1b8ea7f_9 (xs : List Item) :
    check_5fd4f1b8ea7f_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5fd4f1b8ea7f_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5fd4f1b8ea7f_9 (List.replicate 6 .yes) = .clear := by decide
example : check_5fd4f1b8ea7f_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_5fd4f1b8ea7f_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第十条　出租人应当遵守下列规定：
（一）向承租人出示身份证明材料、拟出租住房的不动产权属证书或者其他证明其具有合法出租权利的材料，并配合承租人依法查询、核实拟出租住房有关信息；
（二）核验承租人、实际居住人的身份证明材料，核实实际居住人数，不得将住房出租给拒绝出示身份证明材料的单位或者个人；
（三）不得擅自进入租赁住房，但是经承租人同意或者依法可以进入的除外；
（四）与承租人约定定期检查租赁住房的使用情况，告知承租人遵守用水、用电、用燃气、消防等相关规定；
（五）不得采取暴力、威胁或者停止供水、供电、供燃气等方式，迫使承租人解除住房租赁合同或者提前腾退租赁住房；
（六）履行租赁住房的维修义务，但当事人另有约定的除外；
（七）发现治安安全隐患或者承租人、实际居住人涉嫌利用租赁住房从事违法犯罪活动的，及时向公安机关等有关部门报告；
（八）及时告知物业服务人住房出租情况；多人承租的，出租人应当与承租人约定联络人员；
（九）法律、法规的其他规定。
住房租赁企业出租住房，适用本条例有关出租人的规定。
分项义务 · 「出租人应当遵守下列规定：」
-/
def check_5fd4f1b8ea7f_10 := review .obligation 9
theorem rule_5fd4f1b8ea7f_10 (xs : List Item) :
    check_5fd4f1b8ea7f_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5fd4f1b8ea7f_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5fd4f1b8ea7f_10 (List.replicate 9 .yes) = .clear := by decide
example : check_5fd4f1b8ea7f_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_5fd4f1b8ea7f_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第十一条　承租人应当遵守下列规定：
（一）向出租人出示本人、实际居住人的身份证明材料；
（二）安全、合理使用租赁住房，不得损坏、擅自拆除、停用消防设施或者改动租赁住房承重结构，不得私拉乱接水、电、燃气管线；
（三）按照约定配合出租人定期检查租赁住房的使用情况，发现出租住房存在水、电、燃气、消防等安全隐患的，应当及时告知出租人并配合消除安全隐患；
（四）未经出租人同意，不得擅自改变租赁住房用途、拆改室内设施或者改动租赁住房其他结构；
（五）如实向出租人说明租住人数，及时向出租人告知居住人员变动的信息，不得超过合同约定的租住人数；
（六）遵守物业管理规约，不得任意弃置垃圾、超标准排放污染物或者产生噪声、违反规定饲养动物、违章搭建、侵占公共通道、高空抛物或者实施其他损害他人合法权益的行为；
（七）不得在租赁住房内从事违法犯罪活动或者存放危险物品，发现共同居住人、实际居住人有涉嫌违法犯罪行为的，应当及时向公安机关报告；
（八）对出租人按照约定或者依法确需进入租赁住房的，予以配合；
（九）法律、法规的其他规定。
分项义务 · 「承租人应当遵守下列规定：」
-/
def check_5fd4f1b8ea7f_11 := review .obligation 9
theorem rule_5fd4f1b8ea7f_11 (xs : List Item) :
    check_5fd4f1b8ea7f_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_5fd4f1b8ea7f_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_5fd4f1b8ea7f_11 (List.replicate 9 .yes) = .clear := by decide
example : check_5fd4f1b8ea7f_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_5fd4f1b8ea7f_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第二十五条　住房租赁企业、住房租赁经纪机构应当遵守下列规定：
（一）不得发布虚假或者误导性房源信息；
（二）不得隐瞒或者拒绝提供拟出租住房的有关重要信息；
（三）不得以隐瞒、欺骗、强迫或者诱导等方式要求承租人使用住房租赁消费贷款；
（四）不得在明码标价之外加价或者收取未予标明的费用；
（五）住房租赁企业不得发布非本企业经营的房源信息；
（六）住房租赁企业未经出租人书面同意，不得擅自将住房转给他人开展住房租赁经营；
（七）住房租赁经纪机构不得为出租不符合法律、法规、规章或者强制性标准的住房提供经纪服务；
（八）住房租赁经纪机构不得赚取租金差价；
（九）住房租赁经纪机构不得代收代付租金、押金；
（十）住房租赁经纪机构未经当事人同意，不得以当事人名义签订住房租赁合同；
（十一）住房租赁合同期满，出租人和承租人续订或者重新签订住房租赁合同的，住房租赁经纪机构不得再次收取佣金；
（十二）法律、法规规定的其他禁止行为。
分项义务 · 「住房租赁企业、住房租赁经纪机构应当遵守下列规定：」
-/
def check_5fd4f1b8ea7f_25 := review .obligation 12
theorem rule_5fd4f1b8ea7f_25 (xs : List Item) :
    check_5fd4f1b8ea7f_25 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_5fd4f1b8ea7f_25 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_5fd4f1b8ea7f_25 (List.replicate 12 .yes) = .clear := by decide
example : check_5fd4f1b8ea7f_25 (List.replicate 12 .unknown) = .pending := by decide
example : check_5fd4f1b8ea7f_25 (List.replicate 11 .no) = .wrongCount := by decide

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文
第二十九条　住房租赁企业、住房租赁经纪机构及其从业人员有下列情形之一的，网络平台经营者不得为其提供房源发布服务：
（一）未按本条例第十八条规定报送开业信息的；
（二）未按本条例第十九条规定实名管理的；
（三）被列入经营异常名录或者严重违法失信名单的；
（四）被有关部门依法限制发布房源信息的。
网络平台经营者不得代收、代付住房租金、押金。
列举情形之一 · 「住房租赁企业、住房租赁经纪机构及其从业人员有下列情形之一的，网络平台经营者不得为其提供房源发布服务：」
-/
def check_5fd4f1b8ea7f_29 := review .alternative 4
theorem rule_5fd4f1b8ea7f_29 (xs : List Item) :
    check_5fd4f1b8ea7f_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_5fd4f1b8ea7f_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_5fd4f1b8ea7f_29 (List.replicate 4 .no) = .clear := by decide
example : check_5fd4f1b8ea7f_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_5fd4f1b8ea7f_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文
第二条　本条例适用于本市行政区域内的各项体育事业和体育产业的发展及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的各项体育事业和体育产业的发展及其监督管理活动。」
-/
def domain_96e70077625b_2 : Domain := ⟨"四川省", "成都市", "的各项体育事业和体育产业的发展及其监督管理活动", false⟩
def check_96e70077625b_2 := route domain_96e70077625b_2
theorem rule_96e70077625b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_96e70077625b_2 p c fact other = .included ↔ territory domain_96e70077625b_2 p c ∧
    fact domain_96e70077625b_2.subject = .yes ∧ (domain_96e70077625b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_96e70077625b_2 p c fact other
example : check_96e70077625b_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_96e70077625b_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_96e70077625b_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文
第二条　本条例适用于本市行政区域内供水及其相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内供水及其相关监督管理活动。」
-/
def domain_2b41c3236617_2 : Domain := ⟨"四川省", "成都市", "供水及其相关监督管理活动", false⟩
def check_2b41c3236617_2 := route domain_2b41c3236617_2
theorem rule_2b41c3236617_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2b41c3236617_2 p c fact other = .included ↔ territory domain_2b41c3236617_2 p c ∧
    fact domain_2b41c3236617_2.subject = .yes ∧ (domain_2b41c3236617_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2b41c3236617_2 p c fact other
example : check_2b41c3236617_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_2b41c3236617_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2b41c3236617_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文
第二条　本条例适用于本市行政区域内促进律师业发展工作。
地域和事项 · 「本条例适用于本市行政区域内促进律师业发展工作。」
-/
def domain_ec88b77a0d40_2 : Domain := ⟨"四川省", "成都市", "促进律师业发展工作", false⟩
def check_ec88b77a0d40_2 := route domain_ec88b77a0d40_2
theorem rule_ec88b77a0d40_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec88b77a0d40_2 p c fact other = .included ↔ territory domain_ec88b77a0d40_2 p c ∧
    fact domain_ec88b77a0d40_2.subject = .yes ∧ (domain_ec88b77a0d40_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec88b77a0d40_2 p c fact other
example : check_ec88b77a0d40_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_ec88b77a0d40_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec88b77a0d40_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文
第二十一条　未依法取得律师事务所执业许可、律师执业许可的法人、非法人组织、自然人，不得有下列行为：
（一）从事法律、法规规定专属律师开展的业务；
（二）擅自使用与律师事务所名称、标识、网站、网页等相同或者相似的信息；
（三）以律师事务所或者律师名义从事法律服务；
（四）法律、法规禁止的其他行为。
市和县（市、区）人民政府司法行政、市场监管、民政、公安机关等有关部门应当按照各自职责加强监督管理，规范法律服务市场秩序。
分项禁止 · 「未依法取得律师事务所执业许可、律师执业许可的法人、非法人组织、自然人，不得有下列行为：」
-/
def check_ec88b77a0d40_21 := review .prohibition 4
theorem rule_ec88b77a0d40_21 (xs : List Item) :
    check_ec88b77a0d40_21 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ec88b77a0d40_21 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ec88b77a0d40_21 (List.replicate 4 .no) = .clear := by decide
example : check_ec88b77a0d40_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_ec88b77a0d40_21 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文
第二条　本条例适用于本市行政区域内促进旅游业融合发展的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进旅游业融合发展的相关活动。」
-/
def domain_81eb5e09953f_2 : Domain := ⟨"四川省", "成都市", "促进旅游业融合发展的相关活动", false⟩
def check_81eb5e09953f_2 := route domain_81eb5e09953f_2
theorem rule_81eb5e09953f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_81eb5e09953f_2 p c fact other = .included ↔ territory domain_81eb5e09953f_2 p c ∧
    fact domain_81eb5e09953f_2.subject = .yes ∧ (domain_81eb5e09953f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_81eb5e09953f_2 p c fact other
example : check_81eb5e09953f_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_81eb5e09953f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_81eb5e09953f_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文
第二条　本条例适用于本市行政区域内公共厕所的规划、建设、使用、维护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内公共厕所的规划、建设、使用、维护及其监督管理活动。」
-/
def domain_a88d2e34a41d_2 : Domain := ⟨"四川省", "成都市", "公共厕所的规划、建设、使用、维护及其监督管理活动", false⟩
def check_a88d2e34a41d_2 := route domain_a88d2e34a41d_2
theorem rule_a88d2e34a41d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a88d2e34a41d_2 p c fact other = .included ↔ territory domain_a88d2e34a41d_2 p c ∧
    fact domain_a88d2e34a41d_2.subject = .yes ∧ (domain_a88d2e34a41d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a88d2e34a41d_2 p c fact other
example : check_a88d2e34a41d_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_a88d2e34a41d_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a88d2e34a41d_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文
第二十八条　公厕使用者应当遵守公厕管理规定，文明使用公厕，不得实施下列行为：
（一）在地面、墙壁和设施上涂抹、刻画、张贴；
（二）向便器、便池内倾倒废弃物；
（三）在便池外便溺、随地吐痰、乱扔杂物；
（四）法律、法规、规章禁止的其他行为。
分项禁止 · 「公厕使用者应当遵守公厕管理规定，文明使用公厕，不得实施下列行为：」
-/
def check_a88d2e34a41d_28 := review .prohibition 4
theorem rule_a88d2e34a41d_28 (xs : List Item) :
    check_a88d2e34a41d_28 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_a88d2e34a41d_28 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_a88d2e34a41d_28 (List.replicate 4 .no) = .clear := by decide
example : check_a88d2e34a41d_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_a88d2e34a41d_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文
第二条　本条例适用于本市行政区域内公共场所控制吸烟工作及其监督管理活动。
本条例所称公共场所，是指公众可以进出的场所或者供集体使用的场所，含工作场所、公共交通工具、公用电梯等。
本条例所称吸烟，是指吸入、呼出烟草的烟雾或者电子烟雾，以及持有点燃的烟草制品的行为。
地域和事项 · 「本条例适用于本市行政区域内公共场所控制吸烟工作及其监督管理活动。」
-/
def domain_c70095156d47_2 : Domain := ⟨"四川省", "成都市", "公共场所控制吸烟工作及其监督管理活动", false⟩
def check_c70095156d47_2 := route domain_c70095156d47_2
theorem rule_c70095156d47_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c70095156d47_2 p c fact other = .included ↔ territory domain_c70095156d47_2 p c ∧
    fact domain_c70095156d47_2.subject = .yes ∧ (domain_c70095156d47_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c70095156d47_2 p c fact other
example : check_c70095156d47_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_c70095156d47_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c70095156d47_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文
第二十三条　任何单位和个人都应当爱护兴隆湖区域生态环境，不得实施下列行为：
（一）向水体排放、倾倒废弃物或者其他污染物；
（二）在水体最高水位线以下的滩地、岸坡或者水域周边填埋、堆放、存贮固体废弃物或者其他污染物；
（三）在水体清洗车辆；
（四）在水体清洗装贮或者污染过油类、有毒污染物的物体；
（五）垂钓、捕鸟；
（六）擅自捕鱼、采摘水生植物；
（七）擅自放流水生生物物种；
（八）燃放烟花爆竹、孔明灯；
（九）在水域周边和绿化带内野炊、烧烤、搭建帐篷；
（十）其他破坏生态环境的行为。
利用兴隆湖水域开展水上活动的，应当经相关主管部门依法批准。
分项禁止 · 「任何单位和个人都应当爱护兴隆湖区域生态环境，不得实施下列行为：」
-/
def check_4c9598dcd48e_23 := review .prohibition 10
theorem rule_4c9598dcd48e_23 (xs : List Item) :
    check_4c9598dcd48e_23 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_4c9598dcd48e_23 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_4c9598dcd48e_23 (List.replicate 10 .no) = .clear := by decide
example : check_4c9598dcd48e_23 (List.replicate 10 .unknown) = .pending := by decide
example : check_4c9598dcd48e_23 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文
第二十八条　饲养犬只应当遵守下列规定：
（一）不得虐待或者遗弃犬只；
（二）犬只干扰他人正常生活时，应当采取有效措施予以制止；
（三）不得在机关办公区、医院、幼儿园、学校教学区和学生宿舍区、单位集体宿舍区等区域养犬；
（四）不得放任、驱使犬只恐吓或者伤害他人；
（五）犬只伤害他人的，应当立即将被伤害人送至医疗机构诊治，先行垫付医疗费用，具体责任承担按照相关法律、法规规定处理；
（六）保持犬只标识牌清晰、完好；
（七）不得实施其他违反法律、法规规定的养犬行为。
分项义务 · 「饲养犬只应当遵守下列规定：」
-/
def check_ee8c05b55d4d_28 := review .obligation 7
theorem rule_ee8c05b55d4d_28 (xs : List Item) :
    check_ee8c05b55d4d_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_ee8c05b55d4d_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_ee8c05b55d4d_28 (List.replicate 7 .yes) = .clear := by decide
example : check_ee8c05b55d4d_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_ee8c05b55d4d_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文
第二十条　市和区（市）县人民政府在居家养老服务中应当履行下列职责：
（一）组织构建居家养老服务体系，为老年人居家养老提供支撑；
（二）建立与居家养老服务需求相适应的经费保障机制，将所需经费列入本级财政预算；
（三）完善与居家养老相关的社会保障制度；
（四）统筹规划、按标准配置社区养老服务设施；
（五）培育养老服务产业，完善扶持政策，引导、鼓励企业和社会组织开展居家养老服务；
（六）制定服务规范和标准，加强养老服务市场监管和信息网络建设；
（七）加强对居家养老服务工作的统筹协调。
镇人民政府和街道办事处应当按照市和区（市）县人民政府要求，配备专职、兼职养老服务工作管理人员，支持和指导居民委员会、村民委员会、企业事业单位、社会组织和个人参与居家养老服务，并做好监督管理工作。
分项义务 · 「市和区（市）县人民政府在居家养老服务中应当履行下列职责：」
-/
def check_f429f881d0e9_20 := review .obligation 7
theorem rule_f429f881d0e9_20 (xs : List Item) :
    check_f429f881d0e9_20 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f429f881d0e9_20 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f429f881d0e9_20 (List.replicate 7 .yes) = .clear := by decide
example : check_f429f881d0e9_20 (List.replicate 7 .unknown) = .pending := by decide
example : check_f429f881d0e9_20 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文
第三十八条　历史文化街区批准公布后，市辖区和市人民政府确定的特定区域的历史文化街区保护规划由市规划主管部门会同市级相关部门组织编制；其他区域的历史文化街区保护规划由所属辖区的县（市）规划主管部门会同县（市）相关部门组织编制。保护规划应当单独编制，并在历史文化街区批准公布后一年内编制完成。
历史文化街区保护规划应当包括下列内容：
（一）评估历史文化价值、特点和存在问题；
（二）确定保护原则和保护内容；
（三）确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施；
（四）提出保护范围内建（构）筑物和环境要素的分类保护整治要求；
（五）提出延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施；
（六）提出改善交通等基础设施、公共服务设施、居住环境的规划方案；
（七）提出规划实施保障措施。
分项义务 · 「历史文化街区保护规划应当包括下列内容：」
-/
def check_25e98c4a04dc_38 := review .obligation 7
theorem rule_25e98c4a04dc_38 (xs : List Item) :
    check_25e98c4a04dc_38 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_25e98c4a04dc_38 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_25e98c4a04dc_38 (List.replicate 7 .yes) = .clear := by decide
example : check_25e98c4a04dc_38 (List.replicate 7 .unknown) = .pending := by decide
example : check_25e98c4a04dc_38 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文
第四十一条　在历史文化街区核心保护范围内进行建设活动，应当符合下列规定：
（一）延续和保持街区空间格局和建筑原有的立面、色彩；
（二）新建、扩建建（构）筑物不得破坏街区原有历史文化风貌和空间格局，对现有建（构）筑物进行改建时，应当保持或者恢复其历史文化风貌；
（三）对现有道路进行改建时，不得破坏原有的道路格局和景观特征；
（四）历史文化街区保护规划、控制性详细规划规定的其他要求。
分项义务 · 「在历史文化街区核心保护范围内进行建设活动，应当符合下列规定：」
-/
def check_25e98c4a04dc_41 := review .obligation 4
theorem rule_25e98c4a04dc_41 (xs : List Item) :
    check_25e98c4a04dc_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_25e98c4a04dc_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_25e98c4a04dc_41 (List.replicate 4 .yes) = .clear := by decide
example : check_25e98c4a04dc_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_25e98c4a04dc_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文
第四十二条　在历史文化街区建设控制地带内进行建设活动，应当符合下列规定：
（一）新建、扩建、改建建（构）筑物时，应当在高度、体量、色彩、建筑风格等方面与历史文化风貌相协调；
（二）新建、扩建、改建道路时，不得破坏街区传统格局和历史文化风貌；
（三）历史文化街区保护规划、控制性详细规划规定的其他要求。
分项义务 · 「在历史文化街区建设控制地带内进行建设活动，应当符合下列规定：」
-/
def check_25e98c4a04dc_42 := review .obligation 3
theorem rule_25e98c4a04dc_42 (xs : List Item) :
    check_25e98c4a04dc_42 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_25e98c4a04dc_42 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_25e98c4a04dc_42 (List.replicate 3 .yes) = .clear := by decide
example : check_25e98c4a04dc_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_25e98c4a04dc_42 (List.replicate 2 .no) = .wrongCount := by decide

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文
第二十条　市级历史文化名镇、名村和传统村落保护规划应当包括下列内容：
（一）保护原则、保护内容和风貌协调区范围；
（二）保护措施、开发强度和建设控制要求；
（三）传统格局、不可移动文物、历史建筑、传统建筑、历史环境要素的分类保护要求及措施；
（四）基础设施、公共服务设施、防灾防火措施设置要求；
（五）非物质文化遗产保护和传承要求及措施；
（六）保护规划分期实施方案及近期保护项目；
（七）发展定位及发展途径；
（八）其他应当纳入保护规划的内容。
前款规定的风貌协调区范围划定和保护规划编制要求等具体技术规定，由市住建主管部门另行制定。
分项义务 · 「市级历史文化名镇、名村和传统村落保护规划应当包括下列内容：」
-/
def check_9df9ff1376d5_20 := review .obligation 8
theorem rule_9df9ff1376d5_20 (xs : List Item) :
    check_9df9ff1376d5_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9df9ff1376d5_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9df9ff1376d5_20 (List.replicate 8 .yes) = .clear := by decide
example : check_9df9ff1376d5_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_9df9ff1376d5_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文
第二十九条　禁止擅自砍伐古树名木。
有下列情形之一的，可以申请对古树名木进行砍伐：
（一）已经死亡且没有保留价值的；
（二）符合本规定第二十六条第二款第二项或者第三项的规定，且树种生物学特性特殊，现有技术手段不能移植成活的；
（三）发生检疫性病虫害或者其他严重病虫害，且不可防治的。
砍伐古树名木应当制定砍伐方案，并按照本规定第二十七条规定的程序报批。
列举情形之一 · 「有下列情形之一的，可以申请对古树名木进行砍伐：」
-/
def check_986f4c53a5f9_29 := review .alternative 3
theorem rule_986f4c53a5f9_29 (xs : List Item) :
    check_986f4c53a5f9_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_986f4c53a5f9_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_986f4c53a5f9_29 (List.replicate 3 .no) = .clear := by decide
example : check_986f4c53a5f9_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_986f4c53a5f9_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文
第二条　本条例适用于本市行政区域内地名的命名、更名、注销、使用、标志设置以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内地名的命名、更名、注销、使用、标志设置以及相关管理活动。」
-/
def domain_9d4a7a2729ee_2 : Domain := ⟨"四川省", "成都市", "地名的命名、更名、注销、使用、标志设置以及相关管理活动", false⟩
def check_9d4a7a2729ee_2 := route domain_9d4a7a2729ee_2
theorem rule_9d4a7a2729ee_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d4a7a2729ee_2 p c fact other = .included ↔ territory domain_9d4a7a2729ee_2 p c ∧
    fact domain_9d4a7a2729ee_2.subject = .yes ∧ (domain_9d4a7a2729ee_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d4a7a2729ee_2 p c fact other
example : check_9d4a7a2729ee_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_9d4a7a2729ee_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d4a7a2729ee_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文
第十五条　编制立法规划和年度立法计划，应当通过市人民代表大会代表、基层立法联系点以及报刊、网站等渠道向社会公开征集地方立法项目建议。
国家机关、社会团体、企业事业组织以及公民可以向常务委员会提出制定、修改或者废止法规的建议。
地方立法项目建议应当包括下列内容：
（一）法规名称；
（二）立法的必要性、可行性和主要依据；
（三）需要解决的主要问题和拟采取的立法对策等。
分项义务 · 「地方立法项目建议应当包括下列内容：」
-/
def check_13842227fe27_15 := review .obligation 3
theorem rule_13842227fe27_15 (xs : List Item) :
    check_13842227fe27_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_13842227fe27_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_13842227fe27_15 (List.replicate 3 .yes) = .clear := by decide
example : check_13842227fe27_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_13842227fe27_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第四条　制定和实施城乡规划，应当遵循下列原则：
（一）坚持规划先行、建管并重、城乡统筹、分类指导，促进经济社会和生态环境全面协调发展；
（二）贯彻绿色、低碳、生态、可持续发展理念，促进资源、能源节约和综合利用；
（三）坚持以人民为中心，保障社会公众利益，确保公共空间优先、公共交通优先和公共配套优先；
（四）坚持传承与创新并重，注重延续传统文化和历史遗存，保护历史风貌和自然景观，坚持运用公园城市理念和街区美学设计创新城市价值，彰显天府文化魅力；
（五）维护城乡规划的权威性和稳定性，增强城乡规划的科学性和前瞻性，兼顾城乡规划的可操作性。
分项义务 · 「制定和实施城乡规划，应当遵循下列原则：」
-/
def check_e8fa2328d344_4 := review .obligation 5
theorem rule_e8fa2328d344_4 (xs : List Item) :
    check_e8fa2328d344_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e8fa2328d344_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e8fa2328d344_4 (List.replicate 5 .yes) = .clear := by decide
example : check_e8fa2328d344_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_e8fa2328d344_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文
第四十九条　建设工程设计方案总平面图经依法许可后不得随意修改。
建设单位或者个人有下列情形之一，确需对建设工程设计方案总平面图进行修改的，经城乡规划主管部门审查符合要求可以办理变更手续：
（一）因公共利益需要增加交通、市政等设施的；
（二）施工图设计阶段因技术需要涉及调整规划管理内容的；
（三）调整修改内容符合规划条件，且利害关系人无异议的；
（四）法律、法规规定的其他情形。
建设单位或者个人因前款规定的情形要求修改的，城乡规划主管部门应当予以公告，征求利害关系人的意见。对有重大分歧的，城乡规划主管部门应当采取论证会、听证会等方式，听取利害关系人的意见。经审查符合规划条件的，可以变更规划许可。
列举情形之一 · 「建设单位或者个人有下列情形之一，确需对建设工程设计方案总平面图进行修改的，经城乡规划主管部门审查符合要求可以办理变更手续：」
-/
def check_e8fa2328d344_49 := review .alternative 4
theorem rule_e8fa2328d344_49 (xs : List Item) :
    check_e8fa2328d344_49 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_e8fa2328d344_49 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_e8fa2328d344_49 (List.replicate 4 .no) = .clear := by decide
example : check_e8fa2328d344_49 (List.replicate 4 .unknown) = .pending := by decide
example : check_e8fa2328d344_49 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第二条　本条例适用于本市行政区域内城市公共汽车客运的规划、建设、运营及其监督管理活动。
本条例所称城市公共汽车客运，是指在核准的城市经营范围内，运用符合有关规定和标准的公共汽车车辆和客运服务设施，按照核准的线路、站点、时间和票价运营，为社会公众提供城市公共出行服务的客运活动。
地域和事项 · 「本条例适用于本市行政区域内城市公共汽车客运的规划、建设、运营及其监督管理活动。」
-/
def domain_dcffcea8d02f_2 : Domain := ⟨"四川省", "成都市", "城市公共汽车客运的规划、建设、运营及其监督管理活动", false⟩
def check_dcffcea8d02f_2 := route domain_dcffcea8d02f_2
theorem rule_dcffcea8d02f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dcffcea8d02f_2 p c fact other = .included ↔ territory domain_dcffcea8d02f_2 p c ∧
    fact domain_dcffcea8d02f_2.subject = .yes ∧ (domain_dcffcea8d02f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dcffcea8d02f_2 p c fact other
example : check_dcffcea8d02f_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_dcffcea8d02f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dcffcea8d02f_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第十七条　任何单位和个人都有保护城市公共汽车车辆和客运服务设施的义务，不得从事下列行为：
（一）破坏城市公共汽车车辆或者客运服务设施；
（二）擅自覆盖、涂改城市公共汽车客运服务设施或者其标识；
（三）在电车架线杆、馈线安全保护范围内修建建筑物、构筑物，堆放、悬挂物品或者搭设管线、电（光）缆等；
（四）其他影响城市公共汽车车辆或者客运服务设施功能和安全的行为。
分项禁止 · 「任何单位和个人都有保护城市公共汽车车辆和客运服务设施的义务，不得从事下列行为：」
-/
def check_dcffcea8d02f_17 := review .prohibition 4
theorem rule_dcffcea8d02f_17 (xs : List Item) :
    check_dcffcea8d02f_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_dcffcea8d02f_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_dcffcea8d02f_17 (List.replicate 4 .no) = .clear := by decide
example : check_dcffcea8d02f_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_dcffcea8d02f_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第二十七条　城市公共汽车驾驶员应当符合下列要求：
（一）具有履行岗位职责的能力；
（二）身心健康，无可能危及运营安全的疾病或者病史；
（三）无吸毒或者暴力犯罪记录；
（四）取得与准驾车型相符的机动车驾驶证且实习期满；
（五）最近连续三个记分周期内没有记满十二分违规记录；
（六）无交通肇事犯罪、危险驾驶犯罪记录，无饮酒后驾驶记录。
城市公共汽车乘务员应当符合前款第一至三项要求。
运营企业应当定期向公安机关报送在册驾驶员信息，并配合公安机关进行安全背景审查。
分项义务 · 「城市公共汽车驾驶员应当符合下列要求：」
-/
def check_dcffcea8d02f_27 := review .obligation 6
theorem rule_dcffcea8d02f_27 (xs : List Item) :
    check_dcffcea8d02f_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_dcffcea8d02f_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_dcffcea8d02f_27 (List.replicate 6 .yes) = .clear := by decide
example : check_dcffcea8d02f_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_dcffcea8d02f_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文
第三十一条　乘客应当安全文明乘坐公共汽车，不得从事下列行为：
（一）强行拦截或者上下城市公共汽车车辆；
（二）妨碍驾驶员正常驾驶；
（三）打架、斗殴；
（四）不遵守传染病防治管理规定；
（五）裸身乘车；
（六）醉酒者或者无民事行为能力人无陪护乘车；
（七）拒绝接受安全检查；
（八）在车厢内散发商业广告、从事销售活动；
（九）乞讨；
（十）多占、踩踏、躺卧座椅；
（十一）大声喧哗、使用电子设备时外放声音滋扰其他乘客；
（十二）车厢内进食（婴儿、病人除外）、吸烟、点燃明火、随地吐痰、便溺、乱扔废弃物；
（十三）其他危及公共汽车行车安全、他人人身、财产安全或者影响车辆环境卫生、乘车秩序的行为。
乘客从事前款规定行为的，运营企业应当进行劝阻、制止。劝阻、制止无效的，运营企业可以拒绝为其提供客运服务。
分项禁止 · 「乘客应当安全文明乘坐公共汽车，不得从事下列行为：」
-/
def check_dcffcea8d02f_31 := review .prohibition 13
theorem rule_dcffcea8d02f_31 (xs : List Item) :
    check_dcffcea8d02f_31 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_dcffcea8d02f_31 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_dcffcea8d02f_31 (List.replicate 13 .no) = .clear := by decide
example : check_dcffcea8d02f_31 (List.replicate 13 .unknown) = .pending := by decide
example : check_dcffcea8d02f_31 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文
第二条　本条例适用于本市行政区域内城市景观风貌的规划、设计、建设、管理等保护活动。
地域和事项 · 「本条例适用于本市行政区域内城市景观风貌的规划、设计、建设、管理等保护活动。」
-/
def domain_9bd4cf5abcf3_2 : Domain := ⟨"四川省", "成都市", "城市景观风貌的规划、设计、建设、管理等保护活动", false⟩
def check_9bd4cf5abcf3_2 := route domain_9bd4cf5abcf3_2
theorem rule_9bd4cf5abcf3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bd4cf5abcf3_2 p c fact other = .included ↔ territory domain_9bd4cf5abcf3_2 p c ∧
    fact domain_9bd4cf5abcf3_2.subject = .yes ∧ (domain_9bd4cf5abcf3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bd4cf5abcf3_2 p c fact other
example : check_9bd4cf5abcf3_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_9bd4cf5abcf3_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bd4cf5abcf3_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文
第二十三条　国土资源、林业、园林等主管部门应当对山体划定保护范围，严格保护山体自然风貌。
山体保护范围内，任何单位或者个人不得从事下列行为：
（一）建设非公共游憩的建（构）筑物；
（二）擅自建设人造景观和永久性设施；
（三）擅自实施开山、采石、采砂、取土、筑坟等侵占、破坏山体的行为。
分项禁止 · 「山体保护范围内，任何单位或者个人不得从事下列行为：」
-/
def check_9bd4cf5abcf3_23 := review .prohibition 3
theorem rule_9bd4cf5abcf3_23 (xs : List Item) :
    check_9bd4cf5abcf3_23 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_9bd4cf5abcf3_23 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_9bd4cf5abcf3_23 (List.replicate 3 .no) = .clear := by decide
example : check_9bd4cf5abcf3_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_9bd4cf5abcf3_23 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文
第四十九条　在成都历史城区内进行建设活动，应当符合下列规定：
（一）保持或者延续原有道路格局，保持特色街巷的原有空间尺度和界面；
（二）新建、改建、扩建建筑，应当与原有建筑风貌、建筑尺度和周边环境相协调；
（三）新建、改建、扩建道路，不得破坏历史文化风貌。
分项义务 · 「在成都历史城区内进行建设活动，应当符合下列规定：」
-/
def check_9bd4cf5abcf3_49 := review .obligation 3
theorem rule_9bd4cf5abcf3_49 (xs : List Item) :
    check_9bd4cf5abcf3_49 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_9bd4cf5abcf3_49 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_9bd4cf5abcf3_49 (List.replicate 3 .yes) = .clear := by decide
example : check_9bd4cf5abcf3_49 (List.replicate 3 .unknown) = .pending := by decide
example : check_9bd4cf5abcf3_49 (List.replicate 2 .no) = .wrongCount := by decide

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文
第二条　本条例适用于本市行政区域内的城市更新及其监督管理活动。
本条例所称城市更新，是指持续改善城市空间、形态、功能、环境、品质的建设和治理活动，主要包括：
（一）既有建筑改造利用；
（二）城镇老旧小区整治改造；
（三）完整社区建设；
（四）老旧街区、老旧厂区、城中村等更新改造；
（五）城市功能完善；
（六）城市基础设施建设改造；
（七）城市生态系统修复；
（八）城市历史文化保护传承；
（九）国家和四川省、本市确定的其他城市更新活动。
地域和事项 · 「本条例适用于本市行政区域内的城市更新及其监督管理活动。」
-/
def domain_8b551e7085db_2 : Domain := ⟨"四川省", "成都市", "的城市更新及其监督管理活动", false⟩
def check_8b551e7085db_2 := route domain_8b551e7085db_2
theorem rule_8b551e7085db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b551e7085db_2 p c fact other = .included ↔ territory domain_8b551e7085db_2 p c ∧
    fact domain_8b551e7085db_2.subject = .yes ∧ (domain_8b551e7085db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b551e7085db_2 p c fact other
example : check_8b551e7085db_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_8b551e7085db_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b551e7085db_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文
第十七条　编制城市更新项目实施方案和实施城市更新项目过程中，应当遵循下列要求：
（一）消除危险房屋各类安全隐患，提升抗震、消防安全性能，持续改善建筑功能；
（二）补齐市政基础设施、公共服务设施等短板，推进新型基础设施建设；
（三）推动老旧街区、老旧厂区、传统商业设施等存量资源功能转换、业态升级、活力提升；
（四）完善城市防洪、防涝等防灾减灾设施，推进老旧管线管网改造升级，提高城市安全水平和防范重大风险能力；
（五）统筹地上地下空间一体化、集约化提升改造，推进轨道交通场站与周边地区一体化更新建设，提高城市空间资源利用效率；
（六）持续修复城市生态系统，推动城市发展绿色低碳转型，开展既有建筑节能绿色改造，优化城市绿色空间体系，促进绿色空间与居民生活、城市风貌有机融合；
（七）加强历史文化名城保护，延续城市、街区、建筑历史肌理，塑造城市特色风貌；
（八）推进智慧城市建设，推动数字技术创新与集成运用，推动城市治理智慧化精细化；
（九）国家和四川省、本市关于城市更新的其他要求。
分项义务 · 「编制城市更新项目实施方案和实施城市更新项目过程中，应当遵循下列要求：」
-/
def check_8b551e7085db_17 := review .obligation 9
theorem rule_8b551e7085db_17 (xs : List Item) :
    check_8b551e7085db_17 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8b551e7085db_17 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8b551e7085db_17 (List.replicate 9 .yes) = .clear := by decide
example : check_8b551e7085db_17 (List.replicate 9 .unknown) = .pending := by decide
example : check_8b551e7085db_17 (List.replicate 8 .no) = .wrongCount := by decide

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文
第十五条　设置城市照明设施应当遵守下列规定：
（一）符合城市照明相关规划；
（二）设施安全、环保、节能，防止过度照明；
（三）设施美观、整洁、便于维护，不影响白昼景观效果并兼顾周围树木生长；
（四）符合照明亮度、发光强度、照射方向和范围等控制要求，防止造成光污染影响居民正常生活和车辆、船舶的安全行驶；
（五）统筹考虑历史、文化、建筑、环境等因素，与主体建筑风格协调，与城市整体景观相融；
（六）灯具造型和灯光照明效果不得与道路交通、航空、铁路等特殊用途信号相同或者相似；
（七）符合城市照明相关技术标准。
设置城市功能照明设施应当在设施显要位置公布维护单位名称及联系方式。
分项义务 · 「设置城市照明设施应当遵守下列规定：」
-/
def check_3c7f56a488ab_15 := review .obligation 7
theorem rule_3c7f56a488ab_15 (xs : List Item) :
    check_3c7f56a488ab_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3c7f56a488ab_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3c7f56a488ab_15 (List.replicate 7 .yes) = .clear := by decide
example : check_3c7f56a488ab_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_3c7f56a488ab_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第二条　本条例适用于本市行政区域内的城市管理综合行政执法及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城市管理综合行政执法及其监督管理活动。」
-/
def domain_0828bd8d83dc_2 : Domain := ⟨"四川省", "成都市", "的城市管理综合行政执法及其监督管理活动", false⟩
def check_0828bd8d83dc_2 := route domain_0828bd8d83dc_2
theorem rule_0828bd8d83dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0828bd8d83dc_2 p c fact other = .included ↔ territory domain_0828bd8d83dc_2 p c ∧
    fact domain_0828bd8d83dc_2.subject = .yes ∧ (domain_0828bd8d83dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0828bd8d83dc_2 p c fact other
example : check_0828bd8d83dc_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_0828bd8d83dc_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0828bd8d83dc_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文
第二十五条　城市管理综合行政执法部门实施先行登记保存，应当当场制作清单并交付当事人。清单应当由城市管理综合行政执法人员和当事人签名或者盖章。
先行登记保存的清单应当载明下列事项：
（一）当事人姓名或者名称、地址；
（二）先行登记保存的工具和其他物品的名称、种类、规格、数量和表面完好程度；
（三）当事人领回工具和其他物品的条件；
（四）行政执法机关的名称、印章和日期。
分项义务 · 「先行登记保存的清单应当载明下列事项：」
-/
def check_0828bd8d83dc_25 := review .obligation 4
theorem rule_0828bd8d83dc_25 (xs : List Item) :
    check_0828bd8d83dc_25 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0828bd8d83dc_25 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0828bd8d83dc_25 (List.replicate 4 .yes) = .clear := by decide
example : check_0828bd8d83dc_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_0828bd8d83dc_25 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第二十七条　交通运输主管部门应当履行下列职责：
（一）制定运营服务标准及规范；
（二）会同公安、城市管理等部门制定城市轨道交通乘客守则；
（三）制定并组织实施城市轨道交通公交接驳换乘方案，协调相关单位和线路间的服务安排和管理分工等事项；
（四）对城市轨道交通运营单位的服务质量、安全行车、车站设施、列车设施、站容秩序、票务管理、投诉处理、遵章守纪、社会评议等方面进行考核，发布运营服务年度评估报告；
（五）受理社会公众对运营服务质量的投诉。
分项义务 · 「交通运输主管部门应当履行下列职责：」
-/
def check_41d7b33bcc53_27 := review .obligation 5
theorem rule_41d7b33bcc53_27 (xs : List Item) :
    check_41d7b33bcc53_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_41d7b33bcc53_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_41d7b33bcc53_27 (List.replicate 5 .yes) = .clear := by decide
example : check_41d7b33bcc53_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_41d7b33bcc53_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第二十八条　公安机关、消防救援机构按照各自职责负责城市轨道交通公共安全技术防范和消防安全工作的规划、管理和监督工作，履行下列职责：
（一）对城市轨道交通运营单位的安全检查工作进行指导、检查和监督；
（二）制定安防技术规范和标准；
（三）制定和公告乘客禁止携带物品目录；
（四）及时处理安全检查中发现的违法行为。
分项义务 · 「公安机关、消防救援机构按照各自职责负责城市轨道交通公共安全技术防范和消防安全工作的规划、管理和监督工作，履行下列职责：」
-/
def check_41d7b33bcc53_28 := review .obligation 4
theorem rule_41d7b33bcc53_28 (xs : List Item) :
    check_41d7b33bcc53_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_41d7b33bcc53_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_41d7b33bcc53_28 (List.replicate 4 .yes) = .clear := by decide
example : check_41d7b33bcc53_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_41d7b33bcc53_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第四十一条　禁止在城市轨道交通车站和车厢内从事下列行为：
（一）吸烟，随地吐痰、便溺、吐口香糖，乱扔果皮、纸屑、包装物等废弃物；
（二）躺卧、乞讨、收捡废旧物品；
（三）踩踏座椅、追逐打闹、大声喧哗、使用电子设备时外放声音滋扰其他乘客等；
（四）擅自摆摊设点、停放车辆、堆放杂物、散发宣传品或者从事销售活动；
（五）在城市轨道交通设施设备上涂写、刻画，擅自张贴、悬挂物品；
（六）在车厢内进食（婴儿、病人除外）；
（七）其他影响城市轨道交通公共秩序、公共场所容貌和环境卫生的行为。
分项禁止 · 「禁止在城市轨道交通车站和车厢内从事下列行为：」
-/
def check_41d7b33bcc53_41 := review .prohibition 7
theorem rule_41d7b33bcc53_41 (xs : List Item) :
    check_41d7b33bcc53_41 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_41d7b33bcc53_41 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_41d7b33bcc53_41 (List.replicate 7 .no) = .clear := by decide
example : check_41d7b33bcc53_41 (List.replicate 7 .unknown) = .pending := by decide
example : check_41d7b33bcc53_41 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第六十条　地铁、轻轨运营单位应当依法对进站乘客及物品进行安全检查。安全检查时，应当遵守下列规定：
（一）佩戴工作证件；
（二）文明礼貌，尊重受检查人，保护受检查人的隐私；
（三）使用符合国家标准并经检测合格的设施设备，执行安全检查操作规程；
（四）不得损坏受检查人携带的物品。
乘客拒绝接受安全检查的，工作人员有权拒绝其进站乘车。
地铁、轻轨运营单位在实施安全检查中发现涉嫌违法犯罪人员或者违法携带违禁物品、管制物品的，应当立即报告公安机关。
分项义务 · 「安全检查时，应当遵守下列规定：」
-/
def check_41d7b33bcc53_60 := review .obligation 4
theorem rule_41d7b33bcc53_60 (xs : List Item) :
    check_41d7b33bcc53_60 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_41d7b33bcc53_60 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_41d7b33bcc53_60 (List.replicate 4 .yes) = .clear := by decide
example : check_41d7b33bcc53_60 (List.replicate 4 .unknown) = .pending := by decide
example : check_41d7b33bcc53_60 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文
第六十一条　禁止下列危害城市轨道交通设施设备及运营安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网、通信基站等设施；
（二）损坏车辆、机电、电缆、自动售检票等设备；
（三）干扰通信信号、视频监控设备等系统；
（四）擅自在高架桥梁及附属结构上钻孔打眼，搭设电线或者其他承力绳索，设置附着物；
（五）擅自移动、遮盖或者污损警示标志、安全标志、导向标志、监测设施、限高架以及安全防护设备；
（六）擅自进入轨道、隧道或者其他有禁止进入标志的区域；
（七）非法拦截列车或者阻碍列车正常运行，强拉、敲打站台门及车门，强行上下列车，在运行的自动扶梯或者活动平台逆向行走，长时间逗留并堵塞通道；
（八）攀爬或者跨越围墙、护栏、护网、闸机、站台门等设施；
（九）擅自操作有警示标志的按钮、开关等装置，非紧急情况下动用紧急装置；
（十）在轨道上放置、丢弃障碍物，向列车、工程车、轨道、风亭、风井、接触网等设施投掷物品；
（十一）在城市轨道交通出入口、风亭、风井、冷却塔外侧五十米内以及高架线路桥下空间放置有毒、有害、易燃、易爆等物品；
（十二）在城市轨道交通地面线路和高架线路弯道内侧修建妨碍行车瞭望的建（构）筑物或者种植妨碍行车瞭望的树木；
（十三）在城市轨道交通地面线路或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（十四）对地面或者高架线路两侧的塑料大棚、彩钢棚、防尘网等轻质建（构）筑物，其所有权人或者实际控制人拒不采取加固防护措施，危害运营安全；
（十五）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（十六）其他影响城市轨道交通运营安全的行为。
分项禁止 · 「禁止下列危害城市轨道交通设施设备及运营安全的行为：」
-/
def check_41d7b33bcc53_61 := review .prohibition 16
theorem rule_41d7b33bcc53_61 (xs : List Item) :
    check_41d7b33bcc53_61 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_41d7b33bcc53_61 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_41d7b33bcc53_61 (List.replicate 16 .no) = .clear := by decide
example : check_41d7b33bcc53_61 (List.replicate 16 .unknown) = .pending := by decide
example : check_41d7b33bcc53_61 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_e5d34c41c2db_2 : Domain := ⟨"四川省", "成都市", "的大气污染防治及其监督管理活动", false⟩
def check_e5d34c41c2db_2 := route domain_e5d34c41c2db_2
theorem rule_e5d34c41c2db_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5d34c41c2db_2 p c fact other = .included ↔ territory domain_e5d34c41c2db_2 p c ∧
    fact domain_e5d34c41c2db_2.subject = .yes ∧ (domain_e5d34c41c2db_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5d34c41c2db_2 p c fact other
example : check_e5d34c41c2db_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_e5d34c41c2db_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5d34c41c2db_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文
第二条　本条例适用于本市行政区域内大遗址的保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大遗址的保护及其监督管理活动。」
-/
def domain_0dc2fec6ae05_2 : Domain := ⟨"四川省", "成都市", "大遗址的保护及其监督管理活动", false⟩
def check_0dc2fec6ae05_2 := route domain_0dc2fec6ae05_2
theorem rule_0dc2fec6ae05_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0dc2fec6ae05_2 p c fact other = .included ↔ territory domain_0dc2fec6ae05_2 p c ∧
    fact domain_0dc2fec6ae05_2.subject = .yes ∧ (domain_0dc2fec6ae05_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0dc2fec6ae05_2 p c fact other
example : check_0dc2fec6ae05_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_0dc2fec6ae05_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0dc2fec6ae05_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文
第七条　大遗址保护管理机构应当履行下列职责：
（一）具体承担保护规划编制的相关工作并负责实施；
（二）负责日常保护和安全管理，进行日常监测、巡查、建立日志并定期维护；
（三）编制应急预案并组织实施；
（四）配合开展考古工作；
（五）组织出土文物的征集、收藏工作，建立保护档案；
（六）组织开展展示利用、学术研究、宣传教育和交流合作；
（七）对保护区域内的建设规划、项目提出意见。
分项义务 · 「大遗址保护管理机构应当履行下列职责：」
-/
def check_0dc2fec6ae05_7 := review .obligation 7
theorem rule_0dc2fec6ae05_7 (xs : List Item) :
    check_0dc2fec6ae05_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_0dc2fec6ae05_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_0dc2fec6ae05_7 (List.replicate 7 .yes) = .clear := by decide
example : check_0dc2fec6ae05_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_0dc2fec6ae05_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文
第二条　本市行政区域内妇女权益的保障，适用本条例。
地域和事项 · 「本市行政区域内妇女权益的保障，适用本条例。」
-/
def domain_02a158a1f9fd_2 : Domain := ⟨"四川省", "成都市", "妇女权益的保障", false⟩
def check_02a158a1f9fd_2 := route domain_02a158a1f9fd_2
theorem rule_02a158a1f9fd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_02a158a1f9fd_2 p c fact other = .included ↔ territory domain_02a158a1f9fd_2 p c ∧
    fact domain_02a158a1f9fd_2.subject = .yes ∧ (domain_02a158a1f9fd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_02a158a1f9fd_2 p c fact other
example : check_02a158a1f9fd_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_02a158a1f9fd_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_02a158a1f9fd_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二条　本条例适用于本市行政区域内的客运出租汽车经营服务及其监督管理活动。
本条例所称客运出租汽车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。巡游车是指依法取得车辆经营权和巡游车运输证，设置巡游车专用标志和设施，可以在道路上巡游揽客、站点候客或者通过电话、网络平台等预约方式承揽乘客提供客运出租汽车营运服务的车辆。网约车是指依法取得网约车运输证，只能通过网络预约方式承揽乘客提供网络预约出租汽车服务的车辆。
地域和事项 · 「本条例适用于本市行政区域内的客运出租汽车经营服务及其监督管理活动。」
-/
def domain_113683b3c590_2 : Domain := ⟨"四川省", "成都市", "的客运出租汽车经营服务及其监督管理活动", false⟩
def check_113683b3c590_2 := route domain_113683b3c590_2
theorem rule_113683b3c590_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_113683b3c590_2 p c fact other = .included ↔ territory domain_113683b3c590_2 p c ∧
    fact domain_113683b3c590_2.subject = .yes ∧ (domain_113683b3c590_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_113683b3c590_2 p c fact other
example : check_113683b3c590_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_113683b3c590_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_113683b3c590_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十四条　取得车辆经营权的巡游车经营者应当与交通运输主管部门签订车辆经营权使用协议，并自签订之日起六个月内，将符合协议约定条件的车辆投入营运。
车辆经营权使用协议应当包括下列内容：
（一）车辆经营权数量和使用期限；
（二）车辆经营区域；
（三）配置的车辆及营运设施技术标准、车辆投放期限；
（四）营运服务及安全管理要求、驾驶员管理要求；
（五）收回车辆经营权的情形；
（六）违约责任及争议解决方式；
（七）其他双方认为应当约定的事项。
在车辆经营权使用协议有效期内，需变更协议内容的，应当签订补充协议。
分项义务 · 「车辆经营权使用协议应当包括下列内容：」
-/
def check_113683b3c590_14 := review .obligation 7
theorem rule_113683b3c590_14 (xs : List Item) :
    check_113683b3c590_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_113683b3c590_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_113683b3c590_14 (List.replicate 7 .yes) = .clear := by decide
example : check_113683b3c590_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_113683b3c590_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十六条　巡游车经营者有下列情形之一的，交通运输主管部门应当无偿收回相应的车辆经营权并注销相关许可证：
（一）退出经营或者经营许可被依法撤销、撤回，经营许可证被吊销的；
（二）车辆经营权对应的车辆运输许可被依法撤销、撤回，巡游车运输证被吊销的；
（三）车辆经营权对应的车辆已达到机动车报废标准或者车辆所有权发生转移的；
（四）法律、法规规定的其他情形。
车辆经营权被无偿收回的，巡游车经营者应当交回相关许可证。
列举情形之一 · 「巡游车经营者有下列情形之一的，交通运输主管部门应当无偿收回相应的车辆经营权并注销相关许可证：」
-/
def check_113683b3c590_16 := review .alternative 4
theorem rule_113683b3c590_16 (xs : List Item) :
    check_113683b3c590_16 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_113683b3c590_16 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_113683b3c590_16 (List.replicate 4 .no) = .clear := by decide
example : check_113683b3c590_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_113683b3c590_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第十八条　巡游车在投入营运前应当办理巡游车运输证。
办理巡游车运输证，应当符合下列条件：
（一）符合本市关于使用新能源车辆的要求，排放污染物符合本市执行的排放标准；
（二）具有本市机动车号牌的七座及七座以下乘用车（微型、小型面包车除外），车辆登记使用性质为“出租客运”；
（三）车辆行驶证载明的初次注册日期至申请之日未满六个月；
（四）统一设置本市规定的巡游车专用标志和专用设施，集成安装具有行驶记录、应急报警、服务评价、录音录像等功能并可实时传输信息至交通运输主管部门监管系统的智能终端；
（五）法律、法规、规章以及车辆经营权使用协议规定的其他条件。
巡游车运输证由交通运输主管部门核发，有效期不得超过车辆经营权有效期。
巡游车运输证被注销的，巡游车经营者应当按要求改变车身颜色，清除巡游车专用标志，拆除专用设施。
分项义务 · 「办理巡游车运输证，应当符合下列条件：」
-/
def check_113683b3c590_18 := review .obligation 5
theorem rule_113683b3c590_18 (xs : List Item) :
    check_113683b3c590_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_113683b3c590_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_113683b3c590_18 (List.replicate 5 .yes) = .clear := by decide
example : check_113683b3c590_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_113683b3c590_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十四条　有下列情形之一的，区（市）县交通运输主管部门应当及时注销网约车运输证：
（一）车辆运输许可被依法撤销、撤回，网约车运输证被吊销或者有效期届满的；
（二）车辆已达到机动车报废标准或者车辆所有权发生转移的；
（三）车辆退出网约车经营的；
（四）法律、法规、规章规定的其他情形。
存在前款第二项或者第三项规定情形的，网约车经营者应当主动向区（市）县交通运输主管部门申请注销并交回相关许可证。
列举情形之一 · 「有下列情形之一的，区（市）县交通运输主管部门应当及时注销网约车运输证：」
-/
def check_113683b3c590_24 := review .alternative 4
theorem rule_113683b3c590_24 (xs : List Item) :
    check_113683b3c590_24 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_113683b3c590_24 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_113683b3c590_24 (List.replicate 4 .no) = .clear := by decide
example : check_113683b3c590_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_113683b3c590_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第二十九条　驾驶员有下列情形之一的，由市交通运输主管部门注销其驾驶员从业资格证：
（一）持证人死亡或者申请注销的；
（二）从业资格许可被依法撤销、撤回，从业资格证被吊销的；
（三）法律、法规、规章规定的其他情形。
驾驶员从业资格证被注销的，市交通运输主管部门应当收回，不能收回的，公告作废。
列举情形之一 · 「驾驶员有下列情形之一的，由市交通运输主管部门注销其驾驶员从业资格证：」
-/
def check_113683b3c590_29 := review .alternative 3
theorem rule_113683b3c590_29 (xs : List Item) :
    check_113683b3c590_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_113683b3c590_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_113683b3c590_29 (List.replicate 3 .no) = .clear := by decide
example : check_113683b3c590_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_113683b3c590_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第三十七条　驾驶员在营运过程中，应当遵守下列规定：
（一）按要求携带车辆运输证和驾驶员从业资格证，巡游车驾驶员按规定使用空车待租、电召和暂停服务等标志、出示服务质量监督卡；
（二）不得伪造、变造、转借营运证件或者使用他人的营运证件营运，不得将车辆交给非本车驾驶员或者驾驶他人车辆营运；
（三）规范着装、热情待客、文明用语，车容车貌、车内公共卫生环境符合规定；
（四）遵守道路交通安全法律法规，安全行车、按规定上下客、不得离座揽客；
（五）在机场、火车站、汽车客运站、港口、公共交通枢纽、旅游景区等指定的区域，巡游车驾驶员与网约车驾驶员应当分别按要求候客并服从调度和管理；
（六）发生运输安全事故及时向经营者报告；
（七）不得损坏、擅自改动或者不按规定使用车载设施设备；
（八）法律、法规、规章规定的其他要求。
分项义务 · 「驾驶员在营运过程中，应当遵守下列规定：」
-/
def check_113683b3c590_37 := review .obligation 8
theorem rule_113683b3c590_37 (xs : List Item) :
    check_113683b3c590_37 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_113683b3c590_37 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_113683b3c590_37 (List.replicate 8 .yes) = .clear := by decide
example : check_113683b3c590_37 (List.replicate 8 .unknown) = .pending := by decide
example : check_113683b3c590_37 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文
第三十八条　驾驶员在服务过程中，应当遵守下列规定：
（一）帮助乘客取放行李，协助老、幼、病、残、孕乘客上下车，根据乘客意愿升降车窗玻璃及使用空调、音响等服务设备；
（二）不得拒绝载客、途中甩客、故意绕道、强行拼载；
（三）不得在车内吸烟或者食用、装载有异味的物品，不得有兜售商品、服务等影响乘客体验的行为；
（四）不得在驾驶中有手持电话通话或者持续操作手持设备等影响驾驶安全的行为；
（五）不得威胁、辱骂或者殴打乘客，不得对投诉人、举报人或者作出不满意评价的乘客实施报复行为；
（六）营运中主动提醒乘客保管好自己的财物，发现乘客遗忘的财物应当主动送还失主，难以确定失主的，应当在二十四小时内交给经营者或者失物招领机构；
（七）巡游车驾驶员按计价器显示金额收费并主动出具发票，网约车驾驶员按服务平台显示金额收费，发票由网约车经营者提供；
（八）网约车驾驶员不得违反规定巡游揽客、站点候客。
分项义务 · 「驾驶员在服务过程中，应当遵守下列规定：」
-/
def check_113683b3c590_38 := review .obligation 8
theorem rule_113683b3c590_38 (xs : List Item) :
    check_113683b3c590_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_113683b3c590_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_113683b3c590_38 (List.replicate 8 .yes) = .clear := by decide
example : check_113683b3c590_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_113683b3c590_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文
第二条　在本市行政区域内从事与就业促进有关的活动，适用本条例。
地域和事项 · 「在本市行政区域内从事与就业促进有关的活动，适用本条例。」
-/
def domain_b038cac912cf_2 : Domain := ⟨"四川省", "成都市", "从事与就业促进有关的活动", false⟩
def check_b038cac912cf_2 := route domain_b038cac912cf_2
theorem rule_b038cac912cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b038cac912cf_2 p c fact other = .included ↔ territory domain_b038cac912cf_2 p c ∧
    fact domain_b038cac912cf_2.subject = .yes ∧ (domain_b038cac912cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b038cac912cf_2 p c fact other
example : check_b038cac912cf_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_b038cac912cf_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b038cac912cf_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第十六条　市容和环境卫生责任区的责任人应当履行下列义务：
（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；
（二）保持环境卫生整洁，做到无暴露垃圾、粪便、污水，无污迹、渣土；
（三）按照责任分工定时清扫、保洁，实现垃圾日产日清，防止蚊蝇滋生；
（四）按照规定设置环境卫生设施，并保持整洁、完好；
（五）市容和环境卫生管理责任书约定的其他义务内容。
分项义务 · 「市容和环境卫生责任区的责任人应当履行下列义务：」
-/
def check_20990d653258_16 := review .obligation 5
theorem rule_20990d653258_16 (xs : List Item) :
    check_20990d653258_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_20990d653258_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_20990d653258_16 (List.replicate 5 .yes) = .clear := by decide
example : check_20990d653258_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_20990d653258_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文
第三十二条　设置景观照明应当符合下列规定：
（一）设施美观、整洁，不影响白昼的景观效果；
（二）设施安全、环保、节能；
（三）局部景观灯饰效果与周围环境协调；
（四）不影响道路交通安全和市民正常生活。
重要区域、重要建（构）筑物的景观照明应当纳入城市照明设施监控系统。
分项义务 · 「设置景观照明应当符合下列规定：」
-/
def check_20990d653258_32 := review .obligation 4
theorem rule_20990d653258_32 (xs : List Item) :
    check_20990d653258_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_20990d653258_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_20990d653258_32 (List.replicate 4 .yes) = .clear := by decide
example : check_20990d653258_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_20990d653258_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文
第二十二条　临时占用、挖掘城市道路的，应当遵守下列规定：
（一）在施工现场公示占道、挖掘许可证，设置明显的安全标志及连续封闭围挡等安全防围设施；
（二）按照批准的路段、范围、时间和要求占用、挖掘，需要改变位置、延长时间或者扩大面积的，应当提前到原审批机关办理变更审批手续；
（三）不得在围挡内设置办公场所、宿舍、食堂等非生产用房和停车场；
（四）占用、挖掘结束后及时拆除临时设施，清理占用现场，按道路设计标准和新建道路结构恢复重建，并通知市政工程设施主管部门检查验收；
（五）涉及地下管线的，应当查明地下管线情况，并会同管线产权单位制定相应保护措施；
（六）因占用、挖掘城市道路而修建的临时便道，应当不低于原道路结构标准，并做好施工期间管理维护工作，确保设施正常运行；
（七）因挖掘道路迁移、损毁道路照明、通信、交通安全、园林绿化等设施的，工程结束时应当按要求恢复，并移交原管理单位；
（八）法律法规规定的其他要求。
分项义务 · 「临时占用、挖掘城市道路的，应当遵守下列规定：」
-/
def check_9d62371b0773_22 := review .obligation 8
theorem rule_9d62371b0773_22 (xs : List Item) :
    check_9d62371b0773_22 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_9d62371b0773_22 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_9d62371b0773_22 (List.replicate 8 .yes) = .clear := by decide
example : check_9d62371b0773_22 (List.replicate 8 .unknown) = .pending := by decide
example : check_9d62371b0773_22 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第二十一条　建筑垃圾运输车辆应当符合下列要求：
（一）具备道路运输经营资格；
（二）车辆前部安装放大反光号牌，车厢尾部喷涂放大反光号码；
（三）安装符合国家相关标准的具有行驶记录功能的卫星定位系统等电子装置，并纳人管理部门监督平台；
（四）符合本市建筑垃圾运输车辆技术规范要求；
（五）车辆技术标准与机动车行驶证一致；
（六）安装符合技术规范的全密闭覆盖设施。
分项义务 · 「建筑垃圾运输车辆应当符合下列要求：」
-/
def check_56daf865b7ca_21 := review .obligation 6
theorem rule_56daf865b7ca_21 (xs : List Item) :
    check_56daf865b7ca_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56daf865b7ca_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56daf865b7ca_21 (List.replicate 6 .yes) = .clear := by decide
example : check_56daf865b7ca_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_56daf865b7ca_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第二十二条　建筑垃圾运输车辆驾驶员应当符合下列要求：
（一）取得相应准驾车型驾驶证并具有三年以上驾驶经历；
（二）具备道路运输从业资格；
（三）无饮酒或者醉酒后驾驶记录；
（四）三年内未发生承担全部责任或者主要责任的重大及以上道路交通安全事故；
（五）法律、法规、规章规定的其他要求。
分项义务 · 「建筑垃圾运输车辆驾驶员应当符合下列要求：」
-/
def check_56daf865b7ca_22 := review .obligation 5
theorem rule_56daf865b7ca_22 (xs : List Item) :
    check_56daf865b7ca_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_56daf865b7ca_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_56daf865b7ca_22 (List.replicate 5 .yes) = .clear := by decide
example : check_56daf865b7ca_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_56daf865b7ca_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文
第二十六条　运输建筑垃圾应当遵守下列规定：
（一）遵守道路交通安全法律、法规、规章，不得有超载、超速行驶、违反交通信号或者污损、遮挡号牌等交通违法行为；
（二）按规定的时间、线路行驶；
（三）随车携带《建筑垃圾处置（运输）证》；
（四）保持车轮、车身外部整洁，不得带泥行驶；
（五）密闭运输，不得冒载或者沿途泄漏、遗撒；
（六）将建筑垃圾运送至核定的消纳场地。
分项义务 · 「运输建筑垃圾应当遵守下列规定：」
-/
def check_56daf865b7ca_26 := review .obligation 6
theorem rule_56daf865b7ca_26 (xs : List Item) :
    check_56daf865b7ca_26 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56daf865b7ca_26 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56daf865b7ca_26 (List.replicate 6 .yes) = .clear := by decide
example : check_56daf865b7ca_26 (List.replicate 6 .unknown) = .pending := by decide
example : check_56daf865b7ca_26 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第三十条　设置招牌，应当符合下列规定：
（一）不影响规划审批的建筑物正常间距；
（二）不影响建筑物采光、通风和消防救援等正常功能；
（三）与市容景观和周围环境相协调；
（四）按规定配置夜景光源；
（五）不得利用招牌推介产品或者发布经营服务信息；
（六）不得利用建筑物楼顶或者建筑物二十米以上外立面设置招牌，设置楼名标志不得突破建筑物外立面轮廓线；
（七）不得占用城市道路、公共绿地等市政公共设施；
（八）符合招牌设置技术规范要求。
除临街底层经营性用房外，多个单位共用同一建筑物且需设置招牌的，应当由该建筑物的所有人或者管理人在建筑物及其附属设施或者建筑用地范围内的场地上，统一规划、规范设置。
分项义务 · 「设置招牌，应当符合下列规定：」
-/
def check_1d3a7abe210d_30 := review .obligation 8
theorem rule_1d3a7abe210d_30 (xs : List Item) :
    check_1d3a7abe210d_30 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1d3a7abe210d_30 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1d3a7abe210d_30 (List.replicate 8 .yes) = .clear := by decide
example : check_1d3a7abe210d_30 (List.replicate 8 .unknown) = .pending := by decide
example : check_1d3a7abe210d_30 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第四十条　有下列情形之一的，城市管理行政主管部门可以依法查封户外广告或者招牌：
（一）违反本条例第十五条第一款规定，擅自设置户外广告的；
（二）违反本条例第十九条规定，逾期未拆除户外广告的；
（三）违反本条例第二十条规定，擅自变更户外广告的设置位置、形式、规格的；
（四）违反本条例第二十二条第一款规定，擅自设置临时户外广告的；
（五）违反本条例第二十三条第二款规定，逾期未拆除临时户外广告的；
（六）违反本条例第二十八条第一款规定，擅自设置招牌的；
（七）违反本条例第三十一条规定，擅自变更招牌的设置位置、形式、规格的。
查封期间，城市管理行政主管部门应当以公益广告覆盖查封对象。
列举情形之一 · 「有下列情形之一的，城市管理行政主管部门可以依法查封户外广告或者招牌：」
-/
def check_1d3a7abe210d_40 := review .alternative 7
theorem rule_1d3a7abe210d_40 (xs : List Item) :
    check_1d3a7abe210d_40 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_1d3a7abe210d_40 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_1d3a7abe210d_40 (List.replicate 7 .no) = .clear := by decide
example : check_1d3a7abe210d_40 (List.replicate 7 .unknown) = .pending := by decide
example : check_1d3a7abe210d_40 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文
第四十二条　城市管理、交通运输等行政主管部门及其行政执法人员有下列情形之一的，由监察机关责令改正，对直接负责的主管人员和直接责任人员依法给予行政处分：
（一）对不符合法定条件的申请人准予行政许可或者超越法定职权作出准予行政许可决定的；  
（二）对符合法定条件的申请人不予行政许可或者不在法定期限内作出准予行政许可决定的；
（三）在受理、审查、决定行政许可过程中，未向申请人、利害关系人履行法定告知义务的； 
（四）未依法说明不受理行政许可申请或者不予行政许可的理由的；  
（五）索取或者收受他人财物或者谋取其他利益的；
（六）滥用职权、玩忽职守或者徇私舞弊的。
前款规定之外的其他行政机关、具有管理公共事务职能的组织，违反本条例规定许可他人设置户外广告的，由监察机关责令改正，对直接负责的主管人员和直接责任人员依法给予行政处分。
列举情形之一 · 「城市管理、交通运输等行政主管部门及其行政执法人员有下列情形之一的，由监察机关责令改正，对直接负责的主管人员和直接责任人员依法给予行政处分：」
-/
def check_1d3a7abe210d_42 := review .alternative 6
theorem rule_1d3a7abe210d_42 (xs : List Item) :
    check_1d3a7abe210d_42 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_1d3a7abe210d_42 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_1d3a7abe210d_42 (List.replicate 6 .no) = .clear := by decide
example : check_1d3a7abe210d_42 (List.replicate 6 .unknown) = .pending := by decide
example : check_1d3a7abe210d_42 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第三十五条　有下列情形之一的，房屋使用安全责任人应当依照法律、法规的相关规定委托房屋安全鉴定机构实施鉴定：
（一）房屋达到或者超过设计使用年限继续使用的；
（二）房屋地基基础、墙体或者其他承重构件有明显下沉、裂缝、变形、腐蚀等危险症状的；
（三）因自然灾害造成房屋裂缝、变形、不均匀沉降等，需继续使用的；
（四）因爆炸、火灾等造成房屋裂缝、变形等，需继续使用的；
（五）其他可能影响公共安全和他人合法权益需要鉴定的情形。
学校、医院、场馆、车站、商场等大中型公共建筑交付使用后，其房屋使用安全责任人在房屋使用年限达到设计使用年限三分之二时，应当委托房屋安全鉴定机构实施安全鉴定。超过设计使用年限的大中型公共建筑，应当每五年实施一次房屋安全鉴定。
出现本条第一款第三项规定情形的，房屋使用安全管理部门应当及时组织房屋安全评估，提出治理措施。
列举情形之一 · 「有下列情形之一的，房屋使用安全责任人应当依照法律、法规的相关规定委托房屋安全鉴定机构实施鉴定：」
-/
def check_fdf4e9e1e583_35 := review .alternative 5
theorem rule_fdf4e9e1e583_35 (xs : List Item) :
    check_fdf4e9e1e583_35 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_fdf4e9e1e583_35 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_fdf4e9e1e583_35 (List.replicate 5 .no) = .clear := by decide
example : check_fdf4e9e1e583_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_fdf4e9e1e583_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文
第三十八条　有下列情形之一的，利害关系人可以向房屋使用安全管理部门提出书面的复鉴申请：
（一）两个以上鉴定机构作出的鉴定结论不一致的；
（二）房屋危及公共安全且无法加固改造，利害关系人对鉴定结论有异议的。
房屋使用安全管理部门应当向申请人提供鉴定机构名录供其选择。申请人选择的房屋安全鉴定机构所作出的复鉴结论是认定房屋结构安全状况的最终依据。
列举情形之一 · 「有下列情形之一的，利害关系人可以向房屋使用安全管理部门提出书面的复鉴申请：」
-/
def check_fdf4e9e1e583_38 := review .alternative 2
theorem rule_fdf4e9e1e583_38 (xs : List Item) :
    check_fdf4e9e1e583_38 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_fdf4e9e1e583_38 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_fdf4e9e1e583_38 (List.replicate 2 .no) = .clear := by decide
example : check_fdf4e9e1e583_38 (List.replicate 2 .unknown) = .pending := by decide
example : check_fdf4e9e1e583_38 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文
第二条　本条例适用于本市行政区域内的数据收集与治理、流通与交易、应用与促进、安全与保护等活动。
地域和事项 · 「本条例适用于本市行政区域内的数据收集与治理、流通与交易、应用与促进、安全与保护等活动。」
-/
def domain_d102e837a934_2 : Domain := ⟨"四川省", "成都市", "的数据收集与治理、流通与交易、应用与促进、安全与保护等活动", false⟩
def check_d102e837a934_2 := route domain_d102e837a934_2
theorem rule_d102e837a934_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d102e837a934_2 p c fact other = .included ↔ territory domain_d102e837a934_2 p c ∧
    fact domain_d102e837a934_2.subject = .yes ∧ (domain_d102e837a934_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d102e837a934_2 p c fact other
example : check_d102e837a934_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_d102e837a934_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d102e837a934_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第二条　本条例适用于本市行政区域内的文明行为促进及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进及其相关活动。」
-/
def domain_fb6b8ec3676f_2 : Domain := ⟨"四川省", "成都市", "的文明行为促进及其相关活动", false⟩
def check_fb6b8ec3676f_2 := route domain_fb6b8ec3676f_2
theorem rule_fb6b8ec3676f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fb6b8ec3676f_2 p c fact other = .included ↔ territory domain_fb6b8ec3676f_2 p c ∧
    fact domain_fb6b8ec3676f_2.subject = .yes ∧ (domain_fb6b8ec3676f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fb6b8ec3676f_2 p c fact other
example : check_fb6b8ec3676f_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_fb6b8ec3676f_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fb6b8ec3676f_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第八条　在促进公共场所文明方面，应当遵守下列规定：
（一）遵循公共礼仪，言行举止文明，着装整洁得体，不得随意大声喧哗，不得使用粗俗和低俗、侮辱性和歧视性等言语；
（二）破除陈规陋习，抵制封建迷信、大操大办、人情攀比等活动；
（三）讲究公共卫生，保持公共场所干净整洁，不得随地吐痰、乱扔垃圾，咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时主动佩戴口罩；
（四）尊重他人健康，遵从公共场所控制吸烟相关规定和禁烟标识引导，在非禁烟场所吸烟时合理避开他人，不得乱扔烟头；
（五）控制社会生活噪声，依照规定使用外放音响设施、设备，控制外放音量，不得影响他人正常的工作和生活；
（六）维护公共秩序，遵从各类文明标识的引导，不得违规占用公用道路、沿街铺面的公共地段，依照有关提示和引导观看演出、比赛、展会，文明喝彩助威和交流互动；
（七）爱护公共设施、设备，合理使用和保护园林绿化、文化娱乐、道路照明、城乡绿道等设施；
（八）其他符合公共场所文明要求的行为规范。
分项义务 · 「在促进公共场所文明方面，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_8 := review .obligation 8
theorem rule_fb6b8ec3676f_8 (xs : List Item) :
    check_fb6b8ec3676f_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fb6b8ec3676f_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_8 (List.replicate 8 .yes) = .clear := by decide
example : check_fb6b8ec3676f_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第九条　在建设和谐文明城乡社区方面，应当遵守下列规定：
（一）遵守和弘扬公序良俗，传承历史文脉，自觉保护城乡特色风貌；
（二）爱护社区环境，保持房前屋后干净整洁，及时清理垃圾和杂物；
（三）防止和减轻油烟污染，维护和保持专用烟道畅通，倡导有条件的居民住宅楼安装油烟集中净化处理设施，推广节能环保型炉灶，不得露天焚烧秸秆、杂物和垃圾；
（四）文明饲养宠物，采取控制宠物牵引绳等必要安全措施，避免伤害、惊扰他人，及时清理宠物粪便等废弃物；
（五）遵照有关规定和公约合理使用楼道、阳台外、窗外、屋顶等空间，机动车、非机动车规范有序停放；
（六）爱护社区公用设施设备，不得妨碍公用设施设备正常使用，不得私拉乱接水、电、气、通讯等线路；
（七）防止和减轻室内噪声污染，在室内进行装修装饰作业或者开展娱乐、体育锻炼等活动避免影响邻居正常生活；
（八）保障公共安全，不得高空抛物，防止建筑物附着物和高层住宅悬挂物、搁置物等掉落；
（九）积极支持与配合社区工作者、志愿者等依照有关规定开展的帮扶救助、应急救援等工作；
（十）其他促进城乡社区文明的行为规范。
分项义务 · 「在建设和谐文明城乡社区方面，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_9 := review .obligation 10
theorem rule_fb6b8ec3676f_9 (xs : List Item) :
    check_fb6b8ec3676f_9 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_fb6b8ec3676f_9 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_9 (List.replicate 10 .yes) = .clear := by decide
example : check_fb6b8ec3676f_9 (List.replicate 10 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_9 (List.replicate 9 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十条　在交通活动中，应当遵守下列规定：
（一）文明驾驶，机动车驾驶人不得实施追逐竞驶、违规鸣笛、向车外抛物等行为，在出入口和拥堵缓行路段等道路互相礼让、有序通行，通过积水路段防止积水溅起妨碍他人，停车和下车时避免妨碍他人；
（二）文明营运，营运车辆驾驶人不得实施甩客、欺客和拒载等行为，做到用语文明、服务规范；
（三）文明乘车，公共交通工具乘坐人不得实施滋扰其他乘客、向车外抛物、占座等行为，遵从引导、自觉排队、先下后上，主动为老弱病残孕等有需要的乘客让座；
（四）文明骑行，骑行非机动车不得实施乱穿道路、观看电子设备、违规载人载物等违反交通规则的行为，规范佩戴头盔，注意避让行人和其他车辆；
（五）文明行路，行人不得实施违反交通信号指示、乱穿道路等行为，通过拥挤路段时自觉排队、不推挤他人、不抢行；
（六）爱护和合理使用共享单车、共享汽车等交通工具，按照相关管理规范停放，不得占用盲道、机动车道；
（七）快递、外卖等物流配送从业人员应当遵守交通安全规范，不得实施妨碍道路交通安全的行为；
（八）其他符合交通安全要求的文明行为规范。
分项义务 · 「在交通活动中，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_10 := review .obligation 8
theorem rule_fb6b8ec3676f_10 (xs : List Item) :
    check_fb6b8ec3676f_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fb6b8ec3676f_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_10 (List.replicate 8 .yes) = .clear := by decide
example : check_fb6b8ec3676f_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十一条　在市场活动中，应当遵守下列规定：
（一）遵守诚实信用原则，自觉履行法定和约定义务，按照法律认可的交易方式和习惯及时履约；
（二）遵守商业道德，维护交易安全，做到诚信经营、宣传真实、明码标价，拒绝参与和包庇纵容违规售卖等不文明商业活动；
（三）其他符合诚实信用要求的商业行为规范。
分项义务 · 「在市场活动中，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_11 := review .obligation 3
theorem rule_fb6b8ec3676f_11 (xs : List Item) :
    check_fb6b8ec3676f_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fb6b8ec3676f_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_11 (List.replicate 3 .yes) = .clear := by decide
example : check_fb6b8ec3676f_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十二条　在旅游活动中，应当遵守下列规定：
（一）旅游经营者及其从业人员遵守职业道德，不得损害国家利益、社会公共利益或者他人合法权益；
（二）爱护文物古迹，尊重旅游地历史文化传统、宗教信仰、民族风俗和生活习惯；
（三）遵守景区景点秩序,遵从游玩须知引导，不得采挖破坏植物、违规投喂动物、乱扔垃圾，爱护景区环境、公共设施；
（四）在设有英雄烈士纪念设施等庄严肃穆的景区内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范；
（五）在纪念馆、博物馆、美术馆、宗教场所或者其他景区景点参观时，按照管理单位规定使用录音、摄影、摄像等器材；
（六）产生矛盾纠纷后，礼貌沟通，理性维权；
（七）其他符合旅游文明要求的行为规范。
分项义务 · 「在旅游活动中，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_12 := review .obligation 7
theorem rule_fb6b8ec3676f_12 (xs : List Item) :
    check_fb6b8ec3676f_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fb6b8ec3676f_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_12 (List.replicate 7 .yes) = .clear := by decide
example : check_fb6b8ec3676f_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十三条　在医疗活动中，应当遵守下列规定：
（一）医疗卫生人员应当尊重患者，恪守医德，维护患者合法权益；
（二）医疗卫生人员不得收受患者及其亲友财物，不得利用职务之便谋取不正当利益；
（三）患者及其家属遵守诊疗制度和医疗卫生服务秩序，不得影响医疗卫生人员的诊疗活动；
（四）医患双方通过协商、调解、诉讼等合法途径解决问题和诉求，依法处理医疗纠纷；
（五）其他符合医疗文明要求的行为规范。
分项义务 · 「在医疗活动中，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_13 := review .obligation 5
theorem rule_fb6b8ec3676f_13 (xs : List Item) :
    check_fb6b8ec3676f_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fb6b8ec3676f_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_13 (List.replicate 5 .yes) = .clear := by decide
example : check_fb6b8ec3676f_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十四条　在网络活动中，应当遵守下列规定：
（一）保守国家秘密、商业秘密，尊重他人权益，避免侵犯他人隐私；
（二）不得侵犯知识产权；
（三）文明互动，理性表达，抵制谩骂、恐吓等网络暴力行为；
（四）传播先进文化，抵制恐怖、暴力、迷信、色情、低俗等不良信息；
（五）抵制网络谣言，不造谣、不信谣、不传谣；
（六）其他符合网络文明要求的行为规范。
分项义务 · 「在网络活动中，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_14 := review .obligation 6
theorem rule_fb6b8ec3676f_14 (xs : List Item) :
    check_fb6b8ec3676f_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_fb6b8ec3676f_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_14 (List.replicate 6 .yes) = .clear := by decide
example : check_fb6b8ec3676f_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十五条　在促进生产文明方面，应当遵守下列规定：
（一）鼓励全方位全过程推行绿色生产，推动实现碳达峰、碳中和目标；
（二）鼓励加快推动生产方式绿色化，促进企业循环式生产；
（三）鼓励发展新兴绿色产业，推动传统产业绿色生产精细化；
（四）倡导生产活动中节约水、电、气等能源资源，推广绿色新能源的运用；
（五）其他符合绿色环保生产方式的文明行为。
分项义务 · 「在促进生产文明方面，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_15 := review .obligation 5
theorem rule_fb6b8ec3676f_15 (xs : List Item) :
    check_fb6b8ec3676f_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fb6b8ec3676f_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_15 (List.replicate 5 .yes) = .clear := by decide
example : check_fb6b8ec3676f_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十六条　在促进绿色低碳的文明生活方式方面，应当遵守下列规定：
（一）健康活动，鼓励参与全民阅读、全民健身、爱国卫生等活动；
（二）绿色出行，倡导优先选择步行、骑行、乘坐公共交通工具等方式出行；
（三）文明就餐，倡导适量点餐，推行分餐制，使用公筷公勺，不酗酒、不劝酒，践行"光盘行动"，餐后打包；
（四）理性消费，倡导优先使用可循环利用的产品，拒绝过度包装，减少使用一次性消费品；
（五）移风易俗，倡导崇尚节俭，抵制好逸恶劳，文明节俭操办婚丧嫁娶等事宜；
（六）减少产生生活垃圾，主动做好生活垃圾的源头控制、分类投放、资源化利用；
（七）其他符合绿色健康生活方式的文明行为。
分项义务 · 「在促进绿色低碳的文明生活方式方面，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_16 := review .obligation 7
theorem rule_fb6b8ec3676f_16 (xs : List Item) :
    check_fb6b8ec3676f_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fb6b8ec3676f_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_16 (List.replicate 7 .yes) = .clear := by decide
example : check_fb6b8ec3676f_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文
第十七条　在促进生态文明方面，应当遵守下列规定：
（一）保护生物多样性，维护大熊猫国家公园、龙泉山城市森林公园和自然保护地、川西林盘等生态环境，自觉参加植树造林、养绿护绿等活动；
（二）保护山水林田湖草等自然生态系统，不得向河流、湖泊、湿地等倾倒排泄物、污染物和废弃物；
（三）保护野生动物，不得非法加工、利用、转让野生动物及其产品，避免开展妨碍野生动物生息繁衍的活动；
（四）规范野外生产性和非生产性用火，严格执行政府禁火令，严防森林火灾；
（五）其他符合生态环保要求的文明行为。
分项义务 · 「在促进生态文明方面，应当遵守下列规定：」
-/
def check_fb6b8ec3676f_17 := review .obligation 5
theorem rule_fb6b8ec3676f_17 (xs : List Item) :
    check_fb6b8ec3676f_17 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fb6b8ec3676f_17 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fb6b8ec3676f_17 (List.replicate 5 .yes) = .clear := by decide
example : check_fb6b8ec3676f_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_fb6b8ec3676f_17 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文
第二条　本条例适用于本市行政区域内的文物保护管理活动。
本条例所称的文物包括：
（一）具有历史、艺术、科学价值或者体现天府文化核心内涵的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；
（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、实物、代表性建筑；
（三）历史上各时代珍贵的艺术品、工艺美术品；
（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等；
（五）反映历史上各时代、各民族社会制度、社会生产、社会生活以及体现天府文化鲜明特质的代表性实物。
地域和事项 · 「本条例适用于本市行政区域内的文物保护管理活动。」
-/
def domain_188a14e6b874_2 : Domain := ⟨"四川省", "成都市", "的文物保护管理活动", false⟩
def check_188a14e6b874_2 := route domain_188a14e6b874_2
theorem rule_188a14e6b874_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_188a14e6b874_2 p c fact other = .included ↔ territory domain_188a14e6b874_2 p c ∧
    fact domain_188a14e6b874_2.subject = .yes ∧ (domain_188a14e6b874_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_188a14e6b874_2 p c fact other
example : check_188a14e6b874_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_188a14e6b874_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_188a14e6b874_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市智慧蓉城促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245e68197454
原文
第二条　本条例适用于本市行政区域内智慧蓉城促进及其相关活动。
本条例所称智慧蓉城，是指充分运用大数据、云计算、人工智能等信息技术，建设智慧化场景，推进以城市运行一网统管、政务服务一网通办、经济运行一屏通览、社会诉求一键回应、数据资源一网通享为主要内容的数字化城市管理服务体系建设，打造管理服务精和便捷高效的智慧城市。
地域和事项 · 「本条例适用于本市行政区域内智慧蓉城促进及其相关活动。」
-/
def domain_ebf144c54044_2 : Domain := ⟨"四川省", "成都市", "智慧蓉城促进及其相关活动", false⟩
def check_ebf144c54044_2 := route domain_ebf144c54044_2
theorem rule_ebf144c54044_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ebf144c54044_2 p c fact other = .included ↔ territory domain_ebf144c54044_2 p c ∧
    fact domain_ebf144c54044_2.subject = .yes ∧ (domain_ebf144c54044_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ebf144c54044_2 p c fact other
example : check_ebf144c54044_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_ebf144c54044_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ebf144c54044_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第十一条　新建、改建、扩建公共停车场、专用停车场应当符合下列规定：
（一）设置停车场标志牌、交通标志，划定交通标线、泊位标线，安装车轮定位装置，对停车泊位实施编号管理；
（二）设置停车场的出入口，对进出通道、停车场地应当进行地面硬底化和防滑处理，保持地面坚实、平整；
（三）设置并标明符合规定比例的残疾人专用停车泊位；
（四）设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其正常安全运行；
（五）配置消防器材、设施，并保持消防车通道畅通；
（六）配备通风、照明、防汛、通讯等设施设备，并保障其正常使用；
（七）配置、加装符合国家、四川省以及本市有关规定的电动汽车充电和接入设施，预留建设安装条件；
（八）按照智慧城市建设的有关规定，配建、改造、补建可以兼容的停车场信息管理系统；
（九）法律、法规和相关技术标准、规范规定的其他要求。
既有的停车场不符合前款规定，存在安全隐患的，应当及时整改。
分项义务 · 「新建、改建、扩建公共停车场、专用停车场应当符合下列规定：」
-/
def check_7ec8d810156a_11 := review .obligation 9
theorem rule_7ec8d810156a_11 (xs : List Item) :
    check_7ec8d810156a_11 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7ec8d810156a_11 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7ec8d810156a_11 (List.replicate 9 .yes) = .clear := by decide
example : check_7ec8d810156a_11 (List.replicate 9 .unknown) = .pending := by decide
example : check_7ec8d810156a_11 (List.replicate 8 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第十五条　公安机关根据机动车停车场专项规划、城市道路交通状况和停车需求等情况，经征求社会公众意见，编制道路临时停车泊位规划，向社会公布后实施。
道路临时停车泊位的设置应当遵守下列规定：
（一）保障道路交通有序、安全、畅通，以及车辆和行人通行安全；
（二）集约利用道路资源，按照总量控制、布局合理、规范有序、动态调整的原则合理确定停车泊位数量；
（三）按照国家标准划设道路临时停车泊位标志和标线，对停车泊位进行编号；
（四）符合国家道路临时停车泊位施划规范的其他要求。
公安机关应当建立常态化评估机制，每年对道路临时停车泊位使用情况进行评估，并根据评估结果优化调整。
分项义务 · 「道路临时停车泊位的设置应当遵守下列规定：」
-/
def check_7ec8d810156a_15 := review .obligation 4
theorem rule_7ec8d810156a_15 (xs : List Item) :
    check_7ec8d810156a_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7ec8d810156a_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7ec8d810156a_15 (List.replicate 4 .yes) = .clear := by decide
example : check_7ec8d810156a_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_7ec8d810156a_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第二十五条　机动车停放者应当遵守下列规定：
（一）接受停车场管理人员的指挥调度，按照场内交通标志、标线有序停放车辆，不得占用或者堵塞人行道、应急通道、消防车通道等；
（二）合理使用场内设施、设备，不得破坏停车场相关设施、设备；
（三）及时按照公示的收费标准支付机动车停放服务费；
（四）使用残疾人专用停车泊位的车辆，应当在显著位置放置残疾人专用通行证，非残疾人专用车辆不得占用残疾人专用停车泊位；
（五）非充电需要，未经停车场管理人员同意，不得占用配备有充电设备的公共泊位；
（六）法律、法规规定的其他要求。
分项义务 · 「机动车停放者应当遵守下列规定：」
-/
def check_7ec8d810156a_25 := review .obligation 6
theorem rule_7ec8d810156a_25 (xs : List Item) :
    check_7ec8d810156a_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7ec8d810156a_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7ec8d810156a_25 (List.replicate 6 .yes) = .clear := by decide
example : check_7ec8d810156a_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_7ec8d810156a_25 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第二十八条　公共停车场经营者应当遵守下列规定：
（一）在停车场入口显著位置展示停车场名称、营业执照、备案证明、收费标准、泊位信息和监督电话等内容；
（二）实行政府定价、政府指导价管理的停车场，应当按照规定的收费标准收费；实行市场调节价管理的停车场，应当按照公布的收费标准收费；收费标准包括服务项目、服务内容、计价方法和本条例第二十一条中免费情形；
（三）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范、安全管理责任清单等管理制度和突发事件应急预案；
（四）按照核定的停车泊位停放车辆，不得超额停车，无正当理由不得拒绝提供车辆停放服务；
（五）采取有效措施防止、减轻机动车进出停车场过程中扬尘、噪声污染；
（六）维护停车秩序，保持停车场内通道畅通；
（七）对进出车辆进行登记，并按照规定妥善保管车辆出入登记、视频监控等记录，实时、准确上传停车数据至智能停车综合管理平台；
（八）法律、法规规定的其他事项。
分项义务 · 「公共停车场经营者应当遵守下列规定：」
-/
def check_7ec8d810156a_28 := review .obligation 8
theorem rule_7ec8d810156a_28 (xs : List Item) :
    check_7ec8d810156a_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7ec8d810156a_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7ec8d810156a_28 (List.replicate 8 .yes) = .clear := by decide
example : check_7ec8d810156a_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_7ec8d810156a_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第三十三条　临时停车场向社会提供经营服务的，应当符合下列规定：
（一）设置停车场标志牌、交通标志，划定交通标线、泊位标线；
（二）设置停车场的出入口，对进出通道、停车场地应当进行地面硬底化处理，保持地面坚实、平整；
（三）鼓励临时停车场设置视频监控、出入口控制、车牌识别等安全技术防范系统；配备、加装电动汽车配套充换电基础设施及配套标识标志；设置并标明一定比例的残疾人专用停车泊位；
（四）需要与市政道路接驳通道的，应当征得公安机关以及其他道路主管部门同意；
（五）法律、法规和相关技术标准、规范规定的其他要求。
分项义务 · 「临时停车场向社会提供经营服务的，应当符合下列规定：」
-/
def check_7ec8d810156a_33 := review .obligation 5
theorem rule_7ec8d810156a_33 (xs : List Item) :
    check_7ec8d810156a_33 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7ec8d810156a_33 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7ec8d810156a_33 (List.replicate 5 .yes) = .clear := by decide
example : check_7ec8d810156a_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_7ec8d810156a_33 (List.replicate 4 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十条　道路临时停车泊位经营管理者应当履行下列职责：
（一）设置道路临时停车泊位标志牌，公布管理单位信息、收费标准、泊位数量、停放时段、停放方向、停放车辆类型和监督投诉电话；
（二）制定道路临时停车泊位停车秩序巡查和监管制度，并加强巡检巡查；
（三）按照有关部门的要求进行信息化、智能化建设，通过技术手段实现道路临时停车泊位的智能化管理；
（四）向智能停车综合管理平台实时准确上传动态数据信息；
（五）保持道路临时停车泊位设施正常运行，并妥善保管车辆出入登记、视频或者图片等记录；
（六）负责公安机关规划、调整以及撤销停车泊位标线的设置、清除以及维护工作。
鼓励经营管理者购买道路临时停车泊位责任险。
分项义务 · 「道路临时停车泊位经营管理者应当履行下列职责：」
-/
def check_7ec8d810156a_40 := review .obligation 6
theorem rule_7ec8d810156a_40 (xs : List Item) :
    check_7ec8d810156a_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7ec8d810156a_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7ec8d810156a_40 (List.replicate 6 .yes) = .clear := by decide
example : check_7ec8d810156a_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_7ec8d810156a_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文
第四十一条　在道路临时停车泊位停车应当遵守下列规定：
（一）在允许使用的时段停放车辆，不得妨碍其他车辆、行人通行；
（二）在泊位标线划定区域内按照道路顺行方向停放车辆；
（三）按照允许的车辆类型停放车辆；
（四）及时缴纳城市道路临时停车泊位使用费；
（五）合理使用道路临时停车泊位设施；
（六）因交通管制、突发事件处置、应急抢险等需要车辆立即驶离的，应当服从处置要求；
（七）法律、法规规定的其他要求。
分项义务 · 「在道路临时停车泊位停车应当遵守下列规定：」
-/
def check_7ec8d810156a_41 := review .obligation 7
theorem rule_7ec8d810156a_41 (xs : List Item) :
    check_7ec8d810156a_41 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7ec8d810156a_41 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7ec8d810156a_41 (List.replicate 7 .yes) = .clear := by decide
example : check_7ec8d810156a_41 (List.replicate 7 .unknown) = .pending := by decide
example : check_7ec8d810156a_41 (List.replicate 6 .no) = .wrongCount := by decide

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文
第二条　在本市行政区域内规划、开发、利用、节约、保护和管理水资源，防治水害，适用本条例。
本条例所称水资源，包括地表水、地下水、再生水。
地域和事项 · 「在本市行政区域内规划、开发、利用、节约、保护和管理水资源，防治水害，适用本条例。」
-/
def domain_a0564e1806c3_2 : Domain := ⟨"四川省", "成都市", "规划、开发、利用、节约、保护和管理水资源，防治水害", false⟩
def check_a0564e1806c3_2 := route domain_a0564e1806c3_2
theorem rule_a0564e1806c3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a0564e1806c3_2 p c fact other = .included ↔ territory domain_a0564e1806c3_2 p c ∧
    fact domain_a0564e1806c3_2.subject = .yes ∧ (domain_a0564e1806c3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a0564e1806c3_2 p c fact other
example : check_a0564e1806c3_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_a0564e1806c3_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a0564e1806c3_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二条　本条例适用于本市行政区域内的法律援助工作。
地域和事项 · 「本条例适用于本市行政区域内的法律援助工作。」
-/
def domain_05f22fa19209_2 : Domain := ⟨"四川省", "成都市", "的法律援助工作", false⟩
def check_05f22fa19209_2 := route domain_05f22fa19209_2
theorem rule_05f22fa19209_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_05f22fa19209_2 p c fact other = .included ↔ territory domain_05f22fa19209_2 p c ∧
    fact domain_05f22fa19209_2.subject = .yes ∧ (domain_05f22fa19209_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_05f22fa19209_2 p c fact other
example : check_05f22fa19209_2 "四川省" "成都市" (fun _ => .yes) .no = .included := by decide
example : check_05f22fa19209_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_05f22fa19209_2 "四川省" "成都市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第十九条　申请法律援助应当采用书面形式。以书面形式提出确有困难的，可以口头申请，由法律援助机构工作人员或者代为转交申请的有关机构工作人员作出书面记录，并由申请人签字或者按捺手印确认。
申请法律援助应当提交下列材料：
（一）身份证或者其他有效身份证明，如委托他人代理的，代理人还应当提交有代理权的证明；
（二）经济困难证明或者能够证明其经济困难的其他材料，本条例第十五、十六条规定免于经济困难审查的情形除外；
（三）与申请事项相关的案件材料。
分项义务 · 「申请法律援助应当提交下列材料：」
-/
def check_05f22fa19209_19 := review .obligation 3
theorem rule_05f22fa19209_19 (xs : List Item) :
    check_05f22fa19209_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_05f22fa19209_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_05f22fa19209_19 (List.replicate 3 .yes) = .clear := by decide
example : check_05f22fa19209_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_05f22fa19209_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十一条　有下列情形之一的，法律援助机构可以先行提供法律援助，再进行审查：
（一）距离诉讼、仲裁、行政复议等法定时效届满不足七日的；
（二）依法需要立即采取财产保全、证据保全措施或者先予执行的；
（三）因情况紧急，不及时处理可能引发严重后果的。
先行提供法律援助的，受援人应当在法律援助机构确定的期限内补交申请材料。法律援助机构经审查发现先行提供法律援助的事项不符合法律援助条件的，应当终止法律援助，并由受援人支付已实施的相关费用。
列举情形之一 · 「有下列情形之一的，法律援助机构可以先行提供法律援助，再进行审查：」
-/
def check_05f22fa19209_21 := review .alternative 3
theorem rule_05f22fa19209_21 (xs : List Item) :
    check_05f22fa19209_21 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_05f22fa19209_21 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_05f22fa19209_21 (List.replicate 3 .no) = .clear := by decide
example : check_05f22fa19209_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_05f22fa19209_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第二十六条　负责受理和审查法律援助申请的法律援助机构工作人员有下列情形之一的，应当主动回避：
（一）是法律援助事项的当事人或者当事人的近亲属；
（二）与法律援助事项有利害关系或者其他利益冲突、可能损害受援人利益的。
申请人发现存在上述情形的，可以向法律援助机构申请相关人员回避。
列举情形之一 · 「负责受理和审查法律援助申请的法律援助机构工作人员有下列情形之一的，应当主动回避：」
-/
def check_05f22fa19209_26 := review .alternative 2
theorem rule_05f22fa19209_26 (xs : List Item) :
    check_05f22fa19209_26 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_05f22fa19209_26 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_05f22fa19209_26 (List.replicate 2 .no) = .clear := by decide
example : check_05f22fa19209_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_05f22fa19209_26 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文
第三十九条　有下列情形之一的，法律援助人员应当向法律援助机构报告，法律援助机构经审查核实的，应当作出终止法律援助的决定，并书面通知受援人，同时函告法律援助人员所在机构：
（一）受援人的经济状况发生变化或者其他原因，不再符合法律援助条件的；
（二）案件终止审理或者已被撤销的；
（三）受援人另行委托律师或者其他代理人的；
（四）受援人要求终止法律援助的，但应当通知辩护的情形除外；
（五）受援人以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；
（六）受援人要求法律援助人员为其非法目的提供法律服务的；
（七）受援人故意隐瞒重大案件事实或者提供虚假证据的；
（八）受援人拒绝配合法律援助人员工作，影响法律援助事项正常进行的；
（九）按照本条例第二十一条规定先行提供法律援助，后经审查发现受援人不符合法律援助条件的；
（十）法律法规规定应当终止法律援助的其他情形。
受援人对法律援助机构终止法律援助的决定有异议的，适用本条例关于对不予提供法律援助决定提出异议的有关规定。
受援人无正当理由拒绝法律援助机构指派的法律援助人员的，法律援助机构可以决定终止法律援助。法律援助终止后，受援人不得就同一事项再申请法律援助，但法律另有规定的除外。
列举情形之一 · 「有下列情形之一的，法律援助人员应当向法律援助机构报告，法律援助机构经审查核实的，应当作出终止法律援助的决定，并书面通知受援人，同时函告法律援助人员所在机构：」
-/
def check_05f22fa19209_39 := review .alternative 10
theorem rule_05f22fa19209_39 (xs : List Item) :
    check_05f22fa19209_39 xs = .matched ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 10 xs
example : check_05f22fa19209_39 (.yes :: List.replicate 9 .unknown) = .matched := by decide
example : check_05f22fa19209_39 (List.replicate 10 .no) = .clear := by decide
example : check_05f22fa19209_39 (List.replicate 10 .unknown) = .pending := by decide
example : check_05f22fa19209_39 (List.replicate 9 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
