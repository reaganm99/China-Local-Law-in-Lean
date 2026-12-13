import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四条（节选）　自贸试验区各片区应当根据功能定位，科学规划、协同开放、合作联动，发展优势产业、实现优势互补、有特色的差异化发展。
义务限定核对·依据或标准
-/
def check_614625c854e5_4 : Rule :=
  ⟨"自贸试验区各片区应当", .basis, "根据功能定位，科学规划、协同开放、合作联动，发展优势产业、实现优势互补、有特色的差异化发展"⟩
theorem rule_614625c854e5_4 (e : Evidence) :
    (review check_614625c854e5_4 e = .matched ↔
      e.scope check_614625c854e5_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_614625c854e5_4.conduct = .yes ∧ e.qualification check_614625c854e5_4.aspect check_614625c854e5_4.conduct = .yes) ∧
    (review check_614625c854e5_4 e = .wrongQualification ↔
      e.scope check_614625c854e5_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_614625c854e5_4.conduct = .yes ∧ e.qualification check_614625c854e5_4.aspect check_614625c854e5_4.conduct = .no) :=
  outcomes check_614625c854e5_4 e
example : tests check_614625c854e5_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十五条（节选）　村民建设住宅应当按照村庄规划和建设技术规范的要求，自主设计或者选择县级以上建设行政主管部门推荐的住宅设计图。
义务限定核对·依据或标准
-/
def check_8cf4d2f42fa4_35 : Rule :=
  ⟨"村民建设住宅应当", .basis, "按照村庄规划和建设技术规范的要求，自主设计或者选择县级以上建设行政主管部门推荐的住宅设计图"⟩
theorem rule_8cf4d2f42fa4_35 (e : Evidence) :
    (review check_8cf4d2f42fa4_35 e = .matched ↔
      e.scope check_8cf4d2f42fa4_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_8cf4d2f42fa4_35.conduct = .yes ∧ e.qualification check_8cf4d2f42fa4_35.aspect check_8cf4d2f42fa4_35.conduct = .yes) ∧
    (review check_8cf4d2f42fa4_35 e = .wrongQualification ↔
      e.scope check_8cf4d2f42fa4_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_8cf4d2f42fa4_35.conduct = .yes ∧ e.qualification check_8cf4d2f42fa4_35.aspect check_8cf4d2f42fa4_35.conduct = .no) :=
  outcomes check_8cf4d2f42fa4_35 e
example : tests check_8cf4d2f42fa4_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十三条（节选）　用人单位与劳动者依法解除或者终止劳动关系的,用人单位应当在办理劳动关系解除或者终止手续之前一次性付清劳动者应得的工资。
义务限定核对·时间地点或场合
-/
def check_0abbfd823baa_13 : Rule :=
  ⟨"用人单位与劳动者依法解除或者终止劳动关系的,用人单位应当", .occasion, "在办理劳动关系解除或者终止手续之前一次性付清劳动者应得的工资"⟩
theorem rule_0abbfd823baa_13 (e : Evidence) :
    (review check_0abbfd823baa_13 e = .matched ↔
      e.scope check_0abbfd823baa_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_0abbfd823baa_13.conduct = .yes ∧ e.qualification check_0abbfd823baa_13.aspect check_0abbfd823baa_13.conduct = .yes) ∧
    (review check_0abbfd823baa_13 e = .wrongQualification ↔
      e.scope check_0abbfd823baa_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_0abbfd823baa_13.conduct = .yes ∧ e.qualification check_0abbfd823baa_13.aspect check_0abbfd823baa_13.conduct = .no) :=
  outcomes check_0abbfd823baa_13 e
example : tests check_0abbfd823baa_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十一条（节选）　公共体育场馆应当向社会开放，为开展全民健身活动提供一定时间的免费服务。
义务限定核对·接收方
-/
def check_cbecf423e4da_11 : Rule :=
  ⟨"公共体育场馆应当", .recipient, "向社会开放，为开展全民健身活动提供一定时间的免费服务"⟩
theorem rule_cbecf423e4da_11 (e : Evidence) :
    (review check_cbecf423e4da_11 e = .matched ↔
      e.scope check_cbecf423e4da_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbecf423e4da_11.conduct = .yes ∧ e.qualification check_cbecf423e4da_11.aspect check_cbecf423e4da_11.conduct = .yes) ∧
    (review check_cbecf423e4da_11 e = .wrongQualification ↔
      e.scope check_cbecf423e4da_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_cbecf423e4da_11.conduct = .yes ∧ e.qualification check_cbecf423e4da_11.aspect check_cbecf423e4da_11.conduct = .no) :=
  outcomes check_cbecf423e4da_11 e
example : tests check_cbecf423e4da_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第三条（节选）　人大街道工委应当坚持党的领导、人民当家作主、依法治国有机统一，密切与人大代表和人民群众的联系，实行民主集中制，依法履行职责。
义务限定核对·原则要求
-/
def check_87fbb739f86f_3 : Rule :=
  ⟨"人大街道工委应当", .principle, "坚持党的领导、人民当家作主、依法治国有机统一，密切与人大代表和人民群众的联系，实行民主集中制，依法履行职责"⟩
theorem rule_87fbb739f86f_3 (e : Evidence) :
    (review check_87fbb739f86f_3 e = .matched ↔
      e.scope check_87fbb739f86f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_87fbb739f86f_3.conduct = .yes ∧ e.qualification check_87fbb739f86f_3.aspect check_87fbb739f86f_3.conduct = .yes) ∧
    (review check_87fbb739f86f_3 e = .wrongQualification ↔
      e.scope check_87fbb739f86f_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_87fbb739f86f_3.conduct = .yes ∧ e.qualification check_87fbb739f86f_3.aspect check_87fbb739f86f_3.conduct = .no) :=
  outcomes check_87fbb739f86f_3 e
example : tests check_87fbb739f86f_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十三条（节选）　出租期满或者解除租赁关系，出租人、承租人双方应当在二十日内到原登记机关办理注销出租登记。
义务限定核对·时间地点或场合
-/
def check_550fe6edd2e0_23 : Rule :=
  ⟨"出租期满或者解除租赁关系，出租人、承租人双方应当", .occasion, "在二十日内到原登记机关办理注销出租登记"⟩
theorem rule_550fe6edd2e0_23 (e : Evidence) :
    (review check_550fe6edd2e0_23 e = .matched ↔
      e.scope check_550fe6edd2e0_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_550fe6edd2e0_23.conduct = .yes ∧ e.qualification check_550fe6edd2e0_23.aspect check_550fe6edd2e0_23.conduct = .yes) ∧
    (review check_550fe6edd2e0_23 e = .wrongQualification ↔
      e.scope check_550fe6edd2e0_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_550fe6edd2e0_23.conduct = .yes ∧ e.qualification check_550fe6edd2e0_23.aspect check_550fe6edd2e0_23.conduct = .no) :=
  outcomes check_550fe6edd2e0_23 e
example : tests check_550fe6edd2e0_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十七条（节选）　地方金融组织报送的相关材料和数据信息应当及时、真实、准确、完整。
义务限定核对·时机与频次
-/
def check_7c3dff007c0a_37 : Rule :=
  ⟨"地方金融组织报送的相关材料和数据信息应当", .timing, "及时、真实、准确、完整"⟩
theorem rule_7c3dff007c0a_37 (e : Evidence) :
    (review check_7c3dff007c0a_37 e = .matched ↔
      e.scope check_7c3dff007c0a_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7c3dff007c0a_37.conduct = .yes ∧ e.qualification check_7c3dff007c0a_37.aspect check_7c3dff007c0a_37.conduct = .yes) ∧
    (review check_7c3dff007c0a_37 e = .wrongQualification ↔
      e.scope check_7c3dff007c0a_37.context = .yes ∧ e.linked = .yes ∧
      e.action check_7c3dff007c0a_37.conduct = .yes ∧ e.qualification check_7c3dff007c0a_37.aspect check_7c3dff007c0a_37.conduct = .no) :=
  outcomes check_7c3dff007c0a_37 e
example : tests check_7c3dff007c0a_37 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四条（节选）　进行房地产开发、转让、抵押、出租，必须依法取得或变更土地使用权，缴纳土地使用权出让金或其他土地收益。
义务限定核对·依据或标准
-/
def check_08a127f5685d_4 : Rule :=
  ⟨"进行房地产开发、转让、抵押、出租，必须", .basis, "依法取得或变更土地使用权，缴纳土地使用权出让金或其他土地收益"⟩
theorem rule_08a127f5685d_4 (e : Evidence) :
    (review check_08a127f5685d_4 e = .matched ↔
      e.scope check_08a127f5685d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_08a127f5685d_4.conduct = .yes ∧ e.qualification check_08a127f5685d_4.aspect check_08a127f5685d_4.conduct = .yes) ∧
    (review check_08a127f5685d_4 e = .wrongQualification ↔
      e.scope check_08a127f5685d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_08a127f5685d_4.conduct = .yes ∧ e.qualification check_08a127f5685d_4.aspect check_08a127f5685d_4.conduct = .no) :=
  outcomes check_08a127f5685d_4 e
example : tests check_08a127f5685d_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第五条（节选）　城镇绿化应当坚持政府组织，社会参与，统筹规划，因地制宜，讲求实效的原则。
义务限定核对·原则要求
-/
def check_71781dd3b785_5 : Rule :=
  ⟨"城镇绿化应当", .principle, "坚持政府组织，社会参与，统筹规划，因地制宜，讲求实效的原则"⟩
theorem rule_71781dd3b785_5 (e : Evidence) :
    (review check_71781dd3b785_5 e = .matched ↔
      e.scope check_71781dd3b785_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_71781dd3b785_5.conduct = .yes ∧ e.qualification check_71781dd3b785_5.aspect check_71781dd3b785_5.conduct = .yes) ∧
    (review check_71781dd3b785_5 e = .wrongQualification ↔
      e.scope check_71781dd3b785_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_71781dd3b785_5.conduct = .yes ∧ e.qualification check_71781dd3b785_5.aspect check_71781dd3b785_5.conduct = .no) :=
  outcomes check_71781dd3b785_5 e
example : tests check_71781dd3b785_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第十一条（节选）　农、林、牧、渔良种场应当利用技术优势，搞好良种繁育，为农业劳动者和农业生产经营组织提供良种服务。
义务限定核对·行为方式
-/
def check_62363bf19671_11 : Rule :=
  ⟨"农、林、牧、渔良种场应当", .means, "利用技术优势，搞好良种繁育，为农业劳动者和农业生产经营组织提供良种服务"⟩
theorem rule_62363bf19671_11 (e : Evidence) :
    (review check_62363bf19671_11 e = .matched ↔
      e.scope check_62363bf19671_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_62363bf19671_11.conduct = .yes ∧ e.qualification check_62363bf19671_11.aspect check_62363bf19671_11.conduct = .yes) ∧
    (review check_62363bf19671_11 e = .wrongQualification ↔
      e.scope check_62363bf19671_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_62363bf19671_11.conduct = .yes ∧ e.qualification check_62363bf19671_11.aspect check_62363bf19671_11.conduct = .no) :=
  outcomes check_62363bf19671_11 e
example : tests check_62363bf19671_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十七条（节选）　常务委员会的监督事项应当通过常务委员会公报、机关网站或者授权的新闻媒体向社会公布。
义务限定核对·行为方式
-/
def check_221747cf4789_67 : Rule :=
  ⟨"常务委员会的监督事项应当", .means, "通过常务委员会公报、机关网站或者授权的新闻媒体向社会公布"⟩
theorem rule_221747cf4789_67 (e : Evidence) :
    (review check_221747cf4789_67 e = .matched ↔
      e.scope check_221747cf4789_67.context = .yes ∧ e.linked = .yes ∧
      e.action check_221747cf4789_67.conduct = .yes ∧ e.qualification check_221747cf4789_67.aspect check_221747cf4789_67.conduct = .yes) ∧
    (review check_221747cf4789_67 e = .wrongQualification ↔
      e.scope check_221747cf4789_67.context = .yes ∧ e.linked = .yes ∧
      e.action check_221747cf4789_67.conduct = .yes ∧ e.qualification check_221747cf4789_67.aspect check_221747cf4789_67.conduct = .no) :=
  outcomes check_221747cf4789_67 e
example : tests check_221747cf4789_67 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十四条（节选）　早期教育服务机构、校外培训机构、校外托管机构等应当参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_22c5cd8c48b6_24 : Rule :=
  ⟨"早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_22c5cd8c48b6_24 (e : Evidence) :
    (review check_22c5cd8c48b6_24 e = .matched ↔
      e.scope check_22c5cd8c48b6_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_22c5cd8c48b6_24.conduct = .yes ∧ e.qualification check_22c5cd8c48b6_24.aspect check_22c5cd8c48b6_24.conduct = .yes) ∧
    (review check_22c5cd8c48b6_24 e = .wrongQualification ↔
      e.scope check_22c5cd8c48b6_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_22c5cd8c48b6_24.conduct = .yes ∧ e.qualification check_22c5cd8c48b6_24.aspect check_22c5cd8c48b6_24.conduct = .no) :=
  outcomes check_22c5cd8c48b6_24 e
example : tests check_22c5cd8c48b6_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十四条（节选）　政府采购的采购人应当通过落实为中小企业预留采购份额、价格评审优惠、优先采购等措施，支持民营经济组织中的中小企业参与政府采购。
义务限定核对·行为方式
-/
def check_5824505e4a11_14 : Rule :=
  ⟨"政府采购的采购人应当", .means, "通过落实为中小企业预留采购份额、价格评审优惠、优先采购等措施，支持民营经济组织中的中小企业参与政府采购"⟩
theorem rule_5824505e4a11_14 (e : Evidence) :
    (review check_5824505e4a11_14 e = .matched ↔
      e.scope check_5824505e4a11_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_5824505e4a11_14.conduct = .yes ∧ e.qualification check_5824505e4a11_14.aspect check_5824505e4a11_14.conduct = .yes) ∧
    (review check_5824505e4a11_14 e = .wrongQualification ↔
      e.scope check_5824505e4a11_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_5824505e4a11_14.conduct = .yes ∧ e.qualification check_5824505e4a11_14.aspect check_5824505e4a11_14.conduct = .no) :=
  outcomes check_5824505e4a11_14 e
example : tests check_5824505e4a11_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十八条（节选）　高速公路应当按照道路条件、车流状况等因素分车道、分车型设置限速标志。
义务限定核对·依据或标准
-/
def check_d4eb0b0ee6bd_58 : Rule :=
  ⟨"高速公路应当", .basis, "按照道路条件、车流状况等因素分车道、分车型设置限速标志"⟩
theorem rule_d4eb0b0ee6bd_58 (e : Evidence) :
    (review check_d4eb0b0ee6bd_58 e = .matched ↔
      e.scope check_d4eb0b0ee6bd_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4eb0b0ee6bd_58.conduct = .yes ∧ e.qualification check_d4eb0b0ee6bd_58.aspect check_d4eb0b0ee6bd_58.conduct = .yes) ∧
    (review check_d4eb0b0ee6bd_58 e = .wrongQualification ↔
      e.scope check_d4eb0b0ee6bd_58.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4eb0b0ee6bd_58.conduct = .yes ∧ e.qualification check_d4eb0b0ee6bd_58.aspect check_d4eb0b0ee6bd_58.conduct = .no) :=
  outcomes check_d4eb0b0ee6bd_58 e
example : tests check_d4eb0b0ee6bd_58 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第二十条（节选）　召开股东会或者股东代表会应当于十日以前将有关事项通知全体股东或者股东代表。
义务限定核对·时间地点或场合
-/
def check_10fc39ce3a38_20 : Rule :=
  ⟨"召开股东会或者股东代表会应当", .occasion, "于十日以前将有关事项通知全体股东或者股东代表"⟩
theorem rule_10fc39ce3a38_20 (e : Evidence) :
    (review check_10fc39ce3a38_20 e = .matched ↔
      e.scope check_10fc39ce3a38_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_10fc39ce3a38_20.conduct = .yes ∧ e.qualification check_10fc39ce3a38_20.aspect check_10fc39ce3a38_20.conduct = .yes) ∧
    (review check_10fc39ce3a38_20 e = .wrongQualification ↔
      e.scope check_10fc39ce3a38_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_10fc39ce3a38_20.conduct = .yes ∧ e.qualification check_10fc39ce3a38_20.aspect check_10fc39ce3a38_20.conduct = .no) :=
  outcomes check_10fc39ce3a38_20 e
example : tests check_10fc39ce3a38_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十二条（节选）　食品小作坊应当在生产经营场所外建筑物上显著位置悬挂小作坊名称标识牌，在作坊内明显位置公示食品生产加工小作坊许可证、营业执照、从业人员健康证明和食品添加剂使用情况。
义务限定核对·时间地点或场合
-/
def check_24bcf4fbd2f5_22 : Rule :=
  ⟨"食品小作坊应当", .occasion, "在生产经营场所外建筑物上显著位置悬挂小作坊名称标识牌，在作坊内明显位置公示食品生产加工小作坊许可证、营业执照、从业人员健康证明和食品添加剂使用情况"⟩
theorem rule_24bcf4fbd2f5_22 (e : Evidence) :
    (review check_24bcf4fbd2f5_22 e = .matched ↔
      e.scope check_24bcf4fbd2f5_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_24bcf4fbd2f5_22.conduct = .yes ∧ e.qualification check_24bcf4fbd2f5_22.aspect check_24bcf4fbd2f5_22.conduct = .yes) ∧
    (review check_24bcf4fbd2f5_22 e = .wrongQualification ↔
      e.scope check_24bcf4fbd2f5_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_24bcf4fbd2f5_22.conduct = .yes ∧ e.qualification check_24bcf4fbd2f5_22.aspect check_24bcf4fbd2f5_22.conduct = .no) :=
  outcomes check_24bcf4fbd2f5_22 e
example : tests check_24bcf4fbd2f5_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十六条（节选）　饮用水水源保护区和准保护区的范围应当根据饮用水水源的地理位置、水源类型、水文、气象、地质特征、环境状况及经济社会发展规模等因素和确保饮用水安全的实际需要，依据国家和本省饮用水水源保护区划分技术规范划定。
义务限定核对·依据或标准
-/
def check_0d6822fc71dd_16 : Rule :=
  ⟨"饮用水水源保护区和准保护区的范围应当", .basis, "根据饮用水水源的地理位置、水源类型、水文、气象、地质特征、环境状况及经济社会发展规模等因素和确保饮用水安全的实际需要，依据国家和本省饮用水水源保护区划分技术规范划定"⟩
theorem rule_0d6822fc71dd_16 (e : Evidence) :
    (review check_0d6822fc71dd_16 e = .matched ↔
      e.scope check_0d6822fc71dd_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_0d6822fc71dd_16.conduct = .yes ∧ e.qualification check_0d6822fc71dd_16.aspect check_0d6822fc71dd_16.conduct = .yes) ∧
    (review check_0d6822fc71dd_16 e = .wrongQualification ↔
      e.scope check_0d6822fc71dd_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_0d6822fc71dd_16.conduct = .yes ∧ e.qualification check_0d6822fc71dd_16.aspect check_0d6822fc71dd_16.conduct = .no) :=
  outcomes check_0d6822fc71dd_16 e
example : tests check_0d6822fc71dd_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
