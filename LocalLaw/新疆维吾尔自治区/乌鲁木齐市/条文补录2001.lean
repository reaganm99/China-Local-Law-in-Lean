import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第六条（节选）　提请市人大常委会审议的重大事项的议案应当包括以下主要内容：（一）关于该重大事项的基本情况；（二）与该重大事项有关的法律、法规、规章、政策依据；（三）该重大事项的决策方案及其可行性说明；（四）该重大事项的有关统计数字、调查分析资料。
清单义务适用
-/
def check_f41fe4b5c920_6 : Rule := ⟨.duty, "提请市人大常委会审议的重大事项的议案应当包括以下主要内容：", ["关于该重大事项的基本情况", "与该重大事项有关的法律、法规、规章、政策依据", "该重大事项的决策方案及其可行性说明", "该重大事项的有关统计数字、调查分析资料"]⟩
theorem rule_f41fe4b5c920_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_f41fe4b5c920_6.items[k]? = some s) (a : eligible e s) :
    review check_f41fe4b5c920_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f41fe4b5c920_6 e k s h a
example : tests check_f41fe4b5c920_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第八条（节选）　本市禁止下列不文明行为：（一）在校园、图书馆、纪念馆、博物馆、影剧院、医院、商场、酒店大厅、网吧、候机（车）站点等公共场所和公共交通工具内大声喧哗；（二）使用设施、设备产生的噪声超过社会生活环境噪声排放标准；（三）随地便溺、吐痰，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖等废弃物；（四）在公共场所语言粗俗、以侮辱性动作挑衅他人；（五）有损民族团结和不尊重他人风俗习惯的言行；（六）在公共绿地随意摘采花木、踩踏草坪等损坏城乡绿化的；（七）在建（构）筑物、市政公用设施和树木上涂写、刻画或者未经批准张挂、张贴宣传品和随意发放小广告；（八）饲养犬类等宠物干扰他人正常生产生活；（九）闯红灯、翻越护栏，违规行驶、在公共交通道路上停放车辆；（十）占用人行道、盲道停放车辆；（十一）酗酒滋事，聚众赌博；（十二）在公共场所吸烟；（十三）损坏公共设施；（十四）法律、法规规定应当处罚的其他不文明行为。
清单禁止适用
-/
def check_e38a1a1b5c30_8 : Rule := ⟨.prohibition, "本市禁止下列不文明行为：", ["在校园、图书馆、纪念馆、博物馆、影剧院、医院、商场、酒店大厅、网吧、候机（车）站点等公共场所和公共交通工具内大声喧哗", "使用设施、设备产生的噪声超过社会生活环境噪声排放标准", "随地便溺、吐痰，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖等废弃物", "在公共场所语言粗俗、以侮辱性动作挑衅他人", "有损民族团结和不尊重他人风俗习惯的言行", "在公共绿地随意摘采花木、踩踏草坪等损坏城乡绿化的", "在建（构）筑物、市政公用设施和树木上涂写、刻画或者未经批准张挂、张贴宣传品和随意发放小广告", "饲养犬类等宠物干扰他人正常生产生活", "闯红灯、翻越护栏，违规行驶、在公共交通道路上停放车辆", "占用人行道、盲道停放车辆", "酗酒滋事，聚众赌博", "在公共场所吸烟", "损坏公共设施", "法律、法规规定应当处罚的其他不文明行为"]⟩
theorem rule_e38a1a1b5c30_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_e38a1a1b5c30_8.items[k]? = some s) (a : eligible e s) :
    review check_e38a1a1b5c30_8 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e38a1a1b5c30_8 e k s h a
example : tests check_e38a1a1b5c30_8 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十条（节选）　预算草案应当包括以下主要内容：（一）上年度预算执行情况；（二）编制预算的依据及说明；（三）完成预算的主要措施；（四）审查必需的其他资料。
清单义务适用
-/
def check_55f0e797b17b_10 : Rule := ⟨.duty, "预算草案应当包括以下主要内容：", ["上年度预算执行情况", "编制预算的依据及说明", "完成预算的主要措施", "审查必需的其他资料"]⟩
theorem rule_55f0e797b17b_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_55f0e797b17b_10.items[k]? = some s) (a : eligible e s) :
    review check_55f0e797b17b_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_55f0e797b17b_10 e k s h a
example : tests check_55f0e797b17b_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十五条（节选）　计划草案审查结果报告应当包括下列内容：（一）对上年度计划执行情况和本年度计划安排的总体评价；（二）对本年度计划草案安排的意见和建议；（三）对本年度计划草案安排提出是否批准的建议；（四）其他应予报告的内容。
清单义务适用
-/
def check_55f0e797b17b_15 : Rule := ⟨.duty, "计划草案审查结果报告应当包括下列内容：", ["对上年度计划执行情况和本年度计划安排的总体评价", "对本年度计划草案安排的意见和建议", "对本年度计划草案安排提出是否批准的建议", "其他应予报告的内容"]⟩
theorem rule_55f0e797b17b_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_55f0e797b17b_15.items[k]? = some s) (a : eligible e s) :
    review check_55f0e797b17b_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_55f0e797b17b_15 e k s h a
example : tests check_55f0e797b17b_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第十三条（节选）　行政机关及其工作人员不得有以下行为：（一）履行公务时要求企业派车接送、接受宴请、购买商品或接受有偿服务；（二）向企业摊派财物；（三）强迫企业订购刊物或者音像制品；（四）要求企业报销各种费用，索取或者收受企业财物；（五）利用职权向企业借款、借物、推销商品，或者强迫企业为其他单位提供担保；（六）以招商引资或者考察、学习、培训为名，要求企业出资、陪同旅游观光；（七）为机关、个人谋取其他不正当利益。
清单禁止适用
-/
def check_55bb1cc815a9_13 : Rule := ⟨.prohibition, "行政机关及其工作人员不得有以下行为：", ["履行公务时要求企业派车接送、接受宴请、购买商品或接受有偿服务", "向企业摊派财物", "强迫企业订购刊物或者音像制品", "要求企业报销各种费用，索取或者收受企业财物", "利用职权向企业借款、借物、推销商品，或者强迫企业为其他单位提供担保", "以招商引资或者考察、学习、培训为名，要求企业出资、陪同旅游观光", "为机关、个人谋取其他不正当利益"]⟩
theorem rule_55bb1cc815a9_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_55bb1cc815a9_13.items[k]? = some s) (a : eligible e s) :
    review check_55bb1cc815a9_13 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_55bb1cc815a9_13 e k s h a
example : tests check_55bb1cc815a9_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第八条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_5a700e25ed78_8 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_5a700e25ed78_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a700e25ed78_8.items[k]? = some s) (a : eligible e s) :
    review check_5a700e25ed78_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a700e25ed78_8 e k s h a
example : tests check_5a700e25ed78_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第三十一条（节选）　乡镇人民政府、街道办事处（片区管委会）应当做好下列工作：（一）统筹协调相关部门和单位，指导社区（村）开展风险排查，做好应急处置；（二）组建基层应急服务队伍，提供便民生活服务保障和应急物资保障；（三）对辖区居住人员进行居家医学观察和卫生应急知识宣传普及。
清单义务适用
-/
def check_69ddfbab9c65_31 : Rule := ⟨.duty, "乡镇人民政府、街道办事处（片区管委会）应当做好下列工作：", ["统筹协调相关部门和单位，指导社区（村）开展风险排查，做好应急处置", "组建基层应急服务队伍，提供便民生活服务保障和应急物资保障", "对辖区居住人员进行居家医学观察和卫生应急知识宣传普及"]⟩
theorem rule_69ddfbab9c65_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_69ddfbab9c65_31.items[k]? = some s) (a : eligible e s) :
    review check_69ddfbab9c65_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_69ddfbab9c65_31 e k s h a
example : tests check_69ddfbab9c65_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第十五条（节选）　车辆管理单位应当履行下列交通安全管理职责：（一）定期查验驾驶人驾驶资质及违法和事故情况；（二）督促驾驶人及时处理交通事故和交通安全违法行为；（三）加强对本单位驾驶人的道路交通安全教育和宣传；（四）定期对本单位车辆安全隐患进行排查和整治。
清单义务适用
-/
def check_3be8499e9693_15 : Rule := ⟨.duty, "车辆管理单位应当履行下列交通安全管理职责：", ["定期查验驾驶人驾驶资质及违法和事故情况", "督促驾驶人及时处理交通事故和交通安全违法行为", "加强对本单位驾驶人的道路交通安全教育和宣传", "定期对本单位车辆安全隐患进行排查和整治"]⟩
theorem rule_3be8499e9693_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_3be8499e9693_15.items[k]? = some s) (a : eligible e s) :
    review check_3be8499e9693_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3be8499e9693_15 e k s h a
example : tests check_3be8499e9693_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
