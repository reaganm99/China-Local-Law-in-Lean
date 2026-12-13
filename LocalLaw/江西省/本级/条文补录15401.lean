import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第四十二条（节选）　省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门进行监督检查时，可以依法采取下列监督检查措施：（一）要求被检查单位提供有关工程质量与安全生产的资料；（二）进入被检查单位的施工现场进行检查，对工程实体质量和原材料、半成品等进行抽检；（三）询问被检查的单位、利害关系人，要求其说明有关情况；（四）责令被检查单位立即停止、纠正违反质量与安全生产规定的行为；（五）责令立即排除事故隐患；重大事故隐患排除前或者排除过程中无法保证安全的，责令暂时停止施工并撤出危险区域人员；（六）对检查中发现的重大质量与安全事故隐患实行挂牌督办并约谈被检查单位主要负责人；（七）法律、法规规定可以采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_27bf1934bd0d_42 : Rule :=
  ⟨"省、设区的市交通工程质量安全监督机构或者县级人民政府交通运输主管部门进行监督检查时，可以依法采取下列监督检查措施：", .candidate, ["要求被检查单位提供有关工程质量与安全生产的资料", "进入被检查单位的施工现场进行检查，对工程实体质量和原材料、半成品等进行抽检", "询问被检查的单位、利害关系人，要求其说明有关情况", "责令被检查单位立即停止、纠正违反质量与安全生产规定的行为", "责令立即排除事故隐患；重大事故隐患排除前或者排除过程中无法保证安全的，责令暂时停止施工并撤出危险区域人员", "对检查中发现的重大质量与安全事故隐患实行挂牌督办并约谈被检查单位主要负责人", "法律、法规规定可以采取的其他措施"]⟩
theorem rule_27bf1934bd0d_42 (e : Evidence) :
    confirmed check_27bf1934bd0d_42 e = true ↔ e.sameCase = true ∧ e.common check_27bf1934bd0d_42.head = .yes ∧
      (∃ s ∈ check_27bf1934bd0d_42.items, matched check_27bf1934bd0d_42 e s = true) ∧
      (requiresAll check_27bf1934bd0d_42.mode = true → ∀ s ∈ check_27bf1934bd0d_42.items, accounted check_27bf1934bd0d_42 e s = true) :=
  confirmed_iff check_27bf1934bd0d_42 e
set_option maxRecDepth 4096 in
example : tests check_27bf1934bd0d_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第八条（节选）　常务委员会举行会议时，下列人员列席会议：（一）省人民政府、省高级人民法院、省人民检察院的负责人；（二）不是常务委员会组成人员的省人大专门委员会主任委员、副主任委员、委员，常务委员会副秘书长，常务委员会办公厅、工作委员会的负责人；（三）设区的市人民代表大会常务委员会主任或者副主任；（四）与常务委员会会议议程有关的省人民政府所属工作部门的负责人。
连续编号分项核对·列举事项的分项归属
-/
def check_5b9d75f7c1e4_8 : Rule :=
  ⟨"常务委员会举行会议时，下列人员列席会议：", .candidate, ["省人民政府、省高级人民法院、省人民检察院的负责人", "不是常务委员会组成人员的省人大专门委员会主任委员、副主任委员、委员，常务委员会副秘书长，常务委员会办公厅、工作委员会的负责人", "设区的市人民代表大会常务委员会主任或者副主任", "与常务委员会会议议程有关的省人民政府所属工作部门的负责人"]⟩
theorem rule_5b9d75f7c1e4_8 (e : Evidence) :
    confirmed check_5b9d75f7c1e4_8 e = true ↔ e.sameCase = true ∧ e.common check_5b9d75f7c1e4_8.head = .yes ∧
      (∃ s ∈ check_5b9d75f7c1e4_8.items, matched check_5b9d75f7c1e4_8 e s = true) ∧
      (requiresAll check_5b9d75f7c1e4_8.mode = true → ∀ s ∈ check_5b9d75f7c1e4_8.items, accounted check_5b9d75f7c1e4_8 e s = true) :=
  confirmed_iff check_5b9d75f7c1e4_8 e
set_option maxRecDepth 4096 in
example : tests check_5b9d75f7c1e4_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十八条（节选）　双方协商确定工资等事项应当符合法律、法规规定，并以下列因素作为协商基础:（一）地区、行业、企业的人工成本水平；（二）地区、行业的职工平均工资水平；（三）政府发布的工资指导线、人力资源市场工资指导价位；（四）本地区城镇居民消费价格指数；（五）企业劳动生产率和经济效益；（六）企业资产保值增值状况；（七）上年度企业职工工资总额和职工平均工资水平；（八）其他与工资集体协商有关的因素。
连续编号分项核对·列举事项的分项归属
-/
def check_835ef11d152a_18 : Rule :=
  ⟨"双方协商确定工资等事项应当符合法律、法规规定，并以下列因素作为协商基础:", .candidate, ["地区、行业、企业的人工成本水平", "地区、行业的职工平均工资水平", "政府发布的工资指导线、人力资源市场工资指导价位", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "企业资产保值增值状况", "上年度企业职工工资总额和职工平均工资水平", "其他与工资集体协商有关的因素"]⟩
theorem rule_835ef11d152a_18 (e : Evidence) :
    confirmed check_835ef11d152a_18 e = true ↔ e.sameCase = true ∧ e.common check_835ef11d152a_18.head = .yes ∧
      (∃ s ∈ check_835ef11d152a_18.items, matched check_835ef11d152a_18 e s = true) ∧
      (requiresAll check_835ef11d152a_18.mode = true → ∀ s ∈ check_835ef11d152a_18.items, accounted check_835ef11d152a_18 e s = true) :=
  confirmed_iff check_835ef11d152a_18 e
set_option maxRecDepth 4096 in
example : tests check_835ef11d152a_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第九条（节选）　传统村落所在地村（居）民委员会具体做好以下工作：（一）参与传统村落保护发展规划的编制与实施，做好传统村落保护和宣传工作；（二）依法组织村（居）民会议或者村民代表会议将传统村落保护事项纳入村规民约，引导村（居）民按照传统村落保护要求，保护文物古迹，合理使用传统建筑；（三）对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府和县级人民政府有关部门报告；（四）收集、保护已经坍塌、散落的传统建筑的构件，并及时向乡（镇）人民政府和县级人民政府有关部门报告；（五）协助落实消防安全、白蚁防治责任；（六）对违反传统村落保护规定和要求的行为，进行劝阻制止，并及时向乡（镇）人民政府和县级人民政府有关部门报告。
连续编号分项核对·列举事项的分项归属
-/
def check_ec49ceb88006_9 : Rule :=
  ⟨"传统村落所在地村（居）民委员会具体做好以下工作：", .candidate, ["参与传统村落保护发展规划的编制与实施，做好传统村落保护和宣传工作", "依法组织村（居）民会议或者村民代表会议将传统村落保护事项纳入村规民约，引导村（居）民按照传统村落保护要求，保护文物古迹，合理使用传统建筑", "对有损毁危险的传统建筑进行登记，并及时向乡（镇）人民政府和县级人民政府有关部门报告", "收集、保护已经坍塌、散落的传统建筑的构件，并及时向乡（镇）人民政府和县级人民政府有关部门报告", "协助落实消防安全、白蚁防治责任", "对违反传统村落保护规定和要求的行为，进行劝阻制止，并及时向乡（镇）人民政府和县级人民政府有关部门报告"]⟩
theorem rule_ec49ceb88006_9 (e : Evidence) :
    confirmed check_ec49ceb88006_9 e = true ↔ e.sameCase = true ∧ e.common check_ec49ceb88006_9.head = .yes ∧
      (∃ s ∈ check_ec49ceb88006_9.items, matched check_ec49ceb88006_9 e s = true) ∧
      (requiresAll check_ec49ceb88006_9.mode = true → ∀ s ∈ check_ec49ceb88006_9.items, accounted check_ec49ceb88006_9 e s = true) :=
  confirmed_iff check_ec49ceb88006_9 e
set_option maxRecDepth 4096 in
example : tests check_ec49ceb88006_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十二条（节选）　具备下列条件的村落，经村（居）民会议或者村民代表会议讨论同意，可以申报江西传统村落：（一）传统建筑集中连片分布或者总量超过村庄建筑总量的三分之一，较完整体现一定历史时期的传统风貌；（二）村落选址具有传统特色和地方代表性，利用自然环境条件，与维系生产生活密切相关，反映特定历史文化背景；（三）村落格局鲜明且保存良好，体现有代表性的传统文化、传统生产和生活方式；（四）拥有较为丰富的非物质文化遗产资源，民族或者地域特色鲜明，传承形式良好。
连续编号分项核对·列举事项的分项归属
-/
def check_ec49ceb88006_12 : Rule :=
  ⟨"具备下列条件的村落，经村（居）民会议或者村民代表会议讨论同意，可以申报江西传统村落：", .candidate, ["传统建筑集中连片分布或者总量超过村庄建筑总量的三分之一，较完整体现一定历史时期的传统风貌", "村落选址具有传统特色和地方代表性，利用自然环境条件，与维系生产生活密切相关，反映特定历史文化背景", "村落格局鲜明且保存良好，体现有代表性的传统文化、传统生产和生活方式", "拥有较为丰富的非物质文化遗产资源，民族或者地域特色鲜明，传承形式良好"]⟩
theorem rule_ec49ceb88006_12 (e : Evidence) :
    confirmed check_ec49ceb88006_12 e = true ↔ e.sameCase = true ∧ e.common check_ec49ceb88006_12.head = .yes ∧
      (∃ s ∈ check_ec49ceb88006_12.items, matched check_ec49ceb88006_12 e s = true) ∧
      (requiresAll check_ec49ceb88006_12.mode = true → ∀ s ∈ check_ec49ceb88006_12.items, accounted check_ec49ceb88006_12 e s = true) :=
  confirmed_iff check_ec49ceb88006_12 e
set_option maxRecDepth 4096 in
example : tests check_ec49ceb88006_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十三条（节选）　受理举报机关及其工作人员接受举报和查处举报案件，应当严格遵守下列保密规定：（一）受理当面举报应当在能够保密的场所进行，专人接谈，无关人员不得旁听和询问；（二）举报信件的收发、拆阅、登记、转办、保管和面述或者电话举报的接待、接听、记录、录音等工作，应当建立健全责任制度，严防泄露举报内容和遗失举报材料；（三）举报材料不准私自摘抄和复制；（四）调查被举报人或被举报单位的情况时，应在做好保密工作、不暴露举报人身份的情况下进行，不得出示举报材料；（五）在宣传报道和奖励举报有功人员时，除征得举报人的同意外，不得公开举报人的姓名和单位。
连续编号分项核对·逐项要求的履行记录
-/
def check_a748fcf009d4_13 : Rule :=
  ⟨"受理举报机关及其工作人员接受举报和查处举报案件，应当严格遵守下列保密规定：", .duty, ["受理当面举报应当在能够保密的场所进行，专人接谈，无关人员不得旁听和询问", "举报信件的收发、拆阅、登记、转办、保管和面述或者电话举报的接待、接听、记录、录音等工作，应当建立健全责任制度，严防泄露举报内容和遗失举报材料", "举报材料不准私自摘抄和复制", "调查被举报人或被举报单位的情况时，应在做好保密工作、不暴露举报人身份的情况下进行，不得出示举报材料", "在宣传报道和奖励举报有功人员时，除征得举报人的同意外，不得公开举报人的姓名和单位"]⟩
theorem rule_a748fcf009d4_13 (e : Evidence) :
    confirmed check_a748fcf009d4_13 e = true ↔ e.sameCase = true ∧ e.common check_a748fcf009d4_13.head = .yes ∧
      (∃ s ∈ check_a748fcf009d4_13.items, matched check_a748fcf009d4_13 e s = true) ∧
      (requiresAll check_a748fcf009d4_13.mode = true → ∀ s ∈ check_a748fcf009d4_13.items, accounted check_a748fcf009d4_13 e s = true) :=
  confirmed_iff check_a748fcf009d4_13 e
set_option maxRecDepth 4096 in
example : tests check_a748fcf009d4_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第四十二条（节选）　县级以上人民政府农业主管部门、环境保护主管部门及其他负有农业生态环境保护监督管理职责的部门依法进行现场检查时，有权采取下列措施：（一）向有关单位和个人了解情况，查阅、复制有关文件资料；（二）责令立即消除或者限期消除农业生态环境污染事故隐患；（三）责令停止使用不符合法律法规规定或者国家标准、行业标准的设施、设备、物质；（四）依法查封、扣押造成或者可能造成严重污染的污染物排放的设施、设备，以及国家和省明令淘汰或者禁止生产、销售的农业投入品；（五）责令停止污染农业生态环境的其他违法行为。
连续编号分项核对·列举事项的分项归属
-/
def check_9daca2d18a89_42 : Rule :=
  ⟨"县级以上人民政府农业主管部门、环境保护主管部门及其他负有农业生态环境保护监督管理职责的部门依法进行现场检查时，有权采取下列措施：", .candidate, ["向有关单位和个人了解情况，查阅、复制有关文件资料", "责令立即消除或者限期消除农业生态环境污染事故隐患", "责令停止使用不符合法律法规规定或者国家标准、行业标准的设施、设备、物质", "依法查封、扣押造成或者可能造成严重污染的污染物排放的设施、设备，以及国家和省明令淘汰或者禁止生产、销售的农业投入品", "责令停止污染农业生态环境的其他违法行为"]⟩
theorem rule_9daca2d18a89_42 (e : Evidence) :
    confirmed check_9daca2d18a89_42 e = true ↔ e.sameCase = true ∧ e.common check_9daca2d18a89_42.head = .yes ∧
      (∃ s ∈ check_9daca2d18a89_42.items, matched check_9daca2d18a89_42 e s = true) ∧
      (requiresAll check_9daca2d18a89_42.mode = true → ∀ s ∈ check_9daca2d18a89_42.items, accounted check_9daca2d18a89_42 e s = true) :=
  confirmed_iff check_9daca2d18a89_42 e
set_option maxRecDepth 4096 in
example : tests check_9daca2d18a89_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第八条（节选）　农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合从事下列活动，可以申请设立农民专业合作社：（一）种植业、林果业、畜禽养殖业和水产养殖业；（二）农产品销售、加工、储藏和运输；（三）农业技术服务；（四）农村公共供水服务；（五）农业机械作业服务；（六）生态旅游和乡村民俗旅游；（七）农村家庭手工业；（八）其他农业生产和经营服务活动。
连续编号分项核对·列举事项的分项归属
-/
def check_b3e0c991adfe_8 : Rule :=
  ⟨"农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合从事下列活动，可以申请设立农民专业合作社：", .candidate, ["种植业、林果业、畜禽养殖业和水产养殖业", "农产品销售、加工、储藏和运输", "农业技术服务", "农村公共供水服务", "农业机械作业服务", "生态旅游和乡村民俗旅游", "农村家庭手工业", "其他农业生产和经营服务活动"]⟩
theorem rule_b3e0c991adfe_8 (e : Evidence) :
    confirmed check_b3e0c991adfe_8 e = true ↔ e.sameCase = true ∧ e.common check_b3e0c991adfe_8.head = .yes ∧
      (∃ s ∈ check_b3e0c991adfe_8.items, matched check_b3e0c991adfe_8 e s = true) ∧
      (requiresAll check_b3e0c991adfe_8.mode = true → ∀ s ∈ check_b3e0c991adfe_8.items, accounted check_b3e0c991adfe_8 e s = true) :=
  confirmed_iff check_b3e0c991adfe_8 e
set_option maxRecDepth 4096 in
example : tests check_b3e0c991adfe_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十二条（节选）　人力资源和社会保障主管部门按照下列管辖范围对用人单位实施劳动保障监察：（一）设区的市人民政府人力资源和社会保障主管部门负责中央在省、省属及市属用人单位和在省、设区的市人民政府市场监督管理部门注册登记的各类用人单位的劳动保障监察工作；（二）县（市、区）人民政府人力资源和社会保障主管部门负责县（市、区）属用人单位和在同级人民政府市场监督管理部门注册登记的各类用人单位的劳动保障监察工作。
连续编号分项核对·列举事项的分项归属
-/
def check_03cd4416a7de_12 : Rule :=
  ⟨"人力资源和社会保障主管部门按照下列管辖范围对用人单位实施劳动保障监察：", .candidate, ["设区的市人民政府人力资源和社会保障主管部门负责中央在省、省属及市属用人单位和在省、设区的市人民政府市场监督管理部门注册登记的各类用人单位的劳动保障监察工作", "县（市、区）人民政府人力资源和社会保障主管部门负责县（市、区）属用人单位和在同级人民政府市场监督管理部门注册登记的各类用人单位的劳动保障监察工作"]⟩
theorem rule_03cd4416a7de_12 (e : Evidence) :
    confirmed check_03cd4416a7de_12 e = true ↔ e.sameCase = true ∧ e.common check_03cd4416a7de_12.head = .yes ∧
      (∃ s ∈ check_03cd4416a7de_12.items, matched check_03cd4416a7de_12 e s = true) ∧
      (requiresAll check_03cd4416a7de_12.mode = true → ∀ s ∈ check_03cd4416a7de_12.items, accounted check_03cd4416a7de_12 e s = true) :=
  confirmed_iff check_03cd4416a7de_12 e
set_option maxRecDepth 4096 in
example : tests check_03cd4416a7de_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十二条（节选）　医疗纠纷发生后，医患双方当事人可以选择下列途径解决：（一）自行协商；（二）向医疗纠纷人民调解委员会申请人民调解；（三）向医疗纠纷发生地县级人民政府卫生健康主管部门申请行政调解；（四）向人民法院提起诉讼；（五）法律、法规、规章规定的其他途径。
连续编号分项核对·列举事项的分项归属
-/
def check_6bc161365c4e_22 : Rule :=
  ⟨"医疗纠纷发生后，医患双方当事人可以选择下列途径解决：", .candidate, ["自行协商", "向医疗纠纷人民调解委员会申请人民调解", "向医疗纠纷发生地县级人民政府卫生健康主管部门申请行政调解", "向人民法院提起诉讼", "法律、法规、规章规定的其他途径"]⟩
theorem rule_6bc161365c4e_22 (e : Evidence) :
    confirmed check_6bc161365c4e_22 e = true ↔ e.sameCase = true ∧ e.common check_6bc161365c4e_22.head = .yes ∧
      (∃ s ∈ check_6bc161365c4e_22.items, matched check_6bc161365c4e_22 e s = true) ∧
      (requiresAll check_6bc161365c4e_22.mode = true → ∀ s ∈ check_6bc161365c4e_22.items, accounted check_6bc161365c4e_22 e s = true) :=
  confirmed_iff check_6bc161365c4e_22 e
set_option maxRecDepth 4096 in
example : tests check_6bc161365c4e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第四十九条（节选）　公安机关接到医疗机构报警后，应当依照下列程序处理：（一）立即组织警力赶赴现场，开展教育疏导，劝阻双方过激行为，经劝阻无效的，应当依法予以制止，控制事态扩大；（二）将扰乱正常医疗秩序等违反社会治安管理的医疗纠纷参与人员带离现场调查，维护医疗秩序；（三）对在医疗机构停尸、闹丧，经劝阻无效的，责令停止违法行为，并依法予以处置；（四）依法查处现场发生的违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_6bc161365c4e_49 : Rule :=
  ⟨"公安机关接到医疗机构报警后，应当依照下列程序处理：", .candidate, ["立即组织警力赶赴现场，开展教育疏导，劝阻双方过激行为，经劝阻无效的，应当依法予以制止，控制事态扩大", "将扰乱正常医疗秩序等违反社会治安管理的医疗纠纷参与人员带离现场调查，维护医疗秩序", "对在医疗机构停尸、闹丧，经劝阻无效的，责令停止违法行为，并依法予以处置", "依法查处现场发生的违法犯罪行为"]⟩
theorem rule_6bc161365c4e_49 (e : Evidence) :
    confirmed check_6bc161365c4e_49 e = true ↔ e.sameCase = true ∧ e.common check_6bc161365c4e_49.head = .yes ∧
      (∃ s ∈ check_6bc161365c4e_49.items, matched check_6bc161365c4e_49 e s = true) ∧
      (requiresAll check_6bc161365c4e_49.mode = true → ∀ s ∈ check_6bc161365c4e_49.items, accounted check_6bc161365c4e_49 e s = true) :=
  confirmed_iff check_6bc161365c4e_49 e
set_option maxRecDepth 4096 in
example : tests check_6bc161365c4e_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十一条（节选）　下列情形不应当作为代表建议、批评和意见提出：（一）对列入本级人民代表大会会议议程的各项议案、报告的修改意见；（二）涉及解决代表本人及其亲属个人问题的；（三）代表本人的或者代转人民群众的申诉、控告和检举类来信的；（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的。
连续编号分项核对·列举事项的分项归属
-/
def check_69e05ddb7c53_11 : Rule :=
  ⟨"下列情形不应当作为代表建议、批评和意见提出：", .candidate, ["对列入本级人民代表大会会议议程的各项议案、报告的修改意见", "涉及解决代表本人及其亲属个人问题的", "代表本人的或者代转人民群众的申诉、控告和检举类来信的", "涉及监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的"]⟩
theorem rule_69e05ddb7c53_11 (e : Evidence) :
    confirmed check_69e05ddb7c53_11 e = true ↔ e.sameCase = true ∧ e.common check_69e05ddb7c53_11.head = .yes ∧
      (∃ s ∈ check_69e05ddb7c53_11.items, matched check_69e05ddb7c53_11 e s = true) ∧
      (requiresAll check_69e05ddb7c53_11.mode = true → ∀ s ∈ check_69e05ddb7c53_11.items, accounted check_69e05ddb7c53_11 e s = true) :=
  confirmed_iff check_69e05ddb7c53_11 e
set_option maxRecDepth 4096 in
example : tests check_69e05ddb7c53_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十一条（节选）　电力主管部门对窃电案件调查结束后，应当视案情依法在十日内作出下列处理：（一）对不能认定窃电行为的，予以撤销立案；（二）对窃电事实清楚、证据确凿的，作出行政处罚决定，并向当事人送达行政处罚决定书；（三）对窃电行为轻微，及时改正和承担供用电合同约定的责任的，不予行政处罚；（四）对生产、销售窃电装置的，移送市场监督管理部门处理；（五）涉及治安、刑事案件的，移送公安、司法机关处理。
连续编号分项核对·列举事项的分项归属
-/
def check_d0bce740ef96_21 : Rule :=
  ⟨"电力主管部门对窃电案件调查结束后，应当视案情依法在十日内作出下列处理：", .candidate, ["对不能认定窃电行为的，予以撤销立案", "对窃电事实清楚、证据确凿的，作出行政处罚决定，并向当事人送达行政处罚决定书", "对窃电行为轻微，及时改正和承担供用电合同约定的责任的，不予行政处罚", "对生产、销售窃电装置的，移送市场监督管理部门处理", "涉及治安、刑事案件的，移送公安、司法机关处理"]⟩
theorem rule_d0bce740ef96_21 (e : Evidence) :
    confirmed check_d0bce740ef96_21 e = true ↔ e.sameCase = true ∧ e.common check_d0bce740ef96_21.head = .yes ∧
      (∃ s ∈ check_d0bce740ef96_21.items, matched check_d0bce740ef96_21 e s = true) ∧
      (requiresAll check_d0bce740ef96_21.mode = true → ∀ s ∈ check_d0bce740ef96_21.items, accounted check_d0bce740ef96_21 e s = true) :=
  confirmed_iff check_d0bce740ef96_21 e
set_option maxRecDepth 4096 in
example : tests check_d0bce740ef96_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第九条（节选）　对报送备案的规范性文件，主要审查是否存在下列情形：（一）超越法定权限，减损公民、法人和其他组织权利或者增加其义务的；（二）同法律、法规规定相抵触的；（三）同上级或者本级人民代表大会及其常务委员会的决议、决定相抵触的；（四）违反法定程序制定的；（五）有其他不适当情形的。
连续编号分项核对·列举事项的分项归属
-/
def check_19dd859fe38f_9 : Rule :=
  ⟨"对报送备案的规范性文件，主要审查是否存在下列情形：", .candidate, ["超越法定权限，减损公民、法人和其他组织权利或者增加其义务的", "同法律、法规规定相抵触的", "同上级或者本级人民代表大会及其常务委员会的决议、决定相抵触的", "违反法定程序制定的", "有其他不适当情形的"]⟩
theorem rule_19dd859fe38f_9 (e : Evidence) :
    confirmed check_19dd859fe38f_9 e = true ↔ e.sameCase = true ∧ e.common check_19dd859fe38f_9.head = .yes ∧
      (∃ s ∈ check_19dd859fe38f_9.items, matched check_19dd859fe38f_9 e s = true) ∧
      (requiresAll check_19dd859fe38f_9.mode = true → ∀ s ∈ check_19dd859fe38f_9.items, accounted check_19dd859fe38f_9 e s = true) :=
  confirmed_iff check_19dd859fe38f_9 e
set_option maxRecDepth 4096 in
example : tests check_19dd859fe38f_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第五条（节选）　下列重大事项，应当提请本级人民代表大会常务委员会讨论、决定：（一）关系改革发展稳定和群众切身利益、社会普遍关注的重大措施和重大改革方案；（二）加强民主法治建设的重大措施；（三）本级人民政府对国民经济和社会发展五年规划调整方案，国民经济和社会发展计划调整方案；（四）本级人民政府预算调整方案；（五）本级人民政府上一年度决算草案；（六）地方政府债务举借事项；（七）本级人民检察院检察长因不同意检察委员会多数人的决定而报请常务委员会决定的重大问题；（八）撤销下一级人民代表大会及其常务委员会或者本级人民政府不适当的决议、决定和命令；（九）授予或者撤销地方的荣誉称号；（十）人民代表大会换届选举工作中的有关重大事项；（十一）组织特定问题调查委员会以及特定问题调查委员会的调查报告；（十二）人民代表大会授权常务委员会讨论、决定的重大事项；（十三）人民代表大会常务委员会在对人民政府、人民法院、人民检察院实施监督中需要依法作出决定的其他重大事项；（十四）法律、法规规定应当由人民代表大会常务委员会讨论、决定的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_fb2e093ab1c9_5 : Rule :=
  ⟨"下列重大事项，应当提请本级人民代表大会常务委员会讨论、决定：", .candidate, ["关系改革发展稳定和群众切身利益、社会普遍关注的重大措施和重大改革方案", "加强民主法治建设的重大措施", "本级人民政府对国民经济和社会发展五年规划调整方案，国民经济和社会发展计划调整方案", "本级人民政府预算调整方案", "本级人民政府上一年度决算草案", "地方政府债务举借事项", "本级人民检察院检察长因不同意检察委员会多数人的决定而报请常务委员会决定的重大问题", "撤销下一级人民代表大会及其常务委员会或者本级人民政府不适当的决议、决定和命令", "授予或者撤销地方的荣誉称号", "人民代表大会换届选举工作中的有关重大事项", "组织特定问题调查委员会以及特定问题调查委员会的调查报告", "人民代表大会授权常务委员会讨论、决定的重大事项", "人民代表大会常务委员会在对人民政府、人民法院、人民检察院实施监督中需要依法作出决定的其他重大事项", "法律、法规规定应当由人民代表大会常务委员会讨论、决定的其他重大事项"]⟩
theorem rule_fb2e093ab1c9_5 (e : Evidence) :
    confirmed check_fb2e093ab1c9_5 e = true ↔ e.sameCase = true ∧ e.common check_fb2e093ab1c9_5.head = .yes ∧
      (∃ s ∈ check_fb2e093ab1c9_5.items, matched check_fb2e093ab1c9_5 e s = true) ∧
      (requiresAll check_fb2e093ab1c9_5.mode = true → ∀ s ∈ check_fb2e093ab1c9_5.items, accounted check_fb2e093ab1c9_5 e s = true) :=
  confirmed_iff check_fb2e093ab1c9_5 e
set_option maxRecDepth 4096 in
example : tests check_fb2e093ab1c9_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第六条（节选）　下列重大事项，人民政府、人民法院、人民检察院应当向本级人民代表大会常务委员会报告：（一）上半年国民经济和社会发展计划、预算执行情况；（二）实施国民经济和社会发展五年规划的中期评估情况；（三）区域经济发展战略及其实施情况，包括国民经济和社会发展中涉及面广、投资巨大、影响深远的重大项目的决策、建设和变更情况；（四）本行政区域内支出政策实施情况和重点支出、重大投资项目资金的使用绩效情况；（五）预算执行和其他财政收支的审计情况以及查出问题整改情况；（六）本级政府投资安排使用情况；（七）地方政府债务规模、结构、使用、偿还情况；（八）国有资产、国有资源监督、管理、使用、处置情况；（九）基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等与人民群众利益密切相关的基金以及住房公积金、社会福利、社会救助等资金的收入、使用和管理情况；（十）社会救助、就业促进、保障性安居工程等民生工程的安排和实施情况；（十一）食品、药品、农产品等安全监督管理情况；（十二）大气、水、土壤等污染防治规划和实施情况，生态环境状况和生态环境保护目标完成情况，发生的重大环境事件及处置情况；（十三）造成严重危害的自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件的应对处置情况；（十四）由人民代表大会选举和常务委员会任命的国家工作人员重大违法犯罪案件的处理情况；（十五）与外国地方政府建立友好关系；（十六）人民政府依法行政、建设法治政府和人民法院、人民检察院公正司法的有关重大事项；（十七）人民政府机构改革方案，人民法院、人民检察院工作机构的设置和变更方案；（十八）行政区划调整方案、土地利用总体规划及其执行情况；（十九）报上一级人民政府审批的省人民政府组织编制、修改的省域城镇体系规划和城市、县人民政府组织编制、修改的总体规划；（二十）本行政区域内主体功能区规划、区域规划等重要规划的编制、修改和实施情况；（二十一）历史文化名城、名镇、名村保护规划，风景名胜区和自然保护区整体规划的编制、修改和实施情况；（二十二）法律、法规规定或者人民代表大会常务委员会认为应当报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_fb2e093ab1c9_6 : Rule :=
  ⟨"下列重大事项，人民政府、人民法院、人民检察院应当向本级人民代表大会常务委员会报告：", .candidate, ["上半年国民经济和社会发展计划、预算执行情况", "实施国民经济和社会发展五年规划的中期评估情况", "区域经济发展战略及其实施情况，包括国民经济和社会发展中涉及面广、投资巨大、影响深远的重大项目的决策、建设和变更情况", "本行政区域内支出政策实施情况和重点支出、重大投资项目资金的使用绩效情况", "预算执行和其他财政收支的审计情况以及查出问题整改情况", "本级政府投资安排使用情况", "地方政府债务规模、结构、使用、偿还情况", "国有资产、国有资源监督、管理、使用、处置情况", "基本养老保险、基本医疗保险、工伤保险、失业保险、生育保险等与人民群众利益密切相关的基金以及住房公积金、社会福利、社会救助等资金的收入、使用和管理情况", "社会救助、就业促进、保障性安居工程等民生工程的安排和实施情况", "食品、药品、农产品等安全监督管理情况", "大气、水、土壤等污染防治规划和实施情况，生态环境状况和生态环境保护目标完成情况，发生的重大环境事件及处置情况", "造成严重危害的自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件的应对处置情况", "由人民代表大会选举和常务委员会任命的国家工作人员重大违法犯罪案件的处理情况", "与外国地方政府建立友好关系", "人民政府依法行政、建设法治政府和人民法院、人民检察院公正司法的有关重大事项", "人民政府机构改革方案，人民法院、人民检察院工作机构的设置和变更方案", "行政区划调整方案、土地利用总体规划及其执行情况", "报上一级人民政府审批的省人民政府组织编制、修改的省域城镇体系规划和城市、县人民政府组织编制、修改的总体规划", "本行政区域内主体功能区规划、区域规划等重要规划的编制、修改和实施情况", "历史文化名城、名镇、名村保护规划，风景名胜区和自然保护区整体规划的编制、修改和实施情况", "法律、法规规定或者人民代表大会常务委员会认为应当报告的其他重大事项"]⟩
theorem rule_fb2e093ab1c9_6 (e : Evidence) :
    confirmed check_fb2e093ab1c9_6 e = true ↔ e.sameCase = true ∧ e.common check_fb2e093ab1c9_6.head = .yes ∧
      (∃ s ∈ check_fb2e093ab1c9_6.items, matched check_fb2e093ab1c9_6 e s = true) ∧
      (requiresAll check_fb2e093ab1c9_6.mode = true → ∀ s ∈ check_fb2e093ab1c9_6.items, accounted check_fb2e093ab1c9_6 e s = true) :=
  confirmed_iff check_fb2e093ab1c9_6 e
set_option maxRecDepth 4096 in
example : tests check_fb2e093ab1c9_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第四十四条（节选）　县级以上人民政府有关部门按照以下分工，共同做好避让搬迁工作：（一）扶贫主管部门会同发展改革部门负责日常的组织和协调、计划和资金的协调、移民搬迁工程的业务指导和监督；（二）地质灾害防治主管部门负责地质灾害隐患核查、移民搬迁摸底调查、搬迁安置新址评估、避灾业务指导；（三）自然资源主管部门负责安置用地的保障；（四）财政主管部门负责政府组织的移民搬迁资金的筹措、使用和监管；（五）交通运输主管部门负责安置点的公路建设；（六）水利主管部门负责规划内安置点的饮用水工程建设；（七）电力主管部门负责安置点的用电建设；（八）其他部门按照各自职责，做好相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_7ae6630cecfb_44 : Rule :=
  ⟨"县级以上人民政府有关部门按照以下分工，共同做好避让搬迁工作：", .candidate, ["扶贫主管部门会同发展改革部门负责日常的组织和协调、计划和资金的协调、移民搬迁工程的业务指导和监督", "地质灾害防治主管部门负责地质灾害隐患核查、移民搬迁摸底调查、搬迁安置新址评估、避灾业务指导", "自然资源主管部门负责安置用地的保障", "财政主管部门负责政府组织的移民搬迁资金的筹措、使用和监管", "交通运输主管部门负责安置点的公路建设", "水利主管部门负责规划内安置点的饮用水工程建设", "电力主管部门负责安置点的用电建设", "其他部门按照各自职责，做好相关工作"]⟩
theorem rule_7ae6630cecfb_44 (e : Evidence) :
    confirmed check_7ae6630cecfb_44 e = true ↔ e.sameCase = true ∧ e.common check_7ae6630cecfb_44.head = .yes ∧
      (∃ s ∈ check_7ae6630cecfb_44.items, matched check_7ae6630cecfb_44 e s = true) ∧
      (requiresAll check_7ae6630cecfb_44.mode = true → ∀ s ∈ check_7ae6630cecfb_44.items, accounted check_7ae6630cecfb_44 e s = true) :=
  confirmed_iff check_7ae6630cecfb_44 e
set_option maxRecDepth 4096 in
example : tests check_7ae6630cecfb_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十一条（节选）　公安机关接到学校报案后，应当依照下列程序处理：（一）立即组织警力赶赴现场，开展教育疏导，劝阻过激行为，经劝阻无效的，应当依法予以制止，防止事态扩大；（二）将扰乱学校正常教育教学秩序的参与人员带离现场调查，维护学校正常教育教学秩序；（三）依法查处违法犯罪行为。
连续编号分项核对·列举事项的分项归属
-/
def check_16bc05201aec_41 : Rule :=
  ⟨"公安机关接到学校报案后，应当依照下列程序处理：", .candidate, ["立即组织警力赶赴现场，开展教育疏导，劝阻过激行为，经劝阻无效的，应当依法予以制止，防止事态扩大", "将扰乱学校正常教育教学秩序的参与人员带离现场调查，维护学校正常教育教学秩序", "依法查处违法犯罪行为"]⟩
theorem rule_16bc05201aec_41 (e : Evidence) :
    confirmed check_16bc05201aec_41 e = true ↔ e.sameCase = true ∧ e.common check_16bc05201aec_41.head = .yes ∧
      (∃ s ∈ check_16bc05201aec_41.items, matched check_16bc05201aec_41 e s = true) ∧
      (requiresAll check_16bc05201aec_41.mode = true → ∀ s ∈ check_16bc05201aec_41.items, accounted check_16bc05201aec_41 e s = true) :=
  confirmed_iff check_16bc05201aec_41 e
set_option maxRecDepth 4096 in
example : tests check_16bc05201aec_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十八条（节选）　本条例中下列用语的含义为：（一）学校，是指国家或者社会力量举办的全日制中小学(含特殊教育学校)、中等职业学校和高等学校；（二）学生，是指在学校中全日制就读的受教育者；（三）学校举办者，是指举办学校的人民政府、行业主管部门(或者群众团体)以及民办学校的出资人；（四）学校以外的第三人，是指除学校教职工、学生以外的人员；（五）教职工，是指学校管理人员、教师以及学校的其他职工；（六）人身伤害，是指侵犯他人的生命健康权益造成致伤、致残、致死等后果；（七）校车，是指依照国务院《校车安全管理条例》取得使用许可，用于接送接受义务教育的学生上下学的7座以上的载客汽车。
连续编号分项核对·列举事项的分项归属
-/
def check_16bc05201aec_58 : Rule :=
  ⟨"本条例中下列用语的含义为：", .candidate, ["学校，是指国家或者社会力量举办的全日制中小学(含特殊教育学校)、中等职业学校和高等学校", "学生，是指在学校中全日制就读的受教育者", "学校举办者，是指举办学校的人民政府、行业主管部门(或者群众团体)以及民办学校的出资人", "学校以外的第三人，是指除学校教职工、学生以外的人员", "教职工，是指学校管理人员、教师以及学校的其他职工", "人身伤害，是指侵犯他人的生命健康权益造成致伤、致残、致死等后果", "校车，是指依照国务院《校车安全管理条例》取得使用许可，用于接送接受义务教育的学生上下学的7座以上的载客汽车"]⟩
theorem rule_16bc05201aec_58 (e : Evidence) :
    confirmed check_16bc05201aec_58 e = true ↔ e.sameCase = true ∧ e.common check_16bc05201aec_58.head = .yes ∧
      (∃ s ∈ check_16bc05201aec_58.items, matched check_16bc05201aec_58 e s = true) ∧
      (requiresAll check_16bc05201aec_58.mode = true → ∀ s ∈ check_16bc05201aec_58.items, accounted check_16bc05201aec_58 e s = true) :=
  confirmed_iff check_16bc05201aec_58 e
set_option maxRecDepth 4096 in
example : tests check_16bc05201aec_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十四条（节选）　负有安全生产监督管理职责的部门应当对存在下列严重违法行为的责任主体，依据法律、法规的规定记入信用记录，并依法实施失信惩戒：（一）发生生产安全事故，生产经营单位及其有关人员对事故发生负有责任，情节严重的；（二）拒不执行负有安全生产监督管理职责的部门作出的责令停产停业整顿决定，擅自生产、经营、建设的；（三）承担安全评价、认证、检测、检验职责的机构及其有关人员租借资质、挂靠、出具虚假报告的；（四）提供虚假材料、隐瞒情况或者作出不实承诺，取得安全生产相关行政许可的；（五）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_3dc590c7f321_44 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当对存在下列严重违法行为的责任主体，依据法律、法规的规定记入信用记录，并依法实施失信惩戒：", .candidate, ["发生生产安全事故，生产经营单位及其有关人员对事故发生负有责任，情节严重的", "拒不执行负有安全生产监督管理职责的部门作出的责令停产停业整顿决定，擅自生产、经营、建设的", "承担安全评价、认证、检测、检验职责的机构及其有关人员租借资质、挂靠、出具虚假报告的", "提供虚假材料、隐瞒情况或者作出不实承诺，取得安全生产相关行政许可的", "法律、法规规定的其他情形"]⟩
theorem rule_3dc590c7f321_44 (e : Evidence) :
    confirmed check_3dc590c7f321_44 e = true ↔ e.sameCase = true ∧ e.common check_3dc590c7f321_44.head = .yes ∧
      (∃ s ∈ check_3dc590c7f321_44.items, matched check_3dc590c7f321_44 e s = true) ∧
      (requiresAll check_3dc590c7f321_44.mode = true → ∀ s ∈ check_3dc590c7f321_44.items, accounted check_3dc590c7f321_44 e s = true) :=
  confirmed_iff check_3dc590c7f321_44 e
set_option maxRecDepth 4096 in
example : tests check_3dc590c7f321_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第十七条（节选）　财政部门依法对单位下列会计事项实施监督检查：（一）是否依法设置会计账簿，是否存在账外设账的行为；（二）会计凭证、会计账簿、财务会计报告和其他会计资料是否真实、完整；（三）会计核算是否符合法律、法规和会计制度的规定；（四）会计档案立卷、归档、保管、查阅和销毁是否符合法律、法规和会计制度的规定；（五）是否依法设置会计机构、配备会计人员或者委托代理记账；（六）是否依照法律、法规建立、健全单位内部会计监督制度；（七）从事会计工作的人员是否具备专业能力、遵守职业道德；（八）会计机构负责人(会计主管人员)是否具备法律、行政法规和会计制度规定的任职资格；（九）法律、法规和会计制度规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_306f0468118d_17 : Rule :=
  ⟨"财政部门依法对单位下列会计事项实施监督检查：", .candidate, ["是否依法设置会计账簿，是否存在账外设账的行为", "会计凭证、会计账簿、财务会计报告和其他会计资料是否真实、完整", "会计核算是否符合法律、法规和会计制度的规定", "会计档案立卷、归档、保管、查阅和销毁是否符合法律、法规和会计制度的规定", "是否依法设置会计机构、配备会计人员或者委托代理记账", "是否依照法律、法规建立、健全单位内部会计监督制度", "从事会计工作的人员是否具备专业能力、遵守职业道德", "会计机构负责人(会计主管人员)是否具备法律、行政法规和会计制度规定的任职资格", "法律、法规和会计制度规定的其他事项"]⟩
theorem rule_306f0468118d_17 (e : Evidence) :
    confirmed check_306f0468118d_17 e = true ↔ e.sameCase = true ∧ e.common check_306f0468118d_17.head = .yes ∧
      (∃ s ∈ check_306f0468118d_17.items, matched check_306f0468118d_17 e s = true) ∧
      (requiresAll check_306f0468118d_17.mode = true → ∀ s ∈ check_306f0468118d_17.items, accounted check_306f0468118d_17 e s = true) :=
  confirmed_iff check_306f0468118d_17 e
set_option maxRecDepth 4096 in
example : tests check_306f0468118d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第九条（节选）　符合下列条件之一的人员，为本集体经济组织成员：（一）父母双方或者一方是本村村民的新出生子女且户口未迁出的；（二）与本村村民结婚且户口迁入本村的；（三）由本村村民依法收养的子女，且其户口已迁入本村的；（四）刑满释放后户口迁回本村的；（五）复员、退伍军人、大中专毕业生将户口迁回本村的；（六）其他将户口依法迁入本村，并经本村村民会议三分之二以上成员或者三分之二以上村民代表同意接纳为本集体经济组织成员的。
连续编号分项核对·择一事由的触发
-/
def check_e091b4510f99_9 : Rule :=
  ⟨"符合下列条件之一的人员，为本集体经济组织成员：", .reason, ["父母双方或者一方是本村村民的新出生子女且户口未迁出的", "与本村村民结婚且户口迁入本村的", "由本村村民依法收养的子女，且其户口已迁入本村的", "刑满释放后户口迁回本村的", "复员、退伍军人、大中专毕业生将户口迁回本村的", "其他将户口依法迁入本村，并经本村村民会议三分之二以上成员或者三分之二以上村民代表同意接纳为本集体经济组织成员的"]⟩
theorem rule_e091b4510f99_9 (e : Evidence) :
    confirmed check_e091b4510f99_9 e = true ↔ e.sameCase = true ∧ e.common check_e091b4510f99_9.head = .yes ∧
      (∃ s ∈ check_e091b4510f99_9.items, matched check_e091b4510f99_9 e s = true) ∧
      (requiresAll check_e091b4510f99_9.mode = true → ∀ s ∈ check_e091b4510f99_9.items, accounted check_e091b4510f99_9 e s = true) :=
  confirmed_iff check_e091b4510f99_9 e
set_option maxRecDepth 4096 in
example : tests check_e091b4510f99_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十条（节选）　统一组织家庭承包时，原户口在本村的下列人员，依法享有农村土地承包经营权：（一）解放军、武警部队的现役义务兵和符合国家有关规定的士官；（二）高等院校、中等职业学校的在校学生；（三）正在服刑的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_e091b4510f99_10 : Rule :=
  ⟨"统一组织家庭承包时，原户口在本村的下列人员，依法享有农村土地承包经营权：", .candidate, ["解放军、武警部队的现役义务兵和符合国家有关规定的士官", "高等院校、中等职业学校的在校学生", "正在服刑的人员"]⟩
theorem rule_e091b4510f99_10 (e : Evidence) :
    confirmed check_e091b4510f99_10 e = true ↔ e.sameCase = true ∧ e.common check_e091b4510f99_10.head = .yes ∧
      (∃ s ∈ check_e091b4510f99_10.items, matched check_e091b4510f99_10 e s = true) ∧
      (requiresAll check_e091b4510f99_10.mode = true → ∀ s ∈ check_e091b4510f99_10.items, accounted check_e091b4510f99_10 e s = true) :=
  confirmed_iff check_e091b4510f99_10 e
set_option maxRecDepth 4096 in
example : tests check_e091b4510f99_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第五条（节选）　县级以上人民政府有关主管部门在同级语言文字工作委员会的协调和指导下，按照下列规定履行国家通用语言文字使用的管理和监督职责：（一）教育主管部门负责学校及其他教育机构用语用字的管理和监督；（二）广播电影电视、新闻出版、文化、工业和信息化等主管部门负责广播、电影、电视、报刊、网络等媒体以及汉语文出版物、中文信息处理和信息技术产品用语用字的管理和监督；（三）工商行政管理部门负责企业名称、个体工商户名称、广告等用语用字的管理和监督；（四）质量技术监督主管部门负责地方标准、企业标准、计量单位等用语用字的管理和监督；（五）城市管理主管部门负责室外公共场所用语用字的管理和监督；（六）民政主管部门负责社会团体、民办非企业单位、基金会名称用语用字的管理和监督；（七）卫生主管部门负责医疗、卫生机构及医务人员用语用字的管理和监督；（八）人力资源和社会保障主管部门负责国家机关、事业单位工作人员普通话和规范汉字应用的教育培训；（九）其他行政和行业主管部门负责本系统、本行业用语用字的管理和监督。
连续编号分项核对·列举事项的分项归属
-/
def check_5347b250296c_5 : Rule :=
  ⟨"县级以上人民政府有关主管部门在同级语言文字工作委员会的协调和指导下，按照下列规定履行国家通用语言文字使用的管理和监督职责：", .candidate, ["教育主管部门负责学校及其他教育机构用语用字的管理和监督", "广播电影电视、新闻出版、文化、工业和信息化等主管部门负责广播、电影、电视、报刊、网络等媒体以及汉语文出版物、中文信息处理和信息技术产品用语用字的管理和监督", "工商行政管理部门负责企业名称、个体工商户名称、广告等用语用字的管理和监督", "质量技术监督主管部门负责地方标准、企业标准、计量单位等用语用字的管理和监督", "城市管理主管部门负责室外公共场所用语用字的管理和监督", "民政主管部门负责社会团体、民办非企业单位、基金会名称用语用字的管理和监督", "卫生主管部门负责医疗、卫生机构及医务人员用语用字的管理和监督", "人力资源和社会保障主管部门负责国家机关、事业单位工作人员普通话和规范汉字应用的教育培训", "其他行政和行业主管部门负责本系统、本行业用语用字的管理和监督"]⟩
theorem rule_5347b250296c_5 (e : Evidence) :
    confirmed check_5347b250296c_5 e = true ↔ e.sameCase = true ∧ e.common check_5347b250296c_5.head = .yes ∧
      (∃ s ∈ check_5347b250296c_5.items, matched check_5347b250296c_5 e s = true) ∧
      (requiresAll check_5347b250296c_5.mode = true → ∀ s ∈ check_5347b250296c_5.items, accounted check_5347b250296c_5 e s = true) :=
  confirmed_iff check_5347b250296c_5 e
set_option maxRecDepth 4096 in
example : tests check_5347b250296c_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第八条（节选）　对下列在气象工作中做出突出贡献的单位和个人，县级以上人民政府、气象主管机构或者本单位应当给予奖励：（一）重大灾害性天气预报准确及时的；（二）人工影响天气作业安全高效的；（三）气候可行性论证成果被采用，并产生明显社会经济效益的；（四）研究或者推广气象科技成果成绩突出的。
连续编号分项核对·列举事项的分项归属
-/
def check_f9cd050fb1b9_8 : Rule :=
  ⟨"对下列在气象工作中做出突出贡献的单位和个人，县级以上人民政府、气象主管机构或者本单位应当给予奖励：", .candidate, ["重大灾害性天气预报准确及时的", "人工影响天气作业安全高效的", "气候可行性论证成果被采用，并产生明显社会经济效益的", "研究或者推广气象科技成果成绩突出的"]⟩
theorem rule_f9cd050fb1b9_8 (e : Evidence) :
    confirmed check_f9cd050fb1b9_8 e = true ↔ e.sameCase = true ∧ e.common check_f9cd050fb1b9_8.head = .yes ∧
      (∃ s ∈ check_f9cd050fb1b9_8.items, matched check_f9cd050fb1b9_8 e s = true) ∧
      (requiresAll check_f9cd050fb1b9_8.mode = true → ∀ s ∈ check_f9cd050fb1b9_8.items, accounted check_f9cd050fb1b9_8 e s = true) :=
  confirmed_iff check_f9cd050fb1b9_8 e
set_option maxRecDepth 4096 in
example : tests check_f9cd050fb1b9_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三十六条（节选）　县级以上人民政府应当按照国家有关规定通过财政补贴、价格调控、税收优惠、政府优先采购等方式，鼓励和支持下列节能活动：（一）推广、使用节能照明器具等节能产品和新能源、节能环保交通运输工具；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）推广、使用锂电池等高效能源转换、存储技术和产品；（四）采用热电联产、利用余热余压、洁净煤以及先进的用能监测和控制技术；（五）开发利用生物质能、风能、太阳能等可再生资源；（六）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品；（七）对生产、生活中产生的废弃物进行能源化综合利用；（八）节能服务机构按照市场机制参与企业节能技术改造和用能管理；（九）国家和本省确定的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_c18e0e5a40f5_36 : Rule :=
  ⟨"县级以上人民政府应当按照国家有关规定通过财政补贴、价格调控、税收优惠、政府优先采购等方式，鼓励和支持下列节能活动：", .candidate, ["推广、使用节能照明器具等节能产品和新能源、节能环保交通运输工具", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "推广、使用锂电池等高效能源转换、存储技术和产品", "采用热电联产、利用余热余压、洁净煤以及先进的用能监测和控制技术", "开发利用生物质能、风能、太阳能等可再生资源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、技术和产品", "对生产、生活中产生的废弃物进行能源化综合利用", "节能服务机构按照市场机制参与企业节能技术改造和用能管理", "国家和本省确定的其他节能活动"]⟩
theorem rule_c18e0e5a40f5_36 (e : Evidence) :
    confirmed check_c18e0e5a40f5_36 e = true ↔ e.sameCase = true ∧ e.common check_c18e0e5a40f5_36.head = .yes ∧
      (∃ s ∈ check_c18e0e5a40f5_36.items, matched check_c18e0e5a40f5_36 e s = true) ∧
      (requiresAll check_c18e0e5a40f5_36.mode = true → ∀ s ∈ check_c18e0e5a40f5_36.items, accounted check_c18e0e5a40f5_36 e s = true) :=
  confirmed_iff check_c18e0e5a40f5_36 e
set_option maxRecDepth 4096 in
example : tests check_c18e0e5a40f5_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十一条（节选）　游行、示威队伍在下列路段不得停留：（一）长途汽车站、医院、加油站、消防队、监管场所门口两侧各二十米内路段；（二）铁路道口、道路交叉路口、桥梁、隧道路段；（三）商业繁华路段。
连续编号分项核对·列举禁令的行为命中
-/
def check_406dceff1c4c_21 : Rule :=
  ⟨"游行、示威队伍在下列路段不得停留：", .prohibited, ["长途汽车站、医院、加油站、消防队、监管场所门口两侧各二十米内路段", "铁路道口、道路交叉路口、桥梁、隧道路段", "商业繁华路段"]⟩
theorem rule_406dceff1c4c_21 (e : Evidence) :
    confirmed check_406dceff1c4c_21 e = true ↔ e.sameCase = true ∧ e.common check_406dceff1c4c_21.head = .yes ∧
      (∃ s ∈ check_406dceff1c4c_21.items, matched check_406dceff1c4c_21 e s = true) ∧
      (requiresAll check_406dceff1c4c_21.mode = true → ∀ s ∈ check_406dceff1c4c_21.items, accounted check_406dceff1c4c_21 e s = true) :=
  confirmed_iff check_406dceff1c4c_21 e
set_option maxRecDepth 4096 in
example : tests check_406dceff1c4c_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第十三条（节选）　县级以上河长、湖长应当组织巡查下列事项：（一）水资源保护，重点是水资源开发利用控制、用水效率控制、水功能区限制纳污制度是否得到落实；（二）河湖岸线管理保护，重点是是否存在侵占河道、围垦湖泊、侵占河湖和湿地，非法采砂、非法养殖、非法捕捞，违法占用水域、违法建设、违反规定占用河湖岸线，破坏河湖岸线生态功能的问题；（三）水污染防治，重点是排查入河湖污染源，工矿企业生产、城镇生活、畜禽养殖、水产养殖、船舶港口作业、农业生产等是否非法排污，污染水体；（四）水环境治理，重点是是否按照水功能区确定的各类水体的水质保护目标对水环境进行治理；（五）水生态修复，重点是是否在规划的基础上实施退田还湖、退田还湿、退渔还湖、恢复河湖水系的自然连通，是否进行水生生物资源养护、保护水生生物多样性，是否开展水土流失防治、维护河湖生态环境；（六）执法监管，重点是是否建立健全部门联合执法机制，建立河湖日常监管巡查制度，实行河湖动态监管，落实执法监管责任主体、人员、设备和经费以及打击涉河湖违法行为，治理非法排污、设障、捕捞、养殖、采砂、采矿、围垦、运输、侵占岸线等活动的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_87b30ca91a15_13 : Rule :=
  ⟨"县级以上河长、湖长应当组织巡查下列事项：", .candidate, ["水资源保护，重点是水资源开发利用控制、用水效率控制、水功能区限制纳污制度是否得到落实", "河湖岸线管理保护，重点是是否存在侵占河道、围垦湖泊、侵占河湖和湿地，非法采砂、非法养殖、非法捕捞，违法占用水域、违法建设、违反规定占用河湖岸线，破坏河湖岸线生态功能的问题", "水污染防治，重点是排查入河湖污染源，工矿企业生产、城镇生活、畜禽养殖、水产养殖、船舶港口作业、农业生产等是否非法排污，污染水体", "水环境治理，重点是是否按照水功能区确定的各类水体的水质保护目标对水环境进行治理", "水生态修复，重点是是否在规划的基础上实施退田还湖、退田还湿、退渔还湖、恢复河湖水系的自然连通，是否进行水生生物资源养护、保护水生生物多样性，是否开展水土流失防治、维护河湖生态环境", "执法监管，重点是是否建立健全部门联合执法机制，建立河湖日常监管巡查制度，实行河湖动态监管，落实执法监管责任主体、人员、设备和经费以及打击涉河湖违法行为，治理非法排污、设障、捕捞、养殖、采砂、采矿、围垦、运输、侵占岸线等活动的情况"]⟩
theorem rule_87b30ca91a15_13 (e : Evidence) :
    confirmed check_87b30ca91a15_13 e = true ↔ e.sameCase = true ∧ e.common check_87b30ca91a15_13.head = .yes ∧
      (∃ s ∈ check_87b30ca91a15_13.items, matched check_87b30ca91a15_13 e s = true) ∧
      (requiresAll check_87b30ca91a15_13.mode = true → ∀ s ∈ check_87b30ca91a15_13.items, accounted check_87b30ca91a15_13 e s = true) :=
  confirmed_iff check_87b30ca91a15_13 e
set_option maxRecDepth 4096 in
example : tests check_87b30ca91a15_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十三条（节选）　审计机关对本级未纳入预算管理的下列其他财政收支情况，依法进行审计监督：（一）财政部门管理和使用的财政资金中未纳入预算管理的收支情况；（二）本级各部门管理和使用的财政资金中未纳入预算管理的收支情况；（三）法律、法规和规章规定的其他情况。
连续编号分项核对·列举事项的分项归属
-/
def check_b27ad4300a79_13 : Rule :=
  ⟨"审计机关对本级未纳入预算管理的下列其他财政收支情况，依法进行审计监督：", .candidate, ["财政部门管理和使用的财政资金中未纳入预算管理的收支情况", "本级各部门管理和使用的财政资金中未纳入预算管理的收支情况", "法律、法规和规章规定的其他情况"]⟩
theorem rule_b27ad4300a79_13 (e : Evidence) :
    confirmed check_b27ad4300a79_13 e = true ↔ e.sameCase = true ∧ e.common check_b27ad4300a79_13.head = .yes ∧
      (∃ s ∈ check_b27ad4300a79_13.items, matched check_b27ad4300a79_13 e s = true) ∧
      (requiresAll check_b27ad4300a79_13.mode = true → ∀ s ∈ check_b27ad4300a79_13.items, accounted check_b27ad4300a79_13 e s = true) :=
  confirmed_iff check_b27ad4300a79_13 e
set_option maxRecDepth 4096 in
example : tests check_b27ad4300a79_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十六条（节选）　审计机关对政府投资和以政府投资为主的下列建设项目的预算执行情况和决算，依法进行审计监督：（一）全部使用预算内投资资金、专项建设基金、政府举借债务筹措的资金以及其他财政资金的建设项目；（二）未全部使用财政资金，财政资金占项目总投资比例超过百分之五十，或者占项目总投资的比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目；（三）政府以项目或者土地、矿藏、水流、森林等资源融资，或者在市政基础设施配套等方面依法给予政策优惠的公益性建设项目；（四）法律、法规、规章和县级以上人民政府规定的其他政府投资建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_b27ad4300a79_16 : Rule :=
  ⟨"审计机关对政府投资和以政府投资为主的下列建设项目的预算执行情况和决算，依法进行审计监督：", .candidate, ["全部使用预算内投资资金、专项建设基金、政府举借债务筹措的资金以及其他财政资金的建设项目", "未全部使用财政资金，财政资金占项目总投资比例超过百分之五十，或者占项目总投资的比例在百分之五十以下，但政府拥有项目建设、运营实际控制权的建设项目", "政府以项目或者土地、矿藏、水流、森林等资源融资，或者在市政基础设施配套等方面依法给予政策优惠的公益性建设项目", "法律、法规、规章和县级以上人民政府规定的其他政府投资建设项目"]⟩
theorem rule_b27ad4300a79_16 (e : Evidence) :
    confirmed check_b27ad4300a79_16 e = true ↔ e.sameCase = true ∧ e.common check_b27ad4300a79_16.head = .yes ∧
      (∃ s ∈ check_b27ad4300a79_16.items, matched check_b27ad4300a79_16 e s = true) ∧
      (requiresAll check_b27ad4300a79_16.mode = true → ∀ s ∈ check_b27ad4300a79_16.items, accounted check_b27ad4300a79_16 e s = true) :=
  confirmed_iff check_b27ad4300a79_16 e
set_option maxRecDepth 4096 in
example : tests check_b27ad4300a79_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第二十条（节选）　审计机关对政府部门管理的和其他单位受政府委托管理的下列公众资金的财务收支情况，依法进行审计监督：（一）社会保险、社会救助、社会福利基金以及扶贫、抚恤、救灾、防灾等发展社会保障事业的其他专项资金；（二）来源于境内外的货币、有价证券和实物等各种形式的捐赠资金；（三）社会公益性募集资金；（四）住房公积金、保障性住房资金、征地拆迁补偿资金、住宅专项维修资金；（五）法律、法规和规章规定的其他公共资金。
连续编号分项核对·列举事项的分项归属
-/
def check_b27ad4300a79_20 : Rule :=
  ⟨"审计机关对政府部门管理的和其他单位受政府委托管理的下列公众资金的财务收支情况，依法进行审计监督：", .candidate, ["社会保险、社会救助、社会福利基金以及扶贫、抚恤、救灾、防灾等发展社会保障事业的其他专项资金", "来源于境内外的货币、有价证券和实物等各种形式的捐赠资金", "社会公益性募集资金", "住房公积金、保障性住房资金、征地拆迁补偿资金、住宅专项维修资金", "法律、法规和规章规定的其他公共资金"]⟩
theorem rule_b27ad4300a79_20 (e : Evidence) :
    confirmed check_b27ad4300a79_20 e = true ↔ e.sameCase = true ∧ e.common check_b27ad4300a79_20.head = .yes ∧
      (∃ s ∈ check_b27ad4300a79_20.items, matched check_b27ad4300a79_20 e s = true) ∧
      (requiresAll check_b27ad4300a79_20.mode = true → ∀ s ∈ check_b27ad4300a79_20.items, accounted check_b27ad4300a79_20 e s = true) :=
  confirmed_iff check_b27ad4300a79_20 e
set_option maxRecDepth 4096 in
example : tests check_b27ad4300a79_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十六条（节选）　审计机关在审计中发现的下列问题和事项，可以采用专题报告等方式向本级人民政府报告：(一)涉嫌重大违法犯罪的问题；(二)与财政收支、财务收支有关政策及其执行中存在的重大问题；(三)关系经济安全的重大问题；(四)关系信息安全的重大问题；(五)影响社会公共利益的重大问题；(六)其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b27ad4300a79_46 : Rule :=
  ⟨"审计机关在审计中发现的下列问题和事项，可以采用专题报告等方式向本级人民政府报告：", .candidate, ["涉嫌重大违法犯罪的问题", "与财政收支、财务收支有关政策及其执行中存在的重大问题", "关系经济安全的重大问题", "关系信息安全的重大问题", "影响社会公共利益的重大问题", "其他重大事项"]⟩
theorem rule_b27ad4300a79_46 (e : Evidence) :
    confirmed check_b27ad4300a79_46 e = true ↔ e.sameCase = true ∧ e.common check_b27ad4300a79_46.head = .yes ∧
      (∃ s ∈ check_b27ad4300a79_46.items, matched check_b27ad4300a79_46 e s = true) ∧
      (requiresAll check_b27ad4300a79_46.mode = true → ∀ s ∈ check_b27ad4300a79_46.items, accounted check_b27ad4300a79_46 e s = true) :=
  confirmed_iff check_b27ad4300a79_46 e
set_option maxRecDepth 4096 in
example : tests check_b27ad4300a79_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第十条（节选）　生产经营者从事生产经营活动，不得有下列价格行为：(一)蓄意串通提价、压价，垄断价格；(二)强迫交易对方接受不合理的价格；(三)制定虚假的优惠价、折扣价、处理价、最低价等；(四)不明码标价或者故意使用模糊用语标示价格；(五)窃取或者非法传播国家价格变动秘密，捏造或者故意散布虚假涨价信息；(六)囤积居奇，哄抬价格，或者自立名目滥收费用；(七)采用假冒他人牌号、混充规格等级、掺杂使假和短尺少秤等手段，变相提价；(八)收购、销售商品或者提供服务，对具有同等条件的交易方实行价格歧视；(九)法律、法规禁止的其他价格行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_c771d5297f5d_10 : Rule :=
  ⟨"生产经营者从事生产经营活动，不得有下列价格行为：", .prohibited, ["蓄意串通提价、压价，垄断价格", "强迫交易对方接受不合理的价格", "制定虚假的优惠价、折扣价、处理价、最低价等", "不明码标价或者故意使用模糊用语标示价格", "窃取或者非法传播国家价格变动秘密，捏造或者故意散布虚假涨价信息", "囤积居奇，哄抬价格，或者自立名目滥收费用", "采用假冒他人牌号、混充规格等级、掺杂使假和短尺少秤等手段，变相提价", "收购、销售商品或者提供服务，对具有同等条件的交易方实行价格歧视", "法律、法规禁止的其他价格行为"]⟩
theorem rule_c771d5297f5d_10 (e : Evidence) :
    confirmed check_c771d5297f5d_10 e = true ↔ e.sameCase = true ∧ e.common check_c771d5297f5d_10.head = .yes ∧
      (∃ s ∈ check_c771d5297f5d_10.items, matched check_c771d5297f5d_10 e s = true) ∧
      (requiresAll check_c771d5297f5d_10.mode = true → ∀ s ∈ check_c771d5297f5d_10.items, accounted check_c771d5297f5d_10 e s = true) :=
  confirmed_iff check_c771d5297f5d_10 e
set_option maxRecDepth 4096 in
example : tests check_c771d5297f5d_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第十七条（节选）　省人民政府价格主管部门根据市场运行状况以及调控价格的需要，可以采取下列措施进行价格调控：(一)制定重要农产品收购保护价；(二)对与国民经济、社会发展有重大影响和居民生活所必需的商品及经营性服务价格进行监审，实行价格申报和备案制度；(三)对某些重要商品和经营性服务实行最高限价；(四)调整实行市场调节价格的商品和服务项目范围；(五)法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c771d5297f5d_17 : Rule :=
  ⟨"省人民政府价格主管部门根据市场运行状况以及调控价格的需要，可以采取下列措施进行价格调控：", .candidate, ["制定重要农产品收购保护价", "对与国民经济、社会发展有重大影响和居民生活所必需的商品及经营性服务价格进行监审，实行价格申报和备案制度", "对某些重要商品和经营性服务实行最高限价", "调整实行市场调节价格的商品和服务项目范围", "法律、法规规定的其他措施"]⟩
theorem rule_c771d5297f5d_17 (e : Evidence) :
    confirmed check_c771d5297f5d_17 e = true ↔ e.sameCase = true ∧ e.common check_c771d5297f5d_17.head = .yes ∧
      (∃ s ∈ check_c771d5297f5d_17.items, matched check_c771d5297f5d_17 e s = true) ∧
      (requiresAll check_c771d5297f5d_17.mode = true → ∀ s ∈ check_c771d5297f5d_17.items, accounted check_c771d5297f5d_17 e s = true) :=
  confirmed_iff check_c771d5297f5d_17 e
set_option maxRecDepth 4096 in
example : tests check_c771d5297f5d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十八条（节选）　各级统筹协调机构应当完善督导检查机制，发现有下列情形之一的，应当对领导班子和领导干部进行责任督导和追究：（一）不重视平安建设，相关工作措施落实不力，基层基础工作薄弱，治安秩序严重混乱的，或者在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的，或者发生特别重大刑事案件、群体性事件、公共安全事件的；（二）对矛盾纠纷排查化解不及时，导致反复发生信访人到非指定的接待场所走访或者严重影响社会稳定的案（事）件，造成恶劣影响的；（三）存在重大治安隐患，在上级主管部门、有关部门或者统筹协调机构及其办公室提出警告、监察建议、司法建议、检察建议、公安提示函、整改建议后，拒不整改或者整改不力的；（四）单位职工违法犯罪情况严重，在社会上造成恶劣影响的；（五）平安建设考核评价不合格、不达标的；（六）对群众反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施的或者出现反弹，或者公众安全感低以及对政法部门工作满意度低的；（七）需要督导和追究的其他事项。
连续编号分项核对·择一事由的触发
-/
def check_27be0a16f300_58 : Rule :=
  ⟨"各级统筹协调机构应当完善督导检查机制，发现有下列情形之一的，应当对领导班子和领导干部进行责任督导和追究：", .reason, ["不重视平安建设，相关工作措施落实不力，基层基础工作薄弱，治安秩序严重混乱的，或者在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的，或者发生特别重大刑事案件、群体性事件、公共安全事件的", "对矛盾纠纷排查化解不及时，导致反复发生信访人到非指定的接待场所走访或者严重影响社会稳定的案（事）件，造成恶劣影响的", "存在重大治安隐患，在上级主管部门、有关部门或者统筹协调机构及其办公室提出警告、监察建议、司法建议、检察建议、公安提示函、整改建议后，拒不整改或者整改不力的", "单位职工违法犯罪情况严重，在社会上造成恶劣影响的", "平安建设考核评价不合格、不达标的", "对群众反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施的或者出现反弹，或者公众安全感低以及对政法部门工作满意度低的", "需要督导和追究的其他事项"]⟩
theorem rule_27be0a16f300_58 (e : Evidence) :
    confirmed check_27be0a16f300_58 e = true ↔ e.sameCase = true ∧ e.common check_27be0a16f300_58.head = .yes ∧
      (∃ s ∈ check_27be0a16f300_58.items, matched check_27be0a16f300_58 e s = true) ∧
      (requiresAll check_27be0a16f300_58.mode = true → ∀ s ∈ check_27be0a16f300_58.items, accounted check_27be0a16f300_58 e s = true) :=
  confirmed_iff check_27be0a16f300_58 e
set_option maxRecDepth 4096 in
example : tests check_27be0a16f300_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十一条（节选）　志愿者享有下列权利：(一)自愿加入或者退出志愿服务组织；(二)自愿选择与其自身情况相适应的志愿服务项目，拒绝参加超出自身能力或者违背自身意愿的志愿服务；(三)获得从事志愿服务真实、准确、完整的信息；(四)获得所参加志愿服务相关的专业知识和技能培训，以及必要的工作条件和安全保障；(五)对志愿服务组织的工作进行监督，提出意见和建议；(六)无偿获得本人的志愿服务记录证明；(七)在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务；(八)因参加志愿服务导致本人人身、财产损害时，依法获得赔偿或者补偿；(九)法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_d543a621503f_11 : Rule :=
  ⟨"志愿者享有下列权利：", .candidate, ["自愿加入或者退出志愿服务组织", "自愿选择与其自身情况相适应的志愿服务项目，拒绝参加超出自身能力或者违背自身意愿的志愿服务", "获得从事志愿服务真实、准确、完整的信息", "获得所参加志愿服务相关的专业知识和技能培训，以及必要的工作条件和安全保障", "对志愿服务组织的工作进行监督，提出意见和建议", "无偿获得本人的志愿服务记录证明", "在自身有志愿服务需求时，优先获得志愿服务组织和其他志愿者提供的志愿服务", "因参加志愿服务导致本人人身、财产损害时，依法获得赔偿或者补偿", "法律、法规规定的其他权利"]⟩
theorem rule_d543a621503f_11 (e : Evidence) :
    confirmed check_d543a621503f_11 e = true ↔ e.sameCase = true ∧ e.common check_d543a621503f_11.head = .yes ∧
      (∃ s ∈ check_d543a621503f_11.items, matched check_d543a621503f_11 e s = true) ∧
      (requiresAll check_d543a621503f_11.mode = true → ∀ s ∈ check_d543a621503f_11.items, accounted check_d543a621503f_11 e s = true) :=
  confirmed_iff check_d543a621503f_11 e
set_option maxRecDepth 4096 in
example : tests check_d543a621503f_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第三十四条（节选）　旅游经营者及其从业人员不得有下列行为:（一）向旅游者提供的旅游服务信息含有虚假内容或者作虚假宣传；（二）假冒其他旅游经营者的注册商标、品牌或者质量认证标志，冒用其他旅游经营者的名义从事经营活动；（三）不履行与旅游者的合同义务或者不按合同约定履行；（四）以不公平、不合理的格式条款、通知、声明、店堂告示等方式限制旅游者权利或者减免旅游经营者的义务；（五）向旅游者提供的旅游服务质价不符；（六）强行滞留旅游团队或者在旅途中甩团、甩客；（七）诱导、胁迫、欺骗旅游者购买商品、接受服务，或者向旅游者索取额外费用；（八）以营利为目的，未经旅游者同意，擅自拍摄旅游者照片，或者在旅游景点设置影响旅游者游览和自由摄影的设施；（九）在讲解、介绍中掺杂庸俗下流的内容，谩骂、讽刺、侮辱旅游者，以及不尊重旅游者的宗教信仰和民族风俗习惯；（十）擅自泄露旅游者个人信息；（十一）其他损害旅游者合法权益的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_eaf6eb99cbef_34 : Rule :=
  ⟨"旅游经营者及其从业人员不得有下列行为:", .prohibited, ["向旅游者提供的旅游服务信息含有虚假内容或者作虚假宣传", "假冒其他旅游经营者的注册商标、品牌或者质量认证标志，冒用其他旅游经营者的名义从事经营活动", "不履行与旅游者的合同义务或者不按合同约定履行", "以不公平、不合理的格式条款、通知、声明、店堂告示等方式限制旅游者权利或者减免旅游经营者的义务", "向旅游者提供的旅游服务质价不符", "强行滞留旅游团队或者在旅途中甩团、甩客", "诱导、胁迫、欺骗旅游者购买商品、接受服务，或者向旅游者索取额外费用", "以营利为目的，未经旅游者同意，擅自拍摄旅游者照片，或者在旅游景点设置影响旅游者游览和自由摄影的设施", "在讲解、介绍中掺杂庸俗下流的内容，谩骂、讽刺、侮辱旅游者，以及不尊重旅游者的宗教信仰和民族风俗习惯", "擅自泄露旅游者个人信息", "其他损害旅游者合法权益的行为"]⟩
theorem rule_eaf6eb99cbef_34 (e : Evidence) :
    confirmed check_eaf6eb99cbef_34 e = true ↔ e.sameCase = true ∧ e.common check_eaf6eb99cbef_34.head = .yes ∧
      (∃ s ∈ check_eaf6eb99cbef_34.items, matched check_eaf6eb99cbef_34 e s = true) ∧
      (requiresAll check_eaf6eb99cbef_34.mode = true → ∀ s ∈ check_eaf6eb99cbef_34.items, accounted check_eaf6eb99cbef_34 e s = true) :=
  confirmed_iff check_eaf6eb99cbef_34 e
set_option maxRecDepth 4096 in
example : tests check_eaf6eb99cbef_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十七条（节选）　发生下列森林火灾，所在地的市、县（区）人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，省人民政府森林防火指挥机构应当按照规定报告省人民政府，并及时通报有关部门：（一）省际交界地区的森林火灾；（二）造成人员死亡或者重伤的森林火灾；（三）受害面积在一百公顷以上的森林火灾；（四）威胁村庄、居民区和重要单位、设施的森林火灾；（五）发生在国家级自然保护区、风景名胜区、森林公园及其他重点林区的森林火灾；（六）超过十二个小时尚未扑灭明火的森林火灾；（七）需要省人民政府支援扑救的森林火灾；（八）其他影响重大的森林火灾。
连续编号分项核对·列举事项的分项归属
-/
def check_06fceebdb4c2_27 : Rule :=
  ⟨"发生下列森林火灾，所在地的市、县（区）人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，省人民政府森林防火指挥机构应当按照规定报告省人民政府，并及时通报有关部门：", .candidate, ["省际交界地区的森林火灾", "造成人员死亡或者重伤的森林火灾", "受害面积在一百公顷以上的森林火灾", "威胁村庄、居民区和重要单位、设施的森林火灾", "发生在国家级自然保护区、风景名胜区、森林公园及其他重点林区的森林火灾", "超过十二个小时尚未扑灭明火的森林火灾", "需要省人民政府支援扑救的森林火灾", "其他影响重大的森林火灾"]⟩
theorem rule_06fceebdb4c2_27 (e : Evidence) :
    confirmed check_06fceebdb4c2_27 e = true ↔ e.sameCase = true ∧ e.common check_06fceebdb4c2_27.head = .yes ∧
      (∃ s ∈ check_06fceebdb4c2_27.items, matched check_06fceebdb4c2_27 e s = true) ∧
      (requiresAll check_06fceebdb4c2_27.mode = true → ∀ s ∈ check_06fceebdb4c2_27.items, accounted check_06fceebdb4c2_27 e s = true) :=
  confirmed_iff check_06fceebdb4c2_27 e
set_option maxRecDepth 4096 in
example : tests check_06fceebdb4c2_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十四条（节选）　残疾人凭残疾人证可以享受下列优惠待遇：（一）乘坐长途汽车、火车、轮船、飞机等公共交通工具，优先购票，优先乘坐，免费携带随身必备的辅助器具；（二）盲人、重度残疾人免费乘坐市内公共汽车、电车、地铁、渡船；（三）盲人读物邮件免费寄递；（四）残疾人就医，医疗机构应当优先给予就诊；公立医疗机构对困难残疾人就医，门诊免收挂号、复诊、注射（不含材料费）等费用，住院血常规、尿常规、大便常规检查费、胸片检查费、普通床位费、三级护理费等减半收取；（五）盲人、聋人家庭收看有线电视费用减半收取；（六）免费进入旅游景区、景点、展览馆、博物馆等公共场所，双下肢残疾人和其他重度残疾人的一名陪护人员与残疾人享有同等待遇。
连续编号分项核对·列举事项的分项归属
-/
def check_2d81521eaaf1_44 : Rule :=
  ⟨"残疾人凭残疾人证可以享受下列优惠待遇：", .candidate, ["乘坐长途汽车、火车、轮船、飞机等公共交通工具，优先购票，优先乘坐，免费携带随身必备的辅助器具", "盲人、重度残疾人免费乘坐市内公共汽车、电车、地铁、渡船", "盲人读物邮件免费寄递", "残疾人就医，医疗机构应当优先给予就诊；公立医疗机构对困难残疾人就医，门诊免收挂号、复诊、注射（不含材料费）等费用，住院血常规、尿常规、大便常规检查费、胸片检查费、普通床位费、三级护理费等减半收取", "盲人、聋人家庭收看有线电视费用减半收取", "免费进入旅游景区、景点、展览馆、博物馆等公共场所，双下肢残疾人和其他重度残疾人的一名陪护人员与残疾人享有同等待遇"]⟩
theorem rule_2d81521eaaf1_44 (e : Evidence) :
    confirmed check_2d81521eaaf1_44 e = true ↔ e.sameCase = true ∧ e.common check_2d81521eaaf1_44.head = .yes ∧
      (∃ s ∈ check_2d81521eaaf1_44.items, matched check_2d81521eaaf1_44 e s = true) ∧
      (requiresAll check_2d81521eaaf1_44.mode = true → ∀ s ∈ check_2d81521eaaf1_44.items, accounted check_2d81521eaaf1_44 e s = true) :=
  confirmed_iff check_2d81521eaaf1_44 e
set_option maxRecDepth 4096 in
example : tests check_2d81521eaaf1_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十七条（节选）　新建、改建、扩建下列建设项目，建设单位应当编制建设项目水资源论证报告书：（一）日取地表水五千立方米以上的；（二）日取地下水（含排水）三百立方米以上的；（三）蓄水工程总库容十万立方米以上的；（四）水力发电总装机一千千瓦以上的；（五）洗矿、造纸、电镀、印染、规模养殖、规模种植等污染较大的；（六）大中型农业灌区。
连续编号分项核对·列举事项的分项归属
-/
def check_a0bbe7789089_37 : Rule :=
  ⟨"新建、改建、扩建下列建设项目，建设单位应当编制建设项目水资源论证报告书：", .candidate, ["日取地表水五千立方米以上的", "日取地下水（含排水）三百立方米以上的", "蓄水工程总库容十万立方米以上的", "水力发电总装机一千千瓦以上的", "洗矿、造纸、电镀、印染、规模养殖、规模种植等污染较大的", "大中型农业灌区"]⟩
theorem rule_a0bbe7789089_37 (e : Evidence) :
    confirmed check_a0bbe7789089_37 e = true ↔ e.sameCase = true ∧ e.common check_a0bbe7789089_37.head = .yes ∧
      (∃ s ∈ check_a0bbe7789089_37.items, matched check_a0bbe7789089_37 e s = true) ∧
      (requiresAll check_a0bbe7789089_37.mode = true → ∀ s ∈ check_a0bbe7789089_37.items, accounted check_a0bbe7789089_37 e s = true) :=
  confirmed_iff check_a0bbe7789089_37 e
set_option maxRecDepth 4096 in
example : tests check_a0bbe7789089_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第九条（节选）　县级以上法制宣传教育工作领导小组办事机构设在同级人民政府司法行政部门，负责办理法制宣传教育工作领导小组的日常事务，履行下列职责：（一）调查、掌握法制宣传教育工作实施情况；（二）负责法制宣传教育培训、考试、考核工作；（三）总结、推广法制宣传教育典型经验；（四）办理法制宣传教育工作的其他事项。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_cfff438c4e64_9 : Rule :=
  ⟨"县级以上法制宣传教育工作领导小组办事机构设在同级人民政府司法行政部门，负责办理法制宣传教育工作领导小组的日常事务，履行下列职责：", .role, ["调查、掌握法制宣传教育工作实施情况", "负责法制宣传教育培训、考试、考核工作", "总结、推广法制宣传教育典型经验", "办理法制宣传教育工作的其他事项"]⟩
theorem rule_cfff438c4e64_9 (e : Evidence) :
    confirmed check_cfff438c4e64_9 e = true ↔ e.sameCase = true ∧ e.common check_cfff438c4e64_9.head = .yes ∧
      (∃ s ∈ check_cfff438c4e64_9.items, matched check_cfff438c4e64_9 e s = true) ∧
      (requiresAll check_cfff438c4e64_9.mode = true → ∀ s ∈ check_cfff438c4e64_9.items, accounted check_cfff438c4e64_9 e s = true) :=
  confirmed_iff check_cfff438c4e64_9 e
set_option maxRecDepth 4096 in
example : tests check_cfff438c4e64_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第九条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系或者支付劳动报酬；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）请求工伤事故、交通事故、食品药品安全事故、产品质量事故以及医疗事故人身损害赔偿；（八）请求环境污染事故、生态破坏损害赔偿；（九）进城务工人员在劳务方面或者返乡创业、就业因签订、履行、变更、解除和终止合同导致利益受到损害主张相关权益；（十）农民请求因购买使用种子、农药、化肥、饲料等农业生产资料产生的损害赔偿；（十一）因对方重婚或者有配偶者与他人同居的受害方要求离婚或者被起诉离婚的；（十二）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_95320414b178_9 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系或者支付劳动报酬", "请求认定公民无民事行为能力或者限制民事行为能力", "请求工伤事故、交通事故、食品药品安全事故、产品质量事故以及医疗事故人身损害赔偿", "请求环境污染事故、生态破坏损害赔偿", "进城务工人员在劳务方面或者返乡创业、就业因签订、履行、变更、解除和终止合同导致利益受到损害主张相关权益", "农民请求因购买使用种子、农药、化肥、饲料等农业生产资料产生的损害赔偿", "因对方重婚或者有配偶者与他人同居的受害方要求离婚或者被起诉离婚的", "法律、法规、规章规定的其他情形"]⟩
theorem rule_95320414b178_9 (e : Evidence) :
    confirmed check_95320414b178_9 e = true ↔ e.sameCase = true ∧ e.common check_95320414b178_9.head = .yes ∧
      (∃ s ∈ check_95320414b178_9.items, matched check_95320414b178_9 e s = true) ∧
      (requiresAll check_95320414b178_9.mode = true → ∀ s ∈ check_95320414b178_9.items, accounted check_95320414b178_9 e s = true) :=
  confirmed_iff check_95320414b178_9 e
set_option maxRecDepth 4096 in
example : tests check_95320414b178_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第二十六条（节选）　法律援助机构可以根据不同申请事项，提供下列不同形式的法律援助服务：（一）提供法律咨询、代拟法律文书；（二）刑事辩护与代理；（三）民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理；（四）劳动争议调解与仲裁代理；（五）值班律师法律帮助；（六）法律、法规、规章规定的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_95320414b178_26 : Rule :=
  ⟨"法律援助机构可以根据不同申请事项，提供下列不同形式的法律援助服务：", .candidate, ["提供法律咨询、代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理及非诉讼代理", "劳动争议调解与仲裁代理", "值班律师法律帮助", "法律、法规、规章规定的其他形式"]⟩
theorem rule_95320414b178_26 (e : Evidence) :
    confirmed check_95320414b178_26 e = true ↔ e.sameCase = true ∧ e.common check_95320414b178_26.head = .yes ∧
      (∃ s ∈ check_95320414b178_26.items, matched check_95320414b178_26 e s = true) ∧
      (requiresAll check_95320414b178_26.mode = true → ∀ s ∈ check_95320414b178_26.items, accounted check_95320414b178_26 e s = true) :=
  confirmed_iff check_95320414b178_26 e
set_option maxRecDepth 4096 in
example : tests check_95320414b178_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十条（节选）　省人民政府自然资源主管部门负责下列基础测绘项目的组织实施：（一）全省统一的平面控制网、高程控制网和卫星导航定位基准服务系统及其设施的建立、复测与运行维护；（二）全省1∶5000、1∶10000基本比例尺地图、影像图和数字化产品的测制与更新；（三）省级地理实体数据库、实景三维数据库、测绘成果数据库、地理信息公共服务平台和卫星遥感影像综合服务平台的建立、维护和更新；（四）全省基础航空航天遥感数据获取；（五）编制省级综合地图集（册）和辅助决策用图，提供省级标准地图服务；（六）省级基础测绘设施建设与维护；（七）其他应当由省人民政府自然资源主管部门负责组织实施的基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_7233263cad29_10 : Rule :=
  ⟨"省人民政府自然资源主管部门负责下列基础测绘项目的组织实施：", .candidate, ["全省统一的平面控制网、高程控制网和卫星导航定位基准服务系统及其设施的建立、复测与运行维护", "全省1∶5000、1∶10000基本比例尺地图、影像图和数字化产品的测制与更新", "省级地理实体数据库、实景三维数据库、测绘成果数据库、地理信息公共服务平台和卫星遥感影像综合服务平台的建立、维护和更新", "全省基础航空航天遥感数据获取", "编制省级综合地图集（册）和辅助决策用图，提供省级标准地图服务", "省级基础测绘设施建设与维护", "其他应当由省人民政府自然资源主管部门负责组织实施的基础测绘项目"]⟩
theorem rule_7233263cad29_10 (e : Evidence) :
    confirmed check_7233263cad29_10 e = true ↔ e.sameCase = true ∧ e.common check_7233263cad29_10.head = .yes ∧
      (∃ s ∈ check_7233263cad29_10.items, matched check_7233263cad29_10 e s = true) ∧
      (requiresAll check_7233263cad29_10.mode = true → ∀ s ∈ check_7233263cad29_10.items, accounted check_7233263cad29_10 e s = true) :=
  confirmed_iff check_7233263cad29_10 e
set_option maxRecDepth 4096 in
example : tests check_7233263cad29_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十一条（节选）　设区的市和县级人民政府自然资源主管部门负责本行政区域内下列基础测绘项目的组织实施：（一）平面控制网、高程控制网和卫星导航定位基准服务系统及其设施的建立、复测与运行维护；（二）1∶500、1∶1000、1∶2000基本比例尺地图、影像图和数字化产品的测制与更新；（三）地理实体数据库、实景三维数据库、测绘成果数据库、地理信息公共服务平台和卫星遥感影像综合服务平台的建立、维护和更新；（四）基础航空航天遥感数据获取；（五）基础测绘设施建设与维护；（六）其他应当由设区的市和县级人民政府自然资源主管部门负责组织实施的基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_7233263cad29_11 : Rule :=
  ⟨"设区的市和县级人民政府自然资源主管部门负责本行政区域内下列基础测绘项目的组织实施：", .candidate, ["平面控制网、高程控制网和卫星导航定位基准服务系统及其设施的建立、复测与运行维护", "1∶500、1∶1000、1∶2000基本比例尺地图、影像图和数字化产品的测制与更新", "地理实体数据库、实景三维数据库、测绘成果数据库、地理信息公共服务平台和卫星遥感影像综合服务平台的建立、维护和更新", "基础航空航天遥感数据获取", "基础测绘设施建设与维护", "其他应当由设区的市和县级人民政府自然资源主管部门负责组织实施的基础测绘项目"]⟩
theorem rule_7233263cad29_11 (e : Evidence) :
    confirmed check_7233263cad29_11 e = true ↔ e.sameCase = true ∧ e.common check_7233263cad29_11.head = .yes ∧
      (∃ s ∈ check_7233263cad29_11.items, matched check_7233263cad29_11 e s = true) ∧
      (requiresAll check_7233263cad29_11.mode = true → ∀ s ∈ check_7233263cad29_11.items, accounted check_7233263cad29_11 e s = true) :=
  confirmed_iff check_7233263cad29_11 e
set_option maxRecDepth 4096 in
example : tests check_7233263cad29_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十六条（节选）　公安派出所应当履行下列消防工作职责：（一）负责上级公安机关确定的单位的日常消防监督检查，开展消防宣传教育；（二）监督检查辖区内村（居）民委员会、物业服务企业履行消防安全职责的情况；（三）按照本条例规定对消防违法行为进行查处或者及时移送消防救援机构查处；（四）协助消防救援机构进行火灾事故调查；（五）上级公安机关确定的其他消防管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_af7a4912421b_16 : Rule :=
  ⟨"公安派出所应当履行下列消防工作职责：", .role, ["负责上级公安机关确定的单位的日常消防监督检查，开展消防宣传教育", "监督检查辖区内村（居）民委员会、物业服务企业履行消防安全职责的情况", "按照本条例规定对消防违法行为进行查处或者及时移送消防救援机构查处", "协助消防救援机构进行火灾事故调查", "上级公安机关确定的其他消防管理职责"]⟩
theorem rule_af7a4912421b_16 (e : Evidence) :
    confirmed check_af7a4912421b_16 e = true ↔ e.sameCase = true ∧ e.common check_af7a4912421b_16.head = .yes ∧
      (∃ s ∈ check_af7a4912421b_16.items, matched check_af7a4912421b_16 e s = true) ∧
      (requiresAll check_af7a4912421b_16.mode = true → ∀ s ∈ check_af7a4912421b_16.items, accounted check_af7a4912421b_16 e s = true) :=
  confirmed_iff check_af7a4912421b_16 e
set_option maxRecDepth 4096 in
example : tests check_af7a4912421b_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十一条（节选）　渡工的职责：（一）有权拒绝任何单位或个人强迫其违章渡运、冒险航行的要求，对不听劝阻抢渡、强渡等违章行为，渡工有权拒绝开船；（二）经常检查渡船，做好维修保养工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d7b5c707d80f_21 : Rule :=
  ⟨"渡工的职责：", .role, ["有权拒绝任何单位或个人强迫其违章渡运、冒险航行的要求，对不听劝阻抢渡、强渡等违章行为，渡工有权拒绝开船", "经常检查渡船，做好维修保养工作"]⟩
theorem rule_d7b5c707d80f_21 (e : Evidence) :
    confirmed check_d7b5c707d80f_21 e = true ↔ e.sameCase = true ∧ e.common check_d7b5c707d80f_21.head = .yes ∧
      (∃ s ∈ check_d7b5c707d80f_21.items, matched check_d7b5c707d80f_21 e s = true) ∧
      (requiresAll check_d7b5c707d80f_21.mode = true → ∀ s ∈ check_d7b5c707d80f_21.items, accounted check_d7b5c707d80f_21 e s = true) :=
  confirmed_iff check_d7b5c707d80f_21 e
set_option maxRecDepth 4096 in
example : tests check_d7b5c707d80f_21 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十四条（节选）　设区的市、县（市、区）海事管理机构的职责：（一）根据渡口设置单位的申请，对渡船进行检验、丈量，核定装载定额、适航期限、渡运区域，核发《渡船登记证书》和《渡船检验证书》；（二）办理机动渡船机驾人员的考试发证；（三）协同调查处理渡口交通事故；（四）开展安全宣传、检查，纠正渡运违章行为；（五）在执行任务时，严守法纪，尽职尽责，坚持原则，秉公办事。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d7b5c707d80f_24 : Rule :=
  ⟨"设区的市、县（市、区）海事管理机构的职责：", .role, ["根据渡口设置单位的申请，对渡船进行检验、丈量，核定装载定额、适航期限、渡运区域，核发《渡船登记证书》和《渡船检验证书》", "办理机动渡船机驾人员的考试发证", "协同调查处理渡口交通事故", "开展安全宣传、检查，纠正渡运违章行为", "在执行任务时，严守法纪，尽职尽责，坚持原则，秉公办事"]⟩
theorem rule_d7b5c707d80f_24 (e : Evidence) :
    confirmed check_d7b5c707d80f_24 e = true ↔ e.sameCase = true ∧ e.common check_d7b5c707d80f_24.head = .yes ∧
      (∃ s ∈ check_d7b5c707d80f_24.items, matched check_d7b5c707d80f_24 e s = true) ∧
      (requiresAll check_d7b5c707d80f_24.mode = true → ∀ s ∈ check_d7b5c707d80f_24.items, accounted check_d7b5c707d80f_24 e s = true) :=
  confirmed_iff check_d7b5c707d80f_24 e
set_option maxRecDepth 4096 in
example : tests check_d7b5c707d80f_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第二十七条（节选）　违反本条例规定，有下列行为之一的，分别给予相应处罚：（一）私自设立、迁移、撤销渡口的；（二）无证照渡运的；（三）刁难勒索乘客或者擅自提高运价的；（四）酒后驾船、冒险航行、超员超载等违章作业的；（五）侮辱、殴打渡工或者抢渡、强渡扰乱渡运秩序的；（六）损毁渡运设施或者设置渡运障碍影响渡运安全的。
连续编号分项核对·择一事由的触发
-/
def check_d7b5c707d80f_27 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，分别给予相应处罚：", .reason, ["私自设立、迁移、撤销渡口的", "无证照渡运的", "刁难勒索乘客或者擅自提高运价的", "酒后驾船、冒险航行、超员超载等违章作业的", "侮辱、殴打渡工或者抢渡、强渡扰乱渡运秩序的", "损毁渡运设施或者设置渡运障碍影响渡运安全的"]⟩
theorem rule_d7b5c707d80f_27 (e : Evidence) :
    confirmed check_d7b5c707d80f_27 e = true ↔ e.sameCase = true ∧ e.common check_d7b5c707d80f_27.head = .yes ∧
      (∃ s ∈ check_d7b5c707d80f_27.items, matched check_d7b5c707d80f_27 e s = true) ∧
      (requiresAll check_d7b5c707d80f_27.mode = true → ∀ s ∈ check_d7b5c707d80f_27.items, accounted check_d7b5c707d80f_27 e s = true) :=
  confirmed_iff check_d7b5c707d80f_27 e
set_option maxRecDepth 4096 in
example : tests check_d7b5c707d80f_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第二十六条（节选）　在湖泊管理范围内，禁止从事下列活动：（一）填湖、围湖造田造地造林、拦汊筑坝、围圩养殖以及其他分割、侵占水面的行为；（二）建设妨碍行洪的建筑物、构筑物；（三）非法修建阻水、排水设施，非法采砂，非法捕捞；（四）排放、倾倒未经处理或者经处理未达标的工业废水、生活污水以及其他废液；（五）排放、倾倒畜禽粪便、工业废渣、城乡生活垃圾、建筑垃圾及其他固体废弃物，或者在湖泊滩地、岸坡堆放、存贮固体废弃物及其他污染物；（六）投放无机肥、有机肥及生物复合肥进行水产养殖；（七）种植有碍湖泊保护或者阻碍行洪的林木和高秆作物；（八）其他缩小湖泊面积、影响湖泊蓄水防洪能力和污染湖泊水质的活动。
连续编号分项核对·列举禁令的行为命中
-/
def check_9fd83f97aa05_26 : Rule :=
  ⟨"在湖泊管理范围内，禁止从事下列活动：", .prohibited, ["填湖、围湖造田造地造林、拦汊筑坝、围圩养殖以及其他分割、侵占水面的行为", "建设妨碍行洪的建筑物、构筑物", "非法修建阻水、排水设施，非法采砂，非法捕捞", "排放、倾倒未经处理或者经处理未达标的工业废水、生活污水以及其他废液", "排放、倾倒畜禽粪便、工业废渣、城乡生活垃圾、建筑垃圾及其他固体废弃物，或者在湖泊滩地、岸坡堆放、存贮固体废弃物及其他污染物", "投放无机肥、有机肥及生物复合肥进行水产养殖", "种植有碍湖泊保护或者阻碍行洪的林木和高秆作物", "其他缩小湖泊面积、影响湖泊蓄水防洪能力和污染湖泊水质的活动"]⟩
theorem rule_9fd83f97aa05_26 (e : Evidence) :
    confirmed check_9fd83f97aa05_26 e = true ↔ e.sameCase = true ∧ e.common check_9fd83f97aa05_26.head = .yes ∧
      (∃ s ∈ check_9fd83f97aa05_26.items, matched check_9fd83f97aa05_26 e s = true) ∧
      (requiresAll check_9fd83f97aa05_26.mode = true → ∀ s ∈ check_9fd83f97aa05_26.items, accounted check_9fd83f97aa05_26 e s = true) :=
  confirmed_iff check_9fd83f97aa05_26 e
set_option maxRecDepth 4096 in
example : tests check_9fd83f97aa05_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十八条（节选）　生活垃圾按照下列规定分类投放：（一）可回收物应当投放至对应有规范标志的收集容器、收集点，或者交售给再生资源回收站点、回收经营者；（二）有害垃圾应当在采取防止渗漏的措施后投放至对应有规范标志的收集容器，或者交售给有害垃圾回收站点；（三）厨余垃圾应当投放至对应有规范标志的收集容器，不得混入废餐具等不利于后期处理的杂质，鼓励家庭投放前先滤去水份和不直接排入下水道；（四）其他垃圾投放至对应有规范标志的收集容器。
连续编号分项核对·列举事项的分项归属
-/
def check_65e1f07e5d9b_28 : Rule :=
  ⟨"生活垃圾按照下列规定分类投放：", .candidate, ["可回收物应当投放至对应有规范标志的收集容器、收集点，或者交售给再生资源回收站点、回收经营者", "有害垃圾应当在采取防止渗漏的措施后投放至对应有规范标志的收集容器，或者交售给有害垃圾回收站点", "厨余垃圾应当投放至对应有规范标志的收集容器，不得混入废餐具等不利于后期处理的杂质，鼓励家庭投放前先滤去水份和不直接排入下水道", "其他垃圾投放至对应有规范标志的收集容器"]⟩
theorem rule_65e1f07e5d9b_28 (e : Evidence) :
    confirmed check_65e1f07e5d9b_28 e = true ↔ e.sameCase = true ∧ e.common check_65e1f07e5d9b_28.head = .yes ∧
      (∃ s ∈ check_65e1f07e5d9b_28.items, matched check_65e1f07e5d9b_28 e s = true) ∧
      (requiresAll check_65e1f07e5d9b_28.mode = true → ∀ s ∈ check_65e1f07e5d9b_28.items, accounted check_65e1f07e5d9b_28 e s = true) :=
  confirmed_iff check_65e1f07e5d9b_28 e
set_option maxRecDepth 4096 in
example : tests check_65e1f07e5d9b_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第三十六条（节选）　生活垃圾应当按照下列规定分类处理：（一）可回收物采用资源化回收、利用方式处理；（二）有害垃圾按照国家危险废物管理等有关规定采用资源化回收或者无害化方式处理；（三）厨余垃圾采用生化处理技术、其他资源化利用技术，或者无害化方式处理；（四）其他垃圾采用焚烧等无害化方式处理。
连续编号分项核对·列举事项的分项归属
-/
def check_65e1f07e5d9b_36 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理：", .candidate, ["可回收物采用资源化回收、利用方式处理", "有害垃圾按照国家危险废物管理等有关规定采用资源化回收或者无害化方式处理", "厨余垃圾采用生化处理技术、其他资源化利用技术，或者无害化方式处理", "其他垃圾采用焚烧等无害化方式处理"]⟩
theorem rule_65e1f07e5d9b_36 (e : Evidence) :
    confirmed check_65e1f07e5d9b_36 e = true ↔ e.sameCase = true ∧ e.common check_65e1f07e5d9b_36.head = .yes ∧
      (∃ s ∈ check_65e1f07e5d9b_36.items, matched check_65e1f07e5d9b_36 e s = true) ∧
      (requiresAll check_65e1f07e5d9b_36.mode = true → ∀ s ∈ check_65e1f07e5d9b_36.items, accounted check_65e1f07e5d9b_36 e s = true) :=
  confirmed_iff check_65e1f07e5d9b_36 e
set_option maxRecDepth 4096 in
example : tests check_65e1f07e5d9b_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十五条（节选）　开采下列矿产资源，由省人民政府地质矿产主管部门审批登记，颁发采矿许可证：（一）除国务院地质矿产主管部门审批登记以外的矿产储量规模中型以上的矿产资源；（二）钛、钒、铋、汞、宝石、玉石；（三）除国务院地质矿产主管部门审批登记以外的矿区范围跨设区的市行政区域的矿产资源；（四）国务院地质矿产主管部门授权省人民政府地质矿产主管部门审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_bf45389dc0e3_15 : Rule :=
  ⟨"开采下列矿产资源，由省人民政府地质矿产主管部门审批登记，颁发采矿许可证：", .candidate, ["除国务院地质矿产主管部门审批登记以外的矿产储量规模中型以上的矿产资源", "钛、钒、铋、汞、宝石、玉石", "除国务院地质矿产主管部门审批登记以外的矿区范围跨设区的市行政区域的矿产资源", "国务院地质矿产主管部门授权省人民政府地质矿产主管部门审批登记的矿产资源"]⟩
theorem rule_bf45389dc0e3_15 (e : Evidence) :
    confirmed check_bf45389dc0e3_15 e = true ↔ e.sameCase = true ∧ e.common check_bf45389dc0e3_15.head = .yes ∧
      (∃ s ∈ check_bf45389dc0e3_15.items, matched check_bf45389dc0e3_15 e s = true) ∧
      (requiresAll check_bf45389dc0e3_15.mode = true → ∀ s ∈ check_bf45389dc0e3_15.items, accounted check_bf45389dc0e3_15 e s = true) :=
  confirmed_iff check_bf45389dc0e3_15 e
set_option maxRecDepth 4096 in
example : tests check_bf45389dc0e3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第十六条（节选）　开采下列矿产资源，由设区的市人民政府地质矿产主管部门审批登记，颁发采矿许可证：（一）本条例第十五条规定以外的矿产储量规模为小型的矿产资源；（二）矿区范围跨县(市、区)行政区域的只能用作普通建筑材料的砂、石、粘土；（三）省人民政府地质矿产主管部门授权审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_bf45389dc0e3_16 : Rule :=
  ⟨"开采下列矿产资源，由设区的市人民政府地质矿产主管部门审批登记，颁发采矿许可证：", .candidate, ["本条例第十五条规定以外的矿产储量规模为小型的矿产资源", "矿区范围跨县(市、区)行政区域的只能用作普通建筑材料的砂、石、粘土", "省人民政府地质矿产主管部门授权审批登记的矿产资源"]⟩
theorem rule_bf45389dc0e3_16 (e : Evidence) :
    confirmed check_bf45389dc0e3_16 e = true ↔ e.sameCase = true ∧ e.common check_bf45389dc0e3_16.head = .yes ∧
      (∃ s ∈ check_bf45389dc0e3_16.items, matched check_bf45389dc0e3_16 e s = true) ∧
      (requiresAll check_bf45389dc0e3_16.mode = true → ∀ s ∈ check_bf45389dc0e3_16.items, accounted check_bf45389dc0e3_16 e s = true) :=
  confirmed_iff check_bf45389dc0e3_16 e
set_option maxRecDepth 4096 in
example : tests check_bf45389dc0e3_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第四十九条（节选）　财政性科学技术资金应当主要用于支持下列事项：（一）科学技术研究开发；（二）科技成果转移转化；（三）科学技术研究开发机构改革和发展建设；（四）科技人才队伍建设；（五）科技创新基地（平台）建设发展；（六）区域创新体系建设；（七）科学技术普及；（八）其他与科技创新相关的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c0971a342a03_49 : Rule :=
  ⟨"财政性科学技术资金应当主要用于支持下列事项：", .candidate, ["科学技术研究开发", "科技成果转移转化", "科学技术研究开发机构改革和发展建设", "科技人才队伍建设", "科技创新基地（平台）建设发展", "区域创新体系建设", "科学技术普及", "其他与科技创新相关的事项"]⟩
theorem rule_c0971a342a03_49 (e : Evidence) :
    confirmed check_c0971a342a03_49 e = true ↔ e.sameCase = true ∧ e.common check_c0971a342a03_49.head = .yes ∧
      (∃ s ∈ check_c0971a342a03_49.items, matched check_c0971a342a03_49 e s = true) ∧
      (requiresAll check_c0971a342a03_49.mode = true → ∀ s ∈ check_c0971a342a03_49.items, accounted check_c0971a342a03_49 e s = true) :=
  confirmed_iff check_c0971a342a03_49 e
set_option maxRecDepth 4096 in
example : tests check_c0971a342a03_49 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a5d4e120877
原文节选
第五十二条（节选）　下列创新主体或者活动，按照法律、行政法规、国家有关规定享受相关税收优惠：（一）从事高新技术产品研发、生产的企业；（二）科技型中小企业；（三）投资初创科技型企业的创业投资企业；（四）技术开发、技术转让、技术许可、技术咨询、技术服务；（五）进口国内不能生产或者性能不能满足需要的科学研究、技术开发或者科学技术普及的用品；（六）为实施国家重大科学技术专项、国家科学技术计划重大项目，进口国内不能生产的关键设备、原材料或者零部件；（七）科学技术普及场馆、基地等开展面向公众开放的科学技术普及活动；（八）捐赠资助开展科学技术活动；（九）按照法律、行政法规、国家有关规定享受税收优惠的其他主体或者活动。
连续编号分项核对·列举事项的分项归属
-/
def check_c0971a342a03_52 : Rule :=
  ⟨"下列创新主体或者活动，按照法律、行政法规、国家有关规定享受相关税收优惠：", .candidate, ["从事高新技术产品研发、生产的企业", "科技型中小企业", "投资初创科技型企业的创业投资企业", "技术开发、技术转让、技术许可、技术咨询、技术服务", "进口国内不能生产或者性能不能满足需要的科学研究、技术开发或者科学技术普及的用品", "为实施国家重大科学技术专项、国家科学技术计划重大项目，进口国内不能生产的关键设备、原材料或者零部件", "科学技术普及场馆、基地等开展面向公众开放的科学技术普及活动", "捐赠资助开展科学技术活动", "按照法律、行政法规、国家有关规定享受税收优惠的其他主体或者活动"]⟩
theorem rule_c0971a342a03_52 (e : Evidence) :
    confirmed check_c0971a342a03_52 e = true ↔ e.sameCase = true ∧ e.common check_c0971a342a03_52.head = .yes ∧
      (∃ s ∈ check_c0971a342a03_52.items, matched check_c0971a342a03_52 e s = true) ∧
      (requiresAll check_c0971a342a03_52.mode = true → ∀ s ∈ check_c0971a342a03_52.items, accounted check_c0971a342a03_52 e s = true) :=
  confirmed_iff check_c0971a342a03_52 e
set_option maxRecDepth 4096 in
example : tests check_c0971a342a03_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省自然资源监督检查条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3abf12339d3
原文节选
第八条（节选）　县级以上人民政府负有自然资源监督检查职责的部门可以通过巡查、抽查、暗访等方式开展自然资源监督检查，并可以采取下列措施：（一）询问被检查的单位或者个人，要求其就有关问题作出说明；（二）查阅、复制有关文件和证件、账簿、报表、图件等资料；（三）责令涉嫌违法单位或者个人在调查期间不得损毁、变卖、转移与案件有关的物品、文件、资料等证据，对可能被转移、销毁、隐匿或者篡改的物品、文件、资料等证据可以依法先行登记保存；（四）责令停止自然资源违法行为，当事人故意回避的，可以直接通知在违法现场施工的单位或者个人停止施工；涉及违反国土空间规划的建设，经责令停止仍不停止的，可以申请县级以上人民政府责成有关部门查封施工现场；（五）对监督检查现场进行勘测、拍照、摄像等。
连续编号分项核对·列举事项的分项归属
-/
def check_b5ac868be2cc_8 : Rule :=
  ⟨"县级以上人民政府负有自然资源监督检查职责的部门可以通过巡查、抽查、暗访等方式开展自然资源监督检查，并可以采取下列措施：", .candidate, ["询问被检查的单位或者个人，要求其就有关问题作出说明", "查阅、复制有关文件和证件、账簿、报表、图件等资料", "责令涉嫌违法单位或者个人在调查期间不得损毁、变卖、转移与案件有关的物品、文件、资料等证据，对可能被转移、销毁、隐匿或者篡改的物品、文件、资料等证据可以依法先行登记保存", "责令停止自然资源违法行为，当事人故意回避的，可以直接通知在违法现场施工的单位或者个人停止施工；涉及违反国土空间规划的建设，经责令停止仍不停止的，可以申请县级以上人民政府责成有关部门查封施工现场", "对监督检查现场进行勘测、拍照、摄像等"]⟩
theorem rule_b5ac868be2cc_8 (e : Evidence) :
    confirmed check_b5ac868be2cc_8 e = true ↔ e.sameCase = true ∧ e.common check_b5ac868be2cc_8.head = .yes ∧
      (∃ s ∈ check_b5ac868be2cc_8.items, matched check_b5ac868be2cc_8 e s = true) ∧
      (requiresAll check_b5ac868be2cc_8.mode = true → ∀ s ∈ check_b5ac868be2cc_8.items, accounted check_b5ac868be2cc_8 e s = true) :=
  confirmed_iff check_b5ac868be2cc_8 e
set_option maxRecDepth 4096 in
example : tests check_b5ac868be2cc_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第五条（节选）　从事下列活动需要标明计量单位的，应当使用国家法定计量单位：（一）制发公文、公报、统计报表；（二）编播广播、电视节目；（三）发表报告、学术论文；（四）制作发布广告；（五）出版发行图书、报纸、刊物及音像制品、电子出版物；（六）印制票据、票证、账册；（七）制定标准、检定规程、技术规范、产品使用说明；（八）出具检测、检验数据；（九）生产、经营商品，标注商品标识；（十）其他面向社会标明计量单位的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_43fb2cfbb66b_5 : Rule :=
  ⟨"从事下列活动需要标明计量单位的，应当使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表", "编播广播、电视节目", "发表报告、学术论文", "制作发布广告", "出版发行图书、报纸、刊物及音像制品、电子出版物", "印制票据、票证、账册", "制定标准、检定规程、技术规范、产品使用说明", "出具检测、检验数据", "生产、经营商品，标注商品标识", "其他面向社会标明计量单位的活动"]⟩
theorem rule_43fb2cfbb66b_5 (e : Evidence) :
    confirmed check_43fb2cfbb66b_5 e = true ↔ e.sameCase = true ∧ e.common check_43fb2cfbb66b_5.head = .yes ∧
      (∃ s ∈ check_43fb2cfbb66b_5.items, matched check_43fb2cfbb66b_5 e s = true) ∧
      (requiresAll check_43fb2cfbb66b_5.mode = true → ∀ s ∈ check_43fb2cfbb66b_5.items, accounted check_43fb2cfbb66b_5 e s = true) :=
  confirmed_iff check_43fb2cfbb66b_5 e
set_option maxRecDepth 4096 in
example : tests check_43fb2cfbb66b_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第九条（节选）　禁止制造、修理、销售下列计量器具：（一）国家明令禁止制造、使用的；（二）无检定合格印、证的，以及无制造企业名称、地址的；（三）伪造或者冒用检定或者校准合格印、证及制造企业名称和地址的；（四）用残次零配件组装或者以旧计量器具冒充新计量器具的；（五）可能危及人身、财产安全又无警示标志或者中文警示说明的。
连续编号分项核对·列举禁令的行为命中
-/
def check_43fb2cfbb66b_9 : Rule :=
  ⟨"禁止制造、修理、销售下列计量器具：", .prohibited, ["国家明令禁止制造、使用的", "无检定合格印、证的，以及无制造企业名称、地址的", "伪造或者冒用检定或者校准合格印、证及制造企业名称和地址的", "用残次零配件组装或者以旧计量器具冒充新计量器具的", "可能危及人身、财产安全又无警示标志或者中文警示说明的"]⟩
theorem rule_43fb2cfbb66b_9 (e : Evidence) :
    confirmed check_43fb2cfbb66b_9 e = true ↔ e.sameCase = true ∧ e.common check_43fb2cfbb66b_9.head = .yes ∧
      (∃ s ∈ check_43fb2cfbb66b_9.items, matched check_43fb2cfbb66b_9 e s = true) ∧
      (requiresAll check_43fb2cfbb66b_9.mode = true → ∀ s ∈ check_43fb2cfbb66b_9.items, accounted check_43fb2cfbb66b_9 e s = true) :=
  confirmed_iff check_43fb2cfbb66b_9 e
set_option maxRecDepth 4096 in
example : tests check_43fb2cfbb66b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第六条（节选）　县级以上人民政府财政主管部门依法对下列事项实施财政监督：（一）本级人民政府各部门及其所属单位预算管理有关工作；（二）国库办理预算收入的收纳、划分、留解、退付和预算支出的拨付；（三）行政、事业单位国有资产的管理、使用、处置；（四）财政性资金账户的设立、管理、注销；（五）财政收入票据的管理、使用；（六）政府采购活动；（七）财务会计制度执行；（八）法律、法规、规章规定的其他财政监督事项。
连续编号分项核对·列举事项的分项归属
-/
def check_423aa4a7cf33_6 : Rule :=
  ⟨"县级以上人民政府财政主管部门依法对下列事项实施财政监督：", .candidate, ["本级人民政府各部门及其所属单位预算管理有关工作", "国库办理预算收入的收纳、划分、留解、退付和预算支出的拨付", "行政、事业单位国有资产的管理、使用、处置", "财政性资金账户的设立、管理、注销", "财政收入票据的管理、使用", "政府采购活动", "财务会计制度执行", "法律、法规、规章规定的其他财政监督事项"]⟩
theorem rule_423aa4a7cf33_6 (e : Evidence) :
    confirmed check_423aa4a7cf33_6 e = true ↔ e.sameCase = true ∧ e.common check_423aa4a7cf33_6.head = .yes ∧
      (∃ s ∈ check_423aa4a7cf33_6.items, matched check_423aa4a7cf33_6 e s = true) ∧
      (requiresAll check_423aa4a7cf33_6.mode = true → ∀ s ∈ check_423aa4a7cf33_6.items, accounted check_423aa4a7cf33_6 e s = true) :=
  confirmed_iff check_423aa4a7cf33_6 e
set_option maxRecDepth 4096 in
example : tests check_423aa4a7cf33_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二十八条（节选）　县级以上人民政府财政、工业和信息化、国土资源、建设、交通运输、公安、环保、税务、工商、农业、林业、水利、科技、统计、质量技术监督等部门，应当根据各自的职责，与资源综合利用主管部门共同做好以下资源综合利用管理工作：(一)对矿产资源以及废渣、废水(液)、废气、余热、余压等综合利用的监督管理；(二)逐步实行城市垃圾分类回收和再生利用，组织对农林废弃物综合利用的技术开发和推广应用，以及对其他废旧物资回收利用的监督管理；(三)依法制定有利于推广使用资源综合利用建材产品的施工规范和技术标准；(四)建立资源综合利用统计报表制度，并纳入国民经济和社会发展统计报表体系；(五)其他资源综合利用管理工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_2df9c29578e6_28 : Rule :=
  ⟨"县级以上人民政府财政、工业和信息化、国土资源、建设、交通运输、公安、环保、税务、工商、农业、林业、水利、科技、统计、质量技术监督等部门，应当根据各自的职责，与资源综合利用主管部门共同做好以下资源综合利用管理工作：", .duty, ["对矿产资源以及废渣、废水(液)、废气、余热、余压等综合利用的监督管理", "逐步实行城市垃圾分类回收和再生利用，组织对农林废弃物综合利用的技术开发和推广应用，以及对其他废旧物资回收利用的监督管理", "依法制定有利于推广使用资源综合利用建材产品的施工规范和技术标准", "建立资源综合利用统计报表制度，并纳入国民经济和社会发展统计报表体系", "其他资源综合利用管理工作"]⟩
theorem rule_2df9c29578e6_28 (e : Evidence) :
    confirmed check_2df9c29578e6_28 e = true ↔ e.sameCase = true ∧ e.common check_2df9c29578e6_28.head = .yes ∧
      (∃ s ∈ check_2df9c29578e6_28.items, matched check_2df9c29578e6_28 e s = true) ∧
      (requiresAll check_2df9c29578e6_28.mode = true → ∀ s ∈ check_2df9c29578e6_28.items, accounted check_2df9c29578e6_28 e s = true) :=
  confirmed_iff check_2df9c29578e6_28 e
set_option maxRecDepth 4096 in
example : tests check_2df9c29578e6_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十条（节选）　邮政管理部门依法进行监督检查，可以采取下列措施：（一）进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关文件、资料、凭证；（四）经邮政管理部门负责人批准，查封与违反邮政法律、法规活动有关的场所，扣押用于违反邮政法律、法规活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
连续编号分项核对·列举事项的分项归属
-/
def check_16f0dc247c9c_50 : Rule :=
  ⟨"邮政管理部门依法进行监督检查，可以采取下列措施：", .candidate, ["进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关文件、资料、凭证", "经邮政管理部门负责人批准，查封与违反邮政法律、法规活动有关的场所，扣押用于违反邮政法律、法规活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查"]⟩
theorem rule_16f0dc247c9c_50 (e : Evidence) :
    confirmed check_16f0dc247c9c_50 e = true ↔ e.sameCase = true ∧ e.common check_16f0dc247c9c_50.head = .yes ∧
      (∃ s ∈ check_16f0dc247c9c_50.items, matched check_16f0dc247c9c_50 e s = true) ∧
      (requiresAll check_16f0dc247c9c_50.mode = true → ∀ s ∈ check_16f0dc247c9c_50.items, accounted check_16f0dc247c9c_50 e s = true) :=
  confirmed_iff check_16f0dc247c9c_50 e
set_option maxRecDepth 4096 in
example : tests check_16f0dc247c9c_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十二条（节选）　县级以上人民政府应当完善预算草案、预算调整方案、决算草案编报有关地方政府债务的内容：（一）在上一年度政府债务执行和决算情况表中，反映一般债务和专项债务的限额和余额、还本付息等情况；（二）在本年度政府债务预算收支安排情况表中，反映政府债务限额、年度新增债务安排等情况；（三）在政府债务指标情况表中，反映债务率等债务风险评估指标情况；（四）在专项债务表中，反映上一年度本级政府专项债券收入、支出、还本付息等情况；（五）因举借政府债务而提请人民代表大会及其常务委员会审查和批准的预算草案、预算调整方案，应当反映政府债务限额和余额、新增债务规模和限额分配等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_3bed69c150c6_42 : Rule :=
  ⟨"县级以上人民政府应当完善预算草案、预算调整方案、决算草案编报有关地方政府债务的内容：", .candidate, ["在上一年度政府债务执行和决算情况表中，反映一般债务和专项债务的限额和余额、还本付息等情况", "在本年度政府债务预算收支安排情况表中，反映政府债务限额、年度新增债务安排等情况", "在政府债务指标情况表中，反映债务率等债务风险评估指标情况", "在专项债务表中，反映上一年度本级政府专项债券收入、支出、还本付息等情况", "因举借政府债务而提请人民代表大会及其常务委员会审查和批准的预算草案、预算调整方案，应当反映政府债务限额和余额、新增债务规模和限额分配等情况"]⟩
theorem rule_3bed69c150c6_42 (e : Evidence) :
    confirmed check_3bed69c150c6_42 e = true ↔ e.sameCase = true ∧ e.common check_3bed69c150c6_42.head = .yes ∧
      (∃ s ∈ check_3bed69c150c6_42.items, matched check_3bed69c150c6_42 e s = true) ∧
      (requiresAll check_3bed69c150c6_42.mode = true → ∀ s ∈ check_3bed69c150c6_42.items, accounted check_3bed69c150c6_42 e s = true) :=
  confirmed_iff check_3bed69c150c6_42 e
set_option maxRecDepth 4096 in
example : tests check_3bed69c150c6_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十三条（节选）　县级以上人民政府应当细化预算草案报告、预算调整方案报告、决算草案报告中有关地方政府债务的内容：（一）在预算草案报告中，反映上一年度政府债券发行、资金使用和偿还、债务风险情况，本年度举借债务的主要用途等情况；（二）在预算调整方案报告中，反映本级人民政府举借债务的必要性和合法性，本地区及本级政府债务总体规模、结构和风险情况，本级政府债务资金主要使用方向、项目安排等情况；（三）在决算草案报告中，反映本级政府债务规模、结构、使用、偿还等情况。
连续编号分项核对·列举事项的分项归属
-/
def check_3bed69c150c6_43 : Rule :=
  ⟨"县级以上人民政府应当细化预算草案报告、预算调整方案报告、决算草案报告中有关地方政府债务的内容：", .candidate, ["在预算草案报告中，反映上一年度政府债券发行、资金使用和偿还、债务风险情况，本年度举借债务的主要用途等情况", "在预算调整方案报告中，反映本级人民政府举借债务的必要性和合法性，本地区及本级政府债务总体规模、结构和风险情况，本级政府债务资金主要使用方向、项目安排等情况", "在决算草案报告中，反映本级政府债务规模、结构、使用、偿还等情况"]⟩
theorem rule_3bed69c150c6_43 (e : Evidence) :
    confirmed check_3bed69c150c6_43 e = true ↔ e.sameCase = true ∧ e.common check_3bed69c150c6_43.head = .yes ∧
      (∃ s ∈ check_3bed69c150c6_43.items, matched check_3bed69c150c6_43 e s = true) ∧
      (requiresAll check_3bed69c150c6_43.mode = true → ∀ s ∈ check_3bed69c150c6_43.items, accounted check_3bed69c150c6_43 e s = true) :=
  confirmed_iff check_3bed69c150c6_43 e
set_option maxRecDepth 4096 in
example : tests check_3bed69c150c6_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
