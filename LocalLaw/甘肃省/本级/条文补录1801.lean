import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十八条（节选）　组织监督抽查的市场监督管理部门应当根据本级监督抽查年度计划，制定监督抽查方案和监督抽查实施细则。
依明示要求办理
-/
def check_23e5babcda3f_18 : Rule := ⟨"组织监督抽查的市场监督管理部门", .instruction, "根据本级监督抽查年度计划", "制定监督抽查方案和监督抽查实施细则"⟩
theorem rule_23e5babcda3f_18 (e : Evidence) :
    review check_23e5babcda3f_18 e = .missing ↔ gap check_23e5babcda3f_18 e :=
  gap_iff check_23e5babcda3f_18 e
example : tests check_23e5babcda3f_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第六条（节选）　县级以上人民政府以及有关部门和单位应当根据营商环境评价结果，及时调整和完善相应的政策措施。
根据实际情况办理
-/
def check_b04f1925291a_6 : Rule := ⟨"县级以上人民政府以及有关部门和单位", .circumstance, "根据营商环境评价结果", "及时调整和完善相应的政策措施"⟩
theorem rule_b04f1925291a_6 (e : Evidence) :
    review check_b04f1925291a_6 e = .missing ↔ gap check_b04f1925291a_6 e :=
  gap_iff check_b04f1925291a_6 e
example : tests check_b04f1925291a_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当结合各自特点，组织开展全民健身活动。
结合特定情况办理
-/
def check_646e60b1800d_7 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .consider, "结合各自特点", "组织开展全民健身活动"⟩
theorem rule_646e60b1800d_7 (e : Evidence) :
    review check_646e60b1800d_7 e = .missing ↔ gap check_646e60b1800d_7 e :=
  gap_iff check_646e60b1800d_7 e
example : tests check_646e60b1800d_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十三条（节选）　国家机关、企业事业单位和其他组织应当结合各自特点，制订体育健身计划，
结合特定情况办理
-/
def check_646e60b1800d_13 : Rule := ⟨"国家机关、企业事业单位和其他组织", .consider, "结合各自特点", "制订体育健身计划"⟩
theorem rule_646e60b1800d_13 (e : Evidence) :
    review check_646e60b1800d_13 e = .missing ↔ gap check_646e60b1800d_13 e :=
  gap_iff check_646e60b1800d_13 e
example : tests check_646e60b1800d_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十六条（节选）　公共图书馆应当按照国家古籍保护有关制度和标准，加强对古籍文献的管理，
依明示要求办理
-/
def check_096982c4a34c_26 : Rule := ⟨"公共图书馆", .instruction, "按照国家古籍保护有关制度和标准", "加强对古籍文献的管理"⟩
theorem rule_096982c4a34c_26 (e : Evidence) :
    review check_096982c4a34c_26 e = .missing ↔ gap check_096982c4a34c_26 e :=
  gap_iff check_096982c4a34c_26 e
example : tests check_096982c4a34c_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第六条（节选）　工会、共青团、妇联、文联、残联、科协等人民团体和有关社会组织应当结合工作实际，做好公共文化服务相关工作。
结合特定情况办理
-/
def check_099eb5788a1e_6 : Rule := ⟨"工会、共青团、妇联、文联、残联、科协等人民团体和有关社会组织", .consider, "结合工作实际", "做好公共文化服务相关工作"⟩
theorem rule_099eb5788a1e_6 (e : Evidence) :
    review check_099eb5788a1e_6 e = .missing ↔ gap check_099eb5788a1e_6 e :=
  gap_iff check_099eb5788a1e_6 e
example : tests check_099eb5788a1e_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十九条（节选）　新建、改建、扩建公路应当按照相关技术标准，统筹规划建设公路交通安全、机电、公路服务管理设施以及其他需要配套建设的公路附属设施，
依明示要求办理
-/
def check_85b302223cfa_19 : Rule := ⟨"新建、改建、扩建公路", .instruction, "按照相关技术标准", "统筹规划建设公路交通安全、机电、公路服务管理设施以及其他需要配套建设的公路附属设施"⟩
theorem rule_85b302223cfa_19 (e : Evidence) :
    review check_85b302223cfa_19 e = .missing ↔ gap check_85b302223cfa_19 e :=
  gap_iff check_85b302223cfa_19 e
example : tests check_85b302223cfa_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十条（节选）　县级以上人民政府交通运输主管部门、公路经营管理单位应当根据地方经济社会发展和服务群众出行的需要，科学规范设置出入口、改造连接线、拓展服务区空间与功能，
根据实际情况办理
-/
def check_85b302223cfa_40 : Rule := ⟨"县级以上人民政府交通运输主管部门、公路经营管理单位", .circumstance, "根据地方经济社会发展和服务群众出行的需要", "科学规范设置出入口、改造连接线、拓展服务区空间与功能"⟩
theorem rule_85b302223cfa_40 (e : Evidence) :
    review check_85b302223cfa_40 e = .missing ↔ gap check_85b302223cfa_40 e :=
  gap_iff check_85b302223cfa_40 e
example : tests check_85b302223cfa_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六十三条（节选）　收费公路收费站应当根据车辆通行需要，设置一定数量的不停车电子收费专用车道。
根据实际情况办理
-/
def check_85b302223cfa_63 : Rule := ⟨"收费公路收费站", .circumstance, "根据车辆通行需要", "设置一定数量的不停车电子收费专用车道"⟩
theorem rule_85b302223cfa_63 (e : Evidence) :
    review check_85b302223cfa_63 e = .missing ↔ gap check_85b302223cfa_63 e :=
  gap_iff check_85b302223cfa_63 e
example : tests check_85b302223cfa_63 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十九条（节选）　兰州市、白银市人民政府和兰州、白银高新区管委会应当结合兰白自创区产业链布局需要，推动各类创新主体建立科技成果转化合作机制，
结合特定情况办理
-/
def check_32685eeb93e6_19 : Rule := ⟨"兰州市、白银市人民政府和兰州、白银高新区管委会", .consider, "结合兰白自创区产业链布局需要", "推动各类创新主体建立科技成果转化合作机制"⟩
theorem rule_32685eeb93e6_19 (e : Evidence) :
    review check_32685eeb93e6_19 e = .missing ↔ gap check_32685eeb93e6_19 e :=
  gap_iff check_32685eeb93e6_19 e
example : tests check_32685eeb93e6_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十七条（节选）　县级以上人民政府应当根据本行政区域内的安全生产状况，组织有关部门按照职责分工加强对生产经营单位的监督管理，
根据实际情况办理
-/
def check_2c9bd9d35166_47 : Rule := ⟨"县级以上人民政府", .circumstance, "根据本行政区域内的安全生产状况", "组织有关部门按照职责分工加强对生产经营单位的监督管理"⟩
theorem rule_2c9bd9d35166_47 (e : Evidence) :
    review check_2c9bd9d35166_47 e = .missing ↔ gap check_2c9bd9d35166_47 e :=
  gap_iff check_2c9bd9d35166_47 e
example : tests check_2c9bd9d35166_47 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第十六条（节选）　居民委员会、村民委员会以及其他社区组织应当结合实际，组织开展全民健身活动。
结合特定情况办理
-/
def check_a6347e270ec6_16 : Rule := ⟨"居民委员会、村民委员会以及其他社区组织", .consider, "结合实际", "组织开展全民健身活动"⟩
theorem rule_a6347e270ec6_16 (e : Evidence) :
    review check_a6347e270ec6_16 e = .missing ↔ gap check_a6347e270ec6_16 e :=
  gap_iff check_a6347e270ec6_16 e
example : tests check_a6347e270ec6_16 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十条（节选）　居民委员会应当根据实际需要，组织居民设立居民议事会、道德评议会等，
根据实际情况办理
-/
def check_2a0cb65e55dd_10 : Rule := ⟨"居民委员会", .circumstance, "根据实际需要", "组织居民设立居民议事会、道德评议会等"⟩
theorem rule_2a0cb65e55dd_10 (e : Evidence) :
    review check_2a0cb65e55dd_10 e = .missing ↔ gap check_2a0cb65e55dd_10 e :=
  gap_iff check_2a0cb65e55dd_10 e
example : tests check_2a0cb65e55dd_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第二十六条（节选）　学校、幼儿园应当根据需要，制定应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案，
根据实际情况办理
-/
def check_48f5db816f89_26 : Rule := ⟨"学校、幼儿园", .circumstance, "根据需要", "制定应对自然灾害、事故灾难、公共卫生事件等突发事件和意外伤害的预案"⟩
theorem rule_48f5db816f89_26 (e : Evidence) :
    review check_48f5db816f89_26 e = .missing ↔ gap check_48f5db816f89_26 e :=
  gap_iff check_48f5db816f89_26 e
example : tests check_48f5db816f89_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十八条（节选）　网信、新闻出版、通信管理、文化旅游、市场监管、公安以及其他有关部门应当根据各自职责，加强对未成年人网络保护工作的监督检查，
依明示要求办理
-/
def check_48f5db816f89_58 : Rule := ⟨"网信、新闻出版、通信管理、文化旅游、市场监管、公安以及其他有关部门", .instruction, "根据各自职责", "加强对未成年人网络保护工作的监督检查"⟩
theorem rule_48f5db816f89_58 (e : Evidence) :
    review check_48f5db816f89_58 e = .missing ↔ gap check_48f5db816f89_58 e :=
  gap_iff check_48f5db816f89_58 e
example : tests check_48f5db816f89_58 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第七十一条（节选）　市场监管、卫生健康、交通运输等相关部门应当按照各自职责，加强对未成年人食品、药品、文具、玩具等产品，
依明示要求办理
-/
def check_48f5db816f89_71 : Rule := ⟨"市场监管、卫生健康、交通运输等相关部门", .instruction, "按照各自职责", "加强对未成年人食品、药品、文具、玩具等产品"⟩
theorem rule_48f5db816f89_71 (e : Evidence) :
    review check_48f5db816f89_71 e = .missing ↔ gap check_48f5db816f89_71 e :=
  gap_iff check_48f5db816f89_71 e
example : tests check_48f5db816f89_71 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第九条（节选）　村民委员会应当根据实际需要，组织村民设立村民议事会、红白理事会、道德评议会、禁毒禁赌会等，
根据实际情况办理
-/
def check_1363eea8ec3d_9 : Rule := ⟨"村民委员会", .circumstance, "根据实际需要", "组织村民设立村民议事会、红白理事会、道德评议会、禁毒禁赌会等"⟩
theorem rule_1363eea8ec3d_9 (e : Evidence) :
    review check_1363eea8ec3d_9 e = .missing ↔ gap check_1363eea8ec3d_9 e :=
  gap_iff check_1363eea8ec3d_9 e
example : tests check_1363eea8ec3d_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第十四条（节选）　县级以上人民政府林业主管部门应当根据森林资源保护发展目标，编制林业发展规划；
根据实际情况办理
-/
def check_f705b04fed9c_14 : Rule := ⟨"县级以上人民政府林业主管部门", .circumstance, "根据森林资源保护发展目标", "编制林业发展规划"⟩
theorem rule_f705b04fed9c_14 (e : Evidence) :
    review check_f705b04fed9c_14 e = .missing ↔ gap check_f705b04fed9c_14 e :=
  gap_iff check_f705b04fed9c_14 e
example : tests check_f705b04fed9c_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第九条（节选）　沙化土地所在地区的各级人民政府应当按照防沙治沙规划，组织有关部门、单位和个人，
依明示要求办理
-/
def check_1355fee6d584_9 : Rule := ⟨"沙化土地所在地区的各级人民政府", .instruction, "按照防沙治沙规划", "组织有关部门、单位和个人"⟩
theorem rule_1355fee6d584_9 (e : Evidence) :
    review check_1355fee6d584_9 e = .missing ↔ gap check_1355fee6d584_9 e :=
  gap_iff check_1355fee6d584_9 e
example : tests check_1355fee6d584_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第九条（节选）　机关、团体、企业事业单位以及其他组织，应当根据工作职责，明确工作目标，
依明示要求办理
-/
def check_977271dc10d2_9 : Rule := ⟨"机关、团体、企业事业单位以及其他组织，", .instruction, "根据工作职责", "明确工作目标"⟩
theorem rule_977271dc10d2_9 (e : Evidence) :
    review check_977271dc10d2_9 e = .missing ↔ gap check_977271dc10d2_9 e :=
  gap_iff check_977271dc10d2_9 e
example : tests check_977271dc10d2_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十四条（节选）　开发区管理机构应当根据省、市（州）开发区总体发展规划和相关国土空间规划，编制本开发区发展规划，
依明示要求办理
-/
def check_a2f21c192f35_14 : Rule := ⟨"开发区管理机构", .instruction, "根据省、市（州）开发区总体发展规划和相关国土空间规划", "编制本开发区发展规划"⟩
theorem rule_a2f21c192f35_14 (e : Evidence) :
    review check_a2f21c192f35_14 e = .missing ↔ gap check_a2f21c192f35_14 e :=
  gap_iff check_a2f21c192f35_14 e
example : tests check_a2f21c192f35_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十七条（节选）　档案馆应当根据经济社会发展和工作需要，加强对档案的研究整理，
根据实际情况办理
-/
def check_bc9a48e43f00_37 : Rule := ⟨"档案馆", .circumstance, "根据经济社会发展和工作需要", "加强对档案的研究整理"⟩
theorem rule_bc9a48e43f00_37 (e : Evidence) :
    review check_bc9a48e43f00_37 e = .missing ↔ gap check_bc9a48e43f00_37 e :=
  gap_iff check_bc9a48e43f00_37 e
example : tests check_bc9a48e43f00_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十六条（节选）　牧区气象台站应当根据牲畜越冬、转场、产羔育幼等牧业生产需要，做好气象服务工作。
根据实际情况办理
-/
def check_5b1655f14cd9_16 : Rule := ⟨"牧区气象台站", .circumstance, "根据牲畜越冬、转场、产羔育幼等牧业生产需要", "做好气象服务工作"⟩
theorem rule_5b1655f14cd9_16 (e : Evidence) :
    review check_5b1655f14cd9_16 e = .missing ↔ gap check_5b1655f14cd9_16 e :=
  gap_iff check_5b1655f14cd9_16 e
example : tests check_5b1655f14cd9_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第八条（节选）　水利工程设施应当按照分级管理的原则，建立管理组织。
依明示要求办理
-/
def check_a3309b8c371f_8 : Rule := ⟨"水利工程设施", .instruction, "按照分级管理的原则", "建立管理组织"⟩
theorem rule_a3309b8c371f_8 (e : Evidence) :
    review check_a3309b8c371f_8 e = .missing ↔ gap check_a3309b8c371f_8 e :=
  gap_iff check_a3309b8c371f_8 e
example : tests check_a3309b8c371f_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第八条（节选）　法律援助志愿者应当按照国家有关规定，开展法律援助服务。
依明示要求办理
-/
def check_a6b504e9dcdb_8 : Rule := ⟨"法律援助志愿者", .instruction, "按照国家有关规定", "开展法律援助服务"⟩
theorem rule_a6b504e9dcdb_8 (e : Evidence) :
    review check_a6b504e9dcdb_8 e = .missing ↔ gap check_a6b504e9dcdb_8 e :=
  gap_iff check_a6b504e9dcdb_8 e
example : tests check_a6b504e9dcdb_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第十三条（节选）　有关部门、单位应当根据本部门本单位岗位需求、履职需要，健全完善领导干部应知应会党内法规和法律法规清单并动态调整，
根据实际情况办理
-/
def check_6c35e2814077_13 : Rule := ⟨"有关部门、单位", .circumstance, "根据本部门本单位岗位需求、履职需要", "健全完善领导干部应知应会党内法规和法律法规清单并动态调整"⟩
theorem rule_6c35e2814077_13 (e : Evidence) :
    review check_6c35e2814077_13 e = .missing ↔ gap check_6c35e2814077_13 e :=
  gap_iff check_6c35e2814077_13 e
example : tests check_6c35e2814077_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十条（节选）　新建、改建、扩建城市道路、桥梁、隧道、涵洞等基础设施时，应当按照国土空间规划，统筹考虑地下电力电缆和其他地下电网设施，
依明示要求办理
-/
def check_24a561237054_10 : Rule := ⟨"新建、改建、扩建城市道路、桥梁、隧道、涵洞等基础设施时，", .instruction, "按照国土空间规划", "统筹考虑地下电力电缆和其他地下电网设施"⟩
theorem rule_24a561237054_10 (e : Evidence) :
    review check_24a561237054_10 e = .missing ↔ gap check_24a561237054_10 e :=
  gap_iff check_24a561237054_10 e
example : tests check_24a561237054_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第十条（节选）　工会、共青团、妇联、残联、工商联、法学会等群团组织应当根据各自职责，发挥自身优势，
依明示要求办理
-/
def check_0a64da2d4846_10 : Rule := ⟨"工会、共青团、妇联、残联、工商联、法学会等群团组织", .instruction, "根据各自职责", "发挥自身优势"⟩
theorem rule_0a64da2d4846_10 (e : Evidence) :
    review check_0a64da2d4846_10 e = .missing ↔ gap check_0a64da2d4846_10 e :=
  gap_iff check_0a64da2d4846_10 e
example : tests check_0a64da2d4846_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十条（节选）　市（州）以上人民政府和自然灾害多发、易发地区的县级人民政府应当根据自然灾害特点、居民人口数量和分布等情况，设立自然灾害救助物资储备库，
根据实际情况办理
-/
def check_341d47226214_20 : Rule := ⟨"市（州）以上人民政府和自然灾害多发、易发地区的县级人民政府", .circumstance, "根据自然灾害特点、居民人口数量和分布等情况", "设立自然灾害救助物资储备库"⟩
theorem rule_341d47226214_20 (e : Evidence) :
    review check_341d47226214_20 e = .missing ↔ gap check_341d47226214_20 e :=
  gap_iff check_341d47226214_20 e
example : tests check_341d47226214_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十三条（节选）　工会、共产主义青年团、妇女联合会应当结合各自工作对象特点，组织开展禁毒宣传教育。
结合特定情况办理
-/
def check_1856cfe5cbc9_13 : Rule := ⟨"工会、共产主义青年团、妇女联合会", .consider, "结合各自工作对象特点", "组织开展禁毒宣传教育"⟩
theorem rule_1856cfe5cbc9_13 (e : Evidence) :
    review check_1856cfe5cbc9_13 e = .missing ↔ gap check_1856cfe5cbc9_13 e :=
  gap_iff check_1856cfe5cbc9_13 e
example : tests check_1856cfe5cbc9_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十三条（节选）　工会、共青团、妇联、社科联等群众组织应当根据自身特点和所联系群体的实际，组织开展多种形式的科普活动。
根据实际情况办理
-/
def check_2745e50a0608_23 : Rule := ⟨"工会、共青团、妇联、社科联等群众组织", .circumstance, "根据自身特点和所联系群体的实际", "组织开展多种形式的科普活动"⟩
theorem rule_2745e50a0608_23 (e : Evidence) :
    review check_2745e50a0608_23 e = .missing ↔ gap check_2745e50a0608_23 e :=
  gap_iff check_2745e50a0608_23 e
example : tests check_2745e50a0608_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十条（节选）　属于不可移动红色资源的，县级以上人民政府应当根据红色资源的规模、内容以及周围环境的历史和现实情况，合理划定保护范围，
根据实际情况办理
-/
def check_746700117999_20 : Rule := ⟨"属于不可移动红色资源的，县级以上人民政府", .circumstance, "根据红色资源的规模、内容以及周围环境的历史和现实情况", "合理划定保护范围"⟩
theorem rule_746700117999_20 (e : Evidence) :
    review check_746700117999_20 e = .missing ↔ gap check_746700117999_20 e :=
  gap_iff check_746700117999_20 e
example : tests check_746700117999_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他社会组织应当按照各自职责，做好老年人权益保障工作。
依明示要求办理
-/
def check_7f384622ee36_8 : Rule := ⟨"国家机关、社会团体、企业事业单位和其他社会组织", .instruction, "按照各自职责", "做好老年人权益保障工作"⟩
theorem rule_7f384622ee36_8 (e : Evidence) :
    review check_7f384622ee36_8 e = .missing ↔ gap check_7f384622ee36_8 e :=
  gap_iff check_7f384622ee36_8 e
example : tests check_7f384622ee36_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百零一条（节选）　公安机关交通管理部门依法实施罚款的行政处罚，应当依照有关法律、行政法规的规定，实施罚款决定与罚款收缴分离。
依明示要求办理
-/
def check_00d78b626194_101 : Rule := ⟨"公安机关交通管理部门依法实施罚款的行政处罚，", .instruction, "依照有关法律、行政法规的规定", "实施罚款决定与罚款收缴分离"⟩
theorem rule_00d78b626194_101 (e : Evidence) :
    review check_00d78b626194_101 e = .missing ↔ gap check_00d78b626194_101 e :=
  gap_iff check_00d78b626194_101 e
example : tests check_00d78b626194_101 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第五十五条（节选）　邮政企业、快递企业应当根据国家有关规定和邮政管理部门的要求报告企业有关经营、服务质量和从业人员权益保护等情况，提供准确、完备的统计数据和其他相关资料。
根据实际情况办理
-/
def check_8bdce6e75612_55 : Rule := ⟨"邮政企业、快递企业", .circumstance, "根据国家有关规定和邮政管理部门的要求报告企业有关经营、服务质量和从业人员权益保护等情况", "提供准确、完备的统计数据和其他相关资料"⟩
theorem rule_8bdce6e75612_55 (e : Evidence) :
    review check_8bdce6e75612_55 e = .missing ↔ gap check_8bdce6e75612_55 e :=
  gap_iff check_8bdce6e75612_55 e
example : tests check_8bdce6e75612_55 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第四条（节选）　高标准农田建设管理工作应当按照省负总责、市县抓落实、公众参与的总体要求，建立健全政府主导、农业农村部门牵头、各有关部门协作、上下联动的工作机制。
依明示要求办理
-/
def check_49d6357abb60_4 : Rule := ⟨"高标准农田建设管理工作", .instruction, "按照省负总责、市县抓落实、公众参与的总体要求", "建立健全政府主导、农业农村部门牵头、各有关部门协作、上下联动的工作机制"⟩
theorem rule_49d6357abb60_4 (e : Evidence) :
    review check_49d6357abb60_4 e = .missing ↔ gap check_49d6357abb60_4 e :=
  gap_iff check_49d6357abb60_4 e
example : tests check_49d6357abb60_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第二十条（节选）　高标准农田项目建设应当按照国家和本省规定的程序规范，开展项目前期准备、申报审批、招标投标、工程施工和监理、竣工验收、上图入库、监督检查、移交管护等工作。
依明示要求办理
-/
def check_49d6357abb60_20 : Rule := ⟨"高标准农田项目建设", .instruction, "按照国家和本省规定的程序规范", "开展项目前期准备、申报审批、招标投标、工程施工和监理、竣工验收、上图入库、监督检查、移交管护等工作"⟩
theorem rule_49d6357abb60_20 (e : Evidence) :
    review check_49d6357abb60_20 e = .missing ↔ gap check_49d6357abb60_20 e :=
  gap_iff check_49d6357abb60_20 e
example : tests check_49d6357abb60_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第十四条（节选）　省人民政府自然资源主管部门应当根据全国国土空间规划纲要、国家层面相关规划、本省国土空间规划、甘肃省黄河流域生态保护和高质量发展规划，组织编制甘肃省黄河流域国土空间规划，
依明示要求办理
-/
def check_480693c61ae8_14 : Rule := ⟨"省人民政府自然资源主管部门", .instruction, "根据全国国土空间规划纲要、国家层面相关规划、本省国土空间规划、甘肃省黄河流域生态保护和高质量发展规划", "组织编制甘肃省黄河流域国土空间规划"⟩
theorem rule_480693c61ae8_14 (e : Evidence) :
    review check_480693c61ae8_14 e = .missing ↔ gap check_480693c61ae8_14 e :=
  gap_iff check_480693c61ae8_14 e
example : tests check_480693c61ae8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
