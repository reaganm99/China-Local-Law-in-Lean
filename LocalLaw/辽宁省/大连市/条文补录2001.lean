import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十一条（节选）　提请市人大常委会会议审议的重大事项议案或者报告，一般应当包括以下内容：（一）重大事项基本情况和需要解决的问题；（二）与重大事项有关的法律、法规和政策依据；（三）重大事项的决策方案或者可行性报告；（四）公众参与、专家论证、风险评估、合法性审查、集体讨论决定的情况；（五）有关方面对重大事项的意见、建议以及协商、协调情况；（六）与该重大事项有关的其他资料。
清单义务适用
-/
def check_99d4e1d7223e_11 : Rule := ⟨.duty, "提请市人大常委会会议审议的重大事项议案或者报告，一般应当包括以下内容：", ["重大事项基本情况和需要解决的问题", "与重大事项有关的法律、法规和政策依据", "重大事项的决策方案或者可行性报告", "公众参与、专家论证、风险评估、合法性审查、集体讨论决定的情况", "有关方面对重大事项的意见、建议以及协商、协调情况", "与该重大事项有关的其他资料"]⟩
theorem rule_99d4e1d7223e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_99d4e1d7223e_11.items[k]? = some s) (a : eligible e s) :
    review check_99d4e1d7223e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_99d4e1d7223e_11 e k s h a
example : tests check_99d4e1d7223e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十二条（节选）　禁止实施下列违法用水行为：（一）在水表后（指水流方向）接管取水的；（二）损坏、改装、倒装、私自拆装水表的；（三）私自开启水表封印的；（四）对磁卡水表的磁卡非法充值的；（五）擅自使用消防用水的；（六）其他盗用公共供水的行为。
清单禁止适用
-/
def check_eebe28fada6e_32 : Rule := ⟨.prohibition, "禁止实施下列违法用水行为：", ["在水表后（指水流方向）接管取水的", "损坏、改装、倒装、私自拆装水表的", "私自开启水表封印的", "对磁卡水表的磁卡非法充值的", "擅自使用消防用水的", "其他盗用公共供水的行为"]⟩
theorem rule_eebe28fada6e_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_eebe28fada6e_32.items[k]? = some s) (a : eligible e s) :
    review check_eebe28fada6e_32 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_eebe28fada6e_32 e k s h a
example : tests check_eebe28fada6e_32 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第七条（节选）　医疗卫生设施规划应当包括以下内容：（一）规划目标、原则、期限和范围；（二）医疗卫生设施总体布局；（三）各类医疗卫生设施布局；（四）各类医疗卫生设施的功能、数量和建设规模；（五）各类医疗卫生设施规划用地面积及配置标准；（六）保障措施；（七）其他相关内容。
清单义务适用
-/
def check_4aac768808f1_7 : Rule := ⟨.duty, "医疗卫生设施规划应当包括以下内容：", ["规划目标、原则、期限和范围", "医疗卫生设施总体布局", "各类医疗卫生设施布局", "各类医疗卫生设施的功能、数量和建设规模", "各类医疗卫生设施规划用地面积及配置标准", "保障措施", "其他相关内容"]⟩
theorem rule_4aac768808f1_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_4aac768808f1_7.items[k]? = some s) (a : eligible e s) :
    review check_4aac768808f1_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4aac768808f1_7 e k s h a
example : tests check_4aac768808f1_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十九条（节选）　历史城区、历史片区、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区的保护责任人应当履行下列保护责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、空间尺度和历史环境要素的完整性；（二）保持保护范围内空间环境的整洁美观；（三）采取有效措施做好防火、防洪防汛、防震、防地质灾害等工作；（四）法律、法规规定的其他保护责任。
清单义务适用
-/
def check_2028b2c6187d_29 : Rule := ⟨.duty, "历史城区、历史片区、历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区的保护责任人应当履行下列保护责任：", ["保持保护范围内建筑物、构筑物的传统格局、历史风貌、空间尺度和历史环境要素的完整性", "保持保护范围内空间环境的整洁美观", "采取有效措施做好防火、防洪防汛、防震、防地质灾害等工作", "法律、法规规定的其他保护责任"]⟩
theorem rule_2028b2c6187d_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_2028b2c6187d_29.items[k]? = some s) (a : eligible e s) :
    review check_2028b2c6187d_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2028b2c6187d_29 e k s h a
example : tests check_2028b2c6187d_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十五条（节选）　市场开办者应当履行下列经营管理职责：（一）在市场设立投诉点接受投诉、进行调解，配合消费者协会和有关行政管理部门对消费争议的调查与处理；（二）设置符合规定数量和质量要求的复检计量器具；（三）按照商品属性对场内商品进行划行归类，合理布局；（四）制止场内占道、搭建、扩摊、流动经营行为，以及市场规划区范围内的场外违法经营行为，保证通道畅通、环境整洁；（五）接受有关行政管理部门监督，并协助有关行政管理部门制止场内经营者制售假冒伪劣商品及其他扰乱市场经营秩序的行为；（六）督促场内经营者遵守有关法律、法规和执行进货检查验收、索证索票、台账登记、信誉卡等制度；（七）统计市场交易情况，并定期向当地工商部门报送；（八）依法应当履行的其他经营管理职责。
清单义务适用
-/
def check_ba7d9dd75abb_15 : Rule := ⟨.duty, "市场开办者应当履行下列经营管理职责：", ["在市场设立投诉点接受投诉、进行调解，配合消费者协会和有关行政管理部门对消费争议的调查与处理", "设置符合规定数量和质量要求的复检计量器具", "按照商品属性对场内商品进行划行归类，合理布局", "制止场内占道、搭建、扩摊、流动经营行为，以及市场规划区范围内的场外违法经营行为，保证通道畅通、环境整洁", "接受有关行政管理部门监督，并协助有关行政管理部门制止场内经营者制售假冒伪劣商品及其他扰乱市场经营秩序的行为", "督促场内经营者遵守有关法律、法规和执行进货检查验收、索证索票、台账登记、信誉卡等制度", "统计市场交易情况，并定期向当地工商部门报送", "依法应当履行的其他经营管理职责"]⟩
theorem rule_ba7d9dd75abb_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba7d9dd75abb_15.items[k]? = some s) (a : eligible e s) :
    review check_ba7d9dd75abb_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba7d9dd75abb_15 e k s h a
example : tests check_ba7d9dd75abb_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第六条（节选）　乡镇人民政府、街道办事处依法履行基层社会治理工作中的综合管理、统筹协调和应急处置等职权，并承担下列职责：（一）支持和指导居（村）民委员会依法自治，参与基层社会治理；（二）统筹辖区资源，组织动员辖区单位和各类社会组织参与基层社会治理；（三）组织开展法治宣传教育以及公共法律服务工作；（四）健全矛盾纠纷多元化解机制，预防、排查、化解基层矛盾纠纷；（五）根据区（市）县人民政府的统一安排，组织实施环境整治、消防安全整治、突发事件应对等工作；（六）对居（村）民委员会完成基层社会治理目标、管理与服务效能、经费使用等进行监督检查；（七）负责本辖区网格化管理服务具体工作；（八）其他应当依法承担的职责。
清单职责适用
-/
def check_39094a5725f9_6 : Rule := ⟨.responsibility, "乡镇人民政府、街道办事处依法履行基层社会治理工作中的综合管理、统筹协调和应急处置等职权，并承担下列职责：", ["支持和指导居（村）民委员会依法自治，参与基层社会治理", "统筹辖区资源，组织动员辖区单位和各类社会组织参与基层社会治理", "组织开展法治宣传教育以及公共法律服务工作", "健全矛盾纠纷多元化解机制，预防、排查、化解基层矛盾纠纷", "根据区（市）县人民政府的统一安排，组织实施环境整治、消防安全整治、突发事件应对等工作", "对居（村）民委员会完成基层社会治理目标、管理与服务效能、经费使用等进行监督检查", "负责本辖区网格化管理服务具体工作", "其他应当依法承担的职责"]⟩
theorem rule_39094a5725f9_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_39094a5725f9_6.items[k]? = some s) (a : eligible e s) :
    review check_39094a5725f9_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_39094a5725f9_6 e k s h a
example : tests check_39094a5725f9_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第六条（节选）　任何单位和个人不得从事下列活动：（一）侵占、拆除、损毁引水供水工程设施；（二）覆盖、涂改、损坏引水供水工程设施所设的永久性标志和测量标志；（三）在引水供水工程设施保护范围内打井、钻探、取土、挖沙；（四）擅自在输水河道挖沙；（五）在暗渠、原水输水管道顶部和护坡栽树、堆放物料或者进行建筑；（六）在海底输水管道保护范围内打桩、抛锚、拖锚、底拖捕捞、张网、养殖；（七）其他危害引水供水工程设施安全的活动。
清单禁止适用
-/
def check_f432d589e71f_6 : Rule := ⟨.prohibition, "任何单位和个人不得从事下列活动：", ["侵占、拆除、损毁引水供水工程设施", "覆盖、涂改、损坏引水供水工程设施所设的永久性标志和测量标志", "在引水供水工程设施保护范围内打井、钻探、取土、挖沙", "擅自在输水河道挖沙", "在暗渠、原水输水管道顶部和护坡栽树、堆放物料或者进行建筑", "在海底输水管道保护范围内打桩、抛锚、拖锚、底拖捕捞、张网、养殖", "其他危害引水供水工程设施安全的活动"]⟩
theorem rule_f432d589e71f_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f432d589e71f_6.items[k]? = some s) (a : eligible e s) :
    review check_f432d589e71f_6 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f432d589e71f_6 e k s h a
example : tests check_f432d589e71f_6 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第九条（节选）　志愿者享有以下权利：（一）自愿加入或者退出志愿服务组织；（二）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；（三）获得真实、准确、完整的志愿服务活动信息；（四）获得与所从事的志愿服务活动相关的教育和培训；（五）获得与所从事的志愿服务活动相关的必要条件和保障；（六）法律、法规规定的其他权利。
清单权利适用
-/
def check_674908747713_9 : Rule := ⟨.right, "志愿者享有以下权利：", ["自愿加入或者退出志愿服务组织", "根据自己的意愿和时间、能力等条件，选择参加志愿服务活动", "获得真实、准确、完整的志愿服务活动信息", "获得与所从事的志愿服务活动相关的教育和培训", "获得与所从事的志愿服务活动相关的必要条件和保障", "法律、法规规定的其他权利"]⟩
theorem rule_674908747713_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_674908747713_9.items[k]? = some s) (a : eligible e s) :
    review check_674908747713_9 e (k+1) = resolve .right (e.acted s) :=
  applicable check_674908747713_9 e k s h a
example : tests check_674908747713_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第二十三条（节选）　签订书面志愿服务协议应当包括下列主要内容：（一）志愿服务活动的内容、时间和地点；（二）志愿服务物质保障；（三）风险保障措施；（四）相关责任条款；（五）争议解决方式；（六）需要明确的其他事项。
清单义务适用
-/
def check_674908747713_23 : Rule := ⟨.duty, "签订书面志愿服务协议应当包括下列主要内容：", ["志愿服务活动的内容、时间和地点", "志愿服务物质保障", "风险保障措施", "相关责任条款", "争议解决方式", "需要明确的其他事项"]⟩
theorem rule_674908747713_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_674908747713_23.items[k]? = some s) (a : eligible e s) :
    review check_674908747713_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_674908747713_23 e k s h a
example : tests check_674908747713_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第五条（节选）　市及区（市）县精神文明建设工作机构负责推进本行政区域内的文明行为促进工作，履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）指导、协调、督促、检查相关单位文明行为促进工作；（三）组织社会文明风尚行动，开展文明创建活动，总结推广先进经验；（四）指导、协调新闻媒体开展文明行为促进的宣传和舆论监督；（五）督导相关单位受理并按照规定办理有关建议和投诉；（六）做好其他有关文明行为促进工作。
清单职责适用
-/
def check_32261f92ae51_5 : Rule := ⟨.responsibility, "市及区（市）县精神文明建设工作机构负责推进本行政区域内的文明行为促进工作，履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "指导、协调、督促、检查相关单位文明行为促进工作", "组织社会文明风尚行动，开展文明创建活动，总结推广先进经验", "指导、协调新闻媒体开展文明行为促进的宣传和舆论监督", "督导相关单位受理并按照规定办理有关建议和投诉", "做好其他有关文明行为促进工作"]⟩
theorem rule_32261f92ae51_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_32261f92ae51_5.items[k]? = some s) (a : eligible e s) :
    review check_32261f92ae51_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_32261f92ae51_5 e k s h a
example : tests check_32261f92ae51_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三十一条（节选）　业主委员会履行以下职责：（一）执行业主大会的决定和决议；（二）召集业主大会会议，报告物业管理实施情况；（三）代表业主与业主大会选聘的物业服务人签订物业服务合同；（四）及时了解业主、物业使用人的意见和建议，监督和支持物业服务人履行物业服务合同；（五）监督管理规约的实施；（六）调解业主之间因物业使用、维护和管理产生的纠纷；（七）督促业主按时交纳物业服务费及其他相关费用；（八）组织和监督住宅专项维修资金的筹集和使用；（九）整理、保存物业相关图纸、档案以及业主大会、业主委员会会议记录等资料；（十）业主大会赋予的其他职责。
清单职责适用
-/
def check_588eaf6617b7_31 : Rule := ⟨.responsibility, "业主委员会履行以下职责：", ["执行业主大会的决定和决议", "召集业主大会会议，报告物业管理实施情况", "代表业主与业主大会选聘的物业服务人签订物业服务合同", "及时了解业主、物业使用人的意见和建议，监督和支持物业服务人履行物业服务合同", "监督管理规约的实施", "调解业主之间因物业使用、维护和管理产生的纠纷", "督促业主按时交纳物业服务费及其他相关费用", "组织和监督住宅专项维修资金的筹集和使用", "整理、保存物业相关图纸、档案以及业主大会、业主委员会会议记录等资料", "业主大会赋予的其他职责"]⟩
theorem rule_588eaf6617b7_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_588eaf6617b7_31.items[k]? = some s) (a : eligible e s) :
    review check_588eaf6617b7_31 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_588eaf6617b7_31 e k s h a
example : tests check_588eaf6617b7_31 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十九条（节选）　对信用状况良好的社会信用主体，行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等在法定权限范围内可以采取下列激励措施：（一）在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施；（二）在实施财政性资金项目安排、招商引资配套优惠政策等各类政府优惠政策中，同等条件下列为优先选择对象；（三）在有关公共资源交易活动中，依法依约给予信用加分等措施；（四）在教育、就业、创业、社会保障等领域，给予重点支持和优先考虑；（五）在日常或专项检查中合理降低检查频次；（六）在“信用中国（辽宁大连）”网站或者相关媒体上宣传推介；（七）国家和省、市规定的其他激励措施。
清单许可适用
-/
def check_d15e3820234d_29 : Rule := ⟨.option, "对信用状况良好的社会信用主体，行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等在法定权限范围内可以采取下列激励措施：", ["在行政管理和公共服务过程中，实施绿色通道、容缺受理等便利化措施", "在实施财政性资金项目安排、招商引资配套优惠政策等各类政府优惠政策中，同等条件下列为优先选择对象", "在有关公共资源交易活动中，依法依约给予信用加分等措施", "在教育、就业、创业、社会保障等领域，给予重点支持和优先考虑", "在日常或专项检查中合理降低检查频次", "在“信用中国（辽宁大连）”网站或者相关媒体上宣传推介", "国家和省、市规定的其他激励措施"]⟩
theorem rule_d15e3820234d_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_d15e3820234d_29.items[k]? = some s) (a : eligible e s) :
    review check_d15e3820234d_29 e (k+1) = resolve .option (e.acted s) :=
  applicable check_d15e3820234d_29 e k s h a
example : tests check_d15e3820234d_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十四条（节选）　市、区（市）县人民政府及其知识产权主管部门应当采取下列措施强化知识产权服务：（一）建立健全知识产权公共服务体系，制定并公布知识产权公共服务事项清单，完善一站式知识产权公共服务供给机制，指导和帮助经营主体规范内部知识产权管理，提升经营主体创造、运用和保护知识产权的能力；（二）对新能源、高端装备制造等新兴产业领域的经营主体，畅通专利快速预审通道，快速有效保护创新成果；（三）建立健全海外知识产权纠纷应对指导及定期会商机制，及时发布风险预警提示，强化经营主体海外维权援助。
清单义务适用
-/
def check_7ac28435bc4a_14 : Rule := ⟨.duty, "市、区（市）县人民政府及其知识产权主管部门应当采取下列措施强化知识产权服务：", ["建立健全知识产权公共服务体系，制定并公布知识产权公共服务事项清单，完善一站式知识产权公共服务供给机制，指导和帮助经营主体规范内部知识产权管理，提升经营主体创造、运用和保护知识产权的能力", "对新能源、高端装备制造等新兴产业领域的经营主体，畅通专利快速预审通道，快速有效保护创新成果", "建立健全海外知识产权纠纷应对指导及定期会商机制，及时发布风险预警提示，强化经营主体海外维权援助"]⟩
theorem rule_7ac28435bc4a_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_7ac28435bc4a_14.items[k]? = some s) (a : eligible e s) :
    review check_7ac28435bc4a_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7ac28435bc4a_14 e k s h a
example : tests check_7ac28435bc4a_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
