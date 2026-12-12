import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好燃气安全生产监督检查等相关工作。
乡镇和街道职责
-/
def check_5a07a741cbbe_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好燃气安全生产监督检查等相关工作", false⟩
theorem rule_5a07a741cbbe_5 (xs : List Entry) :
    review check_5a07a741cbbe_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5a07a741cbbe_5 x :=
  witness _ _
example : tests check_5a07a741cbbe_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第六条（节选）　各级人民政府应当将爱国卫生工作纳入国民经济和社会发展规划，统筹安排，使社会卫生水平与国民经济、社会事业同步发展。
各级职责
-/
def check_ac633ebc2004_6 : Rule := ⟨.localLevels, "各级人民政府", "将爱国卫生工作纳入国民经济和社会发展规划，统筹安排，使社会卫生水平与国民经济、社会事业同步发展", false⟩
theorem rule_ac633ebc2004_6 (xs : List Entry) :
    review check_ac633ebc2004_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac633ebc2004_6 x :=
  witness _ _
example : tests check_ac633ebc2004_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第九条（节选）　居（村）民委员会应当指定人员负责所属区域的爱国卫生工作。
村居委员会职责
-/
def check_ac633ebc2004_9 : Rule := ⟨.committees, "居（村）民委员会", "指定人员负责所属区域的爱国卫生工作", false⟩
theorem rule_ac633ebc2004_9 (xs : List Entry) :
    review check_ac633ebc2004_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac633ebc2004_9 x :=
  witness _ _
example : tests check_ac633ebc2004_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七条（节选）　县级以上人民政府应当建立健全物业服务区域内违法行为投诉举报制度，并公布统一的投诉举报电话，依法及时处理物业服务区域内的相关违法行为。
县级以上职责
-/
def check_8fbd45f5ed53_7 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全物业服务区域内违法行为投诉举报制度，并公布统一的投诉举报电话，依法及时处理物业服务区域内的相关违法行为", false⟩
theorem rule_8fbd45f5ed53_7 (xs : List Entry) :
    review check_8fbd45f5ed53_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fbd45f5ed53_7 x :=
  witness _ _
example : tests check_8fbd45f5ed53_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十三条（节选）　县级以上人民政府及其农业农村、林业、水利、科技行政主管部门应当加强县、乡（镇）农业技术推广体系建设，为现代农业园区创新发展提供技术服务。
县级以上职责
-/
def check_959e08de7261_33 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业、水利、科技行政主管部门", "加强县、乡（镇）农业技术推广体系建设，为现代农业园区创新发展提供技术服务", false⟩
theorem rule_959e08de7261_33 (xs : List Entry) :
    review check_959e08de7261_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959e08de7261_33 x :=
  witness _ _
example : tests check_959e08de7261_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第三十六条（节选）　县级以上人民政府及其农业农村、科技、教育等有关行政主管部门应当整合教育培训资源，支持现代农业园区经营者开展新型职业农民教育培训，培育各类农业专业技术和经营管理人才。
县级以上职责
-/
def check_959e08de7261_36 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、科技、教育等有关行政主管部门", "整合教育培训资源，支持现代农业园区经营者开展新型职业农民教育培训，培育各类农业专业技术和经营管理人才", false⟩
theorem rule_959e08de7261_36 (xs : List Entry) :
    review check_959e08de7261_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_959e08de7261_36 x :=
  witness _ _
example : tests check_959e08de7261_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第十四条（节选）　县级以上人民政府应当加强生活垃圾焚烧利用处理能力建设，最大限度减少生活垃圾填埋量。
县级以上职责
-/
def check_8c4495325ef9_14 : Rule := ⟨.countyUp, "县级以上人民政府", "加强生活垃圾焚烧利用处理能力建设，最大限度减少生活垃圾填埋量", false⟩
theorem rule_8c4495325ef9_14 (xs : List Entry) :
    review check_8c4495325ef9_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c4495325ef9_14 x :=
  witness _ _
example : tests check_8c4495325ef9_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当加强畜禽定点屠宰的宣传教育，按照职责协助做好辖区内畜禽屠宰监督管理工作。
乡镇和街道职责
-/
def check_68a00af2e0b4_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强畜禽定点屠宰的宣传教育，按照职责协助做好辖区内畜禽屠宰监督管理工作", false⟩
theorem rule_68a00af2e0b4_6 (xs : List Entry) :
    review check_68a00af2e0b4_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68a00af2e0b4_6 x :=
  witness _ _
example : tests check_68a00af2e0b4_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十五条（节选）　任何单位和个人不得冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌。
普遍禁止
-/
def check_68a00af2e0b4_35 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌", true⟩
theorem rule_68a00af2e0b4_35 (xs : List Entry) :
    review check_68a00af2e0b4_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68a00af2e0b4_35 x :=
  witness _ _
example : tests check_68a00af2e0b4_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第八条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当加强知识产权保护宣传教育，鼓励新闻媒体开展知识产权保护公益宣传和舆论监督。
县级以上职责
-/
def check_4c67cd539f8b_8 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "加强知识产权保护宣传教育，鼓励新闻媒体开展知识产权保护公益宣传和舆论监督", false⟩
theorem rule_4c67cd539f8b_8 (xs : List Entry) :
    review check_4c67cd539f8b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_8 x :=
  witness _ _
example : tests check_4c67cd539f8b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第九条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当建立健全投诉举报处理机制，公布受理方式，依法及时调查处理投诉举报情况，并对举报人的信息予以保密。
县级以上职责
-/
def check_4c67cd539f8b_9 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "建立健全投诉举报处理机制，公布受理方式，依法及时调查处理投诉举报情况，并对举报人的信息予以保密", false⟩
theorem rule_4c67cd539f8b_9 (xs : List Entry) :
    review check_4c67cd539f8b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_9 x :=
  witness _ _
example : tests check_4c67cd539f8b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当加强知识产权源头保护，通过规划引导、政策支持等措施，推动自主知识产权创造和储备，加强高质量、高价值知识产权前瞻性布局。
县级以上职责
-/
def check_4c67cd539f8b_10 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "加强知识产权源头保护，通过规划引导、政策支持等措施，推动自主知识产权创造和储备，加强高质量、高价值知识产权前瞻性布局", false⟩
theorem rule_4c67cd539f8b_10 (xs : List Entry) :
    review check_4c67cd539f8b_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_10 x :=
  witness _ _
example : tests check_4c67cd539f8b_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第二十二条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当引导和支持企业、高等院校、科研机构以及其他从事创新、创造和创作活动的单位，按照有关规定，健全优化职务成果奖励和报酬制度，保障职务发明创造、职务育种、职务作品等相关人员的合法权益。
县级以上职责
-/
def check_4c67cd539f8b_22 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "引导和支持企业、高等院校、科研机构以及其他从事创新、创造和创作活动的单位，按照有关规定，健全优化职务成果奖励和报酬制度，保障职务发明创造、职务育种、职务作品等相关人员的合法权益", false⟩
theorem rule_4c67cd539f8b_22 (xs : List Entry) :
    review check_4c67cd539f8b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_22 x :=
  witness _ _
example : tests check_4c67cd539f8b_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十四条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当建立健全知识产权公共服务体系，提供知识产权公共信息检索、法律咨询、维权援助、纠纷调解等服务，推动知识产权基本公共服务的标准化、均等化、便利化。
县级以上职责
-/
def check_4c67cd539f8b_44 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "建立健全知识产权公共服务体系，提供知识产权公共信息检索、法律咨询、维权援助、纠纷调解等服务，推动知识产权基本公共服务的标准化、均等化、便利化", false⟩
theorem rule_4c67cd539f8b_44 (xs : List Entry) :
    review check_4c67cd539f8b_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_44 x :=
  witness _ _
example : tests check_4c67cd539f8b_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十一条（节选）　县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门应当引导和支持中小微企业进行知识产权规划和布局，通过提供政策支持和专业知识培训等服务，优化创业环境，提高企业知识产权的创造和运用能力。
县级以上职责
-/
def check_4c67cd539f8b_51 : Rule := ⟨.countyUp, "县级以上人民政府及知识产权主管部门、负有知识产权保护职责的部门", "引导和支持中小微企业进行知识产权规划和布局，通过提供政策支持和专业知识培训等服务，优化创业环境，提高企业知识产权的创造和运用能力", false⟩
theorem rule_4c67cd539f8b_51 (xs : List Entry) :
    review check_4c67cd539f8b_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c67cd539f8b_51 x :=
  witness _ _
example : tests check_4c67cd539f8b_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十六条（节选）　任何组织和个人不得私自发掘。
普遍禁止
-/
def check_e26d9d33de57_16 : Rule := ⟨.publicActors, "任何组织和个人", "私自发掘", true⟩
theorem rule_e26d9d33de57_16 (xs : List Entry) :
    review check_e26d9d33de57_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e26d9d33de57_16 x :=
  witness _ _
example : tests check_e26d9d33de57_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第七条（节选）　各级人民政府应当对在社会信用体系建设工作中做出突出贡献的单位和个人按照有关规定给予表彰和奖励。
各级职责
-/
def check_4f2315f8572f_7 : Rule := ⟨.localLevels, "各级人民政府", "对在社会信用体系建设工作中做出突出贡献的单位和个人按照有关规定给予表彰和奖励", false⟩
theorem rule_4f2315f8572f_7 (xs : List Entry) :
    review check_4f2315f8572f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f2315f8572f_7 x :=
  witness _ _
example : tests check_4f2315f8572f_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十九条（节选）　县级以上人民政府及有关部门应当完善科学技术人才培养、引进、使用、流动、评价等制度，优化科学技术人才发展环境，为科学技术人才提供服务保障。
县级以上职责
-/
def check_44af9bd304ee_29 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "完善科学技术人才培养、引进、使用、流动、评价等制度，优化科学技术人才发展环境，为科学技术人才提供服务保障", false⟩
theorem rule_44af9bd304ee_29 (xs : List Entry) :
    review check_44af9bd304ee_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44af9bd304ee_29 x :=
  witness _ _
example : tests check_44af9bd304ee_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第四十三条（节选）　县级以上人民政府应当支持科技园区打造科技要素聚合区、特色产业聚集区和高质量发展引领区。
县级以上职责
-/
def check_44af9bd304ee_43 : Rule := ⟨.countyUp, "县级以上人民政府", "支持科技园区打造科技要素聚合区、特色产业聚集区和高质量发展引领区", false⟩
theorem rule_44af9bd304ee_43 (xs : List Entry) :
    review check_44af9bd304ee_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44af9bd304ee_43 x :=
  witness _ _
example : tests check_44af9bd304ee_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第十七条（节选）　县级以上人民政府及其教育、文化旅游、人力资源社会保障等有关行政主管部门应当加强秦腔艺术人才培养教育工作，重视从业人员职业道德建设，完善人才培养、引进、管理、使用体制机制，制定秦腔艺术人才规划和培训计划，支持秦腔院团、职业院校等培养秦腔艺术人才。
县级以上职责
-/
def check_e4bf013a2fbe_17 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、文化旅游、人力资源社会保障等有关行政主管部门", "加强秦腔艺术人才培养教育工作，重视从业人员职业道德建设，完善人才培养、引进、管理、使用体制机制，制定秦腔艺术人才规划和培训计划，支持秦腔院团、职业院校等培养秦腔艺术人才", false⟩
theorem rule_e4bf013a2fbe_17 (xs : List Entry) :
    review check_e4bf013a2fbe_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4bf013a2fbe_17 x :=
  witness _ _
example : tests check_e4bf013a2fbe_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十四条（节选）　县级以上人民政府及其文化旅游、教育行政主管部门应当支持本省高等院校、科研机构、专业秦腔院团开展秦腔艺术理论研究、学术交流和流派传承，建立秦腔艺术理论体系，提升秦腔艺术的社会影响力。
县级以上职责
-/
def check_e4bf013a2fbe_24 : Rule := ⟨.countyUp, "县级以上人民政府及其文化旅游、教育行政主管部门", "支持本省高等院校、科研机构、专业秦腔院团开展秦腔艺术理论研究、学术交流和流派传承，建立秦腔艺术理论体系，提升秦腔艺术的社会影响力", false⟩
theorem rule_e4bf013a2fbe_24 (xs : List Entry) :
    review check_e4bf013a2fbe_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4bf013a2fbe_24 x :=
  witness _ _
example : tests check_e4bf013a2fbe_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十六条（节选）　县级以上人民政府及其自然资源规划、住房城乡建设行政主管部门应当将公共文化设施建设纳入本级城乡规划，结合文化街区改造，合理布局、规划建设秦腔院团展演场所。
县级以上职责
-/
def check_e4bf013a2fbe_36 : Rule := ⟨.countyUp, "县级以上人民政府及其自然资源规划、住房城乡建设行政主管部门", "将公共文化设施建设纳入本级城乡规划，结合文化街区改造，合理布局、规划建设秦腔院团展演场所", false⟩
theorem rule_e4bf013a2fbe_36 (xs : List Entry) :
    review check_e4bf013a2fbe_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4bf013a2fbe_36 x :=
  witness _ _
example : tests check_e4bf013a2fbe_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第七条（节选）　居民委员会和村民委员会应当协助当地人民政府和政府有关部门发展艾滋病防治的公益事业，做好艾滋病防治工作。
村居委员会职责
-/
def check_cd25b39cb4e5_7 : Rule := ⟨.committees, "居民委员会和村民委员会", "协助当地人民政府和政府有关部门发展艾滋病防治的公益事业，做好艾滋病防治工作", false⟩
theorem rule_cd25b39cb4e5_7 (xs : List Entry) :
    review check_cd25b39cb4e5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd25b39cb4e5_7 x :=
  witness _ _
example : tests check_cd25b39cb4e5_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第二十条（节选）　居民委员会、村民委员会应当采取多种形式，在城市社区、农村基层做好艾滋病防治的法律、法规、政策和知识的宣传教育。
村居委员会职责
-/
def check_cd25b39cb4e5_20 : Rule := ⟨.committees, "居民委员会、村民委员会", "采取多种形式，在城市社区、农村基层做好艾滋病防治的法律、法规、政策和知识的宣传教育", false⟩
theorem rule_cd25b39cb4e5_20 (xs : List Entry) :
    review check_cd25b39cb4e5_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd25b39cb4e5_20 x :=
  witness _ _
example : tests check_cd25b39cb4e5_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十三条（节选）　县级以上人民政府应当加强农业灌溉用水计量设施建设。
县级以上职责
-/
def check_d0ebfe740a93_13 : Rule := ⟨.countyUp, "县级以上人民政府", "加强农业灌溉用水计量设施建设", false⟩
theorem rule_d0ebfe740a93_13 (xs : List Entry) :
    review check_d0ebfe740a93_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0ebfe740a93_13 x :=
  witness _ _
example : tests check_d0ebfe740a93_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二十九条（节选）　县级以上人民政府应当统一规划和配置矿坑（井）水，指导采矿企业做好矿坑（井）水利用工作，支持矿（井）水规模化处理设施和配套管网工程建设。
县级以上职责
-/
def check_d0ebfe740a93_29 : Rule := ⟨.countyUp, "县级以上人民政府", "统一规划和配置矿坑（井）水，指导采矿企业做好矿坑（井）水利用工作，支持矿（井）水规模化处理设施和配套管网工程建设", false⟩
theorem rule_d0ebfe740a93_29 (xs : List Entry) :
    review check_d0ebfe740a93_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0ebfe740a93_29 x :=
  witness _ _
example : tests check_d0ebfe740a93_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第四条（节选）　任何单位和个人不得干涉质量检验机构和人员的正常检验活动。
普遍禁止
-/
def check_de5a51cdc7f9_4 : Rule := ⟨.publicActors, "任何单位和个人", "干涉质量检验机构和人员的正常检验活动", true⟩
theorem rule_de5a51cdc7f9_4 (xs : List Entry) :
    review check_de5a51cdc7f9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de5a51cdc7f9_4 x :=
  witness _ _
example : tests check_de5a51cdc7f9_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十七条（节选）　县级以上人民政府应当组织相关单位为地震监测台网的运行提供通信、交通、电力等保障条件。
县级以上职责
-/
def check_0e4ea36d8450_17 : Rule := ⟨.countyUp, "县级以上人民政府", "组织相关单位为地震监测台网的运行提供通信、交通、电力等保障条件", false⟩
theorem rule_0e4ea36d8450_17 (xs : List Entry) :
    review check_0e4ea36d8450_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e4ea36d8450_17 x :=
  witness _ _
example : tests check_0e4ea36d8450_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十八条（节选）　任何单位和个人不得制造、散布地震谣言。
普遍禁止
-/
def check_0e4ea36d8450_28 : Rule := ⟨.publicActors, "任何单位和个人", "制造、散布地震谣言", true⟩
theorem rule_0e4ea36d8450_28 (xs : List Entry) :
    review check_0e4ea36d8450_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e4ea36d8450_28 x :=
  witness _ _
example : tests check_0e4ea36d8450_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第五十四条（节选）　县级以上人民政府应当为地震灾害紧急救援队伍配备防护装备和救援器材，组织开展救援技能培训和演练，提高救援能力。
县级以上职责
-/
def check_0e4ea36d8450_54 : Rule := ⟨.countyUp, "县级以上人民政府", "为地震灾害紧急救援队伍配备防护装备和救援器材，组织开展救援技能培训和演练，提高救援能力", false⟩
theorem rule_0e4ea36d8450_54 (xs : List Entry) :
    review check_0e4ea36d8450_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e4ea36d8450_54 x :=
  witness _ _
example : tests check_0e4ea36d8450_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四十四条（节选）　县级以上人民政府应当按照规定时限向本级人民代表大会常务委员会报告决议执行情况。
县级以上职责
-/
def check_6fa6cdae210a_44 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定时限向本级人民代表大会常务委员会报告决议执行情况", false⟩
theorem rule_6fa6cdae210a_44 (xs : List Entry) :
    review check_6fa6cdae210a_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6fa6cdae210a_44 x :=
  witness _ _
example : tests check_6fa6cdae210a_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当明确机构和安排人员，负责辖区内食品小作坊、小餐饮和食品摊贩日常巡查等食品安全相关管理工作。
乡镇和街道职责
-/
def check_24bcf4fbd2f5_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确机构和安排人员，负责辖区内食品小作坊、小餐饮和食品摊贩日常巡查等食品安全相关管理工作", false⟩
theorem rule_24bcf4fbd2f5_4 (xs : List Entry) :
    review check_24bcf4fbd2f5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24bcf4fbd2f5_4 x :=
  witness _ _
example : tests check_24bcf4fbd2f5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六条（节选）　县级以上人民政府应当按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小餐饮和食品摊贩生产经营的集中场所和街区，配套建设相应的给水、排污等设施，改善生产经营环境。
县级以上职责
-/
def check_24bcf4fbd2f5_6 : Rule := ⟨.countyUp, "县级以上人民政府", "按照促进健康发展、方便群众生活的原则，统筹规划、建设、改造适宜食品小作坊、小餐饮和食品摊贩生产经营的集中场所和街区，配套建设相应的给水、排污等设施，改善生产经营环境", false⟩
theorem rule_24bcf4fbd2f5_6 (xs : List Entry) :
    review check_24bcf4fbd2f5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24bcf4fbd2f5_6 x :=
  witness _ _
example : tests check_24bcf4fbd2f5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第九条（节选）　任何单位和个人不得伪造、变造、冒用、出租、出借或者以其他形式转让许可证或者登记卡。
普遍禁止
-/
def check_24bcf4fbd2f5_9 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、冒用、出租、出借或者以其他形式转让许可证或者登记卡", true⟩
theorem rule_24bcf4fbd2f5_9 (xs : List Entry) :
    review check_24bcf4fbd2f5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24bcf4fbd2f5_9 x :=
  witness _ _
example : tests check_24bcf4fbd2f5_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十九条（节选）　县级以上人民政府应当将消除碘缺乏危害工作纳入本级国民经济和社会发展计划，采取供应加碘食盐为主的综合防治措施，指导和监督食盐加碘工作，保障公众健康。
县级以上职责
-/
def check_3dbf31db2e1d_19 : Rule := ⟨.countyUp, "县级以上人民政府", "将消除碘缺乏危害工作纳入本级国民经济和社会发展计划，采取供应加碘食盐为主的综合防治措施，指导和监督食盐加碘工作，保障公众健康", false⟩
theorem rule_3dbf31db2e1d_19 (xs : List Entry) :
    review check_3dbf31db2e1d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dbf31db2e1d_19 x :=
  witness _ _
example : tests check_3dbf31db2e1d_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当依法做好本辖区内的饮用水水源保护工作。
乡镇和街道职责
-/
def check_0d6822fc71dd_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好本辖区内的饮用水水源保护工作", false⟩
theorem rule_0d6822fc71dd_7 (xs : List Entry) :
    review check_0d6822fc71dd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d6822fc71dd_7 x :=
  witness _ _
example : tests check_0d6822fc71dd_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
