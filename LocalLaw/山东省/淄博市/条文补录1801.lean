import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第五条（节选）　发展改革、国土资源、住房和城乡建设、城市管理和行政执法、公安机关交通管理等有关部门和镇人民政府、街道办事处，应当按照各自职责，做好城乡规划管理的相关工作。
依明示要求办理
-/
def check_06f1855bafa6_5 : Rule := ⟨"发展改革、国土资源、住房和城乡建设、城市管理和行政执法、公安机关交通管理等有关部门和镇人民政府、街道办事处，", .instruction, "按照各自职责", "做好城乡规划管理的相关工作"⟩
theorem rule_06f1855bafa6_5 (e : Evidence) :
    review check_06f1855bafa6_5 e = .missing ↔ gap check_06f1855bafa6_5 e :=
  gap_iff check_06f1855bafa6_5 e
example : tests check_06f1855bafa6_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第十三条（节选）　市、县人民政府应当按照有关规定推行规划行政审批与技术审查分离制度，加强规划管理政策研究和规划管理系统信息化建设，
依明示要求办理
-/
def check_06f1855bafa6_13 : Rule := ⟨"市、县人民政府", .instruction, "按照有关规定推行规划行政审批与技术审查分离制度", "加强规划管理政策研究和规划管理系统信息化建设"⟩
theorem rule_06f1855bafa6_13 (e : Evidence) :
    review check_06f1855bafa6_13 e = .missing ↔ gap check_06f1855bafa6_13 e :=
  gap_iff check_06f1855bafa6_13 e
example : tests check_06f1855bafa6_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十五条（节选）　新建城镇居住区应当按照每一百户不低于二十平方米、单体建筑面积不少于三百五十平方米的标准，集中规划建设社区养老服务设施，
依明示要求办理
-/
def check_027ede070cb1_15 : Rule := ⟨"新建城镇居住区", .instruction, "按照每一百户不低于二十平方米、单体建筑面积不少于三百五十平方米的标准", "集中规划建设社区养老服务设施"⟩
theorem rule_027ede070cb1_15 (e : Evidence) :
    review check_027ede070cb1_15 e = .missing ↔ gap check_027ede070cb1_15 e :=
  gap_iff check_027ede070cb1_15 e
example : tests check_027ede070cb1_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第十四条（节选）　新建、改建、扩建城市排水管网时，应当根据本地降雨规律和暴雨内涝风险情况，明确排水出路与分区，
根据实际情况办理
-/
def check_a706f4520460_14 : Rule := ⟨"新建、改建、扩建城市排水管网时，", .circumstance, "根据本地降雨规律和暴雨内涝风险情况", "明确排水出路与分区"⟩
theorem rule_a706f4520460_14 (e : Evidence) :
    review check_a706f4520460_14 e = .missing ↔ gap check_a706f4520460_14 e :=
  gap_iff check_a706f4520460_14 e
example : tests check_a706f4520460_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十四条（节选）　市、区县水行政主管部门应当根据批准的水功能区对水质的要求和水体的自然净化能力，核定该水域的纳污能力，
根据实际情况办理
-/
def check_dc53312064fc_24 : Rule := ⟨"市、区县水行政主管部门", .circumstance, "根据批准的水功能区对水质的要求和水体的自然净化能力", "核定该水域的纳污能力"⟩
theorem rule_dc53312064fc_24 (e : Evidence) :
    review check_dc53312064fc_24 e = .missing ↔ gap check_dc53312064fc_24 e :=
  gap_iff check_dc53312064fc_24 e
example : tests check_dc53312064fc_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十五条（节选）　市、区县人民政府应当根据本行政区域内的水资源状况，合理调整农业生产布局、农作物种植结构和林、牧、渔业用水结构，
根据实际情况办理
-/
def check_dc53312064fc_45 : Rule := ⟨"市、区县人民政府", .circumstance, "根据本行政区域内的水资源状况", "合理调整农业生产布局、农作物种植结构和林、牧、渔业用水结构"⟩
theorem rule_dc53312064fc_45 (e : Evidence) :
    review check_dc53312064fc_45 e = .missing ↔ gap check_dc53312064fc_45 e :=
  gap_iff check_dc53312064fc_45 e
example : tests check_dc53312064fc_45 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第十七条（节选）　幼儿园、中小学校、福利院、养老院、特殊教育学校应当根据本单位人员特点，开展消防安全教育，
根据实际情况办理
-/
def check_7e20130375a1_17 : Rule := ⟨"幼儿园、中小学校、福利院、养老院、特殊教育学校", .circumstance, "根据本单位人员特点", "开展消防安全教育"⟩
theorem rule_7e20130375a1_17 (e : Evidence) :
    review check_7e20130375a1_17 e = .missing ↔ gap check_7e20130375a1_17 e :=
  gap_iff check_7e20130375a1_17 e
example : tests check_7e20130375a1_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十四条（节选）　公安、交通运输、环境保护、卫生、安监、人防、质监、气象、供水、供电、供气、通信、医疗救护等有关部门和单位，应当按照职责分工，共同做好灭火和应急救援工作。
依明示要求办理
-/
def check_7e20130375a1_44 : Rule := ⟨"公安、交通运输、环境保护、卫生、安监、人防、质监、气象、供水、供电、供气、通信、医疗救护等有关部门和单位，", .instruction, "按照职责分工", "共同做好灭火和应急救援工作"⟩
theorem rule_7e20130375a1_44 (e : Evidence) :
    review check_7e20130375a1_44 e = .missing ↔ gap check_7e20130375a1_44 e :=
  gap_iff check_7e20130375a1_44 e
example : tests check_7e20130375a1_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第二十四条（节选）　市、区县人民政府以及相关部门应当依照国家有关规定，及时向社会发布生活饮用水污染事件和处置情况的相关信息。
依明示要求办理
-/
def check_7b057df54041_24 : Rule := ⟨"市、区县人民政府以及相关部门", .instruction, "依照国家有关规定", "及时向社会发布生活饮用水污染事件和处置情况的相关信息"⟩
theorem rule_7b057df54041_24 (e : Evidence) :
    review check_7b057df54041_24 e = .missing ↔ gap check_7b057df54041_24 e :=
  gap_iff check_7b057df54041_24 e
example : tests check_7b057df54041_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第四条（节选）　县人民政府有关行政部门、生态环境部门，有关镇人民政府、街道办事处应当按照各自职责，协同做好水库的保护工作。
依明示要求办理
-/
def check_4acb9d271eeb_4 : Rule := ⟨"县人民政府有关行政部门、生态环境部门，有关镇人民政府、街道办事处", .instruction, "按照各自职责", "协同做好水库的保护工作"⟩
theorem rule_4acb9d271eeb_4 (e : Evidence) :
    review check_4acb9d271eeb_4 e = .missing ↔ gap check_4acb9d271eeb_4 e :=
  gap_iff check_4acb9d271eeb_4 e
example : tests check_4acb9d271eeb_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第十一条（节选）　生态环境部门组织编制源头水保护区水污染防治规划时，应当根据县水行政主管部门的意见，确定水库及流域水环境容量，
根据实际情况办理
-/
def check_4acb9d271eeb_11 : Rule := ⟨"生态环境部门组织编制源头水保护区水污染防治规划时，", .circumstance, "根据县水行政主管部门的意见", "确定水库及流域水环境容量"⟩
theorem rule_4acb9d271eeb_11 (e : Evidence) :
    review check_4acb9d271eeb_11 e = .missing ↔ gap check_4acb9d271eeb_11 e :=
  gap_iff check_4acb9d271eeb_11 e
example : tests check_4acb9d271eeb_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十四条（节选）　市、区县人民政府应当根据陶瓷琉璃产业发展基础和资源环境承载力实际，规划建设陶瓷琉璃产业集聚区、产业园区，
根据实际情况办理
-/
def check_d51f1da6bd51_14 : Rule := ⟨"市、区县人民政府", .circumstance, "根据陶瓷琉璃产业发展基础和资源环境承载力实际", "规划建设陶瓷琉璃产业集聚区、产业园区"⟩
theorem rule_d51f1da6bd51_14 (e : Evidence) :
    review check_d51f1da6bd51_14 e = .missing ↔ gap check_d51f1da6bd51_14 e :=
  gap_iff check_d51f1da6bd51_14 e
example : tests check_d51f1da6bd51_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
