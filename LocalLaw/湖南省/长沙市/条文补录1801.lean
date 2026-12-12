import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第五条（节选）　发展和改革、民族宗教事务、公安、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、文化旅游广电、应急管理、林业、市场监督管理、城市管理等部门应当按照职责，做好风景名胜区有关监督管理工作。
依明示要求办理
-/
def check_b07c18552faf_5 : Rule := ⟨"发展和改革、民族宗教事务、公安、财政、自然资源和规划、生态环境、住房和城乡建设、农业农村、文化旅游广电、应急管理、林业、市场监督管理、城市管理等部门", .instruction, "按照职责", "做好风景名胜区有关监督管理工作"⟩
theorem rule_b07c18552faf_5 (e : Evidence) :
    review check_b07c18552faf_5 e = .missing ↔ gap check_b07c18552faf_5 e :=
  gap_iff check_b07c18552faf_5 e
example : tests check_b07c18552faf_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十一条（节选）　岳麓山风景名胜区管理机构应当根据保护景物、景观和安全、环境卫生方面的需要，建立健全岳麓山风景名胜资源保护的各项管理制度，
根据实际情况办理
-/
def check_b07c18552faf_11 : Rule := ⟨"岳麓山风景名胜区管理机构", .circumstance, "根据保护景物、景观和安全、环境卫生方面的需要", "建立健全岳麓山风景名胜资源保护的各项管理制度"⟩
theorem rule_b07c18552faf_11 (e : Evidence) :
    review check_b07c18552faf_11 e = .missing ↔ gap check_b07c18552faf_11 e :=
  gap_iff check_b07c18552faf_11 e
example : tests check_b07c18552faf_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第八条（节选）　市、县（市、区）人民政府以及园区应当结合本地产业发展实际，支持培育、引进工程机械、新材料、汽车、现代金融、新能源、大健康、人工智能、量子科技、基因技术等领域的会展活动，
结合特定情况办理
-/
def check_3f2aa6336533_8 : Rule := ⟨"市、县（市、区）人民政府以及园区", .consider, "结合本地产业发展实际", "支持培育、引进工程机械、新材料、汽车、现代金融、新能源、大健康、人工智能、量子科技、基因技术等领域的会展活动"⟩
theorem rule_3f2aa6336533_8 (e : Evidence) :
    review check_3f2aa6336533_8 e = .missing ↔ gap check_3f2aa6336533_8 e :=
  gap_iff check_3f2aa6336533_8 e
example : tests check_3f2aa6336533_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十六条（节选）　管理中心应当按照审核和发放相分离的原则，建立健全住房公积金提取、贷款管理制度，
依明示要求办理
-/
def check_1d3b17c1168b_36 : Rule := ⟨"管理中心", .instruction, "按照审核和发放相分离的原则", "建立健全住房公积金提取、贷款管理制度"⟩
theorem rule_1d3b17c1168b_36 (e : Evidence) :
    review check_1d3b17c1168b_36 e = .missing ↔ gap check_1d3b17c1168b_36 e :=
  gap_iff check_1d3b17c1168b_36 e
example : tests check_1d3b17c1168b_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第三十三条（节选）　文化、商贸等行政管理部门应当根据传统艺术、工艺的特点，建立传承人制度，
根据实际情况办理
-/
def check_8cd18d6a2722_33 : Rule := ⟨"文化、商贸等行政管理部门", .circumstance, "根据传统艺术、工艺的特点", "建立传承人制度"⟩
theorem rule_8cd18d6a2722_33 (e : Evidence) :
    review check_8cd18d6a2722_33 e = .missing ↔ gap check_8cd18d6a2722_33 e :=
  gap_iff check_8cd18d6a2722_33 e
example : tests check_8cd18d6a2722_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十三条（节选）　施工单位应当按照建设单位要求，规范施工、文明施工，
依明示要求办理
-/
def check_526bc4b7236d_23 : Rule := ⟨"施工单位", .instruction, "按照建设单位要求", "规范施工、文明施工"⟩
theorem rule_526bc4b7236d_23 (e : Evidence) :
    review check_526bc4b7236d_23 e = .missing ↔ gap check_526bc4b7236d_23 e :=
  gap_iff check_526bc4b7236d_23 e
example : tests check_526bc4b7236d_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第六条（节选）　市、区县（市）平安建设组织协调机构应当结合本地区工作需要，建立完善平安建设责任制。
结合特定情况办理
-/
def check_0031ec4127a1_6 : Rule := ⟨"市、区县（市）平安建设组织协调机构", .consider, "结合本地区工作需要", "建立完善平安建设责任制"⟩
theorem rule_0031ec4127a1_6 (e : Evidence) :
    review check_0031ec4127a1_6 e = .missing ↔ gap check_0031ec4127a1_6 e :=
  gap_iff check_0031ec4127a1_6 e
example : tests check_0031ec4127a1_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十三条（节选）　物业服务企业应当依照法律法规和物业服务合同约定履行安全管理和服务职责，协助有关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作。
依明示要求办理
-/
def check_0031ec4127a1_43 : Rule := ⟨"物业服务企业", .instruction, "依照法律法规和物业服务合同约定履行安全管理和服务职责", "协助有关单位做好服务管理区域内的秩序维护、社区治理和公益宣传等平安建设工作"⟩
theorem rule_0031ec4127a1_43 (e : Evidence) :
    review check_0031ec4127a1_43 e = .missing ↔ gap check_0031ec4127a1_43 e :=
  gap_iff check_0031ec4127a1_43 e
example : tests check_0031ec4127a1_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第九条（节选）　慈善公募募捐人应当依照国家和省有关规定，建立财务会计制度和受赠财产的使用制度，
依明示要求办理
-/
def check_34afc8529bbb_9 : Rule := ⟨"慈善公募募捐人", .instruction, "依照国家和省有关规定", "建立财务会计制度和受赠财产的使用制度"⟩
theorem rule_34afc8529bbb_9 (e : Evidence) :
    review check_34afc8529bbb_9 e = .missing ↔ gap check_34afc8529bbb_9 e :=
  gap_iff check_34afc8529bbb_9 e
example : tests check_34afc8529bbb_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十九条（节选）　国家机关、企事业单位、社会团体等应当结合自身特点，制定单位内部文明行为促进措施，
结合特定情况办理
-/
def check_e183ce488332_19 : Rule := ⟨"国家机关、企事业单位、社会团体等", .consider, "结合自身特点", "制定单位内部文明行为促进措施"⟩
theorem rule_e183ce488332_19 (e : Evidence) :
    review check_e183ce488332_19 e = .missing ↔ gap check_e183ce488332_19 e :=
  gap_iff check_e183ce488332_19 e
example : tests check_e183ce488332_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第五条（节选）　市、区县（市）发展和改革、公安机关交通管理、住房和城乡建设、交通运输、农业农村、商务、林业、市场监督管理、城市管理、数据、物流与口岸等部门应当根据各自职责，做好机动车和非道路移动机械排放污染防治相关工作。
依明示要求办理
-/
def check_007f4facfc71_5 : Rule := ⟨"市、区县（市）发展和改革、公安机关交通管理、住房和城乡建设、交通运输、农业农村、商务、林业、市场监督管理、城市管理、数据、物流与口岸等部门", .instruction, "根据各自职责", "做好机动车和非道路移动机械排放污染防治相关工作"⟩
theorem rule_007f4facfc71_5 (e : Evidence) :
    review check_007f4facfc71_5 e = .missing ↔ gap check_007f4facfc71_5 e :=
  gap_iff check_007f4facfc71_5 e
example : tests check_007f4facfc71_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第四条（节选）　市、区、县（市）发展和改革、自然资源和规划、住房和城乡建设、生态环境、农业农村、林业、交通运输、水文等部门应当按照职责分工，协同水行政主管部门做好水资源的管理和监督工作。
依明示要求办理
-/
def check_93c037c72ffe_4 : Rule := ⟨"市、区、县（市）发展和改革、自然资源和规划、住房和城乡建设、生态环境、农业农村、林业、交通运输、水文等部门", .instruction, "按照职责分工", "协同水行政主管部门做好水资源的管理和监督工作"⟩
theorem rule_93c037c72ffe_4 (e : Evidence) :
    review check_93c037c72ffe_4 e = .missing ↔ gap check_93c037c72ffe_4 e :=
  gap_iff check_93c037c72ffe_4 e
example : tests check_93c037c72ffe_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十二条（节选）　市、区、县（市）水行政主管部门应当按照区域调节、以丰补歉的原则，加强易旱区域雨水集流工程建设，
依明示要求办理
-/
def check_93c037c72ffe_12 : Rule := ⟨"市、区、县（市）水行政主管部门", .instruction, "按照区域调节、以丰补歉的原则", "加强易旱区域雨水集流工程建设"⟩
theorem rule_93c037c72ffe_12 (e : Evidence) :
    review check_93c037c72ffe_12 e = .missing ↔ gap check_93c037c72ffe_12 e :=
  gap_iff check_93c037c72ffe_12 e
example : tests check_93c037c72ffe_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十五条（节选）　市、区、县（市）水行政主管部门应当根据上一级人民政府水量分配方案编制水量分配方案，建立取用水总量控制指标体系，
依明示要求办理
-/
def check_93c037c72ffe_15 : Rule := ⟨"市、区、县（市）水行政主管部门", .instruction, "根据上一级人民政府水量分配方案编制水量分配方案", "建立取用水总量控制指标体系"⟩
theorem rule_93c037c72ffe_15 (e : Evidence) :
    review check_93c037c72ffe_15 e = .missing ↔ gap check_93c037c72ffe_15 e :=
  gap_iff check_93c037c72ffe_15 e
example : tests check_93c037c72ffe_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第二十二条（节选）　市、区、县（市）人民政府应当根据节水专项规划的要求，推广节水工艺和节水设备、产品，
依明示要求办理
-/
def check_93c037c72ffe_22 : Rule := ⟨"市、区、县（市）人民政府", .instruction, "根据节水专项规划的要求", "推广节水工艺和节水设备、产品"⟩
theorem rule_93c037c72ffe_22 (e : Evidence) :
    review check_93c037c72ffe_22 e = .missing ↔ gap check_93c037c72ffe_22 e :=
  gap_iff check_93c037c72ffe_22 e
example : tests check_93c037c72ffe_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十条（节选）　长沙市人民政府应当根据长沙市湘江库区水环境状况，提出饮用水水源一级、二级保护区调整方案，
根据实际情况办理
-/
def check_4f541893adba_10 : Rule := ⟨"长沙市人民政府", .circumstance, "根据长沙市湘江库区水环境状况", "提出饮用水水源一级、二级保护区调整方案"⟩
theorem rule_4f541893adba_10 (e : Evidence) :
    review check_4f541893adba_10 e = .missing ↔ gap check_4f541893adba_10 e :=
  gap_iff check_4f541893adba_10 e
example : tests check_4f541893adba_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第十条（节选）　未列入国家、省公布名录的湿地，市人民政府应当根据湿地保护管理实际情况，制定本市湿地保护目录。
根据实际情况办理
-/
def check_b8f0e46ee953_10 : Rule := ⟨"未列入国家、省公布名录的湿地，市人民政府", .circumstance, "根据湿地保护管理实际情况", "制定本市湿地保护目录"⟩
theorem rule_b8f0e46ee953_10 (e : Evidence) :
    review check_b8f0e46ee953_10 e = .missing ↔ gap check_b8f0e46ee953_10 e :=
  gap_iff check_b8f0e46ee953_10 e
example : tests check_b8f0e46ee953_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十四条（节选）　灰汤地热资源开采，应当按照地热资源自然赋存状况、地质条件和灰汤地热资源保护利用规划，实行总量控制和限量开采，
依明示要求办理
-/
def check_6e79316bbad8_14 : Rule := ⟨"灰汤地热资源开采，", .instruction, "按照地热资源自然赋存状况、地质条件和灰汤地热资源保护利用规划", "实行总量控制和限量开采"⟩
theorem rule_6e79316bbad8_14 (e : Evidence) :
    review check_6e79316bbad8_14 e = .missing ↔ gap check_6e79316bbad8_14 e :=
  gap_iff check_6e79316bbad8_14 e
example : tests check_6e79316bbad8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第八条（节选）　国家机关、企业事业单位及其他组织应当按照有关规定，采取多种形式开展健康教育与健康促进工作。
依明示要求办理
-/
def check_372cb2d91895_8 : Rule := ⟨"国家机关、企业事业单位及其他组织", .instruction, "按照有关规定", "采取多种形式开展健康教育与健康促进工作"⟩
theorem rule_372cb2d91895_8 (e : Evidence) :
    review check_372cb2d91895_8 e = .missing ↔ gap check_372cb2d91895_8 e :=
  gap_iff check_372cb2d91895_8 e
example : tests check_372cb2d91895_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十五条（节选）　政府采购应当按照规定，优先采购综合利用产品和可重复使用产品。
依明示要求办理
-/
def check_9a13eacbc090_15 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购综合利用产品和可重复使用产品"⟩
theorem rule_9a13eacbc090_15 (e : Evidence) :
    review check_9a13eacbc090_15 e = .missing ↔ gap check_9a13eacbc090_15 e :=
  gap_iff check_9a13eacbc090_15 e
example : tests check_9a13eacbc090_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第四十九条（节选）　轨道交通运营单位和其他市容环境卫生责任人应当按照有关规定严格落实城市市容环境卫生工作责任区制度，做好责任区内的市容和环境卫生工作。
依明示要求办理
-/
def check_22e2bec29548_49 : Rule := ⟨"轨道交通运营单位和其他市容环境卫生责任人", .instruction, "按照有关规定严格落实城市市容环境卫生工作责任区制度", "做好责任区内的市容和环境卫生工作"⟩
theorem rule_22e2bec29548_49 (e : Evidence) :
    review check_22e2bec29548_49 e = .missing ↔ gap check_22e2bec29548_49 e :=
  gap_iff check_22e2bec29548_49 e
example : tests check_22e2bec29548_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第五十八条（节选）　轨道交通运营单位应当按照有关规定，建立风险分级管控和隐患排查治理预防制度，
依明示要求办理
-/
def check_22e2bec29548_58 : Rule := ⟨"轨道交通运营单位", .instruction, "按照有关规定", "建立风险分级管控和隐患排查治理预防制度"⟩
theorem rule_22e2bec29548_58 (e : Evidence) :
    review check_22e2bec29548_58 e = .missing ↔ gap check_22e2bec29548_58 e :=
  gap_iff check_22e2bec29548_58 e
example : tests check_22e2bec29548_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第十二条（节选）　文化、自然资源和规划、住房和城乡建设等管理部门应当按照长沙铜官窑遗址保护总体规划及专项保护方案，加强对与长沙铜官窑遗址保护有关的建设项目的审查、监督和对违法建设的查处。
依明示要求办理
-/
def check_ccf8c61819f7_12 : Rule := ⟨"文化、自然资源和规划、住房和城乡建设等管理部门", .instruction, "按照长沙铜官窑遗址保护总体规划及专项保护方案", "加强对与长沙铜官窑遗址保护有关的建设项目的审查、监督和对违法建设的查处"⟩
theorem rule_ccf8c61819f7_12 (e : Evidence) :
    review check_ccf8c61819f7_12 e = .missing ↔ gap check_ccf8c61819f7_12 e :=
  gap_iff check_ccf8c61819f7_12 e
example : tests check_ccf8c61819f7_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
