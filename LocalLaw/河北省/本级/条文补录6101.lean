import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第九条（节选）　承德避暑山庄及周围寺庙的保护对象包括：（一）承德避暑山庄及周围寺庙保护范围内的古建筑物、构筑物、附属建筑物及其遗址；（二）承德避暑山庄及周围寺庙保护管理机构收藏、保管、登记注册的馆藏文物和重要资料；
列举前两项归类核对
-/
def check_110a8015eabd_9 : Rule :=
  ⟨"承德避暑山庄及周围寺庙的保护对象包括", .member, "承德避暑山庄及周围寺庙保护范围内的古建筑物、构筑物、附属建筑物及其遗址", "承德避暑山庄及周围寺庙保护管理机构收藏、保管、登记注册的馆藏文物和重要资料"⟩
theorem rule_110a8015eabd_9 (e : Evidence) (i : Position) :
    review check_110a8015eabd_9 e i = .listed ↔
    e.applies check_110a8015eabd_9 i (words check_110a8015eabd_9 i) = .yes ∧
    e.fact check_110a8015eabd_9 i (words check_110a8015eabd_9 i) = .yes :=
  positive_iff check_110a8015eabd_9 e i
example : tests check_110a8015eabd_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第二十三条（节选）　乡镇人民代表大会主席、副主席的职责是：（一）召集和主持主席团会议，在主席团的领导下处理人民代表大会闭会期间的日常工作；（二）负责筹备本级人民代表大会会议，组织实施主席团决定的事项；
列举前两项归类核对
-/
def check_adb475454362_23 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的职责是", .member, "召集和主持主席团会议，在主席团的领导下处理人民代表大会闭会期间的日常工作", "负责筹备本级人民代表大会会议，组织实施主席团决定的事项"⟩
theorem rule_adb475454362_23 (e : Evidence) (i : Position) :
    review check_adb475454362_23 e i = .listed ↔
    e.applies check_adb475454362_23 i (words check_adb475454362_23 i) = .yes ∧
    e.fact check_adb475454362_23 i (words check_adb475454362_23 i) = .yes :=
  positive_iff check_adb475454362_23 e i
example : tests check_adb475454362_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第八条（节选）　检察机关应当及时对检察建议的采纳落实情况进行跟踪督促：（一）对虚假整改、纠正违法不实等问题，督促行政机关依法履职，对未整改或到期未整改到位的案件应当依法起诉；（二）对检察公益诉讼案件反映的行业性、普遍性问题，及时向同级人民政府提出工作建议；
列举前两项分别核对
-/
def check_8d9f8ee866f8_8 : Rule :=
  ⟨"检察机关应当及时对检察建议的采纳落实情况进行跟踪督促", .must, "对虚假整改、纠正违法不实等问题，督促行政机关依法履职，对未整改或到期未整改到位的案件应当依法起诉", "对检察公益诉讼案件反映的行业性、普遍性问题，及时向同级人民政府提出工作建议"⟩
theorem rule_8d9f8ee866f8_8 (e : Evidence) (i : Position) :
    review check_8d9f8ee866f8_8 e i = .fulfilled ↔
    e.applies check_8d9f8ee866f8_8 i (words check_8d9f8ee866f8_8 i) = .yes ∧
    e.fact check_8d9f8ee866f8_8 i (words check_8d9f8ee866f8_8 i) = .yes :=
  positive_iff check_8d9f8ee866f8_8 e i
example : tests check_8d9f8ee866f8_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第五条（节选）　常务委员会行使下列职权：（一）在本行政区域内，保证宪法、法律、行政法规、地方性法规和全国人民代表大会及其常务委员会决议的遵守和执行；（二）制定、修改、废止和解释地方性法规，批准设区的市的地方性法规、自治县的自治条例和单行条例；
列举前两项归类核对
-/
def check_f3694bfb8133_5 : Rule :=
  ⟨"常务委员会行使下列职权", .member, "在本行政区域内，保证宪法、法律、行政法规、地方性法规和全国人民代表大会及其常务委员会决议的遵守和执行", "制定、修改、废止和解释地方性法规，批准设区的市的地方性法规、自治县的自治条例和单行条例"⟩
theorem rule_f3694bfb8133_5 (e : Evidence) (i : Position) :
    review check_f3694bfb8133_5 e i = .listed ↔
    e.applies check_f3694bfb8133_5 i (words check_f3694bfb8133_5 i) = .yes ∧
    e.fact check_f3694bfb8133_5 i (words check_f3694bfb8133_5 i) = .yes :=
  positive_iff check_f3694bfb8133_5 e i
example : tests check_f3694bfb8133_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十五条（节选）　国有、国有控股企业职工代表大会还应当行使下列职权：（一）听取和审议企业投资和重大技术改造、大宗物资采购供应、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议；（二）审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、破产中职工的裁减、分流和安置方案；
列举前两项归类核对
-/
def check_0137303619b7_15 : Rule :=
  ⟨"国有、国有控股企业职工代表大会还应当行使下列职权", .member, "听取和审议企业投资和重大技术改造、大宗物资采购供应、财务预决算、企业公积金使用、企业业务招待费使用情况和企业重组、改制、破产和裁员的实施方案，提出意见和建议", "审议通过有关劳动报酬、职工福利基金使用和企业重组、改制、破产中职工的裁减、分流和安置方案"⟩
theorem rule_0137303619b7_15 (e : Evidence) (i : Position) :
    review check_0137303619b7_15 e i = .listed ↔
    e.applies check_0137303619b7_15 i (words check_0137303619b7_15 i) = .yes ∧
    e.fact check_0137303619b7_15 i (words check_0137303619b7_15 i) = .yes :=
  positive_iff check_0137303619b7_15 e i
example : tests check_0137303619b7_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十七条（节选）　年度报告应当载明：（一）科技成果转化取得的总体成效和面临的问题；（二）依法取得科技成果的数量及有关情况；
列举前两项分别核对
-/
def check_71bf86719977_27 : Rule :=
  ⟨"年度报告应当载明", .must, "科技成果转化取得的总体成效和面临的问题", "依法取得科技成果的数量及有关情况"⟩
theorem rule_71bf86719977_27 (e : Evidence) (i : Position) :
    review check_71bf86719977_27 e i = .fulfilled ↔
    e.applies check_71bf86719977_27 i (words check_71bf86719977_27 i) = .yes ∧
    e.fact check_71bf86719977_27 i (words check_71bf86719977_27 i) = .yes :=
  positive_iff check_71bf86719977_27 e i
example : tests check_71bf86719977_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第六条（节选）　县级以上人民政府农业行政主管部门和乡（镇）人民政府所属的农村经济管理机构是管理农村集体资产的具体执行机构，其主要职责是：（一）贯彻执行集体资产管理的法律、法规和规章；（二）对农村集体经济组织的财务活动进行指导、检查、审计和监督；
列举前两项归类核对
-/
def check_42084d06dd79_6 : Rule :=
  ⟨"县级以上人民政府农业行政主管部门和乡（镇）人民政府所属的农村经济管理机构是管理农村集体资产的具体执行机构，其主要职责是", .member, "贯彻执行集体资产管理的法律、法规和规章", "对农村集体经济组织的财务活动进行指导、检查、审计和监督"⟩
theorem rule_42084d06dd79_6 (e : Evidence) (i : Position) :
    review check_42084d06dd79_6 e i = .listed ↔
    e.applies check_42084d06dd79_6 i (words check_42084d06dd79_6 i) = .yes ∧
    e.fact check_42084d06dd79_6 i (words check_42084d06dd79_6 i) = .yes :=
  positive_iff check_42084d06dd79_6 e i
example : tests check_42084d06dd79_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第七条（节选）　农村集体组织所有的集体资产包括：（一）法律规定属于集体所有的土地、森林、山岭、草原、荒地、水面和滩涂等自然资源；（二）农村集体经济组织的建筑物、农业机械、机电设备、交通工具、通讯工具、牲畜、林木、果园、农田水利设施、采矿设施、乡村道路和教育、科技、文化、卫生、体育设施等；
列举前两项归类核对
-/
def check_42084d06dd79_7 : Rule :=
  ⟨"农村集体组织所有的集体资产包括", .member, "法律规定属于集体所有的土地、森林、山岭、草原、荒地、水面和滩涂等自然资源", "农村集体经济组织的建筑物、农业机械、机电设备、交通工具、通讯工具、牲畜、林木、果园、农田水利设施、采矿设施、乡村道路和教育、科技、文化、卫生、体育设施等"⟩
theorem rule_42084d06dd79_7 (e : Evidence) (i : Position) :
    review check_42084d06dd79_7 e i = .listed ↔
    e.applies check_42084d06dd79_7 i (words check_42084d06dd79_7 i) = .yes ∧
    e.fact check_42084d06dd79_7 i (words check_42084d06dd79_7 i) = .yes :=
  positive_iff check_42084d06dd79_7 e i
example : tests check_42084d06dd79_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第十三条（节选）　农村集体经济组织负责农村集体资产的管理，其主要职责是：（一）执行本集体经济组织成员会议或者其代表会议通过的章程、决议和决定；（二）制定集体资产管理的规章制度；
列举前两项归类核对
-/
def check_42084d06dd79_13 : Rule :=
  ⟨"农村集体经济组织负责农村集体资产的管理，其主要职责是", .member, "执行本集体经济组织成员会议或者其代表会议通过的章程、决议和决定", "制定集体资产管理的规章制度"⟩
theorem rule_42084d06dd79_13 (e : Evidence) (i : Position) :
    review check_42084d06dd79_13 e i = .listed ↔
    e.applies check_42084d06dd79_13 i (words check_42084d06dd79_13 i) = .yes ∧
    e.fact check_42084d06dd79_13 i (words check_42084d06dd79_13 i) = .yes :=
  positive_iff check_42084d06dd79_13 e i
example : tests check_42084d06dd79_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二十五条（节选）　集体资产民主监督小组主要职责是：（一）对农村集体经济组织执行本组织成员会议或者其代表会议决定事项的情况进行监督；（二）检查监督本集体经济组织的集体资产管理和财务活动；
列举前两项归类核对
-/
def check_42084d06dd79_25 : Rule :=
  ⟨"集体资产民主监督小组主要职责是", .member, "对农村集体经济组织执行本组织成员会议或者其代表会议决定事项的情况进行监督", "检查监督本集体经济组织的集体资产管理和财务活动"⟩
theorem rule_42084d06dd79_25 (e : Evidence) (i : Position) :
    review check_42084d06dd79_25 e i = .listed ↔
    e.applies check_42084d06dd79_25 i (words check_42084d06dd79_25 i) = .yes ∧
    e.fact check_42084d06dd79_25 i (words check_42084d06dd79_25 i) = .yes :=
  positive_iff check_42084d06dd79_25 e i
example : tests check_42084d06dd79_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十九条（节选）　人身安全保护令主要包括以下措施：（一）禁止被申请人实施家庭暴力；（二）禁止被申请人骚扰、跟踪、接触、威胁、恐吓申请人及其相关近亲属；
列举前两项归类核对
-/
def check_5afa12e380ba_29 : Rule :=
  ⟨"人身安全保护令主要包括以下措施", .member, "禁止被申请人实施家庭暴力", "禁止被申请人骚扰、跟踪、接触、威胁、恐吓申请人及其相关近亲属"⟩
theorem rule_5afa12e380ba_29 (e : Evidence) (i : Position) :
    review check_5afa12e380ba_29 e i = .listed ↔
    e.applies check_5afa12e380ba_29 i (words check_5afa12e380ba_29 i) = .yes ∧
    e.fact check_5afa12e380ba_29 i (words check_5afa12e380ba_29 i) = .yes :=
  positive_iff check_5afa12e380ba_29 e i
example : tests check_5afa12e380ba_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十三条（节选）　依法必须招标的工程建设项目，招标人自行组织招标的，在向项目审批部门上报项目可行性研究报告时，应当一并报送以下书面材料：（一）项目法人营业执照副本、法人资格证书或者项目法人组建文件；（二）与招标项目相适应的专业技术力量情况；
列举前两项分别核对
-/
def check_8362e02d1fea_13 : Rule :=
  ⟨"依法必须招标的工程建设项目，招标人自行组织招标的，在向项目审批部门上报项目可行性研究报告时，应当一并报送以下书面材料", .must, "项目法人营业执照副本、法人资格证书或者项目法人组建文件", "与招标项目相适应的专业技术力量情况"⟩
theorem rule_8362e02d1fea_13 (e : Evidence) (i : Position) :
    review check_8362e02d1fea_13 e i = .fulfilled ↔
    e.applies check_8362e02d1fea_13 i (words check_8362e02d1fea_13 i) = .yes ∧
    e.fact check_8362e02d1fea_13 i (words check_8362e02d1fea_13 i) = .yes :=
  positive_iff check_8362e02d1fea_13 e i
example : tests check_8362e02d1fea_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第五条（节选）　地方气象事业项目主要包括：（一）为当地服务需要建立的气象台站天气预报实时业务、服务系统，以及电视天气预报制作，天气、气候监测及其资料、信息加工、处理、分析和服务所需要的气象事业项目；（二）为当地服务需要建立的气象通信系统、天气预警系统和其他通信系统所需的气象事业项目；
列举前两项归类核对
-/
def check_39d6bb55eb58_5 : Rule :=
  ⟨"地方气象事业项目主要包括", .member, "为当地服务需要建立的气象台站天气预报实时业务、服务系统，以及电视天气预报制作，天气、气候监测及其资料、信息加工、处理、分析和服务所需要的气象事业项目", "为当地服务需要建立的气象通信系统、天气预警系统和其他通信系统所需的气象事业项目"⟩
theorem rule_39d6bb55eb58_5 (e : Evidence) (i : Position) :
    review check_39d6bb55eb58_5 e i = .listed ↔
    e.applies check_39d6bb55eb58_5 i (words check_39d6bb55eb58_5 i) = .yes ∧
    e.fact check_39d6bb55eb58_5 i (words check_39d6bb55eb58_5 i) = .yes :=
  positive_iff check_39d6bb55eb58_5 e i
example : tests check_39d6bb55eb58_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十条（节选）　行政首长的防洪职责是：（一）组织实施本地区的防洪规划，加快防洪工程设施建设；（二）组织制定本地区的防御洪水方案，部署汛前检查和清障除险，做好安全度汛的准备工作；
列举前两项归类核对
-/
def check_b1dc87ef592f_30 : Rule :=
  ⟨"行政首长的防洪职责是", .member, "组织实施本地区的防洪规划，加快防洪工程设施建设", "组织制定本地区的防御洪水方案，部署汛前检查和清障除险，做好安全度汛的准备工作"⟩
theorem rule_b1dc87ef592f_30 (e : Evidence) (i : Position) :
    review check_b1dc87ef592f_30 e i = .listed ↔
    e.applies check_b1dc87ef592f_30 i (words check_b1dc87ef592f_30 i) = .yes ∧
    e.fact check_b1dc87ef592f_30 i (words check_b1dc87ef592f_30 i) = .yes :=
  positive_iff check_b1dc87ef592f_30 e i
example : tests check_b1dc87ef592f_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十一条（节选）　防汛指挥机构的主要职责是：（一）在上级防汛指挥机构和本级人民政府的领导下，指挥本地区的防汛抗洪工作；（二）负责实施本地区的汛前检查、清障和应急度汛工程建设，督促有关部门及时处理影响防洪安全的问题；
列举前两项归类核对
-/
def check_b1dc87ef592f_31 : Rule :=
  ⟨"防汛指挥机构的主要职责是", .member, "在上级防汛指挥机构和本级人民政府的领导下，指挥本地区的防汛抗洪工作", "负责实施本地区的汛前检查、清障和应急度汛工程建设，督促有关部门及时处理影响防洪安全的问题"⟩
theorem rule_b1dc87ef592f_31 (e : Evidence) (i : Position) :
    review check_b1dc87ef592f_31 e i = .listed ↔
    e.applies check_b1dc87ef592f_31 i (words check_b1dc87ef592f_31 i) = .yes ∧
    e.fact check_b1dc87ef592f_31 i (words check_b1dc87ef592f_31 i) = .yes :=
  positive_iff check_b1dc87ef592f_31 e i
example : tests check_b1dc87ef592f_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十二条（节选）　志愿者享有以下权利：（一）根据本人的意愿、时间选择参加志愿服务项目；（二）获得志愿服务的真实、准确、必要的信息；
列举前两项归类核对
-/
def check_7e0768fe959d_12 : Rule :=
  ⟨"志愿者享有以下权利", .member, "根据本人的意愿、时间选择参加志愿服务项目", "获得志愿服务的真实、准确、必要的信息"⟩
theorem rule_7e0768fe959d_12 (e : Evidence) (i : Position) :
    review check_7e0768fe959d_12 e i = .listed ↔
    e.applies check_7e0768fe959d_12 i (words check_7e0768fe959d_12 i) = .yes ∧
    e.fact check_7e0768fe959d_12 i (words check_7e0768fe959d_12 i) = .yes :=
  positive_iff check_7e0768fe959d_12 e i
example : tests check_7e0768fe959d_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二条（节选）　散居少数民族包括：（一）居住在民族自治地方以外的少数民族；（二）居住在民族自治地方内，但不是实行区域自治的少数民族；
列举前两项归类核对
-/
def check_3a2385d78f22_2 : Rule :=
  ⟨"散居少数民族包括", .member, "居住在民族自治地方以外的少数民族", "居住在民族自治地方内，但不是实行区域自治的少数民族"⟩
theorem rule_3a2385d78f22_2 (e : Evidence) (i : Position) :
    review check_3a2385d78f22_2 e i = .listed ↔
    e.applies check_3a2385d78f22_2 i (words check_3a2385d78f22_2 i) = .yes ∧
    e.fact check_3a2385d78f22_2 i (words check_3a2385d78f22_2 i) = .yes :=
  positive_iff check_3a2385d78f22_2 e i
example : tests check_3a2385d78f22_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第五条（节选）　村务公开的主要内容包括：（一）村经济社会发展规划和村民委员会年度工作计划；（二）年度财务计划及其各项收入和支出。
列举前两项归类核对
-/
def check_d9248bd9d7f8_5 : Rule :=
  ⟨"村务公开的主要内容包括", .member, "村经济社会发展规划和村民委员会年度工作计划", "年度财务计划及其各项收入和支出"⟩
theorem rule_d9248bd9d7f8_5 (e : Evidence) (i : Position) :
    review check_d9248bd9d7f8_5 e i = .listed ↔
    e.applies check_d9248bd9d7f8_5 i (words check_d9248bd9d7f8_5 i) = .yes ∧
    e.fact check_d9248bd9d7f8_5 i (words check_d9248bd9d7f8_5 i) = .yes :=
  positive_iff check_d9248bd9d7f8_5 e i
example : tests check_d9248bd9d7f8_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第六条（节选）　村务公开监督小组的职责是：（一）审查村务公开的各项内容；（二）监督村务公开制度的执行；
列举前两项归类核对
-/
def check_d9248bd9d7f8_6 : Rule :=
  ⟨"村务公开监督小组的职责是", .member, "审查村务公开的各项内容", "监督村务公开制度的执行"⟩
theorem rule_d9248bd9d7f8_6 (e : Evidence) (i : Position) :
    review check_d9248bd9d7f8_6 e i = .listed ↔
    e.applies check_d9248bd9d7f8_6 i (words check_d9248bd9d7f8_6 i) = .yes ∧
    e.fact check_d9248bd9d7f8_6 i (words check_d9248bd9d7f8_6 i) = .yes :=
  positive_iff check_d9248bd9d7f8_6 e i
example : tests check_d9248bd9d7f8_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第六条（节选）　村民委员会换届选举时，省、设区的市、县、自治县、不设区的市、市辖区（以下简称县级）和乡、民族乡、镇（以下简称乡级）应当成立村民委员会换届选举领导机构，其主要职责是：（一）宣传有关选举的法律、法规；（二）制定并组织实施村民委员会换届选举工作计划；
列举前两项归类核对
-/
def check_861609c9625e_6 : Rule :=
  ⟨"村民委员会换届选举时，省、设区的市、县、自治县、不设区的市、市辖区（以下简称县级）和乡、民族乡、镇（以下简称乡级）应当成立村民委员会换届选举领导机构，其主要职责是", .member, "宣传有关选举的法律、法规", "制定并组织实施村民委员会换届选举工作计划"⟩
theorem rule_861609c9625e_6 (e : Evidence) (i : Position) :
    review check_861609c9625e_6 e i = .listed ↔
    e.applies check_861609c9625e_6 i (words check_861609c9625e_6 i) = .yes ∧
    e.fact check_861609c9625e_6 i (words check_861609c9625e_6 i) = .yes :=
  positive_iff check_861609c9625e_6 e i
example : tests check_861609c9625e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第六条（节选）　农村经济经营管理机构（以下简称农经管理机构）是县级以上人民政府农业行政主管部门和乡级人民政府管理村集体财务的具体执行机构，其职责是：（一）贯彻执行有关村集体财务管理的法律、法规；（二）指导制定村集体财务管理制度；
列举前两项归类核对
-/
def check_59bcded3f42a_6 : Rule :=
  ⟨"农村经济经营管理机构（以下简称农经管理机构）是县级以上人民政府农业行政主管部门和乡级人民政府管理村集体财务的具体执行机构，其职责是", .member, "贯彻执行有关村集体财务管理的法律、法规", "指导制定村集体财务管理制度"⟩
theorem rule_59bcded3f42a_6 (e : Evidence) (i : Position) :
    review check_59bcded3f42a_6 e i = .listed ↔
    e.applies check_59bcded3f42a_6 i (words check_59bcded3f42a_6 i) = .yes ∧
    e.fact check_59bcded3f42a_6 i (words check_59bcded3f42a_6 i) = .yes :=
  positive_iff check_59bcded3f42a_6 e i
example : tests check_59bcded3f42a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十四条（节选）　民主理财小组的职责是：（一）检查监督村集体经济组织或者村民委员会的财务活动；（二）听取和反映群众对村集体财务工作的意见和建议；
列举前两项归类核对
-/
def check_59bcded3f42a_34 : Rule :=
  ⟨"民主理财小组的职责是", .member, "检查监督村集体经济组织或者村民委员会的财务活动", "听取和反映群众对村集体财务工作的意见和建议"⟩
theorem rule_59bcded3f42a_34 (e : Evidence) (i : Position) :
    review check_59bcded3f42a_34 e i = .listed ↔
    e.applies check_59bcded3f42a_34 i (words check_59bcded3f42a_34 i) = .yes ∧
    e.fact check_59bcded3f42a_34 i (words check_59bcded3f42a_34 i) = .yes :=
  positive_iff check_59bcded3f42a_34 e i
example : tests check_59bcded3f42a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十二条（节选）　县级以上档案主管部门应当定期对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查：（一）档案工作责任制和管理制度的建设、落实情况；（二）档案机构设置和人员配备情况；
列举前两项分别核对
-/
def check_eba6ccc7c2d7_52 : Rule :=
  ⟨"县级以上档案主管部门应当定期对档案馆和机关、团体、企业事业单位以及其他组织的下列情况进行检查", .must, "档案工作责任制和管理制度的建设、落实情况", "档案机构设置和人员配备情况"⟩
theorem rule_eba6ccc7c2d7_52 (e : Evidence) (i : Position) :
    review check_eba6ccc7c2d7_52 e i = .fulfilled ↔
    e.applies check_eba6ccc7c2d7_52 i (words check_eba6ccc7c2d7_52 i) = .yes ∧
    e.fact check_eba6ccc7c2d7_52 i (words check_eba6ccc7c2d7_52 i) = .yes :=
  positive_iff check_eba6ccc7c2d7_52 e i
example : tests check_eba6ccc7c2d7_52 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十四条（节选）　下列活动所使用的基本水文资料，应当由水文机构提供：（一）直接从江河、湖泊或者地下取水并需申请取水许可证的建设项目以及组织有关国民经济总体规划、城市规划和重大建设项目的水资源论证；（二）水资源调查评价；
列举前两项分别核对
-/
def check_27b0267123e0_14 : Rule :=
  ⟨"下列活动所使用的基本水文资料，应当由水文机构提供", .must, "直接从江河、湖泊或者地下取水并需申请取水许可证的建设项目以及组织有关国民经济总体规划、城市规划和重大建设项目的水资源论证", "水资源调查评价"⟩
theorem rule_27b0267123e0_14 (e : Evidence) (i : Position) :
    review check_27b0267123e0_14 e i = .fulfilled ↔
    e.applies check_27b0267123e0_14 i (words check_27b0267123e0_14 i) = .yes ∧
    e.fact check_27b0267123e0_14 i (words check_27b0267123e0_14 i) = .yes :=
  positive_iff check_27b0267123e0_14 e i
example : tests check_27b0267123e0_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第四条（节选）　法治宣传教育的主要内容包括：（一）习近平法治思想；（二）宪法的规定、原则和精神；
列举前两项归类核对
-/
def check_413d8c4abd9b_4 : Rule :=
  ⟨"法治宣传教育的主要内容包括", .member, "习近平法治思想", "宪法的规定、原则和精神"⟩
theorem rule_413d8c4abd9b_4 (e : Evidence) (i : Position) :
    review check_413d8c4abd9b_4 e i = .listed ↔
    e.applies check_413d8c4abd9b_4 i (words check_413d8c4abd9b_4 i) = .yes ∧
    e.fact check_413d8c4abd9b_4 i (words check_413d8c4abd9b_4 i) = .yes :=
  positive_iff check_413d8c4abd9b_4 e i
example : tests check_413d8c4abd9b_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十二条（节选）　探矿权人在进行勘查工作时，必须遵守以下规定：（一）充分利用现有的勘查成果档案资料，避免重复勘查；（二）按照批准的勘查区域、勘查项目、勘查阶段和期限进行施工，不得随意变更。
列举前两项分别核对
-/
def check_b5e7776a47e1_12 : Rule :=
  ⟨"探矿权人在进行勘查工作时，必须遵守以下规定", .must, "充分利用现有的勘查成果档案资料，避免重复勘查", "按照批准的勘查区域、勘查项目、勘查阶段和期限进行施工，不得随意变更"⟩
theorem rule_b5e7776a47e1_12 (e : Evidence) (i : Position) :
    review check_b5e7776a47e1_12 e i = .fulfilled ↔
    e.applies check_b5e7776a47e1_12 i (words check_b5e7776a47e1_12 i) = .yes ∧
    e.fact check_b5e7776a47e1_12 i (words check_b5e7776a47e1_12 i) = .yes :=
  positive_iff check_b5e7776a47e1_12 e i
example : tests check_b5e7776a47e1_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第八条（节选）　行政执法监督包括下列内容：（一）行政执法主体、执法权限、执法程序的合法性；（二）行政执法队伍管理情况；
列举前两项归类核对
-/
def check_a9b7f9daf9b9_8 : Rule :=
  ⟨"行政执法监督包括下列内容", .member, "行政执法主体、执法权限、执法程序的合法性", "行政执法队伍管理情况"⟩
theorem rule_a9b7f9daf9b9_8 (e : Evidence) (i : Position) :
    review check_a9b7f9daf9b9_8 e i = .listed ↔
    e.applies check_a9b7f9daf9b9_8 i (words check_a9b7f9daf9b9_8 i) = .yes ∧
    e.fact check_a9b7f9daf9b9_8 i (words check_a9b7f9daf9b9_8 i) = .yes :=
  positive_iff check_a9b7f9daf9b9_8 e i
example : tests check_a9b7f9daf9b9_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二十五条（节选）　县级以上人民代表大会常务委员会应当通过执法检查、听取专项工作报告和专题询问等形式进行监督，主要内容包括：（一）有关行政许可的法律、法规的实施情况；（二）公民、法人和其他组织对行政机关实施行政许可的举报、投诉的受理情况；
列举前两项归类核对
-/
def check_2575c7f92102_25 : Rule :=
  ⟨"县级以上人民代表大会常务委员会应当通过执法检查、听取专项工作报告和专题询问等形式进行监督，主要内容包括", .member, "有关行政许可的法律、法规的实施情况", "公民、法人和其他组织对行政机关实施行政许可的举报、投诉的受理情况"⟩
theorem rule_2575c7f92102_25 (e : Evidence) (i : Position) :
    review check_2575c7f92102_25 e i = .listed ↔
    e.applies check_2575c7f92102_25 i (words check_2575c7f92102_25 i) = .yes ∧
    e.fact check_2575c7f92102_25 i (words check_2575c7f92102_25 i) = .yes :=
  positive_iff check_2575c7f92102_25 e i
example : tests check_2575c7f92102_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十三条（节选）　审查预算草案及上一年预算执行情况报告的重点包括下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；（二）预算编制与预算安排是否符合预算法等法律、法规规定，是否落实国家关于预算编制的规定要求；
列举前两项归类核对
-/
def check_7de628630cf4_13 : Rule :=
  ⟨"审查预算草案及上一年预算执行情况报告的重点包括下列内容", .member, "上一年预算执行情况是否符合本级人民代表大会预算决议的要求", "预算编制与预算安排是否符合预算法等法律、法规规定，是否落实国家关于预算编制的规定要求"⟩
theorem rule_7de628630cf4_13 (e : Evidence) (i : Position) :
    review check_7de628630cf4_13 e i = .listed ↔
    e.applies check_7de628630cf4_13 i (words check_7de628630cf4_13 i) = .yes ∧
    e.fact check_7de628630cf4_13 i (words check_7de628630cf4_13 i) = .yes :=
  positive_iff check_7de628630cf4_13 e i
example : tests check_7de628630cf4_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十四条（节选）　审查预算收入的重点包括下列内容：（一）预算收入安排与经济社会发展目标、国家宏观调控总体要求相适应的情况；（二）预算收入依法依规征收、真实完整的情况；
列举前两项归类核对
-/
def check_7de628630cf4_14 : Rule :=
  ⟨"审查预算收入的重点包括下列内容", .member, "预算收入安排与经济社会发展目标、国家宏观调控总体要求相适应的情况", "预算收入依法依规征收、真实完整的情况"⟩
theorem rule_7de628630cf4_14 (e : Evidence) (i : Position) :
    review check_7de628630cf4_14 e i = .listed ↔
    e.applies check_7de628630cf4_14 i (words check_7de628630cf4_14 i) = .yes ∧
    e.fact check_7de628630cf4_14 i (words check_7de628630cf4_14 i) = .yes :=
  positive_iff check_7de628630cf4_14 e i
example : tests check_7de628630cf4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十五条（节选）　审查政府性基金预算的重点包括下列内容：（一）基金项目征收、使用和期限符合法律、法规规定的情况；（二）收支预算安排的合理性、可行性、可持续性的情况；
列举前两项归类核对
-/
def check_7de628630cf4_15 : Rule :=
  ⟨"审查政府性基金预算的重点包括下列内容", .member, "基金项目征收、使用和期限符合法律、法规规定的情况", "收支预算安排的合理性、可行性、可持续性的情况"⟩
theorem rule_7de628630cf4_15 (e : Evidence) (i : Position) :
    review check_7de628630cf4_15 e i = .listed ↔
    e.applies check_7de628630cf4_15 i (words check_7de628630cf4_15 i) = .yes ∧
    e.fact check_7de628630cf4_15 i (words check_7de628630cf4_15 i) = .yes :=
  positive_iff check_7de628630cf4_15 e i
example : tests check_7de628630cf4_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十六条（节选）　审查国有资本经营预算的重点包括下列内容：（一）预算范围完整、制度规范的情况；（二）国有资本足额上缴收益和产权转让等收入的情况；
列举前两项归类核对
-/
def check_7de628630cf4_16 : Rule :=
  ⟨"审查国有资本经营预算的重点包括下列内容", .member, "预算范围完整、制度规范的情况", "国有资本足额上缴收益和产权转让等收入的情况"⟩
theorem rule_7de628630cf4_16 (e : Evidence) (i : Position) :
    review check_7de628630cf4_16 e i = .listed ↔
    e.applies check_7de628630cf4_16 i (words check_7de628630cf4_16 i) = .yes ∧
    e.fact check_7de628630cf4_16 i (words check_7de628630cf4_16 i) = .yes :=
  positive_iff check_7de628630cf4_16 e i
example : tests check_7de628630cf4_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第十八条（节选）　审查部门预算的重点包括下列内容：（一）部门各项收支全部纳入预算情况；（二）部门预算与支出政策、部门职责衔接匹配情况；
列举前两项归类核对
-/
def check_7de628630cf4_18 : Rule :=
  ⟨"审查部门预算的重点包括下列内容", .member, "部门各项收支全部纳入预算情况", "部门预算与支出政策、部门职责衔接匹配情况"⟩
theorem rule_7de628630cf4_18 (e : Evidence) (i : Position) :
    review check_7de628630cf4_18 e i = .listed ↔
    e.applies check_7de628630cf4_18 i (words check_7de628630cf4_18 i) = .yes ∧
    e.fact check_7de628630cf4_18 i (words check_7de628630cf4_18 i) = .yes :=
  positive_iff check_7de628630cf4_18 e i
example : tests check_7de628630cf4_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十三条（节选）　监督预算执行的重点包括下列内容：（一）执行人民代表大会关于预算决议的情况；（二）财政部门批复预算和实现预算措施的落实情况；
列举前两项归类核对
-/
def check_7de628630cf4_23 : Rule :=
  ⟨"监督预算执行的重点包括下列内容", .member, "执行人民代表大会关于预算决议的情况", "财政部门批复预算和实现预算措施的落实情况"⟩
theorem rule_7de628630cf4_23 (e : Evidence) (i : Position) :
    review check_7de628630cf4_23 e i = .listed ↔
    e.applies check_7de628630cf4_23 i (words check_7de628630cf4_23 i) = .yes ∧
    e.fact check_7de628630cf4_23 i (words check_7de628630cf4_23 i) = .yes :=
  positive_iff check_7de628630cf4_23 e i
example : tests check_7de628630cf4_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第三十二条（节选）　审查决算草案的重点包括下列内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；
列举前两项归类核对
-/
def check_7de628630cf4_32 : Rule :=
  ⟨"审查决算草案的重点包括下列内容", .member, "预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况"⟩
theorem rule_7de628630cf4_32 (e : Evidence) (i : Position) :
    review check_7de628630cf4_32 e i = .listed ↔
    e.applies check_7de628630cf4_32 i (words check_7de628630cf4_32 i) = .yes ∧
    e.fact check_7de628630cf4_32 i (words check_7de628630cf4_32 i) = .yes :=
  positive_iff check_7de628630cf4_32 e i
example : tests check_7de628630cf4_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第三十六条（节选）　审查监督政府债务的重点包括下列内容：（一）新增政府债务规模的合理性；（二）政府债务限额分配情况；
列举前两项归类核对
-/
def check_7de628630cf4_36 : Rule :=
  ⟨"审查监督政府债务的重点包括下列内容", .member, "新增政府债务规模的合理性", "政府债务限额分配情况"⟩
theorem rule_7de628630cf4_36 (e : Evidence) (i : Position) :
    review check_7de628630cf4_36 e i = .listed ↔
    e.applies check_7de628630cf4_36 i (words check_7de628630cf4_36 i) = .yes ∧
    e.fact check_7de628630cf4_36 i (words check_7de628630cf4_36 i) = .yes :=
  positive_iff check_7de628630cf4_36 e i
example : tests check_7de628630cf4_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
