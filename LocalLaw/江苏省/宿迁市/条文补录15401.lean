import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十五条（节选）　行政检查主体及其工作人员进行涉企行政检查时，禁止实施以下行为：（一）以谋取利益为目的实施检查；（二）接受被检查企业提供的馈赠、宴请、报酬等经济利益或者接受其有偿服务；（三）强制企业承担检查费用或者接受指定中介机构提供的服务；（四）违法实施查封、扣押等行政强制措施，违反要求实施停产停业；（五）干扰企业正常生产经营活动，无正当理由要求法定代表人到场陪同检查；（六）实施非必要的专项检查，擅自调整已备案的检查频次上限，以考核指标摊派检查任务；（七）以调研、督导、帮扶等名义变相实施检查，干预企业自主经营；（八）泄露在检查过程中获知的商业秘密或者其他应当保密的信息；（九）法律、法规禁止实施的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_a7fbb1ecba24_15 : Rule :=
  ⟨"行政检查主体及其工作人员进行涉企行政检查时，禁止实施以下行为：", .prohibited, ["以谋取利益为目的实施检查", "接受被检查企业提供的馈赠、宴请、报酬等经济利益或者接受其有偿服务", "强制企业承担检查费用或者接受指定中介机构提供的服务", "违法实施查封、扣押等行政强制措施，违反要求实施停产停业", "干扰企业正常生产经营活动，无正当理由要求法定代表人到场陪同检查", "实施非必要的专项检查，擅自调整已备案的检查频次上限，以考核指标摊派检查任务", "以调研、督导、帮扶等名义变相实施检查，干预企业自主经营", "泄露在检查过程中获知的商业秘密或者其他应当保密的信息", "法律、法规禁止实施的其他行为"]⟩
theorem rule_a7fbb1ecba24_15 (e : Evidence) :
    confirmed check_a7fbb1ecba24_15 e = true ↔ e.sameCase = true ∧ e.common check_a7fbb1ecba24_15.head = .yes ∧
      (∃ s ∈ check_a7fbb1ecba24_15.items, matched check_a7fbb1ecba24_15 e s = true) ∧
      (requiresAll check_a7fbb1ecba24_15.mode = true → ∀ s ∈ check_a7fbb1ecba24_15.items, accounted check_a7fbb1ecba24_15 e s = true) :=
  confirmed_iff check_a7fbb1ecba24_15 e
set_option maxRecDepth 4096 in
example : tests check_a7fbb1ecba24_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十八条（节选）　企业有权拒绝下列检查：（一）未出示合法有效的检查通知书和行政执法证件的；（二）超出涉企行政检查事项清单的；（三）违反国家和省相关规定实施跨区域检查的；（四）未按照法律、法规规定的程序实施的。
连续编号分项核对·列举事项的分项归属
-/
def check_a7fbb1ecba24_18 : Rule :=
  ⟨"企业有权拒绝下列检查：", .candidate, ["未出示合法有效的检查通知书和行政执法证件的", "超出涉企行政检查事项清单的", "违反国家和省相关规定实施跨区域检查的", "未按照法律、法规规定的程序实施的"]⟩
theorem rule_a7fbb1ecba24_18 (e : Evidence) :
    confirmed check_a7fbb1ecba24_18 e = true ↔ e.sameCase = true ∧ e.common check_a7fbb1ecba24_18.head = .yes ∧
      (∃ s ∈ check_a7fbb1ecba24_18.items, matched check_a7fbb1ecba24_18 e s = true) ∧
      (requiresAll check_a7fbb1ecba24_18.mode = true → ∀ s ∈ check_a7fbb1ecba24_18.items, accounted check_a7fbb1ecba24_18 e s = true) :=
  confirmed_iff check_a7fbb1ecba24_18 e
set_option maxRecDepth 4096 in
example : tests check_a7fbb1ecba24_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第七十九条（节选）　业主违反本条例第六十四条第一款规定，给他人造成损失的，依法承担民事责任，并按照以下规定进行查处：（一）违反第一项、第二项规定的，由物业管理行政主管部门依法查处；（二）违反第三项至第十三项规定的，由城市管理、住房和城乡建设、生态环境等行政主管部门按照法律、法规相关规定依法查处；（三）违反第十四项规定的，由公安机关依法查处；（四）违反第十五项规定的，由消防救援机构依法查处。
连续编号分项核对·列举事项的分项归属
-/
def check_9df7081475d8_79 : Rule :=
  ⟨"业主违反本条例第六十四条第一款规定，给他人造成损失的，依法承担民事责任，并按照以下规定进行查处：", .candidate, ["违反第一项、第二项规定的，由物业管理行政主管部门依法查处", "违反第三项至第十三项规定的，由城市管理、住房和城乡建设、生态环境等行政主管部门按照法律、法规相关规定依法查处", "违反第十四项规定的，由公安机关依法查处", "违反第十五项规定的，由消防救援机构依法查处"]⟩
theorem rule_9df7081475d8_79 (e : Evidence) :
    confirmed check_9df7081475d8_79 e = true ↔ e.sameCase = true ∧ e.common check_9df7081475d8_79.head = .yes ∧
      (∃ s ∈ check_9df7081475d8_79.items, matched check_9df7081475d8_79 e s = true) ∧
      (requiresAll check_9df7081475d8_79.mode = true → ∀ s ∈ check_9df7081475d8_79.items, accounted check_9df7081475d8_79 e s = true) :=
  confirmed_iff check_9df7081475d8_79 e
set_option maxRecDepth 4096 in
example : tests check_9df7081475d8_79 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十四条（节选）　列入农村水体管护名录的水体，按照下列规定明确日常管护责任人：（一）位于机关、企业事业单位以及其他社会组织管理区域内的农村水体，由该单位负责；（二）农村集体经济组织所有的农村水体，由该组织负责。
连续编号分项核对·列举事项的分项归属
-/
def check_29418b13b1a1_14 : Rule :=
  ⟨"列入农村水体管护名录的水体，按照下列规定明确日常管护责任人：", .candidate, ["位于机关、企业事业单位以及其他社会组织管理区域内的农村水体，由该单位负责", "农村集体经济组织所有的农村水体，由该组织负责"]⟩
theorem rule_29418b13b1a1_14 (e : Evidence) :
    confirmed check_29418b13b1a1_14 e = true ↔ e.sameCase = true ∧ e.common check_29418b13b1a1_14.head = .yes ∧
      (∃ s ∈ check_29418b13b1a1_14.items, matched check_29418b13b1a1_14 e s = true) ∧
      (requiresAll check_29418b13b1a1_14.mode = true → ∀ s ∈ check_29418b13b1a1_14.items, accounted check_29418b13b1a1_14 e s = true) :=
  confirmed_iff check_29418b13b1a1_14 e
set_option maxRecDepth 4096 in
example : tests check_29418b13b1a1_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十九条（节选）　农贸市场开办者应当履行下列市容环卫和病媒生物预防控制责任：（一）按照国家、省有关规定和标准，履行市容环卫责任，及时清除场内污水、垃圾和废弃物，督促场内经营者保持场内环境整洁卫生；（二）按照国家和省相关要求设置生活垃圾分类收集设施设备，督促场内经营者分类投放垃圾；（三）劝阻、制止农贸市场内超出摊位、商铺范围经营以及乱搭乱建等损害市容和环境卫生的行为；（四）落实病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，将病媒生物密度控制在国家规定的范围内；（五）法律、法规规定的其他市容环卫和病媒生物预防控制责任。
连续编号分项核对·逐项要求的履行记录
-/
def check_713f456be461_19 : Rule :=
  ⟨"农贸市场开办者应当履行下列市容环卫和病媒生物预防控制责任：", .duty, ["按照国家、省有关规定和标准，履行市容环卫责任，及时清除场内污水、垃圾和废弃物，督促场内经营者保持场内环境整洁卫生", "按照国家和省相关要求设置生活垃圾分类收集设施设备，督促场内经营者分类投放垃圾", "劝阻、制止农贸市场内超出摊位、商铺范围经营以及乱搭乱建等损害市容和环境卫生的行为", "落实病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，将病媒生物密度控制在国家规定的范围内", "法律、法规规定的其他市容环卫和病媒生物预防控制责任"]⟩
theorem rule_713f456be461_19 (e : Evidence) :
    confirmed check_713f456be461_19 e = true ↔ e.sameCase = true ∧ e.common check_713f456be461_19.head = .yes ∧
      (∃ s ∈ check_713f456be461_19.items, matched check_713f456be461_19 e s = true) ∧
      (requiresAll check_713f456be461_19.mode = true → ∀ s ∈ check_713f456be461_19.items, accounted check_713f456be461_19 e s = true) :=
  confirmed_iff check_713f456be461_19 e
set_option maxRecDepth 4096 in
example : tests check_713f456be461_19 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第十二条（节选）　城市快速路禁止行人以及下列车辆通行：（一）非机动车；（二）摩托车、残疾人专用车、拖拉机、低速载货汽车、三轮汽车；（三）履带车、牵引车、专项作业车、轮式专用机械车、拖挂施工机具的车辆；（四）悬挂试车号牌、教练车号牌的车辆；（五）设计最高时速低于七十公里的车辆；（六）法律、法规和交通标志禁止通行的其他车辆。
连续编号分项核对·列举禁令的行为命中
-/
def check_e901fc46b3d8_12 : Rule :=
  ⟨"城市快速路禁止行人以及下列车辆通行：", .prohibited, ["非机动车", "摩托车、残疾人专用车、拖拉机、低速载货汽车、三轮汽车", "履带车、牵引车、专项作业车、轮式专用机械车、拖挂施工机具的车辆", "悬挂试车号牌、教练车号牌的车辆", "设计最高时速低于七十公里的车辆", "法律、法规和交通标志禁止通行的其他车辆"]⟩
theorem rule_e901fc46b3d8_12 (e : Evidence) :
    confirmed check_e901fc46b3d8_12 e = true ↔ e.sameCase = true ∧ e.common check_e901fc46b3d8_12.head = .yes ∧
      (∃ s ∈ check_e901fc46b3d8_12.items, matched check_e901fc46b3d8_12 e s = true) ∧
      (requiresAll check_e901fc46b3d8_12.mode = true → ∀ s ∈ check_e901fc46b3d8_12.items, accounted check_e901fc46b3d8_12 e s = true) :=
  confirmed_iff check_e901fc46b3d8_12 e
set_option maxRecDepth 4096 in
example : tests check_e901fc46b3d8_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十条（节选）　下列区域应当划定城市绿线：（一）按照规划已建成的、在建的和预留的城市公园绿地、防护绿地、道路绿地、生产绿地；（二）城市规划区内的风景名胜区、森林、湿地、散生植被、古树名木保护范围等；（三）其他对城市生态和景观产生积极作用的绿地。
连续编号分项核对·列举事项的分项归属
-/
def check_bd5ad874cf01_10 : Rule :=
  ⟨"下列区域应当划定城市绿线：", .candidate, ["按照规划已建成的、在建的和预留的城市公园绿地、防护绿地、道路绿地、生产绿地", "城市规划区内的风景名胜区、森林、湿地、散生植被、古树名木保护范围等", "其他对城市生态和景观产生积极作用的绿地"]⟩
theorem rule_bd5ad874cf01_10 (e : Evidence) :
    confirmed check_bd5ad874cf01_10 e = true ↔ e.sameCase = true ∧ e.common check_bd5ad874cf01_10.head = .yes ∧
      (∃ s ∈ check_bd5ad874cf01_10.items, matched check_bd5ad874cf01_10 e s = true) ∧
      (requiresAll check_bd5ad874cf01_10.mode = true → ∀ s ∈ check_bd5ad874cf01_10.items, accounted check_bd5ad874cf01_10 e s = true) :=
  confirmed_iff check_bd5ad874cf01_10 e
set_option maxRecDepth 4096 in
example : tests check_bd5ad874cf01_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十八条（节选）　文化广电和旅游（文物）部门应当会同有关部门全面调查大运河沿线非物质文化遗产资源，并根据非物质文化遗产的属性、特点以及存续状况，分别采取下列方式予以保护：（一）对骆马湖、洪泽湖渔文化等非物质文化遗产资源集中、文化生态保存完整的区域，实施区域性整体保护；（二）对水晶楂糕制作技艺、丁庄大菜制作技艺等存续状况较好、具有市场潜力和发展优势的非物质文化遗产项目，实施生产性保护；（三）对蔡集手抄草纸技艺、黄墩湖腊豆制作技艺，淮红戏、童子戏等传统戏剧，工鼓锣传统曲艺等濒危项目，实施抢救性保护。
连续编号分项核对·列举事项的分项归属
-/
def check_d5a0f0e57234_18 : Rule :=
  ⟨"文化广电和旅游（文物）部门应当会同有关部门全面调查大运河沿线非物质文化遗产资源，并根据非物质文化遗产的属性、特点以及存续状况，分别采取下列方式予以保护：", .candidate, ["对骆马湖、洪泽湖渔文化等非物质文化遗产资源集中、文化生态保存完整的区域，实施区域性整体保护", "对水晶楂糕制作技艺、丁庄大菜制作技艺等存续状况较好、具有市场潜力和发展优势的非物质文化遗产项目，实施生产性保护", "对蔡集手抄草纸技艺、黄墩湖腊豆制作技艺，淮红戏、童子戏等传统戏剧，工鼓锣传统曲艺等濒危项目，实施抢救性保护"]⟩
theorem rule_d5a0f0e57234_18 (e : Evidence) :
    confirmed check_d5a0f0e57234_18 e = true ↔ e.sameCase = true ∧ e.common check_d5a0f0e57234_18.head = .yes ∧
      (∃ s ∈ check_d5a0f0e57234_18.items, matched check_d5a0f0e57234_18 e s = true) ∧
      (requiresAll check_d5a0f0e57234_18.mode = true → ∀ s ∈ check_d5a0f0e57234_18.items, accounted check_d5a0f0e57234_18 e s = true) :=
  confirmed_iff check_d5a0f0e57234_18 e
set_option maxRecDepth 4096 in
example : tests check_d5a0f0e57234_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十九条（节选）　新兴行业、领域的安全生产监督管理职责按照下列规定执行：（一）外卖平台的安全监管，由市场监督管理部门牵头负责，商务、公安、交通运输部门配合；（二）网约车、网络货运经营等交通运输平台的安全监管，由交通运输部门牵头负责，公安机关配合；（三）电竞酒店的安全监管，由公安机关牵头负责，文旅部门和消防救援机构配合；（四）旅游民宿的安全监管，由文旅部门牵头负责，公安机关和消防救援机构配合；（五）剧本娱乐经营场所的安全监管，由文旅部门牵头负责，公安、住房城乡建设、市场监督管理部门和消防救援机构配合。
连续编号分项核对·列举事项的分项归属
-/
def check_e7605cb52c4c_39 : Rule :=
  ⟨"新兴行业、领域的安全生产监督管理职责按照下列规定执行：", .candidate, ["外卖平台的安全监管，由市场监督管理部门牵头负责，商务、公安、交通运输部门配合", "网约车、网络货运经营等交通运输平台的安全监管，由交通运输部门牵头负责，公安机关配合", "电竞酒店的安全监管，由公安机关牵头负责，文旅部门和消防救援机构配合", "旅游民宿的安全监管，由文旅部门牵头负责，公安机关和消防救援机构配合", "剧本娱乐经营场所的安全监管，由文旅部门牵头负责，公安、住房城乡建设、市场监督管理部门和消防救援机构配合"]⟩
theorem rule_e7605cb52c4c_39 (e : Evidence) :
    confirmed check_e7605cb52c4c_39 e = true ↔ e.sameCase = true ∧ e.common check_e7605cb52c4c_39.head = .yes ∧
      (∃ s ∈ check_e7605cb52c4c_39.items, matched check_e7605cb52c4c_39 e s = true) ∧
      (requiresAll check_e7605cb52c4c_39.mode = true → ∀ s ∈ check_e7605cb52c4c_39.items, accounted check_e7605cb52c4c_39 e s = true) :=
  confirmed_iff check_e7605cb52c4c_39 e
set_option maxRecDepth 4096 in
example : tests check_e7605cb52c4c_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）生产经营单位，是指从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体；（二）生产经营单位主要负责人，是指参与本单位经营管理的法定代表人和享有本单位生产经营最高管理权限的实际控制人；（三）生产经营单位安全生产管理人员，是指具体承担本单位日常安全生产管理工作的人员；（四）重大事故隐患，是指危害和整改难度较大，生产经营单位需要全部或者局部停止生产经营并经过一定时间治理方能排除，或者因外部因素影响致使自身难以排除的隐患。
连续编号分项核对·列举事项的分项归属
-/
def check_e7605cb52c4c_58 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["生产经营单位，是指从事生产或者经营活动的企业法人、不具备企业法人资格的合伙组织、个体工商户等生产经营主体", "生产经营单位主要负责人，是指参与本单位经营管理的法定代表人和享有本单位生产经营最高管理权限的实际控制人", "生产经营单位安全生产管理人员，是指具体承担本单位日常安全生产管理工作的人员", "重大事故隐患，是指危害和整改难度较大，生产经营单位需要全部或者局部停止生产经营并经过一定时间治理方能排除，或者因外部因素影响致使自身难以排除的隐患"]⟩
theorem rule_e7605cb52c4c_58 (e : Evidence) :
    confirmed check_e7605cb52c4c_58 e = true ↔ e.sameCase = true ∧ e.common check_e7605cb52c4c_58.head = .yes ∧
      (∃ s ∈ check_e7605cb52c4c_58.items, matched check_e7605cb52c4c_58 e s = true) ∧
      (requiresAll check_e7605cb52c4c_58.mode = true → ∀ s ∈ check_e7605cb52c4c_58.items, accounted check_e7605cb52c4c_58 e s = true) :=
  confirmed_iff check_e7605cb52c4c_58 e
set_option maxRecDepth 4096 in
example : tests check_e7605cb52c4c_58 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十五条（节选）　在酒产区地下水保护区内，禁止建设下列对地下水有危害或者潜在危害的企业、场地或者设施：（一）新建、扩建或者改建化工园区和化工项目、砂矿开采区、尾矿库、储灰场；（二）新建、扩建或者改建危险废物处置场、危险废物填埋场、垃圾填埋场或者焚烧场；（三）新建需要取水的地热能开发利用项目；（四）其他可能造成地下水污染的场地、设施。
连续编号分项核对·列举禁令的行为命中
-/
def check_ec398fad8ef5_25 : Rule :=
  ⟨"在酒产区地下水保护区内，禁止建设下列对地下水有危害或者潜在危害的企业、场地或者设施：", .prohibited, ["新建、扩建或者改建化工园区和化工项目、砂矿开采区、尾矿库、储灰场", "新建、扩建或者改建危险废物处置场、危险废物填埋场、垃圾填埋场或者焚烧场", "新建需要取水的地热能开发利用项目", "其他可能造成地下水污染的场地、设施"]⟩
theorem rule_ec398fad8ef5_25 (e : Evidence) :
    confirmed check_ec398fad8ef5_25 e = true ↔ e.sameCase = true ∧ e.common check_ec398fad8ef5_25.head = .yes ∧
      (∃ s ∈ check_ec398fad8ef5_25.items, matched check_ec398fad8ef5_25 e s = true) ∧
      (requiresAll check_ec398fad8ef5_25.mode = true → ∀ s ∈ check_ec398fad8ef5_25.items, accounted check_ec398fad8ef5_25 e s = true) :=
  confirmed_iff check_ec398fad8ef5_25 e
set_option maxRecDepth 4096 in
example : tests check_ec398fad8ef5_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第六条（节选）　公安机关按照国家和省相关规定依法履行下列消防工作职责：（一）查处职责范围内涉及消防安全的违法犯罪行为；（二）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；（三）法律、法规、规章规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f98c956b8467_6 : Rule :=
  ⟨"公安机关按照国家和省相关规定依法履行下列消防工作职责：", .role, ["查处职责范围内涉及消防安全的违法犯罪行为", "协助维护火灾现场秩序，保护现场，参与火灾事故调查处理", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_f98c956b8467_6 (e : Evidence) :
    confirmed check_f98c956b8467_6 e = true ↔ e.sameCase = true ∧ e.common check_f98c956b8467_6.head = .yes ∧
      (∃ s ∈ check_f98c956b8467_6.items, matched check_f98c956b8467_6 e s = true) ∧
      (requiresAll check_f98c956b8467_6.mode = true → ∀ s ∈ check_f98c956b8467_6.items, accounted check_f98c956b8467_6 e s = true) :=
  confirmed_iff check_f98c956b8467_6 e
set_option maxRecDepth 4096 in
example : tests check_f98c956b8467_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第十五条（节选）　纳入本市地方公共信用信息补充目录的失信信息应当限制在下列范围：（一）行政处罚、行政强制、行政裁决等行政行为中反映社会信用主体违法失信的信息；（二）在信用承诺中虚假承诺或者不履行承诺的信息；（三）提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息；（四）违反诚信执业相关规范造成不良影响的信息；（五）拒不履行生效法律文书确定义务的信息；（六）本市地方性法规规定的其他失信行为的信息。
连续编号分项核对·列举事项的分项归属
-/
def check_5079ded6f420_15 : Rule :=
  ⟨"纳入本市地方公共信用信息补充目录的失信信息应当限制在下列范围：", .candidate, ["行政处罚、行政强制、行政裁决等行政行为中反映社会信用主体违法失信的信息", "在信用承诺中虚假承诺或者不履行承诺的信息", "提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息", "违反诚信执业相关规范造成不良影响的信息", "拒不履行生效法律文书确定义务的信息", "本市地方性法规规定的其他失信行为的信息"]⟩
theorem rule_5079ded6f420_15 (e : Evidence) :
    confirmed check_5079ded6f420_15 e = true ↔ e.sameCase = true ∧ e.common check_5079ded6f420_15.head = .yes ∧
      (∃ s ∈ check_5079ded6f420_15.items, matched check_5079ded6f420_15 e s = true) ∧
      (requiresAll check_5079ded6f420_15.mode = true → ∀ s ∈ check_5079ded6f420_15.items, accounted check_5079ded6f420_15 e s = true) :=
  confirmed_iff check_5079ded6f420_15 e
set_option maxRecDepth 4096 in
example : tests check_5079ded6f420_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
