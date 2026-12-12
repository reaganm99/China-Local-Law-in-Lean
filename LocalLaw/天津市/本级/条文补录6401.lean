import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十条（节选）　支持自贸试验区内银行机构按照银行间市场等相关政策规定和我国金融市场对外开放的整体部署为境外机构办理人民币衍生品业务。
单项政策用词核对
-/
def check_fa197034e485_40 : Rule :=
  ⟨"", "自贸试验区内银行机构按照银行间市场等相关政策规定和我国金融市场对外开放的整体部署为境外机构办理人民币衍生品业务", .support, none⟩
theorem rule_fa197034e485_40 (e : Evidence) (t : Term) :
    review check_fa197034e485_40 e t = .stated ↔
    e.applies check_fa197034e485_40 = .yes ∧ e.matchesTopic check_fa197034e485_40 = .yes ∧
    (t = check_fa197034e485_40.main ∨ check_fa197034e485_40.paired = some t) :=
  stated_iff check_fa197034e485_40 e t
example : tests check_fa197034e485_40 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十二条（节选）　本市鼓励单位和个人在实施专利、进入国外市场前或者拟上市等阶段，委托专业机构对产品或者技术是否侵犯他人专利权进行专利实施调查。
单项政策用词核对
-/
def check_2e1a026705c4_22 : Rule :=
  ⟨"本市", "单位和个人在实施专利、进入国外市场前或者拟上市等阶段，委托专业机构对产品或者技术是否侵犯他人专利权进行专利实施调查", .encourage, none⟩
theorem rule_2e1a026705c4_22 (e : Evidence) (t : Term) :
    review check_2e1a026705c4_22 e t = .stated ↔
    e.applies check_2e1a026705c4_22 = .yes ∧ e.matchesTopic check_2e1a026705c4_22 = .yes ∧
    (t = check_2e1a026705c4_22.main ∨ check_2e1a026705c4_22.paired = some t) :=
  stated_iff check_2e1a026705c4_22 e t
example : tests check_2e1a026705c4_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十九条（节选）　鼓励各类市场主体拓展适合网络销售的农产品、农业生产资料、休闲农业等产品和服务，引导电子商务企业与新型农业生产经营主体、农产品批发市场、连锁超市等建立多种形式的联营协作关系，拓展农产品网络销售渠道。
单项政策用词核对
-/
def check_a8975c7c9aa4_19 : Rule :=
  ⟨"", "各类市场主体拓展适合网络销售的农产品、农业生产资料、休闲农业等产品和服务，引导电子商务企业与新型农业生产经营主体、农产品批发市场、连锁超市等建立多种形式的联营协作关系，拓展农产品网络销售渠道", .encourage, none⟩
theorem rule_a8975c7c9aa4_19 (e : Evidence) (t : Term) :
    review check_a8975c7c9aa4_19 e t = .stated ↔
    e.applies check_a8975c7c9aa4_19 = .yes ∧ e.matchesTopic check_a8975c7c9aa4_19 = .yes ∧
    (t = check_a8975c7c9aa4_19.main ∨ check_a8975c7c9aa4_19.paired = some t) :=
  stated_iff check_a8975c7c9aa4_19 e t
example : tests check_a8975c7c9aa4_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十五条（节选）　本市提倡适龄婚育、优生优育。
单项政策用词核对
-/
def check_a0fc0b3c2f55_15 : Rule :=
  ⟨"本市", "适龄婚育、优生优育", .promote, none⟩
theorem rule_a0fc0b3c2f55_15 (e : Evidence) (t : Term) :
    review check_a0fc0b3c2f55_15 e t = .stated ↔
    e.applies check_a0fc0b3c2f55_15 = .yes ∧ e.matchesTopic check_a0fc0b3c2f55_15 = .yes ∧
    (t = check_a0fc0b3c2f55_15.main ∨ check_a0fc0b3c2f55_15.paired = some t) :=
  stated_iff check_a0fc0b3c2f55_15 e t
example : tests check_a0fc0b3c2f55_15 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第八条（节选）　鼓励和支持境内外的组织、个人在本市依法创办中小企业。
两项政策用词核对
-/
def check_fd08311c2ccb_8 : Rule :=
  ⟨"", "境内外的组织、个人在本市依法创办中小企业", .encourage, (some .support)⟩
theorem rule_fd08311c2ccb_8 (e : Evidence) (t : Term) :
    review check_fd08311c2ccb_8 e t = .stated ↔
    e.applies check_fd08311c2ccb_8 = .yes ∧ e.matchesTopic check_fd08311c2ccb_8 = .yes ∧
    (t = check_fd08311c2ccb_8.main ∨ check_fd08311c2ccb_8.paired = some t) :=
  stated_iff check_fd08311c2ccb_8 e t
example : tests check_fd08311c2ccb_8 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十五条（节选）　鼓励和支持创业指导、投资融资、技术、法律、知识产权、信息、管理咨询、职业技能培训等各类专业服务机构发展，增强服务功能，引导其为中小企业发展提供良好服务。
两项政策用词核对
-/
def check_fd08311c2ccb_45 : Rule :=
  ⟨"", "创业指导、投资融资、技术、法律、知识产权、信息、管理咨询、职业技能培训等各类专业服务机构发展，增强服务功能，引导其为中小企业发展提供良好服务", .encourage, (some .support)⟩
theorem rule_fd08311c2ccb_45 (e : Evidence) (t : Term) :
    review check_fd08311c2ccb_45 e t = .stated ↔
    e.applies check_fd08311c2ccb_45 = .yes ∧ e.matchesTopic check_fd08311c2ccb_45 = .yes ∧
    (t = check_fd08311c2ccb_45.main ∨ check_fd08311c2ccb_45.paired = some t) :=
  stated_iff check_fd08311c2ccb_45 e t
example : tests check_fd08311c2ccb_45 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第二十二条（节选）　鼓励企业、高等学校、科研院所和个人以转让、许可、作价投资等方式在天开高教科创园转化科技成果。
单项政策用词核对
-/
def check_02801c824f6b_22 : Rule :=
  ⟨"", "企业、高等学校、科研院所和个人以转让、许可、作价投资等方式在天开高教科创园转化科技成果", .encourage, none⟩
theorem rule_02801c824f6b_22 (e : Evidence) (t : Term) :
    review check_02801c824f6b_22 e t = .stated ↔
    e.applies check_02801c824f6b_22 = .yes ∧ e.matchesTopic check_02801c824f6b_22 = .yes ∧
    (t = check_02801c824f6b_22.main ∨ check_02801c824f6b_22.paired = some t) :=
  stated_iff check_02801c824f6b_22 e t
example : tests check_02801c824f6b_22 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第五十九条（节选）　鼓励动物饲养单位和个人参加动物疫病保险。
单项政策用词核对
-/
def check_1be1187dbca8_59 : Rule :=
  ⟨"", "动物饲养单位和个人参加动物疫病保险", .encourage, none⟩
theorem rule_1be1187dbca8_59 (e : Evidence) (t : Term) :
    review check_1be1187dbca8_59 e t = .stated ↔
    e.applies check_1be1187dbca8_59 = .yes ∧ e.matchesTopic check_1be1187dbca8_59 = .yes ∧
    (t = check_1be1187dbca8_59.main ∨ check_1be1187dbca8_59.paired = some t) :=
  stated_iff check_1be1187dbca8_59 e t
example : tests check_1be1187dbca8_59 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三十三条（节选）　本市鼓励城镇学校校长、教师和高等学校优秀毕业生到农村地区学校从事义务教育工作，并在职称（职务）评聘、进修培训、评选先进等方面同等条件下予以优先。
单项政策用词核对
-/
def check_a5d0d9d206bc_33 : Rule :=
  ⟨"本市", "城镇学校校长、教师和高等学校优秀毕业生到农村地区学校从事义务教育工作，并在职称（职务）评聘、进修培训、评选先进等方面同等条件下予以优先", .encourage, none⟩
theorem rule_a5d0d9d206bc_33 (e : Evidence) (t : Term) :
    review check_a5d0d9d206bc_33 e t = .stated ↔
    e.applies check_a5d0d9d206bc_33 = .yes ∧ e.matchesTopic check_a5d0d9d206bc_33 = .yes ∧
    (t = check_a5d0d9d206bc_33.main ∨ check_a5d0d9d206bc_33.paired = some t) :=
  stated_iff check_a5d0d9d206bc_33 e t
example : tests check_a5d0d9d206bc_33 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十五条（节选）　鼓励和支持利用革命遗址和纪念设施等红色旅游资源，开发红色旅游精品项目和路线，推动爱国主义教育和红色基因传承。
两项政策用词核对
-/
def check_5945dc7423fb_15 : Rule :=
  ⟨"", "利用革命遗址和纪念设施等红色旅游资源，开发红色旅游精品项目和路线，推动爱国主义教育和红色基因传承", .encourage, (some .support)⟩
theorem rule_5945dc7423fb_15 (e : Evidence) (t : Term) :
    review check_5945dc7423fb_15 e t = .stated ↔
    e.applies check_5945dc7423fb_15 = .yes ∧ e.matchesTopic check_5945dc7423fb_15 = .yes ∧
    (t = check_5945dc7423fb_15.main ∨ check_5945dc7423fb_15.paired = some t) :=
  stated_iff check_5945dc7423fb_15 e t
example : tests check_5945dc7423fb_15 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三十九条（节选）　本市鼓励和支持旅游志愿者开展旅游咨询、翻译接待、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供无偿服务。
两项政策用词核对
-/
def check_5945dc7423fb_39 : Rule :=
  ⟨"本市", "旅游志愿者开展旅游咨询、翻译接待、文明旅游引导、景区游览讲解和旅游应急救援等活动，为旅游者提供无偿服务", .encourage, (some .support)⟩
theorem rule_5945dc7423fb_39 (e : Evidence) (t : Term) :
    review check_5945dc7423fb_39 e t = .stated ↔
    e.applies check_5945dc7423fb_39 = .yes ∧ e.matchesTopic check_5945dc7423fb_39 = .yes ∧
    (t = check_5945dc7423fb_39.main ∨ check_5945dc7423fb_39.paired = some t) :=
  stated_iff check_5945dc7423fb_39 e t
example : tests check_5945dc7423fb_39 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十八条（节选）　鼓励档案馆和机关、团体、企业事业单位以及其他组织挖掘红色档案资源、编辑出版红色档案史料、举办红色档案专题展览、依托红色档案创作传播文艺作品，弘扬红色文化、传承红色基因。
单项政策用词核对
-/
def check_a01d2347a516_38 : Rule :=
  ⟨"", "档案馆和机关、团体、企业事业单位以及其他组织挖掘红色档案资源、编辑出版红色档案史料、举办红色档案专题展览、依托红色档案创作传播文艺作品，弘扬红色文化、传承红色基因", .encourage, none⟩
theorem rule_a01d2347a516_38 (e : Evidence) (t : Term) :
    review check_a01d2347a516_38 e t = .stated ↔
    e.applies check_a01d2347a516_38 = .yes ∧ e.matchesTopic check_a01d2347a516_38 = .yes ∧
    (t = check_a01d2347a516_38.main ∨ check_a01d2347a516_38.paired = some t) :=
  stated_iff check_a01d2347a516_38 e t
example : tests check_a01d2347a516_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第十八条（节选）　鼓励其他企业、社会组织节约使用和重复利用办公用品，减少使用一次性用品。
单项政策用词核对
-/
def check_97e8557f0368_18 : Rule :=
  ⟨"", "其他企业、社会组织节约使用和重复利用办公用品，减少使用一次性用品", .encourage, none⟩
theorem rule_97e8557f0368_18 (e : Evidence) (t : Term) :
    review check_97e8557f0368_18 e t = .stated ↔
    e.applies check_97e8557f0368_18 = .yes ∧ e.matchesTopic check_97e8557f0368_18 = .yes ∧
    (t = check_97e8557f0368_18.main ∨ check_97e8557f0368_18.paired = some t) :=
  stated_iff check_97e8557f0368_18 e t
example : tests check_97e8557f0368_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十九条（节选）　鼓励其他企业、社会组织节约使用和重复利用办公用品。
单项政策用词核对
-/
def check_c4127df071bb_39 : Rule :=
  ⟨"", "其他企业、社会组织节约使用和重复利用办公用品", .encourage, none⟩
theorem rule_c4127df071bb_39 (e : Evidence) (t : Term) :
    review check_c4127df071bb_39 e t = .stated ↔
    e.applies check_c4127df071bb_39 = .yes ∧ e.matchesTopic check_c4127df071bb_39 = .yes ∧
    (t = check_c4127df071bb_39.main ∨ check_c4127df071bb_39.paired = some t) :=
  stated_iff check_c4127df071bb_39 e t
example : tests check_c4127df071bb_39 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十七条（节选）　鼓励和支持档案馆、党史馆、纪念馆、博物馆、图书馆等研究、收藏单位加强对红色资源相关资料、实物的征集工作。
两项政策用词核对
-/
def check_73ae437a02ae_17 : Rule :=
  ⟨"", "档案馆、党史馆、纪念馆、博物馆、图书馆等研究、收藏单位加强对红色资源相关资料、实物的征集工作", .encourage, (some .support)⟩
theorem rule_73ae437a02ae_17 (e : Evidence) (t : Term) :
    review check_73ae437a02ae_17 e t = .stated ↔
    e.applies check_73ae437a02ae_17 = .yes ∧ e.matchesTopic check_73ae437a02ae_17 = .yes ∧
    (t = check_73ae437a02ae_17.main ∨ check_73ae437a02ae_17.paired = some t) :=
  stated_iff check_73ae437a02ae_17 e t
example : tests check_73ae437a02ae_17 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
