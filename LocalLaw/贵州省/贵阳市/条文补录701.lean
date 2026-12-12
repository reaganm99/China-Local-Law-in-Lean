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

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当定期对乡道、村道和组道进行巡查，及时劝阻制止侵占、损坏乡道、村道和组道的违法行为。
乡镇和街道职责
-/
def check_a64842f22181_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期对乡道、村道和组道进行巡查，及时劝阻制止侵占、损坏乡道、村道和组道的违法行为", false⟩
theorem rule_a64842f22181_25 (xs : List Entry) :
    review check_a64842f22181_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a64842f22181_25 x :=
  witness _ _
example : tests check_a64842f22181_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第七条（节选）　村（居）民委员会应当利用村广播、文化活动室、黑板报、村务宣传栏等宣传农村生活垃圾源头减量、分类投放、资源化利用等相关知识，增强村（居）内的单位和个人生活垃圾分类意识，倡导健康文明生活方式。
村居委员会职责
-/
def check_5d5472d2cef0_7 : Rule := ⟨.committees, "村（居）民委员会", "利用村广播、文化活动室、黑板报、村务宣传栏等宣传农村生活垃圾源头减量、分类投放、资源化利用等相关知识，增强村（居）内的单位和个人生活垃圾分类意识，倡导健康文明生活方式", false⟩
theorem rule_5d5472d2cef0_7 (xs : List Entry) :
    review check_5d5472d2cef0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5472d2cef0_7 x :=
  witness _ _
example : tests check_5d5472d2cef0_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十条（节选）　村（居）民委员会应当建立责任区生活垃圾分类投放日常管理制度，引导、督促辖区单位、家庭和个人做好农村生活垃圾源头减量、分类投放、资源化利用。
村居委员会职责
-/
def check_5d5472d2cef0_10 : Rule := ⟨.committees, "村（居）民委员会", "建立责任区生活垃圾分类投放日常管理制度，引导、督促辖区单位、家庭和个人做好农村生活垃圾源头减量、分类投放、资源化利用", false⟩
theorem rule_5d5472d2cef0_10 (xs : List Entry) :
    review check_5d5472d2cef0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5472d2cef0_10 x :=
  witness _ _
example : tests check_5d5472d2cef0_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当建立由村（居）民委员会、村民小组、村民、保洁员参与的农村生活垃圾治理巡查机制。
乡镇和街道职责
-/
def check_5d5472d2cef0_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立由村（居）民委员会、村民小组、村民、保洁员参与的农村生活垃圾治理巡查机制", false⟩
theorem rule_5d5472d2cef0_18 (xs : List Entry) :
    review check_5d5472d2cef0_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d5472d2cef0_18 x :=
  witness _ _
example : tests check_5d5472d2cef0_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第四条（节选）　县级以上人民政府应当将医疗急救事业纳入本级国民经济和社会发展规划、国土空间总体规划和卫生健康事业发展规划，纳入公共卫生体系、医疗卫生服务体系，建立完善医疗急救财政投入和补助机制，保障医疗急救事业与经济社会协调发展。
县级以上职责
-/
def check_6f5108229b78_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将医疗急救事业纳入本级国民经济和社会发展规划、国土空间总体规划和卫生健康事业发展规划，纳入公共卫生体系、医疗卫生服务体系，建立完善医疗急救财政投入和补助机制，保障医疗急救事业与经济社会协调发展", false⟩
theorem rule_6f5108229b78_4 (xs : List Entry) :
    review check_6f5108229b78_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f5108229b78_4 x :=
  witness _ _
example : tests check_6f5108229b78_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第七条（节选）　村（居）民委员会应当配合做好医疗急救知识与技能的宣传工作。
村居委员会职责
-/
def check_6f5108229b78_7 : Rule := ⟨.committees, "村（居）民委员会", "配合做好医疗急救知识与技能的宣传工作", false⟩
theorem rule_6f5108229b78_7 (xs : List Entry) :
    review check_6f5108229b78_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f5108229b78_7 x :=
  witness _ _
example : tests check_6f5108229b78_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二十七条（节选）　县级以上人民政府应当建立南明河流域保护义务监督员制度。
县级以上职责
-/
def check_2ff558437581_27 : Rule := ⟨.countyUp, "县级以上人民政府", "建立南明河流域保护义务监督员制度", false⟩
theorem rule_2ff558437581_27 (xs : List Entry) :
    review check_2ff558437581_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ff558437581_27 x :=
  witness _ _
example : tests check_2ff558437581_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第六条（节选）　任何单位和个人都应当严格遵守，服从规划管理。
普遍义务
-/
def check_134f0ac6503e_6 : Rule := ⟨.publicActors, "任何单位和个人都", "严格遵守，服从规划管理", false⟩
theorem rule_134f0ac6503e_6 (xs : List Entry) :
    review check_134f0ac6503e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_134f0ac6503e_6 x :=
  witness _ _
example : tests check_134f0ac6503e_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第三条（节选）　各级人民政府应当加强城市供水和节约用水工作的领导，将节约用水纳入国民经济和社会发展规划及国土空间规划。
各级职责
-/
def check_09ed195d39de_3 : Rule := ⟨.localLevels, "各级人民政府", "加强城市供水和节约用水工作的领导，将节约用水纳入国民经济和社会发展规划及国土空间规划", false⟩
theorem rule_09ed195d39de_3 (xs : List Entry) :
    review check_09ed195d39de_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09ed195d39de_3 x :=
  witness _ _
example : tests check_09ed195d39de_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处和有关主管部门，做好生活垃圾源头减量和分类投放的组织、动员、宣传和指导工作，并将生活垃圾分类投放要求纳入居民公约和村规民约。
村居委员会职责
-/
def check_2e9920133357_3 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处和有关主管部门，做好生活垃圾源头减量和分类投放的组织、动员、宣传和指导工作，并将生活垃圾分类投放要求纳入居民公约和村规民约", false⟩
theorem rule_2e9920133357_3 (xs : List Entry) :
    review check_2e9920133357_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e9920133357_3 x :=
  witness _ _
example : tests check_2e9920133357_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当向本辖区管理责任人收集生活垃圾分类管理数据信息，报所在地县级人民政府市容环境卫生主管部门或者管委会。
乡镇和街道职责
-/
def check_2e9920133357_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "向本辖区管理责任人收集生活垃圾分类管理数据信息，报所在地县级人民政府市容环境卫生主管部门或者管委会", false⟩
theorem rule_2e9920133357_24 (xs : List Entry) :
    review check_2e9920133357_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e9920133357_24 x :=
  witness _ _
example : tests check_2e9920133357_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第四条（节选）　县级以上人民政府应当按照考核办法，每年对本级有关主管部门、下一级人民政府、管委会的大气环境质量目标完成情况进行考核，考核结果作为领导班子及其成员政绩考核的重要内容。
县级以上职责
-/
def check_660c78b131a2_4 : Rule := ⟨.countyUp, "县级以上人民政府", "按照考核办法，每年对本级有关主管部门、下一级人民政府、管委会的大气环境质量目标完成情况进行考核，考核结果作为领导班子及其成员政绩考核的重要内容", false⟩
theorem rule_660c78b131a2_4 (xs : List Entry) :
    review check_660c78b131a2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_660c78b131a2_4 x :=
  witness _ _
example : tests check_660c78b131a2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十三条（节选）　县级以上人民政府应当建立文明城市建设联动执法工作机制。
县级以上职责
-/
def check_25bb6aea62f4_13 : Rule := ⟨.countyUp, "县级以上人民政府", "建立文明城市建设联动执法工作机制", false⟩
theorem rule_25bb6aea62f4_13 (xs : List Entry) :
    review check_25bb6aea62f4_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25bb6aea62f4_13 x :=
  witness _ _
example : tests check_25bb6aea62f4_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第八条（节选）　任何组织和个人不得利用共享、开放的政府数据进行违法犯罪活动。
普遍禁止
-/
def check_d1a988b059d1_8 : Rule := ⟨.publicActors, "任何组织和个人", "利用共享、开放的政府数据进行违法犯罪活动", true⟩
theorem rule_d1a988b059d1_8 (xs : List Entry) :
    review check_d1a988b059d1_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1a988b059d1_8 x :=
  witness _ _
example : tests check_d1a988b059d1_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当明确具体机构，选聘专职人员，做好残疾人服务工作。
乡镇和街道职责
-/
def check_064d3b7bbd89_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确具体机构，选聘专职人员，做好残疾人服务工作", false⟩
theorem rule_064d3b7bbd89_3 (xs : List Entry) :
    review check_064d3b7bbd89_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_064d3b7bbd89_3 x :=
  witness _ _
example : tests check_064d3b7bbd89_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十一条（节选）　县级以上人民政府应当在每年社会福利彩票公益金和体育彩票公益金的地方留存部分中分别划出不低于15%的比例，专项支持残疾人福利事业和体育事业的发展。
县级以上职责
-/
def check_064d3b7bbd89_11 : Rule := ⟨.countyUp, "县级以上人民政府", "在每年社会福利彩票公益金和体育彩票公益金的地方留存部分中分别划出不低于15%的比例，专项支持残疾人福利事业和体育事业的发展", false⟩
theorem rule_064d3b7bbd89_11 (xs : List Entry) :
    review check_064d3b7bbd89_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_064d3b7bbd89_11 x :=
  witness _ _
example : tests check_064d3b7bbd89_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第三条（节选）　县级以上人民政府应当建立烟花爆竹安全管理协调工作机制，统筹烟花爆竹的安全管理工作。
县级以上职责
-/
def check_a840bd639631_3 : Rule := ⟨.countyUp, "县级以上人民政府", "建立烟花爆竹安全管理协调工作机制，统筹烟花爆竹的安全管理工作", false⟩
theorem rule_a840bd639631_3 (xs : List Entry) :
    review check_a840bd639631_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a840bd639631_3 x :=
  witness _ _
example : tests check_a840bd639631_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第八条（节选）　任何单位和个人不得挪用森林植被恢复费。
普遍禁止
-/
def check_3fda07564dcd_8 : Rule := ⟨.publicActors, "任何单位和个人", "挪用森林植被恢复费", true⟩
theorem rule_3fda07564dcd_8 (xs : List Entry) :
    review check_3fda07564dcd_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fda07564dcd_8 x :=
  witness _ _
example : tests check_3fda07564dcd_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十二条（节选）　任何单位和个人不得侵占、挪用、截留森林生态效益补偿基金。
普遍禁止
-/
def check_171765caf3f5_12 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、挪用、截留森林生态效益补偿基金", true⟩
theorem rule_171765caf3f5_12 (xs : List Entry) :
    review check_171765caf3f5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_171765caf3f5_12 x :=
  witness _ _
example : tests check_171765caf3f5_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十五条（节选）　县级以上人民政府应当安排社区社会组织培育专项资金，通过开办扶持、专项扶持、以奖代补、购买服务和建立孵化基地等方式，培育社区服务管理需要的社会组织。
县级以上职责
-/
def check_9eca3a134421_25 : Rule := ⟨.countyUp, "县级以上人民政府", "安排社区社会组织培育专项资金，通过开办扶持、专项扶持、以奖代补、购买服务和建立孵化基地等方式，培育社区服务管理需要的社会组织", false⟩
theorem rule_9eca3a134421_25 (xs : List Entry) :
    review check_9eca3a134421_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eca3a134421_25 x :=
  witness _ _
example : tests check_9eca3a134421_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十九条（节选）　县级以上人民政府应当制定购买服务的具体指导办法，明确购买服务的原则、内容、方式、程序、效果评价和工作要求，保障购买服务的有序施行。
县级以上职责
-/
def check_9eca3a134421_29 : Rule := ⟨.countyUp, "县级以上人民政府", "制定购买服务的具体指导办法，明确购买服务的原则、内容、方式、程序、效果评价和工作要求，保障购买服务的有序施行", false⟩
theorem rule_9eca3a134421_29 (xs : List Entry) :
    review check_9eca3a134421_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eca3a134421_29 x :=
  witness _ _
example : tests check_9eca3a134421_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三十八条（节选）　县级以上人民政府应当加大投入，加强社区市政、环卫、绿化、医疗卫生、文化和体育等公共基础设施建设，建立健全维护、管理机制，完善社区公共服务功能。
县级以上职责
-/
def check_9eca3a134421_38 : Rule := ⟨.countyUp, "县级以上人民政府", "加大投入，加强社区市政、环卫、绿化、医疗卫生、文化和体育等公共基础设施建设，建立健全维护、管理机制，完善社区公共服务功能", false⟩
theorem rule_9eca3a134421_38 (xs : List Entry) :
    review check_9eca3a134421_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9eca3a134421_38 x :=
  witness _ _
example : tests check_9eca3a134421_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十一条（节选）　县级以上人民政府应当根据禁毒专职工作人员和禁毒社会工作者的学历资历、职业资格、职业能力、岗位业绩等条件对其进行分类管理，建立与其职业特点相适应的薪酬制度。
县级以上职责
-/
def check_454554ce01c4_41 : Rule := ⟨.countyUp, "县级以上人民政府", "根据禁毒专职工作人员和禁毒社会工作者的学历资历、职业资格、职业能力、岗位业绩等条件对其进行分类管理，建立与其职业特点相适应的薪酬制度", false⟩
theorem rule_454554ce01c4_41 (xs : List Entry) :
    review check_454554ce01c4_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_454554ce01c4_41 x :=
  witness _ _
example : tests check_454554ce01c4_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当结合实际，组织开展辖区内的科普活动。
乡镇和街道职责
-/
def check_c61c8de13d92_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "结合实际，组织开展辖区内的科普活动", false⟩
theorem rule_c61c8de13d92_8 (xs : List Entry) :
    review check_c61c8de13d92_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61c8de13d92_8 x :=
  witness _ _
example : tests check_c61c8de13d92_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十六条（节选）　任何单位和个人不得损坏、侵占科普场馆、设施。
普遍禁止
-/
def check_c61c8de13d92_26 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、侵占科普场馆、设施", true⟩
theorem rule_c61c8de13d92_26 (xs : List Entry) :
    review check_c61c8de13d92_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c61c8de13d92_26 x :=
  witness _ _
example : tests check_c61c8de13d92_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三条（节选）　县级以上人民政府应当将城乡绿化工作纳入国民经济和社会发展计划，加强城乡一体绿化系统建设。
县级以上职责
-/
def check_43158a6b936e_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将城乡绿化工作纳入国民经济和社会发展计划，加强城乡一体绿化系统建设", false⟩
theorem rule_43158a6b936e_3 (xs : List Entry) :
    review check_43158a6b936e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43158a6b936e_3 x :=
  witness _ _
example : tests check_43158a6b936e_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十一条（节选）　县级以上人民政府应当建立权责明确、制约有效、管理专业、进退有序的市场化机制，引入具备资质的企业和机构，开展第三方监测、治理、运营。
县级以上职责
-/
def check_43158a6b936e_31 : Rule := ⟨.countyUp, "县级以上人民政府", "建立权责明确、制约有效、管理专业、进退有序的市场化机制，引入具备资质的企业和机构，开展第三方监测、治理、运营", false⟩
theorem rule_43158a6b936e_31 (xs : List Entry) :
    review check_43158a6b936e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43158a6b936e_31 x :=
  witness _ _
example : tests check_43158a6b936e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当加强对乡镇自用船舶水污染防治的监督管理。
乡镇和街道职责
-/
def check_97601d8be6a2_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对乡镇自用船舶水污染防治的监督管理", false⟩
theorem rule_97601d8be6a2_20 (xs : List Entry) :
    review check_97601d8be6a2_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97601d8be6a2_20 x :=
  witness _ _
example : tests check_97601d8be6a2_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二十四条（节选）　各级人民政府和管理机构、林业、园林绿化、水务等主管部门应当在阿哈水库流域内的荒山、荒地有计划地组织植树造林，营造环库林带，保护自然植被。
各级职责
-/
def check_97601d8be6a2_24 : Rule := ⟨.localLevels, "各级人民政府和管理机构、林业、园林绿化、水务等主管部门", "在阿哈水库流域内的荒山、荒地有计划地组织植树造林，营造环库林带，保护自然植被", false⟩
theorem rule_97601d8be6a2_24 (xs : List Entry) :
    review check_97601d8be6a2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97601d8be6a2_24 x :=
  witness _ _
example : tests check_97601d8be6a2_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第九条（节选）　村（居）民委员会应当教育和引导村民或者居民遵守保护规范、履行保护义务。
村居委员会职责
-/
def check_d95d3177fdf7_9 : Rule := ⟨.committees, "村（居）民委员会", "教育和引导村民或者居民遵守保护规范、履行保护义务", false⟩
theorem rule_d95d3177fdf7_9 (xs : List Entry) :
    review check_d95d3177fdf7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d95d3177fdf7_9 x :=
  witness _ _
example : tests check_d95d3177fdf7_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
