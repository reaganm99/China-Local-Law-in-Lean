import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第四十一条（节选）　依法需要办理营业执照的，应当办理营业执照。
分句条件义务
-/
def check_7fc69fc23cde_41 : Branch := ⟨.d, "依法需要办理营业执照的", "", "办理营业执照", ""⟩
theorem rule_7fc69fc23cde_41 (e) :
    evaluate check_7fc69fc23cde_41 e = .opposed ↔ Violated check_7fc69fc23cde_41 e :=
  conflict_iff _ _
example : tests check_7fc69fc23cde_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第八条（节选）　因特殊原因确需合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的，应当事先征求上一级人民政府中医药主管部门的意见，并按照规划的要求重新设置。
条件下的两项义务
-/
def check_ce5961234a58_8 : Branch := ⟨.dd, "因特殊原因确需合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "", "事先征求上一级人民政府中医药主管部门的意见", "按照规划的要求重新设置"⟩
theorem rule_ce5961234a58_8 (e) :
    evaluate check_ce5961234a58_8 e = .opposed ↔ Violated check_ce5961234a58_8 e :=
  conflict_iff _ _
example : tests check_ce5961234a58_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第三十九条（节选）　高等学校开展临床医学教育的，应当将中医药基础理论列为专业必修课，将中医基本技能课程列为选修课；
分句条件义务
-/
def check_ce5961234a58_39 : Branch := ⟨.d, "高等学校开展临床医学教育的", "", "将中医药基础理论列为专业必修课，将中医基本技能课程列为选修课", ""⟩
theorem rule_ce5961234a58_39 (e) :
    evaluate check_ce5961234a58_39 e = .opposed ↔ Violated check_ce5961234a58_39 e :=
  conflict_iff _ _
example : tests check_ce5961234a58_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十二条（节选）　地方各级人民政府和有关部门应当全面履行在招商引资、政府与社会资本合作等活动中与中小企业依法签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_9d2013bf8d66_62 : Branch := ⟨.db, "", "地方各级人民政府和有关部门", "全面履行在招商引资、政府与社会资本合作等活动中与中小企业依法签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_9d2013bf8d66_62 (e) :
    evaluate check_9d2013bf8d66_62 e = .opposed ↔ Violated check_9d2013bf8d66_62 e :=
  conflict_iff _ _
example : tests check_9d2013bf8d66_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第六十三条（节选）　国家机关、事业单位和大型企业应当依照法律规定和合同约定及时、足额地向中小企业支付货物、工程、服务款项，不得违约拖欠。
义务与禁止
-/
def check_9d2013bf8d66_63 : Branch := ⟨.db, "", "国家机关、事业单位和大型企业", "依照法律规定和合同约定及时、足额地向中小企业支付货物、工程、服务款项", "违约拖欠"⟩
theorem rule_9d2013bf8d66_63 (e) :
    evaluate check_9d2013bf8d66_63 e = .opposed ↔ Violated check_9d2013bf8d66_63 e :=
  conflict_iff _ _
example : tests check_9d2013bf8d66_63 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第二十三条（节选）　担任乡镇人民政府职务的，应当辞去主席团成员的职务。
分句条件义务
-/
def check_b2708d2804de_23 : Branch := ⟨.d, "担任乡镇人民政府职务的", "", "辞去主席团成员的职务", ""⟩
theorem rule_b2708d2804de_23 (e) :
    evaluate check_b2708d2804de_23 e = .opposed ↔ Violated check_b2708d2804de_23 e :=
  conflict_iff _ _
example : tests check_b2708d2804de_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十条（节选）　设立工地试验室的，应当向交通建设工程监督机构书面报告。
分句条件义务
-/
def check_9b3bd28c1598_20 : Branch := ⟨.d, "设立工地试验室的", "", "向交通建设工程监督机构书面报告", ""⟩
theorem rule_9b3bd28c1598_20 (e) :
    evaluate check_9b3bd28c1598_20 e = .opposed ↔ Violated check_9b3bd28c1598_20 e :=
  conflict_iff _ _
example : tests check_9b3bd28c1598_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第二十四条（节选）　任何单位和个人不得任意压缩国家和省规定的工程勘察、设计周期，不得任意压缩初步设计批复确定或者合同约定的工期。
两项禁止
-/
def check_9b3bd28c1598_24 : Branch := ⟨.bb, "", "任何单位和个人", "任意压缩国家和省规定的工程勘察、设计周期", "任意压缩初步设计批复确定或者合同约定的工期"⟩
theorem rule_9b3bd28c1598_24 (e) :
    evaluate check_9b3bd28c1598_24 e = .opposed ↔ Violated check_9b3bd28c1598_24 e :=
  conflict_iff _ _
example : tests check_9b3bd28c1598_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三十三条（节选）　承诺期限少于十五个工作日的，应当在承诺期限内办结。
分句条件义务
-/
def check_9b3bd28c1598_33 : Branch := ⟨.d, "承诺期限少于十五个工作日的", "", "在承诺期限内办结", ""⟩
theorem rule_9b3bd28c1598_33 (e) :
    evaluate check_9b3bd28c1598_33 e = .opposed ↔ Violated check_9b3bd28c1598_33 e :=
  conflict_iff _ _
example : tests check_9b3bd28c1598_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十三条（节选）　用人单位应当提供平等的就业机会和公平的就业条件，不得实施就业歧视。
义务与禁止
-/
def check_4ca68e2d3199_33 : Branch := ⟨.db, "", "用人单位", "提供平等的就业机会和公平的就业条件", "实施就业歧视"⟩
theorem rule_4ca68e2d3199_33 (e) :
    evaluate check_4ca68e2d3199_33 e = .opposed ↔ Violated check_4ca68e2d3199_33 e :=
  conflict_iff _ _
example : tests check_4ca68e2d3199_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第三十四条（节选）　经营性人力资源服务机构从事网络招聘服务的，应当依法在其网站、移动互联网应用程序等首页显著位置，持续公示营业执照、人力资源服务许可证等信息或者上述信息的链接标识。
分句条件义务
-/
def check_4ca68e2d3199_34 : Branch := ⟨.d, "经营性人力资源服务机构从事网络招聘服务的", "", "依法在其网站、移动互联网应用程序等首页显著位置，持续公示营业执照、人力资源服务许可证等信息或者上述信息的链接标识", ""⟩
theorem rule_4ca68e2d3199_34 (e) :
    evaluate check_4ca68e2d3199_34 e = .opposed ↔ Violated check_4ca68e2d3199_34 e :=
  conflict_iff _ _
example : tests check_4ca68e2d3199_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第七条（节选）　代表以书面形式提出建议、批评和意见的，应当使用统一印制的代表建议、批评和意见专用纸，并亲笔签名；
条件下的两项义务
-/
def check_dc69ed600c13_7 : Branch := ⟨.dd, "代表以书面形式提出建议、批评和意见的", "", "使用统一印制的代表建议、批评和意见专用纸", "亲笔签名"⟩
theorem rule_dc69ed600c13_7 (e) :
    evaluate check_dc69ed600c13_7 e = .opposed ↔ Violated check_dc69ed600c13_7 e :=
  conflict_iff _ _
example : tests check_dc69ed600c13_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad
原文节选
第二十四条（节选）　代表对承办单位答复不满意的，省人民代表大会常务委员会代表工作机构应当责成有关机关、组织重新办理；
分句条件义务
-/
def check_dc69ed600c13_24 : Branch := ⟨.d, "代表对承办单位答复不满意的", "省人民代表大会常务委员会代表工作机构", "责成有关机关、组织重新办理", ""⟩
theorem rule_dc69ed600c13_24 (e) :
    evaluate check_dc69ed600c13_24 e = .opposed ↔ Violated check_dc69ed600c13_24 e :=
  conflict_iff _ _
example : tests check_dc69ed600c13_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第五条（节选）　不附法规草案文本的，应当提出立法的必要性、有关依据和规范的主要内容。
分句条件义务
-/
def check_c1245f747905_5 : Branch := ⟨.d, "不附法规草案文本的", "", "提出立法的必要性、有关依据和规范的主要内容", ""⟩
theorem rule_c1245f747905_5 (e) :
    evaluate check_c1245f747905_5 e = .opposed ↔ Violated check_c1245f747905_5 e :=
  conflict_iff _ _
example : tests check_c1245f747905_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十三条（节选）　省人大常委会在办理和督办省人大代表议案和建议、批评、意见时，应当加强和代表的联系，并采取多种形式听取代表对办理工作的意见。
条件下的两项义务
-/
def check_9923312a773f_13 : Branch := ⟨.dd, "省人大常委会在办理和督办省人大代表议案和建议、批评、意见时", "", "加强和代表的联系", "采取多种形式听取代表对办理工作的意见"⟩
theorem rule_9923312a773f_13 (e) :
    evaluate check_9923312a773f_13 e = .opposed ↔ Violated check_9923312a773f_13 e :=
  conflict_iff _ _
example : tests check_9923312a773f_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_4ed353778875_20 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_4ed353778875_20 (e) :
    evaluate check_4ed353778875_20 e = .opposed ↔ Violated check_4ed353778875_20 e :=
  conflict_iff _ _
example : tests check_4ed353778875_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第五十四条（节选）　意见未采纳的，应当向代表作出说明。
分句条件义务
-/
def check_294b2a91c307_54 : Branch := ⟨.d, "意见未采纳的", "", "向代表作出说明", ""⟩
theorem rule_294b2a91c307_54 (e) :
    evaluate check_294b2a91c307_54 e = .opposed ↔ Violated check_294b2a91c307_54 e :=
  conflict_iff _ _
example : tests check_294b2a91c307_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第八条（节选）　选区内半数以上职工对职工代表大会代表履行职责不满意的，应当向企业工会报告，并按照程序予以罢免。
条件下的两项义务
-/
def check_ae37a3ab3520_8 : Branch := ⟨.dd, "选区内半数以上职工对职工代表大会代表履行职责不满意的", "", "向企业工会报告", "按照程序予以罢免"⟩
theorem rule_ae37a3ab3520_8 (e) :
    evaluate check_ae37a3ab3520_8 e = .opposed ↔ Violated check_ae37a3ab3520_8 e :=
  conflict_iff _ _
example : tests check_ae37a3ab3520_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十九条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_db1269d466ad_29 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_db1269d466ad_29 (e) :
    evaluate check_db1269d466ad_29 e = .opposed ↔ Violated check_db1269d466ad_29 e :=
  conflict_iff _ _
example : tests check_db1269d466ad_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十一条（节选）　口岸经营服务单位应当在经营场所主动向社会公布服务内容和收费标准，不得利用优势地位设置不合理的收费项目。
义务与禁止
-/
def check_db1269d466ad_51 : Branch := ⟨.db, "", "口岸经营服务单位", "在经营场所主动向社会公布服务内容和收费标准", "利用优势地位设置不合理的收费项目"⟩
theorem rule_db1269d466ad_51 (e) :
    evaluate check_db1269d466ad_51 e = .opposed ↔ Violated check_db1269d466ad_51 e :=
  conflict_iff _ _
example : tests check_db1269d466ad_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十二条（节选）　地方各级人民政府以及有关部门应当严格履行向外国投资者、外商投资企业依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_1c670f310d5c_22 : Branch := ⟨.db, "", "地方各级人民政府以及有关部门", "严格履行向外国投资者、外商投资企业依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_1c670f310d5c_22 (e) :
    evaluate check_1c670f310d5c_22 e = .opposed ↔ Violated check_1c670f310d5c_22 e :=
  conflict_iff _ _
example : tests check_1c670f310d5c_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第二十条（节选）　政务服务事项依法需要现场勘验的，行政机关应当明确勘验期限，并根据实际情况对申请人开展指导。
条件下的两项义务
-/
def check_7f9882335c0b_20 : Branch := ⟨.dd, "政务服务事项依法需要现场勘验的", "行政机关", "明确勘验期限", "根据实际情况对申请人开展指导"⟩
theorem rule_7f9882335c0b_20 (e) :
    evaluate check_7f9882335c0b_20 e = .opposed ↔ Violated check_7f9882335c0b_20 e :=
  conflict_iff _ _
example : tests check_7f9882335c0b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第三十一条（节选）　发现被许可人实际情况与承诺内容不符的，行政机关应当要求其限期整改；
分句条件义务
-/
def check_7f9882335c0b_31 : Branch := ⟨.d, "发现被许可人实际情况与承诺内容不符的", "行政机关", "要求其限期整改", ""⟩
theorem rule_7f9882335c0b_31 (e) :
    evaluate check_7f9882335c0b_31 e = .opposed ↔ Violated check_7f9882335c0b_31 e :=
  conflict_iff _ _
example : tests check_7f9882335c0b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第四十八条（节选）　项目管理部门组织项目验收时，应当将科技成果转化情况纳入项目验收范围；
分句条件义务
-/
def check_dffa907e08c8_48 : Branch := ⟨.d, "项目管理部门组织项目验收时", "", "将科技成果转化情况纳入项目验收范围", ""⟩
theorem rule_dffa907e08c8_48 (e) :
    evaluate check_dffa907e08c8_48 e = .opposed ↔ Violated check_dffa907e08c8_48 e :=
  conflict_iff _ _
example : tests check_dffa907e08c8_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十四条（节选）　地方各级人民政府和有关部门应当保障港澳投资企业、个体工商户通过公平竞争参与政府采购活动，不得限制其产品和服务进入本地市场。
义务与禁止
-/
def check_9387840c209b_34 : Branch := ⟨.db, "", "地方各级人民政府和有关部门", "保障港澳投资企业、个体工商户通过公平竞争参与政府采购活动", "限制其产品和服务进入本地市场"⟩
theorem rule_9387840c209b_34 (e) :
    evaluate check_9387840c209b_34 e = .opposed ↔ Violated check_9387840c209b_34 e :=
  conflict_iff _ _
example : tests check_9387840c209b_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省保护和促进香港澳门投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868
原文节选
第三十七条（节选）　征收实施前，应当和被征收方签订征收补偿协议，并就补偿金额和支付方式等作出明确合理的约定。
条件下的两项义务
-/
def check_9387840c209b_37 : Branch := ⟨.dd, "征收实施前", "", "和被征收方签订征收补偿协议", "就补偿金额和支付方式等作出明确合理的约定"⟩
theorem rule_9387840c209b_37 (e) :
    evaluate check_9387840c209b_37 e = .opposed ↔ Violated check_9387840c209b_37 e :=
  conflict_iff _ _
example : tests check_9387840c209b_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第九条（节选）　宜兴陶瓷文化资源出现消失或者丧失保护价值等情形的，应当退出保护名录。
分句条件义务
-/
def check_31fb58e69907_9 : Branch := ⟨.d, "宜兴陶瓷文化资源出现消失或者丧失保护价值等情形的", "", "退出保护名录", ""⟩
theorem rule_31fb58e69907_9 (e) :
    evaluate check_31fb58e69907_9 e = .opposed ↔ Violated check_31fb58e69907_9 e :=
  conflict_iff _ _
example : tests check_31fb58e69907_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第十一条（节选）　对需要传承的，应当采取有效措施支持传承。
分句条件义务
-/
def check_31fb58e69907_11 : Branch := ⟨.d, "对需要传承的", "", "采取有效措施支持传承", ""⟩
theorem rule_31fb58e69907_11 (e) :
    evaluate check_31fb58e69907_11 e = .opposed ↔ Violated check_31fb58e69907_11 e :=
  conflict_iff _ _
example : tests check_31fb58e69907_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第九条（节选）　任何单位和个人不得压制、阻挠、干预信访人依法信访，不得打击报复信访人。
两项禁止
-/
def check_b6b5b679d27a_9 : Branch := ⟨.bb, "", "任何单位和个人", "压制、阻挠、干预信访人依法信访", "打击报复信访人"⟩
theorem rule_b6b5b679d27a_9 (e) :
    evaluate check_b6b5b679d27a_9 e = .opposed ↔ Violated check_b6b5b679d27a_9 e :=
  conflict_iff _ _
example : tests check_b6b5b679d27a_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第六十五条（节选）　对信访人在接待场所自杀、自残或者以传染疾病等相要挟的，应当及时制止，并通知公安机关和卫生健康部门、医疗机构及时处理。
条件下的两项义务
-/
def check_b6b5b679d27a_65 : Branch := ⟨.dd, "对信访人在接待场所自杀、自残或者以传染疾病等相要挟的", "", "及时制止", "通知公安机关和卫生健康部门、医疗机构及时处理"⟩
theorem rule_b6b5b679d27a_65 (e) :
    evaluate check_b6b5b679d27a_65 e = .opposed ↔ Violated check_b6b5b679d27a_65 e :=
  conflict_iff _ _
example : tests check_b6b5b679d27a_65 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第十二条（节选）　发现其身体、心理状况不适合从事重要岗位工作或者行为异常的，应当及时调整工作岗位或者暂停工作。
分句条件义务
-/
def check_fc8eb89f6135_12 : Branch := ⟨.d, "发现其身体、心理状况不适合从事重要岗位工作或者行为异常的", "", "及时调整工作岗位或者暂停工作", ""⟩
theorem rule_fc8eb89f6135_12 (e) :
    evaluate check_fc8eb89f6135_12 e = .opposed ↔ Violated check_fc8eb89f6135_12 e :=
  conflict_iff _ _
example : tests check_fc8eb89f6135_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十条（节选）　需要临时变更、停止运营的，应当及时向社会公告。
分句条件义务
-/
def check_fc8eb89f6135_20 : Branch := ⟨.d, "需要临时变更、停止运营的", "", "及时向社会公告", ""⟩
theorem rule_fc8eb89f6135_20 (e) :
    evaluate check_fc8eb89f6135_20 e = .opposed ↔ Violated check_fc8eb89f6135_20 e :=
  conflict_iff _ _
example : tests check_fc8eb89f6135_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十一条（节选）　单位或者个人在场站、公共交通工具内举办或者实施可能引发客流规模聚集、影响公共交通运营治安管理秩序的活动或者行为的，应当征得公共交通经营者的同意；
分句条件义务
-/
def check_fc8eb89f6135_21 : Branch := ⟨.d, "单位或者个人在场站、公共交通工具内举办或者实施可能引发客流规模聚集、影响公共交通运营治安管理秩序的活动或者行为的", "", "征得公共交通经营者的同意", ""⟩
theorem rule_fc8eb89f6135_21 (e) :
    evaluate check_fc8eb89f6135_21 e = .opposed ↔ Violated check_fc8eb89f6135_21 e :=
  conflict_iff _ _
example : tests check_fc8eb89f6135_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第二十五条（节选）　正在驾驶公共交通工具的驾驶人员遭到妨害安全驾驶行为侵害时，应当按照应急驾驶操作规范采取紧急制动或者其他避险措施，避免公共交通工具倾覆或者人员伤亡等危害后果发生。
分句条件义务
-/
def check_fc8eb89f6135_25 : Branch := ⟨.d, "正在驾驶公共交通工具的驾驶人员遭到妨害安全驾驶行为侵害时", "", "按照应急驾驶操作规范采取紧急制动或者其他避险措施，避免公共交通工具倾覆或者人员伤亡等危害后果发生", ""⟩
theorem rule_fc8eb89f6135_25 (e) :
    evaluate check_fc8eb89f6135_25 e = .opposed ↔ Violated check_fc8eb89f6135_25 e :=
  conflict_iff _ _
example : tests check_fc8eb89f6135_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第十七条（节选）　任何单位和个人不得侵占公共图书馆用地、馆舍和设施设备，不得擅自改变公共图书馆用途。
两项禁止
-/
def check_4e288de2f90d_17 : Branch := ⟨.bb, "", "任何单位和个人", "侵占公共图书馆用地、馆舍和设施设备", "擅自改变公共图书馆用途"⟩
theorem rule_4e288de2f90d_17 (e) :
    evaluate check_4e288de2f90d_17 e = .opposed ↔ Violated check_4e288de2f90d_17 e :=
  conflict_iff _ _
example : tests check_4e288de2f90d_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第九条（节选）　公共场所经营者发现在公共场所活动的人员有违法犯罪行为的，应当采取适当措施予以制止，并立即向当地公安机关报告；
条件下的两项义务
-/
def check_7932f6c1a851_9 : Branch := ⟨.dd, "公共场所经营者发现在公共场所活动的人员有违法犯罪行为的", "", "采取适当措施予以制止", "立即向当地公安机关报告"⟩
theorem rule_7932f6c1a851_9 (e) :
    evaluate check_7932f6c1a851_9 e = .opposed ↔ Violated check_7932f6c1a851_9 e :=
  conflict_iff _ _
example : tests check_7932f6c1a851_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十三条（节选）　任何单位和个人不得挪用、侵占、挤占、擅自拆除公共文化设施，不得以任何形式改变公共文化设施的功能和用途。
两项禁止
-/
def check_17f09cc88a5e_33 : Branch := ⟨.bb, "", "任何单位和个人", "挪用、侵占、挤占、擅自拆除公共文化设施", "以任何形式改变公共文化设施的功能和用途"⟩
theorem rule_17f09cc88a5e_33 (e) :
    evaluate check_17f09cc88a5e_33 e = .opposed ↔ Violated check_17f09cc88a5e_33 e :=
  conflict_iff _ _
example : tests check_17f09cc88a5e_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第十一条（节选）　公证机构不再具备设立条件的，应当中止执业活动；
分句条件义务
-/
def check_0b7b3c3720a4_11 : Branch := ⟨.d, "公证机构不再具备设立条件的", "", "中止执业活动", ""⟩
theorem rule_0b7b3c3720a4_11 (e) :
    evaluate check_0b7b3c3720a4_11 e = .opposed ↔ Violated check_0b7b3c3720a4_11 e :=
  conflict_iff _ _
example : tests check_0b7b3c3720a4_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第十八条（节选）　决定不予受理的，公证机构应当说明理由，并书面告知申请人。
条件下的两项义务
-/
def check_0b7b3c3720a4_18 : Branch := ⟨.dd, "决定不予受理的", "公证机构", "说明理由", "书面告知申请人"⟩
theorem rule_0b7b3c3720a4_18 (e) :
    evaluate check_0b7b3c3720a4_18 e = .opposed ↔ Violated check_0b7b3c3720a4_18 e :=
  conflict_iff _ _
example : tests check_0b7b3c3720a4_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十五条（节选）　未经原设计单位同意，不得擅自变更设计；
分句条件禁止
-/
def check_e1ae4f51926f_15 : Branch := ⟨.b, "未经原设计单位同意", "", "擅自变更设计", ""⟩
theorem rule_e1ae4f51926f_15 (e) :
    evaluate check_e1ae4f51926f_15 e = .opposed ↔ Violated check_e1ae4f51926f_15 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十七条（节选）　国内外经济组织投资建设公路的，应当依法组建公路建设项目法人，负责建设项目的筹划、资金筹措、建设实施、经营、养护、债务偿还等。
分句条件义务
-/
def check_e1ae4f51926f_17 : Branch := ⟨.d, "国内外经济组织投资建设公路的", "", "依法组建公路建设项目法人，负责建设项目的筹划、资金筹措、建设实施、经营、养护、债务偿还等", ""⟩
theorem rule_e1ae4f51926f_17 (e) :
    evaluate check_e1ae4f51926f_17 e = .opposed ↔ Violated check_e1ae4f51926f_17 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十三条（节选）　原有公路永久性停止使用的，应当按照有关规定作报废处理，并向社会公告。
条件下的两项义务
-/
def check_e1ae4f51926f_23 : Branch := ⟨.dd, "原有公路永久性停止使用的", "", "按照有关规定作报废处理", "向社会公告"⟩
theorem rule_e1ae4f51926f_23 (e) :
    evaluate check_e1ae4f51926f_23 e = .opposed ↔ Violated check_e1ae4f51926f_23 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第二十七条（节选）　公路养护管理和养护作业分离的，公路养护管理机构应当依法采用招标投标的方式，选择符合条件的养护作业单位承担公路养护作业。
分句条件义务
-/
def check_e1ae4f51926f_27 : Branch := ⟨.d, "公路养护管理和养护作业分离的", "公路养护管理机构", "依法采用招标投标的方式，选择符合条件的养护作业单位承担公路养护作业", ""⟩
theorem rule_e1ae4f51926f_27 (e) :
    evaluate check_e1ae4f51926f_27 e = .opposed ↔ Violated check_e1ae4f51926f_27 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第五十条（节选）　货运车辆行经超限超载动态检测监控区域时，应当按照交通标志、标线行驶，不得采取多车辆并排、首尾紧随等方式逃避检测。
条件下的义务与禁止
-/
def check_e1ae4f51926f_50 : Branch := ⟨.db, "货运车辆行经超限超载动态检测监控区域时", "", "按照交通标志、标线行驶", "采取多车辆并排、首尾紧随等方式逃避检测"⟩
theorem rule_e1ae4f51926f_50 (e) :
    evaluate check_e1ae4f51926f_50 e = .opposed ↔ Violated check_e1ae4f51926f_50 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第六十八条（节选）　车辆超限超载使用汽车渡船或者在公路上擅自超限超载行驶的，交通运输主管部门应当责令承运人自行卸（驳）载超限超载物品；
分句条件义务
-/
def check_e1ae4f51926f_68 : Branch := ⟨.d, "车辆超限超载使用汽车渡船或者在公路上擅自超限超载行驶的", "交通运输主管部门", "责令承运人自行卸（驳）载超限超载物品", ""⟩
theorem rule_e1ae4f51926f_68 (e) :
    evaluate check_e1ae4f51926f_68 e = .opposed ↔ Violated check_e1ae4f51926f_68 e :=
  conflict_iff _ _
example : tests check_e1ae4f51926f_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第二十二条（节选）　县级以上地方人民政府在制定国土空间规划时，应当按照国家和省有关标准，分区分级规划安排养老服务设施用地。
分句条件义务
-/
def check_56e31841522b_22 : Branch := ⟨.d, "县级以上地方人民政府在制定国土空间规划时", "", "按照国家和省有关标准，分区分级规划安排养老服务设施用地", ""⟩
theorem rule_56e31841522b_22 (e) :
    evaluate check_56e31841522b_22 e = .opposed ↔ Violated check_56e31841522b_22 e :=
  conflict_iff _ _
example : tests check_56e31841522b_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第十二条（节选）　属于危险废物的，应当交由取得危险废物收集、贮存、处置经营许可证的单位处理。
分句条件义务
-/
def check_7881c7da7e2e_12 : Branch := ⟨.d, "属于危险废物的", "", "交由取得危险废物收集、贮存、处置经营许可证的单位处理", ""⟩
theorem rule_7881c7da7e2e_12 (e) :
    evaluate check_7881c7da7e2e_12 e = .opposed ↔ Violated check_7881c7da7e2e_12 e :=
  conflict_iff _ _
example : tests check_7881c7da7e2e_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十三条（节选）　交通运输主管部门、海事管理机构接到报告后，应当立即向当地人民政府生态环境等主管部门和可能受到污染损害的单位通报情况，并及时开展调查处理工作。
条件下的两项义务
-/
def check_7881c7da7e2e_23 : Branch := ⟨.dd, "交通运输主管部门、海事管理机构接到报告后", "", "立即向当地人民政府生态环境等主管部门和可能受到污染损害的单位通报情况", "及时开展调查处理工作"⟩
theorem rule_7881c7da7e2e_23 (e) :
    evaluate check_7881c7da7e2e_23 e = .opposed ↔ Violated check_7881c7da7e2e_23 e :=
  conflict_iff _ _
example : tests check_7881c7da7e2e_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省内河水域船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604
原文节选
第二十七条（节选）　交通运输主管部门、海事管理机构、渔业渔政主管部门调查船舶污染事故时，有关单位和人员应当给予配合，不得阻挠、刁难。
条件下的义务与禁止
-/
def check_7881c7da7e2e_27 : Branch := ⟨.db, "交通运输主管部门、海事管理机构、渔业渔政主管部门调查船舶污染事故时", "有关单位和人员", "给予配合", "阻挠、刁难"⟩
theorem rule_7881c7da7e2e_27 (e) :
    evaluate check_7881c7da7e2e_27 e = .opposed ↔ Violated check_7881c7da7e2e_27 e :=
  conflict_iff _ _
example : tests check_7881c7da7e2e_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第八条（节选）　在组织农业机械推广鉴定时，省农业机械化主管部门应当对需要推广的农业机械做好安全鉴定，安全鉴定由具有相应资质的农业机械试验鉴定机构实施。
分句条件义务
-/
def check_911b9463b56c_8 : Branch := ⟨.d, "在组织农业机械推广鉴定时", "省农业机械化主管部门", "对需要推广的农业机械做好安全鉴定，安全鉴定由具有相应资质的农业机械试验鉴定机构实施", ""⟩
theorem rule_911b9463b56c_8 (e) :
    evaluate check_911b9463b56c_8 e = .opposed ↔ Violated check_911b9463b56c_8 e :=
  conflict_iff _ _
example : tests check_911b9463b56c_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第十二条（节选）　农业机械化主管部门发现农业机械可能存在设计、制造等缺陷的，应当及时通知农业机械生产者、销售者调查处理，并通报当地质量监督部门和工商行政管理部门。
条件下的两项义务
-/
def check_911b9463b56c_12 : Branch := ⟨.dd, "农业机械化主管部门发现农业机械可能存在设计、制造等缺陷的", "", "及时通知农业机械生产者、销售者调查处理", "通报当地质量监督部门和工商行政管理部门"⟩
theorem rule_911b9463b56c_12 (e) :
    evaluate check_911b9463b56c_12 e = .opposed ↔ Violated check_911b9463b56c_12 e :=
  conflict_iff _ _
example : tests check_911b9463b56c_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十四条（节选）　养殖水体水质不符合养殖用水水质标准的，应当立即采取措施进行处理。
分句条件义务
-/
def check_712c51b3bf79_14 : Branch := ⟨.d, "养殖水体水质不符合养殖用水水质标准的", "", "立即采取措施进行处理", ""⟩
theorem rule_712c51b3bf79_14 (e) :
    evaluate check_712c51b3bf79_14 e = .opposed ↔ Violated check_712c51b3bf79_14 e :=
  conflict_iff _ _
example : tests check_712c51b3bf79_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第二十七条（节选）　不具备配备条件的，应当委托具有专业技术知识的人员进行农产品质量安全指导。
分句条件义务
-/
def check_712c51b3bf79_27 : Branch := ⟨.d, "不具备配备条件的", "", "委托具有专业技术知识的人员进行农产品质量安全指导", ""⟩
theorem rule_712c51b3bf79_27 (e) :
    evaluate check_712c51b3bf79_27 e = .opposed ↔ Violated check_712c51b3bf79_27 e :=
  conflict_iff _ _
example : tests check_712c51b3bf79_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十四条（节选）　农产品生产经营者委托运输农产品的，应当选择具备相应农产品质量安全保障能力的承运人，并督促承运人加强运输过程管理。
条件下的两项义务
-/
def check_712c51b3bf79_34 : Branch := ⟨.dd, "农产品生产经营者委托运输农产品的", "", "选择具备相应农产品质量安全保障能力的承运人", "督促承运人加强运输过程管理"⟩
theorem rule_712c51b3bf79_34 (e) :
    evaluate check_712c51b3bf79_34 e = .opposed ↔ Violated check_712c51b3bf79_34 e :=
  conflict_iff _ _
example : tests check_712c51b3bf79_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十六条（节选）　对其收购的农产品进行混装或者分装后销售的，应当按照规定开具承诺达标合格证。
分句条件义务
-/
def check_712c51b3bf79_36 : Branch := ⟨.d, "对其收购的农产品进行混装或者分装后销售的", "", "按照规定开具承诺达标合格证", ""⟩
theorem rule_712c51b3bf79_36 (e) :
    evaluate check_712c51b3bf79_36 e = .opposed ↔ Violated check_712c51b3bf79_36 e :=
  conflict_iff _ _
example : tests check_712c51b3bf79_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四十九条（节选）　农产品生产经营者应当协助、配合农产品质量安全监督检查，不得拒绝、阻挠。
义务与禁止
-/
def check_712c51b3bf79_49 : Branch := ⟨.db, "", "农产品生产经营者", "协助、配合农产品质量安全监督检查", "拒绝、阻挠"⟩
theorem rule_712c51b3bf79_49 (e) :
    evaluate check_712c51b3bf79_49 e = .opposed ↔ Violated check_712c51b3bf79_49 e :=
  conflict_iff _ _
example : tests check_712c51b3bf79_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十一条（节选）　农村公路建成后，应当按照有关规定进行验收；
分句条件义务
-/
def check_d1053381eeca_21 : Branch := ⟨.d, "农村公路建成后", "", "按照有关规定进行验收", ""⟩
theorem rule_d1053381eeca_21 (e) :
    evaluate check_d1053381eeca_21 e = .opposed ↔ Violated check_d1053381eeca_21 e :=
  conflict_iff _ _
example : tests check_d1053381eeca_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第二十二条（节选）　农村公路与城市道路共线的，城市道路管理部门应当按照城市道路标准，配套建设市政公用设施。
分句条件义务
-/
def check_d1053381eeca_22 : Branch := ⟨.d, "农村公路与城市道路共线的", "城市道路管理部门", "按照城市道路标准，配套建设市政公用设施", ""⟩
theorem rule_d1053381eeca_22 (e) :
    evaluate check_d1053381eeca_22 e = .opposed ↔ Violated check_d1053381eeca_22 e :=
  conflict_iff _ _
example : tests check_d1053381eeca_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第八条（节选）　地方各级人民政府应当将农村土地承包经营权保护所需工作经费列入财政预算，不得向农民收取。
义务与禁止
-/
def check_39d80c234802_8 : Branch := ⟨.db, "", "地方各级人民政府", "将农村土地承包经营权保护所需工作经费列入财政预算", "向农民收取"⟩
theorem rule_39d80c234802_8 (e) :
    evaluate check_39d80c234802_8 e = .opposed ↔ Violated check_39d80c234802_8 e :=
  conflict_iff _ _
example : tests check_39d80c234802_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十五条（节选）　任何组织和个人不得干涉承包方依法进行正常的生产经营活动，不得强迫承包方种植指定的作物、经营指定的养殖项目或者使用指定的生产资料。
两项禁止
-/
def check_39d80c234802_15 : Branch := ⟨.bb, "", "任何组织和个人", "干涉承包方依法进行正常的生产经营活动", "强迫承包方种植指定的作物、经营指定的养殖项目或者使用指定的生产资料"⟩
theorem rule_39d80c234802_15 (e) :
    evaluate check_39d80c234802_15 e = .opposed ↔ Violated check_39d80c234802_15 e :=
  conflict_iff _ _
example : tests check_39d80c234802_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第二十一条（节选）　承包方将土地经营权流转给本集体经济组织外的单位和个人的，应当在订立流转合同前，采取公示等形式告知本集体经济组织其他成员。
分句条件义务
-/
def check_39d80c234802_21 : Branch := ⟨.d, "承包方将土地经营权流转给本集体经济组织外的单位和个人的", "", "在订立流转合同前，采取公示等形式告知本集体经济组织其他成员", ""⟩
theorem rule_39d80c234802_21 (e) :
    evaluate check_39d80c234802_21 e = .opposed ↔ Violated check_39d80c234802_21 e :=
  conflict_iff _ _
example : tests check_39d80c234802_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十条（节选）　协商、调解、仲裁、诉讼期间，双方当事人不得破坏争议土地的生产条件，不得损毁争议土地上的青苗和附着物。
条件下的两项禁止
-/
def check_39d80c234802_30 : Branch := ⟨.bb, "协商、调解、仲裁、诉讼期间", "双方当事人", "破坏争议土地的生产条件", "损毁争议土地上的青苗和附着物"⟩
theorem rule_39d80c234802_30 (e) :
    evaluate check_39d80c234802_30 e = .opposed ↔ Violated check_39d80c234802_30 e :=
  conflict_iff _ _
example : tests check_39d80c234802_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十一条（节选）　调解达成协议的，应当制作调解书；
分句条件义务
-/
def check_39d80c234802_31 : Branch := ⟨.d, "调解达成协议的", "", "制作调解书", ""⟩
theorem rule_39d80c234802_31 (e) :
    evaluate check_39d80c234802_31 e = .opposed ↔ Violated check_39d80c234802_31 e :=
  conflict_iff _ _
example : tests check_39d80c234802_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第七条（节选）　有关部门编制土地整治、农田建设、生态环境保护等规划涉及农村水利的，应当与农村水利专项规划相衔接，并征求本级人民政府水行政主管部门的意见。
条件下的两项义务
-/
def check_f9e081984c0b_7 : Branch := ⟨.dd, "有关部门编制土地整治、农田建设、生态环境保护等规划涉及农村水利的", "", "与农村水利专项规划相衔接", "征求本级人民政府水行政主管部门的意见"⟩
theorem rule_f9e081984c0b_7 (e) :
    evaluate check_f9e081984c0b_7 e = .opposed ↔ Violated check_f9e081984c0b_7 e :=
  conflict_iff _ _
example : tests check_f9e081984c0b_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十七条（节选）　农村供水价格低于工程运行成本的，县（市、区）人民政府应当通过财政补贴等方式，支持和保证农村供水工程持续运行。
分句条件义务
-/
def check_f9e081984c0b_37 : Branch := ⟨.d, "农村供水价格低于工程运行成本的", "县（市、区）人民政府", "通过财政补贴等方式，支持和保证农村供水工程持续运行", ""⟩
theorem rule_f9e081984c0b_37 (e) :
    evaluate check_f9e081984c0b_37 e = .opposed ↔ Violated check_f9e081984c0b_37 e :=
  conflict_iff _ _
example : tests check_f9e081984c0b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十条（节选）　不作为应急备用水源地的，应当按照有关规定予以核销。
分句条件义务
-/
def check_f9e081984c0b_40 : Branch := ⟨.d, "不作为应急备用水源地的", "", "按照有关规定予以核销", ""⟩
theorem rule_f9e081984c0b_40 (e) :
    evaluate check_f9e081984c0b_40 e = .opposed ↔ Violated check_f9e081984c0b_40 e :=
  conflict_iff _ _
example : tests check_f9e081984c0b_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十四条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_b6c8d2f959a6_14 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_b6c8d2f959a6_14 (e) :
    evaluate check_b6c8d2f959a6_14 e = .opposed ↔ Violated check_b6c8d2f959a6_14 e :=
  conflict_iff _ _
example : tests check_b6c8d2f959a6_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第五十一条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门听取有关群体和组织的意见。
分句条件义务
-/
def check_b6c8d2f959a6_51 : Branch := ⟨.d, "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的", "", "专门听取有关群体和组织的意见", ""⟩
theorem rule_b6c8d2f959a6_51 (e) :
    evaluate check_b6c8d2f959a6_51 e = .opposed ↔ Violated check_b6c8d2f959a6_51 e :=
  conflict_iff _ _
example : tests check_b6c8d2f959a6_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第四条（节选）　用人单位应当保障劳动者的人格尊严、安全健康和获取劳动报酬、参与民主管理等权利，不得通过制定规章制度免除用人单位责任、加重劳动者责任、排除劳动者合法权利。
义务与禁止
-/
def check_8878110c6bcf_4 : Branch := ⟨.db, "", "用人单位", "保障劳动者的人格尊严、安全健康和获取劳动报酬、参与民主管理等权利", "通过制定规章制度免除用人单位责任、加重劳动者责任、排除劳动者合法权利"⟩
theorem rule_8878110c6bcf_4 (e) :
    evaluate check_8878110c6bcf_4 e = .opposed ↔ Violated check_8878110c6bcf_4 e :=
  conflict_iff _ _
example : tests check_8878110c6bcf_4 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第二十三条（节选）　用人单位安排劳动者从事高温天气作业和高温作业的，应当采取防暑降温措施，并按照国家和省的规定向劳动者支付高温津贴、岗位津贴。
条件下的两项义务
-/
def check_8878110c6bcf_23 : Branch := ⟨.dd, "用人单位安排劳动者从事高温天气作业和高温作业的", "", "采取防暑降温措施", "按照国家和省的规定向劳动者支付高温津贴、岗位津贴"⟩
theorem rule_8878110c6bcf_23 (e) :
    evaluate check_8878110c6bcf_23 e = .opposed ↔ Violated check_8878110c6bcf_23 e :=
  conflict_iff _ _
example : tests check_8878110c6bcf_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十七条（节选）　实习报酬低于当地最低工资标准的，应当支付其差额部分；
分句条件义务
-/
def check_8878110c6bcf_57 : Branch := ⟨.d, "实习报酬低于当地最低工资标准的", "", "支付其差额部分", ""⟩
theorem rule_8878110c6bcf_57 (e) :
    evaluate check_8878110c6bcf_57 e = .opposed ↔ Violated check_8878110c6bcf_57 e :=
  conflict_iff _ _
example : tests check_8878110c6bcf_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第五十八条（节选）　组织实习的学校未尽到管理职责的，应当承担补充赔偿责任。
分句条件义务
-/
def check_8878110c6bcf_58 : Branch := ⟨.d, "组织实习的学校未尽到管理职责的", "", "承担补充赔偿责任", ""⟩
theorem rule_8878110c6bcf_58 (e) :
    evaluate check_8878110c6bcf_58 e = .opposed ↔ Violated check_8878110c6bcf_58 e :=
  conflict_iff _ _
example : tests check_8878110c6bcf_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第十条（节选）　参保人员不得重复参加基本医疗保险，不得重复享受基本医疗保险待遇。
两项禁止
-/
def check_270edf5e71bd_10 : Branch := ⟨.bb, "", "参保人员", "重复参加基本医疗保险", "重复享受基本医疗保险待遇"⟩
theorem rule_270edf5e71bd_10 (e) :
    evaluate check_270edf5e71bd_10 e = .opposed ↔ Violated check_270edf5e71bd_10 e :=
  conflict_iff _ _
example : tests check_270edf5e71bd_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第十四条（节选）　不宜向患者说明的，应当向患者的近亲属说明，并取得其明确同意；
条件下的两项义务
-/
def check_140d761491b5_14 : Branch := ⟨.dd, "不宜向患者说明的", "", "向患者的近亲属说明", "取得其明确同意"⟩
theorem rule_140d761491b5_14 (e) :
    evaluate check_140d761491b5_14 e = .opposed ↔ Violated check_140d761491b5_14 e :=
  conflict_iff _ _
example : tests check_140d761491b5_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第二十二条（节选）　医疗质量管理部门或者专（兼）职人员接到报告后，应当立即进行调查、核实，并将有关情况如实向医疗机构负责人报告。
条件下的两项义务
-/
def check_140d761491b5_22 : Branch := ⟨.dd, "医疗质量管理部门或者专（兼）职人员接到报告后", "", "立即进行调查、核实", "将有关情况如实向医疗机构负责人报告"⟩
theorem rule_140d761491b5_22 (e) :
    evaluate check_140d761491b5_22 e = .opposed ↔ Violated check_140d761491b5_22 e :=
  conflict_iff _ _
example : tests check_140d761491b5_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十五条（节选）　受赠人接受捐赠后，应当向捐赠人出具合法、有效的收据，并将捐赠财产登记造册。
条件下的两项义务
-/
def check_920ea95cbe14_15 : Branch := ⟨.dd, "受赠人接受捐赠后", "", "向捐赠人出具合法、有效的收据", "将捐赠财产登记造册"⟩
theorem rule_920ea95cbe14_15 (e) :
    evaluate check_920ea95cbe14_15 e = .opposed ↔ Violated check_920ea95cbe14_15 e :=
  conflict_iff _ _
example : tests check_920ea95cbe14_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十九条（节选）　捐赠人要求塑像纪念的，应当按照国家有关规定报经批准。
分句条件义务
-/
def check_920ea95cbe14_19 : Branch := ⟨.d, "捐赠人要求塑像纪念的", "", "按照国家有关规定报经批准", ""⟩
theorem rule_920ea95cbe14_19 (e) :
    evaluate check_920ea95cbe14_19 e = .opposed ↔ Violated check_920ea95cbe14_19 e :=
  conflict_iff _ _
example : tests check_920ea95cbe14_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十四条（节选）　历史文化名城、名镇和历史文化保护区经核准公布后，其所在地县级以上人民政府应当在一年内组织编制完成历史文化名城、名镇和历史文化保护区保护规划，作为城镇总体规划的重要组成部分。
分句条件义务
-/
def check_2890a8c09f0c_14 : Branch := ⟨.d, "历史文化名城、名镇和历史文化保护区经核准公布后", "其所在地县级以上人民政府", "在一年内组织编制完成历史文化名城、名镇和历史文化保护区保护规划，作为城镇总体规划的重要组成部分", ""⟩
theorem rule_2890a8c09f0c_14 (e) :
    evaluate check_2890a8c09f0c_14 e = .opposed ↔ Violated check_2890a8c09f0c_14 e :=
  conflict_iff _ _
example : tests check_2890a8c09f0c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十九条（节选）　编制城镇总体规划时，应当同步编制专门的历史文化名城、名镇保护规划；
分句条件义务
-/
def check_2890a8c09f0c_19 : Branch := ⟨.d, "编制城镇总体规划时", "", "同步编制专门的历史文化名城、名镇保护规划", ""⟩
theorem rule_2890a8c09f0c_19 (e) :
    evaluate check_2890a8c09f0c_19 e = .opposed ↔ Violated check_2890a8c09f0c_19 e :=
  conflict_iff _ _
example : tests check_2890a8c09f0c_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第二十六条（节选）　对保护规划确定保护的建筑物、构筑物及其他设施进行维修的，应当保持其原状风貌，不得任意改建、扩建。
条件下的义务与禁止
-/
def check_2890a8c09f0c_26 : Branch := ⟨.db, "对保护规划确定保护的建筑物、构筑物及其他设施进行维修的", "", "保持其原状风貌", "任意改建、扩建"⟩
theorem rule_2890a8c09f0c_26 (e) :
    evaluate check_2890a8c09f0c_26 e = .opposed ↔ Violated check_2890a8c09f0c_26 e :=
  conflict_iff _ _
example : tests check_2890a8c09f0c_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十三条（节选）　未列入目录清单的，不得编制。
分句条件禁止
-/
def check_e55bd150b552_13 : Branch := ⟨.b, "未列入目录清单的", "", "编制", ""⟩
theorem rule_e55bd150b552_13 (e) :
    evaluate check_e55bd150b552_13 e = .opposed ↔ Violated check_e55bd150b552_13 e :=
  conflict_iff _ _
example : tests check_e55bd150b552_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第十五条（节选）　可能对社会稳定、公共安全等造成不利影响的，应当进行风险评估。
分句条件义务
-/
def check_e55bd150b552_15 : Branch := ⟨.d, "可能对社会稳定、公共安全等造成不利影响的", "", "进行风险评估", ""⟩
theorem rule_e55bd150b552_15 (e) :
    evaluate check_e55bd150b552_15 e = .opposed ↔ Violated check_e55bd150b552_15 e :=
  conflict_iff _ _
example : tests check_e55bd150b552_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第九条（节选）　未经登记的，不得从事司法鉴定业务。
分句条件禁止
-/
def check_8fa0cd95c18d_9 : Branch := ⟨.b, "未经登记的", "", "从事司法鉴定业务", ""⟩
theorem rule_8fa0cd95c18d_9 (e) :
    evaluate check_8fa0cd95c18d_9 e = .opposed ↔ Violated check_8fa0cd95c18d_9 e :=
  conflict_iff _ _
example : tests check_8fa0cd95c18d_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十条（节选）　委托鉴定事项不明确、材料不充分或者有缺陷可能影响鉴定的，应当书面要求委托人确认和补充；
分句条件义务
-/
def check_8fa0cd95c18d_20 : Branch := ⟨.d, "委托鉴定事项不明确、材料不充分或者有缺陷可能影响鉴定的", "", "书面要求委托人确认和补充", ""⟩
theorem rule_8fa0cd95c18d_20 (e) :
    evaluate check_8fa0cd95c18d_20 e = .opposed ↔ Violated check_8fa0cd95c18d_20 e :=
  conflict_iff _ _
example : tests check_8fa0cd95c18d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第三十二条（节选）　鉴定机构完成鉴定后，应当出具司法鉴定意见书，并载明鉴定的依据、过程、方法。
条件下的两项义务
-/
def check_8fa0cd95c18d_32 : Branch := ⟨.dd, "鉴定机构完成鉴定后", "", "出具司法鉴定意见书", "载明鉴定的依据、过程、方法"⟩
theorem rule_8fa0cd95c18d_32 (e) :
    evaluate check_8fa0cd95c18d_32 e = .opposed ↔ Violated check_8fa0cd95c18d_32 e :=
  conflict_iff _ _
example : tests check_8fa0cd95c18d_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40
原文节选
第十八条（节选）　主任会议对被提请任免人员有不同意见的，有关机关应当作进一步考察、研究，并向主任会议作出说明。
条件下的两项义务
-/
def check_b945cfbd49e3_18 : Branch := ⟨.dd, "主任会议对被提请任免人员有不同意见的", "有关机关", "作进一步考察、研究", "向主任会议作出说明"⟩
theorem rule_b945cfbd49e3_18 (e) :
    evaluate check_b945cfbd49e3_18 e = .opposed ↔ Violated check_b945cfbd49e3_18 e :=
  conflict_iff _ _
example : tests check_b945cfbd49e3_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第二十条（节选）　认为没有必要重新审查的，应当告知审查建议提出人，并说明理由。
条件下的两项义务
-/
def check_9e5d8d8cfb92_20 : Branch := ⟨.dd, "认为没有必要重新审查的", "", "告知审查建议提出人", "说明理由"⟩
theorem rule_9e5d8d8cfb92_20 (e) :
    evaluate check_9e5d8d8cfb92_20 e = .opposed ↔ Violated check_9e5d8d8cfb92_20 e :=
  conflict_iff _ _
example : tests check_9e5d8d8cfb92_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十三条（节选）　根据审查建议进行的审查工作结束后，备案审查工作机构应当将审查结果书面或者口头反馈审查建议提出人；
分句条件义务
-/
def check_9e5d8d8cfb92_43 : Branch := ⟨.d, "根据审查建议进行的审查工作结束后", "备案审查工作机构", "将审查结果书面或者口头反馈审查建议提出人", ""⟩
theorem rule_9e5d8d8cfb92_43 (e) :
    evaluate check_9e5d8d8cfb92_43 e = .opposed ↔ Violated check_9e5d8d8cfb92_43 e :=
  conflict_iff _ _
example : tests check_9e5d8d8cfb92_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639
原文节选
第四十四条（节选）　审查终止后，备案审查工作机构、相关委员会应当按照档案管理规定及时整理备案审查工作中的有关材料，送人民代表大会常务委员会办公厅（室）存档。
分句条件义务
-/
def check_9e5d8d8cfb92_44 : Branch := ⟨.d, "审查终止后", "备案审查工作机构、相关委员会", "按照档案管理规定及时整理备案审查工作中的有关材料，送人民代表大会常务委员会办公厅（室）存档", ""⟩
theorem rule_9e5d8d8cfb92_44 (e) :
    evaluate check_9e5d8d8cfb92_44 e = .opposed ↔ Violated check_9e5d8d8cfb92_44 e :=
  conflict_iff _ _
example : tests check_9e5d8d8cfb92_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十四条（节选）　任何单位和个人不得接受未依法取得行政许可或者未依法报送有关信息的省外转入固体废物，不得为擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧省外转入固体废物提供帮助或者便利条件。
两项禁止
-/
def check_b3896a6eb331_14 : Branch := ⟨.bb, "", "任何单位和个人", "接受未依法取得行政许可或者未依法报送有关信息的省外转入固体废物", "为擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧省外转入固体废物提供帮助或者便利条件"⟩
theorem rule_b3896a6eb331_14 (e) :
    evaluate check_b3896a6eb331_14 e = .opposed ↔ Violated check_b3896a6eb331_14 e :=
  conflict_iff _ _
example : tests check_b3896a6eb331_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三十二条（节选）　拒不改正的，应当报告环境卫生主管部门。
分句条件义务
-/
def check_b3896a6eb331_32 : Branch := ⟨.d, "拒不改正的", "", "报告环境卫生主管部门", ""⟩
theorem rule_b3896a6eb331_32 (e) :
    evaluate check_b3896a6eb331_32 e = .opposed ↔ Violated check_b3896a6eb331_32 e :=
  conflict_iff _ _
example : tests check_b3896a6eb331_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第七十二条（节选）　运输危险废物的，应当采取防止污染环境的措施，并遵守国家有关危险货物运输管理的规定。
条件下的两项义务
-/
def check_b3896a6eb331_72 : Branch := ⟨.dd, "运输危险废物的", "", "采取防止污染环境的措施", "遵守国家有关危险货物运输管理的规定"⟩
theorem rule_b3896a6eb331_72 (e) :
    evaluate check_b3896a6eb331_72 e = .opposed ↔ Violated check_b3896a6eb331_72 e :=
  conflict_iff _ _
example : tests check_b3896a6eb331_72 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第三十一条（节选）　被命名为国防教育基地的，应当向社会免费开放。
分句条件义务
-/
def check_3954124550da_31 : Branch := ⟨.d, "被命名为国防教育基地的", "", "向社会免费开放", ""⟩
theorem rule_3954124550da_31 (e) :
    evaluate check_3954124550da_31 e = .opposed ↔ Violated check_3954124550da_31 e :=
  conflict_iff _ _
example : tests check_3954124550da_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第六条（节选）　地方各级人民政府应当支持、配合国家土地督察工作，不得拒绝、阻碍自然资源督察机构依法履行职责。
义务与禁止
-/
def check_9ab3ca9b6267_6 : Branch := ⟨.db, "", "地方各级人民政府", "支持、配合国家土地督察工作", "拒绝、阻碍自然资源督察机构依法履行职责"⟩
theorem rule_9ab3ca9b6267_6 (e) :
    evaluate check_9ab3ca9b6267_6 e = .opposed ↔ Violated check_9ab3ca9b6267_6 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十二条（节选）　经依法批准占用永久基本农田的，应当按照永久基本农田数量不减少、质量不降低的要求进行补划，并按照法定程序修改相应的国土空间规划；
条件下的两项义务
-/
def check_9ab3ca9b6267_22 : Branch := ⟨.dd, "经依法批准占用永久基本农田的", "", "按照永久基本农田数量不减少、质量不降低的要求进行补划", "按照法定程序修改相应的国土空间规划"⟩
theorem rule_9ab3ca9b6267_22 (e) :
    evaluate check_9ab3ca9b6267_22 e = .opposed ↔ Violated check_9ab3ca9b6267_22 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十七条（节选）　没有条件复垦或者复垦不符合要求的，应当依法缴纳土地复垦费，专项用于土地复垦。
分句条件义务
-/
def check_9ab3ca9b6267_27 : Branch := ⟨.d, "没有条件复垦或者复垦不符合要求的", "", "依法缴纳土地复垦费，专项用于土地复垦", ""⟩
theorem rule_9ab3ca9b6267_27 (e) :
    evaluate check_9ab3ca9b6267_27 e = .opposed ↔ Violated check_9ab3ca9b6267_27 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十二条（节选）　涉及农用地转为建设用地的，应当依法办理转用审批手续；
分句条件义务
-/
def check_9ab3ca9b6267_32 : Branch := ⟨.d, "涉及农用地转为建设用地的", "", "依法办理转用审批手续", ""⟩
theorem rule_9ab3ca9b6267_32 (e) :
    evaluate check_9ab3ca9b6267_32 e = .opposed ↔ Violated check_9ab3ca9b6267_32 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十三条（节选）　征收依法取得的集体经营性建设用地的，应当按照同地同权的要求，采用宗地地价评估的方式确定补偿标准。
分句条件义务
-/
def check_9ab3ca9b6267_43 : Branch := ⟨.d, "征收依法取得的集体经营性建设用地的", "", "按照同地同权的要求，采用宗地地价评估的方式确定补偿标准", ""⟩
theorem rule_9ab3ca9b6267_43 (e) :
    evaluate check_9ab3ca9b6267_43 e = .opposed ↔ Violated check_9ab3ca9b6267_43 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十四条（节选）　依法确定的原宅基地面积超过重新安排宅基地面积的，应当对超过的部分给予合理补偿。
分句条件义务
-/
def check_9ab3ca9b6267_44 : Branch := ⟨.d, "依法确定的原宅基地面积超过重新安排宅基地面积的", "", "对超过的部分给予合理补偿", ""⟩
theorem rule_9ab3ca9b6267_44 (e) :
    evaluate check_9ab3ca9b6267_44 e = .opposed ↔ Violated check_9ab3ca9b6267_44 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五十五条（节选）　以划拨方式取得的国有土地使用权需要出租的，应当按照有关规定申报并缴纳租金中所含土地收益，纳入土地出让收入管理。
分句条件义务
-/
def check_9ab3ca9b6267_55 : Branch := ⟨.d, "以划拨方式取得的国有土地使用权需要出租的", "", "按照有关规定申报并缴纳租金中所含土地收益，纳入土地出让收入管理", ""⟩
theorem rule_9ab3ca9b6267_55 (e) :
    evaluate check_9ab3ca9b6267_55 e = .opposed ↔ Violated check_9ab3ca9b6267_55 e :=
  conflict_iff _ _
example : tests check_9ab3ca9b6267_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十一条（节选）　县级以上地方人民政府应当依法将符合条件的优先保护类耕地划为永久基本农田，不得将列入严格管控类且未治理恢复的耕地划为永久基本农田。
义务与禁止
-/
def check_0a2b1f5bf235_41 : Branch := ⟨.db, "", "县级以上地方人民政府", "依法将符合条件的优先保护类耕地划为永久基本农田", "将列入严格管控类且未治理恢复的耕地划为永久基本农田"⟩
theorem rule_0a2b1f5bf235_41 (e) :
    evaluate check_0a2b1f5bf235_41 e = .opposed ↔ Violated check_0a2b1f5bf235_41 e :=
  conflict_iff _ _
example : tests check_0a2b1f5bf235_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第十八条（节选）　单位和个人取用地下水水量达到省水行政主管部门规定的取水规模以上的，应当安装在线计量设施，并将计量数据实时传输到有管理权限的水行政主管部门。
条件下的两项义务
-/
def check_3aa230e66e8c_18 : Branch := ⟨.dd, "单位和个人取用地下水水量达到省水行政主管部门规定的取水规模以上的", "", "安装在线计量设施", "将计量数据实时传输到有管理权限的水行政主管部门"⟩
theorem rule_3aa230e66e8c_18 (e) :
    evaluate check_3aa230e66e8c_18 e = .opposed ↔ Violated check_3aa230e66e8c_18 e :=
  conflict_iff _ _
example : tests check_3aa230e66e8c_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第二十条（节选）　取用地下水的单位和个人应当按照取水许可证载明的事项取用地下水，不得擅自增加取水量、变更取水用途和取水地点等。
义务与禁止
-/
def check_3aa230e66e8c_20 : Branch := ⟨.db, "", "取用地下水的单位和个人", "按照取水许可证载明的事项取用地下水", "擅自增加取水量、变更取水用途和取水地点等"⟩
theorem rule_3aa230e66e8c_20 (e) :
    evaluate check_3aa230e66e8c_20 e = .opposed ↔ Violated check_3aa230e66e8c_20 e :=
  conflict_iff _ _
example : tests check_3aa230e66e8c_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第二十一条（节选）　开采地热水、矿泉水的，应当依照法律、法规和国家、省有关规定缴纳资源税。
分句条件义务
-/
def check_3aa230e66e8c_21 : Branch := ⟨.d, "开采地热水、矿泉水的", "", "依照法律、法规和国家、省有关规定缴纳资源税", ""⟩
theorem rule_3aa230e66e8c_21 (e) :
    evaluate check_3aa230e66e8c_21 e = .opposed ↔ Violated check_3aa230e66e8c_21 e :=
  conflict_iff _ _
example : tests check_3aa230e66e8c_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第三十八条（节选）　已经造成地下水串层污染的，应当按照封填井技术标准限期回填串层开采井，并对造成的地下水污染进行修复和治理。
条件下的两项义务
-/
def check_3aa230e66e8c_38 : Branch := ⟨.dd, "已经造成地下水串层污染的", "", "按照封填井技术标准限期回填串层开采井", "对造成的地下水污染进行修复和治理"⟩
theorem rule_3aa230e66e8c_38 (e) :
    evaluate check_3aa230e66e8c_38 e = .opposed ↔ Violated check_3aa230e66e8c_38 e :=
  conflict_iff _ _
example : tests check_3aa230e66e8c_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十六条（节选）　达到省水行政主管部门依法规定的取水规模以上的，建设单位应当安装取水和回灌在线计量设施，并将计量数据实时传输到有管理权限的水行政主管部门。
条件下的两项义务
-/
def check_3aa230e66e8c_46 : Branch := ⟨.dd, "达到省水行政主管部门依法规定的取水规模以上的", "建设单位", "安装取水和回灌在线计量设施", "将计量数据实时传输到有管理权限的水行政主管部门"⟩
theorem rule_3aa230e66e8c_46 (e) :
    evaluate check_3aa230e66e8c_46 e = .opposed ↔ Violated check_3aa230e66e8c_46 e :=
  conflict_iff _ _
example : tests check_3aa230e66e8c_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第七条（节选）　地名方案因国土空间规划修改、自然变化等原因影响实施的，应当及时修改，并按照规定提请批准。
条件下的两项义务
-/
def check_fb58d434371f_7 : Branch := ⟨.dd, "地名方案因国土空间规划修改、自然变化等原因影响实施的", "", "及时修改", "按照规定提请批准"⟩
theorem rule_fb58d434371f_7 (e) :
    evaluate check_fb58d434371f_7 e = .opposed ↔ Violated check_fb58d434371f_7 e :=
  conflict_iff _ _
example : tests check_fb58d434371f_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58
原文节选
第十二条（节选）　地名方案未涉及的，建设单位或者有关部门应当在编制规划、申请立项时提出预命名方案，并征求民政部门意见。
条件下的两项义务
-/
def check_fb58d434371f_12 : Branch := ⟨.dd, "地名方案未涉及的", "建设单位或者有关部门", "在编制规划、申请立项时提出预命名方案", "征求民政部门意见"⟩
theorem rule_fb58d434371f_12 (e) :
    evaluate check_fb58d434371f_12 e = .opposed ↔ Violated check_fb58d434371f_12 e :=
  conflict_iff _ _
example : tests check_fb58d434371f_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第十四条（节选）　地方志工作机构应当指定专职人员负责保管在地方志编纂过程中收集到的各类资料以及形成的地方志文稿，不得损毁；
义务与禁止
-/
def check_d1b8ff1eb0d5_14 : Branch := ⟨.db, "", "地方志工作机构", "指定专职人员负责保管在地方志编纂过程中收集到的各类资料以及形成的地方志文稿", "损毁"⟩
theorem rule_d1b8ff1eb0d5_14 (e) :
    evaluate check_d1b8ff1eb0d5_14 e = .opposed ↔ Violated check_d1b8ff1eb0d5_14 e :=
  conflict_iff _ _
example : tests check_d1b8ff1eb0d5_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第二十一条（节选）　地方金融组织解散或者被宣告破产的，应当依法成立清算组进行清算，并对未到期债务以及相关责任的承担作出安排。
条件下的两项义务
-/
def check_76758f2bcbd7_21 : Branch := ⟨.dd, "地方金融组织解散或者被宣告破产的", "", "依法成立清算组进行清算", "对未到期债务以及相关责任的承担作出安排"⟩
theorem rule_76758f2bcbd7_21 (e) :
    evaluate check_76758f2bcbd7_21 e = .opposed ↔ Violated check_76758f2bcbd7_21 e :=
  conflict_iff _ _
example : tests check_76758f2bcbd7_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十一条（节选）　地方金融监督管理部门发现其涉嫌违法违规的，应当依法处理，并及时向注册地地方金融监督管理部门通报。
条件下的两项义务
-/
def check_76758f2bcbd7_31 : Branch := ⟨.dd, "地方金融监督管理部门发现其涉嫌违法违规的", "", "依法处理", "及时向注册地地方金融监督管理部门通报"⟩
theorem rule_76758f2bcbd7_31 (e) :
    evaluate check_76758f2bcbd7_31 e = .opposed ↔ Violated check_76758f2bcbd7_31 e :=
  conflict_iff _ _
example : tests check_76758f2bcbd7_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十条（节选）　在经营活动中发现金融消费者可能涉及非法金融活动的，应当依法履行风险提示义务。
分句条件义务
-/
def check_76758f2bcbd7_40 : Branch := ⟨.d, "在经营活动中发现金融消费者可能涉及非法金融活动的", "", "依法履行风险提示义务", ""⟩
theorem rule_76758f2bcbd7_40 (e) :
    evaluate check_76758f2bcbd7_40 e = .opposed ↔ Violated check_76758f2bcbd7_40 e :=
  conflict_iff _ _
example : tests check_76758f2bcbd7_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十六条（节选）　发现涉嫌犯罪的，应当按照规定组织、协调有关部门做好行政执法与刑事司法衔接等工作。
分句条件义务
-/
def check_76758f2bcbd7_46 : Branch := ⟨.d, "发现涉嫌犯罪的", "", "按照规定组织、协调有关部门做好行政执法与刑事司法衔接等工作", ""⟩
theorem rule_76758f2bcbd7_46 (e) :
    evaluate check_76758f2bcbd7_46 e = .opposed ↔ Violated check_76758f2bcbd7_46 e :=
  conflict_iff _ _
example : tests check_76758f2bcbd7_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十三条（节选）　需要改变城市、镇总体规划的强制性内容的，应当先按照程序修改城市、镇总体规划。
分句条件义务
-/
def check_29cc7912d1b1_13 : Branch := ⟨.d, "需要改变城市、镇总体规划的强制性内容的", "", "先按照程序修改城市、镇总体规划", ""⟩
theorem rule_29cc7912d1b1_13 (e) :
    evaluate check_29cc7912d1b1_13 e = .opposed ↔ Violated check_29cc7912d1b1_13 e :=
  conflict_iff _ _
example : tests check_29cc7912d1b1_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第十八条（节选）　省外的城乡规划编制单位在本省行政区域内承担城市总体规划编制任务的，应当向省城乡规划主管部门备案；
分句条件义务
-/
def check_29cc7912d1b1_18 : Branch := ⟨.d, "省外的城乡规划编制单位在本省行政区域内承担城市总体规划编制任务的", "", "向省城乡规划主管部门备案", ""⟩
theorem rule_29cc7912d1b1_18 (e) :
    evaluate check_29cc7912d1b1_18 e = .opposed ↔ Violated check_29cc7912d1b1_18 e :=
  conflict_iff _ _
example : tests check_29cc7912d1b1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第三十条（节选）　任何单位和个人不得开挖建筑底层地面，不得擅自改变经规划审批确定的地下空间的使用功能、层数和面积；
两项禁止
-/
def check_29cc7912d1b1_30 : Branch := ⟨.bb, "", "任何单位和个人", "开挖建筑底层地面", "擅自改变经规划审批确定的地下空间的使用功能、层数和面积"⟩
theorem rule_29cc7912d1b1_30 (e) :
    evaluate check_29cc7912d1b1_30 e = .opposed ↔ Violated check_29cc7912d1b1_30 e :=
  conflict_iff _ _
example : tests check_29cc7912d1b1_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第三十五条（节选）　城市、县城乡规划主管部门在核发建设用地规划许可证时，不得改变国有土地使用权出让合同中的规划条件；
分句条件禁止
-/
def check_29cc7912d1b1_35 : Branch := ⟨.b, "城市、县城乡规划主管部门在核发建设用地规划许可证时", "", "改变国有土地使用权出让合同中的规划条件", ""⟩
theorem rule_29cc7912d1b1_35 (e) :
    evaluate check_29cc7912d1b1_35 e = .opposed ↔ Violated check_29cc7912d1b1_35 e :=
  conflict_iff _ _
example : tests check_29cc7912d1b1_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第三十八条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向城乡规划主管部门申请办理建设工程规划许可证；
分句条件义务
-/
def check_29cc7912d1b1_38 : Branch := ⟨.d, "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的", "建设单位或者个人", "向城乡规划主管部门申请办理建设工程规划许可证", ""⟩
theorem rule_29cc7912d1b1_38 (e) :
    evaluate check_29cc7912d1b1_38 e = .opposed ↔ Violated check_29cc7912d1b1_38 e :=
  conflict_iff _ _
example : tests check_29cc7912d1b1_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十六条（节选）　出现污染、破旧、损毁的，所有人或者管理人应当及时清洗、修复、拆除；
分句条件义务
-/
def check_1761c1f1f33c_16 : Branch := ⟨.d, "出现污染、破旧、损毁的", "所有人或者管理人", "及时清洗、修复、拆除", ""⟩
theorem rule_1761c1f1f33c_16 (e) :
    evaluate check_1761c1f1f33c_16 e = .opposed ↔ Violated check_1761c1f1f33c_16 e :=
  conflict_iff _ _
example : tests check_1761c1f1f33c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第十九条（节选）　任何单位和个人不得擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点，不得擅自占用道路在货运车辆上兜售物品。
两项禁止
-/
def check_1761c1f1f33c_19 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用道路、公共广场、人行过街桥、人行地下通道等公共场地摆摊设点", "擅自占用道路在货运车辆上兜售物品"⟩
theorem rule_1761c1f1f33c_19 (e) :
    evaluate check_1761c1f1f33c_19 e = .opposed ↔ Violated check_1761c1f1f33c_19 e :=
  conflict_iff _ _
example : tests check_1761c1f1f33c_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第二十四条（节选）　在户外利用条幅、旗帜、充气装置、实物造型等载体设置标语、宣传品的，应当按照规定的时间、地点和要求设置，并保持整洁、美观。
条件下的两项义务
-/
def check_1761c1f1f33c_24 : Branch := ⟨.dd, "在户外利用条幅、旗帜、充气装置、实物造型等载体设置标语、宣传品的", "", "按照规定的时间、地点和要求设置", "保持整洁、美观"⟩
theorem rule_1761c1f1f33c_24 (e) :
    evaluate check_1761c1f1f33c_24 e = .opposed ↔ Violated check_1761c1f1f33c_24 e :=
  conflict_iff _ _
example : tests check_1761c1f1f33c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十二条（节选）　产生垃圾的单位和个人应当按照规定将生活垃圾、建筑垃圾、园林绿化垃圾分类投放，不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧。
义务与禁止
-/
def check_1761c1f1f33c_42 : Branch := ⟨.db, "", "产生垃圾的单位和个人", "按照规定将生活垃圾、建筑垃圾、园林绿化垃圾分类投放", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧"⟩
theorem rule_1761c1f1f33c_42 (e) :
    evaluate check_1761c1f1f33c_42 e = .opposed ↔ Violated check_1761c1f1f33c_42 e :=
  conflict_iff _ _
example : tests check_1761c1f1f33c_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第十八条（节选）　房地产开发企业向购房人交付商品房时，应当提供住宅质量保证书和住宅使用说明书，并按照国家规定承担保修责任。
条件下的两项义务
-/
def check_6f9de4c4238f_18 : Branch := ⟨.dd, "房地产开发企业向购房人交付商品房时", "", "提供住宅质量保证书和住宅使用说明书", "按照国家规定承担保修责任"⟩
theorem rule_6f9de4c4238f_18 (e) :
    evaluate check_6f9de4c4238f_18 e = .opposed ↔ Violated check_6f9de4c4238f_18 e :=
  conflict_iff _ _
example : tests check_6f9de4c4238f_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第十八条（节选）　因国土空间规划调整需要变更城市绿地的，必须征求城市人民政府建设（园林）行政主管部门的意见，并补偿重建绿地的土地和费用。
条件下的两项义务
-/
def check_bb839f39828d_18 : Branch := ⟨.dd, "因国土空间规划调整需要变更城市绿地的", "", "征求城市人民政府建设（园林）行政主管部门的意见", "补偿重建绿地的土地和费用"⟩
theorem rule_bb839f39828d_18 (e) :
    evaluate check_bb839f39828d_18 e = .opposed ↔ Violated check_bb839f39828d_18 e :=
  conflict_iff _ _
example : tests check_bb839f39828d_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第十八条（节选）　基本农田保护区内的非农业建筑设施需要翻建或新建的，必须按土地利用总体规划逐步迁出，并按基本农田标准的要求做好复垦工作。
条件下的两项义务
-/
def check_34af40edb745_18 : Branch := ⟨.dd, "基本农田保护区内的非农业建筑设施需要翻建或新建的", "", "按土地利用总体规划逐步迁出", "按基本农田标准的要求做好复垦工作"⟩
theorem rule_34af40edb745_18 (e) :
    evaluate check_34af40edb745_18 e = .opposed ↔ Violated check_34af40edb745_18 e :=
  conflict_iff _ _
example : tests check_34af40edb745_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十二条（节选）　重大行政决策可能对大气环境质量造成严重影响的，作出决策的人民政府或者有关部门应当通过论证会、听证会等方式，事先听取社会公众的意见。
分句条件义务
-/
def check_30fd59594ff7_22 : Branch := ⟨.d, "重大行政决策可能对大气环境质量造成严重影响的", "作出决策的人民政府或者有关部门", "通过论证会、听证会等方式，事先听取社会公众的意见", ""⟩
theorem rule_30fd59594ff7_22 (e) :
    evaluate check_30fd59594ff7_22 e = .opposed ↔ Violated check_30fd59594ff7_22 e :=
  conflict_iff _ _
example : tests check_30fd59594ff7_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十七条（节选）　在用非道路移动机械超过规定排放标准的，应当进行维修；
分句条件义务
-/
def check_30fd59594ff7_47 : Branch := ⟨.d, "在用非道路移动机械超过规定排放标准的", "", "进行维修", ""⟩
theorem rule_30fd59594ff7_47 (e) :
    evaluate check_30fd59594ff7_47 e = .opposed ↔ Violated check_30fd59594ff7_47 e :=
  conflict_iff _ _
example : tests check_30fd59594ff7_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十七条（节选）　未经验收或者验收不合格的，不得投入生产或者使用。
分句条件禁止
-/
def check_f5c26ac4078e_17 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "投入生产或者使用", ""⟩
theorem rule_f5c26ac4078e_17 (e) :
    evaluate check_f5c26ac4078e_17 e = .opposed ↔ Violated check_f5c26ac4078e_17 e :=
  conflict_iff _ _
example : tests check_f5c26ac4078e_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十二条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_f5c26ac4078e_22 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_f5c26ac4078e_22 (e) :
    evaluate check_f5c26ac4078e_22 e = .opposed ↔ Violated check_f5c26ac4078e_22 e :=
  conflict_iff _ _
example : tests check_f5c26ac4078e_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第二十七条（节选）　属于危险废物的，应当委托有资质的单位处置。
分句条件义务
-/
def check_f5c26ac4078e_27 : Branch := ⟨.d, "属于危险废物的", "", "委托有资质的单位处置", ""⟩
theorem rule_f5c26ac4078e_27 (e) :
    evaluate check_f5c26ac4078e_27 e = .opposed ↔ Violated check_f5c26ac4078e_27 e :=
  conflict_iff _ _
example : tests check_f5c26ac4078e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十九条（节选）　有关部门发现饮用水水源水质、水量未达到国家规定标准的，应当及时向本级人民政府报告，并及时通知可能受到影响的取水单位。
条件下的两项义务
-/
def check_f5c26ac4078e_49 : Branch := ⟨.dd, "有关部门发现饮用水水源水质、水量未达到国家规定标准的", "", "及时向本级人民政府报告", "及时通知可能受到影响的取水单位"⟩
theorem rule_f5c26ac4078e_49 (e) :
    evaluate check_f5c26ac4078e_49 e = .opposed ↔ Violated check_f5c26ac4078e_49 e :=
  conflict_iff _ _
example : tests check_f5c26ac4078e_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第二十五条（节选）　已经进行的开发利用活动不符合太湖风景名胜区规划要求的，省建设主管部门应当责令其限期改正。
分句条件义务
-/
def check_7cb34833cf75_25 : Branch := ⟨.d, "已经进行的开发利用活动不符合太湖风景名胜区规划要求的", "省建设主管部门", "责令其限期改正", ""⟩
theorem rule_7cb34833cf75_25 (e) :
    evaluate check_7cb34833cf75_25 e = .opposed ↔ Violated check_7cb34833cf75_25 e :=
  conflict_iff _ _
example : tests check_7cb34833cf75_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第十一条（节选）　公安机关发现见义勇为的，应当告知行为人或者其近亲属享有申报确认见义勇为人员的权利；
分句条件义务
-/
def check_2e4bcff4c1f2_11 : Branch := ⟨.d, "公安机关发现见义勇为的", "", "告知行为人或者其近亲属享有申报确认见义勇为人员的权利", ""⟩
theorem rule_2e4bcff4c1f2_11 (e) :
    evaluate check_2e4bcff4c1f2_11 e = .opposed ↔ Violated check_2e4bcff4c1f2_11 e :=
  conflict_iff _ _
example : tests check_2e4bcff4c1f2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十八条（节选）　符合农村五保供养条件的，应当及时纳入农村五保范围。
分句条件义务
-/
def check_2e4bcff4c1f2_28 : Branch := ⟨.d, "符合农村五保供养条件的", "", "及时纳入农村五保范围", ""⟩
theorem rule_2e4bcff4c1f2_28 (e) :
    evaluate check_2e4bcff4c1f2_28 e = .opposed ↔ Violated check_2e4bcff4c1f2_28 e :=
  conflict_iff _ _
example : tests check_2e4bcff4c1f2_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十六条（节选）　医疗机构施行生育手术、特殊检查或者特殊治疗时，应当征得妇女本人同意；
分句条件义务
-/
def check_d09616cdb5f5_16 : Branch := ⟨.d, "医疗机构施行生育手术、特殊检查或者特殊治疗时", "", "征得妇女本人同意", ""⟩
theorem rule_d09616cdb5f5_16 (e) :
    evaluate check_d09616cdb5f5_16 e = .opposed ↔ Violated check_d09616cdb5f5_16 e :=
  conflict_iff _ _
example : tests check_d09616cdb5f5_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十三条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_d09616cdb5f5_53 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_d09616cdb5f5_53 (e) :
    evaluate check_d09616cdb5f5_53 e = .opposed ↔ Violated check_d09616cdb5f5_53 e :=
  conflict_iff _ _
example : tests check_d09616cdb5f5_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第五十五条（节选）　有关部门或者单位接到投诉、举报后，应当及时予以处置。
分句条件义务
-/
def check_d09616cdb5f5_55 : Branch := ⟨.d, "有关部门或者单位接到投诉、举报后", "", "及时予以处置", ""⟩
theorem rule_d09616cdb5f5_55 (e) :
    evaluate check_d09616cdb5f5_55 e = .opposed ↔ Violated check_d09616cdb5f5_55 e :=
  conflict_iff _ _
example : tests check_d09616cdb5f5_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第二十七条（节选）　学校从供餐单位订餐的，应当从取得食品生产经营许可的企业订购，并按照要求对订购的食品进行查验。
条件下的两项义务
-/
def check_13606added3b_27 : Branch := ⟨.dd, "学校从供餐单位订餐的", "", "从取得食品生产经营许可的企业订购", "按照要求对订购的食品进行查验"⟩
theorem rule_13606added3b_27 (e) :
    evaluate check_13606added3b_27 e = .opposed ↔ Violated check_13606added3b_27 e :=
  conflict_iff _ _
example : tests check_13606added3b_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第二十二条（节选）　已经考核合格的，应当按照有关规定进行安全生产知识再培训；
分句条件义务
-/
def check_003a0d56f5bc_22 : Branch := ⟨.d, "已经考核合格的", "", "按照有关规定进行安全生产知识再培训", ""⟩
theorem rule_003a0d56f5bc_22 (e) :
    evaluate check_003a0d56f5bc_22 e = .opposed ↔ Violated check_003a0d56f5bc_22 e :=
  conflict_iff _ _
example : tests check_003a0d56f5bc_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十条（节选）　发生生产安全事故时，应当按照有关规定及时报告属地应急管理部门和有关部门，并通知发包方、出租方。
条件下的两项义务
-/
def check_003a0d56f5bc_30 : Branch := ⟨.dd, "发生生产安全事故时", "", "按照有关规定及时报告属地应急管理部门和有关部门", "通知发包方、出租方"⟩
theorem rule_003a0d56f5bc_30 (e) :
    evaluate check_003a0d56f5bc_30 e = .opposed ↔ Violated check_003a0d56f5bc_30 e :=
  conflict_iff _ _
example : tests check_003a0d56f5bc_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
