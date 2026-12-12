import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十二条（节选）　专利权人可以依法采用下列方式转化专利：（一）自行实施；（二）合作实施；（三）许可他人实施；（四）开放许可；（五）转让；（六）作价投资，折算股份或者出资比例；（七）其他方式。
逐项权限核对
-/
def check_d0d27f7af7c3_12 : Rule := ⟨.option, "专利权人可以依法采用下列方式转化专利：", ["自行实施", "合作实施", "许可他人实施", "开放许可", "转让", "作价投资，折算股份或者出资比例", "其他方式"]⟩
theorem rule_d0d27f7af7c3_12 (e : Evidence) (k : Nat) (s : String) (h : check_d0d27f7af7c3_12.items[k]? = some s) :
    (review check_d0d27f7af7c3_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d0d27f7af7c3_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_d0d27f7af7c3_12 e k s h, applicable check_d0d27f7af7c3_12 e k s h⟩
example : probes check_d0d27f7af7c3_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十四条（节选）　堆放工业物料、建筑物料等易产生扬尘污染物料的场所应当符合下列扬尘污染防治要求：（一）划分物料堆放区域和道路的界线，及时清除散落的物料，保持物料堆放区域和道路整洁；（二）场地进行硬化处理，并及时清扫、清洗；（三）采用围挡、防风网或者其他封闭仓储措施，配备喷淋等防尘设施；（四）砂石、粉煤灰等物料按平面布置图分类、分规格存放，易产生扬尘的石膏粉、石灰粉、腻子粉等物料（包括粒料）采用密闭容器存放，或者袋装入库集中管理；（五）装卸、搅拌、筛分、传送物料应当采取密闭、吸尘等防尘措施；（六）在出口设置运输车辆清洗保洁设施，车辆清洗干净后方可驶出；（七）其他扬尘污染防治措施。
逐项履行核对
-/
def check_0f9c5f9df0f8_14 : Rule := ⟨.duty, "堆放工业物料、建筑物料等易产生扬尘污染物料的场所应当符合下列扬尘污染防治要求：", ["划分物料堆放区域和道路的界线，及时清除散落的物料，保持物料堆放区域和道路整洁", "场地进行硬化处理，并及时清扫、清洗", "采用围挡、防风网或者其他封闭仓储措施，配备喷淋等防尘设施", "砂石、粉煤灰等物料按平面布置图分类、分规格存放，易产生扬尘的石膏粉、石灰粉、腻子粉等物料（包括粒料）采用密闭容器存放，或者袋装入库集中管理", "装卸、搅拌、筛分、传送物料应当采取密闭、吸尘等防尘措施", "在出口设置运输车辆清洗保洁设施，车辆清洗干净后方可驶出", "其他扬尘污染防治措施"]⟩
theorem rule_0f9c5f9df0f8_14 (e : Evidence) (k : Nat) (s : String) (h : check_0f9c5f9df0f8_14.items[k]? = some s) :
    (review check_0f9c5f9df0f8_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f9c5f9df0f8_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f9c5f9df0f8_14 e k s h, applicable check_0f9c5f9df0f8_14 e k s h⟩
example : probes check_0f9c5f9df0f8_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十九条（节选）　在码头堆放、装卸和运输易产生扬尘污染物料的，应当符合下列扬尘污染防治要求：（一）科学划分物料堆放场地和道路，进行硬化处理，及时清除散落物料，保持场地、道路整洁，并采取洒水等防尘措施；（二）物料堆场应当采用围挡、防风网或者其他封闭仓储措施，配备喷淋等防尘设施；（三）堆料、取料作业，卸船（车）、装船（车）作业，应当降低落料高度，并采取吸尘、喷淋等防尘措施，物料传送皮带应当采取密闭、吸尘等防尘措施；（四）在出口设置运输车辆清洗保洁设施，车辆清洗干净后方可驶出；（五）其他扬尘污染防治措施。
逐项履行核对
-/
def check_0f9c5f9df0f8_19 : Rule := ⟨.duty, "在码头堆放、装卸和运输易产生扬尘污染物料的，应当符合下列扬尘污染防治要求：", ["科学划分物料堆放场地和道路，进行硬化处理，及时清除散落物料，保持场地、道路整洁，并采取洒水等防尘措施", "物料堆场应当采用围挡、防风网或者其他封闭仓储措施，配备喷淋等防尘设施", "堆料、取料作业，卸船（车）、装船（车）作业，应当降低落料高度，并采取吸尘、喷淋等防尘措施，物料传送皮带应当采取密闭、吸尘等防尘措施", "在出口设置运输车辆清洗保洁设施，车辆清洗干净后方可驶出", "其他扬尘污染防治措施"]⟩
theorem rule_0f9c5f9df0f8_19 (e : Evidence) (k : Nat) (s : String) (h : check_0f9c5f9df0f8_19.items[k]? = some s) :
    (review check_0f9c5f9df0f8_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0f9c5f9df0f8_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0f9c5f9df0f8_19 e k s h, applicable check_0f9c5f9df0f8_19 e k s h⟩
example : probes check_0f9c5f9df0f8_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第九条（节选）　经营者不得利用在交易中的优势地位从事下列价格行为：（一）强制或变相强制对方接受交易价格；（二）只收费不服务或者所收取费用与销售的商品或者提供的服务质价不符；（三）交易时在价格之外附加不合理的费用；（四）法律、法规禁止的其他不公平价格行为。
逐项禁令核对
-/
def check_5c978e7381f0_9 : Rule := ⟨.prohibition, "经营者不得利用在交易中的优势地位从事下列价格行为：", ["强制或变相强制对方接受交易价格", "只收费不服务或者所收取费用与销售的商品或者提供的服务质价不符", "交易时在价格之外附加不合理的费用", "法律、法规禁止的其他不公平价格行为"]⟩
theorem rule_5c978e7381f0_9 (e : Evidence) (k : Nat) (s : String) (h : check_5c978e7381f0_9.items[k]? = some s) :
    (review check_5c978e7381f0_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5c978e7381f0_9 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_5c978e7381f0_9 e k s h, applicable check_5c978e7381f0_9 e k s h⟩
example : probes check_5c978e7381f0_9 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第十八条（节选）　县级以上人民政府价格主管部门进行价格监督检查时，可以行使下列职权：（一）询问当事人或者有关人员，并要求其提供与价格违法行为有关的证明材料和其他资料；（二）查询、复制与价格检查有关的账簿、单据、凭证、计算机存储数据及其他相关文件和资料，查询核对与价格违法行为有关的银行资料；（三）检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业；（四）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁。
逐项职权核对
-/
def check_5c978e7381f0_18 : Rule := ⟨.power, "县级以上人民政府价格主管部门进行价格监督检查时，可以行使下列职权：", ["询问当事人或者有关人员，并要求其提供与价格违法行为有关的证明材料和其他资料", "查询、复制与价格检查有关的账簿、单据、凭证、计算机存储数据及其他相关文件和资料，查询核对与价格违法行为有关的银行资料", "检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁"]⟩
theorem rule_5c978e7381f0_18 (e : Evidence) (k : Nat) (s : String) (h : check_5c978e7381f0_18.items[k]? = some s) :
    (review check_5c978e7381f0_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_5c978e7381f0_18 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_5c978e7381f0_18 e k s h, applicable check_5c978e7381f0_18 e k s h⟩
example : probes check_5c978e7381f0_18 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第二十三条（节选）　县级以上人民政府负责农民合作社工作的部门应当对本行政区域内的农民合作社登记造册，为农民合作社的建设与发展提供下列指导、服务：（一）开展农民合作社相关法律、法规的宣传教育，指导农民合作社依法经营；（二）指导拟定农民合作社章程及相关的管理制度，引导农民合作社完善运行机制；（三）引导农民合作社开展标准化生产和规模化经营；（四）鼓励和支持农民合作社创建专业网站，为成员提供信息服务，运用电子商务等现代营销方式，宣传、推介农产品；（五）组织农民合作社通过农产品展销会等形式营销农产品；（六）组织农民合作社带头人、经营管理人员和辅导员进行专业知识和技术培训；（七）配合财政、农村经营管理等有关部门，加强对农民合作社会计工作的管理、指导和监督；（八）协调有关部门帮助农民合作社解决生产经营过程中的困难和问题。
逐项履行核对
-/
def check_93c79d4d222c_23 : Rule := ⟨.duty, "县级以上人民政府负责农民合作社工作的部门应当对本行政区域内的农民合作社登记造册，为农民合作社的建设与发展提供下列指导、服务：", ["开展农民合作社相关法律、法规的宣传教育，指导农民合作社依法经营", "指导拟定农民合作社章程及相关的管理制度，引导农民合作社完善运行机制", "引导农民合作社开展标准化生产和规模化经营", "鼓励和支持农民合作社创建专业网站，为成员提供信息服务，运用电子商务等现代营销方式，宣传、推介农产品", "组织农民合作社通过农产品展销会等形式营销农产品", "组织农民合作社带头人、经营管理人员和辅导员进行专业知识和技术培训", "配合财政、农村经营管理等有关部门，加强对农民合作社会计工作的管理、指导和监督", "协调有关部门帮助农民合作社解决生产经营过程中的困难和问题"]⟩
theorem rule_93c79d4d222c_23 (e : Evidence) (k : Nat) (s : String) (h : check_93c79d4d222c_23.items[k]? = some s) :
    (review check_93c79d4d222c_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_93c79d4d222c_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_93c79d4d222c_23 e k s h, applicable check_93c79d4d222c_23 e k s h⟩
example : probes check_93c79d4d222c_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第十一条（节选）　劳动和社会保障监察人员在执行公务时享有下列权力：（一）进入用人单位和就业服务机构进行监督检查；（二）查阅、复制或者录制有关资料，检查劳动场所或者询问有关人员；（三）制止、纠正违反劳动和社会保障法律、法规的行为。
逐项职权核对
-/
def check_d625ad9909b8_11 : Rule := ⟨.power, "劳动和社会保障监察人员在执行公务时享有下列权力：", ["进入用人单位和就业服务机构进行监督检查", "查阅、复制或者录制有关资料，检查劳动场所或者询问有关人员", "制止、纠正违反劳动和社会保障法律、法规的行为"]⟩
theorem rule_d625ad9909b8_11 (e : Evidence) (k : Nat) (s : String) (h : check_d625ad9909b8_11.items[k]? = some s) :
    (review check_d625ad9909b8_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d625ad9909b8_11 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_d625ad9909b8_11 e k s h, applicable check_d625ad9909b8_11 e k s h⟩
example : probes check_d625ad9909b8_11 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十四条（节选）　县级以上人民政府技术监督部门应当增强社会服务意识，提高服务质量，在推广商品条码和进行日常管理工作中提供下列服务：（一）向社会宣传商品条码知识和商品条码应用技术；（二）向系统成员传播国内外商品条码技术的发展动态；（三）组织开展系统成员、印刷企业的技术培训和技术交流并提供技术咨询和信息服务；（四）推广商业销售自动化技术，提供商业自动化建设中的标准化技术咨询；（五）其他必要的服务。
逐项履行核对
-/
def check_a64179e8574b_24 : Rule := ⟨.duty, "县级以上人民政府技术监督部门应当增强社会服务意识，提高服务质量，在推广商品条码和进行日常管理工作中提供下列服务：", ["向社会宣传商品条码知识和商品条码应用技术", "向系统成员传播国内外商品条码技术的发展动态", "组织开展系统成员、印刷企业的技术培训和技术交流并提供技术咨询和信息服务", "推广商业销售自动化技术，提供商业自动化建设中的标准化技术咨询", "其他必要的服务"]⟩
theorem rule_a64179e8574b_24 (e : Evidence) (k : Nat) (s : String) (h : check_a64179e8574b_24.items[k]? = some s) :
    (review check_a64179e8574b_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a64179e8574b_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a64179e8574b_24 e k s h, applicable check_a64179e8574b_24 e k s h⟩
example : probes check_a64179e8574b_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十四条（节选）　县级以上人民政府自然资源、农业农村主管部门进行监督检查时，可以采取下列措施：（一）要求被检查的单位或者个人提供有关土地权利的文件和资料，并进行查阅或者予以复制；（二）询问违法案件涉及的单位或者个人；（三）进入被检查单位或者个人涉嫌土地违法的现场进行勘测、拍照、摄像等；（四）责令非法占用土地的单位或者个人停止违反土地管理法律、法规的行为；（五）对涉嫌土地违法的单位或者个人，在调查期间暂停办理与该违法案件相关的土地审批、登记等手续；（六）对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存，责令涉嫌土地违法的单位或者个人在调查期间不得变卖、转移与案件有关的财物；（七）法律、法规规定的其他监督检查措施。
逐项权限核对
-/
def check_ee9f3207d4c1_64 : Rule := ⟨.option, "县级以上人民政府自然资源、农业农村主管部门进行监督检查时，可以采取下列措施：", ["要求被检查的单位或者个人提供有关土地权利的文件和资料，并进行查阅或者予以复制", "询问违法案件涉及的单位或者个人", "进入被检查单位或者个人涉嫌土地违法的现场进行勘测、拍照、摄像等", "责令非法占用土地的单位或者个人停止违反土地管理法律、法规的行为", "对涉嫌土地违法的单位或者个人，在调查期间暂停办理与该违法案件相关的土地审批、登记等手续", "对可能被转移、销毁、隐匿或者篡改的文件、资料予以封存，责令涉嫌土地违法的单位或者个人在调查期间不得变卖、转移与案件有关的财物", "法律、法规规定的其他监督检查措施"]⟩
theorem rule_ee9f3207d4c1_64 (e : Evidence) (k : Nat) (s : String) (h : check_ee9f3207d4c1_64.items[k]? = some s) :
    (review check_ee9f3207d4c1_64 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ee9f3207d4c1_64 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_ee9f3207d4c1_64 e k s h, applicable check_ee9f3207d4c1_64 e k s h⟩
example : probes check_ee9f3207d4c1_64 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十八条（节选）　对安全利用类农用地地块，农业农村、林业草原主管部门应当结合主要作物品种、水资源条件和种植习惯等情况，制定并实施安全利用方案，采取下列风险管控措施：（一）农艺调控、替代种植；（二）定期开展土壤和农产品协同监测与评价；（三）对农民、农民专业合作社以及其他农业生产经营主体进行技术指导和培训；（四）其他风险管控措施。
逐项履行核对
-/
def check_81c1a6dd6b79_48 : Rule := ⟨.duty, "对安全利用类农用地地块，农业农村、林业草原主管部门应当结合主要作物品种、水资源条件和种植习惯等情况，制定并实施安全利用方案，采取下列风险管控措施：", ["农艺调控、替代种植", "定期开展土壤和农产品协同监测与评价", "对农民、农民专业合作社以及其他农业生产经营主体进行技术指导和培训", "其他风险管控措施"]⟩
theorem rule_81c1a6dd6b79_48 (e : Evidence) (k : Nat) (s : String) (h : check_81c1a6dd6b79_48.items[k]? = some s) :
    (review check_81c1a6dd6b79_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_81c1a6dd6b79_48 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_81c1a6dd6b79_48 e k s h, applicable check_81c1a6dd6b79_48 e k s h⟩
example : probes check_81c1a6dd6b79_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十八条（节选）　生态环境主管部门根据实际情况，可以对建设用地土壤污染风险管控和修复名录中的地块采取下列风险管控措施：（一）提出划定隔离区域的建议，报本级人民政府批准后实施；（二）进行土壤以及地下水污染状况监测；（三）其他风险管控措施。
逐项权限核对
-/
def check_81c1a6dd6b79_58 : Rule := ⟨.option, "生态环境主管部门根据实际情况，可以对建设用地土壤污染风险管控和修复名录中的地块采取下列风险管控措施：", ["提出划定隔离区域的建议，报本级人民政府批准后实施", "进行土壤以及地下水污染状况监测", "其他风险管控措施"]⟩
theorem rule_81c1a6dd6b79_58 (e : Evidence) (k : Nat) (s : String) (h : check_81c1a6dd6b79_58.items[k]? = some s) :
    (review check_81c1a6dd6b79_58 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_81c1a6dd6b79_58 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_81c1a6dd6b79_58 e k s h, applicable check_81c1a6dd6b79_58 e k s h⟩
example : probes check_81c1a6dd6b79_58 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十九条（节选）　当事人可以依法自主选择下列途径化解纠纷：（一）和解；（二）调解；（三）仲裁；（四）行政裁决；（五）行政复议；（六）诉讼；（七）法律、法规规定的其他途径。
逐项权限核对
-/
def check_e8c1c5396bf2_29 : Rule := ⟨.option, "当事人可以依法自主选择下列途径化解纠纷：", ["和解", "调解", "仲裁", "行政裁决", "行政复议", "诉讼", "法律、法规规定的其他途径"]⟩
theorem rule_e8c1c5396bf2_29 (e : Evidence) (k : Nat) (s : String) (h : check_e8c1c5396bf2_29.items[k]? = some s) :
    (review check_e8c1c5396bf2_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e8c1c5396bf2_29 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_e8c1c5396bf2_29 e k s h, applicable check_e8c1c5396bf2_29 e k s h⟩
example : probes check_e8c1c5396bf2_29 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第二十八条（节选）　禁止任何单位或者个人实施下列危害大运河物质文化遗产的行为：（一）损毁、破坏大运河水工设施；（二）擅自填堵、占用、拆毁、覆盖大运河河道；（三）擅自在大运河河道内采砂、取土、开垦；（四）向大运河水体、河道倾倒或者堆放生活垃圾、建筑垃圾、工业废渣等固体废弃物；（五）向大运河水体、河道超标排放水污染物；（六）其他危害大运河物质文化遗产的行为。
逐项禁令核对
-/
def check_c9a2d7f9d701_28 : Rule := ⟨.prohibition, "禁止任何单位或者个人实施下列危害大运河物质文化遗产的行为：", ["损毁、破坏大运河水工设施", "擅自填堵、占用、拆毁、覆盖大运河河道", "擅自在大运河河道内采砂、取土、开垦", "向大运河水体、河道倾倒或者堆放生活垃圾、建筑垃圾、工业废渣等固体废弃物", "向大运河水体、河道超标排放水污染物", "其他危害大运河物质文化遗产的行为"]⟩
theorem rule_c9a2d7f9d701_28 (e : Evidence) (k : Nat) (s : String) (h : check_c9a2d7f9d701_28.items[k]? = some s) :
    (review check_c9a2d7f9d701_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c9a2d7f9d701_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c9a2d7f9d701_28 e k s h, applicable check_c9a2d7f9d701_28 e k s h⟩
example : probes check_c9a2d7f9d701_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第三十六条（节选）　大运河沿线各级人民政府及其文化和旅游等有关部门应当采取措施组织开展下列大运河非物质文化遗产保护传承活动：（一）组织开展实践体验活动，促进沧州武术、吴桥杂技、馆陶黑陶制作技艺等非物质文化遗产走入社会生活；（二）依托重要传统节日，开展非物质文化遗产主题展示和传播活动，定期组织展演活动；（三）推动传统戏曲、音乐、舞蹈等大运河非物质文化遗产进农村、进社区、进校园、进企业。
逐项履行核对
-/
def check_c9a2d7f9d701_36 : Rule := ⟨.duty, "大运河沿线各级人民政府及其文化和旅游等有关部门应当采取措施组织开展下列大运河非物质文化遗产保护传承活动：", ["组织开展实践体验活动，促进沧州武术、吴桥杂技、馆陶黑陶制作技艺等非物质文化遗产走入社会生活", "依托重要传统节日，开展非物质文化遗产主题展示和传播活动，定期组织展演活动", "推动传统戏曲、音乐、舞蹈等大运河非物质文化遗产进农村、进社区、进校园、进企业"]⟩
theorem rule_c9a2d7f9d701_36 (e : Evidence) (k : Nat) (s : String) (h : check_c9a2d7f9d701_36.items[k]? = some s) :
    (review check_c9a2d7f9d701_36 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c9a2d7f9d701_36 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c9a2d7f9d701_36 e k s h, applicable check_c9a2d7f9d701_36 e k s h⟩
example : probes check_c9a2d7f9d701_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第七条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律规定的其他权利。
逐项权利核对
-/
def check_ba99343dfed8_7 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律规定的其他权利"]⟩
theorem rule_ba99343dfed8_7 (e : Evidence) (k : Nat) (s : String) (h : check_ba99343dfed8_7.items[k]? = some s) :
    (review check_ba99343dfed8_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ba99343dfed8_7 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ba99343dfed8_7 e k s h, applicable check_ba99343dfed8_7 e k s h⟩
example : probes check_ba99343dfed8_7 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第十八条（节选）　实行全封的林地，在封育期间，禁止从事下列活动：（一）放牧或者散放牲畜；（二）森林防火期未经批准野外用火；（三）砍柴、割草、采挖树木和其他植物；（四）毁林开垦、采石、采砂、取土；（五）未取得狩猎证或者未按狩猎证规定猎捕野生动物；（六）擅自移动或者毁坏封山育林标牌、界桩及其他封山育林设施；（七）其他破坏封山育林的人为活动。
逐项禁令核对
-/
def check_d9a14071480b_18 : Rule := ⟨.prohibition, "实行全封的林地，在封育期间，禁止从事下列活动：", ["放牧或者散放牲畜", "森林防火期未经批准野外用火", "砍柴、割草、采挖树木和其他植物", "毁林开垦、采石、采砂、取土", "未取得狩猎证或者未按狩猎证规定猎捕野生动物", "擅自移动或者毁坏封山育林标牌、界桩及其他封山育林设施", "其他破坏封山育林的人为活动"]⟩
theorem rule_d9a14071480b_18 (e : Evidence) (k : Nat) (s : String) (h : check_d9a14071480b_18.items[k]? = some s) :
    (review check_d9a14071480b_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d9a14071480b_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_d9a14071480b_18 e k s h, applicable check_d9a14071480b_18 e k s h⟩
example : probes check_d9a14071480b_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十八条（节选）　公民应当弘扬家庭美德，孝老爱亲，争创文明家庭，自觉遵守下列文明行为规范：（一）尊敬长辈，履行赡养义务，关心照料和看望问候老年人；（二）夫妻和睦，勤俭持家，培育和传承良好家风；（三）兄弟姐妹友善关爱，相互扶助；（四）关心爱护未成年人，教育其养成文明行为习惯；（五）法律、法规的其他规定。
逐项履行核对
-/
def check_011995cd4a72_18 : Rule := ⟨.duty, "公民应当弘扬家庭美德，孝老爱亲，争创文明家庭，自觉遵守下列文明行为规范：", ["尊敬长辈，履行赡养义务，关心照料和看望问候老年人", "夫妻和睦，勤俭持家，培育和传承良好家风", "兄弟姐妹友善关爱，相互扶助", "关心爱护未成年人，教育其养成文明行为习惯", "法律、法规的其他规定"]⟩
theorem rule_011995cd4a72_18 (e : Evidence) (k : Nat) (s : String) (h : check_011995cd4a72_18.items[k]? = some s) :
    (review check_011995cd4a72_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_011995cd4a72_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_011995cd4a72_18 e k s h, applicable check_011995cd4a72_18 e k s h⟩
example : probes check_011995cd4a72_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十四条（节选）　旅游者在旅游活动中享有下列权利：（一）知悉旅游经营者的资质、相关旅游产品、服务及价格的真实情况；（二）自主选择旅游产品、旅游经营者、旅游服务方式和服务项目，有权拒绝强制或者变相强制销售和服务；（三）按照约定获得质价相符的旅游服务；（四）旅游活动中人身、财产受到侵害时，依法获得赔偿；（五）人格尊严、民族风俗习惯和宗教信仰受到尊重；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_a2d6edecef1c_24 : Rule := ⟨.right, "旅游者在旅游活动中享有下列权利：", ["知悉旅游经营者的资质、相关旅游产品、服务及价格的真实情况", "自主选择旅游产品、旅游经营者、旅游服务方式和服务项目，有权拒绝强制或者变相强制销售和服务", "按照约定获得质价相符的旅游服务", "旅游活动中人身、财产受到侵害时，依法获得赔偿", "人格尊严、民族风俗习惯和宗教信仰受到尊重", "法律、法规规定的其他权利"]⟩
theorem rule_a2d6edecef1c_24 (e : Evidence) (k : Nat) (s : String) (h : check_a2d6edecef1c_24.items[k]? = some s) :
    (review check_a2d6edecef1c_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a2d6edecef1c_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a2d6edecef1c_24 e k s h, applicable check_a2d6edecef1c_24 e k s h⟩
example : probes check_a2d6edecef1c_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第四十四条（节选）　供电企业不得实施下列损害电力用户合法权益的行为：（一）非因法定事由，拒绝或者中断向电力用户供电；（二）非法增设供电条件或者变相增加电力用户负担；（三）未按照国家规定的电能质量标准和约定安全供电；（四）未按照国家和本省核定的电价、用电计量装置的记录计收电费；（五）为电力用户安装未经检定合格或者不能满足电力交易技术要求的用电计量装置；（六）为电力用户指定或者变相指定电力设计单位、施工单位和设备材料供应单位；（七）其他损害电力用户合法权益的行为。
逐项禁令核对
-/
def check_7cba8fe9d43a_44 : Rule := ⟨.prohibition, "供电企业不得实施下列损害电力用户合法权益的行为：", ["非因法定事由，拒绝或者中断向电力用户供电", "非法增设供电条件或者变相增加电力用户负担", "未按照国家规定的电能质量标准和约定安全供电", "未按照国家和本省核定的电价、用电计量装置的记录计收电费", "为电力用户安装未经检定合格或者不能满足电力交易技术要求的用电计量装置", "为电力用户指定或者变相指定电力设计单位、施工单位和设备材料供应单位", "其他损害电力用户合法权益的行为"]⟩
theorem rule_7cba8fe9d43a_44 (e : Evidence) (k : Nat) (s : String) (h : check_7cba8fe9d43a_44.items[k]? = some s) :
    (review check_7cba8fe9d43a_44 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7cba8fe9d43a_44 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7cba8fe9d43a_44 e k s h, applicable check_7cba8fe9d43a_44 e k s h⟩
example : probes check_7cba8fe9d43a_44 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十二条（节选）　对失信主体应当加强监督管理，采取下列约束、惩戒措施：（一）在日常监管中列为重点监管对象，增加检查频次，加强现场核查；（二）限制享受政府性资金安排等政策扶持；（三）在行政管理中取消已享受的便利化措施；（四）在公共资源交易中，采取信用减分等措施；（五）限制参加政府组织的表彰奖励活动；（六）法律、行政法规规定可以采取的其他措施。
逐项履行核对
-/
def check_c80fa973b298_32 : Rule := ⟨.duty, "对失信主体应当加强监督管理，采取下列约束、惩戒措施：", ["在日常监管中列为重点监管对象，增加检查频次，加强现场核查", "限制享受政府性资金安排等政策扶持", "在行政管理中取消已享受的便利化措施", "在公共资源交易中，采取信用减分等措施", "限制参加政府组织的表彰奖励活动", "法律、行政法规规定可以采取的其他措施"]⟩
theorem rule_c80fa973b298_32 (e : Evidence) (k : Nat) (s : String) (h : check_c80fa973b298_32.items[k]? = some s) :
    (review check_c80fa973b298_32 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c80fa973b298_32 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c80fa973b298_32 e k s h, applicable check_c80fa973b298_32 e k s h⟩
example : probes check_c80fa973b298_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十四条（节选）　担负科普工作的单位、团体和人员享有下列权利：（一）依法创办或者参加科普组织，自主地开展活动；（二）组织或者参与科普理论研究、科普创作，编辑、出版科普读物及音像制品；（三）接受国内外组织和个人为发展科普事业而提供的资助、捐赠；（四）获得名誉、荣誉、奖励和有关知识产权；（五）为加强和改进科普工作提出批评或者建议；（六）国家法律、法规规定的其他权利。
逐项权利核对
-/
def check_a84fe293e96d_24 : Rule := ⟨.right, "担负科普工作的单位、团体和人员享有下列权利：", ["依法创办或者参加科普组织，自主地开展活动", "组织或者参与科普理论研究、科普创作，编辑、出版科普读物及音像制品", "接受国内外组织和个人为发展科普事业而提供的资助、捐赠", "获得名誉、荣誉、奖励和有关知识产权", "为加强和改进科普工作提出批评或者建议", "国家法律、法规规定的其他权利"]⟩
theorem rule_a84fe293e96d_24 (e : Evidence) (k : Nat) (s : String) (h : check_a84fe293e96d_24.items[k]? = some s) :
    (review check_a84fe293e96d_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a84fe293e96d_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_a84fe293e96d_24 e k s h, applicable check_a84fe293e96d_24 e k s h⟩
example : probes check_a84fe293e96d_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第二十八条（节选）　禁止在长城上从事下列活动：（一）取土、取砖（石）、挖掘；（二）种植、养殖、放牧；（三）刻划、涂污；（四）架设、安装与长城保护无关的设施、设备；（五）驾驶交通工具或者利用交通工具等跨越长城；（六）展示可能损坏长城的器具；（七）有组织地在未辟为参观游览区的长城举办活动；（八）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_ef59704e481b_28 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["取土、取砖（石）、挖掘", "种植、养殖、放牧", "刻划、涂污", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城举办活动", "法律、法规禁止的其他活动"]⟩
theorem rule_ef59704e481b_28 (e : Evidence) (k : Nat) (s : String) (h : check_ef59704e481b_28.items[k]? = some s) :
    (review check_ef59704e481b_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ef59704e481b_28 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_ef59704e481b_28 e k s h, applicable check_ef59704e481b_28 e k s h⟩
example : probes check_ef59704e481b_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十九条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展授徒、传艺、交流等活动并享受传承资助；（二）参加有关活动获得相应报酬；（三）向有关部门、单位提出非物质文化遗产保护、保存工作的意见和建议；（四）开展传承、传播活动确有困难的，可以向县级以上人民政府文化主管部门申请支持。
逐项权利核对
-/
def check_0930f9e5febf_19 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人享有下列权利：", ["开展授徒、传艺、交流等活动并享受传承资助", "参加有关活动获得相应报酬", "向有关部门、单位提出非物质文化遗产保护、保存工作的意见和建议", "开展传承、传播活动确有困难的，可以向县级以上人民政府文化主管部门申请支持"]⟩
theorem rule_0930f9e5febf_19 (e : Evidence) (k : Nat) (s : String) (h : check_0930f9e5febf_19.items[k]? = some s) :
    (review check_0930f9e5febf_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0930f9e5febf_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_0930f9e5febf_19 e k s h, applicable check_0930f9e5febf_19 e k s h⟩
example : probes check_0930f9e5febf_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
