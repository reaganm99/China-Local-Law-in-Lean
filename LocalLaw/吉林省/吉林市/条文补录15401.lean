import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十一条（节选）　征收营业执照载明的营业场所以外的其他非住宅房屋，房屋征收部门按照下列规定向被征收人支付临时安置费（含越冬采暖补助费）：（一）临时安置费=被征收房屋价值×千分之五×过渡期限（月）；（二）因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月计发违约金，标准为被征房屋价值的千分之二；（三）货币补偿或者产权调换房屋为现房的，按过渡期限三个月支付一次性临时安置费。
连续编号分项核对·列举事项的分项归属
-/
def check_8504fb5c92d5_51 : Rule :=
  ⟨"征收营业执照载明的营业场所以外的其他非住宅房屋，房屋征收部门按照下列规定向被征收人支付临时安置费（含越冬采暖补助费）：", .candidate, ["临时安置费=被征收房屋价值×千分之五×过渡期限（月）", "因房屋征收部门的责任延长过渡期限的，自逾期之月起，按月计发违约金，标准为被征房屋价值的千分之二", "货币补偿或者产权调换房屋为现房的，按过渡期限三个月支付一次性临时安置费"]⟩
theorem rule_8504fb5c92d5_51 (e : Evidence) :
    confirmed check_8504fb5c92d5_51 e = true ↔ e.sameCase = true ∧ e.common check_8504fb5c92d5_51.head = .yes ∧
      (∃ s ∈ check_8504fb5c92d5_51.items, matched check_8504fb5c92d5_51 e s = true) ∧
      (requiresAll check_8504fb5c92d5_51.mode = true → ∀ s ∈ check_8504fb5c92d5_51.items, accounted check_8504fb5c92d5_51 e s = true) :=
  confirmed_iff check_8504fb5c92d5_51 e
set_option maxRecDepth 4096 in
example : tests check_8504fb5c92d5_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第六十一条（节选）　本条例下列用语的含义：（一）供热，是指利用工业余热、地热、核能供热和热电联产、自备电站、燃煤(气、油)锅炉所产生的蒸汽、热水通过管网有偿提供给热用户的生产和生活用热；（二）热源生产企业，是指为供热经营企业提供热能的单位；（三）供热经营企业，是指自备热源或者利用热源生产企业提供的热能从事经营性供热的单位；（四）热电联产，是指热电厂同时生产电能和可用热能的联合生产方式；（五）热用户，是指利用供热经营企业提供的热能为其生产或者生活服务的单位和个人；（六）供热设施，是指用于生产、储存、输配热能的各种设备及附属设施，包括热源厂、锅炉房、输配管网、热力站、阀门井、热计量装置、室内管道、散热设备及附件等。
连续编号分项核对·列举事项的分项归属
-/
def check_2e87e7ba3a0c_61 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["供热，是指利用工业余热、地热、核能供热和热电联产、自备电站、燃煤(气、油)锅炉所产生的蒸汽、热水通过管网有偿提供给热用户的生产和生活用热", "热源生产企业，是指为供热经营企业提供热能的单位", "供热经营企业，是指自备热源或者利用热源生产企业提供的热能从事经营性供热的单位", "热电联产，是指热电厂同时生产电能和可用热能的联合生产方式", "热用户，是指利用供热经营企业提供的热能为其生产或者生活服务的单位和个人", "供热设施，是指用于生产、储存、输配热能的各种设备及附属设施，包括热源厂、锅炉房、输配管网、热力站、阀门井、热计量装置、室内管道、散热设备及附件等"]⟩
theorem rule_2e87e7ba3a0c_61 (e : Evidence) :
    confirmed check_2e87e7ba3a0c_61 e = true ↔ e.sameCase = true ∧ e.common check_2e87e7ba3a0c_61.head = .yes ∧
      (∃ s ∈ check_2e87e7ba3a0c_61.items, matched check_2e87e7ba3a0c_61 e s = true) ∧
      (requiresAll check_2e87e7ba3a0c_61.mode = true → ∀ s ∈ check_2e87e7ba3a0c_61.items, accounted check_2e87e7ba3a0c_61 e s = true) :=
  confirmed_iff check_2e87e7ba3a0c_61 e
set_option maxRecDepth 4096 in
example : tests check_2e87e7ba3a0c_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第九条（节选）　禁止携带犬只进入下列区域：（一）机关、企事业单位办公场所；（二）学校、幼儿园等教育场所；（三）医院、诊所等医疗场所；（四）商场、饭店、宾馆、歌厅等商业经营场所；（五）体育场（馆）、影（剧）院、博物馆等公众文体活动场所；（六）养老机构等特殊群体活动场所；（七）文物保护单位、宗教场所；（八）候车（船、机）室。
连续编号分项核对·列举禁令的行为命中
-/
def check_c3481f729050_9 : Rule :=
  ⟨"禁止携带犬只进入下列区域：", .prohibited, ["机关、企事业单位办公场所", "学校、幼儿园等教育场所", "医院、诊所等医疗场所", "商场、饭店、宾馆、歌厅等商业经营场所", "体育场（馆）、影（剧）院、博物馆等公众文体活动场所", "养老机构等特殊群体活动场所", "文物保护单位、宗教场所", "候车（船、机）室"]⟩
theorem rule_c3481f729050_9 (e : Evidence) :
    confirmed check_c3481f729050_9 e = true ↔ e.sameCase = true ∧ e.common check_c3481f729050_9.head = .yes ∧
      (∃ s ∈ check_c3481f729050_9.items, matched check_c3481f729050_9 e s = true) ∧
      (requiresAll check_c3481f729050_9.mode = true → ∀ s ∈ check_c3481f729050_9.items, accounted check_c3481f729050_9 e s = true) :=
  confirmed_iff check_c3481f729050_9 e
set_option maxRecDepth 4096 in
example : tests check_c3481f729050_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第二十条（节选）　从事营运活动的客运出租汽车驾驶员应当接受管理，并遵守下列规定：（一）按规定携带营运证件；（二）按照乘客要求的合理路线行驶，使用计价器，按计价器显示金额收费并付给票据，遇有计价器损坏、失准、显示不全或无票据时，不得营运载客；（三）不得将客运出租汽车交给非本车驾驶人员驾驶；（四）不得隐匿乘客遗失财物；（五）不得拒绝载客或以欺骗、威胁等方式强行拉客；（六）不得利用车辆进行违法犯罪活动，发现有违法犯罪嫌疑的，应当及时报告公安机关；（七）按照公安交通管理机关确定的路线、停靠站点行驶、停靠；（八）遵守客运服务规范的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_0c7313950453_20 : Rule :=
  ⟨"从事营运活动的客运出租汽车驾驶员应当接受管理，并遵守下列规定：", .duty, ["按规定携带营运证件", "按照乘客要求的合理路线行驶，使用计价器，按计价器显示金额收费并付给票据，遇有计价器损坏、失准、显示不全或无票据时，不得营运载客", "不得将客运出租汽车交给非本车驾驶人员驾驶", "不得隐匿乘客遗失财物", "不得拒绝载客或以欺骗、威胁等方式强行拉客", "不得利用车辆进行违法犯罪活动，发现有违法犯罪嫌疑的，应当及时报告公安机关", "按照公安交通管理机关确定的路线、停靠站点行驶、停靠", "遵守客运服务规范的其他规定"]⟩
theorem rule_0c7313950453_20 (e : Evidence) :
    confirmed check_0c7313950453_20 e = true ↔ e.sameCase = true ∧ e.common check_0c7313950453_20.head = .yes ∧
      (∃ s ∈ check_0c7313950453_20.items, matched check_0c7313950453_20 e s = true) ∧
      (requiresAll check_0c7313950453_20.mode = true → ∀ s ∈ check_0c7313950453_20.items, accounted check_0c7313950453_20 e s = true) :=
  confirmed_iff check_0c7313950453_20 e
set_option maxRecDepth 4096 in
example : tests check_0c7313950453_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第六条（节选）　县（市）区人民政府（含直接管辖乡镇政府、街道办事处的开发区管委会）住房保障和城乡建设行政管理部门是本辖区房屋安全的行政主管部门，负责本辖区内的房屋安全管理工作，其主要职责是：（一）贯彻执行有关房屋安全管理的法律、法规、规章；（二）房屋结构拆改的审批及竣工验收；（三）监督检查房屋安全；（四）编制本辖区的房屋安全应急预案；（五）组织房屋所有权人、使用人及物业服务企业对房屋安全隐患进行治理，组织对危险房屋的应急抢险；（六）负责危险房屋排险解危备案工作；（七）受理与房屋安全有关的信访、投诉。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_2b4bde82e44b_6 : Rule :=
  ⟨"县（市）区人民政府（含直接管辖乡镇政府、街道办事处的开发区管委会）住房保障和城乡建设行政管理部门是本辖区房屋安全的行政主管部门，负责本辖区内的房屋安全管理工作，其主要职责是：", .role, ["贯彻执行有关房屋安全管理的法律、法规、规章", "房屋结构拆改的审批及竣工验收", "监督检查房屋安全", "编制本辖区的房屋安全应急预案", "组织房屋所有权人、使用人及物业服务企业对房屋安全隐患进行治理，组织对危险房屋的应急抢险", "负责危险房屋排险解危备案工作", "受理与房屋安全有关的信访、投诉"]⟩
theorem rule_2b4bde82e44b_6 (e : Evidence) :
    confirmed check_2b4bde82e44b_6 e = true ↔ e.sameCase = true ∧ e.common check_2b4bde82e44b_6.head = .yes ∧
      (∃ s ∈ check_2b4bde82e44b_6.items, matched check_2b4bde82e44b_6 e s = true) ∧
      (requiresAll check_2b4bde82e44b_6.mode = true → ∀ s ∈ check_2b4bde82e44b_6.items, accounted check_2b4bde82e44b_6 e s = true) :=
  confirmed_iff check_2b4bde82e44b_6 e
set_option maxRecDepth 4096 in
example : tests check_2b4bde82e44b_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第七条（节选）　街道办事处（乡镇人民政府）应当明确房屋安全管理的责任机构和责任人员负责本辖区下列房屋安全管理工作：（一）房屋安全隐患的排查、登记、上报；（二）协助组织房屋安全隐患的治理和危险房屋的应急抢险；（三）受理与房屋安全相关的信访、投诉。
连续编号分项核对·列举事项的分项归属
-/
def check_2b4bde82e44b_7 : Rule :=
  ⟨"街道办事处（乡镇人民政府）应当明确房屋安全管理的责任机构和责任人员负责本辖区下列房屋安全管理工作：", .candidate, ["房屋安全隐患的排查、登记、上报", "协助组织房屋安全隐患的治理和危险房屋的应急抢险", "受理与房屋安全相关的信访、投诉"]⟩
theorem rule_2b4bde82e44b_7 (e : Evidence) :
    confirmed check_2b4bde82e44b_7 e = true ↔ e.sameCase = true ∧ e.common check_2b4bde82e44b_7.head = .yes ∧
      (∃ s ∈ check_2b4bde82e44b_7.items, matched check_2b4bde82e44b_7 e s = true) ∧
      (requiresAll check_2b4bde82e44b_7.mode = true → ∀ s ∈ check_2b4bde82e44b_7.items, accounted check_2b4bde82e44b_7 e s = true) :=
  confirmed_iff check_2b4bde82e44b_7 e
set_option maxRecDepth 4096 in
example : tests check_2b4bde82e44b_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第八条（节选）　社区居民委员会在街道办事处的指导下，履行下列房屋安全管理义务：（一）督促房屋所有权人、使用人及物业服务企业对出现安全隐患的房屋进行修缮；（二）对擅自拆改房屋的行为进行制止，并向有关部门报告；（三）调解房屋安全纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_2b4bde82e44b_8 : Rule :=
  ⟨"社区居民委员会在街道办事处的指导下，履行下列房屋安全管理义务：", .candidate, ["督促房屋所有权人、使用人及物业服务企业对出现安全隐患的房屋进行修缮", "对擅自拆改房屋的行为进行制止，并向有关部门报告", "调解房屋安全纠纷"]⟩
theorem rule_2b4bde82e44b_8 (e : Evidence) :
    confirmed check_2b4bde82e44b_8 e = true ↔ e.sameCase = true ∧ e.common check_2b4bde82e44b_8.head = .yes ∧
      (∃ s ∈ check_2b4bde82e44b_8.items, matched check_2b4bde82e44b_8 e s = true) ∧
      (requiresAll check_2b4bde82e44b_8.mode = true → ∀ s ∈ check_2b4bde82e44b_8.items, accounted check_2b4bde82e44b_8 e s = true) :=
  confirmed_iff check_2b4bde82e44b_8 e
set_option maxRecDepth 4096 in
example : tests check_2b4bde82e44b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十一条（节选）　土地使用权出让最高年限按下列用途确定：（一）居住用地七十年；（二）工业用地五十年；（三）教育、科技、文化、卫生、体育用地五十年；（四）商业、旅游、娱乐用地四十年；（五）综合或者其他用地五十年。
连续编号分项核对·列举事项的分项归属
-/
def check_a7efacf4f037_11 : Rule :=
  ⟨"土地使用权出让最高年限按下列用途确定：", .candidate, ["居住用地七十年", "工业用地五十年", "教育、科技、文化、卫生、体育用地五十年", "商业、旅游、娱乐用地四十年", "综合或者其他用地五十年"]⟩
theorem rule_a7efacf4f037_11 (e : Evidence) :
    confirmed check_a7efacf4f037_11 e = true ↔ e.sameCase = true ∧ e.common check_a7efacf4f037_11.head = .yes ∧
      (∃ s ∈ check_a7efacf4f037_11.items, matched check_a7efacf4f037_11 e s = true) ∧
      (requiresAll check_a7efacf4f037_11.mode = true → ∀ s ∈ check_a7efacf4f037_11.items, accounted check_a7efacf4f037_11 e s = true) :=
  confirmed_iff check_a7efacf4f037_11 e
set_option maxRecDepth 4096 in
example : tests check_a7efacf4f037_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八条（节选）　社区居民委员会（村民委员会）在街道办事处（乡镇人民政府）的指导下，履行下列物业管理义务：（一）指导、监督物业服务企业的物业服务和业主大会、业主委员会及业主物业自行管理活动；（二）配合街道办事处（乡镇人民政府）组织召开首次业主大会会议和业主委员会换届工作；（三）调解物业管理活动纠纷；（四）劝阻违法拆改房屋和私自搭建建（构）筑物、损坏公共设施等行为，并向有关部门报告。
连续编号分项核对·列举事项的分项归属
-/
def check_eb7a7c354e0f_8 : Rule :=
  ⟨"社区居民委员会（村民委员会）在街道办事处（乡镇人民政府）的指导下，履行下列物业管理义务：", .candidate, ["指导、监督物业服务企业的物业服务和业主大会、业主委员会及业主物业自行管理活动", "配合街道办事处（乡镇人民政府）组织召开首次业主大会会议和业主委员会换届工作", "调解物业管理活动纠纷", "劝阻违法拆改房屋和私自搭建建（构）筑物、损坏公共设施等行为，并向有关部门报告"]⟩
theorem rule_eb7a7c354e0f_8 (e : Evidence) :
    confirmed check_eb7a7c354e0f_8 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_8.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_8.items, matched check_eb7a7c354e0f_8 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_8.mode = true → ∀ s ∈ check_eb7a7c354e0f_8.items, accounted check_eb7a7c354e0f_8 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_8 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十二条（节选）　物业服务企业应当履行下列义务：（一）按照物业服务合同约定的服务内容、标准提供服务，收取物业服务费时使用专用发票；（二）被开发建设单位或者业主大会选聘后，及时备案，并交纳物业服务保证金；（三）每半年公布一次物业服务费用的收支情况明细；（四）听取业主、业主大会、业主委员会对有关物业管理活动的意见和建议，并接受监督；（五）制止违反治安、消防、环保、装饰装修等方面规定的行为，并向相关部门报告；（六）建立物业共用部位、共用设施设备的使用、公共秩序、环境卫生维护、突发事件处理等方面的规章制度。
连续编号分项核对·逐项要求的履行记录
-/
def check_eb7a7c354e0f_32 : Rule :=
  ⟨"物业服务企业应当履行下列义务：", .duty, ["按照物业服务合同约定的服务内容、标准提供服务，收取物业服务费时使用专用发票", "被开发建设单位或者业主大会选聘后，及时备案，并交纳物业服务保证金", "每半年公布一次物业服务费用的收支情况明细", "听取业主、业主大会、业主委员会对有关物业管理活动的意见和建议，并接受监督", "制止违反治安、消防、环保、装饰装修等方面规定的行为，并向相关部门报告", "建立物业共用部位、共用设施设备的使用、公共秩序、环境卫生维护、突发事件处理等方面的规章制度"]⟩
theorem rule_eb7a7c354e0f_32 (e : Evidence) :
    confirmed check_eb7a7c354e0f_32 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_32.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_32.items, matched check_eb7a7c354e0f_32 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_32.mode = true → ∀ s ∈ check_eb7a7c354e0f_32.items, accounted check_eb7a7c354e0f_32 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_32 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_32 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十三条（节选）　新建住宅物业及向两个以上业主出售的非住宅物业交付使用前，县（市）、区物业行政主管部门应当对下列资料进行查验：（一）质量监督、规划、消防、水、电、气、暖、通讯、有线电视、电梯等配套设施及验收合格文件；（二）水、电、气、暖、通讯、有线电视等专业管理单位移交协议；（三）物业专项维修资金全额交存证明；（四）物业维修保证金交存证明。
连续编号分项核对·列举事项的分项归属
-/
def check_eb7a7c354e0f_43 : Rule :=
  ⟨"新建住宅物业及向两个以上业主出售的非住宅物业交付使用前，县（市）、区物业行政主管部门应当对下列资料进行查验：", .candidate, ["质量监督、规划、消防、水、电、气、暖、通讯、有线电视、电梯等配套设施及验收合格文件", "水、电、气、暖、通讯、有线电视等专业管理单位移交协议", "物业专项维修资金全额交存证明", "物业维修保证金交存证明"]⟩
theorem rule_eb7a7c354e0f_43 (e : Evidence) :
    confirmed check_eb7a7c354e0f_43 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_43.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_43.items, matched check_eb7a7c354e0f_43 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_43.mode = true → ∀ s ∈ check_eb7a7c354e0f_43.items, accounted check_eb7a7c354e0f_43 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_43 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第四十七条（节选）　物业管理区域由县（市）区物业行政主管部门按下列原则划分：（一）配套设施设备共用的；（二）位于同一社区或者位置靠近的；（三）原有住宅物业界线已经自然形成，且无争议的；（四）商贸、办公、医院、学校、工厂、仓储等非住宅物业及单幢商住楼宇具有独立共用设施设备，并且能够封闭管理的；（五）县（市）区物业行政主管部门认为有必要划分为一个物业管理区域的。
连续编号分项核对·列举事项的分项归属
-/
def check_eb7a7c354e0f_47 : Rule :=
  ⟨"物业管理区域由县（市）区物业行政主管部门按下列原则划分：", .candidate, ["配套设施设备共用的", "位于同一社区或者位置靠近的", "原有住宅物业界线已经自然形成，且无争议的", "商贸、办公、医院、学校、工厂、仓储等非住宅物业及单幢商住楼宇具有独立共用设施设备，并且能够封闭管理的", "县（市）区物业行政主管部门认为有必要划分为一个物业管理区域的"]⟩
theorem rule_eb7a7c354e0f_47 (e : Evidence) :
    confirmed check_eb7a7c354e0f_47 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_47.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_47.items, matched check_eb7a7c354e0f_47 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_47.mode = true → ∀ s ∈ check_eb7a7c354e0f_47.items, accounted check_eb7a7c354e0f_47 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_47 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十一条（节选）　下列费用不得从物业专项维修资金中列支：（一）依法应当由开发建设单位或者施工单位承担的住宅共用部位、共用设施设备维修、更新和改造费用；（二）依法应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用；（三）应当由当事人承担的因人为损坏住宅共用部位、共用设施设备所需的修复费用；（四）根据物业服务合同约定，应当由物业服务企业承担的住宅共用部位、共用设施设备的维修和养护费用。
连续编号分项核对·列举禁令的行为命中
-/
def check_eb7a7c354e0f_81 : Rule :=
  ⟨"下列费用不得从物业专项维修资金中列支：", .prohibited, ["依法应当由开发建设单位或者施工单位承担的住宅共用部位、共用设施设备维修、更新和改造费用", "依法应当由相关单位承担的供水、供电、供气、供热、通讯、有线电视等管线和设施设备的维修、养护费用", "应当由当事人承担的因人为损坏住宅共用部位、共用设施设备所需的修复费用", "根据物业服务合同约定，应当由物业服务企业承担的住宅共用部位、共用设施设备的维修和养护费用"]⟩
theorem rule_eb7a7c354e0f_81 (e : Evidence) :
    confirmed check_eb7a7c354e0f_81 e = true ↔ e.sameCase = true ∧ e.common check_eb7a7c354e0f_81.head = .yes ∧
      (∃ s ∈ check_eb7a7c354e0f_81.items, matched check_eb7a7c354e0f_81 e s = true) ∧
      (requiresAll check_eb7a7c354e0f_81.mode = true → ∀ s ∈ check_eb7a7c354e0f_81.items, accounted check_eb7a7c354e0f_81 e s = true) :=
  confirmed_iff check_eb7a7c354e0f_81 e
set_option maxRecDepth 4096 in
example : tests check_eb7a7c354e0f_81 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第十三条（节选）　电梯使用单位按照以下规定确定：（一）新安装未移交所有权人的，项目建设单位是使用单位；（二）单一产权且自行管理的，电梯所有权人是使用单位；（三）委托物业服务企业等市场主体管理的，受委托方是使用单位；（四）出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，当事人另有约定的，从其约定；（五）属于共有产权的，共有人可以委托物业服务单位或者其他管理人管理电梯，受委托方是使用单位；共有人未委托的，共有人或者实际管理人是使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_757531087719_13 : Rule :=
  ⟨"电梯使用单位按照以下规定确定：", .candidate, ["新安装未移交所有权人的，项目建设单位是使用单位", "单一产权且自行管理的，电梯所有权人是使用单位", "委托物业服务企业等市场主体管理的，受委托方是使用单位", "出租房屋内安装的电梯或者出租电梯的，出租单位是使用单位，当事人另有约定的，从其约定", "属于共有产权的，共有人可以委托物业服务单位或者其他管理人管理电梯，受委托方是使用单位；共有人未委托的，共有人或者实际管理人是使用单位"]⟩
theorem rule_757531087719_13 (e : Evidence) :
    confirmed check_757531087719_13 e = true ↔ e.sameCase = true ∧ e.common check_757531087719_13.head = .yes ∧
      (∃ s ∈ check_757531087719_13.items, matched check_757531087719_13 e s = true) ∧
      (requiresAll check_757531087719_13.mode = true → ∀ s ∈ check_757531087719_13.items, accounted check_757531087719_13 e s = true) :=
  confirmed_iff check_757531087719_13 e
set_option maxRecDepth 4096 in
example : tests check_757531087719_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
