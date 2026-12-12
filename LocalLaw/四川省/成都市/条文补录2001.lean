import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第七条（节选）　设置吸烟区的，应当符合下列规定：（一）避开人员密集区域和行人必经的主要通道；（二）设置明显的吸烟区标识以及吸烟有害健康的警示标识；（三）设置收集烟灰、烟蒂的环卫设施；（四）符合消防安全标准。
清单义务适用
-/
def check_c70095156d47_7 : Rule := ⟨.duty, "设置吸烟区的，应当符合下列规定：", ["避开人员密集区域和行人必经的主要通道", "设置明显的吸烟区标识以及吸烟有害健康的警示标识", "设置收集烟灰、烟蒂的环卫设施", "符合消防安全标准"]⟩
theorem rule_c70095156d47_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_c70095156d47_7.items[k]? = some s) (a : eligible e s) :
    review check_c70095156d47_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c70095156d47_7 e k s h a
example : tests check_c70095156d47_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十四条（节选）　个人养犬的，应当具备下列条件：（一）有合法身份证明；（二）具有完全民事行为能力；（三）具有本市固定住所的合法证明。
清单义务适用
-/
def check_ee8c05b55d4d_14 : Rule := ⟨.duty, "个人养犬的，应当具备下列条件：", ["有合法身份证明", "具有完全民事行为能力", "具有本市固定住所的合法证明"]⟩
theorem rule_ee8c05b55d4d_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee8c05b55d4d_14.items[k]? = some s) (a : eligible e s) :
    review check_ee8c05b55d4d_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ee8c05b55d4d_14 e k s h a
example : tests check_ee8c05b55d4d_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十八条（节选）　个人申请养犬登记，应当提供下列材料或者信息：（一）养犬人个人身份证明、联系方式；（二）本市固定住所的合法证明；（三）合法有效的犬只免疫证明；（四）犬只品种、主要体貌特征和照片。
清单义务适用
-/
def check_ee8c05b55d4d_18 : Rule := ⟨.duty, "个人申请养犬登记，应当提供下列材料或者信息：", ["养犬人个人身份证明、联系方式", "本市固定住所的合法证明", "合法有效的犬只免疫证明", "犬只品种、主要体貌特征和照片"]⟩
theorem rule_ee8c05b55d4d_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_ee8c05b55d4d_18.items[k]? = some s) (a : eligible e s) :
    review check_ee8c05b55d4d_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ee8c05b55d4d_18 e k s h a
example : tests check_ee8c05b55d4d_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十六条（节选）　提出法规解释要求或者法规解释建议应当明确下列事项：（一）法规名称以及需要解释的具体条款；（二）主要争议内容以及理由；（三）提议人名称、日期；（四）常务委员会法制工作机构认为需要了解的其他情况。
清单义务适用
-/
def check_13842227fe27_56 : Rule := ⟨.duty, "提出法规解释要求或者法规解释建议应当明确下列事项：", ["法规名称以及需要解释的具体条款", "主要争议内容以及理由", "提议人名称、日期", "常务委员会法制工作机构认为需要了解的其他情况"]⟩
theorem rule_13842227fe27_56 (e : Evidence) (k : Nat) (s : String)
    (h : check_13842227fe27_56.items[k]? = some s) (a : eligible e s) :
    review check_13842227fe27_56 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_13842227fe27_56 e k s h a
example : tests check_13842227fe27_56 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三十条（节选）　市和区（市）县人民政府应当采取下列措施推进公园体系建设：（一）以龙门山、龙泉山为主要载体，规划建设山地游憩公园、城市森林公园；（二）以河流、湖泊、水库等为载体，规划建设湖泊湿地公园；（三）以历史遗迹、考古发现为载体，规划建设遗址公园；（四）在城市中心和产业功能区中心规划建设综合城市公园；（五）在城市科学合理规划建设社区公园。
清单义务适用
-/
def check_9bd4cf5abcf3_30 : Rule := ⟨.duty, "市和区（市）县人民政府应当采取下列措施推进公园体系建设：", ["以龙门山、龙泉山为主要载体，规划建设山地游憩公园、城市森林公园", "以河流、湖泊、水库等为载体，规划建设湖泊湿地公园", "以历史遗迹、考古发现为载体，规划建设遗址公园", "在城市中心和产业功能区中心规划建设综合城市公园", "在城市科学合理规划建设社区公园"]⟩
theorem rule_9bd4cf5abcf3_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_9bd4cf5abcf3_30.items[k]? = some s) (a : eligible e s) :
    review check_9bd4cf5abcf3_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9bd4cf5abcf3_30 e k s h a
example : tests check_9bd4cf5abcf3_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十九条（节选）　城市轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：（一）建立公共卫生管理制度，保证空气质量和生活饮用水卫生符合国家标准，落实卫生管理措施，保持车站和车厢整洁、卫生；（二）按照国家标准采取污染防治措施，减轻车辆运行的噪声污染；（三）出入口、通道、无障碍设施完好、畅通，引导标志齐全、易识别；（四）在列车内设置老、弱、病、残、孕和携带婴幼儿的乘客专座；（五）维护车站和车厢内秩序，安排工作人员巡查，及时制止违法、违规行为；（六）法律、法规、规章规定的其他义务。
清单义务适用
-/
def check_41d7b33bcc53_39 : Rule := ⟨.duty, "城市轨道交通运营单位应当为乘客提供良好的乘车环境，履行下列义务：", ["建立公共卫生管理制度，保证空气质量和生活饮用水卫生符合国家标准，落实卫生管理措施，保持车站和车厢整洁、卫生", "按照国家标准采取污染防治措施，减轻车辆运行的噪声污染", "出入口、通道、无障碍设施完好、畅通，引导标志齐全、易识别", "在列车内设置老、弱、病、残、孕和携带婴幼儿的乘客专座", "维护车站和车厢内秩序，安排工作人员巡查，及时制止违法、违规行为", "法律、法规、规章规定的其他义务"]⟩
theorem rule_41d7b33bcc53_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_41d7b33bcc53_39.items[k]? = some s) (a : eligible e s) :
    review check_41d7b33bcc53_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_41d7b33bcc53_39 e k s h a
example : tests check_41d7b33bcc53_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五十二条（节选）　禁止实施下列损坏城市道路照明设施的行为：（一）在设施上刻划、涂污；（二）在设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液；（三）擅自在设施上张贴、悬挂、设置宣传品、广告；（四）擅自在设施上架设线缆、安置其他设施或者接用电源；（五）擅自迁移、拆除、利用城市道路照明设施；（六）法律法规规定的其他行为。
清单禁止适用
-/
def check_9d62371b0773_52 : Rule := ⟨.prohibition, "禁止实施下列损坏城市道路照明设施的行为：", ["在设施上刻划、涂污", "在设施安全距离内，擅自植树、挖坑取土或者设置其他物体，或者倾倒含酸、碱、盐等腐蚀物或者具有腐蚀性的废渣、废液", "擅自在设施上张贴、悬挂、设置宣传品、广告", "擅自在设施上架设线缆、安置其他设施或者接用电源", "擅自迁移、拆除、利用城市道路照明设施", "法律法规规定的其他行为"]⟩
theorem rule_9d62371b0773_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_9d62371b0773_52.items[k]? = some s) (a : eligible e s) :
    review check_9d62371b0773_52 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_9d62371b0773_52 e k s h a
example : tests check_9d62371b0773_52 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第七条（节选）　建设单位应当履行下列管理责任：（一）成立施工现场质量、安全、文明施工管理机构；（二）制定质量、安全、文明施工管理制度及考核办法；（三）明确总分包单位的职责，并签订安全生产协议；（四）定期组织相关单位开展质量、安全、文明施工检查，及时督促、组织相关单位消除质量、安全隐患；（五）对施工现场扬尘整治负总责，承担安全文明施工费用。
清单义务适用
-/
def check_d299359a93b4_7 : Rule := ⟨.duty, "建设单位应当履行下列管理责任：", ["成立施工现场质量、安全、文明施工管理机构", "制定质量、安全、文明施工管理制度及考核办法", "明确总分包单位的职责，并签订安全生产协议", "定期组织相关单位开展质量、安全、文明施工检查，及时督促、组织相关单位消除质量、安全隐患", "对施工现场扬尘整治负总责，承担安全文明施工费用"]⟩
theorem rule_d299359a93b4_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_d299359a93b4_7.items[k]? = some s) (a : eligible e s) :
    review check_d299359a93b4_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d299359a93b4_7 e k s h a
example : tests check_d299359a93b4_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三十三条（节选）　施工单位应当采取下列措施控制施工过程中的扬尘污染：（一）在施工现场出入口设置喷淋、冲洗等防尘降尘设施，对驶离车辆实施冲洗，避免车身、车轮带泥上路行驶；（二）采取入库存放或者其他有效覆盖措施，妥善存放粉灰质建筑材料；（三）在施工作业停止后，对裸置场地和临时堆放的建筑垃圾，采用密闭式防尘网进行遮盖或者实施绿化覆盖；（四）配置专职人员，负责施工现场和出入口的环境卫生维护工作；（五）法律、法规、规章规定的其他扬尘污染防治措施。
清单义务适用
-/
def check_d299359a93b4_33 : Rule := ⟨.duty, "施工单位应当采取下列措施控制施工过程中的扬尘污染：", ["在施工现场出入口设置喷淋、冲洗等防尘降尘设施，对驶离车辆实施冲洗，避免车身、车轮带泥上路行驶", "采取入库存放或者其他有效覆盖措施，妥善存放粉灰质建筑材料", "在施工作业停止后，对裸置场地和临时堆放的建筑垃圾，采用密闭式防尘网进行遮盖或者实施绿化覆盖", "配置专职人员，负责施工现场和出入口的环境卫生维护工作", "法律、法规、规章规定的其他扬尘污染防治措施"]⟩
theorem rule_d299359a93b4_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_d299359a93b4_33.items[k]? = some s) (a : eligible e s) :
    review check_d299359a93b4_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d299359a93b4_33 e k s h a
example : tests check_d299359a93b4_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十七条（节选）　鼓励社会多元化主体参与本市机动车停车场投资与建设，市和区（市）县人民政府可以提供下列支持措施：（一）对社会力量投资建设公共停车场的，按照国家、省、市有关规定给予资金、土地等支持；（二）对社会力量投资建设公共停车场的，在不改变用地性质及规划条件、不减少停车泊位的前提下，可以允许配建不超过规定比例的停车配套服务设施。
清单许可适用
-/
def check_7ec8d810156a_17 : Rule := ⟨.option, "鼓励社会多元化主体参与本市机动车停车场投资与建设，市和区（市）县人民政府可以提供下列支持措施：", ["对社会力量投资建设公共停车场的，按照国家、省、市有关规定给予资金、土地等支持", "对社会力量投资建设公共停车场的，在不改变用地性质及规划条件、不减少停车泊位的前提下，可以允许配建不超过规定比例的停车配套服务设施"]⟩
theorem rule_7ec8d810156a_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7ec8d810156a_17.items[k]? = some s) (a : eligible e s) :
    review check_7ec8d810156a_17 e (k+1) = resolve .option (e.acted s) :=
  applicable check_7ec8d810156a_17 e k s h a
example : tests check_7ec8d810156a_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第九条（节选）　市和区（市）县司法行政主管部门应当做好下列工作：（一）贯彻执行有关法制宣传教育的法律、法规、决议、决定；（二）制定并组织实施本行政区域的法制宣传教育工作规划、年度计划；（三）指导、协调、检查和考核本行政区域的法制宣传教育工作；（四）组织法制宣传教育培训和考试；（五）开展调查研究，总结推广法制宣传教育工作的经验；（六）组织、指导法学专家、法律工作者、法制宣传员和法制宣传志愿者开展法制宣传教育工作；（七）编印法制宣传教育资料；（八）办理法制宣传教育的其他事项。
清单义务适用
-/
def check_f7b7ac4345d5_9 : Rule := ⟨.duty, "市和区（市）县司法行政主管部门应当做好下列工作：", ["贯彻执行有关法制宣传教育的法律、法规、决议、决定", "制定并组织实施本行政区域的法制宣传教育工作规划、年度计划", "指导、协调、检查和考核本行政区域的法制宣传教育工作", "组织法制宣传教育培训和考试", "开展调查研究，总结推广法制宣传教育工作的经验", "组织、指导法学专家、法律工作者、法制宣传员和法制宣传志愿者开展法制宣传教育工作", "编印法制宣传教育资料", "办理法制宣传教育的其他事项"]⟩
theorem rule_f7b7ac4345d5_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7b7ac4345d5_9.items[k]? = some s) (a : eligible e s) :
    review check_f7b7ac4345d5_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7b7ac4345d5_9 e k s h a
example : tests check_f7b7ac4345d5_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十四条（节选）　向法律援助机构申请法律援助，应当符合以下条件：（一）符合规定的经济困难标准；（二）申请事项依法在本行政区域审理或者处理；（三）因维护自身合法权益需要无偿法律服务。
清单义务适用
-/
def check_05f22fa19209_14 : Rule := ⟨.duty, "向法律援助机构申请法律援助，应当符合以下条件：", ["符合规定的经济困难标准", "申请事项依法在本行政区域审理或者处理", "因维护自身合法权益需要无偿法律服务"]⟩
theorem rule_05f22fa19209_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_05f22fa19209_14.items[k]? = some s) (a : eligible e s) :
    review check_05f22fa19209_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_05f22fa19209_14 e k s h a
example : tests check_05f22fa19209_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十九条（节选）　高层建筑应当符合下列消防安全要求：（一）防火门、疏散门保持功能正常，并设置醒目标识；（二）设置的雨棚、户外广告和招牌、户外装饰等设施应当采用不燃、难燃材料，不得妨碍防烟排烟、逃生救援，不得改变、破坏建筑立面防火构造；（三）不得占用竖向管井；（四）不得占用设置的避难层；（五）公共区域设置的视频设备应当具有消防安全提示功能；（六）法律、法规以及国家有关强制性标准规定的其他消防安全要求。
清单义务适用
-/
def check_1fe73089caaf_19 : Rule := ⟨.duty, "高层建筑应当符合下列消防安全要求：", ["防火门、疏散门保持功能正常，并设置醒目标识", "设置的雨棚、户外广告和招牌、户外装饰等设施应当采用不燃、难燃材料，不得妨碍防烟排烟、逃生救援，不得改变、破坏建筑立面防火构造", "不得占用竖向管井", "不得占用设置的避难层", "公共区域设置的视频设备应当具有消防安全提示功能", "法律、法规以及国家有关强制性标准规定的其他消防安全要求"]⟩
theorem rule_1fe73089caaf_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_1fe73089caaf_19.items[k]? = some s) (a : eligible e s) :
    review check_1fe73089caaf_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1fe73089caaf_19 e k s h a
example : tests check_1fe73089caaf_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第二十五条（节选）　烟草专卖行政主管部门依法行使行政监督检查时，可以采取下列措施：（一）对涉嫌违法生产、运输、存储、销售的烟草专卖品进行检查；（二）对当事人、嫌疑人、证人以及有关单位和个人进行调查、询问，并要求其在笔录上签名或者盖章；（三）查阅、抄录或者复制有关的文件、合同、发票、单据、账册、记录、业务函电等材料；（四）自行或者会同有关行政主管部门在机场、车站、仓库、商品交易市场等地依法进行烟草专卖检查；（五）对涉案烟草专卖品的生产、存储、经营场所和运输工具进行检查，对与违法行为有关的烟草专卖品、工具和其他物品实施先行登记保存；（六）合法地采用录音、录像、摄影等手段，取得所需的证据材料；（七）法律、法规规定的其他措施。
清单许可适用
-/
def check_ccabcc784b16_25 : Rule := ⟨.option, "烟草专卖行政主管部门依法行使行政监督检查时，可以采取下列措施：", ["对涉嫌违法生产、运输、存储、销售的烟草专卖品进行检查", "对当事人、嫌疑人、证人以及有关单位和个人进行调查、询问，并要求其在笔录上签名或者盖章", "查阅、抄录或者复制有关的文件、合同、发票、单据、账册、记录、业务函电等材料", "自行或者会同有关行政主管部门在机场、车站、仓库、商品交易市场等地依法进行烟草专卖检查", "对涉案烟草专卖品的生产、存储、经营场所和运输工具进行检查，对与违法行为有关的烟草专卖品、工具和其他物品实施先行登记保存", "合法地采用录音、录像、摄影等手段，取得所需的证据材料", "法律、法规规定的其他措施"]⟩
theorem rule_ccabcc784b16_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_ccabcc784b16_25.items[k]? = some s) (a : eligible e s) :
    review check_ccabcc784b16_25 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ccabcc784b16_25 e k s h a
example : tests check_ccabcc784b16_25 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十七条（节选）　建设单位在办理商品房销售手续时，应当向区（市）县住建主管部门提交包含下列主要内容的前期物业服务方案：（一）临时管理规约；（二）前期物业服务合同；（三）物业管理区域共有部分权属清册；（四）房屋使用说明书；（五）物业管理区域划分意见书。
清单义务适用
-/
def check_82d30cd49249_57 : Rule := ⟨.duty, "建设单位在办理商品房销售手续时，应当向区（市）县住建主管部门提交包含下列主要内容的前期物业服务方案：", ["临时管理规约", "前期物业服务合同", "物业管理区域共有部分权属清册", "房屋使用说明书", "物业管理区域划分意见书"]⟩
theorem rule_82d30cd49249_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_82d30cd49249_57.items[k]? = some s) (a : eligible e s) :
    review check_82d30cd49249_57 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_82d30cd49249_57 e k s h a
example : tests check_82d30cd49249_57 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十三条（节选）　市和区（市）县农业、工商行政主管部门在食用农产品质量安全监督检查中，依法行使下列职权：（一）对生产、销售场所进行现场检查，对产品进行抽样检测；（二）查阅、复制与生产、销售活动有关的记录、合同、发票及其他有关资料；（三）向当事人和其他有关人员调查了解与生产、销售活动有关的情况。
清单职权适用
-/
def check_1c42001855f0_23 : Rule := ⟨.power, "市和区（市）县农业、工商行政主管部门在食用农产品质量安全监督检查中，依法行使下列职权：", ["对生产、销售场所进行现场检查，对产品进行抽样检测", "查阅、复制与生产、销售活动有关的记录、合同、发票及其他有关资料", "向当事人和其他有关人员调查了解与生产、销售活动有关的情况"]⟩
theorem rule_1c42001855f0_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_1c42001855f0_23.items[k]? = some s) (a : eligible e s) :
    review check_1c42001855f0_23 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1c42001855f0_23 e k s h a
example : tests check_1c42001855f0_23 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
