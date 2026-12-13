import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十三条（节选）　本条例第十二条规定范围内的下列事项由市人民代表大会制定地方性法规：（一）规定本市特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）对市人民代表大会议事规则等作出具体规定的；（四）其他应当由市人民代表大会作出规定的。
按项核对地方立法事项
-/
def check_36c6976a8d08_13 : Rule :=
  ⟨"本条例第十二条规定范围内的下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "对市人民代表大会议事规则等作出具体规定的", "其他应当由市人民代表大会作出规定的"]⟩
theorem rule_36c6976a8d08_13 (i : Nat) (e : Evidence) :
    review check_36c6976a8d08_13 i e = positive check_36c6976a8d08_13.mode ↔
    e.scope check_36c6976a8d08_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36c6976a8d08_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36c6976a8d08_13 i e
example : tests check_36c6976a8d08_13 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十四条（节选）　常务委员会可以就本条例第十二条规定范围内的下列事项制定地方性法规：（一）为了执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要作出规定的；（三）国家尚未制定法律、行政法规，本省尚未制定地方性法规，根据本市实际情况需要先行作出规定的；（四）其他应当由常务委员会作出规定的。
按项核对地方立法事项
-/
def check_36c6976a8d08_14 : Rule :=
  ⟨"常务委员会可以就本条例第十二条规定范围内的下列事项制定地方性法规：", .legislation, ["为了执行法律、行政法规和本省地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要作出规定的", "国家尚未制定法律、行政法规，本省尚未制定地方性法规，根据本市实际情况需要先行作出规定的", "其他应当由常务委员会作出规定的"]⟩
theorem rule_36c6976a8d08_14 (i : Nat) (e : Evidence) :
    review check_36c6976a8d08_14 i e = positive check_36c6976a8d08_14.mode ↔
    e.scope check_36c6976a8d08_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36c6976a8d08_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36c6976a8d08_14 i e
example : tests check_36c6976a8d08_14 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第六条（节选）　下列重大事项，应当听取市人大常委会意见后，按照审批权限报请批准，并将批准的重大事项报市人大常委会备案:（一）市人民政府工作部门的设立、增加、减少或者合并方案；（二）城市总体规划、土地利用总体规划的编制、修改方案；（三）人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院及其有关部门审批的重大建设项目；（四）同外国城市缔结友好城市；（五）法律、法规规定应当听取市人大常委会意见后，按照审批权限报请批准，并报市人大常委会的其他事项。
按项核对办理要求
-/
def check_99d4e1d7223e_6 : Rule :=
  ⟨"下列重大事项，应当听取市人大常委会意见后，按照审批权限报请批准，并将批准的重大事项报市人大常委会备案:", .duty, ["市人民政府工作部门的设立、增加、减少或者合并方案", "城市总体规划、土地利用总体规划的编制、修改方案", "人民群众普遍关注的、对经济社会发展和生态环境有重大影响的、需要由国务院及其有关部门审批的重大建设项目", "同外国城市缔结友好城市", "法律、法规规定应当听取市人大常委会意见后，按照审批权限报请批准，并报市人大常委会的其他事项"]⟩
theorem rule_99d4e1d7223e_6 (i : Nat) (e : Evidence) :
    review check_99d4e1d7223e_6 i e = positive check_99d4e1d7223e_6.mode ↔
    e.scope check_99d4e1d7223e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99d4e1d7223e_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99d4e1d7223e_6 i e
example : tests check_99d4e1d7223e_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_212099df0f53_9 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_212099df0f53_9 (i : Nat) (e : Evidence) :
    review check_212099df0f53_9 i e = positive check_212099df0f53_9.mode ↔
    e.scope check_212099df0f53_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_212099df0f53_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_212099df0f53_9 i e
example : tests check_212099df0f53_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第二十条（节选）　科技中介服务类行业协会行使下列职能：（一）进行与本行业相关的调查、分析，收集、发布有关信息；（二）制定行业规范、服务标准、从业人员守则，并组织实施；（三）建立行业信誉档案，定期公布信誉情况；（四）就政府与行业利益相关的决策进行论证，提出意见和建议；（五）组织开展业内人员培训、同业交流、跨行业协作、市场开拓、国际合作等活动；（六）监督会员开展业务情况，制止、纠正违反协会章程和行规行约，损害行业利益和会员利益的行为；（七）法律、法规规定或者政府委托的其他职能。
按项核对明列职责
-/
def check_48f4f5e7cbf3_20 : Rule :=
  ⟨"科技中介服务类行业协会行使下列职能：", .role, ["进行与本行业相关的调查、分析，收集、发布有关信息", "制定行业规范、服务标准、从业人员守则，并组织实施", "建立行业信誉档案，定期公布信誉情况", "就政府与行业利益相关的决策进行论证，提出意见和建议", "组织开展业内人员培训、同业交流、跨行业协作、市场开拓、国际合作等活动", "监督会员开展业务情况，制止、纠正违反协会章程和行规行约，损害行业利益和会员利益的行为", "法律、法规规定或者政府委托的其他职能"]⟩
theorem rule_48f4f5e7cbf3_20 (i : Nat) (e : Evidence) :
    review check_48f4f5e7cbf3_20 i e = positive check_48f4f5e7cbf3_20.mode ↔
    e.scope check_48f4f5e7cbf3_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48f4f5e7cbf3_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_48f4f5e7cbf3_20 i e
example : tests check_48f4f5e7cbf3_20 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十四条（节选）　保护规划应当包括保护原则、保护范围、保护对象、重要管控要求等内容，并明确下列事项：（一）历史文化名城保护规划应当提出分期实施要求；（二）历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区保护规划应当包含重要的传统格局、街巷肌理、历史环境要素等；（三）历史建筑保护规划应当包含核心保护要素、使用功能和保护图则等；（四）法律、法规规定的其他事项。
按项核对办理要求
-/
def check_2028b2c6187d_24 : Rule :=
  ⟨"保护规划应当包括保护原则、保护范围、保护对象、重要管控要求等内容，并明确下列事项：", .duty, ["历史文化名城保护规划应当提出分期实施要求", "历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区保护规划应当包含重要的传统格局、街巷肌理、历史环境要素等", "历史建筑保护规划应当包含核心保护要素、使用功能和保护图则等", "法律、法规规定的其他事项"]⟩
theorem rule_2028b2c6187d_24 (i : Nat) (e : Evidence) :
    review check_2028b2c6187d_24 i e = positive check_2028b2c6187d_24.mode ↔
    e.scope check_2028b2c6187d_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2028b2c6187d_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2028b2c6187d_24 i e
example : tests check_2028b2c6187d_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十五条（节选）　历史文化名城保护名录中的下列保护对象，应当根据保护规划科学合理划定保护范围：（一）历史城区可以根据需要划定环境协调区；（二）历史文化名镇、历史文化名村、历史文化街区的保护范围包括核心保护范围和建设控制地带；（三）历史文化街区内历史建筑的保护范围应当为历史建筑本身，历史文化街区外历史建筑的保护范围应当包括建筑本身和必要的建设控制地带。
按项核对办理要求
-/
def check_2028b2c6187d_25 : Rule :=
  ⟨"历史文化名城保护名录中的下列保护对象，应当根据保护规划科学合理划定保护范围：", .duty, ["历史城区可以根据需要划定环境协调区", "历史文化名镇、历史文化名村、历史文化街区的保护范围包括核心保护范围和建设控制地带", "历史文化街区内历史建筑的保护范围应当为历史建筑本身，历史文化街区外历史建筑的保护范围应当包括建筑本身和必要的建设控制地带"]⟩
theorem rule_2028b2c6187d_25 (i : Nat) (e : Evidence) :
    review check_2028b2c6187d_25 i e = positive check_2028b2c6187d_25.mode ↔
    e.scope check_2028b2c6187d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2028b2c6187d_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2028b2c6187d_25 i e
example : tests check_2028b2c6187d_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十七条（节选）　国土空间规划行政执法检查可以采取以下措施：（一）要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制；（二）要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测；（三）责令有关单位和人员停止违反有关国土空间规划的法律、法规的行为。
按项核对可选方式
-/
def check_a10de80f26eb_67 : Rule :=
  ⟨"国土空间规划行政执法检查可以采取以下措施：", .option, ["要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制", "要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测", "责令有关单位和人员停止违反有关国土空间规划的法律、法规的行为"]⟩
theorem rule_a10de80f26eb_67 (i : Nat) (e : Evidence) :
    review check_a10de80f26eb_67 i e = positive check_a10de80f26eb_67.mode ↔
    e.scope check_a10de80f26eb_67.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a10de80f26eb_67 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a10de80f26eb_67 i e
example : tests check_a10de80f26eb_67 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十五条（节选）　客运出租汽车经营者及驾驶员应当保证出租汽车符合下列规定：（一）在前部和尾部的中间位置安装营运号牌，车顶安装统一的标明经营者简称的标志灯，前风挡玻璃右上角粘贴准运标志，在规定位置粘贴租价标签；（二）车内安装符合国家技术标准的出租汽车计价器、车载收费设施和空车待租标志，以及电子识别装置、营运服务数据信息采集传输系统和卫星定位终端等装置；（三）在车内规定位置设置客运出租汽车管理机构统一制发的服务卡、粘贴禁烟标识，保持车容整洁，设备设施完好；（四）设置车体广告应当符合法律、法规和出租汽车行业营运安全、服务管理的规定；（五）法律、法规的其他规定。
按项核对办理要求
-/
def check_968474dd1085_25 : Rule :=
  ⟨"客运出租汽车经营者及驾驶员应当保证出租汽车符合下列规定：", .duty, ["在前部和尾部的中间位置安装营运号牌，车顶安装统一的标明经营者简称的标志灯，前风挡玻璃右上角粘贴准运标志，在规定位置粘贴租价标签", "车内安装符合国家技术标准的出租汽车计价器、车载收费设施和空车待租标志，以及电子识别装置、营运服务数据信息采集传输系统和卫星定位终端等装置", "在车内规定位置设置客运出租汽车管理机构统一制发的服务卡、粘贴禁烟标识，保持车容整洁，设备设施完好", "设置车体广告应当符合法律、法规和出租汽车行业营运安全、服务管理的规定", "法律、法规的其他规定"]⟩
theorem rule_968474dd1085_25 (i : Nat) (e : Evidence) :
    review check_968474dd1085_25 i e = positive check_968474dd1085_25.mode ↔
    e.scope check_968474dd1085_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_968474dd1085_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_968474dd1085_25 i e
example : tests check_968474dd1085_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第十一条（节选）　倡导公民维护公共秩序，自觉遵守下列行为规范：（一）在公共场所注重自身形象，举止文明、着装得体，不过度暴露身体，不大声喧哗；（二）等候服务依次排队，礼让老、弱、病、残、孕及携带婴幼儿的人员；（三）观看文艺演出、体育比赛时，遵守场馆秩序，服从现场管理；（四）在图书馆、纪念馆、博物馆、影剧院等室内公共场馆，主动将手机等电子设备调至静音，避免对他人造成影响；（五）在公共水域进行游泳、垂钓、捕捞等活动时，遵守水域管理的相关规定；（六）维护窗台、阳台等设施及其上物品的安全，防止高空坠物，不从建筑物、构筑物内向外抛掷物品；（七）其他维护公共秩序的行为。
按项核对政策支持
-/
def check_32261f92ae51_11 : Rule :=
  ⟨"倡导公民维护公共秩序，自觉遵守下列行为规范：", .support, ["在公共场所注重自身形象，举止文明、着装得体，不过度暴露身体，不大声喧哗", "等候服务依次排队，礼让老、弱、病、残、孕及携带婴幼儿的人员", "观看文艺演出、体育比赛时，遵守场馆秩序，服从现场管理", "在图书馆、纪念馆、博物馆、影剧院等室内公共场馆，主动将手机等电子设备调至静音，避免对他人造成影响", "在公共水域进行游泳、垂钓、捕捞等活动时，遵守水域管理的相关规定", "维护窗台、阳台等设施及其上物品的安全，防止高空坠物，不从建筑物、构筑物内向外抛掷物品", "其他维护公共秩序的行为"]⟩
theorem rule_32261f92ae51_11 (i : Nat) (e : Evidence) :
    review check_32261f92ae51_11 i e = positive check_32261f92ae51_11.mode ↔
    e.scope check_32261f92ae51_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32261f92ae51_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32261f92ae51_11 i e
example : tests check_32261f92ae51_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第二十五条（节选）　业主大会会议讨论决定下列事项：（一）制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；（二）选举、罢免或者更换业主委员会委员；（三）确定物业管理区域的调整；（四）确定物业管理方式，选聘、续聘和解聘物业服务人；（五）确定或者调整物业服务内容、标准以及物业服务收费方案；（六）使用建筑物及其附属设施的维修资金；（七）筹集建筑物及其附属设施的维修资金；（八）改建、重建建筑物及其附属设施；（九）改变共有部分的用途或者利用共有部分从事经营活动；（十）利用共有部分从事经营活动所得收益的管理、分配、使用；（十一）制定共有部分维护管理办法；（十二）业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准；（十三）改变或者撤销业主委员会作出的不适当决定；（十四）法律、法规或者管理规约规定的应当由业主共同决定的其他事项。
按项核对审议与决定事项
-/
def check_588eaf6617b7_25 : Rule :=
  ⟨"业主大会会议讨论决定下列事项：", .agenda, ["制定和修改管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则", "选举、罢免或者更换业主委员会委员", "确定物业管理区域的调整", "确定物业管理方式，选聘、续聘和解聘物业服务人", "确定或者调整物业服务内容、标准以及物业服务收费方案", "使用建筑物及其附属设施的维修资金", "筹集建筑物及其附属设施的维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "利用共有部分从事经营活动所得收益的管理、分配、使用", "制定共有部分维护管理办法", "业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准", "改变或者撤销业主委员会作出的不适当决定", "法律、法规或者管理规约规定的应当由业主共同决定的其他事项"]⟩
theorem rule_588eaf6617b7_25 (i : Nat) (e : Evidence) :
    review check_588eaf6617b7_25 i e = positive check_588eaf6617b7_25.mode ↔
    e.scope check_588eaf6617b7_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_588eaf6617b7_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_588eaf6617b7_25 i e
example : tests check_588eaf6617b7_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十九条（节选）　生活垃圾收集、运输服务单位应当按照下列规定，对生活垃圾进行分类收集、运输：（一）对可回收物、有害垃圾实行定期或者预约收集、运输；（二）对厨余垃圾、其他垃圾实行每日定时收集、运输。
按项核对办理要求
-/
def check_4f9a76a581cd_39 : Rule :=
  ⟨"生活垃圾收集、运输服务单位应当按照下列规定，对生活垃圾进行分类收集、运输：", .duty, ["对可回收物、有害垃圾实行定期或者预约收集、运输", "对厨余垃圾、其他垃圾实行每日定时收集、运输"]⟩
theorem rule_4f9a76a581cd_39 (i : Nat) (e : Evidence) :
    review check_4f9a76a581cd_39 i e = positive check_4f9a76a581cd_39.mode ↔
    e.scope check_4f9a76a581cd_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f9a76a581cd_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f9a76a581cd_39 i e
example : tests check_4f9a76a581cd_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十四条（节选）　畜禽养殖专业户、养殖散户不得在下列区域内从事畜禽养殖活动：（一）饮用水水源一级保护区；（二）风景名胜区的核心景区；（三）自然保护区的核心区和缓冲区；（四）城镇居民区、文化教育科学研究区等人口集中区域；（五）法律、法规规定的其他禁止养殖区域。
按项核对明列禁止
-/
def check_2ee7efad73e6_14 : Rule :=
  ⟨"畜禽养殖专业户、养殖散户不得在下列区域内从事畜禽养殖活动：", .ban, ["饮用水水源一级保护区", "风景名胜区的核心景区", "自然保护区的核心区和缓冲区", "城镇居民区、文化教育科学研究区等人口集中区域", "法律、法规规定的其他禁止养殖区域"]⟩
theorem rule_2ee7efad73e6_14 (i : Nat) (e : Evidence) :
    review check_2ee7efad73e6_14 i e = positive check_2ee7efad73e6_14.mode ↔
    e.scope check_2ee7efad73e6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ee7efad73e6_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ee7efad73e6_14 i e
example : tests check_2ee7efad73e6_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第十五条（节选）　公共信用信息工作机构除通过公共信用信息提供主体归集公共信用信息外，可以采取下列方式收集信息：（一）从媒体公告上获取；（二）从行业协会商会、社会中介组织以及其他企业事业单位等市场信用信息提供主体获取；（三）符合法律、法规规定的其他方式。
按项核对可选方式
-/
def check_d15e3820234d_15 : Rule :=
  ⟨"公共信用信息工作机构除通过公共信用信息提供主体归集公共信用信息外，可以采取下列方式收集信息：", .option, ["从媒体公告上获取", "从行业协会商会、社会中介组织以及其他企业事业单位等市场信用信息提供主体获取", "符合法律、法规规定的其他方式"]⟩
theorem rule_d15e3820234d_15 (i : Nat) (e : Evidence) :
    review check_d15e3820234d_15 i e = positive check_d15e3820234d_15.mode ↔
    e.scope check_d15e3820234d_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d15e3820234d_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d15e3820234d_15 i e
example : tests check_d15e3820234d_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十四条（节选）　行政机关以及法律法规授权的具有管理公共事务职能的组织等，应当在法定权限范围内，严格依照法律、法规及国家有关规定对严重失信主体采取以下惩戒措施：（一）限制准入相关市场、行业或者开展相关业务活动；（二）限制从事相关金融活动；（三）限制享受相关公共政策；（四）限制相关任职资格；（五）限制部分高消费行为；（六）法律、法规或者国家有关规定确定的其他惩戒措施。
按项核对办理要求
-/
def check_d15e3820234d_34 : Rule :=
  ⟨"行政机关以及法律法规授权的具有管理公共事务职能的组织等，应当在法定权限范围内，严格依照法律、法规及国家有关规定对严重失信主体采取以下惩戒措施：", .duty, ["限制准入相关市场、行业或者开展相关业务活动", "限制从事相关金融活动", "限制享受相关公共政策", "限制相关任职资格", "限制部分高消费行为", "法律、法规或者国家有关规定确定的其他惩戒措施"]⟩
theorem rule_d15e3820234d_34 (i : Nat) (e : Evidence) :
    review check_d15e3820234d_34 i e = positive check_d15e3820234d_34.mode ↔
    e.scope check_d15e3820234d_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d15e3820234d_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d15e3820234d_34 i e
example : tests check_d15e3820234d_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
