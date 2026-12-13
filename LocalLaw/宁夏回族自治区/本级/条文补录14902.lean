import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十六条（节选）　自治区人民政府卫生健康部门应当建立精神卫生信息管理平台，实时录入、更新相关数据信息，推动数字资源共享，提升信息化管理水平。
明示主体的整句履行义务
-/
def check_375cf2a653a3_16 : Rule :=
  ⟨"自治区人民政府卫生健康部门", "自治区人民政府卫生健康部门", "", "建立精神卫生信息管理平台，实时录入、更新相关数据信息，推动数字资源共享，提升信息化管理水平", .duty⟩
theorem rule_375cf2a653a3_16 (e : Evidence) :
    review check_375cf2a653a3_16 e = outcome check_375cf2a653a3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_375cf2a653a3_16.context = .yes ∧ e.party check_375cf2a653a3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_375cf2a653a3_16.action = .yes ∧ qualification check_375cf2a653a3_16 e = .yes :=
  review_iff check_375cf2a653a3_16 e
example : tests check_375cf2a653a3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e891afac466d
原文节选
第十九条（节选）　自治区人民政府应当通过建立健全基本养老保险、医疗保险制度，保障老年人的基本生活和基本医疗需要，并适时提高基本养老保险待遇水平。
明示主体的整句履行义务
-/
def check_3a8c87355fcf_19 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "通过建立健全基本养老保险、医疗保险制度，保障老年人的基本生活和基本医疗需要，并适时提高基本养老保险待遇水平", .duty⟩
theorem rule_3a8c87355fcf_19 (e : Evidence) :
    review check_3a8c87355fcf_19 e = outcome check_3a8c87355fcf_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a8c87355fcf_19.context = .yes ∧ e.party check_3a8c87355fcf_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a8c87355fcf_19.action = .yes ∧ qualification check_3a8c87355fcf_19 e = .yes :=
  review_iff check_3a8c87355fcf_19 e
example : tests check_3a8c87355fcf_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196333e6a005cd1
原文节选
第四十条（节选）　消防、环境卫生等市政设施的产权人或者管理人应当加强用水设施管理，防止水的泄漏、流失或者挪作他用。
明示主体的整句履行义务
-/
def check_fb7cbc8ec7c5_40 : Rule :=
  ⟨"消防、环境卫生等市政设施的产权人或者管理人", "消防、环境卫生等市政设施的产权人或者管理人", "", "加强用水设施管理，防止水的泄漏、流失或者挪作他用", .duty⟩
theorem rule_fb7cbc8ec7c5_40 (e : Evidence) :
    review check_fb7cbc8ec7c5_40 e = outcome check_fb7cbc8ec7c5_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb7cbc8ec7c5_40.context = .yes ∧ e.party check_fb7cbc8ec7c5_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb7cbc8ec7c5_40.action = .yes ∧ qualification check_fb7cbc8ec7c5_40 e = .yes :=
  review_iff check_fb7cbc8ec7c5_40 e
example : tests check_fb7cbc8ec7c5_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十一条（节选）　行政执法主体应当将法律、法规、规章授予的职权统一视为职责，层层分解执法责任，以责任制约权力，建立健全行政执法责任制、评议考核制和过错责任追究制，健全完善行政执法与刑事司法的衔接制度。
明示主体的整句履行义务
-/
def check_59a581020a34_11 : Rule :=
  ⟨"行政执法主体", "行政执法主体", "", "将法律、法规、规章授予的职权统一视为职责，层层分解执法责任，以责任制约权力，建立健全行政执法责任制、评议考核制和过错责任追究制，健全完善行政执法与刑事司法的衔接制度", .duty⟩
theorem rule_59a581020a34_11 (e : Evidence) :
    review check_59a581020a34_11 e = outcome check_59a581020a34_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_11.context = .yes ∧ e.party check_59a581020a34_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_11.action = .yes ∧ qualification check_59a581020a34_11 e = .yes :=
  review_iff check_59a581020a34_11 e
example : tests check_59a581020a34_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十六条（节选）　行政执法主体应当建立和落实本单位内部的行政执法监督检查制度，对本单位的行政执法活动进行经常性的监督检查，及时发现和纠正本单位违法或者不当的行政行为。
明示主体的整句履行义务
-/
def check_59a581020a34_16 : Rule :=
  ⟨"行政执法主体", "行政执法主体", "", "建立和落实本单位内部的行政执法监督检查制度，对本单位的行政执法活动进行经常性的监督检查，及时发现和纠正本单位违法或者不当的行政行为", .duty⟩
theorem rule_59a581020a34_16 (e : Evidence) :
    review check_59a581020a34_16 e = outcome check_59a581020a34_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_16.context = .yes ∧ e.party check_59a581020a34_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_16.action = .yes ∧ qualification check_59a581020a34_16 e = .yes :=
  review_iff check_59a581020a34_16 e
example : tests check_59a581020a34_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第二十六条（节选）　设区的市以上公安机关应当对计算机信息系统安全等级测评工作进行监督管理。
明示主体的整句履行义务
-/
def check_9eda0f7342eb_26 : Rule :=
  ⟨"设区的市以上公安机关", "设区的市以上公安机关", "", "对计算机信息系统安全等级测评工作进行监督管理", .duty⟩
theorem rule_9eda0f7342eb_26 (e : Evidence) :
    review check_9eda0f7342eb_26 e = outcome check_9eda0f7342eb_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9eda0f7342eb_26.context = .yes ∧ e.party check_9eda0f7342eb_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9eda0f7342eb_26.action = .yes ∧ qualification check_9eda0f7342eb_26 e = .yes :=
  review_iff check_9eda0f7342eb_26 e
example : tests check_9eda0f7342eb_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区贺兰山东麓葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1b9b72d7ece
原文节选
第二十三条（节选）　产区管理机构应当会同自治区人民政府农业农村、林业和草原管理部门根据需要建立酿酒葡萄种质资源圃、种质资源保护地，加强对酿酒葡萄种质资源的保护。
明示主体的整句履行义务
-/
def check_c53e3c463fea_23 : Rule :=
  ⟨"产区管理机构", "产区管理机构", "", "会同自治区人民政府农业农村、林业和草原管理部门根据需要建立酿酒葡萄种质资源圃、种质资源保护地，加强对酿酒葡萄种质资源的保护", .duty⟩
theorem rule_c53e3c463fea_23 (e : Evidence) :
    review check_c53e3c463fea_23 e = outcome check_c53e3c463fea_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c53e3c463fea_23.context = .yes ∧ e.party check_c53e3c463fea_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c53e3c463fea_23.action = .yes ∧ qualification check_c53e3c463fea_23 e = .yes :=
  review_iff check_c53e3c463fea_23 e
example : tests check_c53e3c463fea_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第八条（节选）　公安机关交通管理部门应当将专业道路运输企业车辆驾驶人交通事故和交通安全违法行为记录抄告交通运输主管部门，抄告情况作为交通运输主管部门对专业道路运输企业营运管理的重要内容。
明示主体的整句履行义务
-/
def check_50e39f718b2e_8 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "将专业道路运输企业车辆驾驶人交通事故和交通安全违法行为记录抄告交通运输主管部门，抄告情况作为交通运输主管部门对专业道路运输企业营运管理的重要内容", .duty⟩
theorem rule_50e39f718b2e_8 (e : Evidence) :
    review check_50e39f718b2e_8 e = outcome check_50e39f718b2e_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_8.context = .yes ∧ e.party check_50e39f718b2e_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_8.action = .yes ∧ qualification check_50e39f718b2e_8 e = .yes :=
  review_iff check_50e39f718b2e_8 e
example : tests check_50e39f718b2e_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六十七条（节选）　公安机关交通管理部门应当根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的交通事故责任。
明示主体的整句履行义务
-/
def check_50e39f718b2e_67 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "根据当事人的行为对发生交通事故所起的作用以及过错的严重程度，确定当事人的交通事故责任", .duty⟩
theorem rule_50e39f718b2e_67 (e : Evidence) :
    review check_50e39f718b2e_67 e = outcome check_50e39f718b2e_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_67.context = .yes ∧ e.party check_50e39f718b2e_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_67.action = .yes ∧ qualification check_50e39f718b2e_67 e = .yes :=
  review_iff check_50e39f718b2e_67 e
example : tests check_50e39f718b2e_67 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第七十五条（节选）　公安机关交通管理部门应当加强对交通警察的教育和管理，提高交通警察的素质和道路交通管理水平。
明示主体的整句履行义务
-/
def check_50e39f718b2e_75 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "加强对交通警察的教育和管理，提高交通警察的素质和道路交通管理水平", .duty⟩
theorem rule_50e39f718b2e_75 (e : Evidence) :
    review check_50e39f718b2e_75 e = outcome check_50e39f718b2e_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_75.context = .yes ∧ e.party check_50e39f718b2e_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_75.action = .yes ∧ qualification check_50e39f718b2e_75 e = .yes :=
  review_iff check_50e39f718b2e_75 e
example : tests check_50e39f718b2e_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十九条（节选）　各级人民政府应当制定地震应急预案，并适时修订。
明示主体的整句履行义务
-/
def check_32d46db29ecb_29 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "制定地震应急预案，并适时修订", .duty⟩
theorem rule_32d46db29ecb_29 (e : Evidence) :
    review check_32d46db29ecb_29 e = outcome check_32d46db29ecb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_29.context = .yes ∧ e.party check_32d46db29ecb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_29.action = .yes ∧ qualification check_32d46db29ecb_29 e = .yes :=
  review_iff check_32d46db29ecb_29 e
example : tests check_32d46db29ecb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第三十三条（节选）　气象、水利、国土资源、卫生、环境保护等主管部门以及工程设施的经营管理单位应当加强对地震灾害监测、预防和应急处置工作。
明示主体的整句履行义务
-/
def check_32d46db29ecb_33 : Rule :=
  ⟨"气象、水利、国土资源、卫生、环境保护等主管部门以及工程设施的经营管理单位", "气象、水利、国土资源、卫生、环境保护等主管部门以及工程设施的经营管理单位", "", "加强对地震灾害监测、预防和应急处置工作", .duty⟩
theorem rule_32d46db29ecb_33 (e : Evidence) :
    review check_32d46db29ecb_33 e = outcome check_32d46db29ecb_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d46db29ecb_33.context = .yes ∧ e.party check_32d46db29ecb_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d46db29ecb_33.action = .yes ∧ qualification check_32d46db29ecb_33 e = .yes :=
  review_iff check_32d46db29ecb_33 e
example : tests check_32d46db29ecb_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第十一条（节选）　县级以上人民政府卫生健康、体育、市场监管等有关部门可以对其工作领域内的非物质文化遗产进行调查，并在调查结束后六十日内将所取得的实物图片、资料复制件汇交同级文化和旅游主管部门。
明示主体的整句选择办理
-/
def check_a37e4e8b3cfc_11 : Rule :=
  ⟨"县级以上人民政府卫生健康、体育、市场监管等有关部门", "县级以上人民政府卫生健康、体育、市场监管等有关部门", "", "对其工作领域内的非物质文化遗产进行调查，并在调查结束后六十日内将所取得的实物图片、资料复制件汇交同级文化和旅游主管部门", .choice⟩
theorem rule_a37e4e8b3cfc_11 (e : Evidence) :
    review check_a37e4e8b3cfc_11 e = outcome check_a37e4e8b3cfc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a37e4e8b3cfc_11.context = .yes ∧ e.party check_a37e4e8b3cfc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a37e4e8b3cfc_11.action = .yes ∧ qualification check_a37e4e8b3cfc_11 e = .yes :=
  review_iff check_a37e4e8b3cfc_11 e
example : tests check_a37e4e8b3cfc_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十二条（节选）　学校应当对未成年学生进行自我保护及预防犯罪法律知识教育，逐步配备具备资质条件的专职或者兼职心理教师，对未成年学生进行心理健康教育。
明示主体的整句履行义务
-/
def check_73080d1649fa_12 : Rule :=
  ⟨"学校", "学校", "", "对未成年学生进行自我保护及预防犯罪法律知识教育，逐步配备具备资质条件的专职或者兼职心理教师，对未成年学生进行心理健康教育", .duty⟩
theorem rule_73080d1649fa_12 (e : Evidence) :
    review check_73080d1649fa_12 e = outcome check_73080d1649fa_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_12.context = .yes ∧ e.party check_73080d1649fa_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_12.action = .yes ∧ qualification check_73080d1649fa_12 e = .yes :=
  review_iff check_73080d1649fa_12 e
example : tests check_73080d1649fa_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
