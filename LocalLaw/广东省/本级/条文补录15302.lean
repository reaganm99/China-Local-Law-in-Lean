import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第二十四条（节选）　县级以上人民政府成品油流通主管部门应当会同公安、生态环境、住房城乡建设、交通运输、应急管理、市场监督管理、消防救援等有关部门和机构依托省成品油流通管理信息系统，归集成品油批发、仓储、零售经营企业名录和自用加油装置、成品油质量检验、成品油运输等信息以及有关行政许可、违法行为查处等情况，建立信息共享机制，推动实现信息跨部门、跨地区、跨领域共享和成品油流通全链条可追溯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1cb9277218b_24 : Rule :=
  ⟨"县级以上人民政府成品油流通主管部门", "县级以上人民政府成品油流通主管部门", "", "会同公安、生态环境、住房城乡建设、交通运输、应急管理、市场监督管理、消防救援等有关部门和机构依托省成品油流通管理信息系统，归集成品油批发、仓储、零售经营企业名录和自用加油装置、成品油质量检验、成品油运输等信息以及有关行政许可、违法行为查处等情况，建立信息共享机制，推动实现信息跨部门、跨地区、跨领域共享和成品油流通全链条可追溯", .duty⟩
theorem rule_c1cb9277218b_24 (e : Evidence) :
    review check_c1cb9277218b_24 e = outcome check_c1cb9277218b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1cb9277218b_24.context = .yes ∧ e.party check_c1cb9277218b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1cb9277218b_24.action = .yes ∧ qualification check_c1cb9277218b_24 e = .yes :=
  review_iff check_c1cb9277218b_24 e
example : tests check_c1cb9277218b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第十六条（节选）　用于征收有关房地产税、确定房地产损失补偿或者赔偿金额依据的评估书，必须经房地产管理部门认可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_975a2db0da3d_16 : Rule :=
  ⟨"用于征收有关房地产税、确定房地产损失补偿或者赔偿金额依据的评估书，", "本分句依上下文确定的适用主体", "", "经房地产管理部门认可", .duty⟩
theorem rule_975a2db0da3d_16 (e : Evidence) :
    review check_975a2db0da3d_16 e = outcome check_975a2db0da3d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_975a2db0da3d_16.context = .yes ∧ e.party check_975a2db0da3d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_975a2db0da3d_16.action = .yes ∧ qualification check_975a2db0da3d_16 e = .yes :=
  review_iff check_975a2db0da3d_16 e
example : tests check_975a2db0da3d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第四十三条（节选）　网信部门应当会同公安、教育等主管部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理，净化网络环境；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_74e9b18dd9da_43 : Rule :=
  ⟨"网信部门", "网信部门", "", "会同公安、教育等主管部门推动网络文明建设，制定互联网文明行为规范，加强网络空间治理，净化网络环境", .duty⟩
theorem rule_74e9b18dd9da_43 (e : Evidence) :
    review check_74e9b18dd9da_43 e = outcome check_74e9b18dd9da_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_74e9b18dd9da_43.context = .yes ∧ e.party check_74e9b18dd9da_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74e9b18dd9da_43.action = .yes ∧ qualification check_74e9b18dd9da_43 e = .yes :=
  review_iff check_74e9b18dd9da_43 e
example : tests check_74e9b18dd9da_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二条（节选）　在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电监测以及相关管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef99b9ac4dbb_2 : Rule :=
  ⟨"在本省行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电监测以及相关管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_ef99b9ac4dbb_2 (e : Evidence) :
    review check_ef99b9ac4dbb_2 e = outcome check_ef99b9ac4dbb_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef99b9ac4dbb_2.context = .yes ∧ e.party check_ef99b9ac4dbb_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef99b9ac4dbb_2.action = .yes ∧ qualification check_ef99b9ac4dbb_2 e = .yes :=
  review_iff check_ef99b9ac4dbb_2 e
example : tests check_ef99b9ac4dbb_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三条（节选）　国家、社会、学校和家庭应当优化未成年人成长环境，保障未成年人合法权益，教育和帮助未成年人增强自我保护意识和能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2efe1393b67_3 : Rule :=
  ⟨"国家、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "优化未成年人成长环境，保障未成年人合法权益，教育和帮助未成年人增强自我保护意识和能力", .duty⟩
theorem rule_a2efe1393b67_3 (e : Evidence) :
    review check_a2efe1393b67_3 e = outcome check_a2efe1393b67_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_3.context = .yes ∧ e.party check_a2efe1393b67_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_3.action = .yes ∧ qualification check_a2efe1393b67_3 e = .yes :=
  review_iff check_a2efe1393b67_3 e
example : tests check_a2efe1393b67_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十七条（节选）　学校应当主动配合公安机关维护校园周边治安，预防和制止扰乱教学秩序或者危害未成年学生人身、财产安全的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2efe1393b67_27 : Rule :=
  ⟨"学校", "学校", "", "主动配合公安机关维护校园周边治安，预防和制止扰乱教学秩序或者危害未成年学生人身、财产安全的行为", .duty⟩
theorem rule_a2efe1393b67_27 (e : Evidence) :
    review check_a2efe1393b67_27 e = outcome check_a2efe1393b67_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_27.context = .yes ∧ e.party check_a2efe1393b67_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_27.action = .yes ∧ qualification check_a2efe1393b67_27 e = .yes :=
  review_iff check_a2efe1393b67_27 e
example : tests check_a2efe1393b67_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第四十五条（节选）　公安机关、人民检察院、人民法院办理未成年人案件，应当依法采取措施，优先保护未成年人权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2efe1393b67_45 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人案件，", "本分句依上下文确定的适用主体", "依法", "采取措施，优先保护未成年人权益", .duty⟩
theorem rule_a2efe1393b67_45 (e : Evidence) :
    review check_a2efe1393b67_45 e = outcome check_a2efe1393b67_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_45.context = .yes ∧ e.party check_a2efe1393b67_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_45.action = .yes ∧ qualification check_a2efe1393b67_45 e = .yes :=
  review_iff check_a2efe1393b67_45 e
example : tests check_a2efe1393b67_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第四十八条（节选）　公安机关、人民检察院、人民法院、司法行政机关办理未成年人案件，可以聘请熟悉未成年人工作的人员担任社会调查员、社会观护员、未成年犯帮教员、心理咨询员等，保障未成年人合法权益。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a2efe1393b67_48 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政机关办理未成年人案件，", "本分句依上下文确定的适用主体", "", "聘请熟悉未成年人工作的人员担任社会调查员、社会观护员、未成年犯帮教员、心理咨询员等，保障未成年人合法权益", .choice⟩
theorem rule_a2efe1393b67_48 (e : Evidence) :
    review check_a2efe1393b67_48 e = outcome check_a2efe1393b67_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2efe1393b67_48.context = .yes ∧ e.party check_a2efe1393b67_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2efe1393b67_48.action = .yes ∧ qualification check_a2efe1393b67_48 e = .yes :=
  review_iff check_a2efe1393b67_48 e
example : tests check_a2efe1393b67_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第二十一条（节选）　排气污染物不符合注册登记时国家和地方规定机动车污染物排放标准的机动车，不得上路行驶。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_648788fd1c7e_21 : Rule :=
  ⟨"排气污染物不符合注册登记时国家和地方规定机动车污染物排放标准的机动车，", "本分句依上下文确定的适用主体", "", "上路行驶", .ban⟩
theorem rule_648788fd1c7e_21 (e : Evidence) :
    review check_648788fd1c7e_21 e = outcome check_648788fd1c7e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_648788fd1c7e_21.context = .yes ∧ e.party check_648788fd1c7e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_648788fd1c7e_21.action = .yes ∧ qualification check_648788fd1c7e_21 e = .yes :=
  review_iff check_648788fd1c7e_21 e
example : tests check_648788fd1c7e_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十三条（节选）　县级以上人民政府应当加强对标准化服务机构的培育工作，引导企业、社会团体和教育、科研机构、标准出版发行机构等参与标准化服务，推进标准化服务业与相关产业融合发展，引导社会各界加大投入、促进广东先进标准创新和标准化服务业发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847b7b9ab5dc_33 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对标准化服务机构的培育工作，引导企业、社会团体和教育、科研机构、标准出版发行机构等参与标准化服务，推进标准化服务业与相关产业融合发展，引导社会各界加大投入、促进广东先进标准创新和标准化服务业发展", .duty⟩
theorem rule_847b7b9ab5dc_33 (e : Evidence) :
    review check_847b7b9ab5dc_33 e = outcome check_847b7b9ab5dc_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_847b7b9ab5dc_33.context = .yes ∧ e.party check_847b7b9ab5dc_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847b7b9ab5dc_33.action = .yes ∧ qualification check_847b7b9ab5dc_33 e = .yes :=
  review_iff check_847b7b9ab5dc_33 e
example : tests check_847b7b9ab5dc_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第三十九条（节选）　被检查的单位和个人应当配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_847b7b9ab5dc_39 : Rule :=
  ⟨"被检查的单位和个人", "被检查的单位和个人", "", "配合", .duty⟩
theorem rule_847b7b9ab5dc_39 (e : Evidence) :
    review check_847b7b9ab5dc_39 e = outcome check_847b7b9ab5dc_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_847b7b9ab5dc_39.context = .yes ∧ e.party check_847b7b9ab5dc_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847b7b9ab5dc_39.action = .yes ∧ qualification check_847b7b9ab5dc_39 e = .yes :=
  review_iff check_847b7b9ab5dc_39 e
example : tests check_847b7b9ab5dc_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十六条（节选）　综合档案馆和专门档案馆的馆库建设应当符合国家档案馆建筑设计规范和标准等规定，满足社会服务功能的需要，并采用先进技术和设备保管档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0809deadbb0_26 : Rule :=
  ⟨"综合档案馆和专门档案馆的馆库建设", "综合档案馆和专门档案馆的馆库建设", "", "符合国家档案馆建筑设计规范和标准等规定，满足社会服务功能的需要，并采用先进技术和设备保管档案", .duty⟩
theorem rule_a0809deadbb0_26 (e : Evidence) :
    review check_a0809deadbb0_26 e = outcome check_a0809deadbb0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0809deadbb0_26.context = .yes ∧ e.party check_a0809deadbb0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0809deadbb0_26.action = .yes ∧ qualification check_a0809deadbb0_26 e = .yes :=
  review_iff check_a0809deadbb0_26 e
example : tests check_a0809deadbb0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十条（节选）　属于国家秘密的档案应当到有审批权的保密工作部门办理《中华人民共和国国家秘密载体出境许可证》，海关凭批准证明或者国家秘密载体出境许可证放行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0809deadbb0_30 : Rule :=
  ⟨"属于国家秘密的档案", "属于国家秘密的档案", "", "到有审批权的保密工作部门办理《中华人民共和国国家秘密载体出境许可证》，海关凭批准证明或者国家秘密载体出境许可证放行", .duty⟩
theorem rule_a0809deadbb0_30 (e : Evidence) :
    review check_a0809deadbb0_30 e = outcome check_a0809deadbb0_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0809deadbb0_30.context = .yes ∧ e.party check_a0809deadbb0_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0809deadbb0_30.action = .yes ∧ qualification check_a0809deadbb0_30 e = .yes :=
  review_iff check_a0809deadbb0_30 e
example : tests check_a0809deadbb0_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十三条（节选）　单位和个人利用未开放档案的，应当经档案馆或者档案保管单位批准，并遵守国家保密规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0809deadbb0_33 : Rule :=
  ⟨"单位和个人利用未开放档案的，", "本分句依上下文确定的适用主体", "", "经档案馆或者档案保管单位批准，并遵守国家保密规定", .duty⟩
theorem rule_a0809deadbb0_33 (e : Evidence) :
    review check_a0809deadbb0_33 e = outcome check_a0809deadbb0_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0809deadbb0_33.context = .yes ∧ e.party check_a0809deadbb0_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0809deadbb0_33.action = .yes ∧ qualification check_a0809deadbb0_33 e = .yes :=
  review_iff check_a0809deadbb0_33 e
example : tests check_a0809deadbb0_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十七条（节选）　森林特别防护期内，县级以上人民政府可以在森林防火区设立临时性的森林防火检查站。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c93d9065b1c4_27 : Rule :=
  ⟨"森林特别防护期内", "县级以上人民政府", "", "在森林防火区设立临时性的森林防火检查站", .choice⟩
theorem rule_c93d9065b1c4_27 (e : Evidence) :
    review check_c93d9065b1c4_27 e = outcome check_c93d9065b1c4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93d9065b1c4_27.context = .yes ∧ e.party check_c93d9065b1c4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93d9065b1c4_27.action = .yes ∧ qualification check_c93d9065b1c4_27 e = .yes :=
  review_iff check_c93d9065b1c4_27 e
example : tests check_c93d9065b1c4_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十五条（节选）　接到森林火灾报告后，公安机关应当及时处警，依法调查处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c93d9065b1c4_35 : Rule :=
  ⟨"接到森林火灾报告后", "公安机关", "及时", "处警，依法调查处理", .duty⟩
theorem rule_c93d9065b1c4_35 (e : Evidence) :
    review check_c93d9065b1c4_35 e = outcome check_c93d9065b1c4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c93d9065b1c4_35.context = .yes ∧ e.party check_c93d9065b1c4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c93d9065b1c4_35.action = .yes ∧ qualification check_c93d9065b1c4_35 e = .yes :=
  review_iff check_c93d9065b1c4_35 e
example : tests check_c93d9065b1c4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十四条（节选）　经安全鉴定和充分技术经济论证确属危险，严重影响原有功能效益，或者因功能改变，确需报废的水利工程，由所辖的水行政主管部门审核后报上一级水行政主管部门审批，其中中型以上的水利工程应当报经同级人民政府批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_986893156eb5_14 : Rule :=
  ⟨"经安全鉴定和充分技术经济论证确属危险，严重影响原有功能效益，或者因功能改变，确需报废的水利工程，由所辖的水行政主管部门审核后报上一级水行政主管部门审批，其中中型以上的水利工程", "本分句依上下文确定的适用主体", "", "报经同级人民政府批准", .duty⟩
theorem rule_986893156eb5_14 (e : Evidence) :
    review check_986893156eb5_14 e = outcome check_986893156eb5_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_986893156eb5_14.context = .yes ∧ e.party check_986893156eb5_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_986893156eb5_14.action = .yes ∧ qualification check_986893156eb5_14 e = .yes :=
  review_iff check_986893156eb5_14 e
example : tests check_986893156eb5_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第十五条（节选）　在坡地上造林，种植果树、茶树、油茶等经济林以及中药材的，应当采取修建梯地、鱼鳞坑整地、保留梯地间植被等水土保持措施，防止造成水土流失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ffbf3ebc24fb_15 : Rule :=
  ⟨"在坡地上造林，种植果树、茶树、油茶等经济林以及中药材的，", "本分句依上下文确定的适用主体", "", "采取修建梯地、鱼鳞坑整地、保留梯地间植被等水土保持措施，防止造成水土流失", .duty⟩
theorem rule_ffbf3ebc24fb_15 (e : Evidence) :
    review check_ffbf3ebc24fb_15 e = outcome check_ffbf3ebc24fb_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ffbf3ebc24fb_15.context = .yes ∧ e.party check_ffbf3ebc24fb_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ffbf3ebc24fb_15.action = .yes ∧ qualification check_ffbf3ebc24fb_15 e = .yes :=
  review_iff check_ffbf3ebc24fb_15 e
example : tests check_ffbf3ebc24fb_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第十九条（节选）　承担水文信息采集和情报预报任务的国家基本水文测站和专用水文测站，应当按照规定及时、准确地向县级以上人民政府防汛指挥机构和水行政主管部门提供实时水情信息和水文情报预报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1b48d54ba55_19 : Rule :=
  ⟨"承担水文信息采集和情报预报任务的国家基本水文测站和专用水文测站，", "本分句依上下文确定的适用主体", "", "按照规定及时、准确地向县级以上人民政府防汛指挥机构和水行政主管部门提供实时水情信息和水文情报预报", .duty⟩
theorem rule_a1b48d54ba55_19 (e : Evidence) :
    review check_a1b48d54ba55_19 e = outcome check_a1b48d54ba55_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1b48d54ba55_19.context = .yes ∧ e.party check_a1b48d54ba55_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1b48d54ba55_19.action = .yes ∧ qualification check_a1b48d54ba55_19 e = .yes :=
  review_iff check_a1b48d54ba55_19 e
example : tests check_a1b48d54ba55_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第三十一条（节选）　向城镇污水集中处理设施排放水污染物，应当符合国家或者地方规定的水污染物排放标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa0ffd2b5a0f_31 : Rule :=
  ⟨"向城镇污水集中处理设施排放水污染物，", "本分句依上下文确定的适用主体", "", "符合国家或者地方规定的水污染物排放标准", .duty⟩
theorem rule_fa0ffd2b5a0f_31 (e : Evidence) :
    review check_fa0ffd2b5a0f_31 e = outcome check_fa0ffd2b5a0f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0ffd2b5a0f_31.context = .yes ∧ e.party check_fa0ffd2b5a0f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0ffd2b5a0f_31.action = .yes ∧ qualification check_fa0ffd2b5a0f_31 e = .yes :=
  review_iff check_fa0ffd2b5a0f_31 e
example : tests check_fa0ffd2b5a0f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十七条（节选）　任何单位和个人不得侵占或者损毁输水管道、阀门、泵站等异地引水工程设施。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa0ffd2b5a0f_47 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "侵占或者损毁输水管道、阀门、泵站等异地引水工程设施", .ban⟩
theorem rule_fa0ffd2b5a0f_47 (e : Evidence) :
    review check_fa0ffd2b5a0f_47 e = outcome check_fa0ffd2b5a0f_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0ffd2b5a0f_47.context = .yes ∧ e.party check_fa0ffd2b5a0f_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0ffd2b5a0f_47.action = .yes ∧ qualification check_fa0ffd2b5a0f_47 e = .yes :=
  review_iff check_fa0ffd2b5a0f_47 e
example : tests check_fa0ffd2b5a0f_47 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第四十九条（节选）　新建、改建、扩建的项目应当符合国家产业政策规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa0ffd2b5a0f_49 : Rule :=
  ⟨"新建、改建、扩建的项目", "新建、改建、扩建的项目", "", "符合国家产业政策规定", .duty⟩
theorem rule_fa0ffd2b5a0f_49 (e : Evidence) :
    review check_fa0ffd2b5a0f_49 e = outcome check_fa0ffd2b5a0f_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0ffd2b5a0f_49.context = .yes ∧ e.party check_fa0ffd2b5a0f_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0ffd2b5a0f_49.action = .yes ∧ qualification check_fa0ffd2b5a0f_49 e = .yes :=
  review_iff check_fa0ffd2b5a0f_49 e
example : tests check_fa0ffd2b5a0f_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第四十九条（节选）　县级以上人民政府水行政主管部门对于依照本条例第四十一条、第四十二条、第四十五条、第四十六条规定扣押的非法采砂作业工具、违法运输工具和违法停泊的采砂船舶，河道采砂人、运输人、采砂船舶所有人或者经营人在规定的时间内接受处理的，应当依法予以退还；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdb86caab565_49 : Rule :=
  ⟨"县级以上人民政府水行政主管部门对于依照本条例第四十一条、第四十二条、第四十五条、第四十六条规定扣押的非法采砂作业工具、违法运输工具和违法停泊的采砂船舶，河道采砂人、运输人、采砂船舶所有人或者经营人在规定的时间内接受处理的，", "本分句依上下文确定的适用主体", "依法", "予以退还", .duty⟩
theorem rule_bdb86caab565_49 (e : Evidence) :
    review check_bdb86caab565_49 e = outcome check_bdb86caab565_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb86caab565_49.context = .yes ∧ e.party check_bdb86caab565_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb86caab565_49.action = .yes ∧ qualification check_bdb86caab565_49 e = .yes :=
  review_iff check_bdb86caab565_49 e
example : tests check_bdb86caab565_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第十六条（节选）　人民法院审理强制医疗案件，被申请人或者被告人没有委托诉讼代理人的，应当通知法律援助机构指派律师为其提供法律援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_722b769ff7dd_16 : Rule :=
  ⟨"人民法院审理强制医疗案件，被申请人或者被告人没有委托诉讼代理人的，", "本分句依上下文确定的适用主体", "", "通知法律援助机构指派律师为其提供法律援助", .duty⟩
theorem rule_722b769ff7dd_16 (e : Evidence) :
    review check_722b769ff7dd_16 e = outcome check_722b769ff7dd_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_722b769ff7dd_16.context = .yes ∧ e.party check_722b769ff7dd_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_722b769ff7dd_16.action = .yes ∧ qualification check_722b769ff7dd_16 e = .yes :=
  review_iff check_722b769ff7dd_16 e
example : tests check_722b769ff7dd_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第十二条（节选）　房屋出租人或者其委托代理人应当在流动人口入住后二十四小时内登记其姓名、身份证件种类和号码等基本情况，在三个工作日内报告当地公安派出所或者乡镇、街道承担流动人口服务管理工作的机构，并督促其按照规定申报居住登记或者居住变更登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6d1dc385501_12 : Rule :=
  ⟨"房屋出租人或者其委托代理人", "本分句依上下文确定的适用主体", "", "在流动人口入住后二十四小时内登记其姓名、身份证件种类和号码等基本情况，在三个工作日内报告当地公安派出所或者乡镇、街道承担流动人口服务管理工作的机构，并督促其按照规定申报居住登记或者居住变更登记", .duty⟩
theorem rule_a6d1dc385501_12 (e : Evidence) :
    review check_a6d1dc385501_12 e = outcome check_a6d1dc385501_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6d1dc385501_12.context = .yes ∧ e.party check_a6d1dc385501_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6d1dc385501_12.action = .yes ∧ qualification check_a6d1dc385501_12 e = .yes :=
  review_iff check_a6d1dc385501_12 e
example : tests check_a6d1dc385501_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第十八条（节选）　销售的水产苗种应当附有质量合格证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47305c5ca850_18 : Rule :=
  ⟨"销售的水产苗种", "本分句依上下文确定的适用主体", "", "附有质量合格证", .duty⟩
theorem rule_47305c5ca850_18 (e : Evidence) :
    review check_47305c5ca850_18 e = outcome check_47305c5ca850_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_18.context = .yes ∧ e.party check_47305c5ca850_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_18.action = .yes ∧ qualification check_47305c5ca850_18 e = .yes :=
  review_iff check_47305c5ca850_18 e
example : tests check_47305c5ca850_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十一条（节选）　进口、出口水产苗种，应当依法办理审批手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47305c5ca850_21 : Rule :=
  ⟨"进口、出口水产苗种，", "本分句依上下文确定的适用主体", "依法", "办理审批手续", .duty⟩
theorem rule_47305c5ca850_21 (e : Evidence) :
    review check_47305c5ca850_21 e = outcome check_47305c5ca850_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_21.context = .yes ∧ e.party check_47305c5ca850_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_21.action = .yes ∧ qualification check_47305c5ca850_21 e = .yes :=
  review_iff check_47305c5ca850_21 e
example : tests check_47305c5ca850_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十八条（节选）　因养殖、科学研究及其他特殊需要在特定的渔场、渔汛、使用特殊方法捕捞，或者捕捞具有重要经济价值的水生动植物苗种、亲体的，应当经省人民政府渔业行政主管部门或者其委托的部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47305c5ca850_28 : Rule :=
  ⟨"因养殖、科学研究及其他特殊需要在特定的渔场、渔汛、使用特殊方法捕捞，或者捕捞具有重要经济价值的水生动植物苗种、亲体的，", "本分句依上下文确定的适用主体", "", "经省人民政府渔业行政主管部门或者其委托的部门批准", .duty⟩
theorem rule_47305c5ca850_28 (e : Evidence) :
    review check_47305c5ca850_28 e = outcome check_47305c5ca850_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_28.context = .yes ∧ e.party check_47305c5ca850_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_28.action = .yes ∧ qualification check_47305c5ca850_28 e = .yes :=
  review_iff check_47305c5ca850_28 e
example : tests check_47305c5ca850_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第三十五条（节选）　在鱼、虾、蟹等经济水生动物产卵场和洄游通道建闸、筑坝等建设项目及水下开采的，有关主管部门审批前应当征求县级以上人民政府渔业行政主管部门的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_47305c5ca850_35 : Rule :=
  ⟨"在鱼、虾、蟹等经济水生动物产卵场和洄游通道建闸、筑坝等建设项目及水下开采的，有关主管部门审批前", "本分句依上下文确定的适用主体", "", "征求县级以上人民政府渔业行政主管部门的意见", .duty⟩
theorem rule_47305c5ca850_35 (e : Evidence) :
    review check_47305c5ca850_35 e = outcome check_47305c5ca850_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_47305c5ca850_35.context = .yes ∧ e.party check_47305c5ca850_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47305c5ca850_35.action = .yes ∧ qualification check_47305c5ca850_35 e = .yes :=
  review_iff check_47305c5ca850_35 e
example : tests check_47305c5ca850_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三十四条（节选）　渔业船舶不得超过核定的航区或者抗风等级航行和作业。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f04223f90c3_34 : Rule :=
  ⟨"渔业船舶", "本分句依上下文确定的适用主体", "", "超过核定的航区或者抗风等级航行和作业", .ban⟩
theorem rule_1f04223f90c3_34 (e : Evidence) :
    review check_1f04223f90c3_34 e = outcome check_1f04223f90c3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f04223f90c3_34.context = .yes ∧ e.party check_1f04223f90c3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f04223f90c3_34.action = .yes ∧ qualification check_1f04223f90c3_34 e = .yes :=
  review_iff check_1f04223f90c3_34 e
example : tests check_1f04223f90c3_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第三十二条（节选）　港口经营人从事危险货物港口作业，应当按照国家有关规定，向县级以上人民政府港口行政管理部门申请危险货物港口作业资质认定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5cb5fa1f73a2_32 : Rule :=
  ⟨"港口经营人从事危险货物港口作业，", "本分句依上下文确定的适用主体", "", "按照国家有关规定，向县级以上人民政府港口行政管理部门申请危险货物港口作业资质认定", .duty⟩
theorem rule_5cb5fa1f73a2_32 (e : Evidence) :
    review check_5cb5fa1f73a2_32 e = outcome check_5cb5fa1f73a2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cb5fa1f73a2_32.context = .yes ∧ e.party check_5cb5fa1f73a2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cb5fa1f73a2_32.action = .yes ∧ qualification check_5cb5fa1f73a2_32 e = .yes :=
  review_iff check_5cb5fa1f73a2_32 e
example : tests check_5cb5fa1f73a2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第四十三条（节选）　医疗卫生机构、学校、住宅小区、建筑工地、集贸市场、花卉市场、公园、公共厕所、资源回收站、垃圾中转站、垃圾处理场、市政管井、下水道系统等易孳生病媒生物场所和设施，应当完善和落实病媒生物预防控制措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27e71cb82a11_43 : Rule :=
  ⟨"医疗卫生机构、学校、住宅小区、建筑工地、集贸市场、花卉市场、公园、公共厕所、资源回收站、垃圾中转站、垃圾处理场、市政管井、下水道系统等易孳生病媒生物场所和设施，", "本分句依上下文确定的适用主体", "", "完善和落实病媒生物预防控制措施", .duty⟩
theorem rule_27e71cb82a11_43 (e : Evidence) :
    review check_27e71cb82a11_43 e = outcome check_27e71cb82a11_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_27e71cb82a11_43.context = .yes ∧ e.party check_27e71cb82a11_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27e71cb82a11_43.action = .yes ∧ qualification check_27e71cb82a11_43 e = .yes :=
  review_iff check_27e71cb82a11_43 e
example : tests check_27e71cb82a11_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十七条（节选）　机关、企业事业单位和其他组织应当对本单位职工进行健康教育，组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27e71cb82a11_57 : Rule :=
  ⟨"机关、企业事业单位和其他组织", "机关、企业事业单位和其他组织", "", "对本单位职工进行健康教育，组织健康检查，减少和控制职业伤害、职业病以及其他相关疾病发生", .duty⟩
theorem rule_27e71cb82a11_57 (e : Evidence) :
    review check_27e71cb82a11_57 e = outcome check_27e71cb82a11_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_27e71cb82a11_57.context = .yes ∧ e.party check_27e71cb82a11_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27e71cb82a11_57.action = .yes ∧ qualification check_27e71cb82a11_57 e = .yes :=
  review_iff check_27e71cb82a11_57 e
example : tests check_27e71cb82a11_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第三十四条（节选）　特种设备的检验、检测应当由依法核准的特种设备检验检测机构进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ecbb29321be5_34 : Rule :=
  ⟨"特种设备的检验、检测", "本分句依上下文确定的适用主体", "", "由依法核准的特种设备检验检测机构进行", .duty⟩
theorem rule_ecbb29321be5_34 (e : Evidence) :
    review check_ecbb29321be5_34 e = outcome check_ecbb29321be5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ecbb29321be5_34.context = .yes ∧ e.party check_ecbb29321be5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ecbb29321be5_34.action = .yes ∧ qualification check_ecbb29321be5_34 e = .yes :=
  review_iff check_ecbb29321be5_34 e
example : tests check_ecbb29321be5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第十条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设相应的污染防治配套设施以及综合利用和无害化处理设施并保障其正常运行；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64dad8361302_10 : Rule :=
  ⟨"畜禽养殖场", "本分句依上下文确定的适用主体", "", "根据养殖规模和污染防治需要，建设相应的污染防治配套设施以及综合利用和无害化处理设施并保障其正常运行", .duty⟩
theorem rule_64dad8361302_10 (e : Evidence) :
    review check_64dad8361302_10 e = outcome check_64dad8361302_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_64dad8361302_10.context = .yes ∧ e.party check_64dad8361302_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64dad8361302_10.action = .yes ∧ qualification check_64dad8361302_10 e = .yes :=
  review_iff check_64dad8361302_10 e
example : tests check_64dad8361302_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37aa90d11cd9
原文节选
第十六条（节选）　有关部门应当推动环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施等向公众开放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e0f04755d60_16 : Rule :=
  ⟨"有关部门", "有关部门", "", "推动环境监测设施、城市污水处理设施、城市生活垃圾处理设施、危险废物和废弃电器电子产品处理设施等向公众开放", .duty⟩
theorem rule_0e0f04755d60_16 (e : Evidence) :
    review check_0e0f04755d60_16 e = outcome check_0e0f04755d60_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e0f04755d60_16.context = .yes ∧ e.party check_0e0f04755d60_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e0f04755d60_16.action = .yes ∧ qualification check_0e0f04755d60_16 e = .yes :=
  review_iff check_0e0f04755d60_16 e
example : tests check_0e0f04755d60_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十四条（节选）　工商行政管理、质量技术监督、卫生行政、公安等部门按其职责查获的盐产品，必须按国家有关罚没财物的管理规定交由当地盐业行政主管部门处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7a0b5ac66f3_34 : Rule :=
  ⟨"工商行政管理、质量技术监督、卫生行政、公安等部门按其职责查获的盐产品，", "本分句依上下文确定的适用主体", "", "按国家有关罚没财物的管理规定交由当地盐业行政主管部门处理", .duty⟩
theorem rule_c7a0b5ac66f3_34 (e : Evidence) :
    review check_c7a0b5ac66f3_34 e = outcome check_c7a0b5ac66f3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7a0b5ac66f3_34.context = .yes ∧ e.party check_c7a0b5ac66f3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7a0b5ac66f3_34.action = .yes ∧ qualification check_c7a0b5ac66f3_34 e = .yes :=
  review_iff check_c7a0b5ac66f3_34 e
example : tests check_c7a0b5ac66f3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第三十四条（节选）　负责社会保险基金监督的行政部门应当做好信息保密工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1f31acfacfe0_34 : Rule :=
  ⟨"负责社会保险基金监督的行政部门", "负责社会保险基金监督的行政部门", "", "做好信息保密工作", .duty⟩
theorem rule_1f31acfacfe0_34 (e : Evidence) :
    review check_1f31acfacfe0_34 e = outcome check_1f31acfacfe0_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f31acfacfe0_34.context = .yes ∧ e.party check_1f31acfacfe0_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f31acfacfe0_34.action = .yes ∧ qualification check_1f31acfacfe0_34 e = .yes :=
  review_iff check_1f31acfacfe0_34 e
example : tests check_1f31acfacfe0_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第十八条（节选）　公开个人相关信息，应当进行必要脱敏处理，并采取安全保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f33edbcd2fa9_18 : Rule :=
  ⟨"公开个人相关信息，", "本分句依上下文确定的适用主体", "", "进行必要脱敏处理，并采取安全保护措施", .duty⟩
theorem rule_f33edbcd2fa9_18 (e : Evidence) :
    review check_f33edbcd2fa9_18 e = outcome check_f33edbcd2fa9_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f33edbcd2fa9_18.context = .yes ∧ e.party check_f33edbcd2fa9_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f33edbcd2fa9_18.action = .yes ∧ qualification check_f33edbcd2fa9_18 e = .yes :=
  review_iff check_f33edbcd2fa9_18 e
example : tests check_f33edbcd2fa9_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十六条（节选）　救助管理机构对滞留的流浪、乞讨及其走失人员，应当会同教育、卫生健康等部门，根据其年龄、智力、心理、身体状况，在站内开展疾病治疗、行为矫治等基本照料服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8df9b92c80c1_66 : Rule :=
  ⟨"救助管理机构对滞留的流浪、乞讨及其走失人员，", "本分句依上下文确定的适用主体", "", "会同教育、卫生健康等部门，根据其年龄、智力、心理、身体状况，在站内开展疾病治疗、行为矫治等基本照料服务", .duty⟩
theorem rule_8df9b92c80c1_66 (e : Evidence) :
    review check_8df9b92c80c1_66 e = outcome check_8df9b92c80c1_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df9b92c80c1_66.context = .yes ∧ e.party check_8df9b92c80c1_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df9b92c80c1_66.action = .yes ∧ qualification check_8df9b92c80c1_66 e = .yes :=
  review_iff check_8df9b92c80c1_66 e
example : tests check_8df9b92c80c1_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第六十七条（节选）　救助管理机构因救助场地和设施设备不足、无法提供站内照料服务的，可以根据滞留人员的年龄、智力、心理、身体状况，委托符合条件的机构提供生活照料等具体服务。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8df9b92c80c1_67 : Rule :=
  ⟨"救助管理机构因救助场地和设施设备不足、无法提供站内照料服务的，", "本分句依上下文确定的适用主体", "", "根据滞留人员的年龄、智力、心理、身体状况，委托符合条件的机构提供生活照料等具体服务", .choice⟩
theorem rule_8df9b92c80c1_67 (e : Evidence) :
    review check_8df9b92c80c1_67 e = outcome check_8df9b92c80c1_67.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df9b92c80c1_67.context = .yes ∧ e.party check_8df9b92c80c1_67.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df9b92c80c1_67.action = .yes ∧ qualification check_8df9b92c80c1_67 e = .yes :=
  review_iff check_8df9b92c80c1_67 e
example : tests check_8df9b92c80c1_67 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第七十条（节选）　救助管理机构对受助人员违法违纪、扰乱救助管理秩序的，以及求助人员以跑站闹站等形式骗取救助、无理取闹的，应当报请公安机关到场处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8df9b92c80c1_70 : Rule :=
  ⟨"救助管理机构对受助人员违法违纪、扰乱救助管理秩序的，以及求助人员以跑站闹站等形式骗取救助、无理取闹的，", "本分句依上下文确定的适用主体", "", "报请公安机关到场处置", .duty⟩
theorem rule_8df9b92c80c1_70 (e : Evidence) :
    review check_8df9b92c80c1_70 e = outcome check_8df9b92c80c1_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_8df9b92c80c1_70.context = .yes ∧ e.party check_8df9b92c80c1_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8df9b92c80c1_70.action = .yes ∧ qualification check_8df9b92c80c1_70 e = .yes :=
  review_iff check_8df9b92c80c1_70 e
example : tests check_8df9b92c80c1_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第三十七条（节选）　各类科普场馆可以结合大学城、职教城、游学研学基地、动物园、植物园、自然保护地、主题公园等的规划建设，促进相关设施的一体化发展和综合利用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0bfc5e30677_37 : Rule :=
  ⟨"各类科普场馆", "本分句依上下文确定的适用主体", "", "结合大学城、职教城、游学研学基地、动物园、植物园、自然保护地、主题公园等的规划建设，促进相关设施的一体化发展和综合利用", .choice⟩
theorem rule_f0bfc5e30677_37 (e : Evidence) :
    review check_f0bfc5e30677_37 e = outcome check_f0bfc5e30677_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0bfc5e30677_37.context = .yes ∧ e.party check_f0bfc5e30677_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0bfc5e30677_37.action = .yes ∧ qualification check_f0bfc5e30677_37 e = .yes :=
  review_iff check_f0bfc5e30677_37 e
example : tests check_f0bfc5e30677_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十五条（节选）　国有企业应当建立健全科技创新研发投入长效机制，组织开展原始创新和关键核心技术攻关，提供重大科技成果示范应用场景；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85cd4dd0c58e_25 : Rule :=
  ⟨"国有企业", "国有企业", "", "建立健全科技创新研发投入长效机制，组织开展原始创新和关键核心技术攻关，提供重大科技成果示范应用场景", .duty⟩
theorem rule_85cd4dd0c58e_25 (e : Evidence) :
    review check_85cd4dd0c58e_25 e = outcome check_85cd4dd0c58e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_85cd4dd0c58e_25.context = .yes ∧ e.party check_85cd4dd0c58e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85cd4dd0c58e_25.action = .yes ∧ qualification check_85cd4dd0c58e_25 e = .yes :=
  review_iff check_85cd4dd0c58e_25 e
example : tests check_85cd4dd0c58e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第二十七条（节选）　省人民政府应当完善与国家教育、科技、工业和信息化等部门以及高等学校、科研机构、企业科技创新会商合作机制，共同组织实施国家重大科技任务，协同解决重大科学问题和关键技术问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85cd4dd0c58e_27 : Rule :=
  ⟨"省人民政府", "省人民政府", "", "完善与国家教育、科技、工业和信息化等部门以及高等学校、科研机构、企业科技创新会商合作机制，共同组织实施国家重大科技任务，协同解决重大科学问题和关键技术问题", .duty⟩
theorem rule_85cd4dd0c58e_27 (e : Evidence) :
    review check_85cd4dd0c58e_27 e = outcome check_85cd4dd0c58e_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_85cd4dd0c58e_27.context = .yes ∧ e.party check_85cd4dd0c58e_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85cd4dd0c58e_27.action = .yes ∧ qualification check_85cd4dd0c58e_27 e = .yes :=
  review_iff check_85cd4dd0c58e_27 e
example : tests check_85cd4dd0c58e_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第八十二条（节选）　省人民政府发展改革、科技、教育等有关部门应当建立健全重大科技基础设施和大型科研仪器设备开放共享机制，支持科技文献、科技数据等共享平台建设，促进科技资源有效利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85cd4dd0c58e_82 : Rule :=
  ⟨"省人民政府发展改革、科技、教育等有关部门", "省人民政府发展改革、科技、教育等有关部门", "", "建立健全重大科技基础设施和大型科研仪器设备开放共享机制，支持科技文献、科技数据等共享平台建设，促进科技资源有效利用", .duty⟩
theorem rule_85cd4dd0c58e_82 (e : Evidence) :
    review check_85cd4dd0c58e_82 e = outcome check_85cd4dd0c58e_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_85cd4dd0c58e_82.context = .yes ∧ e.party check_85cd4dd0c58e_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85cd4dd0c58e_82.action = .yes ∧ qualification check_85cd4dd0c58e_82 e = .yes :=
  review_iff check_85cd4dd0c58e_82 e
example : tests check_85cd4dd0c58e_82 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第六条（节选）　物业服务人应当配合公安机关或者租赁房屋服务管理机构做好租赁房屋治安管理有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6857baa7519_6 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "配合公安机关或者租赁房屋服务管理机构做好租赁房屋治安管理有关工作", .duty⟩
theorem rule_d6857baa7519_6 (e : Evidence) :
    review check_d6857baa7519_6 e = outcome check_d6857baa7519_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6857baa7519_6.context = .yes ∧ e.party check_d6857baa7519_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6857baa7519_6.action = .yes ∧ qualification check_d6857baa7519_6 e = .yes :=
  review_iff check_d6857baa7519_6 e
example : tests check_d6857baa7519_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二十条（节选）　公安、住房城乡建设、市场监督管理、消防救援等部门或者机构应当加强租赁房屋行政执法协作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6857baa7519_20 : Rule :=
  ⟨"公安、住房城乡建设、市场监督管理、消防救援等部门或者机构", "公安、住房城乡建设、市场监督管理、消防救援等部门或者机构", "", "加强租赁房屋行政执法协作", .duty⟩
theorem rule_d6857baa7519_20 (e : Evidence) :
    review check_d6857baa7519_20 e = outcome check_d6857baa7519_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6857baa7519_20.context = .yes ∧ e.party check_d6857baa7519_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6857baa7519_20.action = .yes ∧ qualification check_d6857baa7519_20 e = .yes :=
  review_iff check_d6857baa7519_20 e
example : tests check_d6857baa7519_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门对获取的相关信息，应当严格保密、依法运用并保护公民的通信自由和通信秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_200647ffa78f_54 : Rule :=
  ⟨"县级以上人民政府及其有关部门对获取的相关信息，", "本分句依上下文确定的适用主体", "", "严格保密、依法运用并保护公民的通信自由和通信秘密", .duty⟩
theorem rule_200647ffa78f_54 (e : Evidence) :
    review check_200647ffa78f_54 e = outcome check_200647ffa78f_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_200647ffa78f_54.context = .yes ∧ e.party check_200647ffa78f_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200647ffa78f_54.action = .yes ∧ qualification check_200647ffa78f_54 e = .yes :=
  review_iff check_200647ffa78f_54 e
example : tests check_200647ffa78f_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第六十条（节选）　突发事件发生地受到危害的人员需要过渡性安置的，突发事件发生地人民政府应当根据实际情况，采取就地安置与异地安置、政府安置与自行安置相结合的方式，做好安置工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_200647ffa78f_60 : Rule :=
  ⟨"突发事件发生地受到危害的人员需要过渡性安置的", "突发事件发生地人民政府", "", "根据实际情况，采取就地安置与异地安置、政府安置与自行安置相结合的方式，做好安置工作", .duty⟩
theorem rule_200647ffa78f_60 (e : Evidence) :
    review check_200647ffa78f_60 e = outcome check_200647ffa78f_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_200647ffa78f_60.context = .yes ∧ e.party check_200647ffa78f_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_200647ffa78f_60.action = .yes ∧ qualification check_200647ffa78f_60 e = .yes :=
  review_iff check_200647ffa78f_60 e
example : tests check_200647ffa78f_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第五条（节选）　省人民政府药品监督管理部门应当与港澳药品监督管理等部门建立健全粤港澳三地药械监督管理协作机制和应对重大药械安全事件合作处置机制，加强监督管理信息共享。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8311c39bb2bf_5 : Rule :=
  ⟨"省人民政府药品监督管理部门", "省人民政府药品监督管理部门", "", "与港澳药品监督管理等部门建立健全粤港澳三地药械监督管理协作机制和应对重大药械安全事件合作处置机制，加强监督管理信息共享", .duty⟩
theorem rule_8311c39bb2bf_5 (e : Evidence) :
    review check_8311c39bb2bf_5 e = outcome check_8311c39bb2bf_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8311c39bb2bf_5.context = .yes ∧ e.party check_8311c39bb2bf_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8311c39bb2bf_5.action = .yes ∧ qualification check_8311c39bb2bf_5 e = .yes :=
  review_iff check_8311c39bb2bf_5 e
example : tests check_8311c39bb2bf_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第十一条（节选）　从事急需港澳药械采购、进口和配送的药械经营企业应当具备药械经营资质和进出口经营资质，具备相应的现代物流条件和配送能力，能够对急需港澳药械实施全过程追溯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8311c39bb2bf_11 : Rule :=
  ⟨"从事急需港澳药械采购、进口和配送的药械经营企业", "从事急需港澳药械采购、进口和配送的药械经营企业", "", "具备药械经营资质和进出口经营资质，具备相应的现代物流条件和配送能力，能够对急需港澳药械实施全过程追溯", .duty⟩
theorem rule_8311c39bb2bf_11 (e : Evidence) :
    review check_8311c39bb2bf_11 e = outcome check_8311c39bb2bf_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8311c39bb2bf_11.context = .yes ∧ e.party check_8311c39bb2bf_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8311c39bb2bf_11.action = .yes ∧ qualification check_8311c39bb2bf_11 e = .yes :=
  review_iff check_8311c39bb2bf_11 e
example : tests check_8311c39bb2bf_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十五条（节选）　检查情况应当报告省人民政府药品监督管理部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8311c39bb2bf_25 : Rule :=
  ⟨"检查情况", "本分句依上下文确定的适用主体", "", "报告省人民政府药品监督管理部门", .duty⟩
theorem rule_8311c39bb2bf_25 (e : Evidence) :
    review check_8311c39bb2bf_25 e = outcome check_8311c39bb2bf_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8311c39bb2bf_25.context = .yes ∧ e.party check_8311c39bb2bf_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8311c39bb2bf_25.action = .yes ∧ qualification check_8311c39bb2bf_25 e = .yes :=
  review_iff check_8311c39bb2bf_25 e
example : tests check_8311c39bb2bf_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十一条（节选）　由集体、国有企业改组的股份合作企业在设立时，经有关主管部门批准，可以划出一定比例的净资产，专门用于弥补离休、退休人员养老保险和医疗保险的不足。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6cddcc966663_41 : Rule :=
  ⟨"由集体、国有企业改组的股份合作企业在设立时，经有关主管部门批准，", "本分句依上下文确定的适用主体", "", "划出一定比例的净资产，专门用于弥补离休、退休人员养老保险和医疗保险的不足", .choice⟩
theorem rule_6cddcc966663_41 (e : Evidence) :
    review check_6cddcc966663_41 e = outcome check_6cddcc966663_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cddcc966663_41.context = .yes ∧ e.party check_6cddcc966663_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cddcc966663_41.action = .yes ∧ qualification check_6cddcc966663_41 e = .yes :=
  review_iff check_6cddcc966663_41 e
example : tests check_6cddcc966663_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十九条（节选）　施工完毕对围堰等遗留物必须及时清除，并应经航道部门验收。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07285a1726b2_19 : Rule :=
  ⟨"施工完毕对围堰等遗留物", "本分句依上下文确定的适用主体", "及时", "清除，并应经航道部门验收", .duty⟩
theorem rule_07285a1726b2_19 (e : Evidence) :
    review check_07285a1726b2_19 e = outcome check_07285a1726b2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_07285a1726b2_19.context = .yes ∧ e.party check_07285a1726b2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07285a1726b2_19.action = .yes ∧ qualification check_07285a1726b2_19 e = .yes :=
  review_iff check_07285a1726b2_19 e
example : tests check_07285a1726b2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十九条（节选）　利用风能、太阳能、海洋能、水能、生物质能、地热能等可再生能源生产的电量，符合上网条件的，电网企业应当按照国家和省的有关规定优先收购。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50409fafc431_49 : Rule :=
  ⟨"利用风能、太阳能、海洋能、水能、生物质能、地热能等可再生能源生产的电量，符合上网条件的", "电网企业", "", "按照国家和省的有关规定优先收购", .duty⟩
theorem rule_50409fafc431_49 (e : Evidence) :
    review check_50409fafc431_49 e = outcome check_50409fafc431_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_50409fafc431_49.context = .yes ∧ e.party check_50409fafc431_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50409fafc431_49.action = .yes ∧ qualification check_50409fafc431_49 e = .yes :=
  review_iff check_50409fafc431_49 e
example : tests check_50409fafc431_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十一条（节选）　荔枝种植者应当按照投入品的国家和地方标准以及安全使用规定，合理使用农药、肥料等投入品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7155a6f3d66_21 : Rule :=
  ⟨"荔枝种植者", "本分句依上下文确定的适用主体", "", "按照投入品的国家和地方标准以及安全使用规定，合理使用农药、肥料等投入品", .duty⟩
theorem rule_d7155a6f3d66_21 (e : Evidence) :
    review check_d7155a6f3d66_21 e = outcome check_d7155a6f3d66_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7155a6f3d66_21.context = .yes ∧ e.party check_d7155a6f3d66_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7155a6f3d66_21.action = .yes ∧ qualification check_d7155a6f3d66_21 e = .yes :=
  review_iff check_d7155a6f3d66_21 e
example : tests check_d7155a6f3d66_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea89c12a0b
原文节选
第四十一条（节选）　行政机关实施行政许可，不得要求申请人购买指定商品或者接受指定人员、组织提供的服务。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcb392ab084b_41 : Rule :=
  ⟨"行政机关实施行政许可，", "本分句依上下文确定的适用主体", "", "要求申请人购买指定商品或者接受指定人员、组织提供的服务", .ban⟩
theorem rule_dcb392ab084b_41 (e : Evidence) :
    review check_dcb392ab084b_41 e = outcome check_dcb392ab084b_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcb392ab084b_41.context = .yes ∧ e.party check_dcb392ab084b_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcb392ab084b_41.action = .yes ∧ qualification check_dcb392ab084b_41 e = .yes :=
  review_iff check_dcb392ab084b_41 e
example : tests check_dcb392ab084b_41 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第三十四条（节选）　地级市以上人民政府公安机关、国家安全机关为保护计算机信息系统安全，在发生重大突发事件，危及国家安全、公共安全及社会稳定的紧急情况下，可以采取二十四小时内暂时停机、暂停联网、备份数据等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff0f08617738_34 : Rule :=
  ⟨"地级市以上人民政府公安机关、国家安全机关为保护计算机信息系统安全，在发生重大突发事件，危及国家安全、公共安全及社会稳定的紧急情况下，", "本分句依上下文确定的适用主体", "", "采取二十四小时内暂时停机、暂停联网、备份数据等措施", .choice⟩
theorem rule_ff0f08617738_34 (e : Evidence) :
    review check_ff0f08617738_34 e = outcome check_ff0f08617738_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff0f08617738_34.context = .yes ∧ e.party check_ff0f08617738_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff0f08617738_34.action = .yes ∧ qualification check_ff0f08617738_34 e = .yes :=
  review_iff check_ff0f08617738_34 e
example : tests check_ff0f08617738_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十六条（节选）　道路主管部门或者交通设施管理部门应当根据国家技术标准或者规范要求，结合道路实际通行条件和交通安全运行评价报告，设定不同路段道路通行速度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9798e26ad56c_16 : Rule :=
  ⟨"道路主管部门或者交通设施管理部门", "道路主管部门或者交通设施管理部门", "", "根据国家技术标准或者规范要求，结合道路实际通行条件和交通安全运行评价报告，设定不同路段道路通行速度", .duty⟩
theorem rule_9798e26ad56c_16 (e : Evidence) :
    review check_9798e26ad56c_16 e = outcome check_9798e26ad56c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9798e26ad56c_16.context = .yes ∧ e.party check_9798e26ad56c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9798e26ad56c_16.action = .yes ∧ qualification check_9798e26ad56c_16 e = .yes :=
  review_iff check_9798e26ad56c_16 e
example : tests check_9798e26ad56c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第二十九条（节选）　机动车在夜间或者遇风、雨、雪、雾等低能见度情况下在道路上临时停车，应当开启危险报警闪光灯、示廓灯、后位灯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9798e26ad56c_29 : Rule :=
  ⟨"机动车在夜间或者遇风、雨、雪、雾等低能见度情况下在道路上临时停车，", "本分句依上下文确定的适用主体", "", "开启危险报警闪光灯、示廓灯、后位灯", .duty⟩
theorem rule_9798e26ad56c_29 (e : Evidence) :
    review check_9798e26ad56c_29 e = outcome check_9798e26ad56c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9798e26ad56c_29.context = .yes ∧ e.party check_9798e26ad56c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9798e26ad56c_29.action = .yes ∧ qualification check_9798e26ad56c_29 e = .yes :=
  review_iff check_9798e26ad56c_29 e
example : tests check_9798e26ad56c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第十九条（节选）　危险货物运输专用车辆应当按照国家标准的要求悬挂、喷涂危险货物运输标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_853061e5b1f4_19 : Rule :=
  ⟨"危险货物运输专用车辆", "本分句依上下文确定的适用主体", "", "按照国家标准的要求悬挂、喷涂危险货物运输标志", .duty⟩
theorem rule_853061e5b1f4_19 (e : Evidence) :
    review check_853061e5b1f4_19 e = outcome check_853061e5b1f4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_853061e5b1f4_19.context = .yes ∧ e.party check_853061e5b1f4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_853061e5b1f4_19.action = .yes ∧ qualification check_853061e5b1f4_19 e = .yes :=
  review_iff check_853061e5b1f4_19 e
example : tests check_853061e5b1f4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十七条（节选）　交通运输、卫生健康、科技、城市管理、邮政管理、网信、电信管理等部门和机构应当按照职责分工对野生动物及其制品出售、购买、利用、运输、寄递等活动进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_325032f06bc0_37 : Rule :=
  ⟨"交通运输、卫生健康、科技、城市管理、邮政管理、网信、电信管理等部门和机构", "交通运输、卫生健康、科技、城市管理、邮政管理、网信、电信管理等部门和机构", "", "按照职责分工对野生动物及其制品出售、购买、利用、运输、寄递等活动进行监督检查", .duty⟩
theorem rule_325032f06bc0_37 (e : Evidence) :
    review check_325032f06bc0_37 e = outcome check_325032f06bc0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_325032f06bc0_37.context = .yes ∧ e.party check_325032f06bc0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_325032f06bc0_37.action = .yes ∧ qualification check_325032f06bc0_37 e = .yes :=
  review_iff check_325032f06bc0_37 e
example : tests check_325032f06bc0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第五条（节选）　各级人民政府设立的其他应急指挥机构在依法应对暴雨、洪水、干旱、台风时，应当服从同级人民政府防汛防旱防风指挥机构的指挥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86217c80e785_5 : Rule :=
  ⟨"各级人民政府设立的其他应急指挥机构在依法应对暴雨、洪水、干旱、台风时，", "本分句依上下文确定的适用主体", "", "服从同级人民政府防汛防旱防风指挥机构的指挥", .duty⟩
theorem rule_86217c80e785_5 (e : Evidence) :
    review check_86217c80e785_5 e = outcome check_86217c80e785_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_5.context = .yes ∧ e.party check_86217c80e785_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_5.action = .yes ∧ qualification check_86217c80e785_5 e = .yes :=
  review_iff check_86217c80e785_5 e
example : tests check_86217c80e785_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十三条（节选）　水利、电力、交通、通信、市政、渔港、石油、化工、天然气、冶炼等工程设施因暴雨、洪水、内涝和台风发生险情时，工程设施管理单位应当立即采取抢护措施，并及时向其行业主管等有关部门报告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86217c80e785_33 : Rule :=
  ⟨"水利、电力、交通、通信、市政、渔港、石油、化工、天然气、冶炼等工程设施因暴雨、洪水、内涝和台风发生险情时", "工程设施管理单位", "立即", "采取抢护措施，并及时向其行业主管等有关部门报告", .duty⟩
theorem rule_86217c80e785_33 (e : Evidence) :
    review check_86217c80e785_33 e = outcome check_86217c80e785_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_33.context = .yes ∧ e.party check_86217c80e785_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_33.action = .yes ∧ qualification check_86217c80e785_33 e = .yes :=
  review_iff check_86217c80e785_33 e
example : tests check_86217c80e785_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十六条（节选）　有防汛防旱防风任务的有关部门和单位应当结合本部门、本单位的需要，组建或者明确应急抢险救援队伍承担本部门、本单位的抢险救援工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86217c80e785_46 : Rule :=
  ⟨"有防汛防旱防风任务的有关部门和单位", "有防汛防旱防风任务的有关部门和单位", "", "结合本部门、本单位的需要，组建或者明确应急抢险救援队伍承担本部门、本单位的抢险救援工作", .duty⟩
theorem rule_86217c80e785_46 (e : Evidence) :
    review check_86217c80e785_46 e = outcome check_86217c80e785_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_46.context = .yes ∧ e.party check_86217c80e785_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_46.action = .yes ∧ qualification check_86217c80e785_46 e = .yes :=
  review_iff check_86217c80e785_46 e
example : tests check_86217c80e785_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第四十七条（节选）　各级人民政府、有关部门和单位应当为应急抢险救援人员配备必要的防护装备和器材，购买人身意外伤害保险，对在抢险救援中伤亡的救援人员按照国家、省的规定给予医疗救助、抚恤慰问。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86217c80e785_47 : Rule :=
  ⟨"各级人民政府、有关部门和单位", "各级人民政府、有关部门和单位", "", "为应急抢险救援人员配备必要的防护装备和器材，购买人身意外伤害保险，对在抢险救援中伤亡的救援人员按照国家、省的规定给予医疗救助、抚恤慰问", .duty⟩
theorem rule_86217c80e785_47 (e : Evidence) :
    review check_86217c80e785_47 e = outcome check_86217c80e785_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_86217c80e785_47.context = .yes ∧ e.party check_86217c80e785_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86217c80e785_47.action = .yes ∧ qualification check_86217c80e785_47 e = .yes :=
  review_iff check_86217c80e785_47 e
example : tests check_86217c80e785_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第三十三条（节选）　交通、能源、通信、水利、电力、供水、供气等基础设施和学校、医院、大型车站、机场、港口、大型商场、影剧院等人员密集场所的经营管理单位，以及可能发生次生灾害的核电、矿山、危险物品等生产经营单位，应当制定地震应急预案，报所在地人民政府地震工作主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb38f7e91d65_33 : Rule :=
  ⟨"交通、能源、通信、水利、电力、供水、供气等基础设施和学校、医院、大型车站、机场、港口、大型商场、影剧院等人员密集场所的经营管理单位，以及可能发生次生灾害的核电、矿山、危险物品等生产经营单位，", "本分句依上下文确定的适用主体", "", "制定地震应急预案，报所在地人民政府地震工作主管部门备案", .duty⟩
theorem rule_eb38f7e91d65_33 (e : Evidence) :
    review check_eb38f7e91d65_33 e = outcome check_eb38f7e91d65_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb38f7e91d65_33.context = .yes ∧ e.party check_eb38f7e91d65_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb38f7e91d65_33.action = .yes ∧ qualification check_eb38f7e91d65_33 e = .yes :=
  review_iff check_eb38f7e91d65_33 e
example : tests check_eb38f7e91d65_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第五条（节选）　审计机关进行预算执行审计，应当有计划地选择部分预算资金使用项目，依据政府相关政策、目标与行业标准等，对该项目资金使用的整体或者阶段的经济性、效率性和效果性进行审计，并向本级人民政府报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25e18ebc5137_5 : Rule :=
  ⟨"审计机关进行预算执行审计，", "本分句依上下文确定的适用主体", "", "有计划地选择部分预算资金使用项目，依据政府相关政策、目标与行业标准等，对该项目资金使用的整体或者阶段的经济性、效率性和效果性进行审计，并向本级人民政府报告", .duty⟩
theorem rule_25e18ebc5137_5 (e : Evidence) :
    review check_25e18ebc5137_5 e = outcome check_25e18ebc5137_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_25e18ebc5137_5.context = .yes ∧ e.party check_25e18ebc5137_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25e18ebc5137_5.action = .yes ∧ qualification check_25e18ebc5137_5 e = .yes :=
  review_iff check_25e18ebc5137_5 e
example : tests check_25e18ebc5137_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第七条（节选）　各级人民政府、学校、未成年人的父母或者其他监护人应当依法履行职责，保障未成年人受教育的权利，保证适龄未成年人按时入学接受义务教育，防止未成年人因失学而导致违法犯罪。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f20e1015ece9_7 : Rule :=
  ⟨"各级人民政府、学校、未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "依法", "履行职责，保障未成年人受教育的权利，保证适龄未成年人按时入学接受义务教育，防止未成年人因失学而导致违法犯罪", .duty⟩
theorem rule_f20e1015ece9_7 (e : Evidence) :
    review check_f20e1015ece9_7 e = outcome check_f20e1015ece9_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20e1015ece9_7.context = .yes ∧ e.party check_f20e1015ece9_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20e1015ece9_7.action = .yes ∧ qualification check_f20e1015ece9_7 e = .yes :=
  review_iff check_f20e1015ece9_7 e
example : tests check_f20e1015ece9_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第三十八条（节选）　县级以上人民政府食品安全监督管理部门可以委托具有法定资质的食品检验机构或者专业机构进行抽样工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_963e732d8d37_38 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "县级以上人民政府食品安全监督管理部门", "", "委托具有法定资质的食品检验机构或者专业机构进行抽样工作", .choice⟩
theorem rule_963e732d8d37_38 (e : Evidence) :
    review check_963e732d8d37_38 e = outcome check_963e732d8d37_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_963e732d8d37_38.context = .yes ∧ e.party check_963e732d8d37_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_963e732d8d37_38.action = .yes ∧ qualification check_963e732d8d37_38 e = .yes :=
  review_iff check_963e732d8d37_38 e
example : tests check_963e732d8d37_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第五条（节选）　申请书应当包括申请人的名称、住所，拟经营的高危险性体育项目；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a933f48918_5 : Rule :=
  ⟨"申请书", "申请书", "", "包括申请人的名称、住所，拟经营的高危险性体育项目", .duty⟩
theorem rule_85a933f48918_5 (e : Evidence) :
    review check_85a933f48918_5 e = outcome check_85a933f48918_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a933f48918_5.context = .yes ∧ e.party check_85a933f48918_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a933f48918_5.action = .yes ∧ qualification check_85a933f48918_5 e = .yes :=
  review_iff check_85a933f48918_5 e
example : tests check_85a933f48918_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第九条（节选）　举办跨地级以上市的高危险性体育项目商业性竞赛、表演活动的，应当按照本条第一款规定向省人民政府体育主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a933f48918_9 : Rule :=
  ⟨"举办跨地级以上市的高危险性体育项目商业性竞赛、表演活动的，", "本分句依上下文确定的适用主体", "", "按照本条第一款规定向省人民政府体育主管部门备案", .duty⟩
theorem rule_85a933f48918_9 (e : Evidence) :
    review check_85a933f48918_9 e = outcome check_85a933f48918_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a933f48918_9.context = .yes ∧ e.party check_85a933f48918_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a933f48918_9.action = .yes ∧ qualification check_85a933f48918_9 e = .yes :=
  review_iff check_85a933f48918_9 e
example : tests check_85a933f48918_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十三条（节选）　经营者应当在经营场所的显著位置设立警示标志，就安全要求、器材设施使用、项目危险性、参与者年龄和身体要求以及相关限制等信息作出真实说明和明确警示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a933f48918_13 : Rule :=
  ⟨"经营者", "经营者", "", "在经营场所的显著位置设立警示标志，就安全要求、器材设施使用、项目危险性、参与者年龄和身体要求以及相关限制等信息作出真实说明和明确警示", .duty⟩
theorem rule_85a933f48918_13 (e : Evidence) :
    review check_85a933f48918_13 e = outcome check_85a933f48918_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a933f48918_13.context = .yes ∧ e.party check_85a933f48918_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a933f48918_13.action = .yes ∧ qualification check_85a933f48918_13 e = .yes :=
  review_iff check_85a933f48918_13 e
example : tests check_85a933f48918_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第二十二条（节选）　经营高危险性体育项目造成人身损害或者财产损失、损害的，经营者应当依法承担相应责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85a933f48918_22 : Rule :=
  ⟨"经营高危险性体育项目造成人身损害或者财产损失、损害的", "经营者", "依法", "承担相应责任", .duty⟩
theorem rule_85a933f48918_22 (e : Evidence) :
    review check_85a933f48918_22 e = outcome check_85a933f48918_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_85a933f48918_22.context = .yes ∧ e.party check_85a933f48918_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85a933f48918_22.action = .yes ∧ qualification check_85a933f48918_22 e = .yes :=
  review_iff check_85a933f48918_22 e
example : tests check_85a933f48918_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十九条（节选）　实习协议确定的投保人，应当及时为学生办理意外伤害保险等相关保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba9d2c273243_29 : Rule :=
  ⟨"实习协议确定的投保人，", "本分句依上下文确定的适用主体", "及时", "为学生办理意外伤害保险等相关保险", .duty⟩
theorem rule_ba9d2c273243_29 (e : Evidence) :
    review check_ba9d2c273243_29 e = outcome check_ba9d2c273243_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9d2c273243_29.context = .yes ∧ e.party check_ba9d2c273243_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9d2c273243_29.action = .yes ∧ qualification check_ba9d2c273243_29 e = .yes :=
  review_iff check_ba9d2c273243_29 e
example : tests check_ba9d2c273243_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
