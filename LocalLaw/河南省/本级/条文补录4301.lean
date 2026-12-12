import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十八条（节选）　在自贸试验区内可以依法设立下列金融机构和专业机构：（一）符合条件的境内、境外资本发起和参与设立的金融机构；（二）证券经营机构的分支机构或者专业子公司；（三）货币兑换、征信等专业化机构；（四）内外资再保险、外资健康保险、国际多式联运物流专业保险等机构；（五）保险资产管理公司、相互制保险机构等新型保险组织，以及为保险业发展提供配套服务的保险经纪、保险代理等专业性保险服务机构；（六）第三方支付机构设立的分公司；（七）供应链金融、跨境电子商务金融服务等新型金融公司。
逐项权限核对
-/
def check_47349151b751_28 : Rule := ⟨.option, "在自贸试验区内可以依法设立下列金融机构和专业机构：", ["符合条件的境内、境外资本发起和参与设立的金融机构", "证券经营机构的分支机构或者专业子公司", "货币兑换、征信等专业化机构", "内外资再保险、外资健康保险、国际多式联运物流专业保险等机构", "保险资产管理公司、相互制保险机构等新型保险组织，以及为保险业发展提供配套服务的保险经纪、保险代理等专业性保险服务机构", "第三方支付机构设立的分公司", "供应链金融、跨境电子商务金融服务等新型金融公司"]⟩
theorem rule_47349151b751_28 (e : Evidence) (k : Nat) (s : String) (h : check_47349151b751_28.items[k]? = some s) :
    (review check_47349151b751_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_47349151b751_28 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_47349151b751_28 e k s h, applicable check_47349151b751_28 e k s h⟩
example : probes check_47349151b751_28 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十九条（节选）　在自贸试验区内可以实行下列跨境金融结算服务：（一）实施适应内陆加工贸易、转口贸易、国际大宗商品交易、跨境电子商务等多种贸易业态的结算便利化措施；（二）探索建立与自贸试验区发展实际相适应的本外币一体化账户管理体系，完善结售汇管理，便利市场主体大宗商品衍生品的柜台交易；（三）鼓励跨国公司设立全球或者区域资金管理中心，放宽跨国公司外汇资金集中运营管理准入条件；（四）简化经常项目外汇收支手续，自贸试验区内符合货物贸易外汇管理分类等级要求的企业，贸易收入无需通过待核查账户，可以直接进入经常项目外汇账户；（五）自贸试验区内非金融企业可以按照规定开展资本项目外汇收入支付便利化业务，企业资本项目外汇收入用于境内支付使用时，无需事前提交真实性证明材料，可以按照规定在符合条件的银行直接办理；（六）境外机构可以按照规定在自贸试验区内注册的银行开立外汇账户（外汇NRA账户），账户内资金可以结汇，结汇所得人民币资金境内使用。
逐项权限核对
-/
def check_47349151b751_29 : Rule := ⟨.option, "在自贸试验区内可以实行下列跨境金融结算服务：", ["实施适应内陆加工贸易、转口贸易、国际大宗商品交易、跨境电子商务等多种贸易业态的结算便利化措施", "探索建立与自贸试验区发展实际相适应的本外币一体化账户管理体系，完善结售汇管理，便利市场主体大宗商品衍生品的柜台交易", "鼓励跨国公司设立全球或者区域资金管理中心，放宽跨国公司外汇资金集中运营管理准入条件", "简化经常项目外汇收支手续，自贸试验区内符合货物贸易外汇管理分类等级要求的企业，贸易收入无需通过待核查账户，可以直接进入经常项目外汇账户", "自贸试验区内非金融企业可以按照规定开展资本项目外汇收入支付便利化业务，企业资本项目外汇收入用于境内支付使用时，无需事前提交真实性证明材料，可以按照规定在符合条件的银行直接办理", "境外机构可以按照规定在自贸试验区内注册的银行开立外汇账户（外汇NRA账户），账户内资金可以结汇，结汇所得人民币资金境内使用"]⟩
theorem rule_47349151b751_29 (e : Evidence) (k : Nat) (s : String) (h : check_47349151b751_29.items[k]? = some s) :
    (review check_47349151b751_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_47349151b751_29 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_47349151b751_29 e k s h, applicable check_47349151b751_29 e k s h⟩
example : probes check_47349151b751_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十一条（节选）　在自贸试验区内可以实行下列跨境人民币业务：（一）鼓励自贸试验区内跨国企业集团开展跨境双向人民币资金池业务；（二）允许自贸试验区内租赁企业按照规定在境外开立人民币账户用于跨境人民币租赁业务；（三）鼓励自贸试验区内保险机构开展跨境人民币再保险和全球保单分入业务；（四）允许外资股权投资管理机构、外资创业投资管理机构在自贸试验区发起管理境内外人民币股权投资和创业投资基金；（五）推动在自贸试验区建立新型国际贸易结算中心，推进离岸金融业务发展。
逐项权限核对
-/
def check_47349151b751_31 : Rule := ⟨.option, "在自贸试验区内可以实行下列跨境人民币业务：", ["鼓励自贸试验区内跨国企业集团开展跨境双向人民币资金池业务", "允许自贸试验区内租赁企业按照规定在境外开立人民币账户用于跨境人民币租赁业务", "鼓励自贸试验区内保险机构开展跨境人民币再保险和全球保单分入业务", "允许外资股权投资管理机构、外资创业投资管理机构在自贸试验区发起管理境内外人民币股权投资和创业投资基金", "推动在自贸试验区建立新型国际贸易结算中心，推进离岸金融业务发展"]⟩
theorem rule_47349151b751_31 (e : Evidence) (k : Nat) (s : String) (h : check_47349151b751_31.items[k]? = some s) :
    (review check_47349151b751_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_47349151b751_31 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_47349151b751_31 e k s h, applicable check_47349151b751_31 e k s h⟩
example : probes check_47349151b751_31 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第九条（节选）　供电企业不得有下列损害用电人权益的行为：（一）无正当理由拒绝向用电人供电；（二）不按照核准的电价标准和电能计量装置的记录计收电费；（三）不按照规定序位限电、停电；（四）为用电人指定电力设计、施工和设备材料供应单位；（五）不按照规定的电能质量供电；（六）其他损害用电人权益的行为。
逐项禁令核对
-/
def check_257d9f1ff3e6_9 : Rule := ⟨.prohibition, "供电企业不得有下列损害用电人权益的行为：", ["无正当理由拒绝向用电人供电", "不按照核准的电价标准和电能计量装置的记录计收电费", "不按照规定序位限电、停电", "为用电人指定电力设计、施工和设备材料供应单位", "不按照规定的电能质量供电", "其他损害用电人权益的行为"]⟩
theorem rule_257d9f1ff3e6_9 (e : Evidence) (k : Nat) (s : String) (h : check_257d9f1ff3e6_9.items[k]? = some s) :
    (review check_257d9f1ff3e6_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_257d9f1ff3e6_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_257d9f1ff3e6_9 e k s h, applicable check_257d9f1ff3e6_9 e k s h⟩
example : probes check_257d9f1ff3e6_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第十八条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让科技成果；（三）许可他人使用科技成果；（四）以科技成果作为合作条件，与他人共同实施转化；（五）以科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的方式。
逐项权限核对
-/
def check_42ea0b1b1720_18 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让科技成果", "许可他人使用科技成果", "以科技成果作为合作条件，与他人共同实施转化", "以科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_42ea0b1b1720_18 (e : Evidence) (k : Nat) (s : String) (h : check_42ea0b1b1720_18.items[k]? = some s) :
    (review check_42ea0b1b1720_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_42ea0b1b1720_18 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_42ea0b1b1720_18 e k s h, applicable check_42ea0b1b1720_18 e k s h⟩
example : probes check_42ea0b1b1720_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十三条（节选）　经营者、经营者组织或行业组织不得通过协议、约定、决议、决定、倡议等手段采取下列限制或妨碍公平竞争的联合行为：（一）联合限定价格或约定其他不合理的经营条件；（二）划定市场；（三）限定产量或销售量；（四）联合拒绝购买、销售或服务。
逐项禁令核对
-/
def check_3f887d66067d_23 : Rule := ⟨.prohibition, "经营者、经营者组织或行业组织不得通过协议、约定、决议、决定、倡议等手段采取下列限制或妨碍公平竞争的联合行为：", ["联合限定价格或约定其他不合理的经营条件", "划定市场", "限定产量或销售量", "联合拒绝购买、销售或服务"]⟩
theorem rule_3f887d66067d_23 (e : Evidence) (k : Nat) (s : String) (h : check_3f887d66067d_23.items[k]? = some s) :
    (review check_3f887d66067d_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3f887d66067d_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3f887d66067d_23 e k s h, applicable check_3f887d66067d_23 e k s h⟩
example : probes check_3f887d66067d_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第七条（节选）　民营科技企业的合法权益受法律保护，同时享有下列权利：（一）国家和省规定的税收优惠待遇；（二）承担科技计划项目；（三）申请科技成果、新产品鉴定和高新技术企业、高新技术产品认定，被认定为高新技术企业的，享受相应的优惠待遇；（四）申报科技成果奖励；（五）申请贷款；（六）申请基本建设项目；（七）选聘接纳高等院校、中等专业学校毕业生和专业技术人员；（八）合法拥有的知识产权经评估后，按国家规定作为注册资本；（九）国家和本省对科技企业规定的其他权利。
逐项权利核对
-/
def check_dbcb42a5546b_7 : Rule := ⟨.right, "民营科技企业的合法权益受法律保护，同时享有下列权利：", ["国家和省规定的税收优惠待遇", "承担科技计划项目", "申请科技成果、新产品鉴定和高新技术企业、高新技术产品认定，被认定为高新技术企业的，享受相应的优惠待遇", "申报科技成果奖励", "申请贷款", "申请基本建设项目", "选聘接纳高等院校、中等专业学校毕业生和专业技术人员", "合法拥有的知识产权经评估后，按国家规定作为注册资本", "国家和本省对科技企业规定的其他权利"]⟩
theorem rule_dbcb42a5546b_7 (e : Evidence) (k : Nat) (s : String) (h : check_dbcb42a5546b_7.items[k]? = some s) :
    (review check_dbcb42a5546b_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dbcb42a5546b_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_dbcb42a5546b_7 e k s h, applicable check_dbcb42a5546b_7 e k s h⟩
example : probes check_dbcb42a5546b_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十一条（节选）　对安全利用类农用地地块，县级以上人民政府农业农村、林业主管部门应当结合主要作物品种、气候条件和种植习惯等情况，采取下列风险管控措施：（一）制定并实施安全利用方案；（二）农艺调控、替代种植；（三）定期开展土壤和农产品协同监测与评价；（四）对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训；（五）其他风险管控措施。
逐项履行核对
-/
def check_e299141fd178_41 : Rule := ⟨.duty, "对安全利用类农用地地块，县级以上人民政府农业农村、林业主管部门应当结合主要作物品种、气候条件和种植习惯等情况，采取下列风险管控措施：", ["制定并实施安全利用方案", "农艺调控、替代种植", "定期开展土壤和农产品协同监测与评价", "对农民、农民专业合作社及其他农业生产经营主体进行技术指导和培训", "其他风险管控措施"]⟩
theorem rule_e299141fd178_41 (e : Evidence) (k : Nat) (s : String) (h : check_e299141fd178_41.items[k]? = some s) :
    (review check_e299141fd178_41 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e299141fd178_41 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e299141fd178_41 e k s h, applicable check_e299141fd178_41 e k s h⟩
example : probes check_e299141fd178_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十五条（节选）　筹备设立宗教活动场所，应当由宗教团体向拟设立宗教活动场所所在地的县级人民政府宗教事务部门提交下列材料：（一）当地信教公民的有关情况说明；（二）拟主持宗教活动的宗教教职人员的基本情况、身份证明；（三）拟成立的筹备组织成员的基本情况和身份证明；（四）必要的资金证明和资金来源合法情况说明；（五）拟设立场所选址位置符合国土空间规划的情况说明以及可行性说明；（六）不妨碍周围单位和居民正常生产、生活的有关材料；（七）建筑物的总平面布局图、立面建筑风格效果图等；（八）需要提供的其他有关材料。
逐项履行核对
-/
def check_8ac7202f8442_15 : Rule := ⟨.duty, "筹备设立宗教活动场所，应当由宗教团体向拟设立宗教活动场所所在地的县级人民政府宗教事务部门提交下列材料：", ["当地信教公民的有关情况说明", "拟主持宗教活动的宗教教职人员的基本情况、身份证明", "拟成立的筹备组织成员的基本情况和身份证明", "必要的资金证明和资金来源合法情况说明", "拟设立场所选址位置符合国土空间规划的情况说明以及可行性说明", "不妨碍周围单位和居民正常生产、生活的有关材料", "建筑物的总平面布局图、立面建筑风格效果图等", "需要提供的其他有关材料"]⟩
theorem rule_8ac7202f8442_15 (e : Evidence) (k : Nat) (s : String) (h : check_8ac7202f8442_15.items[k]? = some s) :
    (review check_8ac7202f8442_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ac7202f8442_15 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8ac7202f8442_15 e k s h, applicable check_8ac7202f8442_15 e k s h⟩
example : probes check_8ac7202f8442_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第二十六条（节选）　在宗教活动场所内改建或者新建建筑物的，应当由宗教活动场所向所在地的县级人民政府宗教事务部门提交下列材料：（一）申请书，内容包括拟改建或者新建建筑物的项目说明及理由；（二）宗教活动场所管理组织集体研究同意的意见；（三）拟改建或者新建建筑物的设计草图、位置图、效果图及可行性报告；（四）必要的资金证明和资金来源合法情况说明；（五）需要提供的其他有关材料。
逐项履行核对
-/
def check_8ac7202f8442_26 : Rule := ⟨.duty, "在宗教活动场所内改建或者新建建筑物的，应当由宗教活动场所向所在地的县级人民政府宗教事务部门提交下列材料：", ["申请书，内容包括拟改建或者新建建筑物的项目说明及理由", "宗教活动场所管理组织集体研究同意的意见", "拟改建或者新建建筑物的设计草图、位置图、效果图及可行性报告", "必要的资金证明和资金来源合法情况说明", "需要提供的其他有关材料"]⟩
theorem rule_8ac7202f8442_26 (e : Evidence) (k : Nat) (s : String) (h : check_8ac7202f8442_26.items[k]? = some s) :
    (review check_8ac7202f8442_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ac7202f8442_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8ac7202f8442_26 e k s h, applicable check_8ac7202f8442_26 e k s h⟩
example : probes check_8ac7202f8442_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十五条（节选）　县级以上人民政府农产品质量安全监督管理部门在农产品质量安全监督检查中，行使下列职权：（一）对生产、销售的农产品进行现场检查；（二）调查、了解农产品质量安全的有关情况；（三）查阅、复制与农产品质量安全有关的记录和其他资料；（四）查封、扣押经检测不符合农产品质量安全标准的农产品；（五）法律、法规规定的其他职权。
逐项职权核对
-/
def check_b94ffa642ef2_35 : Rule := ⟨.power, "县级以上人民政府农产品质量安全监督管理部门在农产品质量安全监督检查中，行使下列职权：", ["对生产、销售的农产品进行现场检查", "调查、了解农产品质量安全的有关情况", "查阅、复制与农产品质量安全有关的记录和其他资料", "查封、扣押经检测不符合农产品质量安全标准的农产品", "法律、法规规定的其他职权"]⟩
theorem rule_b94ffa642ef2_35 (e : Evidence) (k : Nat) (s : String) (h : check_b94ffa642ef2_35.items[k]? = some s) :
    (review check_b94ffa642ef2_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b94ffa642ef2_35 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_b94ffa642ef2_35 e k s h, applicable check_b94ffa642ef2_35 e k s h⟩
example : probes check_b94ffa642ef2_35 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十一条（节选）　省人民政府授权的自然资源督察机构在进行督察时，可以采取下列措施：（一）向有关单位和个人了解督察事项有关情况，有关单位和个人应当配合、协助督察机构工作；（二）就督察发现的问题向被督察的人民政府发送督察意见书，并监督其组织整改；（三）约谈被督察的人民政府有关负责人；（四）对违反土地管理法律、法规，或者落实国家有关土地管理重大决策不力的地方人民政府和有关部门，予以通报；（五）依法向纪检监察机关、任免机关等有关机关提出追究相关责任人责任的建议。
逐项权限核对
-/
def check_c587b7d92cc5_61 : Rule := ⟨.option, "省人民政府授权的自然资源督察机构在进行督察时，可以采取下列措施：", ["向有关单位和个人了解督察事项有关情况，有关单位和个人应当配合、协助督察机构工作", "就督察发现的问题向被督察的人民政府发送督察意见书，并监督其组织整改", "约谈被督察的人民政府有关负责人", "对违反土地管理法律、法规，或者落实国家有关土地管理重大决策不力的地方人民政府和有关部门，予以通报", "依法向纪检监察机关、任免机关等有关机关提出追究相关责任人责任的建议"]⟩
theorem rule_c587b7d92cc5_61 (e : Evidence) (k : Nat) (s : String) (h : check_c587b7d92cc5_61.items[k]? = some s) :
    (review check_c587b7d92cc5_61 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c587b7d92cc5_61 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_c587b7d92cc5_61 e k s h, applicable check_c587b7d92cc5_61 e k s h⟩
example : probes check_c587b7d92cc5_61 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十八条（节选）　禁止在黄河干支流河道管理范围内从事下列活动：（一）修建围堤、阻水渠道、阻水道路、阻水桥梁；（二）设置拦河渔具，采用围堰、网箱、围网等阻碍行洪的养殖方式；（三）建设妨碍行洪的建筑物、构筑物；（四）在行洪河道内种植阻碍行洪的林木和高秆作物；（五）弃置、处理垃圾、渣土、固体废物以及其他污染水体、阻碍行洪的物体；（六）建设光伏发电项目、风力发电项目、黏土墙材企业、污染工矿企业、化工厂，设置尾矿库、永久渣场；（七）擅自修建控制引导河水流向工程、护岸工程；（八）修建凸出滩岸的浮桥桥头建筑物、构筑物等；（九）以风雨廊桥等名义开发建设房屋；（十）其他影响河势稳定、干扰水文监测、危害河岸堤防安全、妨碍河道行洪的活动。
逐项禁令核对
-/
def check_4cc19201a494_38 : Rule := ⟨.prohibition, "禁止在黄河干支流河道管理范围内从事下列活动：", ["修建围堤、阻水渠道、阻水道路、阻水桥梁", "设置拦河渔具，采用围堰、网箱、围网等阻碍行洪的养殖方式", "建设妨碍行洪的建筑物、构筑物", "在行洪河道内种植阻碍行洪的林木和高秆作物", "弃置、处理垃圾、渣土、固体废物以及其他污染水体、阻碍行洪的物体", "建设光伏发电项目、风力发电项目、黏土墙材企业、污染工矿企业、化工厂，设置尾矿库、永久渣场", "擅自修建控制引导河水流向工程、护岸工程", "修建凸出滩岸的浮桥桥头建筑物、构筑物等", "以风雨廊桥等名义开发建设房屋", "其他影响河势稳定、干扰水文监测、危害河岸堤防安全、妨碍河道行洪的活动"]⟩
theorem rule_4cc19201a494_38 (e : Evidence) (k : Nat) (s : String) (h : check_4cc19201a494_38.items[k]? = some s) :
    (review check_4cc19201a494_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4cc19201a494_38 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4cc19201a494_38 e k s h, applicable check_4cc19201a494_38 e k s h⟩
example : probes check_4cc19201a494_38 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）获得志愿服务的真实、准确、完整的信息；（三）获得从事志愿服务活动必要的物质条件和安全保障；（四）接受与志愿服务有关的知识和技能培训；（五）对志愿服务组织的工作进行监督，提出意见和建议；（六）有困难时优先获得志愿服务；（七）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_e57ef731a3a7_10 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "获得志愿服务的真实、准确、完整的信息", "获得从事志愿服务活动必要的物质条件和安全保障", "接受与志愿服务有关的知识和技能培训", "对志愿服务组织的工作进行监督，提出意见和建议", "有困难时优先获得志愿服务", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_e57ef731a3a7_10 (e : Evidence) (k : Nat) (s : String) (h : check_e57ef731a3a7_10.items[k]? = some s) :
    (review check_e57ef731a3a7_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e57ef731a3a7_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e57ef731a3a7_10 e k s h, applicable check_e57ef731a3a7_10 e k s h⟩
example : probes check_e57ef731a3a7_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六十九条（节选）　旅游经营者在旅游经营活动中享有下列权利：（一）要求旅游者如实提供旅游所必需的个人信息，按时提交相关证明文件；（二）自主经营权受法律保护，拒绝法律、法规规定以外的收费、摊派；（三）商业秘密受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线和其他旅游服务产品、营销计划、销售渠道、客户信息以及其他商业秘密；（四）拒绝旅游者提出的违法或者违反公序良俗的要求；（五）法律、法规规定的其他权利。
逐项权利核对
-/
def check_3a12a0ee0679_69 : Rule := ⟨.right, "旅游经营者在旅游经营活动中享有下列权利：", ["要求旅游者如实提供旅游所必需的个人信息，按时提交相关证明文件", "自主经营权受法律保护，拒绝法律、法规规定以外的收费、摊派", "商业秘密受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线和其他旅游服务产品、营销计划、销售渠道、客户信息以及其他商业秘密", "拒绝旅游者提出的违法或者违反公序良俗的要求", "法律、法规规定的其他权利"]⟩
theorem rule_3a12a0ee0679_69 (e : Evidence) (k : Nat) (s : String) (h : check_3a12a0ee0679_69.items[k]? = some s) :
    (review check_3a12a0ee0679_69 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a12a0ee0679_69 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3a12a0ee0679_69 e k s h, applicable check_3a12a0ee0679_69 e k s h⟩
example : probes check_3a12a0ee0679_69 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十条（节选）　县级以上人民政府应当按照森林防火规划加强下列森林防灭火基础设施建设和物资装备配备：（一）设置火险预警、火情监测和瞭望设施，并利用现代通讯平台建立森林防火预警监测系统；（二）在林区及其边缘的村庄、工矿企业、仓库、学校、部队营房、重要设施、名胜古迹和革命纪念地、公墓等周围，开设防火隔离带、建设蓄水池或者营造防火林带；（三）配备森林防灭火交通运输工具、灭火器械和通信器材；（四）修筑森林防火道路、森林防火墙等工程性防火设施；（五）为森林防灭火指挥体系和信息通信系统配备必要的设施和器材；（六）建立森林防灭火物资储备仓库，按照规定储备必要的森林防灭火物资，并定期进行补充、更新；（七）修建森林航空飞机临时停机坪和加水点，完善航空护林基础设施。
逐项履行核对
-/
def check_af5eaa2da33e_30 : Rule := ⟨.duty, "县级以上人民政府应当按照森林防火规划加强下列森林防灭火基础设施建设和物资装备配备：", ["设置火险预警、火情监测和瞭望设施，并利用现代通讯平台建立森林防火预警监测系统", "在林区及其边缘的村庄、工矿企业、仓库、学校、部队营房、重要设施、名胜古迹和革命纪念地、公墓等周围，开设防火隔离带、建设蓄水池或者营造防火林带", "配备森林防灭火交通运输工具、灭火器械和通信器材", "修筑森林防火道路、森林防火墙等工程性防火设施", "为森林防灭火指挥体系和信息通信系统配备必要的设施和器材", "建立森林防灭火物资储备仓库，按照规定储备必要的森林防灭火物资，并定期进行补充、更新", "修建森林航空飞机临时停机坪和加水点，完善航空护林基础设施"]⟩
theorem rule_af5eaa2da33e_30 (e : Evidence) (k : Nat) (s : String) (h : check_af5eaa2da33e_30.items[k]? = some s) :
    (review check_af5eaa2da33e_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_af5eaa2da33e_30 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_af5eaa2da33e_30 e k s h, applicable check_af5eaa2da33e_30 e k s h⟩
example : probes check_af5eaa2da33e_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十条（节选）　机场范围内禁止下列违反绿化管理规定的行为：（一）非法侵占绿地；（二）擅自变更绿地；（三）临时使用绿地不按照规定的时间归还；（四）损坏园林绿化设施；（五）非法移植、采伐树木；（六）其他违反法律、法规和规章有关绿化管理的行为。
逐项禁令核对
-/
def check_4f52c375c26f_40 : Rule := ⟨.prohibition, "机场范围内禁止下列违反绿化管理规定的行为：", ["非法侵占绿地", "擅自变更绿地", "临时使用绿地不按照规定的时间归还", "损坏园林绿化设施", "非法移植、采伐树木", "其他违反法律、法规和规章有关绿化管理的行为"]⟩
theorem rule_4f52c375c26f_40 (e : Evidence) (k : Nat) (s : String) (h : check_4f52c375c26f_40.items[k]? = some s) :
    (review check_4f52c375c26f_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4f52c375c26f_40 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4f52c375c26f_40 e k s h, applicable check_4f52c375c26f_40 e k s h⟩
example : probes check_4f52c375c26f_40 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十一条（节选）　法律援助机构可以组织法律援助人员依法为经济困难公民和符合法定条件的其他当事人提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_72ee10df47e5_11 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法为经济困难公民和符合法定条件的其他当事人提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_72ee10df47e5_11 (e : Evidence) (k : Nat) (s : String) (h : check_72ee10df47e5_11.items[k]? = some s) :
    (review check_72ee10df47e5_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_72ee10df47e5_11 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_72ee10df47e5_11 e k s h, applicable check_72ee10df47e5_11 e k s h⟩
example : probes check_72ee10df47e5_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十条（节选）　物业服务企业享有下列权利：（一）根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理；（二）制止损害物业或者妨碍物业管理的行为；（三）依照物业服务合同约定收取物业服务费用；（四）法律、法规规定和物业服务合同约定的的其他权利。
逐项权利核对
-/
def check_f97e84ca3def_40 : Rule := ⟨.right, "物业服务企业享有下列权利：", ["根据法律、法规规定和物业服务合同约定，对物业及其环境、秩序进行管理", "制止损害物业或者妨碍物业管理的行为", "依照物业服务合同约定收取物业服务费用", "法律、法规规定和物业服务合同约定的的其他权利"]⟩
theorem rule_f97e84ca3def_40 (e : Evidence) (k : Nat) (s : String) (h : check_f97e84ca3def_40.items[k]? = some s) :
    (review check_f97e84ca3def_40 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f97e84ca3def_40 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f97e84ca3def_40 e k s h, applicable check_f97e84ca3def_40 e k s h⟩
example : probes check_f97e84ca3def_40 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十条（节选）　当事人可以依法自主选择下列化解矛盾纠纷途径：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）法律法规规定的其他途径。
逐项权限核对
-/
def check_2b4ffb3c0643_20 : Rule := ⟨.option, "当事人可以依法自主选择下列化解矛盾纠纷途径：", ["和解", "调解", "行政裁决", "行政复议", "仲裁", "诉讼", "法律法规规定的其他途径"]⟩
theorem rule_2b4ffb3c0643_20 (e : Evidence) (k : Nat) (s : String) (h : check_2b4ffb3c0643_20.items[k]? = some s) :
    (review check_2b4ffb3c0643_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b4ffb3c0643_20 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_2b4ffb3c0643_20 e k s h, applicable check_2b4ffb3c0643_20 e k s h⟩
example : probes check_2b4ffb3c0643_20 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十一条（节选）　科普工作者享有下列权利：（一）对科普工作提出意见和建议；（二）依法创办或参加科普组织；（三）从事科普研究、创作，依法出版科普书刊，参加学术交流；（四）申请科普项目和经费；（五）接受专业技术培训；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_0f80bf35f19a_21 : Rule := ⟨.right, "科普工作者享有下列权利：", ["对科普工作提出意见和建议", "依法创办或参加科普组织", "从事科普研究、创作，依法出版科普书刊，参加学术交流", "申请科普项目和经费", "接受专业技术培训", "法律、法规规定的其他权利"]⟩
theorem rule_0f80bf35f19a_21 (e : Evidence) (k : Nat) (s : String) (h : check_0f80bf35f19a_21.items[k]? = some s) :
    (review check_0f80bf35f19a_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f80bf35f19a_21 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0f80bf35f19a_21 e k s h, applicable check_0f80bf35f19a_21 e k s h⟩
example : probes check_0f80bf35f19a_21 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第四十六条（节选）　粮食供求关系和价格显著变化或者有可能显著变化时，县级以上人民政府及其有关部门可以按照权限采取下列措施调控粮食市场：（一）发布粮食市场信息；（二）实行政策性粮食收储和销售；（三）要求执行特定情况下的粮食库存量；（四）组织投放储备粮食；（五）引导粮食加工转化或者限制粮食深加工用粮数量；（六）其他必要措施。
逐项权限核对
-/
def check_0ff8642d12ef_46 : Rule := ⟨.option, "粮食供求关系和价格显著变化或者有可能显著变化时，县级以上人民政府及其有关部门可以按照权限采取下列措施调控粮食市场：", ["发布粮食市场信息", "实行政策性粮食收储和销售", "要求执行特定情况下的粮食库存量", "组织投放储备粮食", "引导粮食加工转化或者限制粮食深加工用粮数量", "其他必要措施"]⟩
theorem rule_0ff8642d12ef_46 (e : Evidence) (k : Nat) (s : String) (h : check_0ff8642d12ef_46.items[k]? = some s) :
    (review check_0ff8642d12ef_46 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0ff8642d12ef_46 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_0ff8642d12ef_46 e k s h, applicable check_0ff8642d12ef_46 e k s h⟩
example : probes check_0ff8642d12ef_46 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十八条（节选）　辅警享有下列权利：（一）获得履行职责应当具有的工作条件；（二）依法获得劳动报酬，享受福利和社会保险等待遇；（三）参加业务技能和理论知识培训；（四）对所在单位工作提出意见和建议；（五）依法提出申诉和控告；（六）依法解除劳动合同；（七）法律、法规规定和劳动合同约定的其他权利。
逐项权利核对
-/
def check_7a31d4aad759_18 : Rule := ⟨.right, "辅警享有下列权利：", ["获得履行职责应当具有的工作条件", "依法获得劳动报酬，享受福利和社会保险等待遇", "参加业务技能和理论知识培训", "对所在单位工作提出意见和建议", "依法提出申诉和控告", "依法解除劳动合同", "法律、法规规定和劳动合同约定的其他权利"]⟩
theorem rule_7a31d4aad759_18 (e : Evidence) (k : Nat) (s : String) (h : check_7a31d4aad759_18.items[k]? = some s) :
    (review check_7a31d4aad759_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7a31d4aad759_18 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7a31d4aad759_18 e k s h, applicable check_7a31d4aad759_18 e k s h⟩
example : probes check_7a31d4aad759_18 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十二条（节选）　任何单位或个人不得制造、销售下列计量器具（标准物质）：（一）国家明令淘汰或禁止使用的；（二）以旧充新、以次充好、以不合格冒充合格的；（三）无合格印、证，无《制造计量器具许可证》标志及编号，无产品标准代号，无生产厂名、地址的。
逐项禁令核对
-/
def check_12406aee531a_12 : Rule := ⟨.prohibition, "任何单位或个人不得制造、销售下列计量器具（标准物质）：", ["国家明令淘汰或禁止使用的", "以旧充新、以次充好、以不合格冒充合格的", "无合格印、证，无《制造计量器具许可证》标志及编号，无产品标准代号，无生产厂名、地址的"]⟩
theorem rule_12406aee531a_12 (e : Evidence) (k : Nat) (s : String) (h : check_12406aee531a_12.items[k]? = some s) :
    (review check_12406aee531a_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_12406aee531a_12 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_12406aee531a_12 e k s h, applicable check_12406aee531a_12 e k s h⟩
example : probes check_12406aee531a_12 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第六十条（节选）　县级以上人民政府地震和建设等有关部门进行监督检查时，有权采取下列措施：（一）对有关单位进行实地检查，了解情况，调查取证；（二）查阅或者复制建设工程抗震设防的有关资料；（三）责令有关单位和个人停止违法行为；（四）对违法行为进行查处。
逐项权利核对
-/
def check_8ce0bf711ffe_60 : Rule := ⟨.right, "县级以上人民政府地震和建设等有关部门进行监督检查时，有权采取下列措施：", ["对有关单位进行实地检查，了解情况，调查取证", "查阅或者复制建设工程抗震设防的有关资料", "责令有关单位和个人停止违法行为", "对违法行为进行查处"]⟩
theorem rule_8ce0bf711ffe_60 (e : Evidence) (k : Nat) (s : String) (h : check_8ce0bf711ffe_60.items[k]? = some s) :
    (review check_8ce0bf711ffe_60 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8ce0bf711ffe_60 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8ce0bf711ffe_60 e k s h, applicable check_8ce0bf711ffe_60 e k s h⟩
example : probes check_8ce0bf711ffe_60 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二十五条（节选）　非物质文化遗产代表性项目的保护单位享有下列权利：（一）对保护项目进行调查、研究和合理利用；（二）依法向其他组织或者个人提供产品和服务；（三）参加展示、展演活动；（四）可以获得县级以上人民政府及其文化主管部门的资助。
逐项权利核对
-/
def check_29e69fa4323d_25 : Rule := ⟨.right, "非物质文化遗产代表性项目的保护单位享有下列权利：", ["对保护项目进行调查、研究和合理利用", "依法向其他组织或者个人提供产品和服务", "参加展示、展演活动", "可以获得县级以上人民政府及其文化主管部门的资助"]⟩
theorem rule_29e69fa4323d_25 (e : Evidence) (k : Nat) (s : String) (h : check_29e69fa4323d_25.items[k]? = some s) :
    (review check_29e69fa4323d_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29e69fa4323d_25 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_29e69fa4323d_25 e k s h, applicable check_29e69fa4323d_25 e k s h⟩
example : probes check_29e69fa4323d_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三十二条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展传授、展示技艺，学术研究等活动；（二）享受人民政府规定的传承人补助费，开展传承活动有困难的，可以申请县级以上人民政府文化主管部门予以扶持；（三）提出非物质文化遗产保护工作的意见、建议；（四）按照师承形式或者其他方式选择、培养传承人。
逐项权利核对
-/
def check_29e69fa4323d_32 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人享有下列权利：", ["开展传授、展示技艺，学术研究等活动", "享受人民政府规定的传承人补助费，开展传承活动有困难的，可以申请县级以上人民政府文化主管部门予以扶持", "提出非物质文化遗产保护工作的意见、建议", "按照师承形式或者其他方式选择、培养传承人"]⟩
theorem rule_29e69fa4323d_32 (e : Evidence) (k : Nat) (s : String) (h : check_29e69fa4323d_32.items[k]? = some s) :
    (review check_29e69fa4323d_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_29e69fa4323d_32 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_29e69fa4323d_32 e k s h, applicable check_29e69fa4323d_32 e k s h⟩
example : probes check_29e69fa4323d_32 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第二十四条（节选）　不可移动革命文物保护管理责任人享有下列权利：（一）优先获取相关革命文物宣传资料，参加文物行政部门组织的相关会议、培训等活动；（二）对革命文物保护工作提出意见和建议；（三）免费参观本省行政区域内的博物馆、纪念馆和对公众开放的文物保护单位。
逐项权利核对
-/
def check_79fafb9e3bc0_24 : Rule := ⟨.right, "不可移动革命文物保护管理责任人享有下列权利：", ["优先获取相关革命文物宣传资料，参加文物行政部门组织的相关会议、培训等活动", "对革命文物保护工作提出意见和建议", "免费参观本省行政区域内的博物馆、纪念馆和对公众开放的文物保护单位"]⟩
theorem rule_79fafb9e3bc0_24 (e : Evidence) (k : Nat) (s : String) (h : check_79fafb9e3bc0_24.items[k]? = some s) :
    (review check_79fafb9e3bc0_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_79fafb9e3bc0_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_79fafb9e3bc0_24 e k s h, applicable check_79fafb9e3bc0_24 e k s h⟩
example : probes check_79fafb9e3bc0_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
