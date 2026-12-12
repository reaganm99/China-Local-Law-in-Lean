import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十条（节选）　特级教师、湖北名师、副高以上职务（职称）教师在达到退休年龄后，健康状况符合任教条件，自愿到农村学校、城镇薄弱学校任教的，可以按照国家和省的规定适当延长退休年龄。
条件授权分支核对
-/
def check_ff0a24b463c4_10 : Rule := ⟨"特级教师、湖北名师、副高以上职务（职称）教师在达到退休年龄后，健康状况符合任教条件，自愿到农村学校、城镇薄弱学校任教的", .caseFact, "", .permission, "按照国家和省的规定适当延长退休年龄"⟩
theorem rule_ff0a24b463c4_10 (e : Evidence) :
    favorable (review check_ff0a24b463c4_10 e) ↔ supported check_ff0a24b463c4_10 e :=
  review_iff check_ff0a24b463c4_10 e
example : tests check_ff0a24b463c4_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第六十三条（节选）　依法征收集体土地的，可以在符合规划用地条件下预留被征地面积一定比例的土地，作为被征地集体经济组织建设用地，发展二三产业。
条件授权分支核对
-/
def check_e980e999d395_63 : Rule := ⟨"依法征收集体土地的", .caseFact, "", .permission, "在符合规划用地条件下预留被征地面积一定比例的土地，作为被征地集体经济组织建设用地，发展二三产业"⟩
theorem rule_e980e999d395_63 (e : Evidence) :
    favorable (review check_e980e999d395_63 e) ↔ supported check_e980e999d395_63 e :=
  review_iff check_e980e999d395_63 e
example : tests check_e980e999d395_63 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第四十九条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_84590a6880d3_49 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的人再次投票，以得票多的当选"⟩
theorem rule_84590a6880d3_49 (e : Evidence) :
    favorable (review check_84590a6880d3_49 e) ↔ supported check_84590a6880d3_49 e :=
  review_iff check_84590a6880d3_49 e
example : tests check_84590a6880d3_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第三十五条（节选）　对涉案财物、有偿服务价格不明或者有争议的，经有关国家机关提出后，价格主管部门的价格认定机构应当依法进行价格认定。
事后履责分支核对
-/
def check_6de1381e0511_35 : Rule := ⟨"对涉案财物、有偿服务价格不明或者有争议的，经有关国家机关提出后", .after, "价格主管部门的价格认定机构", .duty, "依法进行价格认定"⟩
theorem rule_6de1381e0511_35 (e : Evidence) :
    favorable (review check_6de1381e0511_35 e) ↔ supported check_6de1381e0511_35 e :=
  review_iff check_6de1381e0511_35 e
example : tests check_6de1381e0511_35 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十一条（节选）　企业内部调解不成，职工向地方总工会劳动争议调解机构申请调解，或者依法申请仲裁、提起诉讼的，企业工会应当依法予以支持、帮助。
条件履责分支核对
-/
def check_a5e0560f81e7_31 : Rule := ⟨"企业内部调解不成，职工向地方总工会劳动争议调解机构申请调解，或者依法申请仲裁、提起诉讼的", .caseFact, "企业工会", .duty, "依法予以支持、帮助"⟩
theorem rule_a5e0560f81e7_31 (e : Evidence) :
    favorable (review check_a5e0560f81e7_31 e) ↔ supported check_a5e0560f81e7_31 e :=
  review_iff check_a5e0560f81e7_31 e
example : tests check_a5e0560f81e7_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第八十一条（节选）　因违反本条例规定，致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_1fe3565e0c3c_81 : Rule := ⟨"因违反本条例规定，致使国家利益或者社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_1fe3565e0c3c_81 (e : Evidence) :
    favorable (review check_1fe3565e0c3c_81 e) ↔ supported check_1fe3565e0c3c_81 e :=
  review_iff check_1fe3565e0c3c_81 e
example : tests check_1fe3565e0c3c_81 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86f425bd0ec2
原文节选
第二十条（节选）　发生自然灾害时，当地人民政府可以依法征用农业机械用于抢险救灾，并给予相应补偿。
当时授权分支核对
-/
def check_8b7b746f2e6a_20 : Rule := ⟨"发生自然灾害时", .atEvent, "当地人民政府", .permission, "依法征用农业机械用于抢险救灾，并给予相应补偿"⟩
theorem rule_8b7b746f2e6a_20 (e : Evidence) :
    favorable (review check_8b7b746f2e6a_20 e) ↔ supported check_8b7b746f2e6a_20 e :=
  review_iff check_8b7b746f2e6a_20 e
example : tests check_8b7b746f2e6a_20 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第三十六条（节选）　承包方委托流转的，应当由承包方出具签名或者盖章的流转委托书，载明委托的事项、权限、期限及流转费支付方式等。
条件履责分支核对
-/
def check_5f82e110aae9_36 : Rule := ⟨"承包方委托流转的", .caseFact, "", .duty, "由承包方出具签名或者盖章的流转委托书，载明委托的事项、权限、期限及流转费支付方式等"⟩
theorem rule_5f82e110aae9_36 (e : Evidence) :
    favorable (review check_5f82e110aae9_36 e) ↔ supported check_5f82e110aae9_36 e :=
  review_iff check_5f82e110aae9_36 e
example : tests check_5f82e110aae9_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第十六条（节选）　华侨子女在本省接受学前教育和义务教育的，可以在其监护人户籍所在地或者居住地就读，享受当地居民入学同等待遇。
条件授权分支核对
-/
def check_e4b29cf23f13_16 : Rule := ⟨"华侨子女在本省接受学前教育和义务教育的", .caseFact, "", .permission, "在其监护人户籍所在地或者居住地就读，享受当地居民入学同等待遇"⟩
theorem rule_e4b29cf23f13_16 (e : Evidence) :
    favorable (review check_e4b29cf23f13_16 e) ↔ supported check_e4b29cf23f13_16 e :=
  review_iff check_e4b29cf23f13_16 e
example : tests check_e4b29cf23f13_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十七条（节选）　投票选举前，选区选举工作小组和选民小组应当对选民登记工作进行复查、核对，做到不漏登、不错登、不重登。
事前履责分支核对
-/
def check_1baae04b3e56_27 : Rule := ⟨"投票选举前", .before, "选区选举工作小组和选民小组", .duty, "对选民登记工作进行复查、核对，做到不漏登、不错登、不重登"⟩
theorem rule_1baae04b3e56_27 (e : Evidence) :
    favorable (review check_1baae04b3e56_27 e) ↔ supported check_1baae04b3e56_27 e :=
  review_iff check_1baae04b3e56_27 e
example : tests check_1baae04b3e56_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第二十六条（节选）　司法鉴定机构决定受理鉴定委托的，应当与委托人签订司法鉴定委托书，明确委托鉴定事项、鉴定用途、与鉴定有关的基本案情、鉴定时限、鉴定材料、鉴定费用等事项。
条件履责分支核对
-/
def check_8d9affa2c75a_26 : Rule := ⟨"司法鉴定机构决定受理鉴定委托的", .caseFact, "", .duty, "与委托人签订司法鉴定委托书，明确委托鉴定事项、鉴定用途、与鉴定有关的基本案情、鉴定时限、鉴定材料、鉴定费用等事项"⟩
theorem rule_8d9affa2c75a_26 (e : Evidence) :
    favorable (review check_8d9affa2c75a_26 e) ↔ supported check_8d9affa2c75a_26 e :=
  review_iff check_8d9affa2c75a_26 e
example : tests check_8d9affa2c75a_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286395e5229c
原文节选
第八条（节选）　由选民直接补选代表时，应当设立投票站或者召开选民大会进行，参加选举的选民人数超过选区全体选民的半数，选举有效。
当时履责分支核对
-/
def check_c3099b1ff433_8 : Rule := ⟨"由选民直接补选代表时", .atEvent, "", .duty, "设立投票站或者召开选民大会进行，参加选举的选民人数超过选区全体选民的半数，选举有效"⟩
theorem rule_c3099b1ff433_8 (e : Evidence) :
    favorable (review check_c3099b1ff433_8 e) ↔ supported check_c3099b1ff433_8 e :=
  review_iff check_c3099b1ff433_8 e
example : tests check_c3099b1ff433_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十三条（节选）　对规范性文件进行审查，发现规范性文件存在与党中央的重大决策部署不相符或者与国家重大改革方向不一致问题的，应当提出意见。
条件履责分支核对
-/
def check_062169a98956_13 : Rule := ⟨"对规范性文件进行审查，发现规范性文件存在与党中央的重大决策部署不相符或者与国家重大改革方向不一致问题的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_062169a98956_13 (e : Evidence) :
    favorable (review check_062169a98956_13 e) ↔ supported check_062169a98956_13 e :=
  review_iff check_062169a98956_13 e
example : tests check_062169a98956_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十五条（节选）　国务院金融管理部门监督管理的金融机构，其业务活动可能引发或者已经形成重大金融风险的，县级以上人民政府应当协调有关部门协助国务院金融管理部门分支机构、派出机构开展风险处置相关工作。
条件履责分支核对
-/
def check_4f44de9d7fdf_35 : Rule := ⟨"国务院金融管理部门监督管理的金融机构，其业务活动可能引发或者已经形成重大金融风险的", .caseFact, "县级以上人民政府", .duty, "协调有关部门协助国务院金融管理部门分支机构、派出机构开展风险处置相关工作"⟩
theorem rule_4f44de9d7fdf_35 (e : Evidence) :
    favorable (review check_4f44de9d7fdf_35 e) ↔ supported check_4f44de9d7fdf_35 e :=
  review_iff check_4f44de9d7fdf_35 e
example : tests check_4f44de9d7fdf_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十八条（节选）　市（州）、县（市、区）人民政府依照本条例第三十二条、第三十五条、第三十六条、第三十七条规定处置有困难的，可以提请上级人民政府协调处置。
条件授权分支核对
-/
def check_4f44de9d7fdf_38 : Rule := ⟨"市（州）、县（市、区）人民政府依照本条例第三十二条、第三十五条、第三十六条、第三十七条规定处置有困难的", .caseFact, "", .permission, "提请上级人民政府协调处置"⟩
theorem rule_4f44de9d7fdf_38 (e : Evidence) :
    favorable (review check_4f44de9d7fdf_38 e) ↔ supported check_4f44de9d7fdf_38 e :=
  review_iff check_4f44de9d7fdf_38 e
example : tests check_4f44de9d7fdf_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第四十四条（节选）　地方金融监督管理部门在履行职责过程中，发现地方金融组织有涉嫌违反监管要求的行为或者存在其他风险隐患的，可以与地方金融组织实际控制人、主要股东、法定代表人、董事、监事、高级管理人员等进行监管谈话，要求其就相关业务活动和风险管理的重大事项作出说明。
条件授权分支核对
-/
def check_4f44de9d7fdf_44 : Rule := ⟨"地方金融监督管理部门在履行职责过程中，发现地方金融组织有涉嫌违反监管要求的行为或者存在其他风险隐患的", .caseFact, "", .permission, "与地方金融组织实际控制人、主要股东、法定代表人、董事、监事、高级管理人员等进行监管谈话，要求其就相关业务活动和风险管理的重大事项作出说明"⟩
theorem rule_4f44de9d7fdf_44 (e : Evidence) :
    favorable (review check_4f44de9d7fdf_44 e) ↔ supported check_4f44de9d7fdf_44 e :=
  review_iff check_4f44de9d7fdf_44 e
example : tests check_4f44de9d7fdf_44 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第二条（节选）　凡在本省境内从事矿产资源勘查、区域地质调查等工作的，必须遵守本条例。
条件履责分支核对
-/
def check_f9b96ddbc9d3_2 : Rule := ⟨"凡在本省境内从事矿产资源勘查、区域地质调查等工作的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_f9b96ddbc9d3_2 (e : Evidence) :
    favorable (review check_f9b96ddbc9d3_2 e) ↔ supported check_f9b96ddbc9d3_2 e :=
  review_iff check_f9b96ddbc9d3_2 e
example : tests check_f9b96ddbc9d3_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十二条（节选）　市场监督管理部门行政执法人员在查处产品质量违法行为时，应当出示行政执法证件，严格按照法定的职责和程序行使职权。
当时履责分支核对
-/
def check_eb8144c73feb_12 : Rule := ⟨"市场监督管理部门行政执法人员在查处产品质量违法行为时", .atEvent, "", .duty, "出示行政执法证件，严格按照法定的职责和程序行使职权"⟩
theorem rule_eb8144c73feb_12 (e : Evidence) :
    favorable (review check_eb8144c73feb_12 e) ↔ supported check_eb8144c73feb_12 e :=
  review_iff check_eb8144c73feb_12 e
example : tests check_eb8144c73feb_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第十四条（节选）　代表在出席本级人民代表大会会议前，应当通过走访、调研、座谈等多种方式听取原选区选民或者原选举单位以及人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_8ce4bcdbcd26_14 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "通过走访、调研、座谈等多种方式听取原选区选民或者原选举单位以及人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备"⟩
theorem rule_8ce4bcdbcd26_14 (e : Evidence) :
    favorable (review check_8ce4bcdbcd26_14 e) ↔ supported check_8ce4bcdbcd26_14 e :=
  review_iff check_8ce4bcdbcd26_14 e
example : tests check_8ce4bcdbcd26_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第五十四条（节选）　情节严重的，可以责成有关机关作出书面检查，或者提请常务委员会依照其他法定监督方式实施监督。
条件授权分支核对
-/
def check_7398f4c8ec8c_54 : Rule := ⟨"情节严重的", .caseFact, "", .permission, "责成有关机关作出书面检查，或者提请常务委员会依照其他法定监督方式实施监督"⟩
theorem rule_7398f4c8ec8c_54 (e : Evidence) :
    favorable (review check_7398f4c8ec8c_54 e) ↔ supported check_7398f4c8ec8c_54 e :=
  review_iff check_7398f4c8ec8c_54 e
example : tests check_7398f4c8ec8c_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十六条（节选）　国家机关、学校、新闻媒体和公共服务行业在新录（聘）用人员时，应当考核其普通话水平，并要达到相应的等级标准。
当时履责分支核对
-/
def check_bedfb3cb109e_16 : Rule := ⟨"国家机关、学校、新闻媒体和公共服务行业在新录（聘）用人员时", .atEvent, "", .duty, "考核其普通话水平，并要达到相应的等级标准"⟩
theorem rule_bedfb3cb109e_16 (e : Evidence) :
    favorable (review check_bedfb3cb109e_16 e) ↔ supported check_bedfb3cb109e_16 e :=
  review_iff check_bedfb3cb109e_16 e
example : tests check_bedfb3cb109e_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ae2e5114
原文节选
第四十三条（节选）　影响原使用功能或者造成损坏的，应当进行修复，恢复原使用功能后返还。
条件履责分支核对
-/
def check_34a2ba448c9c_43 : Rule := ⟨"影响原使用功能或者造成损坏的", .caseFact, "", .duty, "进行修复，恢复原使用功能后返还"⟩
theorem rule_34a2ba448c9c_43 (e : Evidence) :
    favorable (review check_34a2ba448c9c_43 e) ↔ supported check_34a2ba448c9c_43 e :=
  review_iff check_34a2ba448c9c_43 e
example : tests check_34a2ba448c9c_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第二十九条（节选）　各级人民政府在规划和建设基础设施、开展城市更新、推进新城建设时，应当考虑妇女的特殊需要，配建相应的公共设施。
当时履责分支核对
-/
def check_404c86af48be_29 : Rule := ⟨"各级人民政府在规划和建设基础设施、开展城市更新、推进新城建设时", .atEvent, "", .duty, "考虑妇女的特殊需要，配建相应的公共设施"⟩
theorem rule_404c86af48be_29 (e : Evidence) :
    favorable (review check_404c86af48be_29 e) ↔ supported check_404c86af48be_29 e :=
  review_iff check_404c86af48be_29 e
example : tests check_404c86af48be_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十一条（节选）　企业、事业单位、社会组织违反集体合同，侵犯职工劳动权益的，工会可以依法要求企业、事业单位、社会组织予以改正并承担责任。
条件授权分支核对
-/
def check_6d2ca807370c_21 : Rule := ⟨"企业、事业单位、社会组织违反集体合同，侵犯职工劳动权益的", .caseFact, "工会", .permission, "依法要求企业、事业单位、社会组织予以改正并承担责任"⟩
theorem rule_6d2ca807370c_21 (e : Evidence) :
    favorable (review check_6d2ca807370c_21 e) ↔ supported check_6d2ca807370c_21 e :=
  review_iff check_6d2ca807370c_21 e
example : tests check_6d2ca807370c_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十八条（节选）　企业、事业单位、社会组织发生非法限制职工人身自由、非法扣留职工合法证件以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权利的情况时，工会应当予以制止，要求纠正；
当时履责分支核对
-/
def check_6d2ca807370c_28 : Rule := ⟨"企业、事业单位、社会组织发生非法限制职工人身自由、非法扣留职工合法证件以及对职工非法搜身、侮辱、虐待、体罚等侵害职工人身权利的情况时", .atEvent, "工会", .duty, "予以制止，要求纠正"⟩
theorem rule_6d2ca807370c_28 (e : Evidence) :
    favorable (review check_6d2ca807370c_28 e) ↔ supported check_6d2ca807370c_28 e :=
  review_iff check_6d2ca807370c_28 e
example : tests check_6d2ca807370c_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十一条（节选）　职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
条件履责分支核对
-/
def check_6d2ca807370c_31 : Rule := ⟨"职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的", .caseFact, "工会", .duty, "给予支持和帮助"⟩
theorem rule_6d2ca807370c_31 (e : Evidence) :
    favorable (review check_6d2ca807370c_31 e) ↔ supported check_6d2ca807370c_31 e :=
  review_iff check_6d2ca807370c_31 e
example : tests check_6d2ca807370c_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十二条（节选）　属于高等院校在校学生的，其学籍管理按照有关规定办理，本人要求保留学籍的，可以保留学籍1年。
条件授权分支核对
-/
def check_51376753f2ce_22 : Rule := ⟨"属于高等院校在校学生的，其学籍管理按照有关规定办理，本人要求保留学籍的", .caseFact, "", .permission, "保留学籍1年"⟩
theorem rule_51376753f2ce_22 (e : Evidence) :
    favorable (review check_51376753f2ce_22 e) ↔ supported check_51376753f2ce_22 e :=
  review_iff check_51376753f2ce_22 e
example : tests check_51376753f2ce_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第二十四条（节选）　华侨子女在国内监护人所在地就读幼儿园、中小学的，应当视同就读地居民子女办理就学手续，收费按国家和省有关规定执行。
条件履责分支核对
-/
def check_51376753f2ce_24 : Rule := ⟨"华侨子女在国内监护人所在地就读幼儿园、中小学的", .caseFact, "", .duty, "视同就读地居民子女办理就学手续，收费按国家和省有关规定执行"⟩
theorem rule_51376753f2ce_24 (e : Evidence) :
    favorable (review check_51376753f2ce_24 e) ↔ supported check_51376753f2ce_24 e :=
  review_iff check_51376753f2ce_24 e
example : tests check_51376753f2ce_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第二十八条（节选）　为制作出版物、音像制品，或者因新闻宣传、科学研究等需要拍摄馆藏文物和文物建筑的，拍摄单位应当服从文物行政部门监督管理，确保文物安全。
条件履责分支核对
-/
def check_803b2cd5f430_28 : Rule := ⟨"为制作出版物、音像制品，或者因新闻宣传、科学研究等需要拍摄馆藏文物和文物建筑的", .caseFact, "拍摄单位", .duty, "服从文物行政部门监督管理，确保文物安全"⟩
theorem rule_803b2cd5f430_28 (e : Evidence) :
    favorable (review check_803b2cd5f430_28 e) ↔ supported check_803b2cd5f430_28 e :=
  review_iff check_803b2cd5f430_28 e
example : tests check_803b2cd5f430_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十五条（节选）　已建住宅区、公共设施及其他建筑物，没有广播电视传输覆盖配套设施，需要接入广播电视信号的，应当按照规定标准建设广播电视传输覆盖配套设施。
条件履责分支核对
-/
def check_361ff688f952_15 : Rule := ⟨"已建住宅区、公共设施及其他建筑物，没有广播电视传输覆盖配套设施，需要接入广播电视信号的", .caseFact, "", .duty, "按照规定标准建设广播电视传输覆盖配套设施"⟩
theorem rule_361ff688f952_15 (e : Evidence) :
    favorable (review check_361ff688f952_15 e) ↔ supported check_361ff688f952_15 e :=
  review_iff check_361ff688f952_15 e
example : tests check_361ff688f952_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第十四条（节选）　实行工程施工总承包的工程，总承包单位对外专业工程分包或者劳务作业分包的，应当向分包工程项目现场派驻相应的管理人员，并就分包工程与分包单位承担连带责任。
条件履责分支核对
-/
def check_6f4ef5f0be3e_14 : Rule := ⟨"实行工程施工总承包的工程，总承包单位对外专业工程分包或者劳务作业分包的", .caseFact, "", .duty, "向分包工程项目现场派驻相应的管理人员，并就分包工程与分包单位承担连带责任"⟩
theorem rule_6f4ef5f0be3e_14 (e : Evidence) :
    favorable (review check_6f4ef5f0be3e_14 e) ↔ supported check_6f4ef5f0be3e_14 e :=
  review_iff check_6f4ef5f0be3e_14 e
example : tests check_6f4ef5f0be3e_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十九条（节选）　本行政区域内发生重大自然灾害、事故灾难和公共卫生事件等突发事件时，县级以上人民政府应当针对突发事件的性质、特点和可能造成的社会危害，组织、协调、引导开展应急慈善活动；
当时履责分支核对
-/
def check_43035e93b678_29 : Rule := ⟨"本行政区域内发生重大自然灾害、事故灾难和公共卫生事件等突发事件时", .atEvent, "县级以上人民政府", .duty, "针对突发事件的性质、特点和可能造成的社会危害，组织、协调、引导开展应急慈善活动"⟩
theorem rule_43035e93b678_29 (e : Evidence) :
    favorable (review check_43035e93b678_29 e) ↔ supported check_43035e93b678_29 e :=
  review_iff check_43035e93b678_29 e
example : tests check_43035e93b678_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十二条（节选）　在城镇一个街道居民委员会的社区范围内，散居少数民族人口占总人口30%以上的，可以建立民族街。
条件授权分支核对
-/
def check_862d13e5b518_12 : Rule := ⟨"在城镇一个街道居民委员会的社区范围内，散居少数民族人口占总人口30%以上的", .caseFact, "", .permission, "建立民族街"⟩
theorem rule_862d13e5b518_12 (e : Evidence) :
    favorable (review check_862d13e5b518_12 e) ↔ supported check_862d13e5b518_12 e :=
  review_iff check_862d13e5b518_12 e
example : tests check_862d13e5b518_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二十条（节选）　各级人民政府在制定国民经济和社会发展规划时，应当照顾少数民族的特点和需要，维护少数民族的合法权益。
当时履责分支核对
-/
def check_862d13e5b518_20 : Rule := ⟨"各级人民政府在制定国民经济和社会发展规划时", .atEvent, "", .duty, "照顾少数民族的特点和需要，维护少数民族的合法权益"⟩
theorem rule_862d13e5b518_20 (e : Evidence) :
    favorable (review check_862d13e5b518_20 e) ↔ supported check_862d13e5b518_20 e :=
  review_iff check_862d13e5b518_20 e
example : tests check_862d13e5b518_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第四十八条（节选）　对因清理水产养殖、畜禽养殖，实施退田还湖、退渔还湖以及生态移民等导致转产转业的，县级以上人民政府应当采取资金支持、技能培训、转移就业、社会保障等方式予以扶持。
条件履责分支核对
-/
def check_11584eabb1f8_48 : Rule := ⟨"对因清理水产养殖、畜禽养殖，实施退田还湖、退渔还湖以及生态移民等导致转产转业的", .caseFact, "县级以上人民政府", .duty, "采取资金支持、技能培训、转移就业、社会保障等方式予以扶持"⟩
theorem rule_11584eabb1f8_48 (e : Evidence) :
    favorable (review check_11584eabb1f8_48 e) ↔ supported check_11584eabb1f8_48 e :=
  review_iff check_11584eabb1f8_48 e
example : tests check_11584eabb1f8_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十二条（节选）　公诉人出庭公诉的案件，被告人因经济困难或者其他原因没有委托辩护人，人民法院为被告人指定辩护时，法律援助机构应当提供法律援助。
当时履责分支核对
-/
def check_09bf010a5a0e_12 : Rule := ⟨"公诉人出庭公诉的案件，被告人因经济困难或者其他原因没有委托辩护人，人民法院为被告人指定辩护时", .atEvent, "法律援助机构", .duty, "提供法律援助"⟩
theorem rule_09bf010a5a0e_12 (e : Evidence) :
    favorable (review check_09bf010a5a0e_12 e) ↔ supported check_09bf010a5a0e_12 e :=
  review_iff check_09bf010a5a0e_12 e
example : tests check_09bf010a5a0e_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第三十九条（节选）　公民以隐瞒、欺骗或者其他不正当手段获得法律援助的，法律援助机构在终止法律援助后，应当向当事人追收相关法律援助费用。
事后履责分支核对
-/
def check_09bf010a5a0e_39 : Rule := ⟨"公民以隐瞒、欺骗或者其他不正当手段获得法律援助的，法律援助机构在终止法律援助后", .after, "", .duty, "向当事人追收相关法律援助费用"⟩
theorem rule_09bf010a5a0e_39 (e : Evidence) :
    favorable (review check_09bf010a5a0e_39 e) ↔ supported check_09bf010a5a0e_39 e :=
  review_iff check_09bf010a5a0e_39 e
example : tests check_09bf010a5a0e_39 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第三十一条（节选）　确实无法避开，需要拆迁永久性测量标志或者使其失去使用效能的，建设单位应当事前按照有关规定向省测绘行政主管部门申请办理审批手续，并支付拆建费用。
条件履责分支核对
-/
def check_ee0d4604dfa3_31 : Rule := ⟨"确实无法避开，需要拆迁永久性测量标志或者使其失去使用效能的", .caseFact, "建设单位", .duty, "事前按照有关规定向省测绘行政主管部门申请办理审批手续，并支付拆建费用"⟩
theorem rule_ee0d4604dfa3_31 (e : Evidence) :
    favorable (review check_ee0d4604dfa3_31 e) ↔ supported check_ee0d4604dfa3_31 e :=
  review_iff check_ee0d4604dfa3_31 e
example : tests check_ee0d4604dfa3_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第四十八条（节选）　协商不成的，可以由受理的有关行政部门或者消费者委员会确定检验、鉴定机构。
条件授权分支核对
-/
def check_95bd2cc527c3_48 : Rule := ⟨"协商不成的", .caseFact, "", .permission, "由受理的有关行政部门或者消费者委员会确定检验、鉴定机构"⟩
theorem rule_95bd2cc527c3_48 (e : Evidence) :
    favorable (review check_95bd2cc527c3_48 e) ↔ supported check_95bd2cc527c3_48 e :=
  review_iff check_95bd2cc527c3_48 e
example : tests check_95bd2cc527c3_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第十七条（节选）　新建架空电力线路需要砍伐林木的，电力设施建设单位应当依法办理砍伐手续，并根据砍伐范围给予林木所有人或者经营人一次性经济补偿，与其签订在通道内不种植危及电力设施安全的植物的协议。
条件履责分支核对
-/
def check_1bdfdbe77caf_17 : Rule := ⟨"新建架空电力线路需要砍伐林木的", .caseFact, "电力设施建设单位", .duty, "依法办理砍伐手续，并根据砍伐范围给予林木所有人或者经营人一次性经济补偿，与其签订在通道内不种植危及电力设施安全的植物的协议"⟩
theorem rule_1bdfdbe77caf_17 (e : Evidence) :
    favorable (review check_1bdfdbe77caf_17 e) ↔ supported check_1bdfdbe77caf_17 e :=
  review_iff check_1bdfdbe77caf_17 e
example : tests check_1bdfdbe77caf_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第二十二条（节选）　科普组织和科普工作者依法兴办科普事业的，有关行政机关应当予以支持，提供方便，并依据国家规定给予优惠。
条件履责分支核对
-/
def check_b4ddbfb06af1_22 : Rule := ⟨"科普组织和科普工作者依法兴办科普事业的", .caseFact, "有关行政机关", .duty, "予以支持，提供方便，并依据国家规定给予优惠"⟩
theorem rule_b4ddbfb06af1_22 (e : Evidence) :
    favorable (review check_b4ddbfb06af1_22 e) ↔ supported check_b4ddbfb06af1_22 e :=
  review_iff check_b4ddbfb06af1_22 e
example : tests check_b4ddbfb06af1_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三十二条（节选）　行政事业性国有资产出租和处置等收入，在扣除相关税金、资产评估费、拍卖佣金等费用后，应当依法按照政府非税收入和国库集中收缴管理有关规定及时足额上缴国库。
事后履责分支核对
-/
def check_c95021a4b8fc_32 : Rule := ⟨"行政事业性国有资产出租和处置等收入，在扣除相关税金、资产评估费、拍卖佣金等费用后", .after, "", .duty, "依法按照政府非税收入和国库集中收缴管理有关规定及时足额上缴国库"⟩
theorem rule_c95021a4b8fc_32 (e : Evidence) :
    favorable (review check_c95021a4b8fc_32 e) ↔ supported check_c95021a4b8fc_32 e :=
  review_iff check_c95021a4b8fc_32 e
example : tests check_c95021a4b8fc_32 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十八条（节选）　行政执法人员在行政执法活动中，与行政相对人或者执法事项有直接利害关系的，应当依法回避；
条件履责分支核对
-/
def check_5c25e84629db_18 : Rule := ⟨"行政执法人员在行政执法活动中，与行政相对人或者执法事项有直接利害关系的", .caseFact, "", .duty, "依法回避"⟩
theorem rule_5c25e84629db_18 (e : Evidence) :
    favorable (review check_5c25e84629db_18 e) ↔ supported check_5c25e84629db_18 e :=
  review_iff check_5c25e84629db_18 e
example : tests check_5c25e84629db_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十条（节选）　对依法实施强制管理的进口计量器具，未取得国家颁发的型式批准证书的，不得进口、销售。
条件禁令分支核对
-/
def check_419863ec2cee_10 : Rule := ⟨"对依法实施强制管理的进口计量器具，未取得国家颁发的型式批准证书的", .caseFact, "", .ban, "进口、销售"⟩
theorem rule_419863ec2cee_10 (e : Evidence) :
    favorable (review check_419863ec2cee_10 e) ↔ supported check_419863ec2cee_10 e :=
  review_iff check_419863ec2cee_10 e
example : tests check_419863ec2cee_10 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十条（节选）　直接用于贸易结算的电能表、水表、燃气表、流量计等计量器具，未按照规定申请检定或者检定不合格的，不得安装和投入使用。
条件禁令分支核对
-/
def check_419863ec2cee_20 : Rule := ⟨"直接用于贸易结算的电能表、水表、燃气表、流量计等计量器具，未按照规定申请检定或者检定不合格的", .caseFact, "", .ban, "安装和投入使用"⟩
theorem rule_419863ec2cee_20 (e : Evidence) :
    favorable (review check_419863ec2cee_20 e) ↔ supported check_419863ec2cee_20 e :=
  review_iff check_419863ec2cee_20 e
example : tests check_419863ec2cee_20 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第三十九条（节选）　客运经营者发生安全责任事故的，应当采取措施，及时整改；
条件履责分支核对
-/
def check_6c94a8a8a5c2_39 : Rule := ⟨"客运经营者发生安全责任事故的", .caseFact, "", .duty, "采取措施，及时整改"⟩
theorem rule_6c94a8a8a5c2_39 (e : Evidence) :
    favorable (review check_6c94a8a8a5c2_39 e) ↔ supported check_6c94a8a8a5c2_39 e :=
  review_iff check_6c94a8a8a5c2_39 e
example : tests check_6c94a8a8a5c2_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十条（节选）　快递企业接受网络购物、电视购物和邮购等经营者的委托提供快递服务的，应当与经营者签订合同，明确快件投递时验收环节的权利义务。
条件履责分支核对
-/
def check_2c9507505cfe_30 : Rule := ⟨"快递企业接受网络购物、电视购物和邮购等经营者的委托提供快递服务的", .caseFact, "", .duty, "与经营者签订合同，明确快件投递时验收环节的权利义务"⟩
theorem rule_2c9507505cfe_30 (e : Evidence) :
    favorable (review check_2c9507505cfe_30 e) ↔ supported check_2c9507505cfe_30 e :=
  review_iff check_2c9507505cfe_30 e
example : tests check_2c9507505cfe_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第五十一条（节选）　因安全生产违法行为造成铁路重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_de1fa597a792_51 : Rule := ⟨"因安全生产违法行为造成铁路重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_de1fa597a792_51 (e : Evidence) :
    favorable (review check_de1fa597a792_51 e) ↔ supported check_de1fa597a792_51 e :=
  review_iff check_de1fa597a792_51 e
example : tests check_de1fa597a792_51 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第三十八条（节选）　职工一方申请仲裁、提起诉讼的，工会或者其上一级工会应当依法给予支持和帮助。
条件履责分支核对
-/
def check_a22c73038ed0_38 : Rule := ⟨"职工一方申请仲裁、提起诉讼的", .caseFact, "工会或者其上一级工会", .duty, "依法给予支持和帮助"⟩
theorem rule_a22c73038ed0_38 (e : Evidence) :
    favorable (review check_a22c73038ed0_38 e) ↔ supported check_a22c73038ed0_38 e :=
  review_iff check_a22c73038ed0_38 e
example : tests check_a22c73038ed0_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十八条（节选）　电力企业违反本条例的规定中断供电或者未及时恢复供电，给用户造成损失的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_a86c08691218_28 : Rule := ⟨"电力企业违反本条例的规定中断供电或者未及时恢复供电，给用户造成损失的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_a86c08691218_28 (e : Evidence) :
    favorable (review check_a86c08691218_28 e) ↔ supported check_a86c08691218_28 e :=
  review_iff check_a86c08691218_28 e
example : tests check_a86c08691218_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第五十三条（节选）　发现备案的食品安全标准违反有关法律法规，或者低于食品安全国家标准、地方标准的，省人民政府卫生健康主管部门应当予以纠正。
条件履责分支核对
-/
def check_73230c315ebb_53 : Rule := ⟨"发现备案的食品安全标准违反有关法律法规，或者低于食品安全国家标准、地方标准的", .caseFact, "省人民政府卫生健康主管部门", .duty, "予以纠正"⟩
theorem rule_73230c315ebb_53 (e : Evidence) :
    favorable (review check_73230c315ebb_53 e) ↔ supported check_73230c315ebb_53 e :=
  review_iff check_73230c315ebb_53 e
example : tests check_73230c315ebb_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第七十条（节选）　食品安全监督管理部门接到投诉、举报，对属于本部门职责的，应当受理并在规定期限内及时进行处理、答复；
条件履责分支核对
-/
def check_73230c315ebb_70 : Rule := ⟨"食品安全监督管理部门接到投诉、举报，对属于本部门职责的", .caseFact, "", .duty, "受理并在规定期限内及时进行处理、答复"⟩
theorem rule_73230c315ebb_70 (e : Evidence) :
    favorable (review check_73230c315ebb_70 e) ↔ supported check_73230c315ebb_70 e :=
  review_iff check_73230c315ebb_70 e
example : tests check_73230c315ebb_70 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十条（节选）　高速公路建设需要移动或者拆迁桥梁、渡槽、管道、杆线、电力和通讯设施等以及对其他道路设施造成损害的，高速公路建设单位应当按照不低于该设施原有的技术标准予以修复，或者给予相应的经济补偿。
条件履责分支核对
-/
def check_b3ba3e7c2f82_10 : Rule := ⟨"高速公路建设需要移动或者拆迁桥梁、渡槽、管道、杆线、电力和通讯设施等以及对其他道路设施造成损害的", .caseFact, "高速公路建设单位", .duty, "按照不低于该设施原有的技术标准予以修复，或者给予相应的经济补偿"⟩
theorem rule_b3ba3e7c2f82_10 (e : Evidence) :
    favorable (review check_b3ba3e7c2f82_10 e) ↔ supported check_b3ba3e7c2f82_10 e :=
  review_iff check_b3ba3e7c2f82_10 e
example : tests check_b3ba3e7c2f82_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
