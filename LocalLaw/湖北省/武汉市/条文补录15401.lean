import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第七条（节选）　企业联合会、企业家协会、行业协会、商会等依照法律、法规和章程的规定，采取下列方式维护企业和企业经营者的合法权益：（一）向有关国家机关反映企业和企业经营者的建议、要求，协调企业、企业经营者与有关国家机关之间的关系；（二）为企业和企业经营者提供普法宣传、信息咨询、市场拓展等服务；（三）参与协调劳动关系三方机制，协助企业参与劳动争议的协商、调解、仲裁和诉讼；（四）在有关部门的指导下，建立企业突发事件应对机制；（五）代表企业和企业经营者参与政府及有关部门建立的联系服务机制；（六）为企业和企业经营者申请听证、调解、行政复议或者提起仲裁、诉讼提供帮助；（七）协助企业运用反倾销、反补贴或者采取保障措施等法律手段参与国际市场竞争；（八）协调、配合有关部门做好企业和企业经营者权益保护工作。
连续编号分项核对·列举事项的分项归属
-/
def check_eea03cf3f952_7 : Rule :=
  ⟨"企业联合会、企业家协会、行业协会、商会等依照法律、法规和章程的规定，采取下列方式维护企业和企业经营者的合法权益：", .candidate, ["向有关国家机关反映企业和企业经营者的建议、要求，协调企业、企业经营者与有关国家机关之间的关系", "为企业和企业经营者提供普法宣传、信息咨询、市场拓展等服务", "参与协调劳动关系三方机制，协助企业参与劳动争议的协商、调解、仲裁和诉讼", "在有关部门的指导下，建立企业突发事件应对机制", "代表企业和企业经营者参与政府及有关部门建立的联系服务机制", "为企业和企业经营者申请听证、调解、行政复议或者提起仲裁、诉讼提供帮助", "协助企业运用反倾销、反补贴或者采取保障措施等法律手段参与国际市场竞争", "协调、配合有关部门做好企业和企业经营者权益保护工作"]⟩
theorem rule_eea03cf3f952_7 (e : Evidence) :
    confirmed check_eea03cf3f952_7 e = true ↔ e.sameCase = true ∧ e.common check_eea03cf3f952_7.head = .yes ∧
      (∃ s ∈ check_eea03cf3f952_7.items, matched check_eea03cf3f952_7 e s = true) ∧
      (requiresAll check_eea03cf3f952_7.mode = true → ∀ s ∈ check_eea03cf3f952_7.items, accounted check_eea03cf3f952_7 e s = true) :=
  confirmed_iff check_eea03cf3f952_7 e
set_option maxRecDepth 4096 in
example : tests check_eea03cf3f952_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十五条（节选）　政府投资兴办的养老机构应当坚持公益属性，优先接收下列人员：（一）经济困难的孤寡、失能、残疾、高龄老年人以及计划生育特殊家庭老年人；（二）低保家庭老年人，低保边缘家庭老年人；（三）为社会作出重要贡献的老年人，老年退役军人，享受抚恤补助的老年优抚对象；（四）法律、法规规定的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_44df46b30abd_35 : Rule :=
  ⟨"政府投资兴办的养老机构应当坚持公益属性，优先接收下列人员：", .candidate, ["经济困难的孤寡、失能、残疾、高龄老年人以及计划生育特殊家庭老年人", "低保家庭老年人，低保边缘家庭老年人", "为社会作出重要贡献的老年人，老年退役军人，享受抚恤补助的老年优抚对象", "法律、法规规定的其他人员"]⟩
theorem rule_44df46b30abd_35 (e : Evidence) :
    confirmed check_44df46b30abd_35 e = true ↔ e.sameCase = true ∧ e.common check_44df46b30abd_35.head = .yes ∧
      (∃ s ∈ check_44df46b30abd_35.items, matched check_44df46b30abd_35 e s = true) ∧
      (requiresAll check_44df46b30abd_35.mode = true → ∀ s ∈ check_44df46b30abd_35.items, accounted check_44df46b30abd_35 e s = true) :=
  confirmed_iff check_44df46b30abd_35 e
set_option maxRecDepth 4096 in
example : tests check_44df46b30abd_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十三条（节选）　再生资源回收经营者不得回收下列物品：（一）无合法来源证明的生产性废旧金属和其他市政、电力、通讯、消防等专用物品；（二）公安部门通报寻查的赃物或者有赃物嫌疑的物品；（三）国家、省规定禁止回收的其他物品。
连续编号分项核对·列举禁令的行为命中
-/
def check_365204189779_13 : Rule :=
  ⟨"再生资源回收经营者不得回收下列物品：", .prohibited, ["无合法来源证明的生产性废旧金属和其他市政、电力、通讯、消防等专用物品", "公安部门通报寻查的赃物或者有赃物嫌疑的物品", "国家、省规定禁止回收的其他物品"]⟩
theorem rule_365204189779_13 (e : Evidence) :
    confirmed check_365204189779_13 e = true ↔ e.sameCase = true ∧ e.common check_365204189779_13.head = .yes ∧
      (∃ s ∈ check_365204189779_13.items, matched check_365204189779_13 e s = true) ∧
      (requiresAll check_365204189779_13.mode = true → ∀ s ∈ check_365204189779_13.items, accounted check_365204189779_13 e s = true) :=
  confirmed_iff check_365204189779_13 e
set_option maxRecDepth 4096 in
example : tests check_365204189779_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第十三条（节选）　下列区域和基础设施应当作为地质灾害重点防治区中的防护重点：（一）人口集中居住区和学校、医院、商场等人员密集区；（二）风景名胜区、大中型工矿企业所在地等区域；（三）公路、铁路、地铁、隧道、桥梁、通信设施、输水输电输油输气管网等基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_e1a445aef35f_13 : Rule :=
  ⟨"下列区域和基础设施应当作为地质灾害重点防治区中的防护重点：", .candidate, ["人口集中居住区和学校、医院、商场等人员密集区", "风景名胜区、大中型工矿企业所在地等区域", "公路、铁路、地铁、隧道、桥梁、通信设施、输水输电输油输气管网等基础设施"]⟩
theorem rule_e1a445aef35f_13 (e : Evidence) :
    confirmed check_e1a445aef35f_13 e = true ↔ e.sameCase = true ∧ e.common check_e1a445aef35f_13.head = .yes ∧
      (∃ s ∈ check_e1a445aef35f_13.items, matched check_e1a445aef35f_13 e s = true) ∧
      (requiresAll check_e1a445aef35f_13.mode = true → ∀ s ∈ check_e1a445aef35f_13.items, accounted check_e1a445aef35f_13 e s = true) :=
  confirmed_iff check_e1a445aef35f_13 e
set_option maxRecDepth 4096 in
example : tests check_e1a445aef35f_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第六十条（节选）　对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市综合管理主管部门按照下列规定予以处理：（一）责令停止建设，拒不停止建设的，依法查封施工现场；（二）尚可采取改正措施消除对规划实施影响的，责令限期改正；对按期改正的处建设工程造价百分之五的罚款，对逾期不改正的处建设工程造价百分之十的罚款；（三）无法采取改正措施消除对规划实施影响的，责令限期拆除，逾期不拆除的，依法强制拆除。
连续编号分项核对·列举事项的分项归属
-/
def check_052e8e0f0cf3_60 : Rule :=
  ⟨"对未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市综合管理主管部门按照下列规定予以处理：", .candidate, ["责令停止建设，拒不停止建设的，依法查封施工现场", "尚可采取改正措施消除对规划实施影响的，责令限期改正；对按期改正的处建设工程造价百分之五的罚款，对逾期不改正的处建设工程造价百分之十的罚款", "无法采取改正措施消除对规划实施影响的，责令限期拆除，逾期不拆除的，依法强制拆除"]⟩
theorem rule_052e8e0f0cf3_60 (e : Evidence) :
    confirmed check_052e8e0f0cf3_60 e = true ↔ e.sameCase = true ∧ e.common check_052e8e0f0cf3_60.head = .yes ∧
      (∃ s ∈ check_052e8e0f0cf3_60.items, matched check_052e8e0f0cf3_60 e s = true) ∧
      (requiresAll check_052e8e0f0cf3_60.mode = true → ∀ s ∈ check_052e8e0f0cf3_60.items, accounted check_052e8e0f0cf3_60 e s = true) :=
  confirmed_iff check_052e8e0f0cf3_60 e
set_option maxRecDepth 4096 in
example : tests check_052e8e0f0cf3_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十一条（节选）　规划主管部门应当会同绿化主管部门，根据国土空间规划和城市绿地系统规划的要求，在编制控制性详细规划时对下列区域划定城市绿线并及时公布：（一）公园绿地、防护绿地、广场用地；（二）山体和江河、湖泊、水库蓝线以外的周边生态控制区域；（三）风景名胜区等对城市生态环境质量、居民休闲生活和生物多样性保护有直接影响的绿地。
连续编号分项核对·列举事项的分项归属
-/
def check_141d63126827_11 : Rule :=
  ⟨"规划主管部门应当会同绿化主管部门，根据国土空间规划和城市绿地系统规划的要求，在编制控制性详细规划时对下列区域划定城市绿线并及时公布：", .candidate, ["公园绿地、防护绿地、广场用地", "山体和江河、湖泊、水库蓝线以外的周边生态控制区域", "风景名胜区等对城市生态环境质量、居民休闲生活和生物多样性保护有直接影响的绿地"]⟩
theorem rule_141d63126827_11 (e : Evidence) :
    confirmed check_141d63126827_11 e = true ↔ e.sameCase = true ∧ e.common check_141d63126827_11.head = .yes ∧
      (∃ s ∈ check_141d63126827_11.items, matched check_141d63126827_11 e s = true) ∧
      (requiresAll check_141d63126827_11.mode = true → ∀ s ∈ check_141d63126827_11.items, accounted check_141d63126827_11 e s = true) :=
  confirmed_iff check_141d63126827_11 e
set_option maxRecDepth 4096 in
example : tests check_141d63126827_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十二条（节选）　下列区域划为生态底线区：（一）饮用水水源一级、二级保护区，风景名胜区核心景区，自然保护区，森林公园，郊野公园；（二）河流、湖泊、水库、湿地、重要的城市明渠及其保护范围；（三）山体及其保护范围；（四）永久性绿地、生态绿楔核心区；（五）高速公路、快速路、铁路以及重大市政公用设施的防护绿地；（六）其他为维护生态系统完整性，需要进行严格保护的农田、林地、绿地、生态廊道、城市公园等区域。
连续编号分项核对·列举事项的分项归属
-/
def check_2d0221cc7fc0_12 : Rule :=
  ⟨"下列区域划为生态底线区：", .candidate, ["饮用水水源一级、二级保护区，风景名胜区核心景区，自然保护区，森林公园，郊野公园", "河流、湖泊、水库、湿地、重要的城市明渠及其保护范围", "山体及其保护范围", "永久性绿地、生态绿楔核心区", "高速公路、快速路、铁路以及重大市政公用设施的防护绿地", "其他为维护生态系统完整性，需要进行严格保护的农田、林地、绿地、生态廊道、城市公园等区域"]⟩
theorem rule_2d0221cc7fc0_12 (e : Evidence) :
    confirmed check_2d0221cc7fc0_12 e = true ↔ e.sameCase = true ∧ e.common check_2d0221cc7fc0_12.head = .yes ∧
      (∃ s ∈ check_2d0221cc7fc0_12.items, matched check_2d0221cc7fc0_12 e s = true) ∧
      (requiresAll check_2d0221cc7fc0_12.mode = true → ∀ s ∈ check_2d0221cc7fc0_12.items, accounted check_2d0221cc7fc0_12 e s = true) :=
  confirmed_iff check_2d0221cc7fc0_12 e
set_option maxRecDepth 4096 in
example : tests check_2d0221cc7fc0_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十八条（节选）　生态底线区内除下列确需建设的项目外，不得建设其他项目：（一）以生态保护、景观绿化为主的公园及其必要的配套设施，自然保护区、风景名胜区内必要的配套设施；（二）符合规划要求的农业生产和农村生活、服务设施，乡村旅游设施；（三）对区域具有系统性影响的道路交通设施和市政公用设施；（四）生态修复、应急抢险救灾设施；（五）国家标准对项目选址有特殊要求的建设项目。
连续编号分项核对·列举禁令的行为命中
-/
def check_2d0221cc7fc0_18 : Rule :=
  ⟨"生态底线区内除下列确需建设的项目外，不得建设其他项目：", .prohibited, ["以生态保护、景观绿化为主的公园及其必要的配套设施，自然保护区、风景名胜区内必要的配套设施", "符合规划要求的农业生产和农村生活、服务设施，乡村旅游设施", "对区域具有系统性影响的道路交通设施和市政公用设施", "生态修复、应急抢险救灾设施", "国家标准对项目选址有特殊要求的建设项目"]⟩
theorem rule_2d0221cc7fc0_18 (e : Evidence) :
    confirmed check_2d0221cc7fc0_18 e = true ↔ e.sameCase = true ∧ e.common check_2d0221cc7fc0_18.head = .yes ∧
      (∃ s ∈ check_2d0221cc7fc0_18.items, matched check_2d0221cc7fc0_18 e s = true) ∧
      (requiresAll check_2d0221cc7fc0_18.mode = true → ∀ s ∈ check_2d0221cc7fc0_18.items, accounted check_2d0221cc7fc0_18 e s = true) :=
  confirmed_iff check_2d0221cc7fc0_18 e
set_option maxRecDepth 4096 in
example : tests check_2d0221cc7fc0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十九条（节选）　生态发展区内除下列确需建设的项目外，不得建设其他项目：（一）本条例第十八条所列项目；（二）生态型休闲度假项目；（三）必要的公益性服务设施；（四）其他与生态保护不相抵触的项目。
连续编号分项核对·列举禁令的行为命中
-/
def check_2d0221cc7fc0_19 : Rule :=
  ⟨"生态发展区内除下列确需建设的项目外，不得建设其他项目：", .prohibited, ["本条例第十八条所列项目", "生态型休闲度假项目", "必要的公益性服务设施", "其他与生态保护不相抵触的项目"]⟩
theorem rule_2d0221cc7fc0_19 (e : Evidence) :
    confirmed check_2d0221cc7fc0_19 e = true ↔ e.sameCase = true ∧ e.common check_2d0221cc7fc0_19.head = .yes ∧
      (∃ s ∈ check_2d0221cc7fc0_19.items, matched check_2d0221cc7fc0_19 e s = true) ∧
      (requiresAll check_2d0221cc7fc0_19.mode = true → ∀ s ∈ check_2d0221cc7fc0_19.items, accounted check_2d0221cc7fc0_19 e s = true) :=
  confirmed_iff check_2d0221cc7fc0_19 e
set_option maxRecDepth 4096 in
example : tests check_2d0221cc7fc0_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十四条（节选）　侵犯残疾人人身权或者其他合法权益的，按照下列规定处理：（一）情节轻微，有工作单位的，由所在单位给予批评教育或者给予处分；无工作单位的，由其居住地的乡镇人民政府或者街道办事处处理；（二）造成经济损失的，依法赔偿；（三）违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚；（四）构成犯罪的，依法追究刑事责任。
连续编号分项核对·列举事项的分项归属
-/
def check_088f7da97324_44 : Rule :=
  ⟨"侵犯残疾人人身权或者其他合法权益的，按照下列规定处理：", .candidate, ["情节轻微，有工作单位的，由所在单位给予批评教育或者给予处分；无工作单位的，由其居住地的乡镇人民政府或者街道办事处处理", "造成经济损失的，依法赔偿", "违反《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚", "构成犯罪的，依法追究刑事责任"]⟩
theorem rule_088f7da97324_44 (e : Evidence) :
    confirmed check_088f7da97324_44 e = true ↔ e.sameCase = true ∧ e.common check_088f7da97324_44.head = .yes ∧
      (∃ s ∈ check_088f7da97324_44.items, matched check_088f7da97324_44 e s = true) ∧
      (requiresAll check_088f7da97324_44.mode = true → ∀ s ∈ check_088f7da97324_44.items, accounted check_088f7da97324_44 e s = true) :=
  confirmed_iff check_088f7da97324_44 e
set_option maxRecDepth 4096 in
example : tests check_088f7da97324_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十三条（节选）　发生造成人员伤亡的交通事故后当事人未立即停车，未保护现场，或者有条件报案而不及时报案，导致事故基本事实无法查清的，公安交管部门按照下列规定认定当事人责任：（一）一方当事人有上述行为的，承担全部责任；（二）各方当事人均有上述行为的，承担同等责任；但机动车与非机动车发生交通事故的，由机动车一方承担事故的主要责任；车辆与行人发生交通事故的，由车辆一方承担事故的全部责任。
连续编号分项核对·列举事项的分项归属
-/
def check_d0d85bf6baa2_53 : Rule :=
  ⟨"发生造成人员伤亡的交通事故后当事人未立即停车，未保护现场，或者有条件报案而不及时报案，导致事故基本事实无法查清的，公安交管部门按照下列规定认定当事人责任：", .candidate, ["一方当事人有上述行为的，承担全部责任", "各方当事人均有上述行为的，承担同等责任；但机动车与非机动车发生交通事故的，由机动车一方承担事故的主要责任；车辆与行人发生交通事故的，由车辆一方承担事故的全部责任"]⟩
theorem rule_d0d85bf6baa2_53 (e : Evidence) :
    confirmed check_d0d85bf6baa2_53 e = true ↔ e.sameCase = true ∧ e.common check_d0d85bf6baa2_53.head = .yes ∧
      (∃ s ∈ check_d0d85bf6baa2_53.items, matched check_d0d85bf6baa2_53 e s = true) ∧
      (requiresAll check_d0d85bf6baa2_53.mode = true → ∀ s ∈ check_d0d85bf6baa2_53.items, accounted check_d0d85bf6baa2_53 e s = true) :=
  confirmed_iff check_d0d85bf6baa2_53 e
set_option maxRecDepth 4096 in
example : tests check_d0d85bf6baa2_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第六十六条（节选）　驾驶机动车发生交通事故致人重伤，尚不构成犯罪的，由公安交管部门按照下列规定处罚：（一）负有事故次要责任的，暂扣二个月机动车驾驶证；（二）负有事故同等责任的，暂扣三个月机动车驾驶证；（三）负有事故全部责任或者主要责任的，暂扣六个月机动车驾驶证。
连续编号分项核对·列举事项的分项归属
-/
def check_d0d85bf6baa2_66 : Rule :=
  ⟨"驾驶机动车发生交通事故致人重伤，尚不构成犯罪的，由公安交管部门按照下列规定处罚：", .candidate, ["负有事故次要责任的，暂扣二个月机动车驾驶证", "负有事故同等责任的，暂扣三个月机动车驾驶证", "负有事故全部责任或者主要责任的，暂扣六个月机动车驾驶证"]⟩
theorem rule_d0d85bf6baa2_66 (e : Evidence) :
    confirmed check_d0d85bf6baa2_66 e = true ↔ e.sameCase = true ∧ e.common check_d0d85bf6baa2_66.head = .yes ∧
      (∃ s ∈ check_d0d85bf6baa2_66.items, matched check_d0d85bf6baa2_66 e s = true) ∧
      (requiresAll check_d0d85bf6baa2_66.mode = true → ∀ s ∈ check_d0d85bf6baa2_66.items, accounted check_d0d85bf6baa2_66 e s = true) :=
  confirmed_iff check_d0d85bf6baa2_66 e
set_option maxRecDepth 4096 in
example : tests check_d0d85bf6baa2_66 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第六十七条（节选）　驾驶机动车发生交通事故致人死亡，尚不构成犯罪的，由公安交管部门按照下列规定处罚：（一）负有事故次要责任的，暂扣三个月机动车驾驶证；（二）负有事故同等责任的，暂扣六个月机动车驾驶证。
连续编号分项核对·列举事项的分项归属
-/
def check_d0d85bf6baa2_67 : Rule :=
  ⟨"驾驶机动车发生交通事故致人死亡，尚不构成犯罪的，由公安交管部门按照下列规定处罚：", .candidate, ["负有事故次要责任的，暂扣三个月机动车驾驶证", "负有事故同等责任的，暂扣六个月机动车驾驶证"]⟩
theorem rule_d0d85bf6baa2_67 (e : Evidence) :
    confirmed check_d0d85bf6baa2_67 e = true ↔ e.sameCase = true ∧ e.common check_d0d85bf6baa2_67.head = .yes ∧
      (∃ s ∈ check_d0d85bf6baa2_67.items, matched check_d0d85bf6baa2_67 e s = true) ∧
      (requiresAll check_d0d85bf6baa2_67.mode = true → ∀ s ∈ check_d0d85bf6baa2_67.items, accounted check_d0d85bf6baa2_67 e s = true) :=
  confirmed_iff check_d0d85bf6baa2_67 e
set_option maxRecDepth 4096 in
example : tests check_d0d85bf6baa2_67 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第六十条（节选）　本条例中下列用语的含义：（一）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋；（二）承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件；（三）建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙及组合幕墙；（四）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定；（五）村民自建房屋，是指农村居民利用宅基地自行建造的房屋；（六）规划线，是指城乡规划确定的红线（道路边界控制线）、绿线（绿地范围控制线）、蓝线（水体保护控制线）、黄线（基础设施用地控制线）、紫线（文物、历史建筑和历史文化风貌街区保护线）。
连续编号分项核对·列举事项的分项归属
-/
def check_de65460be91e_60 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋", "承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件", "建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙及组合幕墙", "房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定", "村民自建房屋，是指农村居民利用宅基地自行建造的房屋", "规划线，是指城乡规划确定的红线（道路边界控制线）、绿线（绿地范围控制线）、蓝线（水体保护控制线）、黄线（基础设施用地控制线）、紫线（文物、历史建筑和历史文化风貌街区保护线）"]⟩
theorem rule_de65460be91e_60 (e : Evidence) :
    confirmed check_de65460be91e_60 e = true ↔ e.sameCase = true ∧ e.common check_de65460be91e_60.head = .yes ∧
      (∃ s ∈ check_de65460be91e_60.items, matched check_de65460be91e_60 e s = true) ∧
      (requiresAll check_de65460be91e_60.mode = true → ∀ s ∈ check_de65460be91e_60.items, accounted check_de65460be91e_60 e s = true) :=
  confirmed_iff check_de65460be91e_60 e
set_option maxRecDepth 4096 in
example : tests check_de65460be91e_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十三条（节选）　对政府投资项目主要审计下列内容：（一）履行基本建设程序情况，包括是否按照规定程序办理了立项、用地、规划、施工、环保、消防等行政审批手续；（二）投资控制和资金使用情况，包括建设规模和标准是否符合概算，概算调整是否办理了审批手续，资金是否按照规定及时拨付，拨付手续是否完备等；（三）项目建设管理情况，包括内部控制制度是否规范、健全，是否按照项目法人责任制、招标投标制、工程监理制、合同管理制的要求开展项目建设管理等；（四）有关投资政策落实和规划实施情况，包括项目是否符合国家投资政策，是否按照规划审批的内容和条件组织建设等；（五）工程质量情况，包括工程质量是否符合国家相关规范标准，人员配置、安全措施是否完善，检验检测设备是否齐全，检验检测程序是否到位，验收程序是否符合要求等；（六）设备、物资和材料采购情况，包括采购的价格、规格、型号、数量是否与合同要求一致，购买设备、物资和材料的价格是否合理等；（七）土地利用和征收情况，包括土地利用是否符合土地管理法律法规的规定，土地和房屋征收是否按照有关法律法规的规定执行等；（八）环境保护情况，包括是否按照规定进行环境影响评价，环境保护设施与主体工程建设是否同步和有效等；（九）工程造价情况，包括合同计价条款、项目进度款支付和办理结算是否符合工程计量、计价法律法规，工程款计量计价的依据是否真实、充分等；（十）投资绩效情况以及其他需要重点审计的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d6ecd238b10b_13 : Rule :=
  ⟨"对政府投资项目主要审计下列内容：", .candidate, ["履行基本建设程序情况，包括是否按照规定程序办理了立项、用地、规划、施工、环保、消防等行政审批手续", "投资控制和资金使用情况，包括建设规模和标准是否符合概算，概算调整是否办理了审批手续，资金是否按照规定及时拨付，拨付手续是否完备等", "项目建设管理情况，包括内部控制制度是否规范、健全，是否按照项目法人责任制、招标投标制、工程监理制、合同管理制的要求开展项目建设管理等", "有关投资政策落实和规划实施情况，包括项目是否符合国家投资政策，是否按照规划审批的内容和条件组织建设等", "工程质量情况，包括工程质量是否符合国家相关规范标准，人员配置、安全措施是否完善，检验检测设备是否齐全，检验检测程序是否到位，验收程序是否符合要求等", "设备、物资和材料采购情况，包括采购的价格、规格、型号、数量是否与合同要求一致，购买设备、物资和材料的价格是否合理等", "土地利用和征收情况，包括土地利用是否符合土地管理法律法规的规定，土地和房屋征收是否按照有关法律法规的规定执行等", "环境保护情况，包括是否按照规定进行环境影响评价，环境保护设施与主体工程建设是否同步和有效等", "工程造价情况，包括合同计价条款、项目进度款支付和办理结算是否符合工程计量、计价法律法规，工程款计量计价的依据是否真实、充分等", "投资绩效情况以及其他需要重点审计的事项"]⟩
theorem rule_d6ecd238b10b_13 (e : Evidence) :
    confirmed check_d6ecd238b10b_13 e = true ↔ e.sameCase = true ∧ e.common check_d6ecd238b10b_13.head = .yes ∧
      (∃ s ∈ check_d6ecd238b10b_13.items, matched check_d6ecd238b10b_13 e s = true) ∧
      (requiresAll check_d6ecd238b10b_13.mode = true → ∀ s ∈ check_d6ecd238b10b_13.items, accounted check_d6ecd238b10b_13 e s = true) :=
  confirmed_iff check_d6ecd238b10b_13 e
set_option maxRecDepth 4096 in
example : tests check_d6ecd238b10b_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第五十五条（节选）　本市加强对下列未成年人特殊群体的保护：（一）残疾未成年人；（二）外来务工人员随迁的未成年子女；（三）监护缺失的未成年人；（四）弃婴（儿）、被拐卖未成年人。
连续编号分项核对·列举事项的分项归属
-/
def check_486b456528a5_55 : Rule :=
  ⟨"本市加强对下列未成年人特殊群体的保护：", .candidate, ["残疾未成年人", "外来务工人员随迁的未成年子女", "监护缺失的未成年人", "弃婴（儿）、被拐卖未成年人"]⟩
theorem rule_486b456528a5_55 (e : Evidence) :
    confirmed check_486b456528a5_55 e = true ↔ e.sameCase = true ∧ e.common check_486b456528a5_55.head = .yes ∧
      (∃ s ∈ check_486b456528a5_55.items, matched check_486b456528a5_55 e s = true) ∧
      (requiresAll check_486b456528a5_55.mode = true → ∀ s ∈ check_486b456528a5_55.items, accounted check_486b456528a5_55 e s = true) :=
  confirmed_iff check_486b456528a5_55 e
set_option maxRecDepth 4096 in
example : tests check_486b456528a5_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第二十二条（节选）　单位和个人利用档案馆的档案，应遵守下列规定：（一）不得泄露应保密的档案内容，维护国家安全、公共利益和他人的合法权益；（二）不得涂改、损毁、丢失、伪造档案；（三）未经档案馆批准，不得抄录、复制和公布档案；（四）法律、法规的其他有关规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_2b7db9dc2ddb_22 : Rule :=
  ⟨"单位和个人利用档案馆的档案，应遵守下列规定：", .duty, ["不得泄露应保密的档案内容，维护国家安全、公共利益和他人的合法权益", "不得涂改、损毁、丢失、伪造档案", "未经档案馆批准，不得抄录、复制和公布档案", "法律、法规的其他有关规定"]⟩
theorem rule_2b7db9dc2ddb_22 (e : Evidence) :
    confirmed check_2b7db9dc2ddb_22 e = true ↔ e.sameCase = true ∧ e.common check_2b7db9dc2ddb_22.head = .yes ∧
      (∃ s ∈ check_2b7db9dc2ddb_22.items, matched check_2b7db9dc2ddb_22 e s = true) ∧
      (requiresAll check_2b7db9dc2ddb_22.mode = true → ∀ s ∈ check_2b7db9dc2ddb_22.items, accounted check_2b7db9dc2ddb_22 e s = true) :=
  confirmed_iff check_2b7db9dc2ddb_22 e
set_option maxRecDepth 4096 in
example : tests check_2b7db9dc2ddb_22 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十条（节选）　符合本条例第八条、第九条规定条件的公民，可以就下列事项申请法律援助：（一）依法请求国家赔偿的；（二）请求给付赡养费、抚养费、扶养费的；（三）请求给予抚恤金、救济金、最低生活保障待遇的；（四）未成年人、老年人、妇女以及残疾人追索侵权赔偿的；（五）因劳动争议纠纷主张权利的；（六）主张因实施见义勇为行为或者为保护社会公共利益产生民事权益的；（七）其他确需法律援助的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f08b8d734dc0_10 : Rule :=
  ⟨"符合本条例第八条、第九条规定条件的公民，可以就下列事项申请法律援助：", .candidate, ["依法请求国家赔偿的", "请求给付赡养费、抚养费、扶养费的", "请求给予抚恤金、救济金、最低生活保障待遇的", "未成年人、老年人、妇女以及残疾人追索侵权赔偿的", "因劳动争议纠纷主张权利的", "主张因实施见义勇为行为或者为保护社会公共利益产生民事权益的", "其他确需法律援助的事项"]⟩
theorem rule_f08b8d734dc0_10 (e : Evidence) :
    confirmed check_f08b8d734dc0_10 e = true ↔ e.sameCase = true ∧ e.common check_f08b8d734dc0_10.head = .yes ∧
      (∃ s ∈ check_f08b8d734dc0_10.items, matched check_f08b8d734dc0_10 e s = true) ∧
      (requiresAll check_f08b8d734dc0_10.mode = true → ∀ s ∈ check_f08b8d734dc0_10.items, accounted check_f08b8d734dc0_10 e s = true) :=
  confirmed_iff check_f08b8d734dc0_10 e
set_option maxRecDepth 4096 in
example : tests check_f08b8d734dc0_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四条（节选）　负有知识产权促进和保护职责的部门（以下简称知识产权管理部门）按照下列职责分工，承担知识产权促进和保护工作：（一）知识产权主管部门负责知识产权促进和保护工作的统筹协调；（二）知识产权主管部门、市场监督管理部门按照职责分工，负责专利、商标、地理标志、商业秘密、集成电路布图设计等知识产权促进和保护工作；（三）著作权主管部门负责著作权促进和保护工作；（四）农业农村主管部门、林业主管部门按照职责分工负责植物新品种权促进和保护工作。
连续编号分项核对·列举事项的分项归属
-/
def check_be4e22bd5afe_4 : Rule :=
  ⟨"负有知识产权促进和保护职责的部门（以下简称知识产权管理部门）按照下列职责分工，承担知识产权促进和保护工作：", .candidate, ["知识产权主管部门负责知识产权促进和保护工作的统筹协调", "知识产权主管部门、市场监督管理部门按照职责分工，负责专利、商标、地理标志、商业秘密、集成电路布图设计等知识产权促进和保护工作", "著作权主管部门负责著作权促进和保护工作", "农业农村主管部门、林业主管部门按照职责分工负责植物新品种权促进和保护工作"]⟩
theorem rule_be4e22bd5afe_4 (e : Evidence) :
    confirmed check_be4e22bd5afe_4 e = true ↔ e.sameCase = true ∧ e.common check_be4e22bd5afe_4.head = .yes ∧
      (∃ s ∈ check_be4e22bd5afe_4.items, matched check_be4e22bd5afe_4 e s = true) ∧
      (requiresAll check_be4e22bd5afe_4.mode = true → ∀ s ∈ check_be4e22bd5afe_4.items, accounted check_be4e22bd5afe_4 e s = true) :=
  confirmed_iff check_be4e22bd5afe_4 e
set_option maxRecDepth 4096 in
example : tests check_be4e22bd5afe_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十二条（节选）　对见义勇为死亡人员及其家属，按照下列规定予以抚恤或者补助：（一）依法评定为烈士的，其家属按照《烈士褒扬条例》享受相关待遇；（二）未评定为烈士，属于因公牺牲情形的，按照《军人抚恤优待条例》有关规定予以抚恤；属于视同工伤情形的，按照国家有关规定享受一次性工亡补助金和遗属特别补助金；（三）不属于第一项、第二项所列情形的，按照国家有关规定发放一次性补助金。
连续编号分项核对·列举事项的分项归属
-/
def check_1de8a7f27c28_22 : Rule :=
  ⟨"对见义勇为死亡人员及其家属，按照下列规定予以抚恤或者补助：", .candidate, ["依法评定为烈士的，其家属按照《烈士褒扬条例》享受相关待遇", "未评定为烈士，属于因公牺牲情形的，按照《军人抚恤优待条例》有关规定予以抚恤；属于视同工伤情形的，按照国家有关规定享受一次性工亡补助金和遗属特别补助金", "不属于第一项、第二项所列情形的，按照国家有关规定发放一次性补助金"]⟩
theorem rule_1de8a7f27c28_22 (e : Evidence) :
    confirmed check_1de8a7f27c28_22 e = true ↔ e.sameCase = true ∧ e.common check_1de8a7f27c28_22.head = .yes ∧
      (∃ s ∈ check_1de8a7f27c28_22.items, matched check_1de8a7f27c28_22 e s = true) ∧
      (requiresAll check_1de8a7f27c28_22.mode = true → ∀ s ∈ check_1de8a7f27c28_22.items, accounted check_1de8a7f27c28_22 e s = true) :=
  confirmed_iff check_1de8a7f27c28_22 e
set_option maxRecDepth 4096 in
example : tests check_1de8a7f27c28_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第三十一条（节选）　见义勇为资金用于下列事项：（一）奖励、慰问见义勇为人员；（二）见义勇为人员的生活困难补助；（三）见义勇为人员的医疗、康复费用补贴；（四）见义勇为人员伤残鉴定费用；（五）奖励和保护的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_1de8a7f27c28_31 : Rule :=
  ⟨"见义勇为资金用于下列事项：", .candidate, ["奖励、慰问见义勇为人员", "见义勇为人员的生活困难补助", "见义勇为人员的医疗、康复费用补贴", "见义勇为人员伤残鉴定费用", "奖励和保护的其他费用"]⟩
theorem rule_1de8a7f27c28_31 (e : Evidence) :
    confirmed check_1de8a7f27c28_31 e = true ↔ e.sameCase = true ∧ e.common check_1de8a7f27c28_31.head = .yes ∧
      (∃ s ∈ check_1de8a7f27c28_31.items, matched check_1de8a7f27c28_31 e s = true) ∧
      (requiresAll check_1de8a7f27c28_31.mode = true → ∀ s ∈ check_1de8a7f27c28_31.items, accounted check_1de8a7f27c28_31 e s = true) :=
  confirmed_iff check_1de8a7f27c28_31 e
set_option maxRecDepth 4096 in
example : tests check_1de8a7f27c28_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第五条（节选）　检察机关在预防职务犯罪工作中采取下列方式开展预防工作：（一）督促、协助有关单位开展预防职务犯罪的宣传、教育和咨询活动，指导建立社会性预防职务犯罪工作网络；（二）调查分析职务犯罪发生的特点、规律及其原因，研究制定预防职务犯罪的对策和措施；（三）在职务犯罪发案率高的行业和领域，会同有关单位开展预防职务犯罪工作；（四）对重点项目开展专项预防工作；（五）指导、监督、检查预防职务犯罪工作；（六）其他预防职务犯罪职责。
连续编号分项核对·列举事项的分项归属
-/
def check_2017ff9a155f_5 : Rule :=
  ⟨"检察机关在预防职务犯罪工作中采取下列方式开展预防工作：", .candidate, ["督促、协助有关单位开展预防职务犯罪的宣传、教育和咨询活动，指导建立社会性预防职务犯罪工作网络", "调查分析职务犯罪发生的特点、规律及其原因，研究制定预防职务犯罪的对策和措施", "在职务犯罪发案率高的行业和领域，会同有关单位开展预防职务犯罪工作", "对重点项目开展专项预防工作", "指导、监督、检查预防职务犯罪工作", "其他预防职务犯罪职责"]⟩
theorem rule_2017ff9a155f_5 (e : Evidence) :
    confirmed check_2017ff9a155f_5 e = true ↔ e.sameCase = true ∧ e.common check_2017ff9a155f_5.head = .yes ∧
      (∃ s ∈ check_2017ff9a155f_5.items, matched check_2017ff9a155f_5 e s = true) ∧
      (requiresAll check_2017ff9a155f_5.mode = true → ∀ s ∈ check_2017ff9a155f_5.items, accounted check_2017ff9a155f_5 e s = true) :=
  confirmed_iff check_2017ff9a155f_5 e
set_option maxRecDepth 4096 in
example : tests check_2017ff9a155f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十九条（节选）　开发区的企业和机构经批准进口下列货物，免征关税、增值税和消费税：（一）建设开发区基础设施所需的机器、设备和其他基建物资；（二）开发区企业自用的建筑材料、生产和管理设备、生产用燃料，合理数量的生产用车辆、交通工具、办公用品及上述机器设备、车辆所需进口的维修零配件；（三）设在开发区的机构自用的数量合理的建筑材料、交通工具、办公用品、管理设备；（四）开发区企业专为生产出口产品所实际耗用的原材料、零配件、元器件，包装物料，旅游、饮食业营业用的餐料，利用外资养殖出口产品所需的饲料；（五）开发区举办教育中心所需进口的电化教育设备，区内企业综合管理所需进口的设备，以及生产配套用的空调设备。
连续编号分项核对·列举事项的分项归属
-/
def check_159c8e3f5e67_29 : Rule :=
  ⟨"开发区的企业和机构经批准进口下列货物，免征关税、增值税和消费税：", .candidate, ["建设开发区基础设施所需的机器、设备和其他基建物资", "开发区企业自用的建筑材料、生产和管理设备、生产用燃料，合理数量的生产用车辆、交通工具、办公用品及上述机器设备、车辆所需进口的维修零配件", "设在开发区的机构自用的数量合理的建筑材料、交通工具、办公用品、管理设备", "开发区企业专为生产出口产品所实际耗用的原材料、零配件、元器件，包装物料，旅游、饮食业营业用的餐料，利用外资养殖出口产品所需的饲料", "开发区举办教育中心所需进口的电化教育设备，区内企业综合管理所需进口的设备，以及生产配套用的空调设备"]⟩
theorem rule_159c8e3f5e67_29 (e : Evidence) :
    confirmed check_159c8e3f5e67_29 e = true ↔ e.sameCase = true ∧ e.common check_159c8e3f5e67_29.head = .yes ∧
      (∃ s ∈ check_159c8e3f5e67_29.items, matched check_159c8e3f5e67_29 e s = true) ∧
      (requiresAll check_159c8e3f5e67_29.mode = true → ∀ s ∈ check_159c8e3f5e67_29.items, accounted check_159c8e3f5e67_29 e s = true) :=
  confirmed_iff check_159c8e3f5e67_29 e
set_option maxRecDepth 4096 in
example : tests check_159c8e3f5e67_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
