import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第七条（节选）　代表在闭会期间提出的建议、批评和意见，由自治区人大常委会代表工作机构受理并及时交办。
办理管理主体
-/
def check_845ea936d5af_7 : Rule := ⟨"代表在闭会期间提出的建议、批评和意见，", "自治区人大常委会代表工作机构", .administer, "受理并及时交办", false, false⟩
theorem rule_845ea936d5af_7 (e : Evidence) :
    review check_845ea936d5af_7 e = .missing ↔ gap check_845ea936d5af_7 e :=
  gap_iff check_845ea936d5af_7 e
example : tests check_845ea936d5af_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十四条（节选）　代表提出的建议、批评和意见要求撤回的，由交办单位通知承办单位，
公告发布主体
-/
def check_845ea936d5af_14 : Rule := ⟨"代表提出的建议、批评和意见要求撤回的，", "交办单位", .publish, "通知承办单位", false, false⟩
theorem rule_845ea936d5af_14 (e : Evidence) :
    review check_845ea936d5af_14 e = .missing ↔ gap check_845ea936d5af_14 e :=
  gap_iff check_845ea936d5af_14 e
example : tests check_845ea936d5af_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十六条（节选）　自治区人大常委会监督、检查代表建议、批评和意见的办理工作，具体工作由自治区人大常委会代表工作机构负责。
办理管理主体
-/
def check_845ea936d5af_16 : Rule := ⟨"自治区人大常委会监督、检查代表建议、批评和意见的办理工作，具体工作", "自治区人大常委会代表工作机构", .administer, "负责", false, false⟩
theorem rule_845ea936d5af_16 (e : Evidence) :
    review check_845ea936d5af_16 e = .missing ↔ gap check_845ea936d5af_16 e :=
  gap_iff check_845ea936d5af_16 e
example : tests check_845ea936d5af_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十三条（节选）　自治区主席、高级人民法院院长、人民检察院检察长提请的人事任免案，一般应在自治区人大常委会举行会议的15日以前提出，由自治区人大常委会主任会议决定提请自治区人大常委会会议审议。
决定审批主体
-/
def check_6075cdd2f89f_13 : Rule := ⟨"自治区主席、高级人民法院院长、人民检察院检察长提请的人事任免案，一般应在自治区人大常委会举行会议的15日以前提出，", "自治区人大常委会主任会议", .decide, "决定提请自治区人大常委会会议审议", false, false⟩
theorem rule_6075cdd2f89f_13 (e : Evidence) :
    review check_6075cdd2f89f_13 e = .missing ↔ gap check_6075cdd2f89f_13 e :=
  gap_iff check_6075cdd2f89f_13 e
example : tests check_6075cdd2f89f_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十五条（节选）　自治区人大常委会人事任免的具体工作，由自治区人大常委会代表人事选举工作委员会负责。
办理管理主体
-/
def check_6075cdd2f89f_15 : Rule := ⟨"自治区人大常委会人事任免的具体工作，", "自治区人大常委会代表人事选举工作委员会", .administer, "负责", false, false⟩
theorem rule_6075cdd2f89f_15 (e : Evidence) :
    review check_6075cdd2f89f_15 e = .missing ↔ gap check_6075cdd2f89f_15 e :=
  gap_iff check_6075cdd2f89f_15 e
example : tests check_6075cdd2f89f_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十九条（节选）　宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_6075cdd2f89f_19 : Rule := ⟨"宣誓仪式", "自治区人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_6075cdd2f89f_19 (e : Evidence) :
    review check_6075cdd2f89f_19 e = .missing ↔ gap check_6075cdd2f89f_19 e :=
  gap_iff check_6075cdd2f89f_19 e
example : tests check_6075cdd2f89f_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第二十一条（节选）　自治区人大常委会任命的国家机关工作人员，由自治区人大常委会颁发主任签署的任命书。
办理管理主体
-/
def check_6075cdd2f89f_21 : Rule := ⟨"自治区人大常委会任命的国家机关工作人员，", "自治区人大常委会", .administer, "颁发主任签署的任命书", false, false⟩
theorem rule_6075cdd2f89f_21 (e : Evidence) :
    review check_6075cdd2f89f_21 e = .missing ↔ gap check_6075cdd2f89f_21 e :=
  gap_iff check_6075cdd2f89f_21 e
example : tests check_6075cdd2f89f_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会关于对法律、法规实施情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804caaf466c
原文节选
第十四条（节选）　执法检查报告由自治区人民代表大会常务委员会主任会议决定提请自治区人民代表大会常务委员会审议。
决定审批主体
-/
def check_f30a440b444a_14 : Rule := ⟨"执法检查报告", "自治区人民代表大会常务委员会主任会议", .decide, "决定提请自治区人民代表大会常务委员会审议", false, false⟩
theorem rule_f30a440b444a_14 (e : Evidence) :
    review check_f30a440b444a_14 e = .missing ↔ gap check_f30a440b444a_14 e :=
  gap_iff check_f30a440b444a_14 e
example : tests check_f30a440b444a_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第五条（节选）　会议召开的日期由主任会议决定。
决定审批主体
-/
def check_fa0928595963_5 : Rule := ⟨"会议召开的日期", "主任会议", .decide, "决定", false, false⟩
theorem rule_fa0928595963_5 (e : Evidence) :
    review check_fa0928595963_5 e = .missing ↔ gap check_fa0928595963_5 e :=
  gap_iff check_fa0928595963_5 e
example : tests check_fa0928595963_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第八条（节选）　常务委员会会议议程草案由主任会议拟订，
制定编制主体
-/
def check_fa0928595963_8 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟订", false, false⟩
theorem rule_fa0928595963_8 (e : Evidence) :
    review check_fa0928595963_8 e = .missing ↔ gap check_fa0928595963_8 e :=
  gap_iff check_fa0928595963_8 e
example : tests check_fa0928595963_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第十四条（节选）　分组名单由常务委员会办事机构拟定，
制定编制主体
-/
def check_fa0928595963_14 : Rule := ⟨"分组名单", "常务委员会办事机构", .prepare, "拟定", false, false⟩
theorem rule_fa0928595963_14 (e : Evidence) :
    review check_fa0928595963_14 e = .missing ↔ gap check_fa0928595963_14 e :=
  gap_iff check_fa0928595963_14 e
example : tests check_fa0928595963_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十三条（节选）　常务委员会决定自治区人民检察院代理检察长的人选，由常务委员会和自治区人民检察院分别报全国人民代表大会常务委员会和最高人民检察院备案。
办理管理主体
-/
def check_fa0928595963_43 : Rule := ⟨"常务委员会决定自治区人民检察院代理检察长的人选，", "常务委员会和自治区人民检察院分别报全国人民代表大会常务委员会和最高人民检察院", .administer, "备案", false, false⟩
theorem rule_fa0928595963_43 (e : Evidence) :
    review check_fa0928595963_43 e = .missing ↔ gap check_fa0928595963_43 e :=
  gap_iff check_fa0928595963_43 e
example : tests check_fa0928595963_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十四条（节选）　常务委员会接受常务委员会组成人员、自治区主席和副主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长、专门委员会组成人员的辞职请求，由常务委员会报自治区人民代表大会备案。
办理管理主体
-/
def check_fa0928595963_44 : Rule := ⟨"常务委员会接受常务委员会组成人员、自治区主席和副主席、自治区监察委员会主任、自治区高级人民法院院长、自治区人民检察院检察长、专门委员会组成人员的辞职请求，", "常务委员会报自治区人民代表大会", .administer, "备案", false, false⟩
theorem rule_fa0928595963_44 (e : Evidence) :
    review check_fa0928595963_44 e = .missing ↔ gap check_fa0928595963_44 e :=
  gap_iff check_fa0928595963_44 e
example : tests check_fa0928595963_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十六条（节选）　向本级人民代表大会代表通报和向社会公布的内容、方式，由主任会议决定。
决定审批主体
-/
def check_fa0928595963_46 : Rule := ⟨"向本级人民代表大会代表通报和向社会公布的内容、方式，", "主任会议", .decide, "决定", false, false⟩
theorem rule_fa0928595963_46 (e : Evidence) :
    review check_fa0928595963_46 e = .missing ↔ gap check_fa0928595963_46 e :=
  gap_iff check_fa0928595963_46 e
example : tests check_fa0928595963_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十一条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_e0f536742ce6_21 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_e0f536742ce6_21 (e : Evidence) :
    review check_e0f536742ce6_21 e = .missing ↔ gap check_e0f536742ce6_21 e :=
  gap_iff check_e0f536742ce6_21 e
example : tests check_e0f536742ce6_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第二十九条（节选）　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，
决定审批主体
-/
def check_e0f536742ce6_29 : Rule := ⟨"法规草案修改稿经各代表团审议，", "法制委员会根据各代表团", .decide, "审议意见进行修改", false, false⟩
theorem rule_e0f536742ce6_29 (e : Evidence) :
    review check_e0f536742ce6_29 e = .missing ↔ gap check_e0f536742ce6_29 e :=
  gap_iff check_e0f536742ce6_29 e
example : tests check_e0f536742ce6_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第六十条（节选）　自治区人民代表大会通过的地方性法规，由主席团发布自治区人民代表大会公告予以公布。
公告发布主体
-/
def check_e0f536742ce6_60 : Rule := ⟨"自治区人民代表大会通过的地方性法规，", "主席团发布自治区人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_e0f536742ce6_60 (e : Evidence) :
    review check_e0f536742ce6_60 e = .missing ↔ gap check_e0f536742ce6_60 e :=
  gap_iff check_e0f536742ce6_60 e
example : tests check_e0f536742ce6_60 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第二十八条（节选）　特定行业、专业领域的纠纷一般由相应的行业性、专业性人民调解组织受理。
办理管理主体
-/
def check_396b79cd5006_28 : Rule := ⟨"特定行业、专业领域的纠纷一般", "相应的行业性、专业性人民调解组织", .administer, "受理", false, false⟩
theorem rule_396b79cd5006_28 (e : Evidence) :
    review check_396b79cd5006_28 e = .missing ↔ gap check_396b79cd5006_28 e :=
  gap_iff check_396b79cd5006_28 e
example : tests check_396b79cd5006_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十五条（节选）　公路建设用地的土地补偿费、安置补助费、地上附着物和青苗补偿费等费用标准按照《西藏自治区实施〈中华人民共和国土地管理法〉办法》，由工程项目所在地县级人民政府负责实施；
办理管理主体
-/
def check_e82a8b2dd0b1_15 : Rule := ⟨"公路建设用地的土地补偿费、安置补助费、地上附着物和青苗补偿费等费用标准按照《西藏自治区实施〈中华人民共和国土地管理法〉办法》，", "工程项目所在地县级人民政府", .administer, "负责实施", false, false⟩
theorem rule_e82a8b2dd0b1_15 (e : Evidence) :
    review check_e82a8b2dd0b1_15 e = .missing ↔ gap check_e82a8b2dd0b1_15 e :=
  gap_iff check_e82a8b2dd0b1_15 e
example : tests check_e82a8b2dd0b1_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十四条（节选）　补选的县级以上地方各级人民代表大会的代表资格，由各该级人民代表大会常务委员会代表资格审查委员会审查，
决定审批主体
-/
def check_41dd7a62095c_14 : Rule := ⟨"补选的县级以上地方各级人民代表大会的代表资格，", "各该级人民代表大会常务委员会代表资格审查委员会", .decide, "审查", false, false⟩
theorem rule_41dd7a62095c_14 (e : Evidence) :
    review check_41dd7a62095c_14 e = .missing ↔ gap check_41dd7a62095c_14 e :=
  gap_iff check_41dd7a62095c_14 e
example : tests check_41dd7a62095c_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第十六条（节选）　重大疑难问题，由主任会议决定处理办法；
决定审批主体
-/
def check_89497bbd3ef3_16 : Rule := ⟨"重大疑难问题，", "主任会议", .decide, "决定处理办法", false, false⟩
theorem rule_89497bbd3ef3_16 (e : Evidence) :
    review check_89497bbd3ef3_16 e = .missing ↔ gap check_89497bbd3ef3_16 e :=
  gap_iff check_89497bbd3ef3_16 e
example : tests check_89497bbd3ef3_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十三条（节选）　具体标准由自治区人民政府制定。
制定编制主体
-/
def check_b7c3d480147a_43 : Rule := ⟨"具体标准", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_b7c3d480147a_43 (e : Evidence) :
    review check_b7c3d480147a_43 e = .missing ↔ gap check_b7c3d480147a_43 e :=
  gap_iff check_b7c3d480147a_43 e
example : tests check_b7c3d480147a_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十五条（节选）　具体办法由自治区人民政府制定。
制定编制主体
-/
def check_b7c3d480147a_45 : Rule := ⟨"具体办法", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_b7c3d480147a_45 (e : Evidence) :
    review check_b7c3d480147a_45 e = .missing ↔ gap check_b7c3d480147a_45 e :=
  gap_iff check_b7c3d480147a_45 e
example : tests check_b7c3d480147a_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十六条（节选）　县级以上人民代表大会的解放军代表名额，由本级人民代表大会常务委员会确定。
决定审批主体
-/
def check_758e72528b0c_16 : Rule := ⟨"县级以上人民代表大会的解放军代表名额，", "本级人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_758e72528b0c_16 (e : Evidence) :
    review check_758e72528b0c_16 e = .missing ↔ gap check_758e72528b0c_16 e :=
  gap_iff check_758e72528b0c_16 e
example : tests check_758e72528b0c_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十条（节选）　补选工作由本级人民代表大会常务委员会组织。
组织实施主体
-/
def check_758e72528b0c_60 : Rule := ⟨"补选工作", "本级人民代表大会常务委员会", .organize, "组织", false, false⟩
theorem rule_758e72528b0c_60 (e : Evidence) :
    review check_758e72528b0c_60 e = .missing ↔ gap check_758e72528b0c_60 e :=
  gap_iff check_758e72528b0c_60 e
example : tests check_758e72528b0c_60 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十一条（节选）　补选工作由本级人民代表大会主席团组织。
组织实施主体
-/
def check_758e72528b0c_61 : Rule := ⟨"补选工作", "本级人民代表大会主席团", .organize, "组织", false, false⟩
theorem rule_758e72528b0c_61 (e : Evidence) :
    review check_758e72528b0c_61 e = .missing ↔ gap check_758e72528b0c_61 e :=
  gap_iff check_758e72528b0c_61 e
example : tests check_758e72528b0c_61 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十条（节选）　人大常委会年度监督工作计划由常委会办事机构印发常委会组成人员和本级人民政府、监察委员会、人民法院、人民检察院以及人大专门委员会和常委会工作机构。
公告发布主体
-/
def check_f88e84215aea_10 : Rule := ⟨"人大常委会年度监督工作计划", "常委会办事机构", .publish, "印发常委会组成人员和本级人民政府、监察委员会、人民法院、人民检察院以及人大专门委员会和常委会工作机构", false, false⟩
theorem rule_f88e84215aea_10 (e : Evidence) :
    review check_f88e84215aea_10 e = .missing ↔ gap check_f88e84215aea_10 e :=
  gap_iff check_f88e84215aea_10 e
example : tests check_f88e84215aea_10 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第四十七条（节选）　列入监督工作计划的专题调研的成果处理，由主任会议决定。
决定审批主体
-/
def check_f88e84215aea_47 : Rule := ⟨"列入监督工作计划的专题调研的成果处理，", "主任会议", .decide, "决定", false, false⟩
theorem rule_f88e84215aea_47 (e : Evidence) :
    review check_f88e84215aea_47 e = .missing ↔ gap check_f88e84215aea_47 e :=
  gap_iff check_f88e84215aea_47 e
example : tests check_f88e84215aea_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十条（节选）　自治区国土空间总体规划由自治区人民政府组织编制，
组织实施主体
-/
def check_b0e19c782bc7_10 : Rule := ⟨"自治区国土空间总体规划", "自治区人民政府", .organize, "组织编制", false, false⟩
theorem rule_b0e19c782bc7_10 (e : Evidence) :
    review check_b0e19c782bc7_10 e = .missing ↔ gap check_b0e19c782bc7_10 e :=
  gap_iff check_b0e19c782bc7_10 e
example : tests check_b0e19c782bc7_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第六十三条（节选）　就业困难人员的具体范围，由自治区人民政府另行规定。
制定编制主体
-/
def check_c2c340bb3ca0_63 : Rule := ⟨"就业困难人员的具体范围，", "自治区人民政府", .prepare, "规定", false, true⟩
theorem rule_c2c340bb3ca0_63 (e : Evidence) :
    review check_c2c340bb3ca0_63 e = .missing ↔ gap check_c2c340bb3ca0_63 e :=
  gap_iff check_c2c340bb3ca0_63 e
example : tests check_c2c340bb3ca0_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十五条（节选）　普通中小学和职业中学教师的培训，由各级教育行政部门负责。
办理管理主体
-/
def check_6ebbc5830e5a_15 : Rule := ⟨"普通中小学和职业中学教师的培训，", "各级教育行政部门", .administer, "负责", false, false⟩
theorem rule_6ebbc5830e5a_15 (e : Evidence) :
    review check_6ebbc5830e5a_15 e = .missing ↔ gap check_6ebbc5830e5a_15 e :=
  gap_iff check_6ebbc5830e5a_15 e
example : tests check_6ebbc5830e5a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第二十七条（节选）　本办法由自治区教育行政部门负责解释。
办理管理主体
-/
def check_6ebbc5830e5a_27 : Rule := ⟨"本办法", "自治区教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_6ebbc5830e5a_27 (e : Evidence) :
    review check_6ebbc5830e5a_27 e = .missing ↔ gap check_6ebbc5830e5a_27 e :=
  gap_iff check_6ebbc5830e5a_27 e
example : tests check_6ebbc5830e5a_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十九条（节选）　村民委员会成员的任期和离任经济责任审计，由乡、民族乡、镇人民政府负责组织，
办理管理主体
-/
def check_d25459ebc595_29 : Rule := ⟨"村民委员会成员的任期和离任经济责任审计，", "乡、民族乡、镇人民政府", .administer, "负责组织", false, false⟩
theorem rule_d25459ebc595_29 (e : Evidence) :
    review check_d25459ebc595_29 e = .missing ↔ gap check_d25459ebc595_29 e :=
  gap_iff check_d25459ebc595_29 e
example : tests check_d25459ebc595_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第九条（节选）　专项资金由自治区政府统筹规划，
组织实施主体
-/
def check_1dfd55235607_9 : Rule := ⟨"专项资金", "自治区政府", .organize, "统筹规划", false, false⟩
theorem rule_1dfd55235607_9 (e : Evidence) :
    review check_1dfd55235607_9 e = .missing ↔ gap check_1dfd55235607_9 e :=
  gap_iff check_1dfd55235607_9 e
example : tests check_1dfd55235607_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十八条（节选）　医疗、保健机构和人员开展遗传病诊断和产前诊断的，由自治区卫生健康行政部门审批；
决定审批主体
-/
def check_2d3f842df26e_18 : Rule := ⟨"医疗、保健机构和人员开展遗传病诊断和产前诊断的，", "自治区卫生健康行政部门", .decide, "审批", false, false⟩
theorem rule_2d3f842df26e_18 (e : Evidence) :
    review check_2d3f842df26e_18 e = .missing ↔ gap check_2d3f842df26e_18 e :=
  gap_iff check_2d3f842df26e_18 e
example : tests check_2d3f842df26e_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十九条（节选）　本办法应用中的具体问题由自治区人民政府负责解释。
办理管理主体
-/
def check_2d3f842df26e_29 : Rule := ⟨"本办法应用中的具体问题", "自治区人民政府", .administer, "负责解释", false, false⟩
theorem rule_2d3f842df26e_29 (e : Evidence) :
    review check_2d3f842df26e_29 e = .missing ↔ gap check_2d3f842df26e_29 e :=
  gap_iff check_2d3f842df26e_29 e
example : tests check_2d3f842df26e_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十条（节选）　灌溉、防洪、抗旱、供水、水力发电、水资源保护、水文、节约用水等专业规划，由县级以上人民政府有关部门组织编制，
组织实施主体
-/
def check_2a384ddce6c1_10 : Rule := ⟨"灌溉、防洪、抗旱、供水、水力发电、水资源保护、水文、节约用水等专业规划，", "县级以上人民政府有关部门", .organize, "组织编制", false, false⟩
theorem rule_2a384ddce6c1_10 (e : Evidence) :
    review check_2a384ddce6c1_10 e = .missing ↔ gap check_2a384ddce6c1_10 e :=
  gap_iff check_2a384ddce6c1_10 e
example : tests check_2a384ddce6c1_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第四条（节选）　江河、湖泊等水域的渔业，按照行政区划由县级以上人民政府渔业行政主管部门监督管理；
办理管理主体
-/
def check_aa2f8c3a4e9c_4 : Rule := ⟨"江河、湖泊等水域的渔业，按照行政区划", "县级以上人民政府渔业行政主管部门", .administer, "监督管理", false, false⟩
theorem rule_aa2f8c3a4e9c_4 (e : Evidence) :
    review check_aa2f8c3a4e9c_4 e = .missing ↔ gap check_aa2f8c3a4e9c_4 e :=
  gap_iff check_aa2f8c3a4e9c_4 e
example : tests check_aa2f8c3a4e9c_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十六条（节选）　对江河、湖泊鱼类及其他水生动植物资源的限额，由自治区人民政府渔业行政主管部门核定。
决定审批主体
-/
def check_aa2f8c3a4e9c_16 : Rule := ⟨"对江河、湖泊鱼类及其他水生动植物资源的限额，", "自治区人民政府渔业行政主管部门", .decide, "核定", false, false⟩
theorem rule_aa2f8c3a4e9c_16 (e : Evidence) :
    review check_aa2f8c3a4e9c_16 e = .missing ↔ gap check_aa2f8c3a4e9c_16 e :=
  gap_iff check_aa2f8c3a4e9c_16 e
example : tests check_aa2f8c3a4e9c_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十九条（节选）　自治区重点保护的一级、二级渔业资源品种，由自治区人民政府渔业行政主管部门确定。
决定审批主体
-/
def check_aa2f8c3a4e9c_29 : Rule := ⟨"自治区重点保护的一级、二级渔业资源品种，", "自治区人民政府渔业行政主管部门", .decide, "确定", false, false⟩
theorem rule_aa2f8c3a4e9c_29 (e : Evidence) :
    review check_aa2f8c3a4e9c_29 e = .missing ↔ gap check_aa2f8c3a4e9c_29 e :=
  gap_iff check_aa2f8c3a4e9c_29 e
example : tests check_aa2f8c3a4e9c_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十八条（节选）　各级矿山安全监督人员，由自治区劳动行政主管部门考核任命，
办理管理主体
-/
def check_6dd67b2d6b66_38 : Rule := ⟨"各级矿山安全监督人员，", "自治区劳动行政主管部门", .administer, "考核任命", false, false⟩
theorem rule_6dd67b2d6b66_38 (e : Evidence) :
    review check_6dd67b2d6b66_38 e = .missing ↔ gap check_6dd67b2d6b66_38 e :=
  gap_iff check_6dd67b2d6b66_38 e
example : tests check_6dd67b2d6b66_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六十五条（节选）　本办法应用中的具体问题由自治区劳动行政主管部门负责解释。
办理管理主体
-/
def check_6dd67b2d6b66_65 : Rule := ⟨"本办法应用中的具体问题", "自治区劳动行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_6dd67b2d6b66_65 (e : Evidence) :
    review check_6dd67b2d6b66_65 e = .missing ↔ gap check_6dd67b2d6b66_65 e :=
  gap_iff check_6dd67b2d6b66_65 e
example : tests check_6dd67b2d6b66_65 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十六条（节选）　自治区主要农作物、主要林木和草品种审定具体办法，由自治区人民政府农业农村、林业和草原主管部门制定。
制定编制主体
-/
def check_ff32757226c4_16 : Rule := ⟨"自治区主要农作物、主要林木和草品种审定具体办法，", "自治区人民政府农业农村、林业和草原主管部门", .prepare, "制定", false, false⟩
theorem rule_ff32757226c4_16 (e : Evidence) :
    review check_ff32757226c4_16 e = .missing ↔ gap check_ff32757226c4_16 e :=
  gap_iff check_ff32757226c4_16 e
example : tests check_ff32757226c4_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第三十四条（节选）　擅自将财政投资建设的科普场馆（站）改为他用的，由有关主管部门责令限期改正；
责令改正主体
-/
def check_e2d48b415f45_34 : Rule := ⟨"擅自将财政投资建设的科普场馆（站）改为他用的，", "有关主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_e2d48b415f45_34 (e : Evidence) :
    review check_e2d48b415f45_34 e = .missing ↔ gap check_e2d48b415f45_34 e :=
  gap_iff check_e2d48b415f45_34 e
example : tests check_e2d48b415f45_34 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef48802f1f
原文节选
第二十四条（节选）　本办法适用中的具体问题由自治区人民政府教育行政主管部门负责解释。
办理管理主体
-/
def check_35d7427320a8_24 : Rule := ⟨"本办法适用中的具体问题", "自治区人民政府教育行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_35d7427320a8_24 (e : Evidence) :
    review check_35d7427320a8_24 e = .missing ↔ gap check_35d7427320a8_24 e :=
  gap_iff check_35d7427320a8_24 e
example : tests check_35d7427320a8_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十二条（节选）　依法确定给全民所有制经济组织和部队、机关、学校、寺庙等使用的草原，由县级以上人民政府登记造册，
办理管理主体
-/
def check_8d22e6f31869_12 : Rule := ⟨"依法确定给全民所有制经济组织和部队、机关、学校、寺庙等使用的草原，", "县级以上人民政府", .administer, "登记造册", false, false⟩
theorem rule_8d22e6f31869_12 (e : Evidence) :
    review check_8d22e6f31869_12 e = .missing ↔ gap check_8d22e6f31869_12 e :=
  gap_iff check_8d22e6f31869_12 e
example : tests check_8d22e6f31869_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十一条（节选）　在草原上修建直接为草原保护和畜牧业生产服务的工程设施由县级以上人民政府草原行政主管部门批准。
决定审批主体
-/
def check_8d22e6f31869_31 : Rule := ⟨"在草原上修建直接为草原保护和畜牧业生产服务的工程设施", "县级以上人民政府草原行政主管部门", .decide, "批准", false, false⟩
theorem rule_8d22e6f31869_31 (e : Evidence) :
    review check_8d22e6f31869_31 e = .missing ↔ gap check_8d22e6f31869_31 e :=
  gap_iff check_8d22e6f31869_31 e
example : tests check_8d22e6f31869_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十四条（节选）　由当地县以上人民政府野生动物行政主管部门审核安排。
决定审批主体
-/
def check_87584af74f84_14 : Rule := ⟨"", "当地县以上人民政府野生动物行政主管部门", .decide, "审核安排", false, false⟩
theorem rule_87584af74f84_14 (e : Evidence) :
    review check_87584af74f84_14 e = .missing ↔ gap check_87584af74f84_14 e :=
  gap_iff check_87584af74f84_14 e
example : tests check_87584af74f84_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第九条（节选）　依法划定的防洪规划保留区由县级以上人民政府公告，
公告发布主体
-/
def check_ccf0a55f88fc_9 : Rule := ⟨"依法划定的防洪规划保留区", "县级以上人民政府", .publish, "公告", false, false⟩
theorem rule_ccf0a55f88fc_9 (e : Evidence) :
    review check_ccf0a55f88fc_9 e = .missing ↔ gap check_ccf0a55f88fc_9 e :=
  gap_iff check_ccf0a55f88fc_9 e
example : tests check_ccf0a55f88fc_9 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十条（节选）　其他江河的规划治导线由市(地)、县人民政府水行政主管部门拟定，
制定编制主体
-/
def check_ccf0a55f88fc_10 : Rule := ⟨"其他江河的规划治导线", "市(地)、县人民政府水行政主管部门", .prepare, "拟定", false, false⟩
theorem rule_ccf0a55f88fc_10 (e : Evidence) :
    review check_ccf0a55f88fc_10 e = .missing ↔ gap check_ccf0a55f88fc_10 e :=
  gap_iff check_ccf0a55f88fc_10 e
example : tests check_ccf0a55f88fc_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十一条（节选）　中型以上水库的洪水调度方案，由自治区防汛指挥机构制定，
制定编制主体
-/
def check_ccf0a55f88fc_21 : Rule := ⟨"中型以上水库的洪水调度方案，", "自治区防汛指挥机构", .prepare, "制定", false, false⟩
theorem rule_ccf0a55f88fc_21 (e : Evidence) :
    review check_ccf0a55f88fc_21 e = .missing ↔ gap check_ccf0a55f88fc_21 e :=
  gap_iff check_ccf0a55f88fc_21 e
example : tests check_ccf0a55f88fc_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十八条（节选）　因防汛抗洪需调用的物资、设备、交通工具等，在汛期结束后，由当地人民政府负责组织归还；
办理管理主体
-/
def check_ccf0a55f88fc_28 : Rule := ⟨"因防汛抗洪需调用的物资、设备、交通工具等，在汛期结束后，", "当地人民政府", .administer, "负责组织归还", false, false⟩
theorem rule_ccf0a55f88fc_28 (e : Evidence) :
    review check_ccf0a55f88fc_28 e = .missing ↔ gap check_ccf0a55f88fc_28 e :=
  gap_iff check_ccf0a55f88fc_28 e
example : tests check_ccf0a55f88fc_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第三十八条（节选）　地震小区划工作由城市人民政府组织开展，
组织实施主体
-/
def check_c8a4fd7ea7a5_38 : Rule := ⟨"地震小区划工作", "城市人民政府", .organize, "组织开展", false, false⟩
theorem rule_c8a4fd7ea7a5_38 (e : Evidence) :
    review check_c8a4fd7ea7a5_38 e = .missing ↔ gap check_c8a4fd7ea7a5_38 e :=
  gap_iff check_c8a4fd7ea7a5_38 e
example : tests check_c8a4fd7ea7a5_38 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第四条（节选）　宣誓仪式由自治区人民代表大会会议主席团组织。
组织实施主体
-/
def check_8f54429fa6d9_4 : Rule := ⟨"宣誓仪式", "自治区人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_8f54429fa6d9_4 (e : Evidence) :
    review check_8f54429fa6d9_4 e = .missing ↔ gap check_8f54429fa6d9_4 e :=
  gap_iff check_8f54429fa6d9_4 e
example : tests check_8f54429fa6d9_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第五条（节选）　宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_8f54429fa6d9_5 : Rule := ⟨"宣誓仪式", "自治区人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_8f54429fa6d9_5 (e : Evidence) :
    review check_8f54429fa6d9_5 e = .missing ↔ gap check_8f54429fa6d9_5 e :=
  gap_iff check_8f54429fa6d9_5 e
example : tests check_8f54429fa6d9_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第六条（节选）　宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_8f54429fa6d9_6 : Rule := ⟨"宣誓仪式", "自治区人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_8f54429fa6d9_6 (e : Evidence) :
    review check_8f54429fa6d9_6 e = .missing ↔ gap check_8f54429fa6d9_6 e :=
  gap_iff check_8f54429fa6d9_6 e
example : tests check_8f54429fa6d9_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_8f54429fa6d9_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_8f54429fa6d9_8 (e : Evidence) :
    review check_8f54429fa6d9_8 e = .missing ↔ gap check_8f54429fa6d9_8 e :=
  gap_iff check_8f54429fa6d9_8 e
example : tests check_8f54429fa6d9_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第十一条（节选）　保护范围内的保护管理工作，由文物保护管理机构具体负责；
办理管理主体
-/
def check_bc75d3aab00d_11 : Rule := ⟨"保护范围内的保护管理工作，", "文物保护管理机构", .administer, "具体负责", false, false⟩
theorem rule_bc75d3aab00d_11 (e : Evidence) :
    review check_bc75d3aab00d_11 e = .missing ↔ gap check_bc75d3aab00d_11 e :=
  gap_iff check_bc75d3aab00d_11 e
example : tests check_bc75d3aab00d_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第十七条（节选）　自治区级、设区的市级和县级文物保护单位的保护规划由本级人民政府批准并公布实施。
决定审批主体
-/
def check_51bd77633b37_17 : Rule := ⟨"自治区级、设区的市级和县级文物保护单位的保护规划", "本级人民政府", .decide, "批准并公布实施", false, false⟩
theorem rule_51bd77633b37_17 (e : Evidence) :
    review check_51bd77633b37_17 e = .missing ↔ gap check_51bd77633b37_17 e :=
  gap_iff check_51bd77633b37_17 e
example : tests check_51bd77633b37_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十四条（节选）　旅游合同标准文本由自治区人民政府旅游主管部门制定。
制定编制主体
-/
def check_88912db05c36_44 : Rule := ⟨"旅游合同标准文本", "自治区人民政府旅游主管部门", .prepare, "制定", false, false⟩
theorem rule_88912db05c36_44 (e : Evidence) :
    review check_88912db05c36_44 e = .missing ↔ gap check_88912db05c36_44 e :=
  gap_iff check_88912db05c36_44 e
example : tests check_88912db05c36_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十条（节选）　设置、使用有固定台址的无线电台（站），由无线电台（站）所在地无线电主管部门实施许可。
组织实施主体
-/
def check_0bb85db506d1_20 : Rule := ⟨"设置、使用有固定台址的无线电台（站），", "无线电台（站）所在地无线电主管部门", .organize, "实施许可", false, false⟩
theorem rule_0bb85db506d1_20 (e : Evidence) :
    review check_0bb85db506d1_20 e = .missing ↔ gap check_0bb85db506d1_20 e :=
  gap_iff check_0bb85db506d1_20 e
example : tests check_0bb85db506d1_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十一条（节选）　国家所有的水利工程管理范围内的土地使用权属于工程管理单位，其管理范围内的土地需要变更使用权的，由工程管理单位提出申请，
制定编制主体
-/
def check_f40b13485c62_21 : Rule := ⟨"国家所有的水利工程管理范围内的土地使用权属于工程管理单位，其管理范围内的土地需要变更使用权的，", "工程管理单位", .prepare, "提出申请", false, false⟩
theorem rule_f40b13485c62_21 (e : Evidence) :
    review check_f40b13485c62_21 e = .missing ↔ gap check_f40b13485c62_21 e :=
  gap_iff check_f40b13485c62_21 e
example : tests check_f40b13485c62_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第四十一条（节选）　饮用水水源保护区的划定，由有关地（市）行署（人民政府）、县（区、市）人民政府提出划定方案，
制定编制主体
-/
def check_1b3607fc53e0_41 : Rule := ⟨"饮用水水源保护区的划定，", "有关地（市）行署（人民政府）、县（区、市）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_1b3607fc53e0_41 (e : Evidence) :
    review check_1b3607fc53e0_41 e = .missing ↔ gap check_1b3607fc53e0_41 e :=
  gap_iff check_1b3607fc53e0_41 e
example : tests check_1b3607fc53e0_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十九条（节选）　政府专职消防队的组建、人员征招以及管理的具体办法，由自治区人民政府制定。
制定编制主体
-/
def check_a62c00e7ea04_29 : Rule := ⟨"政府专职消防队的组建、人员征招以及管理的具体办法，", "自治区人民政府", .prepare, "制定", false, false⟩
theorem rule_a62c00e7ea04_29 (e : Evidence) :
    review check_a62c00e7ea04_29 e = .missing ↔ gap check_a62c00e7ea04_29 e :=
  gap_iff check_a62c00e7ea04_29 e
example : tests check_a62c00e7ea04_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十二条（节选）　市政消火栓的建设和维护由城市供水主管部门组织实施。
组织实施主体
-/
def check_a62c00e7ea04_32 : Rule := ⟨"市政消火栓的建设和维护", "城市供水主管部门", .organize, "组织实施", false, false⟩
theorem rule_a62c00e7ea04_32 (e : Evidence) :
    review check_a62c00e7ea04_32 e = .missing ↔ gap check_a62c00e7ea04_32 e :=
  gap_iff check_a62c00e7ea04_32 e
example : tests check_a62c00e7ea04_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第二十五条（节选）　海拔不足五千五百米的山峰区域的环境保护工作由山峰所在地县（区、市）、乡（镇）人民政府负责；
办理管理主体
-/
def check_f134837770a5_25 : Rule := ⟨"海拔不足五千五百米的山峰区域的环境保护工作", "山峰所在地县（区、市）、乡（镇）人民政府", .administer, "负责", false, false⟩
theorem rule_f134837770a5_25 (e : Evidence) :
    review check_f134837770a5_25 e = .missing ↔ gap check_f134837770a5_25 e :=
  gap_iff check_f134837770a5_25 e
example : tests check_f134837770a5_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第五十五条（节选）　矿产资源开采实行年度检查制度和矿产督察制度，具体办法由自治区人民政府地质矿产主管部门制定。
制定编制主体
-/
def check_94352a7cabee_55 : Rule := ⟨"矿产资源开采实行年度检查制度和矿产督察制度，具体办法", "自治区人民政府地质矿产主管部门", .prepare, "制定", false, false⟩
theorem rule_94352a7cabee_55 (e : Evidence) :
    review check_94352a7cabee_55 e = .missing ↔ gap check_94352a7cabee_55 e :=
  gap_iff check_94352a7cabee_55 e
example : tests check_94352a7cabee_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第六十七条（节选）　第六十三条规定的行政处罚，由自治区人民政府地质矿产主管部门决定。
决定审批主体
-/
def check_94352a7cabee_67 : Rule := ⟨"第六十三条规定的行政处罚，", "自治区人民政府地质矿产主管部门", .decide, "决定", false, false⟩
theorem rule_94352a7cabee_67 (e : Evidence) :
    review check_94352a7cabee_67 e = .missing ↔ gap check_94352a7cabee_67 e :=
  gap_iff check_94352a7cabee_67 e
example : tests check_94352a7cabee_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第三十条（节选）　自治区人民代表大会通过的法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_53969ad9ee78_30 : Rule := ⟨"自治区人民代表大会通过的法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_53969ad9ee78_30 (e : Evidence) :
    review check_53969ad9ee78_30 e = .missing ↔ gap check_53969ad9ee78_30 e :=
  gap_iff check_53969ad9ee78_30 e
example : tests check_53969ad9ee78_30 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十一条（节选）　常务委员会通过的法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_53969ad9ee78_51 : Rule := ⟨"常务委员会通过的法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_53969ad9ee78_51 (e : Evidence) :
    review check_53969ad9ee78_51 e = .missing ↔ gap check_53969ad9ee78_51 e :=
  gap_iff check_53969ad9ee78_51 e
example : tests check_53969ad9ee78_51 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十四条（节选）　报请批准的地方性法规，由自治区人民代表大会法制委员会提出审查意见并向主任会议汇报，
制定编制主体
-/
def check_53969ad9ee78_54 : Rule := ⟨"报请批准的地方性法规，", "自治区人民代表大会法制委员会", .prepare, "提出审查意见并向主任会议汇报", false, false⟩
theorem rule_53969ad9ee78_54 (e : Evidence) :
    review check_53969ad9ee78_54 e = .missing ↔ gap check_53969ad9ee78_54 e :=
  gap_iff check_53969ad9ee78_54 e
example : tests check_53969ad9ee78_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第五十八条（节选）　经自治区人民代表大会常务委员会批准的设区的市的地方性法规，由设区的市的人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_53969ad9ee78_58 : Rule := ⟨"经自治区人民代表大会常务委员会批准的设区的市的地方性法规，", "设区的市的人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_53969ad9ee78_58 (e : Evidence) :
    review check_53969ad9ee78_58 e = .missing ↔ gap check_53969ad9ee78_58 e :=
  gap_iff check_53969ad9ee78_58 e
example : tests check_53969ad9ee78_58 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第六十四条（节选）　地方性法规、自治条例、单行条列的解释由自治区人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_53969ad9ee78_64 : Rule := ⟨"地方性法规、自治条例、单行条列的解释", "自治区人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_53969ad9ee78_64 (e : Evidence) :
    review check_53969ad9ee78_64 e = .missing ↔ gap check_53969ad9ee78_64 e :=
  gap_iff check_53969ad9ee78_64 e
example : tests check_53969ad9ee78_64 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十二条（节选）　制定、修改、废止、解释自治条例、单行条例，由自治区人民代表大会常务委员会在通过后三十日内报全国人民代表大会常务委员会批准。
决定审批主体
-/
def check_53969ad9ee78_72 : Rule := ⟨"制定、修改、废止、解释自治条例、单行条例，", "自治区人民代表大会常务委员会在通过后三十日内报全国人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_53969ad9ee78_72 (e : Evidence) :
    review check_53969ad9ee78_72 e = .missing ↔ gap check_53969ad9ee78_72 e :=
  gap_iff check_53969ad9ee78_72 e
example : tests check_53969ad9ee78_72 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十四条（节选）　非营利性邮政设施用地按照城市基础设施和公益事业建设项目用地的规定，由建设单位提出申请，
制定编制主体
-/
def check_0d2d1d5d9e34_34 : Rule := ⟨"非营利性邮政设施用地按照城市基础设施和公益事业建设项目用地的规定，", "建设单位", .prepare, "提出申请", false, false⟩
theorem rule_0d2d1d5d9e34_34 (e : Evidence) :
    review check_0d2d1d5d9e34_34 e = .missing ↔ gap check_0d2d1d5d9e34_34 e :=
  gap_iff check_0d2d1d5d9e34_34 e
example : tests check_0d2d1d5d9e34_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第五十一条（节选）　县（区）人民代表大会未设立财政经济委员会的，由本级人民代表大会常务委员会有关机构承担预算审查监督具体工作。
办理管理主体
-/
def check_fff913ea8e78_51 : Rule := ⟨"县（区）人民代表大会未设立财政经济委员会的，", "本级人民代表大会常务委员会有关机构", .administer, "承担预算审查监督具体工作", false, false⟩
theorem rule_fff913ea8e78_51 (e : Evidence) :
    review check_fff913ea8e78_51 e = .missing ↔ gap check_fff913ea8e78_51 e :=
  gap_iff check_fff913ea8e78_51 e
example : tests check_fff913ea8e78_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
