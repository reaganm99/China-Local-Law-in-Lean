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

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第八条（节选）　任何单位和个人不得擅自移动、损毁、拆除延安革命遗址标志说明。
普遍禁止
-/
def check_da67c7d32c61_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、拆除延安革命遗址标志说明", true⟩
theorem rule_da67c7d32c61_8 (xs : List Entry) :
    review check_da67c7d32c61_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da67c7d32c61_8 x :=
  witness _ _
example : tests check_da67c7d32c61_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当将专利产出量、拥有量和转化率，纳入对国有企业、国有控股企业和科研机构目标责任考核体系，并作为其创新能力评价的重要依据。
县级以上职责
-/
def check_f7f5119d8a14_18 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将专利产出量、拥有量和转化率，纳入对国有企业、国有控股企业和科研机构目标责任考核体系，并作为其创新能力评价的重要依据", false⟩
theorem rule_f7f5119d8a14_18 (xs : List Entry) :
    review check_f7f5119d8a14_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7f5119d8a14_18 x :=
  witness _ _
example : tests check_f7f5119d8a14_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二条（节选）　县级以上人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，负责组织推进本行政区域内乡村振兴战略实施，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
县级以上职责
-/
def check_7d7d74c86e4d_2 : Rule := ⟨.countyUp, "县级以上人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，负责组织推进本行政区域内乡村振兴战略实施，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_7d7d74c86e4d_2 (xs : List Entry) :
    review check_7d7d74c86e4d_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d7d74c86e4d_2 x :=
  witness _ _
example : tests check_7d7d74c86e4d_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第二十七条（节选）　县级以上人民政府应当建立乡村振兴人才绿色通道，为服务乡村振兴的人才落户、生活居留、社会保障等方面提供便利。
县级以上职责
-/
def check_7d7d74c86e4d_27 : Rule := ⟨.countyUp, "县级以上人民政府", "建立乡村振兴人才绿色通道，为服务乡村振兴的人才落户、生活居留、社会保障等方面提供便利", false⟩
theorem rule_7d7d74c86e4d_27 (xs : List Entry) :
    review check_7d7d74c86e4d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d7d74c86e4d_27 x :=
  witness _ _
example : tests check_7d7d74c86e4d_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第三十条（节选）　各级人民政府和金融主管部门应当完善涉农主体的融资增信机制，建立健全政府性融资担保风险分担机制，支持和推动农业信贷担保机构扩大担保覆盖面，发挥农业信贷担保体系作用。
各级职责
-/
def check_7d7d74c86e4d_30 : Rule := ⟨.localLevels, "各级人民政府和金融主管部门", "完善涉农主体的融资增信机制，建立健全政府性融资担保风险分担机制，支持和推动农业信贷担保机构扩大担保覆盖面，发挥农业信贷担保体系作用", false⟩
theorem rule_7d7d74c86e4d_30 (xs : List Entry) :
    review check_7d7d74c86e4d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d7d74c86e4d_30 x :=
  witness _ _
example : tests check_7d7d74c86e4d_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三十五条（节选）　县级以上人民政府、人民法院及有关部门应当建立企业破产工作协调机制，推进市场主体破产市场化、法治化，探索建立重整企业识别、信用修复等机制，支持破产市场主体的债务重组和后续发展，协调解决企业破产过程中涉及的企业注销、涉税事项处理、资产处置、职工权益保护等有关问题。
县级以上职责
-/
def check_7d5f79c19065_35 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院及有关部门", "建立企业破产工作协调机制，推进市场主体破产市场化、法治化，探索建立重整企业识别、信用修复等机制，支持破产市场主体的债务重组和后续发展，协调解决企业破产过程中涉及的企业注销、涉税事项处理、资产处置、职工权益保护等有关问题", false⟩
theorem rule_7d5f79c19065_35 (xs : List Entry) :
    review check_7d5f79c19065_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d5f79c19065_35 x :=
  witness _ _
example : tests check_7d5f79c19065_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四条（节选）　各级人民政府应当依法保障公民参加全民健身活动的权利，为全社会开展全民健身活动提供基本公共服务。
各级职责
-/
def check_754ec10b081f_4 : Rule := ⟨.localLevels, "各级人民政府", "依法保障公民参加全民健身活动的权利，为全社会开展全民健身活动提供基本公共服务", false⟩
theorem rule_754ec10b081f_4 (xs : List Entry) :
    review check_754ec10b081f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_754ec10b081f_4 x :=
  witness _ _
example : tests check_754ec10b081f_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第七条（节选）　居民委员会、村民委员会应当协助政府和有关部门做好全民健身工作，支持辖区内的组织和个人参与全民健身活动。
村居委员会职责
-/
def check_754ec10b081f_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府和有关部门做好全民健身工作，支持辖区内的组织和个人参与全民健身活动", false⟩
theorem rule_754ec10b081f_7 (xs : List Entry) :
    review check_754ec10b081f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_754ec10b081f_7 x :=
  witness _ _
example : tests check_754ec10b081f_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第八条（节选）　县级以上人民政府及其体育、教育、卫生健康等主管部门应当普及科学健身知识，增强公民健身意识，弘扬健康新理念。
县级以上职责
-/
def check_754ec10b081f_8 : Rule := ⟨.countyUp, "县级以上人民政府及其体育、教育、卫生健康等主管部门", "普及科学健身知识，增强公民健身意识，弘扬健康新理念", false⟩
theorem rule_754ec10b081f_8 (xs : List Entry) :
    review check_754ec10b081f_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_754ec10b081f_8 x :=
  witness _ _
example : tests check_754ec10b081f_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第五条（节选）　县级以上人民政府应当建立公共文化服务综合协调机制，统筹协调本行政区域内的公共文化服务工作。
县级以上职责
-/
def check_4856bd18d1e6_5 : Rule := ⟨.countyUp, "县级以上人民政府", "建立公共文化服务综合协调机制，统筹协调本行政区域内的公共文化服务工作", false⟩
theorem rule_4856bd18d1e6_5 (xs : List Entry) :
    review check_4856bd18d1e6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4856bd18d1e6_5 x :=
  witness _ _
example : tests check_4856bd18d1e6_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第七条（节选）　居民委员会、村民委员会应当根据居民的需求组织开展群众性文化体育活动，协助有关部门开展公共文化服务工作。
村居委员会职责
-/
def check_4856bd18d1e6_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "根据居民的需求组织开展群众性文化体育活动，协助有关部门开展公共文化服务工作", false⟩
theorem rule_4856bd18d1e6_7 (xs : List Entry) :
    review check_4856bd18d1e6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4856bd18d1e6_7 x :=
  witness _ _
example : tests check_4856bd18d1e6_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当发掘、利用当地丰富文化资源，依托图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、体育场馆、工人文化宫等公共文化设施和学校开展优秀传统文化、革命文化和社会主义先进文化的宣传教育，加强秦腔、民歌、腰鼓、剪纸、泥塑等本省优秀传统文化的普及推广，培育公众正确的价值观，增强文化自信。
县级以上职责
-/
def check_4856bd18d1e6_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "发掘、利用当地丰富文化资源，依托图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、体育场馆、工人文化宫等公共文化设施和学校开展优秀传统文化、革命文化和社会主义先进文化的宣传教育，加强秦腔、民歌、腰鼓、剪纸、泥塑等本省优秀传统文化的普及推广，培育公众正确的价值观，增强文化自信", false⟩
theorem rule_4856bd18d1e6_30 (xs : List Entry) :
    review check_4856bd18d1e6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4856bd18d1e6_30 x :=
  witness _ _
example : tests check_4856bd18d1e6_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十五条（节选）　任何单位和个人不得擅自移动或者破坏公路隔离设施。
普遍禁止
-/
def check_d932bb9df816_35 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏公路隔离设施", true⟩
theorem rule_d932bb9df816_35 (xs : List Entry) :
    review check_d932bb9df816_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d932bb9df816_35 x :=
  witness _ _
example : tests check_d932bb9df816_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十二条（节选）　县级以上人民政府及其有关部门应当为老年人随配偶或者赡养人迁徙提供便利，支持家庭成员参加养老护理技能培训，提高其照护能力。
县级以上职责
-/
def check_a2b3d4085241_22 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为老年人随配偶或者赡养人迁徙提供便利，支持家庭成员参加养老护理技能培训，提高其照护能力", false⟩
theorem rule_a2b3d4085241_22 (xs : List Entry) :
    review check_a2b3d4085241_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2b3d4085241_22 x :=
  witness _ _
example : tests check_a2b3d4085241_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十六条（节选）　任何组织和个人不得强迫农民和农业生产经营组织使用或者购买其指定的农业机械技术或者农业机械产品。
普遍禁止
-/
def check_711a5c838513_26 : Rule := ⟨.publicActors, "任何组织和个人", "强迫农民和农业生产经营组织使用或者购买其指定的农业机械技术或者农业机械产品", true⟩
theorem rule_711a5c838513_26 (xs : List Entry) :
    review check_711a5c838513_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_711a5c838513_26 x :=
  witness _ _
example : tests check_711a5c838513_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9843d03512d
原文节选
第十五条（节选）　县级以上人民政府应当结合本地实际，组织开展反间谍安全防范宣传教育，提高机关、人民团体、企业事业单位和其他社会组织以及公民的反间谍安全防范意识。
县级以上职责
-/
def check_956a310048d6_15 : Rule := ⟨.countyUp, "县级以上人民政府", "结合本地实际，组织开展反间谍安全防范宣传教育，提高机关、人民团体、企业事业单位和其他社会组织以及公民的反间谍安全防范意识", false⟩
theorem rule_956a310048d6_15 (xs : List Entry) :
    review check_956a310048d6_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_956a310048d6_15 x :=
  witness _ _
example : tests check_956a310048d6_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十二条（节选）　县级以上人民政府应当按照国家有关规定，结合古树群规模、地形地貌等实际情况，实施综合治理、系统治理、协同治理，维护古树群及生态系统的原真性、完整性。
县级以上职责
-/
def check_b81869629ec6_22 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家有关规定，结合古树群规模、地形地貌等实际情况，实施综合治理、系统治理、协同治理，维护古树群及生态系统的原真性、完整性", false⟩
theorem rule_b81869629ec6_22 (xs : List Entry) :
    review check_b81869629ec6_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b81869629ec6_22 x :=
  witness _ _
example : tests check_b81869629ec6_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第二十五条（节选）　任何单位和个人不得擅自处理未经确认死亡的古树名木。
普遍禁止
-/
def check_b81869629ec6_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自处理未经确认死亡的古树名木", true⟩
theorem rule_b81869629ec6_25 (xs : List Entry) :
    review check_b81869629ec6_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b81869629ec6_25 x :=
  witness _ _
example : tests check_b81869629ec6_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十三条（节选）　县级以上人民政府应当在决议规定期限内向本级人民代表大会常务委员会报告决议执行情况。
县级以上职责
-/
def check_b507347d699a_33 : Rule := ⟨.countyUp, "县级以上人民政府", "在决议规定期限内向本级人民代表大会常务委员会报告决议执行情况", false⟩
theorem rule_b507347d699a_33 (xs : List Entry) :
    review check_b507347d699a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b507347d699a_33 x :=
  witness _ _
example : tests check_b507347d699a_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十九条（节选）　县级以上人民政府及其部门应当按照规定及时公开本级政府、部门、单位的国有资产报表。
县级以上职责
-/
def check_b507347d699a_39 : Rule := ⟨.countyUp, "县级以上人民政府及其部门", "按照规定及时公开本级政府、部门、单位的国有资产报表", false⟩
theorem rule_b507347d699a_39 (xs : List Entry) :
    review check_b507347d699a_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b507347d699a_39 x :=
  witness _ _
example : tests check_b507347d699a_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
普遍禁止
-/
def check_6f3bf14badb0_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物", true⟩
theorem rule_6f3bf14badb0_12 (xs : List Entry) :
    review check_6f3bf14badb0_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f3bf14badb0_12 x :=
  witness _ _
example : tests check_6f3bf14badb0_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十三条（节选）　县级以上人民政府及其生态环境、住房城乡建设、卫生健康、教育、广播电视等主管部门应当加强固体废物污染环境防治知识的公益宣传和舆论监督，组织开展固体废物分类处置科普知识宣传教育，倡导文明、绿色、低碳、环保的生产和生活方式。
县级以上职责
-/
def check_6f3bf14badb0_53 : Rule := ⟨.countyUp, "县级以上人民政府及其生态环境、住房城乡建设、卫生健康、教育、广播电视等主管部门", "加强固体废物污染环境防治知识的公益宣传和舆论监督，组织开展固体废物分类处置科普知识宣传教育，倡导文明、绿色、低碳、环保的生产和生活方式", false⟩
theorem rule_6f3bf14badb0_53 (xs : List Entry) :
    review check_6f3bf14badb0_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f3bf14badb0_53 x :=
  witness _ _
example : tests check_6f3bf14badb0_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五条（节选）　县级以上人民政府应当按照生态保护红线要求，将地下水开发利用、节约保护和污染防治的强制性约束控制指标落实情况纳入地方经济社会发展综合评价体系和年度目标责任内容，实行严格考核管理。
县级以上职责
-/
def check_5cbe3c1717c0_5 : Rule := ⟨.countyUp, "县级以上人民政府", "按照生态保护红线要求，将地下水开发利用、节约保护和污染防治的强制性约束控制指标落实情况纳入地方经济社会发展综合评价体系和年度目标责任内容，实行严格考核管理", false⟩
theorem rule_5cbe3c1717c0_5 (xs : List Entry) :
    review check_5cbe3c1717c0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5cbe3c1717c0_5 x :=
  witness _ _
example : tests check_5cbe3c1717c0_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第七条（节选）　县级以上人民政府及其地方金融监督管理部门应当建立健全投诉举报处理机制，公布受理方式，及时调查处理投诉举报情况。
县级以上职责
-/
def check_7c3dff007c0a_7 : Rule := ⟨.countyUp, "县级以上人民政府及其地方金融监督管理部门", "建立健全投诉举报处理机制，公布受理方式，及时调查处理投诉举报情况", false⟩
theorem rule_7c3dff007c0a_7 (xs : List Entry) :
    review check_7c3dff007c0a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c3dff007c0a_7 x :=
  witness _ _
example : tests check_7c3dff007c0a_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第二十三条（节选）　县级以上人民政府应当加强农村信用体系建设，引导和支持各类金融机构发展农户信用贷款，探索农业农村基础设施中长期信贷模式。
县级以上职责
-/
def check_7c3dff007c0a_23 : Rule := ⟨.countyUp, "县级以上人民政府", "加强农村信用体系建设，引导和支持各类金融机构发展农户信用贷款，探索农业农村基础设施中长期信贷模式", false⟩
theorem rule_7c3dff007c0a_23 (xs : List Entry) :
    review check_7c3dff007c0a_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c3dff007c0a_23 x :=
  witness _ _
example : tests check_7c3dff007c0a_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四条（节选）　县级以上人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，保证投入，加强环境执法、监测能力建设，建立和完善大气污染防治工作目标责任制和考核评价制度，并将考核结果向社会公示。
县级以上职责
-/
def check_580eaeaf8397_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将大气污染防治工作纳入国民经济和社会发展规划，保证投入，加强环境执法、监测能力建设，建立和完善大气污染防治工作目标责任制和考核评价制度，并将考核结果向社会公示", false⟩
theorem rule_580eaeaf8397_4 (xs : List Entry) :
    review check_580eaeaf8397_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_580eaeaf8397_4 x :=
  witness _ _
example : tests check_580eaeaf8397_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三十三条（节选）　县级以上人民政府应当依法对天然林保险提供保险费补贴。
县级以上职责
-/
def check_06f6b2a2872b_33 : Rule := ⟨.countyUp, "县级以上人民政府", "依法对天然林保险提供保险费补贴", false⟩
theorem rule_06f6b2a2872b_33 (xs : List Entry) :
    review check_06f6b2a2872b_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06f6b2a2872b_33 x :=
  witness _ _
example : tests check_06f6b2a2872b_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十一条（节选）　县级以上人民政府应当对所属有关部门和下一级人民政府的天然林保护修复职责履行情况及目标完成情况进行监督检查。
县级以上职责
-/
def check_06f6b2a2872b_41 : Rule := ⟨.countyUp, "县级以上人民政府", "对所属有关部门和下一级人民政府的天然林保护修复职责履行情况及目标完成情况进行监督检查", false⟩
theorem rule_06f6b2a2872b_41 (xs : List Entry) :
    review check_06f6b2a2872b_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06f6b2a2872b_41 x :=
  witness _ _
example : tests check_06f6b2a2872b_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第二十四条（节选）　任何组织和个人不得在公共场所、互联网或者利用广播电视、电影、出版物等，以侮辱、诽谤或者其他方式侵害见义勇为人员的名誉、荣誉。
普遍禁止
-/
def check_4ca281ff9f8d_24 : Rule := ⟨.publicActors, "任何组织和个人", "在公共场所、互联网或者利用广播电视、电影、出版物等，以侮辱、诽谤或者其他方式侵害见义勇为人员的名誉、荣誉", true⟩
theorem rule_4ca281ff9f8d_24 (xs : List Entry) :
    review check_4ca281ff9f8d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca281ff9f8d_24 x :=
  witness _ _
example : tests check_4ca281ff9f8d_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第五条（节选）　任何组织或者个人不得利用宗教进行分裂国家、破坏社会秩序、损害公民身体健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益的活动。
普遍禁止
-/
def check_c35710361adb_5 : Rule := ⟨.publicActors, "任何组织或者个人", "利用宗教进行分裂国家、破坏社会秩序、损害公民身体健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益的活动", true⟩
theorem rule_c35710361adb_5 (xs : List Entry) :
    review check_c35710361adb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c35710361adb_5 x :=
  witness _ _
example : tests check_c35710361adb_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第二十八条（节选）　县级以上人民政府、人民法院应当建立中小企业破产联动协调机制，统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高中小企业破产办理便利化程度。
县级以上职责
-/
def check_4bdb5d66fb2b_28 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立中小企业破产联动协调机制，统筹协调破产程序中的企业注销、涉税事项处理、资产处置、职工权益保护等问题，提高中小企业破产办理便利化程度", false⟩
theorem rule_4bdb5d66fb2b_28 (xs : List Entry) :
    review check_4bdb5d66fb2b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bdb5d66fb2b_28 x :=
  witness _ _
example : tests check_4bdb5d66fb2b_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当为中小企业信息化应用提供基础条件，引导基础电信企业、大型互联网龙头企业通过生产协作、开放平台、共享资源等方式支持中小企业发展。
县级以上职责
-/
def check_4bdb5d66fb2b_34 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为中小企业信息化应用提供基础条件，引导基础电信企业、大型互联网龙头企业通过生产协作、开放平台、共享资源等方式支持中小企业发展", false⟩
theorem rule_4bdb5d66fb2b_34 (xs : List Entry) :
    review check_4bdb5d66fb2b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bdb5d66fb2b_34 x :=
  witness _ _
example : tests check_4bdb5d66fb2b_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第四十七条（节选）　县级以上人民政府应当建立健全中小企业服务体系，建设中小企业信息、技术、进出口和数字化转型综合性服务平台，提升中小企业公共服务机构服务能力，为中小企业提供政策咨询、信用服务、创业创新、人才培训、技术支持、市场开拓、法律维权、投资融资等公益性服务，并及时收集中小企业对政府及其有关部门的意见和建议。
县级以上职责
-/
def check_4bdb5d66fb2b_47 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全中小企业服务体系，建设中小企业信息、技术、进出口和数字化转型综合性服务平台，提升中小企业公共服务机构服务能力，为中小企业提供政策咨询、信用服务、创业创新、人才培训、技术支持、市场开拓、法律维权、投资融资等公益性服务，并及时收集中小企业对政府及其有关部门的意见和建议", false⟩
theorem rule_4bdb5d66fb2b_47 (xs : List Entry) :
    review check_4bdb5d66fb2b_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bdb5d66fb2b_47 x :=
  witness _ _
example : tests check_4bdb5d66fb2b_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第五条（节选）　县级以上人民政府应当将义务教育纳入国民经济和社会发展规划，合理配置教育资源，促进城乡之间、区域之间、学校之间义务教育均衡发展，保障所有适龄儿童、少年依法平等享受接受义务教育的权利，落实义务教育的责任。
县级以上职责
-/
def check_d267e6151080_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将义务教育纳入国民经济和社会发展规划，合理配置教育资源，促进城乡之间、区域之间、学校之间义务教育均衡发展，保障所有适龄儿童、少年依法平等享受接受义务教育的权利，落实义务教育的责任", false⟩
theorem rule_d267e6151080_5 (xs : List Entry) :
    review check_d267e6151080_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d267e6151080_5 x :=
  witness _ _
example : tests check_d267e6151080_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第七条（节选）　县级以上人民政府教育督导机构应当建立和完善义务教育督导评估和监测制度，制定本行政区域义务教育督导工作规划并组织实施。
县级以上职责
-/
def check_d267e6151080_7 : Rule := ⟨.countyUp, "县级以上人民政府教育督导机构", "建立和完善义务教育督导评估和监测制度，制定本行政区域义务教育督导工作规划并组织实施", false⟩
theorem rule_d267e6151080_7 (xs : List Entry) :
    review check_d267e6151080_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d267e6151080_7 x :=
  witness _ _
example : tests check_d267e6151080_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十六条（节选）　县级以上人民政府应当根据需要，配套建设义务教育学校校舍。
县级以上职责
-/
def check_d267e6151080_16 : Rule := ⟨.countyUp, "县级以上人民政府", "根据需要，配套建设义务教育学校校舍", false⟩
theorem rule_d267e6151080_16 (xs : List Entry) :
    review check_d267e6151080_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d267e6151080_16 x :=
  witness _ _
example : tests check_d267e6151080_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十九条（节选）　任何单位和个人不得以任何形式强制学校、教师、学生订购教辅材料及报纸杂志。
普遍禁止
-/
def check_d267e6151080_39 : Rule := ⟨.publicActors, "任何单位和个人", "以任何形式强制学校、教师、学生订购教辅材料及报纸杂志", true⟩
theorem rule_d267e6151080_39 (xs : List Entry) :
    review check_d267e6151080_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d267e6151080_39 x :=
  witness _ _
example : tests check_d267e6151080_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第三条（节选）　县级以上人民政府应当将人民防空建设纳入国民经济和社会发展计划。
县级以上职责
-/
def check_b125842349c3_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将人民防空建设纳入国民经济和社会发展计划", false⟩
theorem rule_b125842349c3_3 (xs : List Entry) :
    review check_b125842349c3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b125842349c3_3 x :=
  witness _ _
example : tests check_b125842349c3_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十二条（节选）　任何组织和个人不得强制农业劳动者和农业生产经营组织应用农业技术。
普遍禁止
-/
def check_62363bf19671_22 : Rule := ⟨.publicActors, "任何组织和个人", "强制农业劳动者和农业生产经营组织应用农业技术", true⟩
theorem rule_62363bf19671_22 (xs : List Entry) :
    review check_62363bf19671_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62363bf19671_22 x :=
  witness _ _
example : tests check_62363bf19671_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十条（节选）　各级人民政府应当执行国家和省对农业技术推广机构、农业科研单位和农业院校举办的为农业服务的企业的税收、信贷优惠政策。
各级职责
-/
def check_62363bf19671_30 : Rule := ⟨.localLevels, "各级人民政府", "执行国家和省对农业技术推广机构、农业科研单位和农业院校举办的为农业服务的企业的税收、信贷优惠政策", false⟩
theorem rule_62363bf19671_30 (xs : List Entry) :
    review check_62363bf19671_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62363bf19671_30 x :=
  witness _ _
example : tests check_62363bf19671_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十条（节选）　乡（镇）人民政府、街道办事处应当向达成流转意向的双方提供统一文本格式的流转合同，并指导签订。
乡镇和街道职责
-/
def check_f9e96bf302b1_20 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "向达成流转意向的双方提供统一文本格式的流转合同，并指导签订", false⟩
theorem rule_f9e96bf302b1_20 (xs : List Entry) :
    review check_f9e96bf302b1_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9e96bf302b1_20 x :=
  witness _ _
example : tests check_f9e96bf302b1_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二十二条（节选）　乡（镇）人民政府、街道办事处应当组织协调村（居）民委员会采取有效措施，宣传狂犬病的危害及防控知识，提高狂犬病防控知晓率，做好本辖区流浪犬、猫的收容处置，防止狂犬病传播。
乡镇和街道职责
-/
def check_ea4629deffd2_22 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织协调村（居）民委员会采取有效措施，宣传狂犬病的危害及防控知识，提高狂犬病防控知晓率，做好本辖区流浪犬、猫的收容处置，防止狂犬病传播", false⟩
theorem rule_ea4629deffd2_22 (xs : List Entry) :
    review check_ea4629deffd2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea4629deffd2_22 x :=
  witness _ _
example : tests check_ea4629deffd2_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十四条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_ea4629deffd2_34 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_ea4629deffd2_34 (xs : List Entry) :
    review check_ea4629deffd2_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea4629deffd2_34 x :=
  witness _ _
example : tests check_ea4629deffd2_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第十八条（节选）　居民委员会、村民委员会应当将反家庭暴力作为法治宣传教育的重要内容，并纳入居民公约、村规民约，引导督促居民、村民自觉遵守，维护平等、和睦、文明的家庭关系。
村居委员会职责
-/
def check_9820746e7b81_18 : Rule := ⟨.committees, "居民委员会、村民委员会", "将反家庭暴力作为法治宣传教育的重要内容，并纳入居民公约、村规民约，引导督促居民、村民自觉遵守，维护平等、和睦、文明的家庭关系", false⟩
theorem rule_9820746e7b81_18 (xs : List Entry) :
    review check_9820746e7b81_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9820746e7b81_18 x :=
  witness _ _
example : tests check_9820746e7b81_18 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会及其常务委员会的监督。
县级以上职责
-/
def check_221747cf4789_5 : Rule := ⟨.countyUp, "县级以上人民政府、监察委员会、人民法院、人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会及其常务委员会的监督", false⟩
theorem rule_221747cf4789_5 (xs : List Entry) :
    review check_221747cf4789_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_221747cf4789_5 x :=
  witness _ _
example : tests check_221747cf4789_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第六十条（节选）　县级以上人民政府、监察委员会、人民法院或者人民检察院应当自收到审议意见、执法检查报告之日起三个月内，向本级常务委员会提出研究处理情况报告。
县级以上职责
-/
def check_221747cf4789_60 : Rule := ⟨.countyUp, "县级以上人民政府、监察委员会、人民法院或者人民检察院", "自收到审议意见、执法检查报告之日起三个月内，向本级常务委员会提出研究处理情况报告", false⟩
theorem rule_221747cf4789_60 (xs : List Entry) :
    review check_221747cf4789_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_221747cf4789_60 x :=
  witness _ _
example : tests check_221747cf4789_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十五条（节选）　县级以上人民政府应当实施最严格的耕地保护制度，优化调整农村用地布局，将耕地保有量和永久基本农田保护任务带位置分解下达，落实到具体地块。
县级以上职责
-/
def check_1882bff3fd14_15 : Rule := ⟨.countyUp, "县级以上人民政府", "实施最严格的耕地保护制度，优化调整农村用地布局，将耕地保有量和永久基本农田保护任务带位置分解下达，落实到具体地块", false⟩
theorem rule_1882bff3fd14_15 (xs : List Entry) :
    review check_1882bff3fd14_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1882bff3fd14_15 x :=
  witness _ _
example : tests check_1882bff3fd14_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第六十条（节选）　乡（镇）人民政府、街道办事处应当组织开展土地日常巡查，及时发现和制止土地违法行为。
乡镇和街道职责
-/
def check_1882bff3fd14_60 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织开展土地日常巡查，及时发现和制止土地违法行为", false⟩
theorem rule_1882bff3fd14_60 (xs : List Entry) :
    review check_1882bff3fd14_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1882bff3fd14_60 x :=
  witness _ _
example : tests check_1882bff3fd14_60 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十六条（节选）　村民委员会、居民委员会应当为妇女参与村民自治、居民自治提供便利、创造条件。
村居委员会职责
-/
def check_14f4b20b85f3_16 : Rule := ⟨.committees, "村民委员会、居民委员会", "为妇女参与村民自治、居民自治提供便利、创造条件", false⟩
theorem rule_14f4b20b85f3_16 (xs : List Entry) :
    review check_14f4b20b85f3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14f4b20b85f3_16 x :=
  witness _ _
example : tests check_14f4b20b85f3_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当建立留守未成年人、困境未成年人信息档案，实行动态管理，为家庭教育帮扶和指导提供信息支持。
乡镇和街道职责
-/
def check_46d9e6c60d7d_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立留守未成年人、困境未成年人信息档案，实行动态管理，为家庭教育帮扶和指导提供信息支持", false⟩
theorem rule_46d9e6c60d7d_30 (xs : List Entry) :
    review check_46d9e6c60d7d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46d9e6c60d7d_30 x :=
  witness _ _
example : tests check_46d9e6c60d7d_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助民政部门以及其他有关部门做好慈善相关工作。
乡镇和街道职责
-/
def check_ede803ddb212_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助民政部门以及其他有关部门做好慈善相关工作", false⟩
theorem rule_ede803ddb212_5 (xs : List Entry) :
    review check_ede803ddb212_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ede803ddb212_5 x :=
  witness _ _
example : tests check_ede803ddb212_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第三十四条（节选）　任何组织和个人不得私分、挪用、截留或者侵占慈善财产。
普遍禁止
-/
def check_ede803ddb212_34 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占慈善财产", true⟩
theorem rule_ede803ddb212_34 (xs : List Entry) :
    review check_ede803ddb212_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ede803ddb212_34 x :=
  witness _ _
example : tests check_ede803ddb212_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十四条（节选）　任何单位和个人不得以任何方式为招标人指定招标代理机构。
普遍禁止
-/
def check_cea0dbc5abea_24 : Rule := ⟨.publicActors, "任何单位和个人", "以任何方式为招标人指定招标代理机构", true⟩
theorem rule_cea0dbc5abea_24 (xs : List Entry) :
    review check_cea0dbc5abea_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cea0dbc5abea_24 x :=
  witness _ _
example : tests check_cea0dbc5abea_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十九条（节选）　各级人民政府应当按照属地管理、分级负责的原则，建立健全未成年人防溺水责任制。
各级职责
-/
def check_22c5cd8c48b6_29 : Rule := ⟨.localLevels, "各级人民政府", "按照属地管理、分级负责的原则，建立健全未成年人防溺水责任制", false⟩
theorem rule_22c5cd8c48b6_29 (xs : List Entry) :
    review check_22c5cd8c48b6_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c5cd8c48b6_29 x :=
  witness _ _
example : tests check_22c5cd8c48b6_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十条（节选）　任何组织和个人不得在专门以未成年人为服务对象的网络产品和服务中制作、复制、发布、传播可能影响未成年人身心健康的信息。
普遍禁止
-/
def check_22c5cd8c48b6_40 : Rule := ⟨.publicActors, "任何组织和个人", "在专门以未成年人为服务对象的网络产品和服务中制作、复制、发布、传播可能影响未成年人身心健康的信息", true⟩
theorem rule_22c5cd8c48b6_40 (xs : List Entry) :
    review check_22c5cd8c48b6_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c5cd8c48b6_40 x :=
  witness _ _
example : tests check_22c5cd8c48b6_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十一条（节选）　任何组织或者个人不得以虐待、胁迫等侵害未成年人身心健康的方式对未成年人沉迷网络进行干预。
普遍禁止
-/
def check_22c5cd8c48b6_41 : Rule := ⟨.publicActors, "任何组织或者个人", "以虐待、胁迫等侵害未成年人身心健康的方式对未成年人沉迷网络进行干预", true⟩
theorem rule_22c5cd8c48b6_41 (xs : List Entry) :
    review check_22c5cd8c48b6_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c5cd8c48b6_41 x :=
  witness _ _
example : tests check_22c5cd8c48b6_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十四条（节选）　县级以上人民政府教育、人力资源和社会保障等部门应当发展职业教育，保障未成年人接受职业教育或者职业技能培训，为其创造劳动就业条件。
县级以上职责
-/
def check_22c5cd8c48b6_44 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障等部门", "发展职业教育，保障未成年人接受职业教育或者职业技能培训，为其创造劳动就业条件", false⟩
theorem rule_22c5cd8c48b6_44 (xs : List Entry) :
    review check_22c5cd8c48b6_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c5cd8c48b6_44 x :=
  witness _ _
example : tests check_22c5cd8c48b6_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十七条（节选）　县级以上人民政府及其教育、公安、卫生健康、应急管理等部门应当保障本行政区域内的校园安全，监督和指导学校、幼儿园和托育机构等单位落实校园安全责任，建立突发事件的报告、处置和协调机制。
县级以上职责
-/
def check_22c5cd8c48b6_47 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、公安、卫生健康、应急管理等部门", "保障本行政区域内的校园安全，监督和指导学校、幼儿园和托育机构等单位落实校园安全责任，建立突发事件的报告、处置和协调机制", false⟩
theorem rule_22c5cd8c48b6_47 (xs : List Entry) :
    review check_22c5cd8c48b6_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c5cd8c48b6_47 x :=
  witness _ _
example : tests check_22c5cd8c48b6_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十七条（节选）　县级以上人民政府应当推进已建成设施的无障碍改造。
县级以上职责
-/
def check_bed25dc007e5_47 : Rule := ⟨.countyUp, "县级以上人民政府", "推进已建成设施的无障碍改造", false⟩
theorem rule_bed25dc007e5_47 (xs : List Entry) :
    review check_bed25dc007e5_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bed25dc007e5_47 x :=
  witness _ _
example : tests check_bed25dc007e5_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十二条（节选）　县级以上人民政府及有关部门应当营造公平竞争的市场环境，消除在经营运行、项目建设、招标投标、政府采购等方面对民营经济组织的各项不平等待遇。
县级以上职责
-/
def check_5824505e4a11_12 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "营造公平竞争的市场环境，消除在经营运行、项目建设、招标投标、政府采购等方面对民营经济组织的各项不平等待遇", false⟩
theorem rule_5824505e4a11_12 (xs : List Entry) :
    review check_5824505e4a11_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_12 x :=
  witness _ _
example : tests check_5824505e4a11_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十八条（节选）　县级以上人民政府及发展改革、工业和信息化等有关部门应当落实国家重大发展战略，根据国家和本省发展规划、产业政策以及经济社会发展需要，制定促进民营经济投资政策措施，完善民营经济组织参与重大项目长效机制，引导民营经济组织参与具有陕西特色的现代化产业体系建设。
县级以上职责
-/
def check_5824505e4a11_18 : Rule := ⟨.countyUp, "县级以上人民政府及发展改革、工业和信息化等有关部门", "落实国家重大发展战略，根据国家和本省发展规划、产业政策以及经济社会发展需要，制定促进民营经济投资政策措施，完善民营经济组织参与重大项目长效机制，引导民营经济组织参与具有陕西特色的现代化产业体系建设", false⟩
theorem rule_5824505e4a11_18 (xs : List Entry) :
    review check_5824505e4a11_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_18 x :=
  witness _ _
example : tests check_5824505e4a11_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十九条（节选）　县级以上人民政府及发展改革、商务、科学技术、工业和信息化等有关部门应当建立完善民间资本与项目供需对接服务机制，发布鼓励民营经济投资重大项目信息，定期推出基础设施建设、产业转型升级、产业链群提升、科技创新、公共服务和城镇化补短板等领域项目清单，组织开展项目推介工作，为民营经济组织投资提供规范高效便利的服务。
县级以上职责
-/
def check_5824505e4a11_19 : Rule := ⟨.countyUp, "县级以上人民政府及发展改革、商务、科学技术、工业和信息化等有关部门", "建立完善民间资本与项目供需对接服务机制，发布鼓励民营经济投资重大项目信息，定期推出基础设施建设、产业转型升级、产业链群提升、科技创新、公共服务和城镇化补短板等领域项目清单，组织开展项目推介工作，为民营经济组织投资提供规范高效便利的服务", false⟩
theorem rule_5824505e4a11_19 (xs : List Entry) :
    review check_5824505e4a11_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_19 x :=
  witness _ _
example : tests check_5824505e4a11_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第二十四条（节选）　县级以上人民政府及有关部门应当完善上市后备企业培育机制，为符合条件的民营经济组织在境内外证券交易所上市及在全国中小企业股份转让系统和区域性股权市场挂牌交易提供指导和服务。
县级以上职责
-/
def check_5824505e4a11_24 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "完善上市后备企业培育机制，为符合条件的民营经济组织在境内外证券交易所上市及在全国中小企业股份转让系统和区域性股权市场挂牌交易提供指导和服务", false⟩
theorem rule_5824505e4a11_24 (xs : List Entry) :
    review check_5824505e4a11_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_24 x :=
  witness _ _
example : tests check_5824505e4a11_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第三十条（节选）　县级以上人民政府以及发展改革、科学技术、工业和信息化、财政、国有资产管理等有关部门应当引导国有企业与民营经济组织开展协作配套和协同创新，定期组织开展项目投资、技术对接、场景开放、数据共享等交流活动，促进民营经济组织的产品和服务融入国有企业的产业链供应链体系，推动国有企业与民营经济组织协同发展。
县级以上职责
-/
def check_5824505e4a11_30 : Rule := ⟨.countyUp, "县级以上人民政府以及发展改革、科学技术、工业和信息化、财政、国有资产管理等有关部门", "引导国有企业与民营经济组织开展协作配套和协同创新，定期组织开展项目投资、技术对接、场景开放、数据共享等交流活动，促进民营经济组织的产品和服务融入国有企业的产业链供应链体系，推动国有企业与民营经济组织协同发展", false⟩
theorem rule_5824505e4a11_30 (xs : List Entry) :
    review check_5824505e4a11_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_30 x :=
  witness _ _
example : tests check_5824505e4a11_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第三十六条（节选）　县级以上人民政府及有关部门应当依托省、设区的市统建的智能算力和模型资源开展政务服务赋能行动，提升审批服务集中办理效率。
县级以上职责
-/
def check_5824505e4a11_36 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "依托省、设区的市统建的智能算力和模型资源开展政务服务赋能行动，提升审批服务集中办理效率", false⟩
theorem rule_5824505e4a11_36 (xs : List Entry) :
    review check_5824505e4a11_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5824505e4a11_36 x :=
  witness _ _
example : tests check_5824505e4a11_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第十六条（节选）　村民委员会、居民委员会应当加强对村民、居民和本区域流动人口的禁毒宣传教育。
村居委员会职责
-/
def check_22c99d627fbe_16 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强对村民、居民和本区域流动人口的禁毒宣传教育", false⟩
theorem rule_22c99d627fbe_16 (xs : List Entry) :
    review check_22c99d627fbe_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c99d627fbe_16 x :=
  witness _ _
example : tests check_22c99d627fbe_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第四十八条（节选）　县级以上人民政府及其卫生健康、公安、司法行政等部门应当支持有条件的医疗机构开设戒毒治疗，支持有条件的强制隔离戒毒场所向社会提供自愿戒毒治疗。
县级以上职责
-/
def check_22c99d627fbe_48 : Rule := ⟨.countyUp, "县级以上人民政府及其卫生健康、公安、司法行政等部门", "支持有条件的医疗机构开设戒毒治疗，支持有条件的强制隔离戒毒场所向社会提供自愿戒毒治疗", false⟩
theorem rule_22c99d627fbe_48 (xs : List Entry) :
    review check_22c99d627fbe_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c99d627fbe_48 x :=
  witness _ _
example : tests check_22c99d627fbe_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第七条（节选）　任何单位和个人不得侵占和破坏种质资源库、保护区和保护地。
普遍禁止
-/
def check_ca61f025824a_7 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和破坏种质资源库、保护区和保护地", true⟩
theorem rule_ca61f025824a_7 (xs : List Entry) :
    review check_ca61f025824a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca61f025824a_7 x :=
  witness _ _
example : tests check_ca61f025824a_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十四条（节选）　居民委员会和村民委员会应当配合人民政府及其有关部门做好突发事件应对工作。
村居委员会职责
-/
def check_8aee92e0b832_14 : Rule := ⟨.committees, "居民委员会和村民委员会", "配合人民政府及其有关部门做好突发事件应对工作", false⟩
theorem rule_8aee92e0b832_14 (xs : List Entry) :
    review check_8aee92e0b832_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_14 x :=
  witness _ _
example : tests check_8aee92e0b832_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十七条（节选）　县级以上人民政府应当制定突发事件总体应急预案，组织制定自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件专项应急预案。
县级以上职责
-/
def check_8aee92e0b832_17 : Rule := ⟨.countyUp, "县级以上人民政府", "制定突发事件总体应急预案，组织制定自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件专项应急预案", false⟩
theorem rule_8aee92e0b832_17 (xs : List Entry) :
    review check_8aee92e0b832_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_17 x :=
  witness _ _
example : tests check_8aee92e0b832_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十六条（节选）　县级以上人民政府应当与有关企业签订协议，保障应急救援物资、应急处置装备和生活必需品的生产、供给。
县级以上职责
-/
def check_8aee92e0b832_26 : Rule := ⟨.countyUp, "县级以上人民政府", "与有关企业签订协议，保障应急救援物资、应急处置装备和生活必需品的生产、供给", false⟩
theorem rule_8aee92e0b832_26 (xs : List Entry) :
    review check_8aee92e0b832_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_26 x :=
  witness _ _
example : tests check_8aee92e0b832_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十七条（节选）　各级人民政府应当将城镇各类广场、绿地、体育场、公园、公共人防工程、学校操场等适宜场所，确定为紧急疏散避难场所。
各级职责
-/
def check_8aee92e0b832_27 : Rule := ⟨.localLevels, "各级人民政府", "将城镇各类广场、绿地、体育场、公园、公共人防工程、学校操场等适宜场所，确定为紧急疏散避难场所", false⟩
theorem rule_8aee92e0b832_27 (xs : List Entry) :
    review check_8aee92e0b832_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_27 x :=
  witness _ _
example : tests check_8aee92e0b832_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十一条（节选）　县级以上人民政府应当按照规定向社会公布已登记的危险源、危险区域。
县级以上职责
-/
def check_8aee92e0b832_31 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定向社会公布已登记的危险源、危险区域", false⟩
theorem rule_8aee92e0b832_31 (xs : List Entry) :
    review check_8aee92e0b832_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_31 x :=
  witness _ _
example : tests check_8aee92e0b832_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十条（节选）　县级以上人民政府应当按照《中华人民共和国突发事件应对法》第四十四条、第四十五条的规定采取相应预警级别的措施。
县级以上职责
-/
def check_8aee92e0b832_40 : Rule := ⟨.countyUp, "县级以上人民政府", "按照《中华人民共和国突发事件应对法》第四十四条、第四十五条的规定采取相应预警级别的措施", false⟩
theorem rule_8aee92e0b832_40 (xs : List Entry) :
    review check_8aee92e0b832_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_40 x :=
  witness _ _
example : tests check_8aee92e0b832_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十六条（节选）　任何单位和个人不得编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
普遍禁止
-/
def check_8aee92e0b832_46 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关突发事件事态发展或者应急处置工作的虚假信息", true⟩
theorem rule_8aee92e0b832_46 (xs : List Entry) :
    review check_8aee92e0b832_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8aee92e0b832_46 x :=
  witness _ _
example : tests check_8aee92e0b832_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责做好粮食安全保障相关工作。
乡镇和街道职责
-/
def check_835ba899f1a9_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好粮食安全保障相关工作", false⟩
theorem rule_835ba899f1a9_3 (xs : List Entry) :
    review check_835ba899f1a9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_835ba899f1a9_3 x :=
  witness _ _
example : tests check_835ba899f1a9_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第三十二条（节选）　县级以上人民政府应当定期组织开展粮食应急预案演练和培训。
县级以上职责
-/
def check_835ba899f1a9_32 : Rule := ⟨.countyUp, "县级以上人民政府", "定期组织开展粮食应急预案演练和培训", false⟩
theorem rule_835ba899f1a9_32 (xs : List Entry) :
    review check_835ba899f1a9_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_835ba899f1a9_32 x :=
  witness _ _
example : tests check_835ba899f1a9_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第二十三条（节选）　县级以上人民政府及其教育、公安、交通运输、文化和旅游、卫生健康、应急管理等部门应当支持红十字会建立生命教育基地、开展群众性应急救护培训。
县级以上职责
-/
def check_16098ed68b90_23 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、公安、交通运输、文化和旅游、卫生健康、应急管理等部门", "支持红十字会建立生命教育基地、开展群众性应急救护培训", false⟩
theorem rule_16098ed68b90_23 (xs : List Entry) :
    review check_16098ed68b90_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16098ed68b90_23 x :=
  witness _ _
example : tests check_16098ed68b90_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十三条（节选）　县级以上人民政府各业务主管部门应当配备专职或兼职统计检查员，协助本级人民政府统计机构监督检查本部门、本系统统计法律、法规的贯彻实施情况。
县级以上职责
-/
def check_6130e969ab9d_13 : Rule := ⟨.countyUp, "县级以上人民政府各业务主管部门", "配备专职或兼职统计检查员，协助本级人民政府统计机构监督检查本部门、本系统统计法律、法规的贯彻实施情况", false⟩
theorem rule_6130e969ab9d_13 (xs : List Entry) :
    review check_6130e969ab9d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6130e969ab9d_13 x :=
  witness _ _
example : tests check_6130e969ab9d_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十五条（节选）　各级人民政府统计机构应当做好统计信息咨询服务工作，利用统计信息为公众服务。
各级职责
-/
def check_6130e969ab9d_15 : Rule := ⟨.localLevels, "各级人民政府统计机构", "做好统计信息咨询服务工作，利用统计信息为公众服务", false⟩
theorem rule_6130e969ab9d_15 (xs : List Entry) :
    review check_6130e969ab9d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6130e969ab9d_15 x :=
  witness _ _
example : tests check_6130e969ab9d_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四条（节选）　各级人民政府应当建立健全以社会保险、社会救助、社会福利为基础，城乡统筹的老年人社会保障制度和以居家为基础、社区为依托、机构为支撑的社会养老服务体系，逐步提高对老年人的保障和服务水平，改善保障老年人生活、健康、安全以及参与社会发展的条件，实现老有所养、老有所医、老有所为、老有所学、老有所乐。
各级职责
-/
def check_d8db80da7842_4 : Rule := ⟨.localLevels, "各级人民政府", "建立健全以社会保险、社会救助、社会福利为基础，城乡统筹的老年人社会保障制度和以居家为基础、社区为依托、机构为支撑的社会养老服务体系，逐步提高对老年人的保障和服务水平，改善保障老年人生活、健康、安全以及参与社会发展的条件，实现老有所养、老有所医、老有所为、老有所学、老有所乐", false⟩
theorem rule_d8db80da7842_4 (xs : List Entry) :
    review check_d8db80da7842_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_4 x :=
  witness _ _
example : tests check_d8db80da7842_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定人员负责老年人权益保障工作。
乡镇和街道职责
-/
def check_d8db80da7842_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员负责老年人权益保障工作", false⟩
theorem rule_d8db80da7842_6 (xs : List Entry) :
    review check_d8db80da7842_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_6 x :=
  witness _ _
example : tests check_d8db80da7842_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第八条（节选）　居民委员会、村民委员会应当开展敬老、养老、助老的宣传教育活动，通过居民公约、村规民约，形成尊重、关心、帮助老年人的行为规范和社会风尚。
村居委员会职责
-/
def check_d8db80da7842_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "开展敬老、养老、助老的宣传教育活动，通过居民公约、村规民约，形成尊重、关心、帮助老年人的行为规范和社会风尚", false⟩
theorem rule_d8db80da7842_8 (xs : List Entry) :
    review check_d8db80da7842_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_8 x :=
  witness _ _
example : tests check_d8db80da7842_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十九条（节选）　县级以上人民政府对社会力量举办的非营利性养老机构应当建立建设和运营补贴制度，并根据当地经济社会发展状况，逐步提高补贴标准。
县级以上职责
-/
def check_d8db80da7842_39 : Rule := ⟨.countyUp, "县级以上人民政府对社会力量举办的非营利性养老机构", "建立建设和运营补贴制度，并根据当地经济社会发展状况，逐步提高补贴标准", false⟩
theorem rule_d8db80da7842_39 (xs : List Entry) :
    review check_d8db80da7842_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_39 x :=
  witness _ _
example : tests check_d8db80da7842_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第四十二条（节选）　县级以上人民政府应当对开设养老服务专业和课程的各级各类院校和相关机构给予扶持和补贴，培训费用由政府承担。
县级以上职责
-/
def check_d8db80da7842_42 : Rule := ⟨.countyUp, "县级以上人民政府", "对开设养老服务专业和课程的各级各类院校和相关机构给予扶持和补贴，培训费用由政府承担", false⟩
theorem rule_d8db80da7842_42 (xs : List Entry) :
    review check_d8db80da7842_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_42 x :=
  witness _ _
example : tests check_d8db80da7842_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十九条（节选）　各级人民政府和居民委员会、村民委员会应当为老年人发挥专长，参与经济、政治、文化和社会生活创造条件。
各级职责
-/
def check_d8db80da7842_59 : Rule := ⟨.localLevels, "各级人民政府和居民委员会、村民委员会", "为老年人发挥专长，参与经济、政治、文化和社会生活创造条件", false⟩
theorem rule_d8db80da7842_59 (xs : List Entry) :
    review check_d8db80da7842_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8db80da7842_59 x :=
  witness _ _
example : tests check_d8db80da7842_59 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当对产教融合型企业按照规定落实项目、金融、税收、财政、土地、信用等支持政策。
县级以上职责
-/
def check_732fcf0854bd_21 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对产教融合型企业按照规定落实项目、金融、税收、财政、土地、信用等支持政策", false⟩
theorem rule_732fcf0854bd_21 (xs : List Entry) :
    review check_732fcf0854bd_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_732fcf0854bd_21 x :=
  witness _ _
example : tests check_732fcf0854bd_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第四十七条（节选）　任何单位和个人不得截留、挪用、克扣职业教育经费和学费。
普遍禁止
-/
def check_732fcf0854bd_47 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用、克扣职业教育经费和学费", true⟩
theorem rule_732fcf0854bd_47 (xs : List Entry) :
    review check_732fcf0854bd_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_732fcf0854bd_47 x :=
  witness _ _
example : tests check_732fcf0854bd_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十四条（节选）　任何组织和个人不得强迫或者阻碍承包方转让草原承包经营权。
普遍禁止
-/
def check_f7d01ea47b07_14 : Rule := ⟨.publicActors, "任何组织和个人", "强迫或者阻碍承包方转让草原承包经营权", true⟩
theorem rule_f7d01ea47b07_14 (xs : List Entry) :
    review check_f7d01ea47b07_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d01ea47b07_14 x :=
  witness _ _
example : tests check_f7d01ea47b07_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十七条（节选）　任何单位和个人不得擅自改变基本草原的性质和用途。
普遍禁止
-/
def check_f7d01ea47b07_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变基本草原的性质和用途", true⟩
theorem rule_f7d01ea47b07_37 (xs : List Entry) :
    review check_f7d01ea47b07_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d01ea47b07_37 x :=
  witness _ _
example : tests check_f7d01ea47b07_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三条（节选）　县级以上人民政府应当建立道路交通安全责任制、道路交通安全工作协调机制和突发事件交通保障机制，完善道路交通安全设施，协调解决道路交通安全管理工作中的重大问题，保障道路交通安全管理工作的机构、人员、经费与经济社会发展相适应，提高道路交通安全管理现代化水平。
县级以上职责
-/
def check_d4eb0b0ee6bd_3 : Rule := ⟨.countyUp, "县级以上人民政府", "建立道路交通安全责任制、道路交通安全工作协调机制和突发事件交通保障机制，完善道路交通安全设施，协调解决道路交通安全管理工作中的重大问题，保障道路交通安全管理工作的机构、人员、经费与经济社会发展相适应，提高道路交通安全管理现代化水平", false⟩
theorem rule_d4eb0b0ee6bd_3 (xs : List Entry) :
    review check_d4eb0b0ee6bd_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4eb0b0ee6bd_3 x :=
  witness _ _
example : tests check_d4eb0b0ee6bd_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十二条（节选）　县级以上人民政府交通运输、市容环境卫生、建设、公安机关交通管理和城市综合执法部门应当加强建筑垃圾清运车的监督管理。
县级以上职责
-/
def check_d4eb0b0ee6bd_12 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、市容环境卫生、建设、公安机关交通管理和城市综合执法部门", "加强建筑垃圾清运车的监督管理", false⟩
theorem rule_d4eb0b0ee6bd_12 (xs : List Entry) :
    review check_d4eb0b0ee6bd_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4eb0b0ee6bd_12 x :=
  witness _ _
example : tests check_d4eb0b0ee6bd_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第四条（节选）　县级以上人民政府应当根据需要，确定野生动物保护管理的专管或者兼管机构。
县级以上职责
-/
def check_0c9f6a7a60d7_4 : Rule := ⟨.countyUp, "县级以上人民政府", "根据需要，确定野生动物保护管理的专管或者兼管机构", false⟩
theorem rule_0c9f6a7a60d7_4 (xs : List Entry) :
    review check_0c9f6a7a60d7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c9f6a7a60d7_4 x :=
  witness _ _
example : tests check_0c9f6a7a60d7_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十五条（节选）　任何单位和个人不得擅自改变河流规划治导线和河水流向。
普遍禁止
-/
def check_0fe6b905fee2_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变河流规划治导线和河水流向", true⟩
theorem rule_0fe6b905fee2_15 (xs : List Entry) :
    review check_0fe6b905fee2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fe6b905fee2_15 x :=
  witness _ _
example : tests check_0fe6b905fee2_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当对其开展工作提供必要的条件。
乡镇和街道职责
-/
def check_75cde207c4a6_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对其开展工作提供必要的条件", false⟩
theorem rule_75cde207c4a6_6 (xs : List Entry) :
    review check_75cde207c4a6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75cde207c4a6_6 x :=
  witness _ _
example : tests check_75cde207c4a6_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当对本辖区内的食草牲畜存栏数进行全面统计，建立养殖户管理档案，充分利用信息化手段，推行封山禁牧日常工作动态管理。
乡镇和街道职责
-/
def check_75cde207c4a6_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对本辖区内的食草牲畜存栏数进行全面统计，建立养殖户管理档案，充分利用信息化手段，推行封山禁牧日常工作动态管理", false⟩
theorem rule_75cde207c4a6_15 (xs : List Entry) :
    review check_75cde207c4a6_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75cde207c4a6_15 x :=
  witness _ _
example : tests check_75cde207c4a6_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省封山禁牧条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201743438e3467a63
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当根据区域特点制定相应扶持政策，支持、鼓励通过农民专业合作社等方式引导饲草种植加工，规范圈舍，改良品种，逐步推进农业养殖现代化发展。
县级以上职责
-/
def check_75cde207c4a6_16 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "根据区域特点制定相应扶持政策，支持、鼓励通过农民专业合作社等方式引导饲草种植加工，规范圈舍，改良品种，逐步推进农业养殖现代化发展", false⟩
theorem rule_75cde207c4a6_16 (xs : List Entry) :
    review check_75cde207c4a6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75cde207c4a6_16 x :=
  witness _ _
example : tests check_75cde207c4a6_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好就业政策宣传、就业失业人员统计等促进就业方面的工作。
乡镇和街道职责
-/
def check_561be661a124_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好就业政策宣传、就业失业人员统计等促进就业方面的工作", false⟩
theorem rule_561be661a124_5 (xs : List Entry) :
    review check_561be661a124_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_561be661a124_5 x :=
  witness _ _
example : tests check_561be661a124_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十四条（节选）　任何组织和个人不得擅自移动、损毁、拆除延安革命旧址的保护标志和界碑。
普遍禁止
-/
def check_d3a5f625d69f_14 : Rule := ⟨.publicActors, "任何组织和个人", "擅自移动、损毁、拆除延安革命旧址的保护标志和界碑", true⟩
theorem rule_d3a5f625d69f_14 (xs : List Entry) :
    review check_d3a5f625d69f_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3a5f625d69f_14 x :=
  witness _ _
example : tests check_d3a5f625d69f_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁重点保护建筑标志。
普遍禁止
-/
def check_08393770acca_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁重点保护建筑标志", true⟩
theorem rule_08393770acca_12 (xs : List Entry) :
    review check_08393770acca_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08393770acca_12 x :=
  witness _ _
example : tests check_08393770acca_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十五条（节选）　各级人民政府及其组成部门应当根据国土空间规划统筹安排各类建设活动，有序推进城镇化进程，合理确定拆迁和建设规模，充分利用既有建筑，节约社会资源。
各级职责
-/
def check_08393770acca_25 : Rule := ⟨.localLevels, "各级人民政府及其组成部门", "根据国土空间规划统筹安排各类建设活动，有序推进城镇化进程，合理确定拆迁和建设规模，充分利用既有建筑，节约社会资源", false⟩
theorem rule_08393770acca_25 (xs : List Entry) :
    review check_08393770acca_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08393770acca_25 x :=
  witness _ _
example : tests check_08393770acca_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处应当予以协助。
乡镇和街道职责
-/
def check_bdb3d05b3392_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "予以协助", false⟩
theorem rule_bdb3d05b3392_12 (xs : List Entry) :
    review check_bdb3d05b3392_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_12 x :=
  witness _ _
example : tests check_bdb3d05b3392_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十三条（节选）　县级以上人民政府征兵办公室应当在审定新兵前集中组织体格检查合格、政治考核通过的人员进行役前教育。
县级以上职责
-/
def check_bdb3d05b3392_23 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "在审定新兵前集中组织体格检查合格、政治考核通过的人员进行役前教育", false⟩
theorem rule_bdb3d05b3392_23 (xs : List Entry) :
    review check_bdb3d05b3392_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_23 x :=
  witness _ _
example : tests check_bdb3d05b3392_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十五条（节选）　县级以上人民政府征兵办公室应当组织召开会议集体审定新兵，择优确定拟批准服现役的应征公民，并合理分配入伍去向。
县级以上职责
-/
def check_bdb3d05b3392_25 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "组织召开会议集体审定新兵，择优确定拟批准服现役的应征公民，并合理分配入伍去向", false⟩
theorem rule_bdb3d05b3392_25 (xs : List Entry) :
    review check_bdb3d05b3392_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_25 x :=
  witness _ _
example : tests check_bdb3d05b3392_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第二十九条（节选）　县级以上人民政府征兵办公室应当严格执行廉洁征兵制度，建立体格检查、政治考核异议申诉机制，落实公开公示要求，畅通投诉、举报渠道，及时处理违法违规问题。
县级以上职责
-/
def check_bdb3d05b3392_29 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "严格执行廉洁征兵制度，建立体格检查、政治考核异议申诉机制，落实公开公示要求，畅通投诉、举报渠道，及时处理违法违规问题", false⟩
theorem rule_bdb3d05b3392_29 (xs : List Entry) :
    review check_bdb3d05b3392_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_29 x :=
  witness _ _
example : tests check_bdb3d05b3392_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十条（节选）　县级以上人民政府征兵办公室应当与新兵训练机构和部队接（领）兵人员商定档案交接和人员接收等具体事宜，组织兵役机关和有关部门依法做好新兵交接运输工作。
县级以上职责
-/
def check_bdb3d05b3392_30 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "与新兵训练机构和部队接（领）兵人员商定档案交接和人员接收等具体事宜，组织兵役机关和有关部门依法做好新兵交接运输工作", false⟩
theorem rule_bdb3d05b3392_30 (xs : List Entry) :
    review check_bdb3d05b3392_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_30 x :=
  witness _ _
example : tests check_bdb3d05b3392_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十六条（节选）　县级以上人民政府征兵办公室应当组织教育、公安、卫生健康等部门对当年退兵情况进行调查核实，按照有关规定认定责任。
县级以上职责
-/
def check_bdb3d05b3392_36 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "组织教育、公安、卫生健康等部门对当年退兵情况进行调查核实，按照有关规定认定责任", false⟩
theorem rule_bdb3d05b3392_36 (xs : List Entry) :
    review check_bdb3d05b3392_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb3d05b3392_36 x :=
  witness _ _
example : tests check_bdb3d05b3392_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当协助开展应急演练，并提供必要的便利条件。
乡镇和街道职责
-/
def check_66410aa3f088_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助开展应急演练，并提供必要的便利条件", false⟩
theorem rule_66410aa3f088_33 (xs : List Entry) :
    review check_66410aa3f088_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66410aa3f088_33 x :=
  witness _ _
example : tests check_66410aa3f088_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当发挥投资、税费、价格等政策的引导和调控作用，扶持新型墙体材料生产企业发展。
县级以上职责
-/
def check_0dc05f45e9b9_12 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "发挥投资、税费、价格等政策的引导和调控作用，扶持新型墙体材料生产企业发展", false⟩
theorem rule_0dc05f45e9b9_12 (xs : List Entry) :
    review check_0dc05f45e9b9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0dc05f45e9b9_12 x :=
  witness _ _
example : tests check_0dc05f45e9b9_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六条（节选）　县级以上人民政府其他相关部门应当按照各自职责，做好旅游业发展的有关工作。
县级以上职责
-/
def check_115f71d614de_6 : Rule := ⟨.countyUp, "县级以上人民政府其他相关部门", "按照各自职责，做好旅游业发展的有关工作", false⟩
theorem rule_115f71d614de_6 (xs : List Entry) :
    review check_115f71d614de_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_6 x :=
  witness _ _
example : tests check_115f71d614de_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十四条（节选）　各级人民政府应当对本级人民政府编制的旅游发展规划和专项规划及时予以公布。
各级职责
-/
def check_115f71d614de_14 : Rule := ⟨.localLevels, "各级人民政府", "对本级人民政府编制的旅游发展规划和专项规划及时予以公布", false⟩
theorem rule_115f71d614de_14 (xs : List Entry) :
    review check_115f71d614de_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_14 x :=
  witness _ _
example : tests check_115f71d614de_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十七条（节选）　任何单位和个人不得限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动。
普遍禁止
-/
def check_115f71d614de_17 : Rule := ⟨.publicActors, "任何单位和个人", "限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动", true⟩
theorem rule_115f71d614de_17 (xs : List Entry) :
    review check_115f71d614de_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_17 x :=
  witness _ _
example : tests check_115f71d614de_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十九条（节选）　县级以上人民政府应当引导金融机构创新发展符合旅游业特点的信贷产品和模式，鼓励和支持省内旅游企业按照国家有关规定申报上市，发行企业债、公司债、短期融资券、中期票据、中小企业集合票据等债券，面向资本市场直接融资，鼓励和支持保险机构创新旅游保险产品和服务。
县级以上职责
-/
def check_115f71d614de_19 : Rule := ⟨.countyUp, "县级以上人民政府", "引导金融机构创新发展符合旅游业特点的信贷产品和模式，鼓励和支持省内旅游企业按照国家有关规定申报上市，发行企业债、公司债、短期融资券、中期票据、中小企业集合票据等债券，面向资本市场直接融资，鼓励和支持保险机构创新旅游保险产品和服务", false⟩
theorem rule_115f71d614de_19 (xs : List Entry) :
    review check_115f71d614de_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_19 x :=
  witness _ _
example : tests check_115f71d614de_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十条（节选）　任何单位和个人不得在旅游景区内非法采石、开矿、挖沙、取土、建坟、伐木、烧荒、捕猎、倾倒废弃物、排放污染物以及建设损害生态环境、破坏旅游资源的项目。
普遍禁止
-/
def check_115f71d614de_30 : Rule := ⟨.publicActors, "任何单位和个人", "在旅游景区内非法采石、开矿、挖沙、取土、建坟、伐木、烧荒、捕猎、倾倒废弃物、排放污染物以及建设损害生态环境、破坏旅游资源的项目", true⟩
theorem rule_115f71d614de_30 (xs : List Entry) :
    review check_115f71d614de_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_30 x :=
  witness _ _
example : tests check_115f71d614de_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十九条（节选）　乡镇人民政府、街道办事处应当加强对乡村旅游经营者的旅游安全教育和监督检查。
乡镇和街道职责
-/
def check_115f71d614de_59 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对乡村旅游经营者的旅游安全教育和监督检查", false⟩
theorem rule_115f71d614de_59 (xs : List Entry) :
    review check_115f71d614de_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_59 x :=
  witness _ _
example : tests check_115f71d614de_59 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十九条（节选）　县级以上人民政府应当建立健全统筹协调、部门联动、属地管理、常态监管的旅游综合执法体制，完善旅游执法信息共享机制，维护旅游市场秩序。
县级以上职责
-/
def check_115f71d614de_69 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全统筹协调、部门联动、属地管理、常态监管的旅游综合执法体制，完善旅游执法信息共享机制，维护旅游市场秩序", false⟩
theorem rule_115f71d614de_69 (xs : List Entry) :
    review check_115f71d614de_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_115f71d614de_69 x :=
  witness _ _
example : tests check_115f71d614de_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十八条（节选）　任何单位或者个人不得擅自使用具有无线电信号阻断能力的无线电发射设备。
普遍禁止
-/
def check_7b73e7fdc556_28 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自使用具有无线电信号阻断能力的无线电发射设备", true⟩
theorem rule_7b73e7fdc556_28 (xs : List Entry) :
    review check_7b73e7fdc556_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b73e7fdc556_28 x :=
  witness _ _
example : tests check_7b73e7fdc556_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第四十一条（节选）　任何单位或者个人不得违反规定采伐、挖掘、捡拾、存放、出售、收购、加工和利用疫木。
普遍禁止
-/
def check_c71534bd0c83_41 : Rule := ⟨.publicActors, "任何单位或者个人", "违反规定采伐、挖掘、捡拾、存放、出售、收购、加工和利用疫木", true⟩
theorem rule_c71534bd0c83_41 (xs : List Entry) :
    review check_c71534bd0c83_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c71534bd0c83_41 x :=
  witness _ _
example : tests check_c71534bd0c83_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第七条（节选）　县级以上人民政府及其果业、科技行政主管部门应当支持果业科技创新和技术推广，推进果业科技成果转化，提升果品质量安全和附加值。
县级以上职责
-/
def check_b0d0a0fc89a5_7 : Rule := ⟨.countyUp, "县级以上人民政府及其果业、科技行政主管部门", "支持果业科技创新和技术推广，推进果业科技成果转化，提升果品质量安全和附加值", false⟩
theorem rule_b0d0a0fc89a5_7 (xs : List Entry) :
    review check_b0d0a0fc89a5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b0d0a0fc89a5_7 x :=
  witness _ _
example : tests check_b0d0a0fc89a5_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十六条（节选）　任何单位或者个人不得据为己有或者拒绝归档。
普遍禁止
-/
def check_39788490fa08_16 : Rule := ⟨.publicActors, "任何单位或者个人", "据为己有或者拒绝归档", true⟩
theorem rule_39788490fa08_16 (xs : List Entry) :
    review check_39788490fa08_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39788490fa08_16 x :=
  witness _ _
example : tests check_39788490fa08_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十二条（节选）　各级人民政府应当建立健全森林防火责任制，根据森林火险预报和森林火灾应急预案，采取必要的预防和应急准备措施，做好森林防火相关工作。
各级职责
-/
def check_d5a3e04a9e1a_22 : Rule := ⟨.localLevels, "各级人民政府", "建立健全森林防火责任制，根据森林火险预报和森林火灾应急预案，采取必要的预防和应急准备措施，做好森林防火相关工作", false⟩
theorem rule_d5a3e04a9e1a_22 (xs : List Entry) :
    review check_d5a3e04a9e1a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5a3e04a9e1a_22 x :=
  witness _ _
example : tests check_d5a3e04a9e1a_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第三条（节选）　县级以上人民政府应当坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展规划，保证民办学校与公办学校具有同等的法律地位，保障民办学校办学的自主权。
县级以上职责
-/
def check_87562f6119c7_3 : Rule := ⟨.countyUp, "县级以上人民政府", "坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展规划，保证民办学校与公办学校具有同等的法律地位，保障民办学校办学的自主权", false⟩
theorem rule_87562f6119c7_3 (xs : List Entry) :
    review check_87562f6119c7_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87562f6119c7_3 x :=
  witness _ _
example : tests check_87562f6119c7_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第十一条（节选）　任何组织和个人不得向未经批准的境外组织、机构和个人提供气候资源探测资料。
普遍禁止
-/
def check_d97334135891_11 : Rule := ⟨.publicActors, "任何组织和个人", "向未经批准的境外组织、机构和个人提供气候资源探测资料", true⟩
theorem rule_d97334135891_11 (xs : List Entry) :
    review check_d97334135891_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d97334135891_11 x :=
  witness _ _
example : tests check_d97334135891_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第三十二条（节选）　县级以上人民政府及农业、林业、果业等有关行政主管部门应当根据农业气候资源区划，调整农业产业结构，结合当地气候资源特点，引导农民和农业经营主体发展设施农业、特色农业、观光农业，促进乡村振兴。
县级以上职责
-/
def check_d97334135891_32 : Rule := ⟨.countyUp, "县级以上人民政府及农业、林业、果业等有关行政主管部门", "根据农业气候资源区划，调整农业产业结构，结合当地气候资源特点，引导农民和农业经营主体发展设施农业、特色农业、观光农业，促进乡村振兴", false⟩
theorem rule_d97334135891_32 (xs : List Entry) :
    review check_d97334135891_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d97334135891_32 x :=
  witness _ _
example : tests check_d97334135891_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第三条（节选）　县级以上人民政府应当加强对气象工作的领导和协调，建立行业气象统筹发展机制，建立健全防御气象灾害服务体系，发挥气象事业为经济和社会发展、国防建设、政府决策和人民生活服务的功能。
县级以上职责
-/
def check_b8f78d49542e_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对气象工作的领导和协调，建立行业气象统筹发展机制，建立健全防御气象灾害服务体系，发挥气象事业为经济和社会发展、国防建设、政府决策和人民生活服务的功能", false⟩
theorem rule_b8f78d49542e_3 (xs : List Entry) :
    review check_b8f78d49542e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8f78d49542e_3 x :=
  witness _ _
example : tests check_b8f78d49542e_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第八条（节选）　县级以上人民政府应当将地方气象事业所需的基本建设投资、有关事业经费和专项经费列入本级国民经济和社会发展计划及财政预算，确保地方气象事业与国家气象事业协调发展。
县级以上职责
-/
def check_b8f78d49542e_8 : Rule := ⟨.countyUp, "县级以上人民政府", "将地方气象事业所需的基本建设投资、有关事业经费和专项经费列入本级国民经济和社会发展计划及财政预算，确保地方气象事业与国家气象事业协调发展", false⟩
theorem rule_b8f78d49542e_8 (xs : List Entry) :
    review check_b8f78d49542e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8f78d49542e_8 x :=
  witness _ _
example : tests check_b8f78d49542e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十条（节选）　各级人民政府应当根据需要，逐步增加气象观测站点。
各级职责
-/
def check_b8f78d49542e_10 : Rule := ⟨.localLevels, "各级人民政府", "根据需要，逐步增加气象观测站点", false⟩
theorem rule_b8f78d49542e_10 (xs : List Entry) :
    review check_b8f78d49542e_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8f78d49542e_10 x :=
  witness _ _
example : tests check_b8f78d49542e_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第七条（节选）　村民委员会、居民委员会应当协助当地人民政府做好气象灾害防御知识宣传、应急演练、人员转移、自救互救等相关工作。
村居委员会职责
-/
def check_12e4d23439a2_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助当地人民政府做好气象灾害防御知识宣传、应急演练、人员转移、自救互救等相关工作", false⟩
theorem rule_12e4d23439a2_7 (xs : List Entry) :
    review check_12e4d23439a2_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12e4d23439a2_7 x :=
  witness _ _
example : tests check_12e4d23439a2_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十四条（节选）　各级人民政府应当鼓励水工程受益区的群众为改善农业生产条件和发展农村经济投资投劳，兴办和维护水工程。
各级职责
-/
def check_7b5cea3799a4_14 : Rule := ⟨.localLevels, "各级人民政府", "鼓励水工程受益区的群众为改善农业生产条件和发展农村经济投资投劳，兴办和维护水工程", false⟩
theorem rule_7b5cea3799a4_14 (xs : List Entry) :
    review check_7b5cea3799a4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b5cea3799a4_14 x :=
  witness _ _
example : tests check_7b5cea3799a4_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三条（节选）　县级以上人民政府应当将水文事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，保障水文基础设施建设和水文监测工作的正常开展，充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用。
县级以上职责
-/
def check_8b6c80f213af_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将水文事业纳入国民经济和社会发展规划，所需经费列入本级财政预算，保障水文基础设施建设和水文监测工作的正常开展，充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用", false⟩
theorem rule_8b6c80f213af_3 (xs : List Entry) :
    review check_8b6c80f213af_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b6c80f213af_3 x :=
  witness _ _
example : tests check_8b6c80f213af_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十八条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构使用的无线信道、有线通信线路和供电线路。
普遍禁止
-/
def check_8b6c80f213af_18 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构使用的无线信道、有线通信线路和供电线路", true⟩
theorem rule_8b6c80f213af_18 (xs : List Entry) :
    review check_8b6c80f213af_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b6c80f213af_18 x :=
  witness _ _
example : tests check_8b6c80f213af_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128408974000a
原文节选
第二十三条（节选）　县级以上人民政府法制宣传教育工作主管部门或者有关业务主管部门应当按照法制宣传教育规划、计划对有关部门和单位进行定期考核。
县级以上职责
-/
def check_c5a4f7aee71e_23 : Rule := ⟨.countyUp, "县级以上人民政府法制宣传教育工作主管部门或者有关业务主管部门", "按照法制宣传教育规划、计划对有关部门和单位进行定期考核", false⟩
theorem rule_c5a4f7aee71e_23 (xs : List Entry) :
    review check_c5a4f7aee71e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5a4f7aee71e_23 x :=
  witness _ _
example : tests check_c5a4f7aee71e_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第五条（节选）　县级以上人民政府发展改革、民政、财政、人力资源社会保障、税务、数据和政务服务等部门应当依照各自职责，为法律援助工作提供支持和保障。
县级以上职责
-/
def check_2567c2f6331b_5 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、民政、财政、人力资源社会保障、税务、数据和政务服务等部门", "依照各自职责，为法律援助工作提供支持和保障", false⟩
theorem rule_2567c2f6331b_5 (xs : List Entry) :
    review check_2567c2f6331b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2567c2f6331b_5 x :=
  witness _ _
example : tests check_2567c2f6331b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十六条（节选）　任何单位和个人不得擅自公布本省重要地理信息数据。
普遍禁止
-/
def check_089c427b2d2f_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布本省重要地理信息数据", true⟩
theorem rule_089c427b2d2f_36 (xs : List Entry) :
    review check_089c427b2d2f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_089c427b2d2f_36 x :=
  witness _ _
example : tests check_089c427b2d2f_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十二条（节选）　县级以上人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算。
县级以上职责
-/
def check_e5abfe534a05_12 : Rule := ⟨.countyUp, "县级以上人民政府", "将基础测绘纳入本级国民经济和社会发展年度计划，将基础测绘工作所需经费列入本级政府预算", false⟩
theorem rule_e5abfe534a05_12 (xs : List Entry) :
    review check_e5abfe534a05_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5abfe534a05_12 x :=
  witness _ _
example : tests check_e5abfe534a05_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十九条（节选）　乡（镇）人民政府、街道办事处应当协助县级以上测绘地理信息主管部门做好辖区内永久性测量标志的保护管理工作。
乡镇和街道职责
-/
def check_e5abfe534a05_39 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助县级以上测绘地理信息主管部门做好辖区内永久性测量标志的保护管理工作", false⟩
theorem rule_e5abfe534a05_39 (xs : List Entry) :
    review check_e5abfe534a05_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5abfe534a05_39 x :=
  witness _ _
example : tests check_e5abfe534a05_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七条（节选）　本省各级人民政府应当组织开展经常性的消防宣传教育，提高公民的消防安全意识。
各级职责
-/
def check_a983eb2c3aed_7 : Rule := ⟨.localLevels, "本省各级人民政府", "组织开展经常性的消防宣传教育，提高公民的消防安全意识", false⟩
theorem rule_a983eb2c3aed_7 (xs : List Entry) :
    review check_a983eb2c3aed_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a983eb2c3aed_7 x :=
  witness _ _
example : tests check_a983eb2c3aed_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好当地湿地保护相关工作。
乡镇和街道职责
-/
def check_ec8e9484c4d5_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好当地湿地保护相关工作", false⟩
theorem rule_ec8e9484c4d5_4 (xs : List Entry) :
    review check_ec8e9484c4d5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec8e9484c4d5_4 x :=
  witness _ _
example : tests check_ec8e9484c4d5_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第七条（节选）　县级以上人民政府应当采取有利于煤炭清洁高效利用、石油天然气绿色高效开发、能源化工转化的经济技术政策措施，鼓励发展煤制油、煤制气和超远程输变电等新技术、新产品、新产业，支持煤层气、页岩油气、煤矸石、粉煤灰、气化渣、炉渣等资源的综合利用，减少煤炭、石油、天然气开发对生态环境的污染和破坏。
县级以上职责
-/
def check_92a292533651_7 : Rule := ⟨.countyUp, "县级以上人民政府", "采取有利于煤炭清洁高效利用、石油天然气绿色高效开发、能源化工转化的经济技术政策措施，鼓励发展煤制油、煤制气和超远程输变电等新技术、新产品、新产业，支持煤层气、页岩油气、煤矸石、粉煤灰、气化渣、炉渣等资源的综合利用，减少煤炭、石油、天然气开发对生态环境的污染和破坏", false⟩
theorem rule_92a292533651_7 (xs : List Entry) :
    review check_92a292533651_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92a292533651_7 x :=
  witness _ _
example : tests check_92a292533651_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十六条（节选）　县级以上人民政府及其生态环境、自然资源、水利、农业农村、林业、气象等主管部门和机构应当加强对煤炭、石油、天然气开发周边区域大气、水、土壤和森林、草原、动植物等环境要素的监测，研究制定生态修复的政策措施，维护生态安全。
县级以上职责
-/
def check_92a292533651_36 : Rule := ⟨.countyUp, "县级以上人民政府及其生态环境、自然资源、水利、农业农村、林业、气象等主管部门和机构", "加强对煤炭、石油、天然气开发周边区域大气、水、土壤和森林、草原、动植物等环境要素的监测，研究制定生态修复的政策措施，维护生态安全", false⟩
theorem rule_92a292533651_36 (xs : List Entry) :
    review check_92a292533651_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92a292533651_36 x :=
  witness _ _
example : tests check_92a292533651_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
