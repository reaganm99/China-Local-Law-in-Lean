import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第二十九条（节选）　公路工程质量监督的主要内容：（一）强制性技术标准和规范的执行情况；（二）质量保证体系及其运转情况；
列举前两项归类核对
-/
def check_e82a8b2dd0b1_29 : Rule :=
  ⟨"公路工程质量监督的主要内容", .member, "强制性技术标准和规范的执行情况", "质量保证体系及其运转情况"⟩
theorem rule_e82a8b2dd0b1_29 (e : Evidence) (i : Position) :
    review check_e82a8b2dd0b1_29 e i = .listed ↔
    e.applies check_e82a8b2dd0b1_29 i (words check_e82a8b2dd0b1_29 i) = .yes ∧
    e.fact check_e82a8b2dd0b1_29 i (words check_e82a8b2dd0b1_29 i) = .yes :=
  positive_iff check_e82a8b2dd0b1_29 e i
example : tests check_e82a8b2dd0b1_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四条（节选）　县级以上人民政府妇女儿童工作委员会是具体负责本行政区域内妇女权益保障工作的机构,其主要职责：（一）组织宣传男女平等基本国策以及涉及保障妇女权益的法律、法规、规章和公共政策，检查、督促有关法律、法规、规章和公共政策的贯彻实施；（二）研究妇女权益保障工作的重大事项，参与涉及妇女权益保障的法规、规章和公共政策的制定；
列举前两项归类核对
-/
def check_c06d4353a3e2_4 : Rule :=
  ⟨"县级以上人民政府妇女儿童工作委员会是具体负责本行政区域内妇女权益保障工作的机构,其主要职责", .member, "组织宣传男女平等基本国策以及涉及保障妇女权益的法律、法规、规章和公共政策，检查、督促有关法律、法规、规章和公共政策的贯彻实施", "研究妇女权益保障工作的重大事项，参与涉及妇女权益保障的法规、规章和公共政策的制定"⟩
theorem rule_c06d4353a3e2_4 (e : Evidence) (i : Position) :
    review check_c06d4353a3e2_4 e i = .listed ↔
    e.applies check_c06d4353a3e2_4 i (words check_c06d4353a3e2_4 i) = .yes ∧
    e.fact check_c06d4353a3e2_4 i (words check_c06d4353a3e2_4 i) = .yes :=
  positive_iff check_c06d4353a3e2_4 e i
example : tests check_c06d4353a3e2_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、健康、安全等方面的保障；（二）关注未成年人的生理、心理状况和情感需求；
列举前两项分别核对
-/
def check_4bf38e4a815f_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .must, "为未成年人提供生活、健康、安全等方面的保障", "关注未成年人的生理、心理状况和情感需求"⟩
theorem rule_4bf38e4a815f_13 (e : Evidence) (i : Position) :
    review check_4bf38e4a815f_13 e i = .fulfilled ↔
    e.applies check_4bf38e4a815f_13 i (words check_4bf38e4a815f_13 i) = .yes ∧
    e.fact check_4bf38e4a815f_13 i (words check_4bf38e4a815f_13 i) = .yes :=
  positive_iff check_4bf38e4a815f_13 e i
example : tests check_4bf38e4a815f_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第十二条（节选）　村民委员会的主要职责：（一）宣传宪法、法律、法规和国家的政策；（二）教育村民热爱中国共产党，热爱社会主义祖国，反对分裂、维护祖国统一和民族团结；
列举前两项归类核对
-/
def check_d25459ebc595_12 : Rule :=
  ⟨"村民委员会的主要职责", .member, "宣传宪法、法律、法规和国家的政策", "教育村民热爱中国共产党，热爱社会主义祖国，反对分裂、维护祖国统一和民族团结"⟩
theorem rule_d25459ebc595_12 (e : Evidence) (i : Position) :
    review check_d25459ebc595_12 e i = .listed ↔
    e.applies check_d25459ebc595_12 i (words check_d25459ebc595_12 i) = .yes ∧
    e.fact check_d25459ebc595_12 i (words check_d25459ebc595_12 i) = .yes :=
  positive_iff check_d25459ebc595_12 e i
example : tests check_d25459ebc595_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十三条（节选）　科普组织包括：（一）科学技术协会和以科普工作为主要职责的学会、协会、研究会、科普志愿者组织；（二）专门从事科普研究、创作、编译、教育、展览、出版等工作的事业单位和社会团体；
列举前两项归类核对
-/
def check_e2d48b415f45_23 : Rule :=
  ⟨"科普组织包括", .member, "科学技术协会和以科普工作为主要职责的学会、协会、研究会、科普志愿者组织", "专门从事科普研究、创作、编译、教育、展览、出版等工作的事业单位和社会团体"⟩
theorem rule_e2d48b415f45_23 (e : Evidence) (i : Position) :
    review check_e2d48b415f45_23 e i = .listed ↔
    e.applies check_e2d48b415f45_23 i (words check_e2d48b415f45_23 i) = .yes ∧
    e.fact check_e2d48b415f45_23 i (words check_e2d48b415f45_23 i) = .yes :=
  positive_iff check_e2d48b415f45_23 e i
example : tests check_e2d48b415f45_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第三十八条（节选）　统计监督检查的主要内容是：（一）提供的统计资料是否真实、准确、完整、及时；（二）统计调查项目和统计调查制度的确定是否符合法定要求；
列举前两项归类核对
-/
def check_e43192586c54_38 : Rule :=
  ⟨"统计监督检查的主要内容是", .member, "提供的统计资料是否真实、准确、完整、及时", "统计调查项目和统计调查制度的确定是否符合法定要求"⟩
theorem rule_e43192586c54_38 (e : Evidence) (i : Position) :
    review check_e43192586c54_38 e i = .listed ↔
    e.applies check_e43192586c54_38 i (words check_e43192586c54_38 i) = .yes ∧
    e.fact check_e43192586c54_38 i (words check_e43192586c54_38 i) = .yes :=
  positive_iff check_e43192586c54_38 e i
example : tests check_e43192586c54_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第九条（节选）　本办法所指保护的范围是：（一）国务院批准公布的国家重点保护的野生动物；（二）自治区人民政府批准公布的重点保护的野生动物；
列举前两项归类核对
-/
def check_87584af74f84_9 : Rule :=
  ⟨"本办法所指保护的范围是", .member, "国务院批准公布的国家重点保护的野生动物", "自治区人民政府批准公布的重点保护的野生动物"⟩
theorem rule_87584af74f84_9 (e : Evidence) (i : Position) :
    review check_87584af74f84_9 e i = .listed ↔
    e.applies check_87584af74f84_9 i (words check_87584af74f84_9 i) = .yes ∧
    e.fact check_87584af74f84_9 i (words check_87584af74f84_9 i) = .yes :=
  positive_iff check_87584af74f84_9 e i
example : tests check_87584af74f84_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十四条（节选）　县级以上人民政府应当加强对下列工作的监督检查：（一）防震减灾规划的编制与实施；（二）地震应急预案的编制与实施；
列举前两项分别核对
-/
def check_c8a4fd7ea7a5_64 : Rule :=
  ⟨"县级以上人民政府应当加强对下列工作的监督检查", .must, "防震减灾规划的编制与实施", "地震应急预案的编制与实施"⟩
theorem rule_c8a4fd7ea7a5_64 (e : Evidence) (i : Position) :
    review check_c8a4fd7ea7a5_64 e i = .fulfilled ↔
    e.applies check_c8a4fd7ea7a5_64 i (words check_c8a4fd7ea7a5_64 i) = .yes ∧
    e.fact check_c8a4fd7ea7a5_64 i (words check_c8a4fd7ea7a5_64 i) = .yes :=
  positive_iff check_c8a4fd7ea7a5_64 e i
example : tests check_c8a4fd7ea7a5_64 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二条（节选）　教育督导包括以下内容：（一）县级以上人民政府对下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导；（二）县级以上人民政府对本级人民政府有关部门履行教育职责的督导；
列举前两项归类核对
-/
def check_23ef6a56e9fa_2 : Rule :=
  ⟨"教育督导包括以下内容", .member, "县级以上人民政府对下级人民政府落实教育法律、法规、规章和国家教育方针、政策的督导", "县级以上人民政府对本级人民政府有关部门履行教育职责的督导"⟩
theorem rule_23ef6a56e9fa_2 (e : Evidence) (i : Position) :
    review check_23ef6a56e9fa_2 e i = .listed ↔
    e.applies check_23ef6a56e9fa_2 i (words check_23ef6a56e9fa_2 i) = .yes ∧
    e.fact check_23ef6a56e9fa_2 i (words check_23ef6a56e9fa_2 i) = .yes :=
  positive_iff check_23ef6a56e9fa_2 e i
example : tests check_23ef6a56e9fa_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十六条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府实施教育督导，包括下列事项：（一）党中央、国务院重大教育决策部署落实情况；（二）各级各类教育的规划布局、协调发展情况，高中阶段结构调整情况；
列举前两项归类核对
-/
def check_23ef6a56e9fa_16 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府实施教育督导，包括下列事项", .member, "党中央、国务院重大教育决策部署落实情况", "各级各类教育的规划布局、协调发展情况，高中阶段结构调整情况"⟩
theorem rule_23ef6a56e9fa_16 (e : Evidence) (i : Position) :
    review check_23ef6a56e9fa_16 e i = .listed ↔
    e.applies check_23ef6a56e9fa_16 i (words check_23ef6a56e9fa_16 i) = .yes ∧
    e.fact check_23ef6a56e9fa_16 i (words check_23ef6a56e9fa_16 i) = .yes :=
  positive_iff check_23ef6a56e9fa_16 e i
example : tests check_23ef6a56e9fa_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三条（节选）　本条例所称文化市场包括：（一）营业性的演出；（二）音像制品的批发、零售、出租和放映；
列举前两项归类核对
-/
def check_b62d991f8e76_3 : Rule :=
  ⟨"本条例所称文化市场包括", .member, "营业性的演出", "音像制品的批发、零售、出租和放映"⟩
theorem rule_b62d991f8e76_3 (e : Evidence) (i : Position) :
    review check_b62d991f8e76_3 e i = .listed ↔
    e.applies check_b62d991f8e76_3 i (words check_b62d991f8e76_3 i) = .yes ∧
    e.fact check_b62d991f8e76_3 i (words check_b62d991f8e76_3 i) = .yes :=
  positive_iff check_b62d991f8e76_3 e i
example : tests check_b62d991f8e76_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第三十四条（节选）　地方气象事业项目主要包括：（一）为当地经济建设服务需要建立的气象台站以及气象探测、通信、预报、服务、气象灾害防御和气象科学技术研究等基础设施建设项目；（二）为农牧业综合开发、生态环境保护与建设、城市建设、大气污染防治和气候资源开发利用等开展的大气特种监测、预测、信息发布以及应用气候项目；
列举前两项归类核对
-/
def check_dab0a617fa17_34 : Rule :=
  ⟨"地方气象事业项目主要包括", .member, "为当地经济建设服务需要建立的气象台站以及气象探测、通信、预报、服务、气象灾害防御和气象科学技术研究等基础设施建设项目", "为农牧业综合开发、生态环境保护与建设、城市建设、大气污染防治和气候资源开发利用等开展的大气特种监测、预测、信息发布以及应用气候项目"⟩
theorem rule_dab0a617fa17_34 (e : Evidence) (i : Position) :
    review check_dab0a617fa17_34 e i = .listed ↔
    e.applies check_dab0a617fa17_34 i (words check_dab0a617fa17_34 i) = .yes ∧
    e.fact check_dab0a617fa17_34 i (words check_dab0a617fa17_34 i) = .yes :=
  positive_iff check_dab0a617fa17_34 e i
example : tests check_dab0a617fa17_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第二十二条（节选）　非国家出资企业职工代表大会行使下列职权：（一）听取业主或者经营者关于企业年度工作计划、生产经营管理情况的报告，提出意见和建议；（二）审议通过集体合同草案以及涉及职工利益的重要规章制度；
列举前两项归类核对
-/
def check_573444d651a1_22 : Rule :=
  ⟨"非国家出资企业职工代表大会行使下列职权", .member, "听取业主或者经营者关于企业年度工作计划、生产经营管理情况的报告，提出意见和建议", "审议通过集体合同草案以及涉及职工利益的重要规章制度"⟩
theorem rule_573444d651a1_22 (e : Evidence) (i : Position) :
    review check_573444d651a1_22 e i = .listed ↔
    e.applies check_573444d651a1_22 i (words check_573444d651a1_22 i) = .yes ∧
    e.fact check_573444d651a1_22 i (words check_573444d651a1_22 i) = .yes :=
  positive_iff check_573444d651a1_22 e i
example : tests check_573444d651a1_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十四条（节选）　行政执法监督主要包括下列内容：（一）法律、法规、规章和行政规范性文件规定的行政执法实施情况；（二）行政执法主体、权限、程序的合法性；
列举前两项归类核对
-/
def check_d6e4d08b4c84_14 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "法律、法规、规章和行政规范性文件规定的行政执法实施情况", "行政执法主体、权限、程序的合法性"⟩
theorem rule_d6e4d08b4c84_14 (e : Evidence) (i : Position) :
    review check_d6e4d08b4c84_14 e i = .listed ↔
    e.applies check_d6e4d08b4c84_14 i (words check_d6e4d08b4c84_14 i) = .yes ∧
    e.fact check_d6e4d08b4c84_14 i (words check_d6e4d08b4c84_14 i) = .yes :=
  positive_iff check_d6e4d08b4c84_14 e i
example : tests check_d6e4d08b4c84_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第十二条（节选）　见义勇为基金来源主要包括：（一）同级财政拨款；（二）募集收入；
列举前两项归类核对
-/
def check_9964549933cd_12 : Rule :=
  ⟨"见义勇为基金来源主要包括", .member, "同级财政拨款", "募集收入"⟩
theorem rule_9964549933cd_12 (e : Evidence) (i : Position) :
    review check_9964549933cd_12 e i = .listed ↔
    e.applies check_9964549933cd_12 i (words check_9964549933cd_12 i) = .yes ∧
    e.fact check_9964549933cd_12 i (words check_9964549933cd_12 i) = .yes :=
  positive_iff check_9964549933cd_12 e i
example : tests check_9964549933cd_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第十三条（节选）　检查通知书的主要内容：（一）检查文号；（二）被检查单位的名称；
列举前两项归类核对
-/
def check_0ca0e597db78_13 : Rule :=
  ⟨"检查通知书的主要内容", .member, "检查文号", "被检查单位的名称"⟩
theorem rule_0ca0e597db78_13 (e : Evidence) (i : Position) :
    review check_0ca0e597db78_13 e i = .listed ↔
    e.applies check_0ca0e597db78_13 i (words check_0ca0e597db78_13 i) = .yes ∧
    e.fact check_0ca0e597db78_13 i (words check_0ca0e597db78_13 i) = .yes :=
  positive_iff check_0ca0e597db78_13 e i
example : tests check_0ca0e597db78_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第四十二条（节选）　审计工作报告应当包含审计项目中所涉及下列内容：（一）本级预算执行和其他财政收支审计基本情况；（二）本级预算执行和其他财政收支的审计评价；
列举前两项分别核对
-/
def check_fff913ea8e78_42 : Rule :=
  ⟨"审计工作报告应当包含审计项目中所涉及下列内容", .must, "本级预算执行和其他财政收支审计基本情况", "本级预算执行和其他财政收支的审计评价"⟩
theorem rule_fff913ea8e78_42 (e : Evidence) (i : Position) :
    review check_fff913ea8e78_42 e i = .fulfilled ↔
    e.applies check_fff913ea8e78_42 i (words check_fff913ea8e78_42 i) = .yes ∧
    e.fact check_fff913ea8e78_42 i (words check_fff913ea8e78_42 i) = .yes :=
  positive_iff check_fff913ea8e78_42 e i
example : tests check_fff913ea8e78_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
