import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第六条（节选）　保护专项资金的来源包括：（一）本级财政预算安排的资金；（二）上级财政专项补助的资金；
列举前两项归类核对
-/
def check_40b7dda35bc5_6 : Rule :=
  ⟨"保护专项资金的来源包括", .member, "本级财政预算安排的资金", "上级财政专项补助的资金"⟩
theorem rule_40b7dda35bc5_6 (e : Evidence) (i : Position) :
    review check_40b7dda35bc5_6 e i = .listed ↔
    e.applies check_40b7dda35bc5_6 i (words check_40b7dda35bc5_6 i) = .yes ∧
    e.fact check_40b7dda35bc5_6 i (words check_40b7dda35bc5_6 i) = .yes :=
  positive_iff check_40b7dda35bc5_6 e i
example : tests check_40b7dda35bc5_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十条（节选）　活动的主要内容包括：（一）学习、宣传、贯彻宪法、法律、法规和本级人民代表大会、本级人民代表大会常务委员会的决议、决定；（二）了解法律法规和本级人民代表大会、本级人民代表大会常务委员会的决议、决定的贯彻执行情况；
列举前两项归类核对
-/
def check_476f77a6b93b_20 : Rule :=
  ⟨"活动的主要内容包括", .member, "学习、宣传、贯彻宪法、法律、法规和本级人民代表大会、本级人民代表大会常务委员会的决议、决定", "了解法律法规和本级人民代表大会、本级人民代表大会常务委员会的决议、决定的贯彻执行情况"⟩
theorem rule_476f77a6b93b_20 (e : Evidence) (i : Position) :
    review check_476f77a6b93b_20 e i = .listed ↔
    e.applies check_476f77a6b93b_20 i (words check_476f77a6b93b_20 i) = .yes ∧
    e.fact check_476f77a6b93b_20 i (words check_476f77a6b93b_20 i) = .yes :=
  positive_iff check_476f77a6b93b_20 e i
example : tests check_476f77a6b93b_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第八条（节选）　乡镇以上农业技术推广机构的主要职责是：（一）参与制订农业技术推广计划，并组织实施；（二）组织农业技术的专业培训；
列举前两项归类核对
-/
def check_f05d2daff2d5_8 : Rule :=
  ⟨"乡镇以上农业技术推广机构的主要职责是", .member, "参与制订农业技术推广计划，并组织实施", "组织农业技术的专业培训"⟩
theorem rule_f05d2daff2d5_8 (e : Evidence) (i : Position) :
    review check_f05d2daff2d5_8 e i = .listed ↔
    e.applies check_f05d2daff2d5_8 i (words check_f05d2daff2d5_8 i) = .yes ∧
    e.fact check_f05d2daff2d5_8 i (words check_f05d2daff2d5_8 i) = .yes :=
  positive_iff check_f05d2daff2d5_8 e i
example : tests check_f05d2daff2d5_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第六十条（节选）　县级以上人民政府应当设立道路交通事故社会救助基金，基金来源包括：（一）按照机动车第三者责任强制保险费的一定比例提取的资金；（二）对按照规定未投保第三者责任强制保险机动车所有人、管理人的罚款；
列举前两项归类核对
-/
def check_8466f6c8c5a3_60 : Rule :=
  ⟨"县级以上人民政府应当设立道路交通事故社会救助基金，基金来源包括", .member, "按照机动车第三者责任强制保险费的一定比例提取的资金", "对按照规定未投保第三者责任强制保险机动车所有人、管理人的罚款"⟩
theorem rule_8466f6c8c5a3_60 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_60 e i = .listed ↔
    e.applies check_8466f6c8c5a3_60 i (words check_8466f6c8c5a3_60 i) = .yes ∧
    e.fact check_8466f6c8c5a3_60 i (words check_8466f6c8c5a3_60 i) = .yes :=
  positive_iff check_8466f6c8c5a3_60 e i
example : tests check_8466f6c8c5a3_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第三条（节选）　家庭教育的主要内容包括：（一）中国特色社会主义理想信念；（二）社会主义核心价值观、中华优秀传统文化和浙江精神；
列举前两项归类核对
-/
def check_454992841977_3 : Rule :=
  ⟨"家庭教育的主要内容包括", .member, "中国特色社会主义理想信念", "社会主义核心价值观、中华优秀传统文化和浙江精神"⟩
theorem rule_454992841977_3 (e : Evidence) (i : Position) :
    review check_454992841977_3 e i = .listed ↔
    e.applies check_454992841977_3 i (words check_454992841977_3 i) = .yes ∧
    e.fact check_454992841977_3 i (words check_454992841977_3 i) = .yes :=
  positive_iff check_454992841977_3 e i
example : tests check_454992841977_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十条（节选）　工会劳动法律监督委员会主要履行以下职责：（一）宣传劳动法律、法规、规章和政策；（二）具体实施对工会劳动法律监督员的培训；
列举前两项归类核对
-/
def check_27b8b8410cb3_10 : Rule :=
  ⟨"工会劳动法律监督委员会主要履行以下职责", .member, "宣传劳动法律、法规、规章和政策", "具体实施对工会劳动法律监督员的培训"⟩
theorem rule_27b8b8410cb3_10 (e : Evidence) (i : Position) :
    review check_27b8b8410cb3_10 e i = .listed ↔
    e.applies check_27b8b8410cb3_10 i (words check_27b8b8410cb3_10 i) = .yes ∧
    e.fact check_27b8b8410cb3_10 i (words check_27b8b8410cb3_10 i) = .yes :=
  positive_iff check_27b8b8410cb3_10 e i
example : tests check_27b8b8410cb3_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第六条（节选）　广播电视主管部门的职责是：（一）组织实施关于广播电视的法律、法规；（二）制定本行政区域广播电视事业的发展规划，并组织实施；
列举前两项归类核对
-/
def check_572cf33c114c_6 : Rule :=
  ⟨"广播电视主管部门的职责是", .member, "组织实施关于广播电视的法律、法规", "制定本行政区域广播电视事业的发展规划，并组织实施"⟩
theorem rule_572cf33c114c_6 (e : Evidence) (i : Position) :
    review check_572cf33c114c_6 e i = .listed ↔
    e.applies check_572cf33c114c_6 i (words check_572cf33c114c_6 i) = .yes ∧
    e.fact check_572cf33c114c_6 i (words check_572cf33c114c_6 i) = .yes :=
  positive_iff check_572cf33c114c_6 e i
example : tests check_572cf33c114c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二条（节选）　本条例所称教育督导，包括：（一）县级以上人民政府对本级人民政府相关职能部门和下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导；（二）县级以上人民政府对本行政区域内的学校和其他教育机构（以下统称学校）教育教学工作的督导；
列举前两项归类核对
-/
def check_2c00c8acf75e_2 : Rule :=
  ⟨"本条例所称教育督导，包括", .member, "县级以上人民政府对本级人民政府相关职能部门和下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导", "县级以上人民政府对本行政区域内的学校和其他教育机构（以下统称学校）教育教学工作的督导"⟩
theorem rule_2c00c8acf75e_2 (e : Evidence) (i : Position) :
    review check_2c00c8acf75e_2 e i = .listed ↔
    e.applies check_2c00c8acf75e_2 i (words check_2c00c8acf75e_2 i) = .yes ∧
    e.fact check_2c00c8acf75e_2 i (words check_2c00c8acf75e_2 i) = .yes :=
  positive_iff check_2c00c8acf75e_2 e i
example : tests check_2c00c8acf75e_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第七条（节选）　教育督导机构对本级人民政府相关职能部门和下级人民政府实施教育督导，包括下列事项：（一）贯彻执行国家教育方针政策，落实教育法律法规情况；（二）制定和实施教育发展规划情况；
列举前两项归类核对
-/
def check_2c00c8acf75e_7 : Rule :=
  ⟨"教育督导机构对本级人民政府相关职能部门和下级人民政府实施教育督导，包括下列事项", .member, "贯彻执行国家教育方针政策，落实教育法律法规情况", "制定和实施教育发展规划情况"⟩
theorem rule_2c00c8acf75e_7 (e : Evidence) (i : Position) :
    review check_2c00c8acf75e_7 e i = .listed ↔
    e.applies check_2c00c8acf75e_7 i (words check_2c00c8acf75e_7 i) = .yes ∧
    e.fact check_2c00c8acf75e_7 i (words check_2c00c8acf75e_7 i) = .yes :=
  positive_iff check_2c00c8acf75e_7 e i
example : tests check_2c00c8acf75e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第七条（节选）　村经济合作社依法履行下列具体职责：（一）保护管理村集体所有或者使用的土地和森林、山岭、荒地、滩涂等资源；（二）经营管理村集体所有的资源性资产、经营性资产和公益性资产，组织各业集体资产的发包、租赁，拓展物业经营；
列举前两项归类核对
-/
def check_edb23f184acc_7 : Rule :=
  ⟨"村经济合作社依法履行下列具体职责", .member, "保护管理村集体所有或者使用的土地和森林、山岭、荒地、滩涂等资源", "经营管理村集体所有的资源性资产、经营性资产和公益性资产，组织各业集体资产的发包、租赁，拓展物业经营"⟩
theorem rule_edb23f184acc_7 (e : Evidence) (i : Position) :
    review check_edb23f184acc_7 e i = .listed ↔
    e.applies check_edb23f184acc_7 i (words check_edb23f184acc_7 i) = .yes ∧
    e.fact check_edb23f184acc_7 i (words check_edb23f184acc_7 i) = .yes :=
  positive_iff check_edb23f184acc_7 e i
example : tests check_edb23f184acc_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第十一条（节选）　乡和村的护林员应当明确森林消防责任区域，履行以下森林消防工作职责：（一）宣传森林消防法律、法规、规章；（二）巡护森林，制止违反规定用火和消除火灾隐患；
列举前两项归类核对
-/
def check_d5c92af4539d_11 : Rule :=
  ⟨"乡和村的护林员应当明确森林消防责任区域，履行以下森林消防工作职责", .member, "宣传森林消防法律、法规、规章", "巡护森林，制止违反规定用火和消除火灾隐患"⟩
theorem rule_d5c92af4539d_11 (e : Evidence) (i : Position) :
    review check_d5c92af4539d_11 e i = .listed ↔
    e.applies check_d5c92af4539d_11 i (words check_d5c92af4539d_11 i) = .yes ∧
    e.fact check_d5c92af4539d_11 i (words check_d5c92af4539d_11 i) = .yes :=
  positive_iff check_d5c92af4539d_11 e i
example : tests check_d5c92af4539d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当为持有人提供下列基本公共服务：（一）义务教育；（二）基本公共就业服务；
列举前两项分别核对
-/
def check_cd41d87a21bb_25 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当为持有人提供下列基本公共服务", .must, "义务教育", "基本公共就业服务"⟩
theorem rule_cd41d87a21bb_25 (e : Evidence) (i : Position) :
    review check_cd41d87a21bb_25 e i = .fulfilled ↔
    e.applies check_cd41d87a21bb_25 i (words check_cd41d87a21bb_25 i) = .yes ∧
    e.fact check_cd41d87a21bb_25 i (words check_cd41d87a21bb_25 i) = .yes :=
  positive_iff check_cd41d87a21bb_25 e i
example : tests check_cd41d87a21bb_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第八条（节选）　爱卫会主要职责是：（一）宣传实施爱国卫生工作法律、法规和规章；（二）制定爱国卫生工作规划、计划和标准规范；
列举前两项归类核对
-/
def check_798d0aa54709_8 : Rule :=
  ⟨"爱卫会主要职责是", .member, "宣传实施爱国卫生工作法律、法规和规章", "制定爱国卫生工作规划、计划和标准规范"⟩
theorem rule_798d0aa54709_8 (e : Evidence) (i : Position) :
    review check_798d0aa54709_8 e i = .listed ↔
    e.applies check_798d0aa54709_8 i (words check_798d0aa54709_8 i) = .yes ∧
    e.fact check_798d0aa54709_8 i (words check_798d0aa54709_8 i) = .yes :=
  positive_iff check_798d0aa54709_8 e i
example : tests check_798d0aa54709_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第七条（节选）　县级以上人民政府统计机构和各部门监督管理统计工作的职责是：（一）检查统计法律、法规实施情况；（二）制止统计违法行为；
列举前两项归类核对
-/
def check_c35b945643f9_7 : Rule :=
  ⟨"县级以上人民政府统计机构和各部门监督管理统计工作的职责是", .member, "检查统计法律、法规实施情况", "制止统计违法行为"⟩
theorem rule_c35b945643f9_7 (e : Evidence) (i : Position) :
    review check_c35b945643f9_7 e i = .listed ↔
    e.applies check_c35b945643f9_7 i (words check_c35b945643f9_7 i) = .yes ∧
    e.fact check_c35b945643f9_7 i (words check_c35b945643f9_7 i) = .yes :=
  positive_iff check_c35b945643f9_7 e i
example : tests check_c35b945643f9_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第八条（节选）　县级以上人民政府文化行政部门应当履行非物质文化遗产保护的下列职责：（一）宣传贯彻非物质文化遗产保护法律、法规，督促相关单位、个人履行非物质文化遗产保护义务；（二）组织实施本行政区域非物质文化遗产保护规划；
列举前两项归类核对
-/
def check_27d97e437ab1_8 : Rule :=
  ⟨"县级以上人民政府文化行政部门应当履行非物质文化遗产保护的下列职责", .member, "宣传贯彻非物质文化遗产保护法律、法规，督促相关单位、个人履行非物质文化遗产保护义务", "组织实施本行政区域非物质文化遗产保护规划"⟩
theorem rule_27d97e437ab1_8 (e : Evidence) (i : Position) :
    review check_27d97e437ab1_8 e i = .listed ↔
    e.applies check_27d97e437ab1_8 i (words check_27d97e437ab1_8 i) = .yes ∧
    e.fact check_27d97e437ab1_8 i (words check_27d97e437ab1_8 i) = .yes :=
  positive_iff check_27d97e437ab1_8 e i
example : tests check_27d97e437ab1_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
