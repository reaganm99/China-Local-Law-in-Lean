import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十五条（节选）　本条例所称的专利管理部门是指县级以上人民政府确定的管理专利工作的部门。
本法规术语与完整定义的双向比对
-/
def check_eff5ff5e8164_35 : Rule :=
  ⟨"专利管理部门", "县级以上人民政府确定的管理专利工作的部门"⟩
theorem rule_eff5ff5e8164_35 (e : Review) :
    assess check_eff5ff5e8164_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eff5ff5e8164_35.term = .yes ∧
      ((e.description check_eff5ff5e8164_35.meaning = .yes ∧ e.usage check_eff5ff5e8164_35.term = .no) ∨
       (e.description check_eff5ff5e8164_35.meaning = .no ∧ e.usage check_eff5ff5e8164_35.term = .yes)) :=
  conflict_iff check_eff5ff5e8164_35 e
example : tests check_eff5ff5e8164_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第三条（节选）　本条例所称人力资源市场，是指人力资源的供给方与需求方通过市场机制实现人力资源流动和配置，以及人力资源服务机构为供需双方提供相关服务的市场。
本法规术语与完整定义的双向比对
-/
def check_9384ca51bc0b_3 : Rule :=
  ⟨"人力资源市场", "人力资源的供给方与需求方通过市场机制实现人力资源流动和配置，以及人力资源服务机构为供需双方提供相关服务的市场"⟩
theorem rule_9384ca51bc0b_3 (e : Review) :
    assess check_9384ca51bc0b_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9384ca51bc0b_3.term = .yes ∧
      ((e.description check_9384ca51bc0b_3.meaning = .yes ∧ e.usage check_9384ca51bc0b_3.term = .no) ∨
       (e.description check_9384ca51bc0b_3.meaning = .no ∧ e.usage check_9384ca51bc0b_3.term = .yes)) :=
  conflict_iff check_9384ca51bc0b_3 e
example : tests check_9384ca51bc0b_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第五十五条（节选）　本条例所称职工（代表）大会制度是指与企业存在劳动关系的全体职工或者其依照法定程序和比例推举产生的代表按照一定程序定期召开会议，开展民主管理活动的制度。
本法规术语与完整定义的双向比对
-/
def check_b25e711425e5_55 : Rule :=
  ⟨"职工（代表）大会制度", "与企业存在劳动关系的全体职工或者其依照法定程序和比例推举产生的代表按照一定程序定期召开会议，开展民主管理活动的制度"⟩
theorem rule_b25e711425e5_55 (e : Review) :
    assess check_b25e711425e5_55 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b25e711425e5_55.term = .yes ∧
      ((e.description check_b25e711425e5_55.meaning = .yes ∧ e.usage check_b25e711425e5_55.term = .no) ∨
       (e.description check_b25e711425e5_55.meaning = .no ∧ e.usage check_b25e711425e5_55.term = .yes)) :=
  conflict_iff check_b25e711425e5_55 e
example : tests check_b25e711425e5_55 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第二条（节选）　本条例所称营商环境是指企业以及其他从事生产经营活动的组织和个人（以下统称市场主体）在市场准入、生产经营、市场退出等市场经济活动中涉及的体制机制性因素和条件。
本法规术语与完整定义的双向比对
-/
def check_07de1756cc35_2 : Rule :=
  ⟨"营商环境", "企业以及其他从事生产经营活动的组织和个人（以下统称市场主体）在市场准入、生产经营、市场退出等市场经济活动中涉及的体制机制性因素和条件"⟩
theorem rule_07de1756cc35_2 (e : Review) :
    assess check_07de1756cc35_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_07de1756cc35_2.term = .yes ∧
      ((e.description check_07de1756cc35_2.meaning = .yes ∧ e.usage check_07de1756cc35_2.term = .no) ∨
       (e.description check_07de1756cc35_2.meaning = .no ∧ e.usage check_07de1756cc35_2.term = .yes)) :=
  conflict_iff check_07de1756cc35_2 e
example : tests check_07de1756cc35_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第三十三条（节选）　本条例所称预拌混凝土，是指由水泥、集料、水以及根据需要掺入的外加剂和矿物掺合料等组分，按照一定比例，在搅拌站经计量、拌制后，并采用运输车在规定的时间内运至使用地点的混凝土拌合物。
本法规术语与完整定义的双向比对
-/
def check_bb61ac1fccbc_33 : Rule :=
  ⟨"预拌混凝土", "由水泥、集料、水以及根据需要掺入的外加剂和矿物掺合料等组分，按照一定比例，在搅拌站经计量、拌制后，并采用运输车在规定的时间内运至使用地点的混凝土拌合物"⟩
theorem rule_bb61ac1fccbc_33 (e : Review) :
    assess check_bb61ac1fccbc_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bb61ac1fccbc_33.term = .yes ∧
      ((e.description check_bb61ac1fccbc_33.meaning = .yes ∧ e.usage check_bb61ac1fccbc_33.term = .no) ∨
       (e.description check_bb61ac1fccbc_33.meaning = .no ∧ e.usage check_bb61ac1fccbc_33.term = .yes)) :=
  conflict_iff check_bb61ac1fccbc_33 e
example : tests check_bb61ac1fccbc_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二条（节选）　本条例所称农村集体经济组织是指农民围绕公有土地形成的社区性合作经济组织。
本法规术语与完整定义的双向比对
-/
def check_3b4bc875ad85_2 : Rule :=
  ⟨"农村集体经济组织", "农民围绕公有土地形成的社区性合作经济组织"⟩
theorem rule_3b4bc875ad85_2 (e : Review) :
    assess check_3b4bc875ad85_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3b4bc875ad85_2.term = .yes ∧
      ((e.description check_3b4bc875ad85_2.meaning = .yes ∧ e.usage check_3b4bc875ad85_2.term = .no) ∨
       (e.description check_3b4bc875ad85_2.meaning = .no ∧ e.usage check_3b4bc875ad85_2.term = .yes)) :=
  conflict_iff check_3b4bc875ad85_2 e
example : tests check_3b4bc875ad85_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二条（节选）　本条例所称农村集体资产是指乡（镇）、村（社）农民建立在生产资料集体所有基础上的独立核算的农村集体经济组织所有的资产。
本法规术语与完整定义的双向比对
-/
def check_7fdd8cbc6f7a_2 : Rule :=
  ⟨"农村集体资产", "乡（镇）、村（社）农民建立在生产资料集体所有基础上的独立核算的农村集体经济组织所有的资产"⟩
theorem rule_7fdd8cbc6f7a_2 (e : Review) :
    assess check_7fdd8cbc6f7a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7fdd8cbc6f7a_2.term = .yes ∧
      ((e.description check_7fdd8cbc6f7a_2.meaning = .yes ∧ e.usage check_7fdd8cbc6f7a_2.term = .no) ∨
       (e.description check_7fdd8cbc6f7a_2.meaning = .no ∧ e.usage check_7fdd8cbc6f7a_2.term = .yes)) :=
  conflict_iff check_7fdd8cbc6f7a_2 e
example : tests check_7fdd8cbc6f7a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十六条（节选）　本条例所称用人单位代表组织是指企业与企业家联合会、工商业联合会等。
本法规术语与完整定义的双向比对
-/
def check_ee0877faad2f_66 : Rule :=
  ⟨"用人单位代表组织", "企业与企业家联合会、工商业联合会等"⟩
theorem rule_ee0877faad2f_66 (e : Review) :
    assess check_ee0877faad2f_66 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ee0877faad2f_66.term = .yes ∧
      ((e.description check_ee0877faad2f_66.meaning = .yes ∧ e.usage check_ee0877faad2f_66.term = .no) ∨
       (e.description check_ee0877faad2f_66.meaning = .no ∧ e.usage check_ee0877faad2f_66.term = .yes)) :=
  conflict_iff check_ee0877faad2f_66 e
example : tests check_ee0877faad2f_66 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三条（节选）　本条例所称司法鉴定，是指司法鉴定机构和司法鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类鉴定以及诉讼需要的其他类鉴定。
本法规术语与完整定义的双向比对
-/
def check_31a6894971ec_3 : Rule :=
  ⟨"司法鉴定", "司法鉴定机构和司法鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类、物证类、声像资料类鉴定以及诉讼需要的其他类鉴定"⟩
theorem rule_31a6894971ec_3 (e : Review) :
    assess check_31a6894971ec_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_31a6894971ec_3.term = .yes ∧
      ((e.description check_31a6894971ec_3.meaning = .yes ∧ e.usage check_31a6894971ec_3.term = .no) ∨
       (e.description check_31a6894971ec_3.meaning = .no ∧ e.usage check_31a6894971ec_3.term = .yes)) :=
  conflict_iff check_31a6894971ec_3 e
example : tests check_31a6894971ec_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第四条（节选）　本规定所称重大事项，是指本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性、长远性的事项，以及关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项。
本法规术语与完整定义的双向比对
-/
def check_d16c39584e59_4 : Rule :=
  ⟨"重大事项", "本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中带有根本性、全局性、长远性的事项，以及关系改革发展稳定大局和群众切身利益、社会普遍关注的重大事项"⟩
theorem rule_d16c39584e59_4 (e : Review) :
    assess check_d16c39584e59_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d16c39584e59_4.term = .yes ∧
      ((e.description check_d16c39584e59_4.meaning = .yes ∧ e.usage check_d16c39584e59_4.term = .no) ∨
       (e.description check_d16c39584e59_4.meaning = .no ∧ e.usage check_d16c39584e59_4.term = .yes)) :=
  conflict_iff check_d16c39584e59_4 e
example : tests check_d16c39584e59_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三条（节选）　本条例所称房地产开发，是指房地产开发企业在依法取得的房地产开发项目用地上进行基础设施、房屋建设的行为。
本法规术语与完整定义的双向比对
-/
def check_9dd09d1d19e5_3 : Rule :=
  ⟨"房地产开发", "房地产开发企业在依法取得的房地产开发项目用地上进行基础设施、房屋建设的行为"⟩
theorem rule_9dd09d1d19e5_3 (e : Review) :
    assess check_9dd09d1d19e5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9dd09d1d19e5_3.term = .yes ∧
      ((e.description check_9dd09d1d19e5_3.meaning = .yes ∧ e.usage check_9dd09d1d19e5_3.term = .no) ∨
       (e.description check_9dd09d1d19e5_3.meaning = .no ∧ e.usage check_9dd09d1d19e5_3.term = .yes)) :=
  conflict_iff check_9dd09d1d19e5_3 e
example : tests check_9dd09d1d19e5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二条（节选）　本条例所称外商投资企业，是指中外合资经营企业、中外合作经营企业和外资企业。
本法规术语与完整定义的双向比对
-/
def check_56290dbb403d_2 : Rule :=
  ⟨"外商投资企业", "中外合资经营企业、中外合作经营企业和外资企业"⟩
theorem rule_56290dbb403d_2 (e : Review) :
    assess check_56290dbb403d_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_56290dbb403d_2.term = .yes ∧
      ((e.description check_56290dbb403d_2.meaning = .yes ∧ e.usage check_56290dbb403d_2.term = .no) ∨
       (e.description check_56290dbb403d_2.meaning = .no ∧ e.usage check_56290dbb403d_2.term = .yes)) :=
  conflict_iff check_56290dbb403d_2 e
example : tests check_56290dbb403d_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267912ab7
原文节选
第三条（节选）　本办法所称台湾同胞投资，是指台湾地区的公司、企业、其他经济组织或者个人作为投资者在本自治区的投资。
本法规术语与完整定义的双向比对
-/
def check_60290c8d1d1c_3 : Rule :=
  ⟨"台湾同胞投资", "台湾地区的公司、企业、其他经济组织或者个人作为投资者在本自治区的投资"⟩
theorem rule_60290c8d1d1c_3 (e : Review) :
    assess check_60290c8d1d1c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_60290c8d1d1c_3.term = .yes ∧
      ((e.description check_60290c8d1d1c_3.meaning = .yes ∧ e.usage check_60290c8d1d1c_3.term = .no) ∨
       (e.description check_60290c8d1d1c_3.meaning = .no ∧ e.usage check_60290c8d1d1c_3.term = .yes)) :=
  conflict_iff check_60290c8d1d1c_3 e
example : tests check_60290c8d1d1c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第二条（节选）　本办法所称农垦管区，是指自治区农垦主管部门履行自治区人民政府授予的经济管理权限的地域范围。
本法规术语与完整定义的双向比对
-/
def check_eb01f3285929_2 : Rule :=
  ⟨"农垦管区", "自治区农垦主管部门履行自治区人民政府授予的经济管理权限的地域范围"⟩
theorem rule_eb01f3285929_2 (e : Review) :
    assess check_eb01f3285929_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb01f3285929_2.term = .yes ∧
      ((e.description check_eb01f3285929_2.meaning = .yes ∧ e.usage check_eb01f3285929_2.term = .no) ∨
       (e.description check_eb01f3285929_2.meaning = .no ∧ e.usage check_eb01f3285929_2.term = .yes)) :=
  conflict_iff check_eb01f3285929_2 e
example : tests check_eb01f3285929_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第二条（节选）　本办法所称的未成年人，是指本行政区域内未满十八周岁的公民。
本法规术语与完整定义的双向比对
-/
def check_8874921c0d76_2 : Rule :=
  ⟨"未成年人", "本行政区域内未满十八周岁的公民"⟩
theorem rule_8874921c0d76_2 (e : Review) :
    assess check_8874921c0d76_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8874921c0d76_2.term = .yes ∧
      ((e.description check_8874921c0d76_2.meaning = .yes ∧ e.usage check_8874921c0d76_2.term = .no) ∨
       (e.description check_8874921c0d76_2.meaning = .no ∧ e.usage check_8874921c0d76_2.term = .yes)) :=
  conflict_iff check_8874921c0d76_2 e
example : tests check_8874921c0d76_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第五条（节选）　本办法所称取水，是指利用水工程或者机械提水设施直接从江河、湖泊或者地下取水。
本法规术语与完整定义的双向比对
-/
def check_1082d7ebd9a5_5 : Rule :=
  ⟨"取水", "利用水工程或者机械提水设施直接从江河、湖泊或者地下取水"⟩
theorem rule_1082d7ebd9a5_5 (e : Review) :
    assess check_1082d7ebd9a5_5 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1082d7ebd9a5_5.term = .yes ∧
      ((e.description check_1082d7ebd9a5_5.meaning = .yes ∧ e.usage check_1082d7ebd9a5_5.term = .no) ∨
       (e.description check_1082d7ebd9a5_5.meaning = .no ∧ e.usage check_1082d7ebd9a5_5.term = .yes)) :=
  conflict_iff check_1082d7ebd9a5_5 e
example : tests check_1082d7ebd9a5_5 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第二条（节选）　本条例所称建筑市场，是指对建设工程实施阶段，从报建、勘察、设计、施工、设备采购、竣工验收以及保修全过程中的发包、承包、中介服务等建设工程经营活动及其场所。
本法规术语与完整定义的双向比对
-/
def check_6dcfe50c32d3_2 : Rule :=
  ⟨"建筑市场", "对建设工程实施阶段，从报建、勘察、设计、施工、设备采购、竣工验收以及保修全过程中的发包、承包、中介服务等建设工程经营活动及其场所"⟩
theorem rule_6dcfe50c32d3_2 (e : Review) :
    assess check_6dcfe50c32d3_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6dcfe50c32d3_2.term = .yes ∧
      ((e.description check_6dcfe50c32d3_2.meaning = .yes ∧ e.usage check_6dcfe50c32d3_2.term = .no) ∨
       (e.description check_6dcfe50c32d3_2.meaning = .no ∧ e.usage check_6dcfe50c32d3_2.term = .yes)) :=
  conflict_iff check_6dcfe50c32d3_2 e
example : tests check_6dcfe50c32d3_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第三条（节选）　本条例所称工程勘察，是指根据工程建设目标，通过对地形、地质及水文等要素进行测绘、勘探、测试及综合分析评定，查明工程建设场地和有关范围内的地质地理环境特征，提供建设所需要的勘察成果资料及其相关的活动。
本法规术语与完整定义的双向比对
-/
def check_992dd5d68951_3 : Rule :=
  ⟨"工程勘察", "根据工程建设目标，通过对地形、地质及水文等要素进行测绘、勘探、测试及综合分析评定，查明工程建设场地和有关范围内的地质地理环境特征，提供建设所需要的勘察成果资料及其相关的活动"⟩
theorem rule_992dd5d68951_3 (e : Review) :
    assess check_992dd5d68951_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_992dd5d68951_3.term = .yes ∧
      ((e.description check_992dd5d68951_3.meaning = .yes ∧ e.usage check_992dd5d68951_3.term = .no) ∨
       (e.description check_992dd5d68951_3.meaning = .no ∧ e.usage check_992dd5d68951_3.term = .yes)) :=
  conflict_iff check_992dd5d68951_3 e
example : tests check_992dd5d68951_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
本法规术语与完整定义的双向比对
-/
def check_36cb7aec25a5_10 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务的自然人"⟩
theorem rule_36cb7aec25a5_10 (e : Review) :
    assess check_36cb7aec25a5_10 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_36cb7aec25a5_10.term = .yes ∧
      ((e.description check_36cb7aec25a5_10.meaning = .yes ∧ e.usage check_36cb7aec25a5_10.term = .no) ∨
       (e.description check_36cb7aec25a5_10.meaning = .no ∧ e.usage check_36cb7aec25a5_10.term = .yes)) :=
  conflict_iff check_36cb7aec25a5_10 e
example : tests check_36cb7aec25a5_10 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三条（节选）　本条例所称扶贫开发，是指在中国共产党领导下，机关、企业事业单位、团体以及其他组织和个人通过政策、项目、资金、物资、技术、人才、服务等方式，扶持扶贫对象改善生产生活条件、增强自我发展能力，实现脱贫致富的活动。
本法规术语与完整定义的双向比对
-/
def check_cc06983fe49c_3 : Rule :=
  ⟨"扶贫开发", "在中国共产党领导下，机关、企业事业单位、团体以及其他组织和个人通过政策、项目、资金、物资、技术、人才、服务等方式，扶持扶贫对象改善生产生活条件、增强自我发展能力，实现脱贫致富的活动"⟩
theorem rule_cc06983fe49c_3 (e : Review) :
    assess check_cc06983fe49c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cc06983fe49c_3.term = .yes ∧
      ((e.description check_cc06983fe49c_3.meaning = .yes ∧ e.usage check_cc06983fe49c_3.term = .no) ∨
       (e.description check_cc06983fe49c_3.meaning = .no ∧ e.usage check_cc06983fe49c_3.term = .yes)) :=
  conflict_iff check_cc06983fe49c_3 e
example : tests check_cc06983fe49c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第三条（节选）　本条例所称政府非税收入，是指各级国家机关、事业单位、代行政府职能的社会团体和其他组织依法履行公共事务管理职能，利用国有资源或者国有资产，提供公共服务征收或者收取的税收以外的财政资金。
本法规术语与完整定义的双向比对
-/
def check_875437753adb_3 : Rule :=
  ⟨"政府非税收入", "各级国家机关、事业单位、代行政府职能的社会团体和其他组织依法履行公共事务管理职能，利用国有资源或者国有资产，提供公共服务征收或者收取的税收以外的财政资金"⟩
theorem rule_875437753adb_3 (e : Review) :
    assess check_875437753adb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_875437753adb_3.term = .yes ∧
      ((e.description check_875437753adb_3.meaning = .yes ∧ e.usage check_875437753adb_3.term = .no) ∨
       (e.description check_875437753adb_3.meaning = .no ∧ e.usage check_875437753adb_3.term = .yes)) :=
  conflict_iff check_875437753adb_3 e
example : tests check_875437753adb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会进步的行为。
本法规术语与完整定义的双向比对
-/
def check_641e3d33b94c_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德和公序良俗的要求，引领社会风尚，推动社会进步的行为"⟩
theorem rule_641e3d33b94c_3 (e : Review) :
    assess check_641e3d33b94c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_641e3d33b94c_3.term = .yes ∧
      ((e.description check_641e3d33b94c_3.meaning = .yes ∧ e.usage check_641e3d33b94c_3.term = .no) ∨
       (e.description check_641e3d33b94c_3.meaning = .no ∧ e.usage check_641e3d33b94c_3.term = .yes)) :=
  conflict_iff check_641e3d33b94c_3 e
example : tests check_641e3d33b94c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四十三条（节选）　本条例所称采砂机具，是指采运砂船舶、挖掘机械、吊杆机械、分离机械以及其他现场采运砂石相关的机械和工具。
本法规术语与完整定义的双向比对
-/
def check_ef0837f3a3ad_43 : Rule :=
  ⟨"采砂机具", "采运砂船舶、挖掘机械、吊杆机械、分离机械以及其他现场采运砂石相关的机械和工具"⟩
theorem rule_ef0837f3a3ad_43 (e : Review) :
    assess check_ef0837f3a3ad_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ef0837f3a3ad_43.term = .yes ∧
      ((e.description check_ef0837f3a3ad_43.meaning = .yes ∧ e.usage check_ef0837f3a3ad_43.term = .no) ∨
       (e.description check_ef0837f3a3ad_43.meaning = .no ∧ e.usage check_ef0837f3a3ad_43.term = .yes)) :=
  conflict_iff check_ef0837f3a3ad_43 e
example : tests check_ef0837f3a3ad_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第三十六条（节选）　本条例所称法律援助人员，是指依法提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构具有律师资格或者法律职业资格的工作人员。
本法规术语与完整定义的双向比对
-/
def check_0418f6275e43_36 : Rule :=
  ⟨"法律援助人员", "依法提供法律援助服务的律师、基层法律服务工作者、法律援助志愿者以及法律援助机构具有律师资格或者法律职业资格的工作人员"⟩
theorem rule_0418f6275e43_36 (e : Review) :
    assess check_0418f6275e43_36 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0418f6275e43_36.term = .yes ∧
      ((e.description check_0418f6275e43_36.meaning = .yes ∧ e.usage check_0418f6275e43_36.term = .no) ∨
       (e.description check_0418f6275e43_36.meaning = .no ∧ e.usage check_0418f6275e43_36.term = .yes)) :=
  conflict_iff check_0418f6275e43_36 e
example : tests check_0418f6275e43_36 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第二条（节选）　本条例所称渔港，是指主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物和补充渔需物资的人工港口或者自然港湾。
本法规术语与完整定义的双向比对
-/
def check_ea0fab5e7bb2_2 : Rule :=
  ⟨"渔港", "主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物和补充渔需物资的人工港口或者自然港湾"⟩
theorem rule_ea0fab5e7bb2_2 (e : Review) :
    assess check_ea0fab5e7bb2_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ea0fab5e7bb2_2.term = .yes ∧
      ((e.description check_ea0fab5e7bb2_2.meaning = .yes ∧ e.usage check_ea0fab5e7bb2_2.term = .no) ∨
       (e.description check_ea0fab5e7bb2_2.meaning = .no ∧ e.usage check_ea0fab5e7bb2_2.term = .yes)) :=
  conflict_iff check_ea0fab5e7bb2_2 e
example : tests check_ea0fab5e7bb2_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第二条（节选）　本条例所称烟草专卖品是指卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械。
本法规术语与完整定义的双向比对
-/
def check_4d61dcf6cbba_2 : Rule :=
  ⟨"烟草专卖品", "卷烟、雪茄烟、烟丝、复烤烟叶、烟叶、卷烟纸、滤嘴棒、烟用丝束、烟草专用机械"⟩
theorem rule_4d61dcf6cbba_2 (e : Review) :
    assess check_4d61dcf6cbba_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4d61dcf6cbba_2.term = .yes ∧
      ((e.description check_4d61dcf6cbba_2.meaning = .yes ∧ e.usage check_4d61dcf6cbba_2.term = .no) ∨
       (e.description check_4d61dcf6cbba_2.meaning = .no ∧ e.usage check_4d61dcf6cbba_2.term = .yes)) :=
  conflict_iff check_4d61dcf6cbba_2 e
example : tests check_4d61dcf6cbba_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第八条（节选）　本条例所称业主，是指物业管理区域内不动产登记簿记载的房屋的所有权人。
本法规术语与完整定义的双向比对
-/
def check_d2c63f5fc350_8 : Rule :=
  ⟨"业主", "物业管理区域内不动产登记簿记载的房屋的所有权人"⟩
theorem rule_d2c63f5fc350_8 (e : Review) :
    assess check_d2c63f5fc350_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d2c63f5fc350_8.term = .yes ∧
      ((e.description check_d2c63f5fc350_8.meaning = .yes ∧ e.usage check_d2c63f5fc350_8.term = .no) ∨
       (e.description check_d2c63f5fc350_8.meaning = .no ∧ e.usage check_d2c63f5fc350_8.term = .yes)) :=
  conflict_iff check_d2c63f5fc350_8 e
example : tests check_d2c63f5fc350_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三条（节选）　本条例所称电信设施，是指为社会公众提供电信服务并实现电信功能的通信交换、传输、数据存储设备、通信线路及其配套设施，包括通信机房、基站、光（电）缆、管道、杆（塔）、分线箱（盒）、交接箱（间）、节点设备和供电设施等。
本法规术语与完整定义的双向比对
-/
def check_26eca55bd551_3 : Rule :=
  ⟨"电信设施", "为社会公众提供电信服务并实现电信功能的通信交换、传输、数据存储设备、通信线路及其配套设施，包括通信机房、基站、光（电）缆、管道、杆（塔）、分线箱（盒）、交接箱（间）、节点设备和供电设施等"⟩
theorem rule_26eca55bd551_3 (e : Review) :
    assess check_26eca55bd551_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_26eca55bd551_3.term = .yes ∧
      ((e.description check_26eca55bd551_3.meaning = .yes ∧ e.usage check_26eca55bd551_3.term = .no) ∨
       (e.description check_26eca55bd551_3.meaning = .no ∧ e.usage check_26eca55bd551_3.term = .yes)) :=
  conflict_iff check_26eca55bd551_3 e
example : tests check_26eca55bd551_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定职责、法定义务或者约定义务的状态。
本法规术语与完整定义的双向比对
-/
def check_c7b050c547da_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体），在社会和经济活动中履行法定职责、法定义务或者约定义务的状态"⟩
theorem rule_c7b050c547da_3 (e : Review) :
    assess check_c7b050c547da_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7b050c547da_3.term = .yes ∧
      ((e.description check_c7b050c547da_3.meaning = .yes ∧ e.usage check_c7b050c547da_3.term = .no) ∨
       (e.description check_c7b050c547da_3.meaning = .no ∧ e.usage check_c7b050c547da_3.term = .yes)) :=
  conflict_iff check_c7b050c547da_3 e
example : tests check_c7b050c547da_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十七条（节选）　本条例所称信用信息，是指用以识别、分析、判断信用主体信用状况的客观数据和资料，包括公共信用信息和市场信用信息。
本法规术语与完整定义的双向比对
-/
def check_c7b050c547da_17 : Rule :=
  ⟨"信用信息", "用以识别、分析、判断信用主体信用状况的客观数据和资料，包括公共信用信息和市场信用信息"⟩
theorem rule_c7b050c547da_17 (e : Review) :
    assess check_c7b050c547da_17 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c7b050c547da_17.term = .yes ∧
      ((e.description check_c7b050c547da_17.meaning = .yes ∧ e.usage check_c7b050c547da_17.term = .no) ∨
       (e.description check_c7b050c547da_17.meaning = .no ∧ e.usage check_c7b050c547da_17.term = .yes)) :=
  conflict_iff check_c7b050c547da_17 e
example : tests check_c7b050c547da_17 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十九条（节选）　本条例所称侵权行为是指《中华人民共和国著作权法》、《计算机软件保护条例》以及其他法律、法规和本条例规定的与著作权有关的侵权行为。
本法规术语与完整定义的双向比对
-/
def check_efda952372af_19 : Rule :=
  ⟨"侵权行为", "《中华人民共和国著作权法》、《计算机软件保护条例》以及其他法律、法规和本条例规定的与著作权有关的侵权行为"⟩
theorem rule_efda952372af_19 (e : Review) :
    assess check_efda952372af_19 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_efda952372af_19.term = .yes ∧
      ((e.description check_efda952372af_19.meaning = .yes ∧ e.usage check_efda952372af_19.term = .no) ∨
       (e.description check_efda952372af_19.meaning = .no ∧ e.usage check_efda952372af_19.term = .yes)) :=
  conflict_iff check_efda952372af_19 e
example : tests check_efda952372af_19 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十七条（节选）　本条例所称蚕种是指桑蚕种，包括原原母种、原原种、原种和一代杂交种。
本法规术语与完整定义的双向比对
-/
def check_8917d8171631_37 : Rule :=
  ⟨"蚕种", "桑蚕种，包括原原母种、原原种、原种和一代杂交种"⟩
theorem rule_8917d8171631_37 (e : Review) :
    assess check_8917d8171631_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8917d8171631_37.term = .yes ∧
      ((e.description check_8917d8171631_37.meaning = .yes ∧ e.usage check_8917d8171631_37.term = .no) ∨
       (e.description check_8917d8171631_37.meaning = .no ∧ e.usage check_8917d8171631_37.term = .yes)) :=
  conflict_iff check_8917d8171631_37 e
example : tests check_8917d8171631_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第三条（节选）　本条例所称财政监督，是指各级人民政府财政部门依照法律法规对国家机关、企业事业单位及其他组织或个人涉及财政收支、财务和会计事项进行的审查、稽核纠正、处理等活动。
本法规术语与完整定义的双向比对
-/
def check_39c6fad0c7ba_3 : Rule :=
  ⟨"财政监督", "各级人民政府财政部门依照法律法规对国家机关、企业事业单位及其他组织或个人涉及财政收支、财务和会计事项进行的审查、稽核纠正、处理等活动"⟩
theorem rule_39c6fad0c7ba_3 (e : Review) :
    assess check_39c6fad0c7ba_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_39c6fad0c7ba_3.term = .yes ∧
      ((e.description check_39c6fad0c7ba_3.meaning = .yes ∧ e.usage check_39c6fad0c7ba_3.term = .no) ∨
       (e.description check_39c6fad0c7ba_3.meaning = .no ∧ e.usage check_39c6fad0c7ba_3.term = .yes)) :=
  conflict_iff check_39c6fad0c7ba_3 e
example : tests check_39c6fad0c7ba_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第五十一条（节选）　本条例所称快递服务组织是指在中国境内依法取得许可与注册的，提供快递服务的企业及其加盟企业、代理企业，包括邮政企业提供快递服务的机构。
本法规术语与完整定义的双向比对
-/
def check_395b168e7eb3_51 : Rule :=
  ⟨"快递服务组织", "在中国境内依法取得许可与注册的，提供快递服务的企业及其加盟企业、代理企业，包括邮政企业提供快递服务的机构"⟩
theorem rule_395b168e7eb3_51 (e : Review) :
    assess check_395b168e7eb3_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_395b168e7eb3_51.term = .yes ∧
      ((e.description check_395b168e7eb3_51.meaning = .yes ∧ e.usage check_395b168e7eb3_51.term = .no) ∨
       (e.description check_395b168e7eb3_51.meaning = .no ∧ e.usage check_395b168e7eb3_51.term = .yes)) :=
  conflict_iff check_395b168e7eb3_51 e
example : tests check_395b168e7eb3_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二条（节选）　本条例所称钟乳石，是指碳酸盐岩地区洞穴内在漫长地质历史中和特定地质条件下形成的石钟乳、石笋、石柱等不同形态碳酸钙沉淀物的总称。
本法规术语与完整定义的双向比对
-/
def check_411729dea105_2 : Rule :=
  ⟨"钟乳石", "碳酸盐岩地区洞穴内在漫长地质历史中和特定地质条件下形成的石钟乳、石笋、石柱等不同形态碳酸钙沉淀物的总称"⟩
theorem rule_411729dea105_2 (e : Review) :
    assess check_411729dea105_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_411729dea105_2.term = .yes ∧
      ((e.description check_411729dea105_2.meaning = .yes ∧ e.usage check_411729dea105_2.term = .no) ∨
       (e.description check_411729dea105_2.meaning = .no ∧ e.usage check_411729dea105_2.term = .yes)) :=
  conflict_iff check_411729dea105_2 e
example : tests check_411729dea105_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二条（节选）　本条例所称的未成年人，是指未满十八周岁的公民。
本法规术语与完整定义的双向比对
-/
def check_7fb4ee274020_2 : Rule :=
  ⟨"未成年人", "未满十八周岁的公民"⟩
theorem rule_7fb4ee274020_2 (e : Review) :
    assess check_7fb4ee274020_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7fb4ee274020_2.term = .yes ∧
      ((e.description check_7fb4ee274020_2.meaning = .yes ∧ e.usage check_7fb4ee274020_2.term = .no) ∨
       (e.description check_7fb4ee274020_2.meaning = .no ∧ e.usage check_7fb4ee274020_2.term = .yes)) :=
  conflict_iff check_7fb4ee274020_2 e
example : tests check_7fb4ee274020_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三条（节选）　本条例所称风景名胜区，是指风景名胜资源集中、自然环境优美、具有一定规模，经县级以上人民政府审定命名、划定范围，供人们游览、观赏、休息或者进行科学文化活动的地域。
本法规术语与完整定义的双向比对
-/
def check_ad85c9b891b0_3 : Rule :=
  ⟨"风景名胜区", "风景名胜资源集中、自然环境优美、具有一定规模，经县级以上人民政府审定命名、划定范围，供人们游览、观赏、休息或者进行科学文化活动的地域"⟩
theorem rule_ad85c9b891b0_3 (e : Review) :
    assess check_ad85c9b891b0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ad85c9b891b0_3.term = .yes ∧
      ((e.description check_ad85c9b891b0_3.meaning = .yes ∧ e.usage check_ad85c9b891b0_3.term = .no) ∨
       (e.description check_ad85c9b891b0_3.meaning = .no ∧ e.usage check_ad85c9b891b0_3.term = .yes)) :=
  conflict_iff check_ad85c9b891b0_3 e
example : tests check_ad85c9b891b0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十八条（节选）　本条例所称散装食品，指无预先定量包装，需称重销售的食品，包括无包装和非定量包装的食品。
本法规术语与完整定义的双向比对
-/
def check_a5651f64cedf_48 : Rule :=
  ⟨"散装食品", "无预先定量包装，需称重销售的食品，包括无包装和非定量包装的食品"⟩
theorem rule_a5651f64cedf_48 (e : Review) :
    assess check_a5651f64cedf_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a5651f64cedf_48.term = .yes ∧
      ((e.description check_a5651f64cedf_48.meaning = .yes ∧ e.usage check_a5651f64cedf_48.term = .no) ∨
       (e.description check_a5651f64cedf_48.meaning = .no ∧ e.usage check_a5651f64cedf_48.term = .yes)) :=
  conflict_iff check_a5651f64cedf_48 e
example : tests check_a5651f64cedf_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
