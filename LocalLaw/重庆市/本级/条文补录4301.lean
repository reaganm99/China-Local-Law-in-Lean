import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三十四条（节选）　市专利管理部门应当通过统一的信息公共服务平台提供下列信息：（一）专利信息检索；（二）相关产业专利数据库；（三）专利信息统计数据；（四）专利权有效性、权属、变更、许可等信息；（五）专利许可、转让意向信息；（六）专利侵权、假冒专利的处理信息；（七）其他专利公共信息。
逐项履行核对
-/
def check_c490ba76abd3_34 : Rule := ⟨.duty, "市专利管理部门应当通过统一的信息公共服务平台提供下列信息：", ["专利信息检索", "相关产业专利数据库", "专利信息统计数据", "专利权有效性、权属、变更、许可等信息", "专利许可、转让意向信息", "专利侵权、假冒专利的处理信息", "其他专利公共信息"]⟩
theorem rule_c490ba76abd3_34 (e : Evidence) (k : Nat) (s : String) (h : check_c490ba76abd3_34.items[k]? = some s) :
    (review check_c490ba76abd3_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c490ba76abd3_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c490ba76abd3_34 e k s h, applicable check_c490ba76abd3_34 e k s h⟩
example : probes check_c490ba76abd3_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十三条（节选）　在人民调解活动中，纠纷当事人享有下列权利：（一）自主决定接受、不接受或者终止调解；（二）要求调换有关调解人员；（三）表达真实意愿，提出调解请求；（四）委托代理人参与调解；（五）自愿达成调解协议。
逐项权利核对
-/
def check_d7c2c61d3d90_23 : Rule := ⟨.right, "在人民调解活动中，纠纷当事人享有下列权利：", ["自主决定接受、不接受或者终止调解", "要求调换有关调解人员", "表达真实意愿，提出调解请求", "委托代理人参与调解", "自愿达成调解协议"]⟩
theorem rule_d7c2c61d3d90_23 (e : Evidence) (k : Nat) (s : String) (h : check_d7c2c61d3d90_23.items[k]? = some s) :
    (review check_d7c2c61d3d90_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d7c2c61d3d90_23 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_d7c2c61d3d90_23 e k s h, applicable check_d7c2c61d3d90_23 e k s h⟩
example : probes check_d7c2c61d3d90_23 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第四十三条（节选）　供电企业不得实施下列损害用电人权益的行为：（一）无正当理由拒绝向用电人供电；（二）不执行国家规定的电价，擅自设立收费项目或变更收费标准；（三）不按照规定序位限电、停电；（四）增设供电条件或变相增加用电人负担；（五）其他损害用电人利益的行为。
逐项禁令核对
-/
def check_9b38fdc929af_43 : Rule := ⟨.prohibition, "供电企业不得实施下列损害用电人权益的行为：", ["无正当理由拒绝向用电人供电", "不执行国家规定的电价，擅自设立收费项目或变更收费标准", "不按照规定序位限电、停电", "增设供电条件或变相增加用电人负担", "其他损害用电人利益的行为"]⟩
theorem rule_9b38fdc929af_43 (e : Evidence) (k : Nat) (s : String) (h : check_9b38fdc929af_43.items[k]? = some s) :
    (review check_9b38fdc929af_43 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9b38fdc929af_43 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9b38fdc929af_43 e k s h, applicable check_9b38fdc929af_43 e k s h⟩
example : probes check_9b38fdc929af_43 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第八条（节选）　市、区县（自治县）人民政府部门履行下列开放工作职责：（一）贯彻落实有关开放的法律、法规和政策；（二）研究拟定促进开放的相关措施和办法，并向同级人民政府提出决策建议；（三）组织实施本部门职责范围内的开放工作；（四）配合其他部门开展开放工作；（五）支持和指导下级的有关开放工作；（六）为企业生产、经营和开放提供服务；（七）修改和废除妨碍开放的工作制度。
逐项分工核对
-/
def check_6021afe05ab6_8 : Rule := ⟨.responsibility, "市、区县（自治县）人民政府部门履行下列开放工作职责：", ["贯彻落实有关开放的法律、法规和政策", "研究拟定促进开放的相关措施和办法，并向同级人民政府提出决策建议", "组织实施本部门职责范围内的开放工作", "配合其他部门开展开放工作", "支持和指导下级的有关开放工作", "为企业生产、经营和开放提供服务", "修改和废除妨碍开放的工作制度"]⟩
theorem rule_6021afe05ab6_8 (e : Evidence) (k : Nat) (s : String) (h : check_6021afe05ab6_8.items[k]? = some s) :
    (review check_6021afe05ab6_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6021afe05ab6_8 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_6021afe05ab6_8 e k s h, applicable check_6021afe05ab6_8 e k s h⟩
example : probes check_6021afe05ab6_8 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第三十条（节选）　在公路、公路用地范围内，禁止任何单位和个人从事下列活动：（一）设置路障、摆摊设点、堆放物品、打场晒粮、挖沟引水、种植作物、放养牲畜、经营性修车洗车及其他影响公路畅通；（二）倾倒垃圾杂物，向公路或者利用公路排水设施排污；（三）将公路作为检验机动车辆制动性能试验场；（四）擅自设置、损毁、移动、涂改、遮挡公路标志或者擅自损毁、移动公路其他附属设施；（五）堵塞、损坏、改变公路排水系统或者利用公路桥梁、涵洞、排水沟等设施，设置闸门、筑坝蓄水、引水灌溉；（六）擅自挖掘公路、修建桥梁、渡槽或者架设、埋设管线、电缆等设施；（七）铁轮车、履带车和其他可能损害公路路面的机具在公路上行驶；（八）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_bd6e978d743a_30 : Rule := ⟨.prohibition, "在公路、公路用地范围内，禁止任何单位和个人从事下列活动：", ["设置路障、摆摊设点、堆放物品、打场晒粮、挖沟引水、种植作物、放养牲畜、经营性修车洗车及其他影响公路畅通", "倾倒垃圾杂物，向公路或者利用公路排水设施排污", "将公路作为检验机动车辆制动性能试验场", "擅自设置、损毁、移动、涂改、遮挡公路标志或者擅自损毁、移动公路其他附属设施", "堵塞、损坏、改变公路排水系统或者利用公路桥梁、涵洞、排水沟等设施，设置闸门、筑坝蓄水、引水灌溉", "擅自挖掘公路、修建桥梁、渡槽或者架设、埋设管线、电缆等设施", "铁轮车、履带车和其他可能损害公路路面的机具在公路上行驶", "法律、法规禁止的其他活动"]⟩
theorem rule_bd6e978d743a_30 (e : Evidence) (k : Nat) (s : String) (h : check_bd6e978d743a_30.items[k]? = some s) :
    (review check_bd6e978d743a_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bd6e978d743a_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bd6e978d743a_30 e k s h, applicable check_bd6e978d743a_30 e k s h⟩
example : probes check_bd6e978d743a_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第二十七条（节选）　市、区县（自治县）人民政府及其有关部门应当为持有台湾居民居住证的台湾同胞提供下列基本公共服务：（一）义务教育；（二）基本公共就业服务；（三）基本公共卫生服务；（四）公共文化体育服务；（五）法律援助等基本公共法律服务；（六）国家和本市规定的其他基本公共服务。
逐项履行核对
-/
def check_da46986c004a_27 : Rule := ⟨.duty, "市、区县（自治县）人民政府及其有关部门应当为持有台湾居民居住证的台湾同胞提供下列基本公共服务：", ["义务教育", "基本公共就业服务", "基本公共卫生服务", "公共文化体育服务", "法律援助等基本公共法律服务", "国家和本市规定的其他基本公共服务"]⟩
theorem rule_da46986c004a_27 (e : Evidence) (k : Nat) (s : String) (h : check_da46986c004a_27.items[k]? = some s) :
    (review check_da46986c004a_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_da46986c004a_27 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_da46986c004a_27 e k s h, applicable check_da46986c004a_27 e k s h⟩
example : probes check_da46986c004a_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第九条（节选）　考生享有下列权利：（一）按照国家规定报名参加考试，不受任何单位和个人的干预；（二）知悉考试科目、时间、地点、收费等信息；（三）获得考试成绩通知，申请成绩复核并知晓结果；（四）考试合格后获得相应的证书或者通知；（五）揭发、检举、控告考试中的违法、违规行为；（六）对教育考试机构作出的处理决定不服可提出申诉或者复核申请；（七）对教育考试机构及考试工作人员的过错行为造成的损失申请补偿或者依法提出经济赔偿；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_dcc49163d979_9 : Rule := ⟨.right, "考生享有下列权利：", ["按照国家规定报名参加考试，不受任何单位和个人的干预", "知悉考试科目、时间、地点、收费等信息", "获得考试成绩通知，申请成绩复核并知晓结果", "考试合格后获得相应的证书或者通知", "揭发、检举、控告考试中的违法、违规行为", "对教育考试机构作出的处理决定不服可提出申诉或者复核申请", "对教育考试机构及考试工作人员的过错行为造成的损失申请补偿或者依法提出经济赔偿", "法律、法规规定的其他权利"]⟩
theorem rule_dcc49163d979_9 (e : Evidence) (k : Nat) (s : String) (h : check_dcc49163d979_9.items[k]? = some s) :
    (review check_dcc49163d979_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dcc49163d979_9 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_dcc49163d979_9 e k s h, applicable check_dcc49163d979_9 e k s h⟩
example : probes check_dcc49163d979_9 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第二十八条（节选）　用水人享有下列权利：（一）连续稳定用水；（二）使用符合国家生活饮用水卫生标准的水；（三）查询用水业务办理、用水量、水质、水价和水费信息；（四）对供水服务有异议的，可以向城市供水企业、二次供水设施维护管理单位或者所在地区县（自治县）城市供水节水主管部门及其他有关部门投诉；（五）法律法规规定的其他权利。
逐项权利核对
-/
def check_53c41b5a7915_28 : Rule := ⟨.right, "用水人享有下列权利：", ["连续稳定用水", "使用符合国家生活饮用水卫生标准的水", "查询用水业务办理、用水量、水质、水价和水费信息", "对供水服务有异议的，可以向城市供水企业、二次供水设施维护管理单位或者所在地区县（自治县）城市供水节水主管部门及其他有关部门投诉", "法律法规规定的其他权利"]⟩
theorem rule_53c41b5a7915_28 (e : Evidence) (k : Nat) (s : String) (h : check_53c41b5a7915_28.items[k]? = some s) :
    (review check_53c41b5a7915_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_53c41b5a7915_28 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_53c41b5a7915_28 e k s h, applicable check_53c41b5a7915_28 e k s h⟩
example : probes check_53c41b5a7915_28 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第四十四条（节选）　房地产经纪机构及其分支机构应当在其经营场所醒目位置公示下列内容：（一）营业执照和备案证明；（二）服务项目、内容和标准；（三）业务流程；（四）收费项目、依据、标准；（五）交易资金监管方式；（六）信用档案查询方式、投诉电话、价格举报电话；（七）住房城乡建设主管部门或者行业组织制定的房地产经纪服务相关示范合同文本；（八）法律、法规规定的其他事项。
逐项履行核对
-/
def check_5ac1555f3637_44 : Rule := ⟨.duty, "房地产经纪机构及其分支机构应当在其经营场所醒目位置公示下列内容：", ["营业执照和备案证明", "服务项目、内容和标准", "业务流程", "收费项目、依据、标准", "交易资金监管方式", "信用档案查询方式、投诉电话、价格举报电话", "住房城乡建设主管部门或者行业组织制定的房地产经纪服务相关示范合同文本", "法律、法规规定的其他事项"]⟩
theorem rule_5ac1555f3637_44 (e : Evidence) (k : Nat) (s : String) (h : check_5ac1555f3637_44.items[k]? = some s) :
    (review check_5ac1555f3637_44 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5ac1555f3637_44 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_5ac1555f3637_44 e k s h, applicable check_5ac1555f3637_44 e k s h⟩
example : probes check_5ac1555f3637_44 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第七条（节选）　申请基层法律服务工作者执业，应当符合下列条件:（一）遵守法律，品行良好；（二）有完全民事行为能力；（三）具有法律专业大专以上学历或者其他专业本科以上学历；（四）具有一年以上法律职业经历或者在法律服务机构实习满一年以上；（五）经市基层法律服务工作者协会考试合格或者参加国家司法考试达到规定的成绩。
逐项履行核对
-/
def check_6ddbca4bca15_7 : Rule := ⟨.duty, "申请基层法律服务工作者执业，应当符合下列条件:", ["遵守法律，品行良好", "有完全民事行为能力", "具有法律专业大专以上学历或者其他专业本科以上学历", "具有一年以上法律职业经历或者在法律服务机构实习满一年以上", "经市基层法律服务工作者协会考试合格或者参加国家司法考试达到规定的成绩"]⟩
theorem rule_6ddbca4bca15_7 (e : Evidence) (k : Nat) (s : String) (h : check_6ddbca4bca15_7.items[k]? = some s) :
    (review check_6ddbca4bca15_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ddbca4bca15_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6ddbca4bca15_7 e k s h, applicable check_6ddbca4bca15_7 e k s h⟩
example : probes check_6ddbca4bca15_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十五条（节选）　基层法律服务工作者可以从事下列业务:（一）解答法律咨询，代写法律事务文书；（二）受聘担任法律顾问；（三）接受委托，代理民事、行政诉讼；（四）接受委托，代理当事人参加调解、仲裁、行政复议；（五）提供其他非诉讼法律服务。
逐项权限核对
-/
def check_6ddbca4bca15_15 : Rule := ⟨.option, "基层法律服务工作者可以从事下列业务:", ["解答法律咨询，代写法律事务文书", "受聘担任法律顾问", "接受委托，代理民事、行政诉讼", "接受委托，代理当事人参加调解、仲裁、行政复议", "提供其他非诉讼法律服务"]⟩
theorem rule_6ddbca4bca15_15 (e : Evidence) (k : Nat) (s : String) (h : check_6ddbca4bca15_15.items[k]? = some s) :
    (review check_6ddbca4bca15_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ddbca4bca15_15 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_6ddbca4bca15_15 e k s h, applicable check_6ddbca4bca15_15 e k s h⟩
example : probes check_6ddbca4bca15_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十三条（节选）　基层法律服务工作者在执业活动中不得有下列行为:（一）私自接受委托、收取费用，接受委托人的财物或者其他利益；（二）利用提供法律服务的便利非法牟取当事人争议的权益；（三）接受对方当事人的财物或者其他利益，与对方当事人或者第三人恶意串通，侵害委托人的权益；（四）违反规定会见法官、检察官、仲裁员以及其他有关工作人员；（五）向法官、检察官、仲裁员以及其他有关工作人员行贿，介绍贿赂或者指使、诱导当事人行贿，或者以其他不正当方式影响法官、检察官、仲裁员以及其他有关工作人员依法办理案件；（六）故意提供虚假证据或者威胁、利诱他人提供虚假证据，妨碍对方当事人合法取得证据；（七）煽动、教唆当事人采取扰乱公共秩序，危害公共安全等非法手段解决争议；（八）扰乱法庭、仲裁庭秩序，干扰诉讼、仲裁活动的正常进行。
逐项禁令核对
-/
def check_6ddbca4bca15_23 : Rule := ⟨.prohibition, "基层法律服务工作者在执业活动中不得有下列行为:", ["私自接受委托、收取费用，接受委托人的财物或者其他利益", "利用提供法律服务的便利非法牟取当事人争议的权益", "接受对方当事人的财物或者其他利益，与对方当事人或者第三人恶意串通，侵害委托人的权益", "违反规定会见法官、检察官、仲裁员以及其他有关工作人员", "向法官、检察官、仲裁员以及其他有关工作人员行贿，介绍贿赂或者指使、诱导当事人行贿，或者以其他不正当方式影响法官、检察官、仲裁员以及其他有关工作人员依法办理案件", "故意提供虚假证据或者威胁、利诱他人提供虚假证据，妨碍对方当事人合法取得证据", "煽动、教唆当事人采取扰乱公共秩序，危害公共安全等非法手段解决争议", "扰乱法庭、仲裁庭秩序，干扰诉讼、仲裁活动的正常进行"]⟩
theorem rule_6ddbca4bca15_23 (e : Evidence) (k : Nat) (s : String) (h : check_6ddbca4bca15_23.items[k]? = some s) :
    (review check_6ddbca4bca15_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ddbca4bca15_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_6ddbca4bca15_23 e k s h, applicable check_6ddbca4bca15_23 e k s h⟩
example : probes check_6ddbca4bca15_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十八条（节选）　设立基层法律服务所，应当向区县（自治县）司法行政部门提交下列材料:（一）申请书；（二）基层法律服务所的名称、章程；（三）合伙协议；（四）合伙人的名单、简历、身份证明、法律服务工作者执业证；（五）住所证明。
逐项履行核对
-/
def check_6ddbca4bca15_28 : Rule := ⟨.duty, "设立基层法律服务所，应当向区县（自治县）司法行政部门提交下列材料:", ["申请书", "基层法律服务所的名称、章程", "合伙协议", "合伙人的名单、简历、身份证明、法律服务工作者执业证", "住所证明"]⟩
theorem rule_6ddbca4bca15_28 (e : Evidence) (k : Nat) (s : String) (h : check_6ddbca4bca15_28.items[k]? = some s) :
    (review check_6ddbca4bca15_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ddbca4bca15_28 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6ddbca4bca15_28 e k s h, applicable check_6ddbca4bca15_28 e k s h⟩
example : probes check_6ddbca4bca15_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十条（节选）　基层法律服务工作者协会应当履行下列职责:（一）保障基层法律服务工作者依法执业，维护基层法律服务工作者的合法权益；（二）总结、交流基层法律服务工作经验；（三）制定行业规范和惩戒规则；（四）组织基层法律服务工作者业务培训和职业道德、执业纪律教育；（五）组织申请基层法律服务工作者执业人员的实习活动，对实习人员进行培训、考核；（六）对基层法律服务工作者、基层法律服务所实施奖励和惩戒；（七）受理对基层法律服务工作者的投诉或者举报，调解基层法律服务工作执业活动中发生的纠纷，受理基层法律服务工作者的申诉；（八）协助司法行政机关对基层法律服务所、基层法律服务工作者涉嫌违法的行为进行调查；（九）法律、法规、规章以及基层法律服务工作者协会章程规定的其他职责。
逐项履行核对
-/
def check_6ddbca4bca15_40 : Rule := ⟨.duty, "基层法律服务工作者协会应当履行下列职责:", ["保障基层法律服务工作者依法执业，维护基层法律服务工作者的合法权益", "总结、交流基层法律服务工作经验", "制定行业规范和惩戒规则", "组织基层法律服务工作者业务培训和职业道德、执业纪律教育", "组织申请基层法律服务工作者执业人员的实习活动，对实习人员进行培训、考核", "对基层法律服务工作者、基层法律服务所实施奖励和惩戒", "受理对基层法律服务工作者的投诉或者举报，调解基层法律服务工作执业活动中发生的纠纷，受理基层法律服务工作者的申诉", "协助司法行政机关对基层法律服务所、基层法律服务工作者涉嫌违法的行为进行调查", "法律、法规、规章以及基层法律服务工作者协会章程规定的其他职责"]⟩
theorem rule_6ddbca4bca15_40 (e : Evidence) (k : Nat) (s : String) (h : check_6ddbca4bca15_40.items[k]? = some s) :
    (review check_6ddbca4bca15_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6ddbca4bca15_40 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6ddbca4bca15_40 e k s h, applicable check_6ddbca4bca15_40 e k s h⟩
example : probes check_6ddbca4bca15_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_a75e051f3c19_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律、法规规定的其他权利"]⟩
theorem rule_a75e051f3c19_7 (e : Evidence) (k : Nat) (s : String) (h : check_a75e051f3c19_7.items[k]? = some s) :
    (review check_a75e051f3c19_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a75e051f3c19_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a75e051f3c19_7 e k s h, applicable check_a75e051f3c19_7 e k s h⟩
example : probes check_a75e051f3c19_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十一条（节选）　在城市道路设施上，未经城市管理主管部门批准不得进行下列占用、挖掘行为：（一）堆放物品、设置标牌或者广告；（二）开设车行坡道或者进出道口；（三）建设各种建（构）筑物；（四）其他占用、挖掘城市道路设施的行为。
逐项禁令核对
-/
def check_c13323a40263_21 : Rule := ⟨.prohibition, "在城市道路设施上，未经城市管理主管部门批准不得进行下列占用、挖掘行为：", ["堆放物品、设置标牌或者广告", "开设车行坡道或者进出道口", "建设各种建（构）筑物", "其他占用、挖掘城市道路设施的行为"]⟩
theorem rule_c13323a40263_21 (e : Evidence) (k : Nat) (s : String) (h : check_c13323a40263_21.items[k]? = some s) :
    (review check_c13323a40263_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c13323a40263_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c13323a40263_21 e k s h, applicable check_c13323a40263_21 e k s h⟩
example : probes check_c13323a40263_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十一条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参加志愿服务活动，有权拒绝参加与志愿服务无关的活动；（三）接受与志愿服务相关的学习、培训；（四）获得志愿服务的真实、准确、必要的信息；（五）获得参加志愿服务活动所必要的条件和保障；（六）请求所在的志愿服务组织帮助解决在参加志愿服务活动中遇到的困难；（七）对所在的志愿服务组织的工作提出意见和建议；（八）在自身有志愿服务需求时请求所在的志愿服务组织优先安排；（九）要求所在的志愿服务组织出具志愿服务证明；（十）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_b0e86174e2ee_11 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自愿参加志愿服务活动，有权拒绝参加与志愿服务无关的活动", "接受与志愿服务相关的学习、培训", "获得志愿服务的真实、准确、必要的信息", "获得参加志愿服务活动所必要的条件和保障", "请求所在的志愿服务组织帮助解决在参加志愿服务活动中遇到的困难", "对所在的志愿服务组织的工作提出意见和建议", "在自身有志愿服务需求时请求所在的志愿服务组织优先安排", "要求所在的志愿服务组织出具志愿服务证明", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_b0e86174e2ee_11 (e : Evidence) (k : Nat) (s : String) (h : check_b0e86174e2ee_11.items[k]? = some s) :
    (review check_b0e86174e2ee_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b0e86174e2ee_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b0e86174e2ee_11 e k s h, applicable check_b0e86174e2ee_11 e k s h⟩
example : probes check_b0e86174e2ee_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三十六条（节选）　评标专家享有下列权利：（一）接受招标人或者其招标代理机构邀请，担任评标委员会成员；（二）依法对投标文件进行独立评审，提出评审意见，不受任何单位或者个人的干预；（三）获取参加评标活动的劳务报酬；（四）国家和本市规定的其他权利。
逐项权利核对
-/
def check_52e643524797_36 : Rule := ⟨.right, "评标专家享有下列权利：", ["接受招标人或者其招标代理机构邀请，担任评标委员会成员", "依法对投标文件进行独立评审，提出评审意见，不受任何单位或者个人的干预", "获取参加评标活动的劳务报酬", "国家和本市规定的其他权利"]⟩
theorem rule_52e643524797_36 (e : Evidence) (k : Nat) (s : String) (h : check_52e643524797_36.items[k]? = some s) :
    (review check_52e643524797_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_52e643524797_36 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_52e643524797_36 e k s h, applicable check_52e643524797_36 e k s h⟩
example : probes check_52e643524797_36 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第二十条（节选）　市、区县（自治县）人民政府及其有关部门应当为科技创新中心建设提供下列要素保障：（一）健全多元科技创新投入体系，加大财政科技创新投入力度，引导全社会持续提高科技创新投入的总体水平；（二）统筹科技创新和产业发展的用地需求，推进土地混合开发、空间复合利用，推行长期租赁、先租后让、弹性年期出让等土地供应方式；（三）鼓励老旧商业设施、闲置楼宇、存量工业房产等升级改造为科技企业孵化器等创新创业载体，为个人和团队提供免费或者优惠的研发场地、设施；（四）推动数据基础设施建设，推进数字化应用向各领域延伸，依法有序推进数据共享开发利用；（五）培育、发展算力服务，统筹建设高能级算力集群，构建多元异构算力供给体系，完善算力普惠政策；（六）其他推动科技创新中心建设的配套要素保障。
逐项履行核对
-/
def check_502b691b0830_20 : Rule := ⟨.duty, "市、区县（自治县）人民政府及其有关部门应当为科技创新中心建设提供下列要素保障：", ["健全多元科技创新投入体系，加大财政科技创新投入力度，引导全社会持续提高科技创新投入的总体水平", "统筹科技创新和产业发展的用地需求，推进土地混合开发、空间复合利用，推行长期租赁、先租后让、弹性年期出让等土地供应方式", "鼓励老旧商业设施、闲置楼宇、存量工业房产等升级改造为科技企业孵化器等创新创业载体，为个人和团队提供免费或者优惠的研发场地、设施", "推动数据基础设施建设，推进数字化应用向各领域延伸，依法有序推进数据共享开发利用", "培育、发展算力服务，统筹建设高能级算力集群，构建多元异构算力供给体系，完善算力普惠政策", "其他推动科技创新中心建设的配套要素保障"]⟩
theorem rule_502b691b0830_20 (e : Evidence) (k : Nat) (s : String) (h : check_502b691b0830_20.items[k]? = some s) :
    (review check_502b691b0830_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_502b691b0830_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_502b691b0830_20 e k s h, applicable check_502b691b0830_20 e k s h⟩
example : probes check_502b691b0830_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十七条（节选）　教育督导机构实施教育督导，可以行使下列职权：（一）查阅、复制财务账目和与教育督导有关的人事档案、学生学籍等文件、资料；（二）要求被督导单位就督导事项有关问题作出说明；（三）就督导事项有关问题开展调查；（四）向本级人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议。
逐项职权核对
-/
def check_c2f43f6bf354_17 : Rule := ⟨.power, "教育督导机构实施教育督导，可以行使下列职权：", ["查阅、复制财务账目和与教育督导有关的人事档案、学生学籍等文件、资料", "要求被督导单位就督导事项有关问题作出说明", "就督导事项有关问题开展调查", "向本级人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议"]⟩
theorem rule_c2f43f6bf354_17 (e : Evidence) (k : Nat) (s : String) (h : check_c2f43f6bf354_17.items[k]? = some s) :
    (review check_c2f43f6bf354_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c2f43f6bf354_17 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_c2f43f6bf354_17 e k s h, applicable check_c2f43f6bf354_17 e k s h⟩
example : probes check_c2f43f6bf354_17 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第三十四条（节选）　气象灾害敏感单位应当履行气象灾害防御主体责任，落实下列气象灾害防御措施：（一）确定气象灾害防御管理人，负责本单位的气象灾害防御管理工作；（二）组织开展气象灾害风险评估，确定气象灾害防御重点部位，制定本单位气象灾害防御工作责任制度，编制气象灾害应急预案；（三）设置气象灾害预警信息接收终端和健全相应的气象灾害防御设施；（四）开展气象灾害风险隐患排查整治和应急演练，建立有关工作台账；（五）法律、法规规定的其他职责。
逐项履行核对
-/
def check_655ed2704514_34 : Rule := ⟨.duty, "气象灾害敏感单位应当履行气象灾害防御主体责任，落实下列气象灾害防御措施：", ["确定气象灾害防御管理人，负责本单位的气象灾害防御管理工作", "组织开展气象灾害风险评估，确定气象灾害防御重点部位，制定本单位气象灾害防御工作责任制度，编制气象灾害应急预案", "设置气象灾害预警信息接收终端和健全相应的气象灾害防御设施", "开展气象灾害风险隐患排查整治和应急演练，建立有关工作台账", "法律、法规规定的其他职责"]⟩
theorem rule_655ed2704514_34 (e : Evidence) (k : Nat) (s : String) (h : check_655ed2704514_34.items[k]? = some s) :
    (review check_655ed2704514_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_655ed2704514_34 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_655ed2704514_34 e k s h, applicable check_655ed2704514_34 e k s h⟩
example : probes check_655ed2704514_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十五条（节选）　乡镇（街道）级河长履行下列主要职责：（一）落实本级总河长决策事项，组织落实责任河流管理保护工作，组织落实河流突出问题清理整治；（二）巡查责任河流，巡河次数由区县（自治县）总河长确定；（三）及时协调解决巡河发现和社会公众反映的问题，劝阻涉河违法违规行为，属于上级有关部门职责范围的，按照规定及时向上一级河长、河长办公室或者有关部门报告；（四）督促指导村（社区）级河长履行职责；（五）落实上级河长、河长办公室交办事项；（六）国家和本市规定的其他职责。
逐项分工核对
-/
def check_f39c581669da_15 : Rule := ⟨.responsibility, "乡镇（街道）级河长履行下列主要职责：", ["落实本级总河长决策事项，组织落实责任河流管理保护工作，组织落实河流突出问题清理整治", "巡查责任河流，巡河次数由区县（自治县）总河长确定", "及时协调解决巡河发现和社会公众反映的问题，劝阻涉河违法违规行为，属于上级有关部门职责范围的，按照规定及时向上一级河长、河长办公室或者有关部门报告", "督促指导村（社区）级河长履行职责", "落实上级河长、河长办公室交办事项", "国家和本市规定的其他职责"]⟩
theorem rule_f39c581669da_15 (e : Evidence) (k : Nat) (s : String) (h : check_f39c581669da_15.items[k]? = some s) :
    (review check_f39c581669da_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f39c581669da_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f39c581669da_15 e k s h, applicable check_f39c581669da_15 e k s h⟩
example : probes check_f39c581669da_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十六条（节选）　村（社区）级河长履行下列主要职责：（一）开展河流管理保护宣传教育；（二）巡查责任河流，巡河次数由区县（自治县）总河长确定；（三）及时处理巡河发现的问题，劝阻涉河违法违规行为，并按规定上报；（四）协助执法部门开展执法工作；（五）落实上级河长、河长办公室交办的事项。
逐项分工核对
-/
def check_f39c581669da_16 : Rule := ⟨.responsibility, "村（社区）级河长履行下列主要职责：", ["开展河流管理保护宣传教育", "巡查责任河流，巡河次数由区县（自治县）总河长确定", "及时处理巡河发现的问题，劝阻涉河违法违规行为，并按规定上报", "协助执法部门开展执法工作", "落实上级河长、河长办公室交办的事项"]⟩
theorem rule_f39c581669da_16 (e : Evidence) (k : Nat) (s : String) (h : check_f39c581669da_16.items[k]? = some s) :
    (review check_f39c581669da_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f39c581669da_16 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f39c581669da_16 e k s h, applicable check_f39c581669da_16 e k s h⟩
example : probes check_f39c581669da_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第十二条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）推选业主代表，选举业主委员会、监事委员会，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共有部位、共有设施设备和相关场地使用情况享有知情权和监督权；（九）对物业专项维修资金、公共收益的管理和使用情况享有知情权和监督权；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_53b44a05d5c7_12 : Rule := ⟨.right, "业主在物业管理活动中，享有下列权利：", ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "推选业主代表，选举业主委员会、监事委员会，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共有部位、共有设施设备和相关场地使用情况享有知情权和监督权", "对物业专项维修资金、公共收益的管理和使用情况享有知情权和监督权", "法律、法规规定的其他权利"]⟩
theorem rule_53b44a05d5c7_12 (e : Evidence) (k : Nat) (s : String) (h : check_53b44a05d5c7_12.items[k]? = some s) :
    (review check_53b44a05d5c7_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_53b44a05d5c7_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_53b44a05d5c7_12 e k s h, applicable check_53b44a05d5c7_12 e k s h⟩
example : probes check_53b44a05d5c7_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第三十条（节选）　业主委员会应当在物业管理区域显著位置和通过业主决策信息系统，向业主公布下列情况和资料：（一）公布业主委员会成员名单、办公地点、办公电话、工作制度等信息；（二）及时公示业主大会和业主委员会作出的决定、物业服务企业选聘、物业服务合同等物业管理中的各项决定和重大事项；（三）每半年公示一次业主委员会工作经费、工作津贴以及物业共有部位的使用、物业专项维修资金和公共收益收支等情况；（四）公布其他应当向业主公开的情况和资料。
逐项履行核对
-/
def check_53b44a05d5c7_30 : Rule := ⟨.duty, "业主委员会应当在物业管理区域显著位置和通过业主决策信息系统，向业主公布下列情况和资料：", ["公布业主委员会成员名单、办公地点、办公电话、工作制度等信息", "及时公示业主大会和业主委员会作出的决定、物业服务企业选聘、物业服务合同等物业管理中的各项决定和重大事项", "每半年公示一次业主委员会工作经费、工作津贴以及物业共有部位的使用、物业专项维修资金和公共收益收支等情况", "公布其他应当向业主公开的情况和资料"]⟩
theorem rule_53b44a05d5c7_30 (e : Evidence) (k : Nat) (s : String) (h : check_53b44a05d5c7_30.items[k]? = some s) :
    (review check_53b44a05d5c7_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_53b44a05d5c7_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_53b44a05d5c7_30 e k s h, applicable check_53b44a05d5c7_30 e k s h⟩
example : probes check_53b44a05d5c7_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市电信条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7a92d91215
原文节选
第二十一条（节选）　电信业务经营者在电信服务中，不得实施下列损害用户利益的行为：（一）强制或误导用户使用高资费服务，或对用户取消电信服务的要求不予受理或受理后仍不取消；（二）未经用户同意向用户提供超出其要求范围的电信服务；（三）违背用户意愿，搭售电信产品或服务，或者附加其他不合理的条件；（四）散布虚假涨价或降价信息，误导用户；（五）利用工作便利索要财物、牟取私利或者刁难用户；（六）隐匿、毁弃电报或者窃听、窃用用户电话；（七）擅自向他人提供用户通过电信网络传输的信息内容，泄露用户的通信秘密和妨害用户的通信自由；（八）违反国家电信服务价格管理规定，致使用户多付价款。
逐项禁令核对
-/
def check_e02e0e62e5fa_21 : Rule := ⟨.prohibition, "电信业务经营者在电信服务中，不得实施下列损害用户利益的行为：", ["强制或误导用户使用高资费服务，或对用户取消电信服务的要求不予受理或受理后仍不取消", "未经用户同意向用户提供超出其要求范围的电信服务", "违背用户意愿，搭售电信产品或服务，或者附加其他不合理的条件", "散布虚假涨价或降价信息，误导用户", "利用工作便利索要财物、牟取私利或者刁难用户", "隐匿、毁弃电报或者窃听、窃用用户电话", "擅自向他人提供用户通过电信网络传输的信息内容，泄露用户的通信秘密和妨害用户的通信自由", "违反国家电信服务价格管理规定，致使用户多付价款"]⟩
theorem rule_e02e0e62e5fa_21 (e : Evidence) (k : Nat) (s : String) (h : check_e02e0e62e5fa_21.items[k]? = some s) :
    (review check_e02e0e62e5fa_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e02e0e62e5fa_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e02e0e62e5fa_21 e k s h, applicable check_e02e0e62e5fa_21 e k s h⟩
example : probes check_e02e0e62e5fa_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十九条（节选）　市、区县（自治县）人民政府统计机构在调查统计违法行为或者核查统计数据时，有权采取下列措施：（一）发出统计检查查询书，向检查对象查询有关事项，要求检查对象在规定时间内据实作出书面答复；（二）要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（三）就与检查有关的事项询问有关人员；（四）进入检查对象的业务场所和统计数据处理信息系统进行检查、核对；（五）经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料；（六）对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制。
逐项权利核对
-/
def check_842985b7e795_39 : Rule := ⟨.right, "市、区县（自治县）人民政府统计机构在调查统计违法行为或者核查统计数据时，有权采取下列措施：", ["发出统计检查查询书，向检查对象查询有关事项，要求检查对象在规定时间内据实作出书面答复", "要求检查对象提供有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "就与检查有关的事项询问有关人员", "进入检查对象的业务场所和统计数据处理信息系统进行检查、核对", "经本机构负责人批准，登记保存检查对象的有关原始记录和凭证、统计台账、统计调查表、会计资料及其他相关证明和资料", "对与检查事项有关的情况和资料进行记录、录音、录像、照相和复制"]⟩
theorem rule_842985b7e795_39 (e : Evidence) (k : Nat) (s : String) (h : check_842985b7e795_39.items[k]? = some s) :
    (review check_842985b7e795_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_842985b7e795_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_842985b7e795_39 e k s h, applicable check_842985b7e795_39 e k s h⟩
example : probes check_842985b7e795_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第三十五条（节选）　邮政企业及其工作人员不得有下列侵犯用户合法权益的行为：（一）无故拒绝、拖延、中断业务；（二）擅自降低邮政普遍服务标准或者增加收费项目，强迫、误导用户使用高资费业务；（三）冒领、扣留用户汇款或者强迫、误导用户将汇款转为储蓄；（四）强行搭售邮品及其他商品或者强迫订阅报纸杂志；（五）出售、泄露或者非法提供用户信息；（六）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_579a902cfc87_35 : Rule := ⟨.prohibition, "邮政企业及其工作人员不得有下列侵犯用户合法权益的行为：", ["无故拒绝、拖延、中断业务", "擅自降低邮政普遍服务标准或者增加收费项目，强迫、误导用户使用高资费业务", "冒领、扣留用户汇款或者强迫、误导用户将汇款转为储蓄", "强行搭售邮品及其他商品或者强迫订阅报纸杂志", "出售、泄露或者非法提供用户信息", "法律、法规禁止的其他行为"]⟩
theorem rule_579a902cfc87_35 (e : Evidence) (k : Nat) (s : String) (h : check_579a902cfc87_35.items[k]? = some s) :
    (review check_579a902cfc87_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_579a902cfc87_35 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_579a902cfc87_35 e k s h, applicable check_579a902cfc87_35 e k s h⟩
example : probes check_579a902cfc87_35 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第二十七条（节选）　非物质文化遗产代表性项目的代表性传承人和保护单位享有下列权利：（一）开展传授、展示技艺、讲学以及文艺创作、学术研究等活动；（二）依法向他人提供其掌握的知识、技艺以及有关的原始资料文献、实物、场所等，并获得相应报酬；（三）开展传承、传播活动有困难的，可以向文化主管部门申请支持；（四）提出非物质文化遗产保护工作的意见、建议;（五）获得人民政府规定的传承人补助费和保护单位项目保护经费；（六）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_004e049e1fa0_27 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人和保护单位享有下列权利：", ["开展传授、展示技艺、讲学以及文艺创作、学术研究等活动", "依法向他人提供其掌握的知识、技艺以及有关的原始资料文献、实物、场所等，并获得相应报酬", "开展传承、传播活动有困难的，可以向文化主管部门申请支持", "提出非物质文化遗产保护工作的意见、建议", "获得人民政府规定的传承人补助费和保护单位项目保护经费", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_004e049e1fa0_27 (e : Evidence) (k : Nat) (s : String) (h : check_004e049e1fa0_27.items[k]? = some s) :
    (review check_004e049e1fa0_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_004e049e1fa0_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_004e049e1fa0_27 e k s h, applicable check_004e049e1fa0_27 e k s h⟩
example : probes check_004e049e1fa0_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第十五条（节选）　市、区县（自治县）政府财政部门应当在本级人民代表大会举行会议的三十日前，将本级预算草案初步方案提交本级人大财经委进行初步审查，同时提交下列相关材料及有关说明：（一）一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表；（二）税收返还和转移支付分地区预算表、政府性基金转移支付表、国有资本经营收入转移支付表；（三）重点支出预算及绩效情况；（四）重大投资项目预算及绩效情况；（五）预算收入安排的依据、重点支出的政策依据；（六）政府债务情况，偿债资金安排使用情况；（七）部门预算编制情况；（八）初步审查所需的其他材料。
逐项履行核对
-/
def check_cba3fcc5f6a4_15 : Rule := ⟨.duty, "市、区县（自治县）政府财政部门应当在本级人民代表大会举行会议的三十日前，将本级预算草案初步方案提交本级人大财经委进行初步审查，同时提交下列相关材料及有关说明：", ["一般公共预算收支表、政府性基金预算收支表、国有资本经营预算收支表、社会保险基金预算收支表", "税收返还和转移支付分地区预算表、政府性基金转移支付表、国有资本经营收入转移支付表", "重点支出预算及绩效情况", "重大投资项目预算及绩效情况", "预算收入安排的依据、重点支出的政策依据", "政府债务情况，偿债资金安排使用情况", "部门预算编制情况", "初步审查所需的其他材料"]⟩
theorem rule_cba3fcc5f6a4_15 (e : Evidence) (k : Nat) (s : String) (h : check_cba3fcc5f6a4_15.items[k]? = some s) :
    (review check_cba3fcc5f6a4_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cba3fcc5f6a4_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cba3fcc5f6a4_15 e k s h, applicable check_cba3fcc5f6a4_15 e k s h⟩
example : probes check_cba3fcc5f6a4_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十一条（节选）　申请设立风景名胜区应当提交包含下列内容的材料：（一）风景名胜资源的分布状况、特点、价值等基本状况；（二）拟设立风景名胜区的范围以及核心景区的范围；（三）拟设立风景名胜区的性质和保护目标；（四）拟设立风景名胜区的游览条件；（五）与拟设立风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人协商的内容和结果。
逐项履行核对
-/
def check_582f013a7e63_11 : Rule := ⟨.duty, "申请设立风景名胜区应当提交包含下列内容的材料：", ["风景名胜资源的分布状况、特点、价值等基本状况", "拟设立风景名胜区的范围以及核心景区的范围", "拟设立风景名胜区的性质和保护目标", "拟设立风景名胜区的游览条件", "与拟设立风景名胜区内的土地、森林等自然资源和房屋等财产的所有权人、使用权人协商的内容和结果"]⟩
theorem rule_582f013a7e63_11 (e : Evidence) (k : Nat) (s : String) (h : check_582f013a7e63_11.items[k]? = some s) :
    (review check_582f013a7e63_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_582f013a7e63_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_582f013a7e63_11 e k s h, applicable check_582f013a7e63_11 e k s h⟩
example : probes check_582f013a7e63_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
