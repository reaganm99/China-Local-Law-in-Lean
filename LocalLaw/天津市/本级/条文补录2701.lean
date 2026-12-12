import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十条（节选）　市知识产权主管部门应当按照国家有关规定，对示范区主导产业的知识产权申请提供优先审查通道，
遵照依据核对
-/
def check_3a3560ea55e1_20 : Rule := ⟨"市知识产权主管部门", .source, "按照", "国家有关规定", "对示范区主导产业的知识产权申请提供优先审查通道"⟩
theorem rule_3a3560ea55e1_20 (e : Evidence) :
    review check_3a3560ea55e1_20 e = .met ↔ fulfilled check_3a3560ea55e1_20 e :=
  met_iff check_3a3560ea55e1_20 e
example : tests check_3a3560ea55e1_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第十七条（节选）　市和区人民政府应当按照有关规定，将适宜的中医药服务项目纳入基本公共卫生服务项目统筹实施。
遵照依据核对
-/
def check_fe8bfe3d2452_17 : Rule := ⟨"市和区人民政府", .source, "按照", "有关规定", "将适宜的中医药服务项目纳入基本公共卫生服务项目统筹实施"⟩
theorem rule_fe8bfe3d2452_17 (e : Evidence) :
    review check_fe8bfe3d2452_17 e = .met ↔ fulfilled check_fe8bfe3d2452_17 e :=
  met_iff check_fe8bfe3d2452_17 e
example : tests check_fe8bfe3d2452_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十六条（节选）　有关国家机关、工作机构应当按照各自职责和信息数据共享、开放、利用的需要，参与数据库建设和维护。
遵照依据核对
-/
def check_0c36f6d1d318_46 : Rule := ⟨"有关国家机关、工作机构", .source, "按照", "各自职责和信息数据共享、开放、利用的需要", "参与数据库建设和维护"⟩
theorem rule_0c36f6d1d318_46 (e : Evidence) :
    review check_0c36f6d1d318_46 e = .met ↔ fulfilled check_0c36f6d1d318_46 e :=
  met_iff check_0c36f6d1d318_46 e
example : tests check_0c36f6d1d318_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第十一条（节选）　专门委员会和常务委员会办事机构、工作机构应当通过多种方式加强同代表的联系。
明示途径核对
-/
def check_a6680a482672_11 : Rule := ⟨"专门委员会和常务委员会办事机构、工作机构", .means, "通过", "多种方式", "加强同代表的联系"⟩
theorem rule_a6680a482672_11 (e : Evidence) :
    review check_a6680a482672_11 e = .met ↔ fulfilled check_a6680a482672_11 e :=
  met_iff check_a6680a482672_11 e
example : tests check_a6680a482672_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十六条（节选）　工资集体协商一般应当采用工资集体协商会议形式进行。
明示途径核对
-/
def check_47fa301e08d2_16 : Rule := ⟨"工资集体协商一般", .means, "采用", "工资集体协商会议形式", "进行"⟩
theorem rule_47fa301e08d2_16 (e : Evidence) :
    review check_47fa301e08d2_16 e = .met ↔ fulfilled check_47fa301e08d2_16 e :=
  met_iff check_47fa301e08d2_16 e
example : tests check_47fa301e08d2_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十六条（节选）　市市场监督管理部门按照有关规定编制联合奖惩措施目录，有关部门应当按照联合奖惩目录内容，记录相关信用信息，
遵照依据核对
-/
def check_f1fa9058ea0b_66 : Rule := ⟨"市市场监督管理部门按照有关规定编制联合奖惩措施目录，有关部门", .source, "按照", "联合奖惩目录内容", "记录相关信用信息"⟩
theorem rule_f1fa9058ea0b_66 (e : Evidence) :
    review check_f1fa9058ea0b_66 e = .met ↔ fulfilled check_f1fa9058ea0b_66 e :=
  met_iff check_f1fa9058ea0b_66 e
example : tests check_f1fa9058ea0b_66 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第十一条（节选）　外地人员来本市投资创办符合本市产业指导目录鼓励类的中小企业，市有关部门和区县人民政府应当依照本市有关规定，为其办理户籍、医疗保障、子女就学等事宜。
遵照依据核对
-/
def check_fd08311c2ccb_11 : Rule := ⟨"外地人员来本市投资创办符合本市产业指导目录鼓励类的中小企业，市有关部门和区县人民政府", .source, "依照", "本市有关规定", "为其办理户籍、医疗保障、子女就学等事宜"⟩
theorem rule_fd08311c2ccb_11 (e : Evidence) :
    review check_fd08311c2ccb_11 e = .met ↔ fulfilled check_fd08311c2ccb_11 e :=
  met_iff check_fd08311c2ccb_11 e
example : tests check_fd08311c2ccb_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第十条（节选）　市级政务部门和区人民政府应当依据国家和本市政务数据目录，编制本部门、本地区政务数据目录，
遵照依据核对
-/
def check_2523c83fab3b_10 : Rule := ⟨"市级政务部门和区人民政府", .source, "依据", "国家和本市政务数据目录", "编制本部门、本地区政务数据目录"⟩
theorem rule_2523c83fab3b_10 (e : Evidence) :
    review check_2523c83fab3b_10 e = .met ↔ fulfilled check_2523c83fab3b_10 e :=
  met_iff check_2523c83fab3b_10 e
example : tests check_2523c83fab3b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第十一条（节选）　市和区人民政府及有关部门应当采取措施，围绕关键工艺、工业母机、数字孪生、工业智能等重点领域，
明示途径核对
-/
def check_e318fffd971c_11 : Rule := ⟨"市和区人民政府及有关部门", .means, "采取", "措施", "围绕关键工艺、工业母机、数字孪生、工业智能等重点领域"⟩
theorem rule_e318fffd971c_11 (e : Evidence) :
    review check_e318fffd971c_11 e = .met ↔ fulfilled check_e318fffd971c_11 e :=
  met_iff check_e318fffd971c_11 e
example : tests check_e318fffd971c_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第二十条（节选）　新建、改建、扩建道路，应当按照智能化路侧基础设施建设要求，为智能化路侧基础设施建设预留空间。
遵照依据核对
-/
def check_2deb94a4c7e5_20 : Rule := ⟨"新建、改建、扩建道路，", .source, "按照", "智能化路侧基础设施建设要求", "为智能化路侧基础设施建设预留空间"⟩
theorem rule_2deb94a4c7e5_20 (e : Evidence) :
    review check_2deb94a4c7e5_20 e = .met ↔ fulfilled check_2deb94a4c7e5_20 e :=
  met_iff check_2deb94a4c7e5_20 e
example : tests check_2deb94a4c7e5_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进海水淡化产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e6c008bee6910
原文节选
第十二条（节选）　市和相关区人民政府及有关部门应当采取措施，鼓励推广使用先进的海水淡化技术和装备，
明示途径核对
-/
def check_7dd19bbaff8f_12 : Rule := ⟨"市和相关区人民政府及有关部门", .means, "采取", "措施", "鼓励推广使用先进的海水淡化技术和装备"⟩
theorem rule_7dd19bbaff8f_12 (e : Evidence) :
    review check_7dd19bbaff8f_12 e = .met ↔ fulfilled check_7dd19bbaff8f_12 e :=
  met_iff check_7dd19bbaff8f_12 e
example : tests check_7dd19bbaff8f_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十五条（节选）　农业农村部门应当按照实施乡村振兴战略的要求，提升农民精神风貌，
遵照依据核对
-/
def check_11b3d906f18f_15 : Rule := ⟨"农业农村部门", .source, "按照", "实施乡村振兴战略的要求", "提升农民精神风貌"⟩
theorem rule_11b3d906f18f_15 (e : Evidence) :
    review check_11b3d906f18f_15 e = .met ↔ fulfilled check_11b3d906f18f_15 e :=
  met_iff check_11b3d906f18f_15 e
example : tests check_11b3d906f18f_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十七条（节选）　监狱、看守所、戒毒场所和社区矫正机构应当结合各自条件和实际情况，为服刑人员、羁押人员、戒毒人员和社区矫正对象制定阅读计划，
结合情形核对
-/
def check_9bfd96fc31c7_27 : Rule := ⟨"监狱、看守所、戒毒场所和社区矫正机构", .circumstance, "结合", "各自条件和实际情况", "为服刑人员、羁押人员、戒毒人员和社区矫正对象制定阅读计划"⟩
theorem rule_9bfd96fc31c7_27 (e : Evidence) :
    review check_9bfd96fc31c7_27 e = .met ↔ fulfilled check_9bfd96fc31c7_27 e :=
  met_iff check_9bfd96fc31c7_27 e
example : tests check_9bfd96fc31c7_27 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十七条（节选）　市和区人民政府应当根据本市基本公共文化服务实施标准，将公共文化服务所需经费纳入本级财政预算，
遵照依据核对
-/
def check_41fc1e2ce7db_37 : Rule := ⟨"市和区人民政府", .source, "根据", "本市基本公共文化服务实施标准", "将公共文化服务所需经费纳入本级财政预算"⟩
theorem rule_41fc1e2ce7db_37 (e : Evidence) :
    review check_41fc1e2ce7db_37 e = .met ↔ fulfilled check_41fc1e2ce7db_37 e :=
  met_iff check_41fc1e2ce7db_37 e
example : tests check_41fc1e2ce7db_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十八条（节选）　历史名园周边新建建筑的高度、形式、体量、色彩应当与历史名园景观相协调。
协调关系核对
-/
def check_f36e820925ef_18 : Rule := ⟨"历史名园周边新建建筑的高度、形式、体量、色彩", .relation, "与", "历史名园景观", "相协调"⟩
theorem rule_f36e820925ef_18 (e : Evidence) :
    review check_f36e820925ef_18 e = .met ↔ fulfilled check_f36e820925ef_18 e :=
  met_iff check_f36e820925ef_18 e
example : tests check_f36e820925ef_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三条（节选）　本市养老服务发展应当与经济社会发展水平相适应，
适应关系核对
-/
def check_c1f051990a50_3 : Rule := ⟨"本市养老服务发展", .relation, "与", "经济社会发展水平", "相适应"⟩
theorem rule_c1f051990a50_3 (e : Evidence) :
    review check_c1f051990a50_3 e = .met ↔ fulfilled check_c1f051990a50_3 e :=
  met_iff check_c1f051990a50_3 e
example : tests check_c1f051990a50_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第二十五条（节选）　医疗责任保险承保公司应当依据调解协议确定的赔偿数额予以理赔。
遵照依据核对
-/
def check_d66391822e46_25 : Rule := ⟨"医疗责任保险承保公司", .source, "依据", "调解协议", "确定的赔偿数额予以理赔"⟩
theorem rule_d66391822e46_25 (e : Evidence) :
    review check_d66391822e46_25 e = .met ↔ fulfilled check_d66391822e46_25 e :=
  met_iff check_d66391822e46_25 e
example : tests check_d66391822e46_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第十条（节选）　保安服务公司应当根据合同约定，委派与医院安全秩序管理工作需要相适应的保安人员。
遵照依据核对
-/
def check_2fec6f709158_10 : Rule := ⟨"保安服务公司", .source, "根据", "合同约定", "委派与医院安全秩序管理工作需要相适应的保安人员"⟩
theorem rule_2fec6f709158_10 (e : Evidence) :
    review check_2fec6f709158_10 e = .met ↔ fulfilled check_2fec6f709158_10 e :=
  met_iff check_2fec6f709158_10 e
example : tests check_2fec6f709158_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十二条（节选）　医患双方发生医疗纠纷，应当按照国家规定和本市医疗纠纷处置条例的规定处理。
遵照依据核对
-/
def check_2fec6f709158_22 : Rule := ⟨"医患双方发生医疗纠纷，", .source, "按照", "国家规定和本市医疗纠纷处置条例的规定", "处理"⟩
theorem rule_2fec6f709158_22 (e : Evidence) :
    review check_2fec6f709158_22 e = .met ↔ fulfilled check_2fec6f709158_22 e :=
  met_iff check_2fec6f709158_22 e
example : tests check_2fec6f709158_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十三条（节选）　卫生计生行政部门和医院应当通过多种形式，宣传、普及医疗卫生常识及相关法律知识，
明示途径核对
-/
def check_2fec6f709158_23 : Rule := ⟨"卫生计生行政部门和医院", .means, "通过", "多种形式", "宣传、普及医疗卫生常识及相关法律知识"⟩
theorem rule_2fec6f709158_23 (e : Evidence) :
    review check_2fec6f709158_23 e = .met ↔ fulfilled check_2fec6f709158_23 e :=
  met_iff check_2fec6f709158_23 e
example : tests check_2fec6f709158_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十二条（节选）　机关、群团组织、国有企业事业单位应当按照有关规定，严格公务用餐管理，
遵照依据核对
-/
def check_6a6e1f1f0643_12 : Rule := ⟨"机关、群团组织、国有企业事业单位", .source, "按照", "有关规定", "严格公务用餐管理"⟩
theorem rule_6a6e1f1f0643_12 (e : Evidence) :
    review check_6a6e1f1f0643_12 e = .met ↔ fulfilled check_6a6e1f1f0643_12 e :=
  met_iff check_6a6e1f1f0643_12 e
example : tests check_6a6e1f1f0643_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十一条（节选）　食品生产经营者应当采取措施，改善食品储存、运输、加工条件，
明示途径核对
-/
def check_6a6e1f1f0643_21 : Rule := ⟨"食品生产经营者", .means, "采取", "措施", "改善食品储存、运输、加工条件"⟩
theorem rule_6a6e1f1f0643_21 (e : Evidence) :
    review check_6a6e1f1f0643_21 e = .met ↔ fulfilled check_6a6e1f1f0643_21 e :=
  met_iff check_6a6e1f1f0643_21 e
example : tests check_6a6e1f1f0643_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十五条（节选）　广播电台、电视台、网络音视频服务提供者应当采用必要措施，加强对网络相关信息的审核，
明示途径核对
-/
def check_6a6e1f1f0643_25 : Rule := ⟨"广播电台、电视台、网络音视频服务提供者", .means, "采用", "必要措施", "加强对网络相关信息的审核"⟩
theorem rule_6a6e1f1f0643_25 (e : Evidence) :
    review check_6a6e1f1f0643_25 e = .met ↔ fulfilled check_6a6e1f1f0643_25 e :=
  met_iff check_6a6e1f1f0643_25 e
example : tests check_6a6e1f1f0643_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十六条（节选）　对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人应当结合土地利用总体规划和城乡规划编制修复方案，报区生态环境主管部门备案并实施；
结合情形核对
-/
def check_3edf90c2581f_46 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人", .circumstance, "结合", "土地利用总体规划和城乡规划编制修复方案", "报区生态环境主管部门备案并实施"⟩
theorem rule_3edf90c2581f_46 (e : Evidence) :
    review check_3edf90c2581f_46 e = .met ↔ fulfilled check_3edf90c2581f_46 e :=
  met_iff check_3edf90c2581f_46 e
example : tests check_3edf90c2581f_46 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第九条（节选）　规划管理应当采用先进的科学技术手段，建立统一的电子网络系统，
明示途径核对
-/
def check_c2f1437f4504_9 : Rule := ⟨"规划管理", .means, "采用", "先进的科学技术手段", "建立统一的电子网络系统"⟩
theorem rule_c2f1437f4504_9 (e : Evidence) :
    review check_c2f1437f4504_9 e = .met ↔ fulfilled check_c2f1437f4504_9 e :=
  met_iff check_c2f1437f4504_9 e
example : tests check_c2f1437f4504_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十三条（节选）　编制城乡规划应当按照计划进行。
遵照依据核对
-/
def check_c2f1437f4504_13 : Rule := ⟨"编制城乡规划", .source, "按照", "计划", "进行"⟩
theorem rule_c2f1437f4504_13 (e : Evidence) :
    review check_c2f1437f4504_13 e = .met ↔ fulfilled check_c2f1437f4504_13 e :=
  met_iff check_c2f1437f4504_13 e
example : tests check_c2f1437f4504_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第二十七条（节选）　二次供水设施应当采取防污染措施，确保城市供水安全。
明示途径核对
-/
def check_bbd99c4fbf77_27 : Rule := ⟨"二次供水设施", .means, "采取", "防污染措施", "确保城市供水安全"⟩
theorem rule_bbd99c4fbf77_27 (e : Evidence) :
    review check_bbd99c4fbf77_27 e = .met ↔ fulfilled check_bbd99c4fbf77_27 e :=
  met_iff check_bbd99c4fbf77_27 e
example : tests check_bbd99c4fbf77_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十四条（节选）　城市更新项目实施方案已包含相关审批内容且符合要求的，有关部门应当按照优化营商环境的要求，进一步简化审批材料、缩减审批时限、优化审批环节，
遵照依据核对
-/
def check_b8083ba54a43_24 : Rule := ⟨"城市更新项目实施方案已包含相关审批内容且符合要求的，有关部门", .source, "按照", "优化营商环境的要求", "进一步简化审批材料、缩减审批时限、优化审批环节"⟩
theorem rule_b8083ba54a43_24 (e : Evidence) :
    review check_b8083ba54a43_24 e = .met ↔ fulfilled check_b8083ba54a43_24 e :=
  met_iff check_b8083ba54a43_24 e
example : tests check_b8083ba54a43_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十条（节选）　城市更新项目建设完成后，市有关部门和区人民政府应当按照职责分工，对城市更新项目实施的经济效益、社会效益、生态效益等开展评估。
遵照依据核对
-/
def check_b8083ba54a43_30 : Rule := ⟨"城市更新项目建设完成后，市有关部门和区人民政府", .source, "按照", "职责分工", "对城市更新项目实施的经济效益、社会效益、生态效益等开展评估"⟩
theorem rule_b8083ba54a43_30 (e : Evidence) :
    review check_b8083ba54a43_30 e = .met ↔ fulfilled check_b8083ba54a43_30 e :=
  met_iff check_b8083ba54a43_30 e
example : tests check_b8083ba54a43_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第六条（节选）　职工养老保险待遇，应当与本市经济发展相适应，
适应关系核对
-/
def check_8f06f2d45a09_6 : Rule := ⟨"职工养老保险待遇，", .relation, "与", "本市经济发展", "相适应"⟩
theorem rule_8f06f2d45a09_6 (e : Evidence) :
    review check_8f06f2d45a09_6 e = .met ↔ fulfilled check_8f06f2d45a09_6 e :=
  met_iff check_8f06f2d45a09_6 e
example : tests check_8f06f2d45a09_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第十条（节选）　基本养老保险基金的保值增值，应当按照有关规定进行。
遵照依据核对
-/
def check_8f06f2d45a09_10 : Rule := ⟨"基本养老保险基金的保值增值，", .source, "按照", "有关规定", "进行"⟩
theorem rule_8f06f2d45a09_10 (e : Evidence) :
    review check_8f06f2d45a09_10 e = .met ↔ fulfilled check_8f06f2d45a09_10 e :=
  met_iff check_8f06f2d45a09_10 e
example : tests check_8f06f2d45a09_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十四条（节选）　加油加气站、储油储气库和使用油、气罐车的单位，应当按照有关规定安装、使用油气回收装置，
遵照依据核对
-/
def check_9a0d228dba15_54 : Rule := ⟨"加油加气站、储油储气库和使用油、气罐车的单位，", .source, "按照", "有关规定", "安装、使用油气回收装置"⟩
theorem rule_9a0d228dba15_54 (e : Evidence) :
    review check_9a0d228dba15_54 e = .met ↔ fulfilled check_9a0d228dba15_54 e :=
  met_iff check_9a0d228dba15_54 e
example : tests check_9a0d228dba15_54 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第六条（节选）　各级妇女联合会应当依照法律、法规和中华全国妇女联合会章程，代表和维护妇女利益，
遵照依据核对
-/
def check_a245b9d067f2_6 : Rule := ⟨"各级妇女联合会", .source, "依照", "法律、法规和中华全国妇女联合会章程", "代表和维护妇女利益"⟩
theorem rule_a245b9d067f2_6 (e : Evidence) :
    review check_a245b9d067f2_6 e = .met ↔ fulfilled check_a245b9d067f2_6 e :=
  met_iff check_a245b9d067f2_6 e
example : tests check_a245b9d067f2_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十六条（节选）　幼儿园应当根据学龄前儿童的生理、心理特点，科学合理地安排在园幼儿一日生活，
遵照依据核对
-/
def check_14e681cbdce0_16 : Rule := ⟨"幼儿园", .source, "根据", "学龄前儿童的生理、心理特点", "科学合理地安排在园幼儿一日生活"⟩
theorem rule_14e681cbdce0_16 (e : Evidence) :
    review check_14e681cbdce0_16 e = .met ↔ fulfilled check_14e681cbdce0_16 e :=
  met_iff check_14e681cbdce0_16 e
example : tests check_14e681cbdce0_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十六条（节选）　市和区教育行政部门应当根据本市学前教育质量评价标准，对幼儿园进行定期评估。
遵照依据核对
-/
def check_14e681cbdce0_36 : Rule := ⟨"市和区教育行政部门", .source, "根据", "本市学前教育质量评价标准", "对幼儿园进行定期评估"⟩
theorem rule_14e681cbdce0_36 (e : Evidence) :
    review check_14e681cbdce0_36 e = .met ↔ fulfilled check_14e681cbdce0_36 e :=
  met_iff check_14e681cbdce0_36 e
example : tests check_14e681cbdce0_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第二十条（节选）　学校应当按照国家课程标准和地方课程设置要求，将安全教育纳入教学计划，
遵照依据核对
-/
def check_3812ede41d41_20 : Rule := ⟨"学校", .source, "按照", "国家课程标准和地方课程设置要求", "将安全教育纳入教学计划"⟩
theorem rule_3812ede41d41_20 (e : Evidence) :
    review check_3812ede41d41_20 e = .met ↔ fulfilled check_3812ede41d41_20 e :=
  met_iff check_3812ede41d41_20 e
example : tests check_3812ede41d41_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十六条（节选）　生产经营单位应当按照国家有关规定，将本单位重大危险源及有关安全措施、应急措施报所在地应急管理部门和有关部门备案。
遵照依据核对
-/
def check_7628bfb9f148_26 : Rule := ⟨"生产经营单位", .source, "按照", "国家有关规定", "将本单位重大危险源及有关安全措施、应急措施报所在地应急管理部门和有关部门备案"⟩
theorem rule_7628bfb9f148_26 (e : Evidence) :
    review check_7628bfb9f148_26 e = .met ↔ fulfilled check_7628bfb9f148_26 e :=
  met_iff check_7628bfb9f148_26 e
example : tests check_7628bfb9f148_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十二条（节选）　市和区人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_05ecc0f8c64e_52 : Rule := ⟨"市和区人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_05ecc0f8c64e_52 (e : Evidence) :
    review check_05ecc0f8c64e_52 e = .met ↔ fulfilled check_05ecc0f8c64e_52 e :=
  met_iff check_05ecc0f8c64e_52 e
example : tests check_05ecc0f8c64e_52 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十三条（节选）　各部门和单位应当按照规划进行造林绿化。
遵照依据核对
-/
def check_2e2c415bb730_13 : Rule := ⟨"各部门和单位", .source, "按照", "规划", "进行造林绿化"⟩
theorem rule_2e2c415bb730_13 (e : Evidence) :
    review check_2e2c415bb730_13 e = .met ↔ fulfilled check_2e2c415bb730_13 e :=
  met_iff check_2e2c415bb730_13 e
example : tests check_2e2c415bb730_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十八条（节选）　育龄夫妻应当根据医师的医学意见采取相应措施。
遵照依据核对
-/
def check_2f6c88a4c174_18 : Rule := ⟨"育龄夫妻", .source, "根据", "医师的医学意见", "采取相应措施"⟩
theorem rule_2f6c88a4c174_18 (e : Evidence) :
    review check_2f6c88a4c174_18 e = .met ↔ fulfilled check_2f6c88a4c174_18 e :=
  met_iff check_2f6c88a4c174_18 e
example : tests check_2f6c88a4c174_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第三十二条（节选）　从事婚前医学检查、产前筛查与诊断、遗传病诊断、人类辅助生殖技术、人类精子库技术、助产技术、计划生育技术服务等母婴保健服务项目的医疗保健机构，应当按照国家规定，取得相应的技术服务执业许可。
遵照依据核对
-/
def check_2f6c88a4c174_32 : Rule := ⟨"从事婚前医学检查、产前筛查与诊断、遗传病诊断、人类辅助生殖技术、人类精子库技术、助产技术、计划生育技术服务等母婴保健服务项目的医疗保健机构，", .source, "按照", "国家规定", "取得相应的技术服务执业许可"⟩
theorem rule_2f6c88a4c174_32 (e : Evidence) :
    review check_2f6c88a4c174_32 e = .met ↔ fulfilled check_2f6c88a4c174_32 e :=
  met_iff check_2f6c88a4c174_32 e
example : tests check_2f6c88a4c174_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十一条（节选）　水土保持规划应当与土地利用总体规划、水资源规划、城乡规划和环境保护规划等相协调。
协调关系核对
-/
def check_7f837aac0764_11 : Rule := ⟨"水土保持规划", .relation, "与", "土地利用总体规划、水资源规划、城乡规划和环境保护规划等", "相协调"⟩
theorem rule_7f837aac0764_11 (e : Evidence) :
    review check_7f837aac0764_11 e = .met ↔ fulfilled check_7f837aac0764_11 e :=
  met_iff check_7f837aac0764_11 e
example : tests check_7f837aac0764_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六十二条（节选）　对见义勇为人员应当按照有关法律、法规予以奖励和保护。
遵照依据核对
-/
def check_28bde0b0a6f8_62 : Rule := ⟨"对见义勇为人员", .source, "按照", "有关法律、法规", "予以奖励和保护"⟩
theorem rule_28bde0b0a6f8_62 (e : Evidence) :
    review check_28bde0b0a6f8_62 e = .met ↔ fulfilled check_28bde0b0a6f8_62 e :=
  met_iff check_28bde0b0a6f8_62 e
example : tests check_28bde0b0a6f8_62 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第四十三条（节选）　广播、电视、报刊、网站等媒体，应当采取开办专题节目、专题报道、专栏、公益广告等多种形式，开展志愿服务公益宣传，
明示途径核对
-/
def check_b53dc4842997_43 : Rule := ⟨"广播、电视、报刊、网站等媒体，", .means, "采取", "开办专题节目、专题报道、专栏、公益广告等多种形式", "开展志愿服务公益宣传"⟩
theorem rule_b53dc4842997_43 (e : Evidence) :
    review check_b53dc4842997_43 e = .met ↔ fulfilled check_b53dc4842997_43 e :=
  met_iff check_b53dc4842997_43 e
example : tests check_b53dc4842997_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十三条（节选）　市级政府投资项目所需资金应当按照国家有关规定确保落实到位。
遵照依据核对
-/
def check_b1a2fea0e82d_33 : Rule := ⟨"市级政府投资项目所需资金", .source, "按照", "国家有关规定", "确保落实到位"⟩
theorem rule_b1a2fea0e82d_33 (e : Evidence) :
    review check_b1a2fea0e82d_33 e = .met ↔ fulfilled check_b1a2fea0e82d_33 e :=
  met_iff check_b1a2fea0e82d_33 e
example : tests check_b1a2fea0e82d_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十四条（节选）　市发展改革部门和依法对政府投资项目负有监督管理职责的其他部门，应当采取在线监测、现场核查等方式，加强对市级政府投资项目实施情况的监督检查。
明示途径核对
-/
def check_b1a2fea0e82d_44 : Rule := ⟨"市发展改革部门和依法对政府投资项目负有监督管理职责的其他部门，", .means, "采取", "在线监测、现场核查等方式", "加强对市级政府投资项目实施情况的监督检查"⟩
theorem rule_b1a2fea0e82d_44 (e : Evidence) :
    review check_b1a2fea0e82d_44 e = .met ↔ fulfilled check_b1a2fea0e82d_44 e :=
  met_iff check_b1a2fea0e82d_44 e
example : tests check_b1a2fea0e82d_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第三十一条（节选）　有关部门应当通过信用信息共享平台加强信用信息归集、共享和应用，
明示途径核对
-/
def check_faf73ea8e947_31 : Rule := ⟨"有关部门", .means, "通过", "信用信息共享平台", "加强信用信息归集、共享和应用"⟩
theorem rule_faf73ea8e947_31 (e : Evidence) :
    review check_faf73ea8e947_31 e = .met ↔ fulfilled check_faf73ea8e947_31 e :=
  met_iff check_faf73ea8e947_31 e
example : tests check_faf73ea8e947_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十七条（节选）　有关行业协会商会应当依照法律、法规和章程，发挥协调和自律作用，
遵照依据核对
-/
def check_faf73ea8e947_77 : Rule := ⟨"有关行业协会商会", .source, "依照", "法律、法规和章程", "发挥协调和自律作用"⟩
theorem rule_faf73ea8e947_77 (e : Evidence) :
    review check_faf73ea8e947_77 e = .met ↔ fulfilled check_faf73ea8e947_77 e :=
  met_iff check_faf73ea8e947_77 e
example : tests check_faf73ea8e947_77 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第十条（节选）　报刊、广播、电视、网络媒体等应当采取多种形式加强永定河流域保护的宣传，
明示途径核对
-/
def check_1565e1b7abde_10 : Rule := ⟨"报刊、广播、电视、网络媒体等", .means, "采取", "多种形式", "加强永定河流域保护的宣传"⟩
theorem rule_1565e1b7abde_10 (e : Evidence) :
    review check_1565e1b7abde_10 e = .met ↔ fulfilled check_1565e1b7abde_10 e :=
  met_iff check_1565e1b7abde_10 e
example : tests check_1565e1b7abde_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十二条（节选）　地方性法规和政府规章公布后，制定机关、实施机关应当采取新闻发布、立法解读、内容宣讲等形式进行宣传，
明示途径核对
-/
def check_aac27703cae1_12 : Rule := ⟨"地方性法规和政府规章公布后，制定机关、实施机关", .means, "采取", "新闻发布、立法解读、内容宣讲等形式", "进行宣传"⟩
theorem rule_aac27703cae1_12 (e : Evidence) :
    review check_aac27703cae1_12 e = .met ↔ fulfilled check_aac27703cae1_12 e :=
  met_iff check_aac27703cae1_12 e
example : tests check_aac27703cae1_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十二条（节选）　村民委员会、居民委员会应当采取多种形式，对所在地的村民、居民开展经常性的法治宣传教育和面向家庭的普法主题实践活动，
明示途径核对
-/
def check_aac27703cae1_22 : Rule := ⟨"村民委员会、居民委员会", .means, "采取", "多种形式", "对所在地的村民、居民开展经常性的法治宣传教育和面向家庭的普法主题实践活动"⟩
theorem rule_aac27703cae1_22 (e : Evidence) :
    review check_aac27703cae1_22 e = .met ↔ fulfilled check_aac27703cae1_22 e :=
  met_iff check_aac27703cae1_22 e
example : tests check_aac27703cae1_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第四条（节选）　各级人民政府及其有关部门，应当采取措施，鼓励和支持渔业生产的发展。
明示途径核对
-/
def check_d30e0f7c973c_4 : Rule := ⟨"各级人民政府及其有关部门，", .means, "采取", "措施", "鼓励和支持渔业生产的发展"⟩
theorem rule_d30e0f7c973c_4 (e : Evidence) :
    review check_d30e0f7c973c_4 e = .met ↔ fulfilled check_d30e0f7c973c_4 e :=
  met_iff check_d30e0f7c973c_4 e
example : tests check_d30e0f7c973c_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十八条（节选）　发生燃气供应严重短缺、供应中断等突发事件，市和区人民政府应当采取动用储备、紧急调度等应急措施，优先保障居民生活、公共交通等用气。
明示途径核对
-/
def check_df29656f29ec_18 : Rule := ⟨"发生燃气供应严重短缺、供应中断等突发事件，市和区人民政府", .means, "采取", "动用储备、紧急调度等应急措施", "优先保障居民生活、公共交通等用气"⟩
theorem rule_df29656f29ec_18 (e : Evidence) :
    review check_df29656f29ec_18 e = .met ↔ fulfilled check_df29656f29ec_18 e :=
  met_iff check_df29656f29ec_18 e
example : tests check_df29656f29ec_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十条（节选）　开发建设单位对新建物业，应当通过招标投标方式选聘物业服务企业进行物业管理。
明示途径核对
-/
def check_d020bc3e5b24_40 : Rule := ⟨"开发建设单位对新建物业，", .means, "通过", "招标投标方式", "选聘物业服务企业进行物业管理"⟩
theorem rule_d020bc3e5b24_40 (e : Evidence) :
    review check_d020bc3e5b24_40 e = .met ↔ fulfilled check_d020bc3e5b24_40 e :=
  met_iff check_d020bc3e5b24_40 e
example : tests check_d020bc3e5b24_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第八条（节选）　国家机关、团体和特种设备生产、经营、使用单位应当采取多种形式，加强特种设备安全知识普及和宣传教育，
明示途径核对
-/
def check_d171608ee244_8 : Rule := ⟨"国家机关、团体和特种设备生产、经营、使用单位", .means, "采取", "多种形式", "加强特种设备安全知识普及和宣传教育"⟩
theorem rule_d171608ee244_8 (e : Evidence) :
    review check_d171608ee244_8 e = .met ↔ fulfilled check_d171608ee244_8 e :=
  met_iff check_d171608ee244_8 e
example : tests check_d171608ee244_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十二条（节选）　生活垃圾焚烧产生的热能应当通过发电、供热等方式进行利用。
明示途径核对
-/
def check_97e8557f0368_42 : Rule := ⟨"生活垃圾焚烧产生的热能", .means, "通过", "发电、供热等方式", "进行利用"⟩
theorem rule_97e8557f0368_42 (e : Evidence) :
    review check_97e8557f0368_42 e = .met ↔ fulfilled check_97e8557f0368_42 e :=
  met_iff check_97e8557f0368_42 e
example : tests check_97e8557f0368_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十三条（节选）　各级人民政府、有关部门以及工会、共青团、妇联等组织应当通过多种方式，广泛开展社会动员，
明示途径核对
-/
def check_97e8557f0368_43 : Rule := ⟨"各级人民政府、有关部门以及工会、共青团、妇联等组织", .means, "通过", "多种方式", "广泛开展社会动员"⟩
theorem rule_97e8557f0368_43 (e : Evidence) :
    review check_97e8557f0368_43 e = .met ↔ fulfilled check_97e8557f0368_43 e :=
  met_iff check_97e8557f0368_43 e
example : tests check_97e8557f0368_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十七条（节选）　工会、共青团、妇联、工商联、残联、法学会等群团组织应当按照各自职责，参与多元化解矛盾纠纷机制建设，
遵照依据核对
-/
def check_2aa8d306f41a_37 : Rule := ⟨"工会、共青团、妇联、工商联、残联、法学会等群团组织", .source, "按照", "各自职责", "参与多元化解矛盾纠纷机制建设"⟩
theorem rule_2aa8d306f41a_37 (e : Evidence) :
    review check_2aa8d306f41a_37 e = .met ↔ fulfilled check_2aa8d306f41a_37 e :=
  met_iff check_2aa8d306f41a_37 e
example : tests check_2aa8d306f41a_37 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第十二条（节选）　市和区人民政府及有关部门应当采取有效措施，确保完成碳排放强度和总量控制目标。
明示途径核对
-/
def check_c4127df071bb_12 : Rule := ⟨"市和区人民政府及有关部门", .means, "采取", "有效措施", "确保完成碳排放强度和总量控制目标"⟩
theorem rule_c4127df071bb_12 (e : Evidence) :
    review check_c4127df071bb_12 e = .met ↔ fulfilled check_c4127df071bb_12 e :=
  met_iff check_c4127df071bb_12 e
example : tests check_c4127df071bb_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十四条（节选）　守信激励措施应当与信用主体守信行为、社会贡献程度相适应。
适应关系核对
-/
def check_3f085cebdfae_24 : Rule := ⟨"守信激励措施", .relation, "与", "信用主体守信行为、社会贡献程度", "相适应"⟩
theorem rule_3f085cebdfae_24 (e : Evidence) :
    review check_3f085cebdfae_24 e = .met ↔ fulfilled check_3f085cebdfae_24 e :=
  met_iff check_3f085cebdfae_24 e
example : tests check_3f085cebdfae_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第六十条（节选）　广播、电视、报刊、网络等媒体应当通过新闻报道、专题专栏、公益广告等形式，普及社会信用知识，
明示途径核对
-/
def check_3f085cebdfae_60 : Rule := ⟨"广播、电视、报刊、网络等媒体", .means, "通过", "新闻报道、专题专栏、公益广告等形式", "普及社会信用知识"⟩
theorem rule_3f085cebdfae_60 (e : Evidence) :
    review check_3f085cebdfae_60 e = .met ↔ fulfilled check_3f085cebdfae_60 e :=
  met_iff check_3f085cebdfae_60 e
example : tests check_3f085cebdfae_60 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第六十七条（节选）　市和区人民政府应当根据损失评估情况和有关规定，对受突发事件影响较大的地区和行业依法给予费用减免、财政资助、项目安排等政策支持，
遵照依据核对
-/
def check_17aebc376d83_67 : Rule := ⟨"市和区人民政府", .source, "根据", "损失评估情况和有关规定", "对受突发事件影响较大的地区和行业依法给予费用减免、财政资助、项目安排等政策支持"⟩
theorem rule_17aebc376d83_67 (e : Evidence) :
    review check_17aebc376d83_67 e = .met ↔ fulfilled check_17aebc376d83_67 e :=
  met_iff check_17aebc376d83_67 e
example : tests check_17aebc376d83_67 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十四条（节选）　统计调查必须按照经过批准的计划进行。
遵照依据核对
-/
def check_4f213ae6c14b_14 : Rule := ⟨"统计调查", .source, "按照", "经过批准的计划", "进行"⟩
theorem rule_4f213ae6c14b_14 (e : Evidence) :
    review check_4f213ae6c14b_14 e = .met ↔ fulfilled check_4f213ae6c14b_14 e :=
  met_iff check_4f213ae6c14b_14 e
example : tests check_4f213ae6c14b_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第十一条（节选）　编制绿化规划应当根据本市特点，利用现有地形、地貌、水体、植被和历史文化遗址等自然条件、人文资源，
遵照依据核对
-/
def check_99faa2112e8c_11 : Rule := ⟨"编制绿化规划", .source, "根据", "本市特点", "利用现有地形、地貌、水体、植被和历史文化遗址等自然条件、人文资源"⟩
theorem rule_99faa2112e8c_11 (e : Evidence) :
    review check_99faa2112e8c_11 e = .met ↔ fulfilled check_99faa2112e8c_11 e :=
  met_iff check_99faa2112e8c_11 e
example : tests check_99faa2112e8c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十六条（节选）　市和区人民政府每年应当按照上一年度绿化设施量和绿化养护定额，安排公共绿化的养护经费。
遵照依据核对
-/
def check_99faa2112e8c_36 : Rule := ⟨"市和区人民政府每年", .source, "按照", "上一年度绿化设施量和绿化养护定额", "安排公共绿化的养护经费"⟩
theorem rule_99faa2112e8c_36 (e : Evidence) :
    review check_99faa2112e8c_36 e = .met ↔ fulfilled check_99faa2112e8c_36 e :=
  met_iff check_99faa2112e8c_36 e
example : tests check_99faa2112e8c_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第三十九条（节选）　市和区人民政府及其有关部门应当采取措施加强服务业信息化应用，
明示途径核对
-/
def check_b60a6dd5fd31_39 : Rule := ⟨"市和区人民政府及其有关部门", .means, "采取", "措施", "加强服务业信息化应用"⟩
theorem rule_b60a6dd5fd31_39 (e : Evidence) :
    review check_b60a6dd5fd31_39 e = .met ↔ fulfilled check_b60a6dd5fd31_39 e :=
  met_iff check_b60a6dd5fd31_39 e
example : tests check_b60a6dd5fd31_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第九条（节选）　行业主管部门制定行业用水定额应当根据全国同行业先进标准制定。
遵照依据核对
-/
def check_4d01c3ceb63c_9 : Rule := ⟨"行业主管部门制定行业用水定额", .source, "根据", "全国同行业先进标准", "制定"⟩
theorem rule_4d01c3ceb63c_9 (e : Evidence) :
    review check_4d01c3ceb63c_9 e = .met ↔ fulfilled check_4d01c3ceb63c_9 e :=
  met_iff check_4d01c3ceb63c_9 e
example : tests check_4d01c3ceb63c_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十条（节选）　用水户在用水过程中，应当采取循环用水、一水多用等节水措施，降低水的消耗量，
明示途径核对
-/
def check_4d01c3ceb63c_20 : Rule := ⟨"用水户在用水过程中，", .means, "采取", "循环用水、一水多用等节水措施", "降低水的消耗量"⟩
theorem rule_4d01c3ceb63c_20 (e : Evidence) :
    review check_4d01c3ceb63c_20 e = .met ↔ fulfilled check_4d01c3ceb63c_20 e :=
  met_iff check_4d01c3ceb63c_20 e
example : tests check_4d01c3ceb63c_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第六条（节选）　蓄滞洪区的经济建设和社会发展规划，应当与蓄滞洪区的安全建设规划相协调。
协调关系核对
-/
def check_0445e0254d69_6 : Rule := ⟨"蓄滞洪区的经济建设和社会发展规划，", .relation, "与", "蓄滞洪区的安全建设规划", "相协调"⟩
theorem rule_0445e0254d69_6 (e : Evidence) :
    review check_0445e0254d69_6 e = .met ↔ fulfilled check_0445e0254d69_6 e :=
  met_iff check_0445e0254d69_6 e
example : tests check_0445e0254d69_6 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三十一条（节选）　公共图书馆、文化馆、博物馆、科技馆、美术馆、工人文化宫、青少年宫等公共文化机构，以及利用财政资金设立的文艺表演团体、演出场所等经营性文化单位，应当根据各自业务范围，宣传、展示非物质文化遗产代表性项目。
遵照依据核对
-/
def check_15cc1f10c5cf_31 : Rule := ⟨"公共图书馆、文化馆、博物馆、科技馆、美术馆、工人文化宫、青少年宫等公共文化机构，以及利用财政资金设立的文艺表演团体、演出场所等经营性文化单位，", .source, "根据", "各自业务范围", "宣传、展示非物质文化遗产代表性项目"⟩
theorem rule_15cc1f10c5cf_31 (e : Evidence) :
    review check_15cc1f10c5cf_31 e = .met ↔ fulfilled check_15cc1f10c5cf_31 e :=
  met_iff check_15cc1f10c5cf_31 e
example : tests check_15cc1f10c5cf_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第三十三条（节选）　报刊、广播、电视及网络媒体应当通过专题、专栏和公益广告等形式，普及非物质文化遗产知识。
明示途径核对
-/
def check_15cc1f10c5cf_33 : Rule := ⟨"报刊、广播、电视及网络媒体", .means, "通过", "专题、专栏和公益广告等形式", "普及非物质文化遗产知识"⟩
theorem rule_15cc1f10c5cf_33 (e : Evidence) :
    review check_15cc1f10c5cf_33 e = .met ↔ fulfilled check_15cc1f10c5cf_33 e :=
  met_iff check_15cc1f10c5cf_33 e
example : tests check_15cc1f10c5cf_33 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十六条（节选）　市、区人民政府财政部门应当根据本级人大财经委员会提出的初步审查意见，对本级年度预算草案以及上一年度预算执行情况报告作进一步修改完善，
遵照依据核对
-/
def check_83d7a4b95db2_16 : Rule := ⟨"市、区人民政府财政部门", .source, "根据", "本级人大财经委员会提出的初步审查意见", "对本级年度预算草案以及上一年度预算执行情况报告作进一步修改完善"⟩
theorem rule_83d7a4b95db2_16 (e : Evidence) :
    review check_83d7a4b95db2_16 e = .met ↔ fulfilled check_83d7a4b95db2_16 e :=
  met_iff check_83d7a4b95db2_16 e
example : tests check_83d7a4b95db2_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十二条（节选）　政府、社会、学校和家庭应当结合未成年人的特点，对未成年人加强社会主义核心价值观教育，
结合情形核对
-/
def check_7748fcb17c58_12 : Rule := ⟨"政府、社会、学校和家庭", .circumstance, "结合", "未成年人的特点", "对未成年人加强社会主义核心价值观教育"⟩
theorem rule_7748fcb17c58_12 (e : Evidence) :
    review check_7748fcb17c58_12 e = .met ↔ fulfilled check_7748fcb17c58_12 e :=
  met_iff check_7748fcb17c58_12 e
example : tests check_7748fcb17c58_12 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十六条（节选）　制定食品安全地方标准，应当依据食品安全风险评估结果，参照相关国际和国家食品安全标准，
遵照依据核对
-/
def check_19272fb95564_16 : Rule := ⟨"制定食品安全地方标准，", .source, "依据", "食品安全风险评估结果", "参照相关国际和国家食品安全标准"⟩
theorem rule_19272fb95564_16 (e : Evidence) :
    review check_19272fb95564_16 e = .met ↔ fulfilled check_19272fb95564_16 e :=
  met_iff check_19272fb95564_16 e
example : tests check_19272fb95564_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十条（节选）　市和相关区人民政府以及交通运输、发展改革等有关部门应当采取措施，推动港口基础设施能级提升，
明示途径核对
-/
def check_82fe368a224f_10 : Rule := ⟨"市和相关区人民政府以及交通运输、发展改革等有关部门", .means, "采取", "措施", "推动港口基础设施能级提升"⟩
theorem rule_82fe368a224f_10 (e : Evidence) :
    review check_82fe368a224f_10 e = .met ↔ fulfilled check_82fe368a224f_10 e :=
  met_iff check_82fe368a224f_10 e
example : tests check_82fe368a224f_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第二十四条（节选）　市文化和旅游、交通运输、商务等部门以及相关区人民政府应当采取措施，促进航运与文化、休闲、旅游业融合，
明示途径核对
-/
def check_82fe368a224f_24 : Rule := ⟨"市文化和旅游、交通运输、商务等部门以及相关区人民政府", .means, "采取", "措施", "促进航运与文化、休闲、旅游业融合"⟩
theorem rule_82fe368a224f_24 (e : Evidence) :
    review check_82fe368a224f_24 e = .met ↔ fulfilled check_82fe368a224f_24 e :=
  met_iff check_82fe368a224f_24 e
example : tests check_82fe368a224f_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
