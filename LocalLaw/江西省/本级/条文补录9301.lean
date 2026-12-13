import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十一条（节选）　在三清山风景名胜区内进行下列活动，应当征求三清山管委会的意见，并依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）拍摄电影电视；（五）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_ecad950d4b36_21 : Rule :=
  ⟨"在三清山风景名胜区内进行下列活动，应当征求三清山管委会的意见，并依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "拍摄电影电视", "其他影响生态和景观的活动"]⟩
theorem rule_ecad950d4b36_21 (i : Nat) (e : Evidence) :
    review check_ecad950d4b36_21 i e = positive check_ecad950d4b36_21.mode ↔
    e.scope check_ecad950d4b36_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ecad950d4b36_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ecad950d4b36_21 i e
example : tests check_ecad950d4b36_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第二十二条（节选）　公共人力资源服务机构应当履行基本公共服务职能，根据本级政府确定的就业创业和人才工作目标任务，免费提供下列服务：（一）就业创业和人才政策法规咨询；（二）人力资源供求、市场工资指导价位、职业培训等信息发布；（三）职业介绍、职业指导、就业见习和创业开业指导；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续并为用人单位用工需求提供对接服务；（七）流动人员人事档案管理；（八）县级以上人民政府确定的其他服务。
按项核对办理要求
-/
def check_c2c209d22cd7_22 : Rule :=
  ⟨"公共人力资源服务机构应当履行基本公共服务职能，根据本级政府确定的就业创业和人才工作目标任务，免费提供下列服务：", .duty, ["就业创业和人才政策法规咨询", "人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导、就业见习和创业开业指导", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续并为用人单位用工需求提供对接服务", "流动人员人事档案管理", "县级以上人民政府确定的其他服务"]⟩
theorem rule_c2c209d22cd7_22 (i : Nat) (e : Evidence) :
    review check_c2c209d22cd7_22 i e = positive check_c2c209d22cd7_22.mode ↔
    e.scope check_c2c209d22cd7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c2c209d22cd7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c2c209d22cd7_22 i e
example : tests check_c2c209d22cd7_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第十四条（节选）　省人民代表大会常务委员会可以撤销下列国家机关工作人员的职务：（一）省人民政府个别副省长和由它任命的省人民政府其他组成人员。（二）省监察委员会副主任、委员。（三）省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，南昌铁路运输中级法院和南昌铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员。（四）省人民检察院副检察长、检察委员会委员、检察员，省人民检察院分院和省人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员。
按项核对可选方式
-/
def check_ee171fc82013_14 : Rule :=
  ⟨"省人民代表大会常务委员会可以撤销下列国家机关工作人员的职务：", .option, ["省人民政府个别副省长和由它任命的省人民政府其他组成人员", "省监察委员会副主任、委员", "省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，南昌铁路运输中级法院和南昌铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", "省人民检察院副检察长、检察委员会委员、检察员，省人民检察院分院和省人民检察院派出的人民检察院检察长、副检察长、检察委员会委员、检察员"]⟩
theorem rule_ee171fc82013_14 (i : Nat) (e : Evidence) :
    review check_ee171fc82013_14 i e = positive check_ee171fc82013_14.mode ↔
    e.scope check_ee171fc82013_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee171fc82013_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee171fc82013_14 i e
example : tests check_ee171fc82013_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第三十四条（节选）　常务委员会表决下列任免案，应当逐人表决：（一）省人民政府代省长、副省长、秘书长、厅长、局长、主任；（二）省高级人民法院代院长、副院长；（三）省人民检察院代检察长、副检察长，省人民检察院分院检察长，设区的市人民检察院检察长；（四）省人民代表大会专门委员会副主任委员、委员；（五）省人民代表大会常务委员会副秘书长；（六）省人民代表大会常务委员会办公厅和工作委员会主任、副主任。
按项核对办理要求
-/
def check_5b9d75f7c1e4_34 : Rule :=
  ⟨"常务委员会表决下列任免案，应当逐人表决：", .duty, ["省人民政府代省长、副省长、秘书长、厅长、局长、主任", "省高级人民法院代院长、副院长", "省人民检察院代检察长、副检察长，省人民检察院分院检察长，设区的市人民检察院检察长", "省人民代表大会专门委员会副主任委员、委员", "省人民代表大会常务委员会副秘书长", "省人民代表大会常务委员会办公厅和工作委员会主任、副主任"]⟩
theorem rule_5b9d75f7c1e4_34 (i : Nat) (e : Evidence) :
    review check_5b9d75f7c1e4_34 i e = positive check_5b9d75f7c1e4_34.mode ↔
    e.scope check_5b9d75f7c1e4_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b9d75f7c1e4_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b9d75f7c1e4_34 i e
example : tests check_5b9d75f7c1e4_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）表决议案的办法；（四）代表提出议案截止日期；（五）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_c00bf9c04d49_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "表决议案的办法", "代表提出议案截止日期", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_c00bf9c04d49_12 (i : Nat) (e : Evidence) :
    review check_c00bf9c04d49_12 i e = positive check_c00bf9c04d49_12.mode ↔
    e.scope check_c00bf9c04d49_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c00bf9c04d49_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c00bf9c04d49_12 i e
example : tests check_c00bf9c04d49_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第二十五条（节选）　禁止任何单位和个人实施下列侵害企业权益的行为：（一）强制或者变相强制企业参加无法律规定或者未经有权机关批准的各类评比、达标、升级、排序、认证和表彰等活动并收取费用；（二）强制或者变相强制企业刊登广告、接受有偿宣传、征订报刊、图书、音像资料；（三）强制或者变相强制企业参加各类社会团体，提供会费、活动经费；（四）违反规定要求企业接受指定培训、指定服务或者购买指定产品；（五）无偿或者廉价占用企业财物，向企业摊派、索要赞助以及强制企业捐赠捐献；（六）未经企业允许，公开企业核心技术和涉及企业商业秘密的信息；（七）干涉企业合法用工自主权、其他经营自主权；（八）将无偿的行政服务转化为有偿服务；（九）非因法定事由，中断向企业供电、供水、供气；（十）其他干扰企业正常生产经营活动等侵害企业权益的行为。
按项核对明列禁止
-/
def check_0b1dfaaef8bd_25 : Rule :=
  ⟨"禁止任何单位和个人实施下列侵害企业权益的行为：", .ban, ["强制或者变相强制企业参加无法律规定或者未经有权机关批准的各类评比、达标、升级、排序、认证和表彰等活动并收取费用", "强制或者变相强制企业刊登广告、接受有偿宣传、征订报刊、图书、音像资料", "强制或者变相强制企业参加各类社会团体，提供会费、活动经费", "违反规定要求企业接受指定培训、指定服务或者购买指定产品", "无偿或者廉价占用企业财物，向企业摊派、索要赞助以及强制企业捐赠捐献", "未经企业允许，公开企业核心技术和涉及企业商业秘密的信息", "干涉企业合法用工自主权、其他经营自主权", "将无偿的行政服务转化为有偿服务", "非因法定事由，中断向企业供电、供水、供气", "其他干扰企业正常生产经营活动等侵害企业权益的行为"]⟩
theorem rule_0b1dfaaef8bd_25 (i : Nat) (e : Evidence) :
    review check_0b1dfaaef8bd_25 i e = positive check_0b1dfaaef8bd_25.mode ↔
    e.scope check_0b1dfaaef8bd_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b1dfaaef8bd_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b1dfaaef8bd_25 i e
example : tests check_0b1dfaaef8bd_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第九条（节选）　鼓励企业、研究开发和技术推广机构或者其他组织、公民引进下列科技成果，进行二次开发活动：（一）对产业科技进步、产业结构调整、产品更新换代具有潜在引导作用并能产生重大影响的；（二）对农业产业化、现代化、商品化生产具有明显推动作用的；（三）对资源合理开发和利用、节约能源、降低消耗、环境保护和改善劳动条件等有明显作用的；（四）能形成产业规模、具有较强经济竞争力的先进技术。
按项核对政策支持
-/
def check_496b06ea21d0_9 : Rule :=
  ⟨"鼓励企业、研究开发和技术推广机构或者其他组织、公民引进下列科技成果，进行二次开发活动：", .support, ["对产业科技进步、产业结构调整、产品更新换代具有潜在引导作用并能产生重大影响的", "对农业产业化、现代化、商品化生产具有明显推动作用的", "对资源合理开发和利用、节约能源、降低消耗、环境保护和改善劳动条件等有明显作用的", "能形成产业规模、具有较强经济竞争力的先进技术"]⟩
theorem rule_496b06ea21d0_9 (i : Nat) (e : Evidence) :
    review check_496b06ea21d0_9 i e = positive check_496b06ea21d0_9.mode ↔
    e.scope check_496b06ea21d0_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_496b06ea21d0_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_496b06ea21d0_9 i e
example : tests check_496b06ea21d0_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照下列规定，履行公共文化服务保障职责：（一）文化和旅游主管部门负责公共文化事业发展，推进现代公共文化服务的体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作，指导和组织开展群众性文化活动，承担综合协调具体职责。（二）新闻出版主管部门负责新闻出版公共文化服务，组织开展新闻出版公共文化服务的体系建设，统筹规划和指导协调新闻出版公共文化事业发展，推进公共文化服务产品版权保护，指导和组织实施全民阅读等工作。（三）电影主管部门负责电影公共文化服务，组织开展电影公共文化服务的体系建设，指导和协调推动电影公益放映等工作。（四）广播电视主管部门负责指导、推进广播电视公共文化服务标准化、均等化，组织、协调实施公益工程、公益活动等工作。（五）教育主管部门负责组织、指导校园文化活动、文化艺术普及、学校文化体育设施共享等工作。（六）体育主管部门负责推动公共体育服务体系建设，指导公共体育设施建设，体育设施监督和管理等工作。（七）其他部门在各自职责范围内负责公共文化服务相关工作。
按项核对办理要求
-/
def check_4043d8a9983f_5 : Rule :=
  ⟨"县级以上人民政府有关部门应当按照下列规定，履行公共文化服务保障职责：", .duty, ["文化和旅游主管部门负责公共文化事业发展，推进现代公共文化服务的体系建设，实施文化惠民工程，统筹推进基本公共文化服务标准化、均等化等工作，指导和组织开展群众性文化活动，承担综合协调具体职责", "新闻出版主管部门负责新闻出版公共文化服务，组织开展新闻出版公共文化服务的体系建设，统筹规划和指导协调新闻出版公共文化事业发展，推进公共文化服务产品版权保护，指导和组织实施全民阅读等工作", "电影主管部门负责电影公共文化服务，组织开展电影公共文化服务的体系建设，指导和协调推动电影公益放映等工作", "广播电视主管部门负责指导、推进广播电视公共文化服务标准化、均等化，组织、协调实施公益工程、公益活动等工作", "教育主管部门负责组织、指导校园文化活动、文化艺术普及、学校文化体育设施共享等工作", "体育主管部门负责推动公共体育服务体系建设，指导公共体育设施建设，体育设施监督和管理等工作", "其他部门在各自职责范围内负责公共文化服务相关工作"]⟩
theorem rule_4043d8a9983f_5 (i : Nat) (e : Evidence) :
    review check_4043d8a9983f_5 i e = positive check_4043d8a9983f_5.mode ↔
    e.scope check_4043d8a9983f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4043d8a9983f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4043d8a9983f_5 i e
example : tests check_4043d8a9983f_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二十一条（节选）　在公路、公路用地范围内进行下列活动，应当依照公路法的有关规定，事先经交通运输主管部门审批，并采取相应的保护措施：（一）修建铁路、机场、电站、通信设施、水利工程以及进行其他建设工程需要占用、挖掘公路或者使公路改线的；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线、电缆等设施的；（三）设置公路平面交叉道口的；（四）更新砍伐树木的；（五）设置广告牌、标牌等非公路标志的。
按项核对办理要求
-/
def check_ce5dd1c93fb7_21 : Rule :=
  ⟨"在公路、公路用地范围内进行下列活动，应当依照公路法的有关规定，事先经交通运输主管部门审批，并采取相应的保护措施：", .duty, ["修建铁路、机场、电站、通信设施、水利工程以及进行其他建设工程需要占用、挖掘公路或者使公路改线的", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管线、电缆等设施的", "设置公路平面交叉道口的", "更新砍伐树木的", "设置广告牌、标牌等非公路标志的"]⟩
theorem rule_ce5dd1c93fb7_21 (i : Nat) (e : Evidence) :
    review check_ce5dd1c93fb7_21 i e = positive check_ce5dd1c93fb7_21.mode ↔
    e.scope check_ce5dd1c93fb7_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce5dd1c93fb7_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce5dd1c93fb7_21 i e
example : tests check_ce5dd1c93fb7_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十一条（节选）　可分配盈余按照下列规定返还或者分配给成员：（一）按成员与本社的交易量或者交易额比例返还，返还总额不得低于可分配盈余的百分之六十；（二）按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受政府财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员。
按项核对办理规定
-/
def check_b3e0c991adfe_21 : Rule :=
  ⟨"可分配盈余按照下列规定返还或者分配给成员：", .standard, ["按成员与本社的交易量或者交易额比例返还，返还总额不得低于可分配盈余的百分之六十", "按前项规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受政府财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给本社成员"]⟩
theorem rule_b3e0c991adfe_21 (i : Nat) (e : Evidence) :
    review check_b3e0c991adfe_21 i e = positive check_b3e0c991adfe_21.mode ↔
    e.scope check_b3e0c991adfe_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3e0c991adfe_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3e0c991adfe_21 i e
example : tests check_b3e0c991adfe_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十二条（节选）　县级以上人民政府安排的扶持资金，应当优先扶持下列农民专业合作社：（一）边远地区、贫困地区和民族乡村的农民专业合作社；（二）生产国家与社会急需的重要农产品的农民专业合作社；（三）农民专业合作社示范社；（四）科技人员、高校毕业生领办的农民专业合作社。
按项核对办理要求
-/
def check_b3e0c991adfe_32 : Rule :=
  ⟨"县级以上人民政府安排的扶持资金，应当优先扶持下列农民专业合作社：", .duty, ["边远地区、贫困地区和民族乡村的农民专业合作社", "生产国家与社会急需的重要农产品的农民专业合作社", "农民专业合作社示范社", "科技人员、高校毕业生领办的农民专业合作社"]⟩
theorem rule_b3e0c991adfe_32 (i : Nat) (e : Evidence) :
    review check_b3e0c991adfe_32 i e = positive check_b3e0c991adfe_32.mode ↔
    e.scope check_b3e0c991adfe_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3e0c991adfe_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3e0c991adfe_32 i e
example : tests check_b3e0c991adfe_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十三条（节选）　经营者不得采用下列手段贿赂反不正当竞争法第八条第一款规定的单位或者个人，以谋取交易机会或者竞争优势：（一）给予货币、实物、礼券、股权、债券、代金卡（券）、基金份额、网络虚拟财产等；（二）报销各种费用、减免债务等；（三）免费或者以明显不合理的低价提供设备设施使用、旅游度假、房屋装修或者使用、车辆使用等；（四）给予其他财物、财物以外的财产性利益等不正当手段。
按项核对明列禁止
-/
def check_d7b7cc1a341d_13 : Rule :=
  ⟨"经营者不得采用下列手段贿赂反不正当竞争法第八条第一款规定的单位或者个人，以谋取交易机会或者竞争优势：", .ban, ["给予货币、实物、礼券、股权、债券、代金卡（券）、基金份额、网络虚拟财产等", "报销各种费用、减免债务等", "免费或者以明显不合理的低价提供设备设施使用、旅游度假、房屋装修或者使用、车辆使用等", "给予其他财物、财物以外的财产性利益等不正当手段"]⟩
theorem rule_d7b7cc1a341d_13 (i : Nat) (e : Evidence) :
    review check_d7b7cc1a341d_13 i e = positive check_d7b7cc1a341d_13.mode ↔
    e.scope check_d7b7cc1a341d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7b7cc1a341d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7b7cc1a341d_13 i e
example : tests check_d7b7cc1a341d_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十七条（节选）　经营者不得实施或者指使他人实施下列编造、传播虚假信息或者误导性信息的行为，损害其他经营者商业信誉、商品声誉：（一）刊登、发布含有虚假或者误导性内容的对比性、声明性信息；（二）针对其他经营者，以虚假或者误导性信息向国家机关、行业协会、消费者组织等进行举报、投诉并向社会公布举报、投诉情况，或者以虚假、误导性信息向社会公开举报；（三）针对其他经营者及其商品公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等；（四）针对其他经营者的法定代表人、控股股东、实际控制人、董事、监事或者高级管理人员，公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等；（五）其他编造、传播虚假信息或者误导性信息的行为。
按项核对明列禁止
-/
def check_d7b7cc1a341d_17 : Rule :=
  ⟨"经营者不得实施或者指使他人实施下列编造、传播虚假信息或者误导性信息的行为，损害其他经营者商业信誉、商品声誉：", .ban, ["刊登、发布含有虚假或者误导性内容的对比性、声明性信息", "针对其他经营者，以虚假或者误导性信息向国家机关、行业协会、消费者组织等进行举报、投诉并向社会公布举报、投诉情况，或者以虚假、误导性信息向社会公开举报", "针对其他经营者及其商品公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等", "针对其他经营者的法定代表人、控股股东、实际控制人、董事、监事或者高级管理人员，公开发出含有虚假或者误导性信息的评论、风险提示、告客户书、警示函、律师函等", "其他编造、传播虚假信息或者误导性信息的行为"]⟩
theorem rule_d7b7cc1a341d_17 (i : Nat) (e : Evidence) :
    review check_d7b7cc1a341d_17 i e = positive check_d7b7cc1a341d_17.mode ↔
    e.scope check_d7b7cc1a341d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7b7cc1a341d_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7b7cc1a341d_17 i e
example : tests check_d7b7cc1a341d_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十九条（节选）　平台经营者不得采取下列手段强制或者变相强制平台内经营者按照其定价规则，以低于成本的价格销售商品，扰乱市场竞争秩序：（一）利用平台服务协议、交易规则等；（二）通过搜索降序、算法降权、首页推荐位调整至非显著位置、活动资格限制、下架商品、屏蔽或者关闭店铺等；（三）通过算法等技术手段强制修改商品价格；（四）通过虚构竞争商品销量、伪造行业价格指数等制造低价竞争假象；（五）其他强制或者变相强制平台内经营者以低于成本的价格销售商品的手段。
按项核对明列禁止
-/
def check_d7b7cc1a341d_19 : Rule :=
  ⟨"平台经营者不得采取下列手段强制或者变相强制平台内经营者按照其定价规则，以低于成本的价格销售商品，扰乱市场竞争秩序：", .ban, ["利用平台服务协议、交易规则等", "通过搜索降序、算法降权、首页推荐位调整至非显著位置、活动资格限制、下架商品、屏蔽或者关闭店铺等", "通过算法等技术手段强制修改商品价格", "通过虚构竞争商品销量、伪造行业价格指数等制造低价竞争假象", "其他强制或者变相强制平台内经营者以低于成本的价格销售商品的手段"]⟩
theorem rule_d7b7cc1a341d_19 (i : Nat) (e : Evidence) :
    review check_d7b7cc1a341d_19 i e = positive check_d7b7cc1a341d_19.mode ↔
    e.scope check_d7b7cc1a341d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7b7cc1a341d_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7b7cc1a341d_19 i e
example : tests check_d7b7cc1a341d_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第十八条（节选）　电力主管部门对下列情形中有证据的窃电行为应当在三日之内立案：（一）供电企业提请处理的；（二）用户或者群众投诉、举报的；（三）其他部门移送的；（四）电力监督检查人员发现的。
按项核对办理要求
-/
def check_d0bce740ef96_18 : Rule :=
  ⟨"电力主管部门对下列情形中有证据的窃电行为应当在三日之内立案：", .duty, ["供电企业提请处理的", "用户或者群众投诉、举报的", "其他部门移送的", "电力监督检查人员发现的"]⟩
theorem rule_d0bce740ef96_18 (i : Nat) (e : Evidence) :
    review check_d0bce740ef96_18 i e = positive check_d0bce740ef96_18.mode ↔
    e.scope check_d0bce740ef96_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0bce740ef96_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0bce740ef96_18 i e
example : tests check_d0bce740ef96_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十三条（节选）　窃电量按下列方法计算确定：（一）在供电企业的供电设施上，擅自接线用电的，所窃电量按私接设备额定容量（千伏安视同千瓦）乘以实际使用时间计算确定；（二）窃电期间产品产量能查明的，按同属性单位正常用电的单耗和产品产量相乘计算用电量，再加上其他辅助用电量后与抄见电量的差额计算确定；（三）在总表上窃电，分表能够准确计量，且窃电期间计量数据能够查明的，按分表电量总和与总表抄见电量的差额计算确定；（四）能够查明正常月份用电量及实际用电变化情况的，按正常月份用电量与窃电期间抄见电量的差额，并根据实际用电变化计算确定；（五）使用非法用电充值卡或者非法使用用电充值卡占用电能，计费电能表正常的，按现场抄见电量与供电企业最后记录的结算电量的差额计算；（六）以其他方式窃电的，所窃电量按计费电能表标定的最大额定电流值（对装有限流器的，按限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃电的时间计算确定。
按项核对办理规定
-/
def check_d0bce740ef96_23 : Rule :=
  ⟨"窃电量按下列方法计算确定：", .standard, ["在供电企业的供电设施上，擅自接线用电的，所窃电量按私接设备额定容量（千伏安视同千瓦）乘以实际使用时间计算确定", "窃电期间产品产量能查明的，按同属性单位正常用电的单耗和产品产量相乘计算用电量，再加上其他辅助用电量后与抄见电量的差额计算确定", "在总表上窃电，分表能够准确计量，且窃电期间计量数据能够查明的，按分表电量总和与总表抄见电量的差额计算确定", "能够查明正常月份用电量及实际用电变化情况的，按正常月份用电量与窃电期间抄见电量的差额，并根据实际用电变化计算确定", "使用非法用电充值卡或者非法使用用电充值卡占用电能，计费电能表正常的，按现场抄见电量与供电企业最后记录的结算电量的差额计算", "以其他方式窃电的，所窃电量按计费电能表标定的最大额定电流值（对装有限流器的，按限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃电的时间计算确定"]⟩
theorem rule_d0bce740ef96_23 (i : Nat) (e : Evidence) :
    review check_d0bce740ef96_23 i e = positive check_d0bce740ef96_23.mode ↔
    e.scope check_d0bce740ef96_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0bce740ef96_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0bce740ef96_23 i e
example : tests check_d0bce740ef96_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十九条（节选）　因重点工程项目建设，需要迁移古树名木的，应当按照下列规定向林业、城市绿化行政主管部门提出申请：（一）迁移一级、二级保护古树和名木的，向设区的市人民政府林业、城市绿化行政主管部门提出申请；（二）迁移三级保护古树的，向县级人民政府林业、城市绿化行政主管部门提出申请。
按项核对办理要求
-/
def check_eebe8a9883e1_19 : Rule :=
  ⟨"因重点工程项目建设，需要迁移古树名木的，应当按照下列规定向林业、城市绿化行政主管部门提出申请：", .duty, ["迁移一级、二级保护古树和名木的，向设区的市人民政府林业、城市绿化行政主管部门提出申请", "迁移三级保护古树的，向县级人民政府林业、城市绿化行政主管部门提出申请"]⟩
theorem rule_eebe8a9883e1_19 (i : Nat) (e : Evidence) :
    review check_eebe8a9883e1_19 i e = positive check_eebe8a9883e1_19.mode ↔
    e.scope check_eebe8a9883e1_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eebe8a9883e1_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eebe8a9883e1_19 i e
example : tests check_eebe8a9883e1_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第二十二条（节选）　迁移古树名木必须符合下列条件，方可批准迁移：（一）因重点工程项目建设无法避让，或者避让成本过高；（二）迁移方案可行，迁移技术成熟；（三）迁移费用已经落实。
按项核对办理要求
-/
def check_eebe8a9883e1_22 : Rule :=
  ⟨"迁移古树名木必须符合下列条件，方可批准迁移：", .duty, ["因重点工程项目建设无法避让，或者避让成本过高", "迁移方案可行，迁移技术成熟", "迁移费用已经落实"]⟩
theorem rule_eebe8a9883e1_22 (i : Nat) (e : Evidence) :
    review check_eebe8a9883e1_22 i e = positive check_eebe8a9883e1_22.mode ↔
    e.scope check_eebe8a9883e1_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eebe8a9883e1_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eebe8a9883e1_22 i e
example : tests check_eebe8a9883e1_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十七条（节选）　选举不设区的市、市辖区、县的人民代表大会代表的选区，按以下规定划分：(一)农村以一个村民委员会为单位划分选区，人口较少的村民委员会也可以联合划分选区；(二)城镇以若干个居民委员会为单位联合划分选区，人口总数足以产生一名代表的居民委员会也可以单独划分选区；(三)本行政区域内的机关、团体、企业事业单位人口总数足以产生一至三名代表的，可以单独划分选区，人口总数不足以产生一名代表的，也可以若干个单位或者和所在地的居民委员会联合划分选区。
按项核对办理规定
-/
def check_a29e12877af3_17 : Rule :=
  ⟨"选举不设区的市、市辖区、县的人民代表大会代表的选区，按以下规定划分：", .standard, ["农村以一个村民委员会为单位划分选区，人口较少的村民委员会也可以联合划分选区", "城镇以若干个居民委员会为单位联合划分选区，人口总数足以产生一名代表的居民委员会也可以单独划分选区", "本行政区域内的机关、团体、企业事业单位人口总数足以产生一至三名代表的，可以单独划分选区，人口总数不足以产生一名代表的，也可以若干个单位或者和所在地的居民委员会联合划分选区"]⟩
theorem rule_a29e12877af3_17 (i : Nat) (e : Evidence) :
    review check_a29e12877af3_17 i e = positive check_a29e12877af3_17.mode ↔
    e.scope check_a29e12877af3_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a29e12877af3_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a29e12877af3_17 i e
example : tests check_a29e12877af3_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十八条（节选）　选举乡、民族乡、镇的人民代表大会代表的选区，按以下规定划分：(一)农村以一个村民小组为单位划分选区，人口较少的村民小组也可以联合划分选区；(二)城镇按照居民委员会管辖范围划分选区；(三)乡、民族乡、镇的机关和所属单位可以和邻近的居民委员会联合划分选区，人口较多的也可以单独划分选区。
按项核对办理规定
-/
def check_a29e12877af3_18 : Rule :=
  ⟨"选举乡、民族乡、镇的人民代表大会代表的选区，按以下规定划分：", .standard, ["农村以一个村民小组为单位划分选区，人口较少的村民小组也可以联合划分选区", "城镇按照居民委员会管辖范围划分选区", "乡、民族乡、镇的机关和所属单位可以和邻近的居民委员会联合划分选区，人口较多的也可以单独划分选区"]⟩
theorem rule_a29e12877af3_18 (i : Nat) (e : Evidence) :
    review check_a29e12877af3_18 i e = positive check_a29e12877af3_18.mode ↔
    e.scope check_a29e12877af3_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a29e12877af3_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a29e12877af3_18 i e
example : tests check_a29e12877af3_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十六条（节选）　选区投票选举前应当做好下列准备工作：(一)做好投票选举前的宣传和组织工作；(二)制作票箱，印制选票；(三)设置投票站或者选举大会会场。
按项核对列明工作
-/
def check_a29e12877af3_46 : Rule :=
  ⟨"选区投票选举前应当做好下列准备工作：", .task, ["做好投票选举前的宣传和组织工作", "制作票箱，印制选票", "设置投票站或者选举大会会场"]⟩
theorem rule_a29e12877af3_46 (i : Nat) (e : Evidence) :
    review check_a29e12877af3_46 i e = positive check_a29e12877af3_46.mode ↔
    e.scope check_a29e12877af3_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a29e12877af3_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a29e12877af3_46 i e
example : tests check_a29e12877af3_46 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第五条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定；（二）乡（镇）人民代表大会作出的决议、决定。
按项核对办理要求
-/
def check_19dd859fe38f_5 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定", "乡（镇）人民代表大会作出的决议、决定"]⟩
theorem rule_19dd859fe38f_5 (i : Nat) (e : Evidence) :
    review check_19dd859fe38f_5 i e = positive check_19dd859fe38f_5.mode ↔
    e.scope check_19dd859fe38f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_19dd859fe38f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_19dd859fe38f_5 i e
example : tests check_19dd859fe38f_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十三条（节选）　按照国家规定需要核发选址意见书的建设项目，建设单位在报送有关部门批准或者核准前，应当持以下材料向城乡规划主管部门提出申请：(一)有项目性质、建设规模、选址意向等情况说明的选址申请书；(二)建设项目属于需要有关部门批准或者核准、以划拨方式取得国有土地使用权的相关证明文件；(三)有拟建项目用地范围的标准地形图；(四)需要编制规划选址研究报告的，提交规划选址研究报告；(五)法律、法规、规章规定的其他材料。
按项核对办理要求
-/
def check_e1b3cf9d3cad_33 : Rule :=
  ⟨"按照国家规定需要核发选址意见书的建设项目，建设单位在报送有关部门批准或者核准前，应当持以下材料向城乡规划主管部门提出申请：", .duty, ["有项目性质、建设规模、选址意向等情况说明的选址申请书", "建设项目属于需要有关部门批准或者核准、以划拨方式取得国有土地使用权的相关证明文件", "有拟建项目用地范围的标准地形图", "需要编制规划选址研究报告的，提交规划选址研究报告", "法律、法规、规章规定的其他材料"]⟩
theorem rule_e1b3cf9d3cad_33 (i : Nat) (e : Evidence) :
    review check_e1b3cf9d3cad_33 i e = positive check_e1b3cf9d3cad_33.mode ↔
    e.scope check_e1b3cf9d3cad_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1b3cf9d3cad_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1b3cf9d3cad_33 i e
example : tests check_e1b3cf9d3cad_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十六条（节选）　在城市、镇规划区内，以划拨方式提供国有土地使用权的建设项目，建设单位应当持以下材料向城市、县人民政府城乡规划主管部门申请核发建设用地规划许可证：(一)建设项目批准、核准或者备案文件；(二)需要核发选址意见书的，提交选址意见书；(三)法律、法规、规章规定的其他材料。
按项核对办理要求
-/
def check_e1b3cf9d3cad_36 : Rule :=
  ⟨"在城市、镇规划区内，以划拨方式提供国有土地使用权的建设项目，建设单位应当持以下材料向城市、县人民政府城乡规划主管部门申请核发建设用地规划许可证：", .duty, ["建设项目批准、核准或者备案文件", "需要核发选址意见书的，提交选址意见书", "法律、法规、规章规定的其他材料"]⟩
theorem rule_e1b3cf9d3cad_36 (i : Nat) (e : Evidence) :
    review check_e1b3cf9d3cad_36 i e = positive check_e1b3cf9d3cad_36.mode ↔
    e.scope check_e1b3cf9d3cad_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1b3cf9d3cad_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1b3cf9d3cad_36 i e
example : tests check_e1b3cf9d3cad_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十三条（节选）　在城市、镇规划区内进行下列工程建设的，建设单位或者个人应当向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证：(一)房屋建筑工程；(二)道路、交通、管线等各类市政设施工程；(三)广场、停车场、园林工程；(四)地下空间开发利用工程；(五)城市雕塑、大型户外广告设施工程；(六)法律、法规、规章规定的其他建设工程。
按项核对办理要求
-/
def check_e1b3cf9d3cad_43 : Rule :=
  ⟨"在城市、镇规划区内进行下列工程建设的，建设单位或者个人应当向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证：", .duty, ["房屋建筑工程", "道路、交通、管线等各类市政设施工程", "广场、停车场、园林工程", "地下空间开发利用工程", "城市雕塑、大型户外广告设施工程", "法律、法规、规章规定的其他建设工程"]⟩
theorem rule_e1b3cf9d3cad_43 (i : Nat) (e : Evidence) :
    review check_e1b3cf9d3cad_43 i e = positive check_e1b3cf9d3cad_43.mode ↔
    e.scope check_e1b3cf9d3cad_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1b3cf9d3cad_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1b3cf9d3cad_43 i e
example : tests check_e1b3cf9d3cad_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十四条（节选）　申请办理建设工程规划许可证，建设单位或者个人应当提交以下材料：(一)建设工程设计方案及总平面图、施工图；(二)国土资源主管部门批准使用土地的有关证明文件；(三)需要进行日照分析、交通影响评价等的，提供有关技术论证报告；(四)需要编制修建性详细规划的，提交修建性详细规划；(五)法律、法规、规章规定的其他材料。
按项核对办理要求
-/
def check_e1b3cf9d3cad_44 : Rule :=
  ⟨"申请办理建设工程规划许可证，建设单位或者个人应当提交以下材料：", .duty, ["建设工程设计方案及总平面图、施工图", "国土资源主管部门批准使用土地的有关证明文件", "需要进行日照分析、交通影响评价等的，提供有关技术论证报告", "需要编制修建性详细规划的，提交修建性详细规划", "法律、法规、规章规定的其他材料"]⟩
theorem rule_e1b3cf9d3cad_44 (i : Nat) (e : Evidence) :
    review check_e1b3cf9d3cad_44 i e = positive check_e1b3cf9d3cad_44.mode ↔
    e.scope check_e1b3cf9d3cad_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1b3cf9d3cad_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1b3cf9d3cad_44 i e
example : tests check_e1b3cf9d3cad_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十四条（节选）　核定房地产开发企业资质等级的审批权限按下列规定办理：(一)一级资质由省人民政府建设行政主管部门初审，报国务院建设行政主管部门审批；(二)二级、三级和四级资质由设区的市人民政府房产主管部门初审，报省人民政府建设行政主管部门审定。
按项核对办理规定
-/
def check_8f8537c30b88_14 : Rule :=
  ⟨"核定房地产开发企业资质等级的审批权限按下列规定办理：", .standard, ["一级资质由省人民政府建设行政主管部门初审，报国务院建设行政主管部门审批", "二级、三级和四级资质由设区的市人民政府房产主管部门初审，报省人民政府建设行政主管部门审定"]⟩
theorem rule_8f8537c30b88_14 (i : Nat) (e : Evidence) :
    review check_8f8537c30b88_14 i e = positive check_8f8537c30b88_14.mode ↔
    e.scope check_8f8537c30b88_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f8537c30b88_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f8537c30b88_14 i e
example : tests check_8f8537c30b88_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三条（节选）　代表享有下列权利：(一)出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；(二)依法联名提出议案、质询案、罢免案等；(三)提出对各方面工作的建议、批评和意见；(四)参加本级人民代表大会的各项选举；(五)参加本级人民代表大会的各项表决；(六)获得依法执行代表职务所需的信息和各项保障；(七)法律规定的其他权利。
按项核对权利行使
-/
def check_edbfb52739d6_3 : Rule :=
  ⟨"代表享有下列权利：", .right, ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_edbfb52739d6_3 (i : Nat) (e : Evidence) :
    review check_edbfb52739d6_3 i e = positive check_edbfb52739d6_3.mode ↔
    e.scope check_edbfb52739d6_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edbfb52739d6_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_edbfb52739d6_3 i e
example : tests check_edbfb52739d6_3 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第十六条（节选）　代表小组可以开展下列活动：(一)学习宣传宪法、法律、法规以及国家有关方针、政策，学习宣传贯彻本级和上级人民代表大会及其常务委员会的决议、决定；(二)了解法律、法规的贯彻实施情况；(三)进行视察和调研；(四)听取和反映人民群众的建议、意见和要求；(五)交流开展代表活动和联系人民群众的经验；(六)参加当地人民代表大会常务委员会或者乡镇人民代表大会主席、副主席统一安排的活动。
按项核对可选方式
-/
def check_edbfb52739d6_16 : Rule :=
  ⟨"代表小组可以开展下列活动：", .option, ["学习宣传宪法、法律、法规以及国家有关方针、政策，学习宣传贯彻本级和上级人民代表大会及其常务委员会的决议、决定", "了解法律、法规的贯彻实施情况", "进行视察和调研", "听取和反映人民群众的建议、意见和要求", "交流开展代表活动和联系人民群众的经验", "参加当地人民代表大会常务委员会或者乡镇人民代表大会主席、副主席统一安排的活动"]⟩
theorem rule_edbfb52739d6_16 (i : Nat) (e : Evidence) :
    review check_edbfb52739d6_16 i e = positive check_edbfb52739d6_16.mode ↔
    e.scope check_edbfb52739d6_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edbfb52739d6_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_edbfb52739d6_16 i e
example : tests check_edbfb52739d6_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第二十六条（节选）　各级人民政府及其有关部门和单位应当采取措施，保证下列资金中有用于农业技术推广的部分：（一）粮食生产专项资金；（二）老区建设经费中用于农业开发的项目；（三）国家确定的农业开发项目资金。
按项核对办理要求
-/
def check_87477599c5d5_26 : Rule :=
  ⟨"各级人民政府及其有关部门和单位应当采取措施，保证下列资金中有用于农业技术推广的部分：", .duty, ["粮食生产专项资金", "老区建设经费中用于农业开发的项目", "国家确定的农业开发项目资金"]⟩
theorem rule_87477599c5d5_26 (i : Nat) (e : Evidence) :
    review check_87477599c5d5_26 i e = positive check_87477599c5d5_26.mode ↔
    e.scope check_87477599c5d5_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87477599c5d5_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87477599c5d5_26 i e
example : tests check_87477599c5d5_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十三条（节选）　常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并依法向社会公布：（一）常务委员会年度监督工作计划；（二）常务委员会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、专题调研报告；（三）常务委员会对报告的审议意见；（四）人民政府、监察委员会、人民法院、人民检察院对常务委员会审议意见和执法检查报告研究处理情况的报告；（五）常务委员会作出的决议；（六）人民政府、监察委员会、人民法院、人民检察院对常务委员会决议执行情况的报告；（七）其他应当通报或者公布的事项。
按项核对办理要求
-/
def check_269aa5382a83_63 : Rule :=
  ⟨"常务委员会行使监督职权中的下列事项，应当向本级人民代表大会代表通报并依法向社会公布：", .duty, ["常务委员会年度监督工作计划", "常务委员会听取和审议的专项工作报告、财政经济工作监督有关报告、执法检查报告、专题调研报告", "常务委员会对报告的审议意见", "人民政府、监察委员会、人民法院、人民检察院对常务委员会审议意见和执法检查报告研究处理情况的报告", "常务委员会作出的决议", "人民政府、监察委员会、人民法院、人民检察院对常务委员会决议执行情况的报告", "其他应当通报或者公布的事项"]⟩
theorem rule_269aa5382a83_63 (i : Nat) (e : Evidence) :
    review check_269aa5382a83_63 i e = positive check_269aa5382a83_63.mode ↔
    e.scope check_269aa5382a83_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_269aa5382a83_63 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_269aa5382a83_63 i e
example : tests check_269aa5382a83_63 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十五条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，由开发单位或者个人向土地所在地设区的市、县（市）人民政府自然资源主管部门提出申请，按照下列规定批准：（一）一次性开发不满二十公顷的，由县级人民政府批准；（二）一次性开发二十公顷以上的，由设区的市人民政府批准。
按项核对办理规定
-/
def check_a99591739121_25 : Rule :=
  ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，由开发单位或者个人向土地所在地设区的市、县（市）人民政府自然资源主管部门提出申请，按照下列规定批准：", .standard, ["一次性开发不满二十公顷的，由县级人民政府批准", "一次性开发二十公顷以上的，由设区的市人民政府批准"]⟩
theorem rule_a99591739121_25 (i : Nat) (e : Evidence) :
    review check_a99591739121_25 i e = positive check_a99591739121_25.mode ↔
    e.scope check_a99591739121_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a99591739121_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a99591739121_25 i e
example : tests check_a99591739121_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十三条（节选）　农村村民建住宅不得超过下列用地面积标准：（一）占用宅基地和村内空闲地的，每户不得超过一百八十平方米；（二）确需占用耕地的，每户不得超过一百二十平方米；（三）因地形条件限制、居住分散而占用荒山、荒坡的，每户不得超过二百四十平方米。
按项核对明列禁止
-/
def check_a99591739121_43 : Rule :=
  ⟨"农村村民建住宅不得超过下列用地面积标准：", .ban, ["占用宅基地和村内空闲地的，每户不得超过一百八十平方米", "确需占用耕地的，每户不得超过一百二十平方米", "因地形条件限制、居住分散而占用荒山、荒坡的，每户不得超过二百四十平方米"]⟩
theorem rule_a99591739121_43 (i : Nat) (e : Evidence) :
    review check_a99591739121_43 i e = positive check_a99591739121_43.mode ↔
    e.scope check_a99591739121_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a99591739121_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a99591739121_43 i e
example : tests check_a99591739121_43 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十条（节选）　慈善组织应当及时发布、更新以下信息：（一）组织章程、统一社会信用代码和登记证书号码；（二）负责人信息和决策、执行、监督机构成员信息；（三）年度工作报告、经审计的财务会计报告；（四）开展募捐、接受捐赠、捐赠款物使用的情况；（五）慈善项目实施、资产保值增值的情况；（六）国务院民政部门要求公开的其他信息。
按项核对办理要求
-/
def check_b7594f51f245_40 : Rule :=
  ⟨"慈善组织应当及时发布、更新以下信息：", .duty, ["组织章程、统一社会信用代码和登记证书号码", "负责人信息和决策、执行、监督机构成员信息", "年度工作报告、经审计的财务会计报告", "开展募捐、接受捐赠、捐赠款物使用的情况", "慈善项目实施、资产保值增值的情况", "国务院民政部门要求公开的其他信息"]⟩
theorem rule_b7594f51f245_40 (i : Nat) (e : Evidence) :
    review check_b7594f51f245_40 i e = positive check_b7594f51f245_40.mode ↔
    e.scope check_b7594f51f245_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7594f51f245_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b7594f51f245_40 i e
example : tests check_b7594f51f245_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第四十一条（节选）　慈善信托受托人应当及时发布、更新以下信息：（一）慈善信托设立情况说明；（二）信托事务处理情况报告、财产状况报告；（三）慈善信托变更、终止情况；（四）备案的民政部门要求公开的其他信息。
按项核对办理要求
-/
def check_b7594f51f245_41 : Rule :=
  ⟨"慈善信托受托人应当及时发布、更新以下信息：", .duty, ["慈善信托设立情况说明", "信托事务处理情况报告、财产状况报告", "慈善信托变更、终止情况", "备案的民政部门要求公开的其他信息"]⟩
theorem rule_b7594f51f245_41 (i : Nat) (e : Evidence) :
    review check_b7594f51f245_41 i e = positive check_b7594f51f245_41.mode ↔
    e.scope check_b7594f51f245_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7594f51f245_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b7594f51f245_41 i e
example : tests check_b7594f51f245_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第八条（节选）　下列工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家规定的规模标准的，必须进行招标：（一）基础设施、公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府资金的项目；（四）法律、法规规定应当进行招标的其他项目。
按项核对办理要求
-/
def check_db8c38cd5f79_8 : Rule :=
  ⟨"下列工程建设项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，符合国家规定的规模标准的，必须进行招标：", .duty, ["基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府资金的项目", "法律、法规规定应当进行招标的其他项目"]⟩
theorem rule_db8c38cd5f79_8 (i : Nat) (e : Evidence) :
    review check_db8c38cd5f79_8 i e = positive check_db8c38cd5f79_8.mode ↔
    e.scope check_db8c38cd5f79_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db8c38cd5f79_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db8c38cd5f79_8 i e
example : tests check_db8c38cd5f79_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五十二条（节选）　行政监督部门在招标投标活动中监督检查下列内容：（一）招标投标当事人有关招标投标的行为是否符合法律、法规规定的权限、程序；（二）招标、投标的有关文件、资料的合法性、真实性；（三）资格审查、开标、评标、定标过程是否合法以及是否符合招标文件、资格预审文件规定；（四）招标投标结果的执行情况。
按项核对审议与决定事项
-/
def check_db8c38cd5f79_52 : Rule :=
  ⟨"行政监督部门在招标投标活动中监督检查下列内容：", .agenda, ["招标投标当事人有关招标投标的行为是否符合法律、法规规定的权限、程序", "招标、投标的有关文件、资料的合法性、真实性", "资格审查、开标、评标、定标过程是否合法以及是否符合招标文件、资格预审文件规定", "招标投标结果的执行情况"]⟩
theorem rule_db8c38cd5f79_52 (i : Nat) (e : Evidence) :
    review check_db8c38cd5f79_52 i e = positive check_db8c38cd5f79_52.mode ↔
    e.scope check_db8c38cd5f79_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_db8c38cd5f79_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_db8c38cd5f79_52 i e
example : tests check_db8c38cd5f79_52 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第三十二条（节选）　鼓励和支持在容易发生水土流失的区域，采取下列有利于水土保持的措施：（一）免耕、等高耕作、轮耕轮作、间作套种、节水灌溉、秸秆还田、种植绿肥、果园种草、田坎种草、田埂种草等；（二）封禁抚育、轮封轮牧、舍饲圈养；（三）发展沼气、节柴灶，利用太阳能、风能和水能，以煤、电、气代替薪柴等；（四）其他有利于水土保持的措施。
按项核对政策支持
-/
def check_9635c3aa9001_32 : Rule :=
  ⟨"鼓励和支持在容易发生水土流失的区域，采取下列有利于水土保持的措施：", .support, ["免耕、等高耕作、轮耕轮作、间作套种、节水灌溉、秸秆还田、种植绿肥、果园种草、田坎种草、田埂种草等", "封禁抚育、轮封轮牧、舍饲圈养", "发展沼气、节柴灶，利用太阳能、风能和水能，以煤、电、气代替薪柴等", "其他有利于水土保持的措施"]⟩
theorem rule_9635c3aa9001_32 (i : Nat) (e : Evidence) :
    review check_9635c3aa9001_32 i e = positive check_9635c3aa9001_32.mode ↔
    e.scope check_9635c3aa9001_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9635c3aa9001_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9635c3aa9001_32 i e
example : tests check_9635c3aa9001_32 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第二十一条（节选）　矿山安全监管部门矿山安全监督工作按下列规定分级管理：（一）省人民政府矿山安全监管部门负责对全省矿山安全工作以及省级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督；（二）设区的市人民政府的矿山安全监管部门负责对本辖区内的国有、外商投资矿山企业以及同级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督；（三）县级人民政府矿山安全监管部门负责对本辖区内的乡镇矿山以及同级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督。
按项核对办理规定
-/
def check_ff68e9000a86_21 : Rule :=
  ⟨"矿山安全监管部门矿山安全监督工作按下列规定分级管理：", .standard, ["省人民政府矿山安全监管部门负责对全省矿山安全工作以及省级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督", "设区的市人民政府的矿山安全监管部门负责对本辖区内的国有、外商投资矿山企业以及同级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督", "县级人民政府矿山安全监管部门负责对本辖区内的乡镇矿山以及同级矿山行业管理部门实施《矿山安全法》和本办法进行统一监督"]⟩
theorem rule_ff68e9000a86_21 (i : Nat) (e : Evidence) :
    review check_ff68e9000a86_21 i e = positive check_ff68e9000a86_21.mode ↔
    e.scope check_ff68e9000a86_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff68e9000a86_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff68e9000a86_21 i e
example : tests check_ff68e9000a86_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第十七条（节选）　用能单位应当采取下列措施，控制新增能耗，降低能源消耗，有效、合理地利用能源，防止能源浪费：（一）制定并实施节能计划和节能技术措施；（二）建立节能目标责任制和节能奖惩制度；（三）加强能源消耗定额管理，实行能源成本控制管理；（四）建立健全能源计量、检测管理制度，按照规定配备和使用能源计量器具，保证能源计量数据的准确和可追溯；（五）建立月度能源消费统计台账和能源利用情况分析制度；（六）定期开展节能教育和岗位节能培训。
按项核对办理要求
-/
def check_c18e0e5a40f5_17 : Rule :=
  ⟨"用能单位应当采取下列措施，控制新增能耗，降低能源消耗，有效、合理地利用能源，防止能源浪费：", .duty, ["制定并实施节能计划和节能技术措施", "建立节能目标责任制和节能奖惩制度", "加强能源消耗定额管理，实行能源成本控制管理", "建立健全能源计量、检测管理制度，按照规定配备和使用能源计量器具，保证能源计量数据的准确和可追溯", "建立月度能源消费统计台账和能源利用情况分析制度", "定期开展节能教育和岗位节能培训"]⟩
theorem rule_c18e0e5a40f5_17 (i : Nat) (e : Evidence) :
    review check_c18e0e5a40f5_17 i e = positive check_c18e0e5a40f5_17.mode ↔
    e.scope check_c18e0e5a40f5_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c18e0e5a40f5_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c18e0e5a40f5_17 i e
example : tests check_c18e0e5a40f5_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第八条（节选）　举行集会、游行、示威的申请，必须由负责人在举行日期的五日前向主管机关提出，并按下列程序办理手续：（一）递交申请书；（二）交验本人的居民身份证或者能够证明本人身份的其他证件；（三）填写《集会游行示威申请表》。
按项核对办理要求
-/
def check_406dceff1c4c_8 : Rule :=
  ⟨"举行集会、游行、示威的申请，必须由负责人在举行日期的五日前向主管机关提出，并按下列程序办理手续：", .duty, ["递交申请书", "交验本人的居民身份证或者能够证明本人身份的其他证件", "填写《集会游行示威申请表》"]⟩
theorem rule_406dceff1c4c_8 (i : Nat) (e : Evidence) :
    review check_406dceff1c4c_8 i e = positive check_406dceff1c4c_8.mode ↔
    e.scope check_406dceff1c4c_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_406dceff1c4c_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_406dceff1c4c_8 i e
example : tests check_406dceff1c4c_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二十九条（节选）　县级以上河长制湖长制工作机构、河长制湖长制责任单位未按照规定履行职责，有下列情形之一的，本级河长、湖长可以约谈该部门负责人，也可以提请总河长、副总河长、总湖长、副总湖长约谈该部门负责人：（一）未按照河长、湖长的督查要求履行日常监督检查或者处理职责的；（二）未落实整改措施和整改要求的；（三）接到属于河长制湖长制职责范围的投诉举报，未依法履行处理或者查处职责的；（四）其他违反河长制湖长制相关规定的行为。
按项核对择一事由
-/
def check_87b30ca91a15_29 : Rule :=
  ⟨"县级以上河长制湖长制工作机构、河长制湖长制责任单位未按照规定履行职责，有下列情形之一的，本级河长、湖长可以约谈该部门负责人，也可以提请总河长、副总河长、总湖长、副总湖长约谈该部门负责人：", .trigger, ["未按照河长、湖长的督查要求履行日常监督检查或者处理职责的", "未落实整改措施和整改要求的", "接到属于河长制湖长制职责范围的投诉举报，未依法履行处理或者查处职责的", "其他违反河长制湖长制相关规定的行为"]⟩
theorem rule_87b30ca91a15_29 (i : Nat) (e : Evidence) :
    review check_87b30ca91a15_29 i e = positive check_87b30ca91a15_29.mode ↔
    e.scope check_87b30ca91a15_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87b30ca91a15_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_87b30ca91a15_29 i e
example : tests check_87b30ca91a15_29 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十五条（节选）　审计机关对国有、国有资本占控股地位或者主导地位的地方金融机构的财务收支情况，依法进行审计监督，包括下列内容：（一）贷款等资产业务情况；（二）存款等负债业务情况；（三）表外业务情况；（四）收入、成本、费用情况；（五）利润及其分配、使用情况；（六）依法缴纳税费情况；（七）风险管理与内部控制制度的建立和执行情况；（八）法律、法规和规章规定的其他情况。
按项核对列明范围
-/
def check_b27ad4300a79_25 : Rule :=
  ⟨"审计机关对国有、国有资本占控股地位或者主导地位的地方金融机构的财务收支情况，依法进行审计监督，包括下列内容：", .includeItem, ["贷款等资产业务情况", "存款等负债业务情况", "表外业务情况", "收入、成本、费用情况", "利润及其分配、使用情况", "依法缴纳税费情况", "风险管理与内部控制制度的建立和执行情况", "法律、法规和规章规定的其他情况"]⟩
theorem rule_b27ad4300a79_25 (i : Nat) (e : Evidence) :
    review check_b27ad4300a79_25 i e = positive check_b27ad4300a79_25.mode ↔
    e.scope check_b27ad4300a79_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b27ad4300a79_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b27ad4300a79_25 i e
example : tests check_b27ad4300a79_25 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第十五条（节选）　各级人民政府和有关行政主管部门应当扶持下列企业发展生产，提高经济和社会效益：(一)民族乡、民族村所办企业；(二)少数民族职工占百分之三十以上的企业；(三)民族贸易企业和民族用品定点生产企业；(四)清真食品（含清真饮食、副食）企业。
按项核对办理要求
-/
def check_6cb481994a2c_15 : Rule :=
  ⟨"各级人民政府和有关行政主管部门应当扶持下列企业发展生产，提高经济和社会效益：", .duty, ["民族乡、民族村所办企业", "少数民族职工占百分之三十以上的企业", "民族贸易企业和民族用品定点生产企业", "清真食品（含清真饮食、副食）企业"]⟩
theorem rule_6cb481994a2c_15 (i : Nat) (e : Evidence) :
    review check_6cb481994a2c_15 i e = positive check_6cb481994a2c_15.mode ↔
    e.scope check_6cb481994a2c_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cb481994a2c_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cb481994a2c_15 i e
example : tests check_6cb481994a2c_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第九条（节选）　协商不能达成协议的，按下列规定申请调处：（一）发生在县内的，当事人可向所在县自然资源主管部门提出调处申请；（二）发生在设区的市的辖区区域内跨县的，当事人可向所在地的设区的市的自然资源主管部门提出调处申请；（三）发生在省内跨设区的市的辖区区域的，或者发生在中央所属单位与地方所属单位之间的，以及其他不属于前两项情况的，当事人可向省自然资源主管部门提出调处申请。
按项核对办理规定
-/
def check_a044e6e804ab_9 : Rule :=
  ⟨"协商不能达成协议的，按下列规定申请调处：", .standard, ["发生在县内的，当事人可向所在县自然资源主管部门提出调处申请", "发生在设区的市的辖区区域内跨县的，当事人可向所在地的设区的市的自然资源主管部门提出调处申请", "发生在省内跨设区的市的辖区区域的，或者发生在中央所属单位与地方所属单位之间的，以及其他不属于前两项情况的，当事人可向省自然资源主管部门提出调处申请"]⟩
theorem rule_a044e6e804ab_9 (i : Nat) (e : Evidence) :
    review check_a044e6e804ab_9 i e = positive check_a044e6e804ab_9.mode ↔
    e.scope check_a044e6e804ab_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a044e6e804ab_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a044e6e804ab_9 i e
example : tests check_a044e6e804ab_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第二十二条（节选）　跨县的一方提出在另一方境内有插花山，应出示有关证据，如另一方有异议，也应出示有关证据，由自然资源主管部门验证后，按下列规定确定权属：（一）双方均能出示证据的，山权、天然林林权归证据确凿、理由充分的一方所有；（二）只有一方能出示证据的，山权、天然林林权归出示证据的一方所有；（三）双方均无证据的，应根据是否长期经营管理等历史和现实情况，结合自然地形，合理确定山权和天然林林权的权属。
按项核对办理规定
-/
def check_a044e6e804ab_22 : Rule :=
  ⟨"跨县的一方提出在另一方境内有插花山，应出示有关证据，如另一方有异议，也应出示有关证据，由自然资源主管部门验证后，按下列规定确定权属：", .standard, ["双方均能出示证据的，山权、天然林林权归证据确凿、理由充分的一方所有", "只有一方能出示证据的，山权、天然林林权归出示证据的一方所有", "双方均无证据的，应根据是否长期经营管理等历史和现实情况，结合自然地形，合理确定山权和天然林林权的权属"]⟩
theorem rule_a044e6e804ab_22 (i : Nat) (e : Evidence) :
    review check_a044e6e804ab_22 i e = positive check_a044e6e804ab_22.mode ↔
    e.scope check_a044e6e804ab_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a044e6e804ab_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a044e6e804ab_22 i e
example : tests check_a044e6e804ab_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第九条（节选）　从事生产经营的企业事业单位应当建立并实行下列内部价格管理制度：(一)价格制定(调整)审批制度；(二)成本资料、进销价格台账制度；(三)明码标价制度；(四)价格自查制度；(五)价格工作岗位责任制度。
按项核对办理要求
-/
def check_c771d5297f5d_9 : Rule :=
  ⟨"从事生产经营的企业事业单位应当建立并实行下列内部价格管理制度：", .duty, ["价格制定(调整)审批制度", "成本资料、进销价格台账制度", "明码标价制度", "价格自查制度", "价格工作岗位责任制度"]⟩
theorem rule_c771d5297f5d_9 (i : Nat) (e : Evidence) :
    review check_c771d5297f5d_9 i e = positive check_c771d5297f5d_9.mode ↔
    e.scope check_c771d5297f5d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c771d5297f5d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c771d5297f5d_9 i e
example : tests check_c771d5297f5d_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第十九条（节选）　风景区内的缆车、索道等重大建设项目的选址方案以及下列建设项目的选址和设计方案，应当经风景区管理机构提出意见报九江市人民政府审核后，报省人民政府林业主管部门核准：（一）总建筑面积超过三千平方米或者占地面积超过二千平方米的各类建设项目；（二）景点内的所有建设项目和景区内建筑面积超过八百平方米的各类建设项目；（三）牯岭地区的所有新建、扩建项目；（四）由省人民政府林业主管部门认定的其他建设项目。
按项核对办理要求
-/
def check_7ccb75805a56_19 : Rule :=
  ⟨"风景区内的缆车、索道等重大建设项目的选址方案以及下列建设项目的选址和设计方案，应当经风景区管理机构提出意见报九江市人民政府审核后，报省人民政府林业主管部门核准：", .duty, ["总建筑面积超过三千平方米或者占地面积超过二千平方米的各类建设项目", "景点内的所有建设项目和景区内建筑面积超过八百平方米的各类建设项目", "牯岭地区的所有新建、扩建项目", "由省人民政府林业主管部门认定的其他建设项目"]⟩
theorem rule_7ccb75805a56_19 (i : Nat) (e : Evidence) :
    review check_7ccb75805a56_19 i e = positive check_7ccb75805a56_19.mode ↔
    e.scope check_7ccb75805a56_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ccb75805a56_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ccb75805a56_19 i e
example : tests check_7ccb75805a56_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第十七条（节选）　在文物保护单位的保护范围内，除禁止从事前条所列活动外，还禁止从事下列活动：（一）刻划、涂污、损坏文物；（二）刻划、涂污、损毁或者擅自移动文物保护单位标志；（三）损坏文物保护设施；（四）毁林开荒、开挖沟渠、采石、取土；（五）法律、法规禁止的其他活动。
按项核对明列禁止
-/
def check_bd47c9e6c64a_17 : Rule :=
  ⟨"在文物保护单位的保护范围内，除禁止从事前条所列活动外，还禁止从事下列活动：", .ban, ["刻划、涂污、损坏文物", "刻划、涂污、损毁或者擅自移动文物保护单位标志", "损坏文物保护设施", "毁林开荒、开挖沟渠、采石、取土", "法律、法规禁止的其他活动"]⟩
theorem rule_bd47c9e6c64a_17 (i : Nat) (e : Evidence) :
    review check_bd47c9e6c64a_17 i e = positive check_bd47c9e6c64a_17.mode ↔
    e.scope check_bd47c9e6c64a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd47c9e6c64a_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bd47c9e6c64a_17 i e
example : tests check_bd47c9e6c64a_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第二十三条（节选）　学校、幼儿园应当采取必要措施预防并制止教职员工以及其他进入校（园）的人员实施下列行为：（一）与未成年人发生恋爱关系、性关系；（二）抚摸、故意触碰未成年人身体特定部位等猥亵行为；（三）向未成年人作出具有调戏、挑逗或者具有性暗示的言行；（四）向未成年人展示传播包含色情、淫秽内容的信息、书刊、影片、音像、图片或者其他淫秽物品；（五）其他构成性侵害、性骚扰的行为。
按项核对办理要求
-/
def check_83579ad42747_23 : Rule :=
  ⟨"学校、幼儿园应当采取必要措施预防并制止教职员工以及其他进入校（园）的人员实施下列行为：", .duty, ["与未成年人发生恋爱关系、性关系", "抚摸、故意触碰未成年人身体特定部位等猥亵行为", "向未成年人作出具有调戏、挑逗或者具有性暗示的言行", "向未成年人展示传播包含色情、淫秽内容的信息、书刊、影片、音像、图片或者其他淫秽物品", "其他构成性侵害、性骚扰的行为"]⟩
theorem rule_83579ad42747_23 (i : Nat) (e : Evidence) :
    review check_83579ad42747_23 i e = positive check_83579ad42747_23.mode ↔
    e.scope check_83579ad42747_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83579ad42747_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83579ad42747_23 i e
example : tests check_83579ad42747_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第七条（节选）　县级以上人民政府林业主管部门应当对下列林木种质资源予以重点保护：（一）列入国家和省重点保护野生植物名录的林木种质资源；（二）珍稀、濒危和本省特有的林木种质资源；（三）需要保存的乡土树种、地方主要造林树种等林木种质资源；（四）其他需要重点保护的林木种质资源。
按项核对办理要求
-/
def check_061885a49bbc_7 : Rule :=
  ⟨"县级以上人民政府林业主管部门应当对下列林木种质资源予以重点保护：", .duty, ["列入国家和省重点保护野生植物名录的林木种质资源", "珍稀、濒危和本省特有的林木种质资源", "需要保存的乡土树种、地方主要造林树种等林木种质资源", "其他需要重点保护的林木种质资源"]⟩
theorem rule_061885a49bbc_7 (i : Nat) (e : Evidence) :
    review check_061885a49bbc_7 i e = positive check_061885a49bbc_7.mode ↔
    e.scope check_061885a49bbc_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_061885a49bbc_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_061885a49bbc_7 i e
example : tests check_061885a49bbc_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第十四条（节选）　林业主管部门按照下列权限对转让森林资源的申请进行审核或者审批：（一）面积五百公顷以下的，由县级人民政府林业主管部门审核或者审批；（二）面积五百公顷以上一千公顷以下的，由设区的市人民政府林业主管部门审核或者审批；（三）面积一千公顷以上的，由省人民政府林业主管部门审核或者审批。
按项核对办理规定
-/
def check_9b197cccc512_14 : Rule :=
  ⟨"林业主管部门按照下列权限对转让森林资源的申请进行审核或者审批：", .standard, ["面积五百公顷以下的，由县级人民政府林业主管部门审核或者审批", "面积五百公顷以上一千公顷以下的，由设区的市人民政府林业主管部门审核或者审批", "面积一千公顷以上的，由省人民政府林业主管部门审核或者审批"]⟩
theorem rule_9b197cccc512_14 (i : Nat) (e : Evidence) :
    review check_9b197cccc512_14 i e = positive check_9b197cccc512_14.mode ↔
    e.scope check_9b197cccc512_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b197cccc512_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9b197cccc512_14 i e
example : tests check_9b197cccc512_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第二十条（节选）　与气候条件密切相关的下列规划和建设项目，应当进行气候可行性论证：（一）城市规划；（二）国家或者省重点建设工程、重大区域性经济开发项目；（三）大型太阳能、风能等气候资源开发利用项目。
按项核对办理要求
-/
def check_0e237a72c83b_20 : Rule :=
  ⟨"与气候条件密切相关的下列规划和建设项目，应当进行气候可行性论证：", .duty, ["城市规划", "国家或者省重点建设工程、重大区域性经济开发项目", "大型太阳能、风能等气候资源开发利用项目"]⟩
theorem rule_0e237a72c83b_20 (i : Nat) (e : Evidence) :
    review check_0e237a72c83b_20 i e = positive check_0e237a72c83b_20.mode ↔
    e.scope check_0e237a72c83b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e237a72c83b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0e237a72c83b_20 i e
example : tests check_0e237a72c83b_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第十二条（节选）　与气候条件密切相关的下列规划和项目应当进行气候可行性论证：（一）城市规划；（二）国家重点建设工程、重大区域性经济开发项目；（三）大型太阳能、风能等气候资源开发利用项目。
按项核对办理要求
-/
def check_161f3c56700e_12 : Rule :=
  ⟨"与气候条件密切相关的下列规划和项目应当进行气候可行性论证：", .duty, ["城市规划", "国家重点建设工程、重大区域性经济开发项目", "大型太阳能、风能等气候资源开发利用项目"]⟩
theorem rule_161f3c56700e_12 (i : Nat) (e : Evidence) :
    review check_161f3c56700e_12 i e = positive check_161f3c56700e_12.mode ↔
    e.scope check_161f3c56700e_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_161f3c56700e_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_161f3c56700e_12 i e
example : tests check_161f3c56700e_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第十六条（节选）　下列国有水利工程，建设单位应当设置水利工程管理单位：（一）大、中型水库；（二）保护面积在五万亩以上的圩堤；（三）大、中型灌区；（四）大型泵站。
按项核对办理要求
-/
def check_1719c6a94816_16 : Rule :=
  ⟨"下列国有水利工程，建设单位应当设置水利工程管理单位：", .duty, ["大、中型水库", "保护面积在五万亩以上的圩堤", "大、中型灌区", "大型泵站"]⟩
theorem rule_1719c6a94816_16 (i : Nat) (e : Evidence) :
    review check_1719c6a94816_16 i e = positive check_1719c6a94816_16.mode ↔
    e.scope check_1719c6a94816_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1719c6a94816_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1719c6a94816_16 i e
example : tests check_1719c6a94816_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第四十条（节选）　因特殊需要进行下列活动的，除应当经河道主管机关批准同意外，还应当按有关标准向河道主管机关缴纳河道工程修建维护管理费：（一）占用堤防、护堤地、洲滩；（二）利用堤防通车。
按项核对办理要求
-/
def check_228549236539_40 : Rule :=
  ⟨"因特殊需要进行下列活动的，除应当经河道主管机关批准同意外，还应当按有关标准向河道主管机关缴纳河道工程修建维护管理费：", .duty, ["占用堤防、护堤地、洲滩", "利用堤防通车"]⟩
theorem rule_228549236539_40 (i : Nat) (e : Evidence) :
    review check_228549236539_40 i e = positive check_228549236539_40.mode ↔
    e.scope check_228549236539_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_228549236539_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_228549236539_40 i e
example : tests check_228549236539_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a1a8934f455c
原文节选
第三十三条（节选）　倡导公民自觉遵守下列公共卫生文明行为规范：（一）爱护公共环境卫生，减少生活垃圾产生；（二）文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯；（三）呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏时遮掩口鼻；（四）选择步行、骑行、乘坐公共交通工具等绿色出行方式；（五）使用环保用品，减少使用一次性用品；（六）其他维护公共卫生的文明行为。
按项核对政策支持
-/
def check_980be898e706_33 : Rule :=
  ⟨"倡导公民自觉遵守下列公共卫生文明行为规范：", .support, ["爱护公共环境卫生，减少生活垃圾产生", "文明用餐，自觉保持勤洗手、分餐公筷等卫生习惯", "呼吸道有不适症状时佩戴口罩，咳嗽、打喷嚏时遮掩口鼻", "选择步行、骑行、乘坐公共交通工具等绿色出行方式", "使用环保用品，减少使用一次性用品", "其他维护公共卫生的文明行为"]⟩
theorem rule_980be898e706_33 (i : Nat) (e : Evidence) :
    review check_980be898e706_33 i e = positive check_980be898e706_33.mode ↔
    e.scope check_980be898e706_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_980be898e706_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_980be898e706_33 i e
example : tests check_980be898e706_33 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第八条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权；（九）监督物业共用部位、共用设施设备专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_6f620ce6e5e2_8 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共用部位、共用设施设备和相关场地使用情况享有知情权和监督权", "监督物业共用部位、共用设施设备专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_6f620ce6e5e2_8 (i : Nat) (e : Evidence) :
    review check_6f620ce6e5e2_8 i e = positive check_6f620ce6e5e2_8.mode ↔
    e.scope check_6f620ce6e5e2_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f620ce6e5e2_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f620ce6e5e2_8 i e
example : tests check_6f620ce6e5e2_8 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第十五条（节选）　业主大会决定下列事项：（一）制定和修改业主大会议事规则及管理规约；（二）选举业主委员会或者更换业主委员会成员；（三）监督业主委员会工作，听取业主委员会的工作报告，改变或者撤销业主委员会不适当的决定；（四）选聘和解聘物业服务企业；（五）拟订物业服务内容、标准以及物业服务收费方案；（六）使用共用部位、共用设施设备专项维修资金；（七）筹集共用部位、共用设施设备专项维修资金；（八）改建、重建建筑物及其附属设施；（九）改变共有部分的用途或者利用共有部分从事经营活动；（十）法律、法规或者管理规约规定的应当由业主共同决定的事项。
按项核对审议与决定事项
-/
def check_6f620ce6e5e2_15 : Rule :=
  ⟨"业主大会决定下列事项：", .agenda, ["制定和修改业主大会议事规则及管理规约", "选举业主委员会或者更换业主委员会成员", "监督业主委员会工作，听取业主委员会的工作报告，改变或者撤销业主委员会不适当的决定", "选聘和解聘物业服务企业", "拟订物业服务内容、标准以及物业服务收费方案", "使用共用部位、共用设施设备专项维修资金", "筹集共用部位、共用设施设备专项维修资金", "改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "法律、法规或者管理规约规定的应当由业主共同决定的事项"]⟩
theorem rule_6f620ce6e5e2_15 (i : Nat) (e : Evidence) :
    review check_6f620ce6e5e2_15 i e = positive check_6f620ce6e5e2_15.mode ↔
    e.scope check_6f620ce6e5e2_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f620ce6e5e2_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f620ce6e5e2_15 i e
example : tests check_6f620ce6e5e2_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第三十五条（节选）　在办理物业承接验收手续时，建设单位应当向前期物业服务企业移交物业管理用房和下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；（二）设施设备清单及其安装、使用和维护保养等技术资料、出厂资料；（三）物业质量保修文件和物业使用说明文件；（四）物业管理所必需的其他资料。
按项核对办理要求
-/
def check_6f620ce6e5e2_35 : Rule :=
  ⟨"在办理物业承接验收手续时，建设单位应当向前期物业服务企业移交物业管理用房和下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料", "设施设备清单及其安装、使用和维护保养等技术资料、出厂资料", "物业质量保修文件和物业使用说明文件", "物业管理所必需的其他资料"]⟩
theorem rule_6f620ce6e5e2_35 (i : Nat) (e : Evidence) :
    review check_6f620ce6e5e2_35 i e = positive check_6f620ce6e5e2_35.mode ↔
    e.scope check_6f620ce6e5e2_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f620ce6e5e2_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f620ce6e5e2_35 i e
example : tests check_6f620ce6e5e2_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五十三条（节选）　物业服务合同终止时，物业服务企业应当向业主委员会交还下列资料和财物：（一）本条例第三十五条第一款和第四十七条规定的资料；（二）物业管理用房；（三）物业服务期间改造、维修、保养有关物业形成的技术资料；（四）物业服务期间业主出资配置的固定设施设备；（五）其他应当移交的财物、资料。
按项核对办理要求
-/
def check_6f620ce6e5e2_53 : Rule :=
  ⟨"物业服务合同终止时，物业服务企业应当向业主委员会交还下列资料和财物：", .duty, ["本条例第三十五条第一款和第四十七条规定的资料", "物业管理用房", "物业服务期间改造、维修、保养有关物业形成的技术资料", "物业服务期间业主出资配置的固定设施设备", "其他应当移交的财物、资料"]⟩
theorem rule_6f620ce6e5e2_53 (i : Nat) (e : Evidence) :
    review check_6f620ce6e5e2_53 i e = positive check_6f620ce6e5e2_53.mode ↔
    e.scope check_6f620ce6e5e2_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f620ce6e5e2_53 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6f620ce6e5e2_53 i e
example : tests check_6f620ce6e5e2_53 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三条（节选）　矛盾纠纷多元化解工作，应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：（一）遵守法律法规和国家政策，尊重公序良俗；（二）预防为主，和解、调解优先；（三）以人为本，高效便民；（四）属地管理，统筹协调联动，谁主管谁负责。
按项核对办理要求
-/
def check_0c592052d1b8_3 : Rule :=
  ⟨"矛盾纠纷多元化解工作，应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：", .duty, ["遵守法律法规和国家政策，尊重公序良俗", "预防为主，和解、调解优先", "以人为本，高效便民", "属地管理，统筹协调联动，谁主管谁负责"]⟩
theorem rule_0c592052d1b8_3 (i : Nat) (e : Evidence) :
    review check_0c592052d1b8_3 i e = positive check_0c592052d1b8_3.mode ↔
    e.scope check_0c592052d1b8_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c592052d1b8_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c592052d1b8_3 i e
example : tests check_0c592052d1b8_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第十条（节选）　下列事项由省人民代表大会制定地方性法规：（一）本省特别重大的事项；（二）涉及省人民代表大会职权及其工作规则的事项；（三）法律规定由省人民代表大会制定法规的事项；（四）省人民代表大会认为应当由其制定法规的事项；（五）常务委员会认为需要提请省人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_797d3d25c0f4_10 : Rule :=
  ⟨"下列事项由省人民代表大会制定地方性法规：", .legislation, ["本省特别重大的事项", "涉及省人民代表大会职权及其工作规则的事项", "法律规定由省人民代表大会制定法规的事项", "省人民代表大会认为应当由其制定法规的事项", "常务委员会认为需要提请省人民代表大会制定法规的事项"]⟩
theorem rule_797d3d25c0f4_10 (i : Nat) (e : Evidence) :
    review check_797d3d25c0f4_10 i e = positive check_797d3d25c0f4_10.mode ↔
    e.scope check_797d3d25c0f4_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_797d3d25c0f4_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_797d3d25c0f4_10 i e
example : tests check_797d3d25c0f4_10 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第十条（节选）　原有企业改组为股份合作制的，应当经原企业资产所有者和职工大会或者职工代表大会同意，报原企业行政主管部门批准，并向企业行政主管部门提供下列文件：(一)申请报告；(二)实施方案；(三)企业章程；(四)职工大会或者职工代表大会的有关决议；(五)依法对企业资产进行评估的报告以及股东出资的验资报告；(六)审批部门规定的其他文件。
按项核对办理要求
-/
def check_05dc7d1961b0_10 : Rule :=
  ⟨"原有企业改组为股份合作制的，应当经原企业资产所有者和职工大会或者职工代表大会同意，报原企业行政主管部门批准，并向企业行政主管部门提供下列文件：", .duty, ["申请报告", "实施方案", "企业章程", "职工大会或者职工代表大会的有关决议", "依法对企业资产进行评估的报告以及股东出资的验资报告", "审批部门规定的其他文件"]⟩
theorem rule_05dc7d1961b0_10 (i : Nat) (e : Evidence) :
    review check_05dc7d1961b0_10 i e = positive check_05dc7d1961b0_10.mode ↔
    e.scope check_05dc7d1961b0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05dc7d1961b0_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05dc7d1961b0_10 i e
example : tests check_05dc7d1961b0_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第十六条（节选）　职工(股东)大会行使下列职权：(一)决定企业的经营方针、发展规划和投资计划；(二)选举和罢免董事会、监事会成员并决定其劳动报酬；(三)审议批准董事会和监事会的工作报告；(四)审议批准年度财务预、决算方案和利润分配方案；(五)对企业增加或者减少注册资本作出决议；(六)对企业的分立、合并、终止和清算等重大事项作出决议；(七)修改企业章程；(八)企业章程规定的其他权利。
按项核对明列职责
-/
def check_05dc7d1961b0_16 : Rule :=
  ⟨"职工(股东)大会行使下列职权：", .role, ["决定企业的经营方针、发展规划和投资计划", "选举和罢免董事会、监事会成员并决定其劳动报酬", "审议批准董事会和监事会的工作报告", "审议批准年度财务预、决算方案和利润分配方案", "对企业增加或者减少注册资本作出决议", "对企业的分立、合并、终止和清算等重大事项作出决议", "修改企业章程", "企业章程规定的其他权利"]⟩
theorem rule_05dc7d1961b0_16 (i : Nat) (e : Evidence) :
    review check_05dc7d1961b0_16 i e = positive check_05dc7d1961b0_16.mode ↔
    e.scope check_05dc7d1961b0_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05dc7d1961b0_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05dc7d1961b0_16 i e
example : tests check_05dc7d1961b0_16 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第二十二条（节选）　厂长(经理)主持企业的日常经营管理工作，行使下列职权：(一)组织实施职工(股东)大会和董事会的决议；(二)组织实施企业年度经营计划和投资方案；(三)拟订企业内部机构设置的方案；(四)制定企业的具体规章制度；(五)提出企业年度财务预、决算方案和利润分配方案；(六)提请聘任或者解聘副厂长(副经理)；(七)聘任或者解聘、奖励或者处分企业中层以下管理人员；(八)企业章程和董事会授予的其他职权。
按项核对明列职责
-/
def check_05dc7d1961b0_22 : Rule :=
  ⟨"厂长(经理)主持企业的日常经营管理工作，行使下列职权：", .role, ["组织实施职工(股东)大会和董事会的决议", "组织实施企业年度经营计划和投资方案", "拟订企业内部机构设置的方案", "制定企业的具体规章制度", "提出企业年度财务预、决算方案和利润分配方案", "提请聘任或者解聘副厂长(副经理)", "聘任或者解聘、奖励或者处分企业中层以下管理人员", "企业章程和董事会授予的其他职权"]⟩
theorem rule_05dc7d1961b0_22 (i : Nat) (e : Evidence) :
    review check_05dc7d1961b0_22 i e = positive check_05dc7d1961b0_22.mode ↔
    e.scope check_05dc7d1961b0_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05dc7d1961b0_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05dc7d1961b0_22 i e
example : tests check_05dc7d1961b0_22 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第四十六条（节选）　企业清算后的财产在优先拨付清算费用后，按照下列顺序清偿：(一)所欠职工工资和社会保险费用；(二)所欠税款；(三)所欠债务。
按项核对办理规定
-/
def check_05dc7d1961b0_46 : Rule :=
  ⟨"企业清算后的财产在优先拨付清算费用后，按照下列顺序清偿：", .standard, ["所欠职工工资和社会保险费用", "所欠税款", "所欠债务"]⟩
theorem rule_05dc7d1961b0_46 (i : Nat) (e : Evidence) :
    review check_05dc7d1961b0_46 i e = positive check_05dc7d1961b0_46.mode ↔
    e.scope check_05dc7d1961b0_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_05dc7d1961b0_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_05dc7d1961b0_46 i e
example : tests check_05dc7d1961b0_46 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faa0003b71
原文节选
第二十条（节选）　县级以上人民政府文化主管部门应当根据非物质文化遗产代表性项目的不同特点，制定项目保护规划和年度实施方案，并按照下列规定开展保护工作：（一）对传统表演艺术类的项目，注重传统剧(节)目及其资料的发掘和整理，及时记录老艺人的代表性剧(节)目；（二）对传统美术和技艺类的项目，注重代表性传承人的技艺传承及原材料保护，征集代表性传承人主要代表作品，鼓励探索生产性保护方式；（三）对民俗类的项目，注重在相关地区开展宣传、教育和民俗活动，促进群体传承。
按项核对办理要求
-/
def check_116bace29055_20 : Rule :=
  ⟨"县级以上人民政府文化主管部门应当根据非物质文化遗产代表性项目的不同特点，制定项目保护规划和年度实施方案，并按照下列规定开展保护工作：", .duty, ["对传统表演艺术类的项目，注重传统剧(节)目及其资料的发掘和整理，及时记录老艺人的代表性剧(节)目", "对传统美术和技艺类的项目，注重代表性传承人的技艺传承及原材料保护，征集代表性传承人主要代表作品，鼓励探索生产性保护方式", "对民俗类的项目，注重在相关地区开展宣传、教育和民俗活动，促进群体传承"]⟩
theorem rule_116bace29055_20 (i : Nat) (e : Evidence) :
    review check_116bace29055_20 i e = positive check_116bace29055_20.mode ↔
    e.scope check_116bace29055_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_116bace29055_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_116bace29055_20 i e
example : tests check_116bace29055_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三条（节选）　预算审查监督应当坚持依法规范、全面覆盖、聚焦重点、注重实效，并遵循以下原则：（一）坚持中国共产党的领导；（二）坚持围绕和服务大局；（三）坚持以人民为中心；（四）坚持全过程人民民主；（五）坚持正确监督、有效监督、依法监督。
按项核对办理要求
-/
def check_3bed69c150c6_3 : Rule :=
  ⟨"预算审查监督应当坚持依法规范、全面覆盖、聚焦重点、注重实效，并遵循以下原则：", .duty, ["坚持中国共产党的领导", "坚持围绕和服务大局", "坚持以人民为中心", "坚持全过程人民民主", "坚持正确监督、有效监督、依法监督"]⟩
theorem rule_3bed69c150c6_3 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_3 i e = positive check_3bed69c150c6_3.mode ↔
    e.scope check_3bed69c150c6_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_3 i e
example : tests check_3bed69c150c6_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十五条（节选）　对预算草案及上一年度预算执行情况重点审查下列内容：（一）上一年度预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算安排是否符合预算法等有关法律、法规，是否贯彻落实党中央和上级的决策部署，收支政策是否切实可行；（三）预算编制是否完整，绩效目标设置是否合理、可行，绩效评价结果是否合理应用；（四）重点支出和重大投资项目的预算安排是否适当；（五）对下级人民政府的转移性支出预算是否规范、适当，与财政事权和支出责任划分是否相匹配；（六）预算安排举借的地方政府债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源；（七）政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否统筹衔接；（八）其他与预算有关的重要事项。
按项核对审议与决定事项
-/
def check_3bed69c150c6_15 : Rule :=
  ⟨"对预算草案及上一年度预算执行情况重点审查下列内容：", .agenda, ["上一年度预算执行情况是否符合本级人民代表大会预算决议的要求", "预算安排是否符合预算法等有关法律、法规，是否贯彻落实党中央和上级的决策部署，收支政策是否切实可行", "预算编制是否完整，绩效目标设置是否合理、可行，绩效评价结果是否合理应用", "重点支出和重大投资项目的预算安排是否适当", "对下级人民政府的转移性支出预算是否规范、适当，与财政事权和支出责任划分是否相匹配", "预算安排举借的地方政府债务是否合法、合理，是否有偿还计划和稳定的偿还资金来源", "政府性基金预算、国有资本经营预算、社会保险基金预算与一般公共预算是否统筹衔接", "其他与预算有关的重要事项"]⟩
theorem rule_3bed69c150c6_15 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_15 i e = positive check_3bed69c150c6_15.mode ↔
    e.scope check_3bed69c150c6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_15 i e
example : tests check_3bed69c150c6_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十六条（节选）　对一般公共预算重点审查下列内容：（一）预算收入完整性情况；（二）非税收入依法规范管理情况；（三）预算支出总量及其增减情况；（四）重点支出和重大投资项目预算安排情况；（五）预备费、预算稳定调节基金、预算周转金安排情况；（六）部门预算各项收支纳入预算情况，与支出政策、部门职责衔接匹配情况，项目库建设、重点项目预算安排情况，新增资产配置、结转资金使用等情况；（七）转移支付保障财政事权和支出责任匹配、促进地区间财力均衡、增强基层公共服务保障能力以及使用绩效等情况。
按项核对审议与决定事项
-/
def check_3bed69c150c6_16 : Rule :=
  ⟨"对一般公共预算重点审查下列内容：", .agenda, ["预算收入完整性情况", "非税收入依法规范管理情况", "预算支出总量及其增减情况", "重点支出和重大投资项目预算安排情况", "预备费、预算稳定调节基金、预算周转金安排情况", "部门预算各项收支纳入预算情况，与支出政策、部门职责衔接匹配情况，项目库建设、重点项目预算安排情况，新增资产配置、结转资金使用等情况", "转移支付保障财政事权和支出责任匹配、促进地区间财力均衡、增强基层公共服务保障能力以及使用绩效等情况"]⟩
theorem rule_3bed69c150c6_16 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_16 i e = positive check_3bed69c150c6_16.mode ↔
    e.scope check_3bed69c150c6_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_16 i e
example : tests check_3bed69c150c6_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十七条（节选）　对政府性基金预算重点审查下列内容：（一）基金项目征收、使用等情况；（二）收支政策和预算安排的合理性、可行性、可持续性情况；（三）政府性基金支出使用情况；（四）调入一般公共预算情况。
按项核对审议与决定事项
-/
def check_3bed69c150c6_17 : Rule :=
  ⟨"对政府性基金预算重点审查下列内容：", .agenda, ["基金项目征收、使用等情况", "收支政策和预算安排的合理性、可行性、可持续性情况", "政府性基金支出使用情况", "调入一般公共预算情况"]⟩
theorem rule_3bed69c150c6_17 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_17 i e = positive check_3bed69c150c6_17.mode ↔
    e.scope check_3bed69c150c6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_17 i e
example : tests check_3bed69c150c6_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十八条（节选）　对国有资本经营预算重点审查下列内容：（一）预算范围完整、制度规范情况；（二）国有资本上缴收益和产权转让等收入情况；（三）支出使用方向和项目符合法律、法规和政策情况；（四）调入一般公共预算情况；（五）与国资国企改革相衔接等情况。
按项核对审议与决定事项
-/
def check_3bed69c150c6_18 : Rule :=
  ⟨"对国有资本经营预算重点审查下列内容：", .agenda, ["预算范围完整、制度规范情况", "国有资本上缴收益和产权转让等收入情况", "支出使用方向和项目符合法律、法规和政策情况", "调入一般公共预算情况", "与国资国企改革相衔接等情况"]⟩
theorem rule_3bed69c150c6_18 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_18 i e = positive check_3bed69c150c6_18.mode ↔
    e.scope check_3bed69c150c6_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_18 i e
example : tests check_3bed69c150c6_18 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第十九条（节选）　对社会保险基金预算重点审查下列内容：（一）各项基金收支安排、财政补助和预算平衡情况；（二）预算安排贯彻落实社会保障政策情况；（三）执行基本养老保险全国统筹政策情况；（四）基金运营投资情况；（五）中长期收支预测及可持续运行等情况。
按项核对审议与决定事项
-/
def check_3bed69c150c6_19 : Rule :=
  ⟨"对社会保险基金预算重点审查下列内容：", .agenda, ["各项基金收支安排、财政补助和预算平衡情况", "预算安排贯彻落实社会保障政策情况", "执行基本养老保险全国统筹政策情况", "基金运营投资情况", "中长期收支预测及可持续运行等情况"]⟩
theorem rule_3bed69c150c6_19 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_19 i e = positive check_3bed69c150c6_19.mode ↔
    e.scope check_3bed69c150c6_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_19 i e
example : tests check_3bed69c150c6_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十七条（节选）　对预算执行情况重点监督下列内容：（一）执行预算法等有关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定的情况；（二）预算批复、调剂和公开的情况；（三）预算收入的组织和管理情况；（四）专项资金、重点支出和重大投资项目资金的拨付、使用情况；（五）地方政府债务管理情况；（六）上级转移支付资金的安排和使用情况、对下级转移支付情况；（七）部门预算执行情况；（八）其他与预算执行有关的重要事项。
按项核对审议与决定事项
-/
def check_3bed69c150c6_27 : Rule :=
  ⟨"对预算执行情况重点监督下列内容：", .agenda, ["执行预算法等有关法律、法规和本级人民代表大会及其常务委员会有关预算决议、决定的情况", "预算批复、调剂和公开的情况", "预算收入的组织和管理情况", "专项资金、重点支出和重大投资项目资金的拨付、使用情况", "地方政府债务管理情况", "上级转移支付资金的安排和使用情况、对下级转移支付情况", "部门预算执行情况", "其他与预算执行有关的重要事项"]⟩
theorem rule_3bed69c150c6_27 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_27 i e = positive check_3bed69c150c6_27.mode ↔
    e.scope check_3bed69c150c6_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_27 i e
example : tests check_3bed69c150c6_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三十一条（节选）　对预算调整方案重点审查下列内容：（一）调整的理由是否合法、充分；（二）调整的项目和数额是否科学、合理；（三）收支是否平衡。
按项核对审议与决定事项
-/
def check_3bed69c150c6_31 : Rule :=
  ⟨"对预算调整方案重点审查下列内容：", .agenda, ["调整的理由是否合法、充分", "调整的项目和数额是否科学、合理", "收支是否平衡"]⟩
theorem rule_3bed69c150c6_31 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_31 i e = positive check_3bed69c150c6_31.mode ↔
    e.scope check_3bed69c150c6_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_31 i e
example : tests check_3bed69c150c6_31 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第三十五条（节选）　对本级决算草案及报告重点审查下列内容：（一）预算执行和决算编制是否符合预算法等有关法律、法规；（二）支出政策实施是否精准、有效，重点支出预算绩效目标是否完成；（三）结转资金、超收收入和预备费的使用是否规范、合理；（四）转移支付安排执行是否规范、科学；（五）经批准举借的地方政府债务是否在限额内发行，使用、偿还是否规范、及时；（六）预算周转金、预算稳定调节基金的规模是否合理，使用是否规范；（七）本级人民代表大会批准的预算决议是否落实；（八）其他与决算有关的重要事项。
按项核对审议与决定事项
-/
def check_3bed69c150c6_35 : Rule :=
  ⟨"对本级决算草案及报告重点审查下列内容：", .agenda, ["预算执行和决算编制是否符合预算法等有关法律、法规", "支出政策实施是否精准、有效，重点支出预算绩效目标是否完成", "结转资金、超收收入和预备费的使用是否规范、合理", "转移支付安排执行是否规范、科学", "经批准举借的地方政府债务是否在限额内发行，使用、偿还是否规范、及时", "预算周转金、预算稳定调节基金的规模是否合理，使用是否规范", "本级人民代表大会批准的预算决议是否落实", "其他与决算有关的重要事项"]⟩
theorem rule_3bed69c150c6_35 (i : Nat) (e : Evidence) :
    review check_3bed69c150c6_35 i e = positive check_3bed69c150c6_35.mode ↔
    e.scope check_3bed69c150c6_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3bed69c150c6_35 i e
example : tests check_3bed69c150c6_35 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十九条（节选）　在龙虎山和龟峰风景名胜区进行下列活动，应当经龙虎山管委会或者龟峰管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）除本条例第二十四条所列行为外的其他改变水资源、水环境自然状态的活动；（四）进行影视拍摄和大型主题演艺；（五）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_f49e4e0b1b01_19 : Rule :=
  ⟨"在龙虎山和龟峰风景名胜区进行下列活动，应当经龙虎山管委会或者龟峰管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "除本条例第二十四条所列行为外的其他改变水资源、水环境自然状态的活动", "进行影视拍摄和大型主题演艺", "其他影响生态和景观的活动"]⟩
theorem rule_f49e4e0b1b01_19 (i : Nat) (e : Evidence) :
    review check_f49e4e0b1b01_19 i e = positive check_f49e4e0b1b01_19.mode ↔
    e.scope check_f49e4e0b1b01_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f49e4e0b1b01_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f49e4e0b1b01_19 i e
example : tests check_f49e4e0b1b01_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
