import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十四条（节选）　鼓励在自贸试验区设立投资性公司、地区总部、总部型机构、事业部总部以及研发中心、销售中心、物流中心和结算中心。
鼓励事项
-/
def check_91637a509686_24 : Rule := ⟨.encourage, "", none, "在自贸试验区设立投资性公司、地区总部、总部型机构、事业部总部以及研发中心、销售中心、物流中心和结算中心"⟩
theorem rule_91637a509686_24 (e : Evidence) (c : Claim) :
    review check_91637a509686_24 e c = .matchesText ↔ applies check_91637a509686_24 e c :=
  matches_iff check_91637a509686_24 e c
example : tests check_91637a509686_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十七条（节选）　鼓励企业、事业单位和个人依法采取专利权入股、许可、转让等方式促进专利的转化实施。
鼓励事项
-/
def check_8db0bf5a8a17_17 : Rule := ⟨.encourage, "", none, "企业、事业单位和个人依法采取专利权入股、许可、转让等方式促进专利的转化实施"⟩
theorem rule_8db0bf5a8a17_17 (e : Evidence) (c : Claim) :
    review check_8db0bf5a8a17_17 e c = .matchesText ↔ applies check_8db0bf5a8a17_17 e c :=
  matches_iff check_8db0bf5a8a17_17 e c
example : tests check_8db0bf5a8a17_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十二条（节选）　鼓励和支持各类干部培训机构、职业教育学校和中小学校开展知识产权教育。
鼓励与支持事项
-/
def check_8db0bf5a8a17_22 : Rule := ⟨.both, "", none, "各类干部培训机构、职业教育学校和中小学校开展知识产权教育"⟩
theorem rule_8db0bf5a8a17_22 (e : Evidence) (c : Claim) :
    review check_8db0bf5a8a17_22 e c = .matchesText ↔ applies check_8db0bf5a8a17_22 e c :=
  matches_iff check_8db0bf5a8a17_22 e c
example : tests check_8db0bf5a8a17_22 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十五条（节选）　鼓励和支持社会力量依法设立专利代理、专利技术贸易、专利资产评估、专利信息服务、专利咨询等专利中介服务机构。
鼓励与支持事项
-/
def check_8db0bf5a8a17_25 : Rule := ⟨.both, "", none, "社会力量依法设立专利代理、专利技术贸易、专利资产评估、专利信息服务、专利咨询等专利中介服务机构"⟩
theorem rule_8db0bf5a8a17_25 (e : Evidence) (c : Claim) :
    review check_8db0bf5a8a17_25 e c = .matchesText ↔ applies check_8db0bf5a8a17_25 e c :=
  matches_iff check_8db0bf5a8a17_25 e c
example : tests check_8db0bf5a8a17_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十八条（节选）　支持和鼓励中医医院设置中医（专长）医师岗位。
鼓励与支持事项
-/
def check_e0158d0e7f7b_18 : Rule := ⟨.both, "", none, "中医医院设置中医（专长）医师岗位"⟩
theorem rule_e0158d0e7f7b_18 (e : Evidence) (c : Claim) :
    review check_e0158d0e7f7b_18 e c = .matchesText ↔ applies check_e0158d0e7f7b_18 e c :=
  matches_iff check_e0158d0e7f7b_18 e c
example : tests check_e0158d0e7f7b_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第二十九条（节选）　鼓励中小企业参与山区、边境、民族地区乡村振兴和农业产业化开发建设。
鼓励事项
-/
def check_4c7f832d92d2_29 : Rule := ⟨.encourage, "", none, "中小企业参与山区、边境、民族地区乡村振兴和农业产业化开发建设"⟩
theorem rule_4c7f832d92d2_29 (e : Evidence) (c : Claim) :
    review check_4c7f832d92d2_29 e c = .matchesText ↔ applies check_4c7f832d92d2_29 e c :=
  matches_iff check_4c7f832d92d2_29 e c
example : tests check_4c7f832d92d2_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十四条（节选）　鼓励国家和省在民族自治地方的科研开发机构积极为当地培养人才；
鼓励事项
-/
def check_7a5747c9611a_14 : Rule := ⟨.encourage, "", none, "国家和省在民族自治地方的科研开发机构积极为当地培养人才"⟩
theorem rule_7a5747c9611a_14 (e : Evidence) (c : Claim) :
    review check_7a5747c9611a_14 e c = .matchesText ↔ applies check_7a5747c9611a_14 e c :=
  matches_iff check_7a5747c9611a_14 e c
example : tests check_7a5747c9611a_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十四条（节选）　支持企业通过股权交易、依法发行股票、债券等直接融资方式为科技成果转化项目进行融资。
支持事项
-/
def check_063ba18f75c9_24 : Rule := ⟨.support, "", none, "企业通过股权交易、依法发行股票、债券等直接融资方式为科技成果转化项目进行融资"⟩
theorem rule_063ba18f75c9_24 (e : Evidence) (c : Claim) :
    review check_063ba18f75c9_24 e c = .matchesText ↔ applies check_063ba18f75c9_24 e c :=
  matches_iff check_063ba18f75c9_24 e c
example : tests check_063ba18f75c9_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第六条（节选）　鼓励公民、法人和其他组织投资信息化建设。
鼓励事项
-/
def check_e153af2ce67c_6 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织投资信息化建设"⟩
theorem rule_e153af2ce67c_6 (e : Evidence) (c : Claim) :
    review check_e153af2ce67c_6 e c = .matchesText ↔ applies check_e153af2ce67c_6 e c :=
  matches_iff check_e153af2ce67c_6 e c
example : tests check_e153af2ce67c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第十七条（节选）　鼓励具备条件的企业参与信息技术和信息产品国家标准的制订。
鼓励事项
-/
def check_e153af2ce67c_17 : Rule := ⟨.encourage, "", some "具备条件的", "企业参与信息技术和信息产品国家标准的制订"⟩
theorem rule_e153af2ce67c_17 (e : Evidence) (c : Claim) :
    review check_e153af2ce67c_17 e c = .matchesText ↔ applies check_e153af2ce67c_17 e c :=
  matches_iff check_e153af2ce67c_17 e c
example : tests check_e153af2ce67c_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第八条（节选）　鼓励社会力量举办以民间传统体育项目为主的体育健身活动。
鼓励事项
-/
def check_f94b97ff836f_8 : Rule := ⟨.encourage, "", none, "社会力量举办以民间传统体育项目为主的体育健身活动"⟩
theorem rule_f94b97ff836f_8 (e : Evidence) (c : Claim) :
    review check_f94b97ff836f_8 e c = .matchesText ↔ applies check_f94b97ff836f_8 e c :=
  matches_iff check_f94b97ff836f_8 e c
example : tests check_f94b97ff836f_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十二条（节选）　鼓励建立各类有益于身心健康的社会化全民健身组织。
鼓励事项
-/
def check_f94b97ff836f_12 : Rule := ⟨.encourage, "", none, "建立各类有益于身心健康的社会化全民健身组织"⟩
theorem rule_f94b97ff836f_12 (e : Evidence) (c : Claim) :
    review check_f94b97ff836f_12 e c = .matchesText ↔ applies check_f94b97ff836f_12 e c :=
  matches_iff check_f94b97ff836f_12 e c
example : tests check_f94b97ff836f_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第十三条（节选）　鼓励机关、企业事业单位和其他组织及个人为全民健身事业捐赠资金和设施。
鼓励事项
-/
def check_f94b97ff836f_13 : Rule := ⟨.encourage, "", none, "机关、企业事业单位和其他组织及个人为全民健身事业捐赠资金和设施"⟩
theorem rule_f94b97ff836f_13 (e : Evidence) (c : Claim) :
    review check_f94b97ff836f_13 e c = .matchesText ↔ applies check_f94b97ff836f_13 e c :=
  matches_iff check_f94b97ff836f_13 e c
example : tests check_f94b97ff836f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十八条（节选）　鼓励公民、法人和其他组织以投资捐助设施设备、资助项目、提供产品和服务等方式参与推广全民阅读。
鼓励事项
-/
def check_3da02191aee0_28 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织以投资捐助设施设备、资助项目、提供产品和服务等方式参与推广全民阅读"⟩
theorem rule_3da02191aee0_28 (e : Evidence) (c : Claim) :
    review check_3da02191aee0_28 e c = .matchesText ↔ applies check_3da02191aee0_28 e c :=
  matches_iff check_3da02191aee0_28 e c
example : tests check_3da02191aee0_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织参与公共文化服务。
鼓励与支持事项
-/
def check_e2cb45fe740c_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与公共文化服务"⟩
theorem rule_e2cb45fe740c_8 (e : Evidence) (c : Claim) :
    review check_e2cb45fe740c_8 e c = .matchesText ↔ applies check_e2cb45fe740c_8 e c :=
  matches_iff check_e2cb45fe740c_8 e c
example : tests check_e2cb45fe740c_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十五条（节选）　鼓励农业生产者生产无公害农产品。
鼓励事项
-/
def check_5daa6db1bd0f_15 : Rule := ⟨.encourage, "", none, "农业生产者生产无公害农产品"⟩
theorem rule_5daa6db1bd0f_15 (e : Evidence) (c : Claim) :
    review check_5daa6db1bd0f_15 e c = .matchesText ↔ applies check_5daa6db1bd0f_15 e c :=
  matches_iff check_5daa6db1bd0f_15 e c
example : tests check_5daa6db1bd0f_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十三条（节选）　鼓励农村居民参加商业医疗保险及其他形式的补充医疗保险。
鼓励事项
-/
def check_60583ffdd8c4_23 : Rule := ⟨.encourage, "", none, "农村居民参加商业医疗保险及其他形式的补充医疗保险"⟩
theorem rule_60583ffdd8c4_23 (e : Evidence) (c : Claim) :
    review check_60583ffdd8c4_23 e c = .matchesText ↔ applies check_60583ffdd8c4_23 e c :=
  matches_iff check_60583ffdd8c4_23 e c
example : tests check_60583ffdd8c4_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第四十八条（节选）　鼓励志愿者参与生态文明建设的宣传教育、社会实践等活动。
鼓励事项
-/
def check_289c28b8adbc_48 : Rule := ⟨.encourage, "", none, "志愿者参与生态文明建设的宣传教育、社会实践等活动"⟩
theorem rule_289c28b8adbc_48 (e : Evidence) (c : Claim) :
    review check_289c28b8adbc_48 e c = .matchesText ↔ applies check_289c28b8adbc_48 e c :=
  matches_iff check_289c28b8adbc_48 e c
example : tests check_289c28b8adbc_48 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第五十一条（节选）　鼓励社会资本参与生态文明建设。
鼓励事项
-/
def check_289c28b8adbc_51 : Rule := ⟨.encourage, "", none, "社会资本参与生态文明建设"⟩
theorem rule_289c28b8adbc_51 (e : Evidence) (c : Claim) :
    review check_289c28b8adbc_51 e c = .matchesText ↔ applies check_289c28b8adbc_51 e c :=
  matches_iff check_289c28b8adbc_51 e c
example : tests check_289c28b8adbc_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第六条（节选）　鼓励开发、引进发展经济与增加就业岗位兼顾的项目；
鼓励事项
-/
def check_1a799242c1e6_6 : Rule := ⟨.encourage, "", none, "开发、引进发展经济与增加就业岗位兼顾的项目"⟩
theorem rule_1a799242c1e6_6 (e : Evidence) (c : Claim) :
    review check_1a799242c1e6_6 e c = .matchesText ↔ applies check_1a799242c1e6_6 e c :=
  matches_iff check_1a799242c1e6_6 e c
example : tests check_1a799242c1e6_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第七条（节选）　鼓励企业、事业单位、社会团体和个人通过捐助、投资等方式参与保护历史文化名城、名镇、名村、名街。
鼓励事项
-/
def check_de6d0d43c97f_7 : Rule := ⟨.encourage, "", none, "企业、事业单位、社会团体和个人通过捐助、投资等方式参与保护历史文化名城、名镇、名村、名街"⟩
theorem rule_de6d0d43c97f_7 (e : Evidence) (c : Claim) :
    review check_de6d0d43c97f_7 e c = .matchesText ↔ applies check_de6d0d43c97f_7 e c :=
  matches_iff check_de6d0d43c97f_7 e c
example : tests check_de6d0d43c97f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第九条（节选）　鼓励单位和个人通过捐助、志愿服务等方式参与反家庭暴力工作。
鼓励事项
-/
def check_169c35ea7c19_9 : Rule := ⟨.encourage, "", none, "单位和个人通过捐助、志愿服务等方式参与反家庭暴力工作"⟩
theorem rule_169c35ea7c19_9 (e : Evidence) (c : Claim) :
    review check_169c35ea7c19_9 e c = .matchesText ↔ applies check_169c35ea7c19_9 e c :=
  matches_iff check_169c35ea7c19_9 e c
example : tests check_169c35ea7c19_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第九条（节选）　鼓励科研机构、大专院校、企业和个人研究开发科技含量高、拥有自主知识产权、节约能源和资源、经济适用、有利于环境保护的新型墙体材料以及相关技术、设备和工艺。
鼓励事项
-/
def check_224995b3831f_9 : Rule := ⟨.encourage, "", none, "科研机构、大专院校、企业和个人研究开发科技含量高、拥有自主知识产权、节约能源和资源、经济适用、有利于环境保护的新型墙体材料以及相关技术、设备和工艺"⟩
theorem rule_224995b3831f_9 (e : Evidence) (c : Claim) :
    review check_224995b3831f_9 e c = .matchesText ↔ applies check_224995b3831f_9 e c :=
  matches_iff check_224995b3831f_9 e c
example : tests check_224995b3831f_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第十八条（节选）　鼓励农村建筑工程使用新型墙体材料。
鼓励事项
-/
def check_224995b3831f_18 : Rule := ⟨.encourage, "", none, "农村建筑工程使用新型墙体材料"⟩
theorem rule_224995b3831f_18 (e : Evidence) (c : Claim) :
    review check_224995b3831f_18 e c = .matchesText ↔ applies check_224995b3831f_18 e c :=
  matches_iff check_224995b3831f_18 e c
example : tests check_224995b3831f_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第九条（节选）　鼓励社会资本投入、参与古茶树保护和合理利用。
鼓励事项
-/
def check_7728ff36266a_9 : Rule := ⟨.encourage, "", none, "社会资本投入、参与古茶树保护和合理利用"⟩
theorem rule_7728ff36266a_9 (e : Evidence) (c : Claim) :
    review check_7728ff36266a_9 e c = .matchesText ↔ applies check_7728ff36266a_9 e c :=
  matches_iff check_7728ff36266a_9 e c
example : tests check_7728ff36266a_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十四条（节选）　鼓励单位和个人依法开展茶文化展示、宣传、推介和对外交流。
鼓励事项
-/
def check_7728ff36266a_24 : Rule := ⟨.encourage, "", none, "单位和个人依法开展茶文化展示、宣传、推介和对外交流"⟩
theorem rule_7728ff36266a_24 (e : Evidence) (c : Claim) :
    review check_7728ff36266a_24 e c = .matchesText ↔ applies check_7728ff36266a_24 e c :=
  matches_iff check_7728ff36266a_24 e c
example : tests check_7728ff36266a_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省园艺植物新品种注册保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f8baa4b144dc9
原文节选
第十三条（节选）　鼓励依法从事园艺植物新品种的引进、繁育、生产、经营、转让和合作交流。
鼓励事项
-/
def check_d5fb545428a6_13 : Rule := ⟨.encourage, "", none, "依法从事园艺植物新品种的引进、繁育、生产、经营、转让和合作交流"⟩
theorem rule_d5fb545428a6_13 (e : Evidence) (c : Claim) :
    review check_d5fb545428a6_13 e c = .matchesText ↔ applies check_d5fb545428a6_13 e c :=
  matches_iff check_d5fb545428a6_13 e c
example : tests check_d5fb545428a6_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六条（节选）　鼓励社会公益组织和环境保护志愿者等依法参与固体废物污染环境防治的公益活动。
鼓励事项
-/
def check_88f520676101_6 : Rule := ⟨.encourage, "", none, "社会公益组织和环境保护志愿者等依法参与固体废物污染环境防治的公益活动"⟩
theorem rule_88f520676101_6 (e : Evidence) (c : Claim) :
    review check_88f520676101_6 e c = .matchesText ↔ applies check_88f520676101_6 e c :=
  matches_iff check_88f520676101_6 e c
example : tests check_88f520676101_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十七条（节选）　鼓励投保环境污染责任保险。
鼓励事项
-/
def check_88f520676101_77 : Rule := ⟨.encourage, "", none, "投保环境污染责任保险"⟩
theorem rule_88f520676101_77 (e : Evidence) (c : Claim) :
    review check_88f520676101_77 e c = .matchesText ↔ applies check_88f520676101_77 e c :=
  matches_iff check_88f520676101_77 e c
example : tests check_88f520676101_77 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第九条（节选）　鼓励和支持公民、法人和其他组织以捐赠、志愿服务等形式参与国家公园的保护、科学研究、科普教育等活动。
鼓励与支持事项
-/
def check_2a1f5f75a109_9 : Rule := ⟨.both, "", none, "公民、法人和其他组织以捐赠、志愿服务等形式参与国家公园的保护、科学研究、科普教育等活动"⟩
theorem rule_2a1f5f75a109_9 (e : Evidence) (c : Claim) :
    review check_2a1f5f75a109_9 e c = .matchesText ↔ applies check_2a1f5f75a109_9 e c :=
  matches_iff check_2a1f5f75a109_9 e c
example : tests check_2a1f5f75a109_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十六条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅。
鼓励事项
-/
def check_05f6355fd45e_56 : Rule := ⟨.encourage, "", none, "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅"⟩
theorem rule_05f6355fd45e_56 (e : Evidence) (c : Claim) :
    review check_05f6355fd45e_56 e c = .matchesText ↔ applies check_05f6355fd45e_56 e c :=
  matches_iff check_05f6355fd45e_56 e c
example : tests check_05f6355fd45e_56 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十六条（节选）　鼓励并支持金融机构加大对土壤污染防治项目的信贷投放。
鼓励与支持事项
-/
def check_ab2f3d2a2ddd_46 : Rule := ⟨.both, "", none, "金融机构加大对土壤污染防治项目的信贷投放"⟩
theorem rule_ab2f3d2a2ddd_46 (e : Evidence) (c : Claim) :
    review check_ab2f3d2a2ddd_46 e c = .matchesText ↔ applies check_ab2f3d2a2ddd_46 e c :=
  matches_iff check_ab2f3d2a2ddd_46 e c
example : tests check_ab2f3d2a2ddd_46 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十九条（节选）　鼓励、支持具有相应专业能力的单位参与土壤污染状况调查、风险评估、风险管控、修复和风险管控效果评估、修复效果评估、后期管理等活动；
鼓励与支持事项
-/
def check_ab2f3d2a2ddd_49 : Rule := ⟨.both, "", none, "具有相应专业能力的单位参与土壤污染状况调查、风险评估、风险管控、修复和风险管控效果评估、修复效果评估、后期管理等活动"⟩
theorem rule_ab2f3d2a2ddd_49 (e : Evidence) (c : Claim) :
    review check_ab2f3d2a2ddd_49 e c = .matchesText ↔ applies check_ab2f3d2a2ddd_49 e c :=
  matches_iff check_ab2f3d2a2ddd_49 e c
example : tests check_ab2f3d2a2ddd_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第八条（节选）　鼓励编纂部门志、行业志、专题志等志书。
鼓励事项
-/
def check_d100e2576239_8 : Rule := ⟨.encourage, "", none, "编纂部门志、行业志、专题志等志书"⟩
theorem rule_d100e2576239_8 (e : Evidence) (c : Claim) :
    review check_d100e2576239_8 e c = .matchesText ↔ applies check_d100e2576239_8 e c :=
  matches_iff check_d100e2576239_8 e c
example : tests check_d100e2576239_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十五条（节选）　鼓励边境地区积极开展志书编纂、旧志搜集整理、地方文献交换、地情调查研究、学术研讨等方面的国际交流与合作。
鼓励事项
-/
def check_d100e2576239_15 : Rule := ⟨.encourage, "", none, "边境地区积极开展志书编纂、旧志搜集整理、地方文献交换、地情调查研究、学术研讨等方面的国际交流与合作"⟩
theorem rule_d100e2576239_15 (e : Evidence) (c : Claim) :
    review check_d100e2576239_15 e c = .matchesText ↔ applies check_d100e2576239_15 e c :=
  matches_iff check_d100e2576239_15 e c
example : tests check_d100e2576239_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第九条（节选）　鼓励跨国公司来本省投资。
鼓励事项
-/
def check_29ddc9b31494_9 : Rule := ⟨.encourage, "", none, "跨国公司来本省投资"⟩
theorem rule_29ddc9b31494_9 (e : Evidence) (c : Claim) :
    review check_29ddc9b31494_9 e c = .matchesText ↔ applies check_29ddc9b31494_9 e c :=
  matches_iff check_29ddc9b31494_9 e c
example : tests check_29ddc9b31494_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十一条（节选）　鼓励外来投资者依法建立独资或者合资的产业发展基金、风险投资基金、担保机构等。
鼓励事项
-/
def check_29ddc9b31494_11 : Rule := ⟨.encourage, "", none, "外来投资者依法建立独资或者合资的产业发展基金、风险投资基金、担保机构等"⟩
theorem rule_29ddc9b31494_11 (e : Evidence) (c : Claim) :
    review check_29ddc9b31494_11 e c = .matchesText ↔ applies check_29ddc9b31494_11 e c :=
  matches_iff check_29ddc9b31494_11 e c
example : tests check_29ddc9b31494_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十七条（节选）　鼓励和支持环境公益诉讼。
鼓励与支持事项
-/
def check_7174976d2d29_17 : Rule := ⟨.both, "", none, "环境公益诉讼"⟩
theorem rule_7174976d2d29_17 (e : Evidence) (c : Claim) :
    review check_7174976d2d29_17 e c = .matchesText ↔ applies check_7174976d2d29_17 e c :=
  matches_iff check_7174976d2d29_17 e c
example : tests check_7174976d2d29_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十二条（节选）　鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品。
鼓励事项
-/
def check_7174976d2d29_22 : Rule := ⟨.encourage, "", none, "生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_7174976d2d29_22 (e : Evidence) (c : Claim) :
    review check_7174976d2d29_22 e c = .matchesText ↔ applies check_7174976d2d29_22 e c :=
  matches_iff check_7174976d2d29_22 e c
example : tests check_7174976d2d29_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三条（节选）　鼓励、支持单位和个人依法举办学前教育机构或者为学前教育提供资助。
鼓励与支持事项
-/
def check_f8a63c1ff232_3 : Rule := ⟨.both, "", none, "单位和个人依法举办学前教育机构或者为学前教育提供资助"⟩
theorem rule_f8a63c1ff232_3 (e : Evidence) (c : Claim) :
    review check_f8a63c1ff232_3 e c = .matchesText ↔ applies check_f8a63c1ff232_3 e c :=
  matches_iff check_f8a63c1ff232_3 e c
example : tests check_f8a63c1ff232_3 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第六条（节选）　鼓励单位和个人资助义务教育事业。
鼓励事项
-/
def check_e8176409a317_6 : Rule := ⟨.encourage, "", none, "单位和个人资助义务教育事业"⟩
theorem rule_e8176409a317_6 (e : Evidence) (c : Claim) :
    review check_e8176409a317_6 e c = .matchesText ↔ applies check_e8176409a317_6 e c :=
  matches_iff check_e8176409a317_6 e c
example : tests check_e8176409a317_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十七条（节选）　鼓励和支持引进国外、省外资金发展本省高新农业技术产业；
鼓励与支持事项
-/
def check_793b1d32662b_17 : Rule := ⟨.both, "", none, "引进国外、省外资金发展本省高新农业技术产业"⟩
theorem rule_793b1d32662b_17 (e : Evidence) (c : Claim) :
    review check_793b1d32662b_17 e c = .matchesText ↔ applies check_793b1d32662b_17 e c :=
  matches_iff check_793b1d32662b_17 e c
example : tests check_793b1d32662b_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第九条（节选）　鼓励国家机关、事业单位、社会团体、企业、个体经济组织、民办非企业单位等组织和个人为保障妇女权益开展捐资、助学、扶贫、救助等社会公益活动。
鼓励事项
-/
def check_8db231baf677_9 : Rule := ⟨.encourage, "", none, "国家机关、事业单位、社会团体、企业、个体经济组织、民办非企业单位等组织和个人为保障妇女权益开展捐资、助学、扶贫、救助等社会公益活动"⟩
theorem rule_8db231baf677_9 (e : Evidence) (c : Claim) :
    review check_8db231baf677_9 e c = .matchesText ↔ applies check_8db231baf677_9 e c :=
  matches_iff check_8db231baf677_9 e c
example : tests check_8db231baf677_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十五条（节选）　鼓励在民族地区工作的教师学习使用当地通用的少数民族语言。
鼓励事项
-/
def check_e0f5dbee46f3_15 : Rule := ⟨.encourage, "", none, "在民族地区工作的教师学习使用当地通用的少数民族语言"⟩
theorem rule_e0f5dbee46f3_15 (e : Evidence) (c : Claim) :
    review check_e0f5dbee46f3_15 e c = .matchesText ↔ applies check_e0f5dbee46f3_15 e c :=
  matches_iff check_e0f5dbee46f3_15 e c
example : tests check_e0f5dbee46f3_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第二十四条（节选）　支持民族学校开展教育交流与合作。
支持事项
-/
def check_e0f5dbee46f3_24 : Rule := ⟨.support, "", none, "民族学校开展教育交流与合作"⟩
theorem rule_e0f5dbee46f3_24 (e : Evidence) (c : Claim) :
    review check_e0f5dbee46f3_24 e c = .matchesText ↔ applies check_e0f5dbee46f3_24 e c :=
  matches_iff check_e0f5dbee46f3_24 e c
example : tests check_e0f5dbee46f3_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第八条（节选）　鼓励支持文艺工作者使用少数民族语言文字从事文学艺术的创作和演出；
鼓励与支持事项
-/
def check_8eb53944d164_8 : Rule := ⟨.both, "", none, "文艺工作者使用少数民族语言文字从事文学艺术的创作和演出"⟩
theorem rule_8eb53944d164_8 (e : Evidence) (c : Claim) :
    review check_8eb53944d164_8 e c = .matchesText ↔ applies check_8eb53944d164_8 e c :=
  matches_iff check_8eb53944d164_8 e c
example : tests check_8eb53944d164_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第七条（节选）　鼓励在工程造价计算中开发、应用计算机软件。
鼓励事项
-/
def check_1822cd00a144_7 : Rule := ⟨.encourage, "", none, "在工程造价计算中开发、应用计算机软件"⟩
theorem rule_1822cd00a144_7 (e : Evidence) (c : Claim) :
    review check_1822cd00a144_7 e c = .matchesText ↔ applies check_1822cd00a144_7 e c :=
  matches_iff check_1822cd00a144_7 e c
example : tests check_1822cd00a144_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第十五条（节选）　鼓励社会公众以电子支付或者其他合法的形式开展捐赠。
鼓励事项
-/
def check_df51939f6279_15 : Rule := ⟨.encourage, "", none, "社会公众以电子支付或者其他合法的形式开展捐赠"⟩
theorem rule_df51939f6279_15 (e : Evidence) (c : Claim) :
    review check_df51939f6279_15 e c = .matchesText ↔ applies check_df51939f6279_15 e c :=
  matches_iff check_df51939f6279_15 e c
example : tests check_df51939f6279_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第十八条（节选）　鼓励和支持慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务。
鼓励与支持事项
-/
def check_df51939f6279_18 : Rule := ⟨.both, "", none, "慈善组织委托有服务专长的社会工作服务机构提供专业化慈善服务"⟩
theorem rule_df51939f6279_18 (e : Evidence) (c : Claim) :
    review check_df51939f6279_18 e c = .matchesText ↔ applies check_df51939f6279_18 e c :=
  matches_iff check_df51939f6279_18 e c
example : tests check_df51939f6279_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十条（节选）　鼓励基层群众性自治组织、单位和社区居民积极开展帮扶困难居民、改善居住环境、完善公共设施等有利于社区和谐发展的慈善活动。
鼓励事项
-/
def check_df51939f6279_20 : Rule := ⟨.encourage, "", none, "基层群众性自治组织、单位和社区居民积极开展帮扶困难居民、改善居住环境、完善公共设施等有利于社区和谐发展的慈善活动"⟩
theorem rule_df51939f6279_20 (e : Evidence) (c : Claim) :
    review check_df51939f6279_20 e c = .matchesText ↔ applies check_df51939f6279_20 e c :=
  matches_iff check_df51939f6279_20 e c
example : tests check_df51939f6279_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第五十七条（节选）　鼓励单位和个人以捐赠、志愿服务、公益活动等形式保护抚仙湖。
鼓励事项
-/
def check_825220ef7a38_57 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、志愿服务、公益活动等形式保护抚仙湖"⟩
theorem rule_825220ef7a38_57 (e : Evidence) (c : Claim) :
    review check_825220ef7a38_57 e c = .matchesText ↔ applies check_825220ef7a38_57 e c :=
  matches_iff check_825220ef7a38_57 e c
example : tests check_825220ef7a38_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五十七条（节选）　鼓励单位和个人以捐赠、志愿服务、公益活动等形式保护星云湖。
鼓励事项
-/
def check_ca9129c41251_57 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、志愿服务、公益活动等形式保护星云湖"⟩
theorem rule_ca9129c41251_57 (e : Evidence) (c : Claim) :
    review check_ca9129c41251_57 e c = .matchesText ↔ applies check_ca9129c41251_57 e c :=
  matches_iff check_ca9129c41251_57 e c
example : tests check_ca9129c41251_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第五条（节选）　鼓励单位和个人参与市容、园林绿化和环境卫生等公益活动。
鼓励事项
-/
def check_9374027db797_5 : Rule := ⟨.encourage, "", none, "单位和个人参与市容、园林绿化和环境卫生等公益活动"⟩
theorem rule_9374027db797_5 (e : Evidence) (c : Claim) :
    review check_9374027db797_5 e c = .matchesText ↔ applies check_9374027db797_5 e c :=
  matches_iff check_9374027db797_5 e c
example : tests check_9374027db797_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十七条（节选）　鼓励单位和个人以捐赠、志愿服务、公益活动等形式保护杞麓湖。
鼓励事项
-/
def check_3987c82b6028_57 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、志愿服务、公益活动等形式保护杞麓湖"⟩
theorem rule_3987c82b6028_57 (e : Evidence) (c : Claim) :
    review check_3987c82b6028_57 e c = .matchesText ↔ applies check_3987c82b6028_57 e c :=
  matches_iff check_3987c82b6028_57 e c
example : tests check_3987c82b6028_57 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十一条（节选）　鼓励单位和个人向国家档案馆捐献、寄存、出售其所有的对国家和社会具有重要保存价值的档案。
鼓励事项
-/
def check_771023c484ae_21 : Rule := ⟨.encourage, "", none, "单位和个人向国家档案馆捐献、寄存、出售其所有的对国家和社会具有重要保存价值的档案"⟩
theorem rule_771023c484ae_21 (e : Evidence) (c : Claim) :
    review check_771023c484ae_21 e c = .matchesText ↔ applies check_771023c484ae_21 e c :=
  matches_iff check_771023c484ae_21 e c
example : tests check_771023c484ae_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十八条（节选）　鼓励和支持机关、团体、企业事业单位和其他组织开展数字档案室建设。
鼓励与支持事项
-/
def check_771023c484ae_48 : Rule := ⟨.both, "", none, "机关、团体、企业事业单位和其他组织开展数字档案室建设"⟩
theorem rule_771023c484ae_48 (e : Evidence) (c : Claim) :
    review check_771023c484ae_48 e c = .matchesText ↔ applies check_771023c484ae_48 e c :=
  matches_iff check_771023c484ae_48 e c
example : tests check_771023c484ae_48 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第六条（节选）　鼓励社会组织或者个人捐资办学。
鼓励事项
-/
def check_3235798723b2_6 : Rule := ⟨.encourage, "", none, "社会组织或者个人捐资办学"⟩
theorem rule_3235798723b2_6 (e : Evidence) (c : Claim) :
    review check_3235798723b2_6 e c = .matchesText ↔ applies check_3235798723b2_6 e c :=
  matches_iff check_3235798723b2_6 e c
example : tests check_3235798723b2_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第二十一条（节选）　鼓励大中专毕业生到民办学校任教、任职；
鼓励事项
-/
def check_3235798723b2_21 : Rule := ⟨.encourage, "", none, "大中专毕业生到民办学校任教、任职"⟩
theorem rule_3235798723b2_21 (e : Evidence) (c : Claim) :
    review check_3235798723b2_21 e c = .matchesText ↔ applies check_3235798723b2_21 e c :=
  matches_iff check_3235798723b2_21 e c
example : tests check_3235798723b2_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第七条（节选）　鼓励社会团体、公民积极参与示范区建设工作。
鼓励事项
-/
def check_2591f34581ed_7 : Rule := ⟨.encourage, "", none, "社会团体、公民积极参与示范区建设工作"⟩
theorem rule_2591f34581ed_7 (e : Evidence) (c : Claim) :
    review check_2591f34581ed_7 e c = .matchesText ↔ applies check_2591f34581ed_7 e c :=
  matches_iff check_2591f34581ed_7 e c
example : tests check_2591f34581ed_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十三条（节选）　鼓励中央驻滇和省属国有企业聘用少数民族经营管理和专业技术人员。
鼓励事项
-/
def check_2591f34581ed_23 : Rule := ⟨.encourage, "", none, "中央驻滇和省属国有企业聘用少数民族经营管理和专业技术人员"⟩
theorem rule_2591f34581ed_23 (e : Evidence) (c : Claim) :
    review check_2591f34581ed_23 e c = .matchesText ↔ applies check_2591f34581ed_23 e c :=
  matches_iff check_2591f34581ed_23 e c
example : tests check_2591f34581ed_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第五条（节选）　鼓励支持单位和个人投资参与水利工程的管理和保护。
鼓励与支持事项
-/
def check_9b95c1a0a03f_5 : Rule := ⟨.both, "", none, "单位和个人投资参与水利工程的管理和保护"⟩
theorem rule_9b95c1a0a03f_5 (e : Evidence) (c : Claim) :
    review check_9b95c1a0a03f_5 e c = .matchesText ↔ applies check_9b95c1a0a03f_5 e c :=
  matches_iff check_9b95c1a0a03f_5 e c
example : tests check_9b95c1a0a03f_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第五条（节选）　鼓励和支持社会力量参与水土保持工作。
鼓励与支持事项
-/
def check_abd02babb14d_5 : Rule := ⟨.both, "", none, "社会力量参与水土保持工作"⟩
theorem rule_abd02babb14d_5 (e : Evidence) (c : Claim) :
    review check_abd02babb14d_5 e c = .matchesText ↔ applies check_abd02babb14d_5 e c :=
  matches_iff check_abd02babb14d_5 e c
example : tests check_abd02babb14d_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十一条（节选）　鼓励引进社会资本依法对传统村落资源进行合理利用。
鼓励事项
-/
def check_73344a18beca_51 : Rule := ⟨.encourage, "", none, "引进社会资本依法对传统村落资源进行合理利用"⟩
theorem rule_73344a18beca_51 (e : Evidence) (c : Claim) :
    review check_73344a18beca_51 e c = .matchesText ↔ applies check_73344a18beca_51 e c :=
  matches_iff check_73344a18beca_51 e c
example : tests check_73344a18beca_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十四条（节选）　鼓励企业、高等学校、科研机构以及其他单位和个人针对泸沽湖保护、治理开展科学研究和技术创新。
鼓励事项
-/
def check_73344a18beca_54 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构以及其他单位和个人针对泸沽湖保护、治理开展科学研究和技术创新"⟩
theorem rule_73344a18beca_54 (e : Evidence) (c : Claim) :
    review check_73344a18beca_54 e c = .matchesText ↔ applies check_73344a18beca_54 e c :=
  matches_iff check_73344a18beca_54 e c
example : tests check_73344a18beca_54 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第七条（节选）　鼓励群众性护渔组织依法开展护渔活动。
鼓励事项
-/
def check_2d2efe5c1d31_7 : Rule := ⟨.encourage, "", none, "群众性护渔组织依法开展护渔活动"⟩
theorem rule_2d2efe5c1d31_7 (e : Evidence) (c : Claim) :
    review check_2d2efe5c1d31_7 e c = .matchesText ↔ applies check_2d2efe5c1d31_7 e c :=
  matches_iff check_2d2efe5c1d31_7 e c
example : tests check_2d2efe5c1d31_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十条（节选）　鼓励企业、高等学校、科研机构以及其他单位和个人对滇池保护、治理开展科学研究和技术创新。
鼓励事项
-/
def check_d6c95ee6fdca_70 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构以及其他单位和个人对滇池保护、治理开展科学研究和技术创新"⟩
theorem rule_d6c95ee6fdca_70 (e : Evidence) (c : Claim) :
    review check_d6c95ee6fdca_70 e c = .matchesText ↔ applies check_d6c95ee6fdca_70 e c :=
  matches_iff check_d6c95ee6fdca_70 e c
example : tests check_d6c95ee6fdca_70 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十二条（节选）　鼓励依法利用澄江化石地资源开展科学研究、学术交流、科普教学、科普宣传、文化创意等活动。
鼓励事项
-/
def check_f3783eef4937_22 : Rule := ⟨.encourage, "", none, "依法利用澄江化石地资源开展科学研究、学术交流、科普教学、科普宣传、文化创意等活动"⟩
theorem rule_f3783eef4937_22 (e : Evidence) (c : Claim) :
    review check_f3783eef4937_22 e c = .matchesText ↔ applies check_f3783eef4937_22 e c :=
  matches_iff check_f3783eef4937_22 e c
example : tests check_f3783eef4937_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第五十条（节选）　鼓励企业事业单位和其他生产经营者投保环境污染责任保险。
鼓励事项
-/
def check_7c44ac69deaa_50 : Rule := ⟨.encourage, "", none, "企业事业单位和其他生产经营者投保环境污染责任保险"⟩
theorem rule_7c44ac69deaa_50 (e : Evidence) (c : Claim) :
    review check_7c44ac69deaa_50 e c = .matchesText ↔ applies check_7c44ac69deaa_50 e c :=
  matches_iff check_7c44ac69deaa_50 e c
example : tests check_7c44ac69deaa_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第七条（节选）　鼓励社会资本按照国家有关规定参与电信设施建设和维护。
鼓励事项
-/
def check_8c89f888c171_7 : Rule := ⟨.encourage, "", none, "社会资本按照国家有关规定参与电信设施建设和维护"⟩
theorem rule_8c89f888c171_7 (e : Evidence) (c : Claim) :
    review check_8c89f888c171_7 e c = .matchesText ↔ applies check_8c89f888c171_7 e c :=
  matches_iff check_8c89f888c171_7 e c
example : tests check_8c89f888c171_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第六条（节选）　鼓励企业事业单位、社会组织和个人积极参与矛盾纠纷化解工作。
鼓励事项
-/
def check_107e7062defb_6 : Rule := ⟨.encourage, "", none, "企业事业单位、社会组织和个人积极参与矛盾纠纷化解工作"⟩
theorem rule_107e7062defb_6 (e : Evidence) (c : Claim) :
    review check_107e7062defb_6 e c = .matchesText ↔ applies check_107e7062defb_6 e c :=
  matches_iff check_107e7062defb_6 e c
example : tests check_107e7062defb_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十二条（节选）　鼓励律师积极参与矛盾纠纷化解工作。
鼓励事项
-/
def check_107e7062defb_22 : Rule := ⟨.encourage, "", none, "律师积极参与矛盾纠纷化解工作"⟩
theorem rule_107e7062defb_22 (e : Evidence) (c : Claim) :
    review check_107e7062defb_22 e c = .matchesText ↔ applies check_107e7062defb_22 e c :=
  matches_iff check_107e7062defb_22 e c
example : tests check_107e7062defb_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十三条（节选）　鼓励和支持公道正派、热心调解、群众认可的社会人士参与矛盾纠纷化解。
鼓励与支持事项
-/
def check_107e7062defb_23 : Rule := ⟨.both, "", none, "公道正派、热心调解、群众认可的社会人士参与矛盾纠纷化解"⟩
theorem rule_107e7062defb_23 (e : Evidence) (c : Claim) :
    review check_107e7062defb_23 e c = .matchesText ↔ applies check_107e7062defb_23 e c :=
  matches_iff check_107e7062defb_23 e c
example : tests check_107e7062defb_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十四条（节选）　鼓励、支持公证机构参与公安派出所和人民法院的调解工作。
鼓励与支持事项
-/
def check_107e7062defb_34 : Rule := ⟨.both, "", none, "公证机构参与公安派出所和人民法院的调解工作"⟩
theorem rule_107e7062defb_34 (e : Evidence) (c : Claim) :
    review check_107e7062defb_34 e c = .matchesText ↔ applies check_107e7062defb_34 e c :=
  matches_iff check_107e7062defb_34 e c
example : tests check_107e7062defb_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第四十二条（节选）　鼓励有关部门和单位与市场信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警等方面开展合作。
鼓励事项
-/
def check_646339c1cae0_42 : Rule := ⟨.encourage, "", none, "有关部门和单位与市场信用服务机构在社会信用信息采集、归集、共享、大数据分析、风险预警等方面开展合作"⟩
theorem rule_646339c1cae0_42 (e : Evidence) (c : Claim) :
    review check_646339c1cae0_42 e c = .matchesText ↔ applies check_646339c1cae0_42 e c :=
  matches_iff check_646339c1cae0_42 e c
example : tests check_646339c1cae0_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十二条（节选）　鼓励社会组织和个人依法对社会科学普及事业进行捐赠。
鼓励事项
-/
def check_60ebaf5d7016_32 : Rule := ⟨.encourage, "", none, "社会组织和个人依法对社会科学普及事业进行捐赠"⟩
theorem rule_60ebaf5d7016_32 (e : Evidence) (c : Claim) :
    review check_60ebaf5d7016_32 e c = .matchesText ↔ applies check_60ebaf5d7016_32 e c :=
  matches_iff check_60ebaf5d7016_32 e c
example : tests check_60ebaf5d7016_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十六条（节选）　鼓励单位和个人利用互联网等现代传媒开展科普活动。
鼓励事项
-/
def check_38bcbcf0f3e8_16 : Rule := ⟨.encourage, "", none, "单位和个人利用互联网等现代传媒开展科普活动"⟩
theorem rule_38bcbcf0f3e8_16 (e : Evidence) (c : Claim) :
    review check_38bcbcf0f3e8_16 e c = .matchesText ↔ applies check_38bcbcf0f3e8_16 e c :=
  matches_iff check_38bcbcf0f3e8_16 e c
example : tests check_38bcbcf0f3e8_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十三条（节选）　鼓励企业建立或者与国内外企业、高等学校和科研院所合作建立企业研究开发机构。
鼓励事项
-/
def check_44be6c3b5df0_13 : Rule := ⟨.encourage, "", none, "企业建立或者与国内外企业、高等学校和科研院所合作建立企业研究开发机构"⟩
theorem rule_44be6c3b5df0_13 (e : Evidence) (c : Claim) :
    review check_44be6c3b5df0_13 e c = .matchesText ↔ applies check_44be6c3b5df0_13 e c :=
  matches_iff check_44be6c3b5df0_13 e c
example : tests check_44be6c3b5df0_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十五条（节选）　鼓励企业增加研究开发和技术创新投入。
鼓励事项
-/
def check_44be6c3b5df0_15 : Rule := ⟨.encourage, "", none, "企业增加研究开发和技术创新投入"⟩
theorem rule_44be6c3b5df0_15 (e : Evidence) (c : Claim) :
    review check_44be6c3b5df0_15 e c = .matchesText ↔ applies check_44be6c3b5df0_15 e c :=
  matches_iff check_44be6c3b5df0_15 e c
example : tests check_44be6c3b5df0_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十七条（节选）　鼓励保险机构根据高新技术产业发展的需要开发保险品种。
鼓励事项
-/
def check_44be6c3b5df0_37 : Rule := ⟨.encourage, "", none, "保险机构根据高新技术产业发展的需要开发保险品种"⟩
theorem rule_44be6c3b5df0_37 (e : Evidence) (c : Claim) :
    review check_44be6c3b5df0_37 e c = .matchesText ↔ applies check_44be6c3b5df0_37 e c :=
  matches_iff check_44be6c3b5df0_37 e c
example : tests check_44be6c3b5df0_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十八条（节选）　鼓励企业、高等学校、科研机构以及其他单位和个人对程海保护、治理开展科学研究和技术创新。
鼓励事项
-/
def check_aa0082819e1f_58 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构以及其他单位和个人对程海保护、治理开展科学研究和技术创新"⟩
theorem rule_aa0082819e1f_58 (e : Evidence) (c : Claim) :
    review check_aa0082819e1f_58 e c = .matchesText ↔ applies check_aa0082819e1f_58 e c :=
  matches_iff check_aa0082819e1f_58 e c
example : tests check_aa0082819e1f_58 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第九条（节选）　鼓励、支持单位和个人聘请省内外纳西族东巴文化代表性传承人和学者讲学或者收徒授艺。
鼓励与支持事项
-/
def check_74fbb3b67dc7_9 : Rule := ⟨.both, "", none, "单位和个人聘请省内外纳西族东巴文化代表性传承人和学者讲学或者收徒授艺"⟩
theorem rule_74fbb3b67dc7_9 (e : Evidence) (c : Claim) :
    review check_74fbb3b67dc7_9 e c = .matchesText ↔ applies check_74fbb3b67dc7_9 e c :=
  matches_iff check_74fbb3b67dc7_9 e c
example : tests check_74fbb3b67dc7_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十八条（节选）　鼓励发掘、整理有纳西族东巴文化特色的音乐、舞蹈、曲艺。
鼓励事项
-/
def check_74fbb3b67dc7_18 : Rule := ⟨.encourage, "", none, "发掘、整理有纳西族东巴文化特色的音乐、舞蹈、曲艺"⟩
theorem rule_74fbb3b67dc7_18 (e : Evidence) (c : Claim) :
    review check_74fbb3b67dc7_18 e c = .matchesText ↔ applies check_74fbb3b67dc7_18 e c :=
  matches_iff check_74fbb3b67dc7_18 e c
example : tests check_74fbb3b67dc7_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第八条（节选）　鼓励外商以合资、独资、合作等方式参与绿化造林。
鼓励事项
-/
def check_7b28f62dd237_8 : Rule := ⟨.encourage, "", none, "外商以合资、独资、合作等方式参与绿化造林"⟩
theorem rule_7b28f62dd237_8 (e : Evidence) (c : Claim) :
    review check_7b28f62dd237_8 e c = .matchesText ↔ applies check_7b28f62dd237_8 e c :=
  matches_iff check_7b28f62dd237_8 e c
example : tests check_7b28f62dd237_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十二条（节选）　鼓励商业保险机构开发适合老年人的险种。
鼓励事项
-/
def check_7f478852bd49_22 : Rule := ⟨.encourage, "", none, "商业保险机构开发适合老年人的险种"⟩
theorem rule_7f478852bd49_22 (e : Evidence) (c : Claim) :
    review check_7f478852bd49_22 e c = .matchesText ↔ applies check_7f478852bd49_22 e c :=
  matches_iff check_7f478852bd49_22 e c
example : tests check_7f478852bd49_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第二十四条（节选）　鼓励境内外组织及个人向职业教育提供资助、捐赠或者设立职业教育奖学金、贷学金。
鼓励事项
-/
def check_89cfef37425b_24 : Rule := ⟨.encourage, "", none, "境内外组织及个人向职业教育提供资助、捐赠或者设立职业教育奖学金、贷学金"⟩
theorem rule_89cfef37425b_24 (e : Evidence) (c : Claim) :
    review check_89cfef37425b_24 e c = .matchesText ↔ applies check_89cfef37425b_24 e c :=
  matches_iff check_89cfef37425b_24 e c
example : tests check_89cfef37425b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十八条（节选）　县级以上人民政府鼓励社会力量投资建设污水再生利用设施和从事再生水经营活动。
鼓励事项
-/
def check_61bb90e5f8bb_18 : Rule := ⟨.encourage, "县级以上人民政府", none, "社会力量投资建设污水再生利用设施和从事再生水经营活动"⟩
theorem rule_61bb90e5f8bb_18 (e : Evidence) (c : Claim) :
    review check_61bb90e5f8bb_18 e c = .matchesText ↔ applies check_61bb90e5f8bb_18 e c :=
  matches_iff check_61bb90e5f8bb_18 e c
example : tests check_61bb90e5f8bb_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十一条（节选）　鼓励花卉企业上市融资。
鼓励事项
-/
def check_a9c82b6ba4c4_21 : Rule := ⟨.encourage, "", none, "花卉企业上市融资"⟩
theorem rule_a9c82b6ba4c4_21 (e : Evidence) (c : Claim) :
    review check_a9c82b6ba4c4_21 e c = .matchesText ↔ applies check_a9c82b6ba4c4_21 e c :=
  matches_iff check_a9c82b6ba4c4_21 e c
example : tests check_a9c82b6ba4c4_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第八条（节选）　鼓励村规民约、居民公约对赤水河流域保护作出规定。
鼓励事项
-/
def check_b8ffb56a6d1d_8 : Rule := ⟨.encourage, "", none, "村规民约、居民公约对赤水河流域保护作出规定"⟩
theorem rule_b8ffb56a6d1d_8 (e : Evidence) (c : Claim) :
    review check_b8ffb56a6d1d_8 e c = .matchesText ↔ applies check_b8ffb56a6d1d_8 e c :=
  matches_iff check_b8ffb56a6d1d_8 e c
example : tests check_b8ffb56a6d1d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第七条（节选）　鼓励单位和个人参与道路交通安全志愿者服务活动。
鼓励事项
-/
def check_3448b42a8954_7 : Rule := ⟨.encourage, "", none, "单位和个人参与道路交通安全志愿者服务活动"⟩
theorem rule_3448b42a8954_7 (e : Evidence) (c : Claim) :
    review check_3448b42a8954_7 e c = .matchesText ↔ applies check_3448b42a8954_7 e c :=
  matches_iff check_3448b42a8954_7 e c
example : tests check_3448b42a8954_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第七条（节选）　鼓励村规民约、居民公约依法对入湖河道保护作出约定。
鼓励事项
-/
def check_4579c6346962_7 : Rule := ⟨.encourage, "", none, "村规民约、居民公约依法对入湖河道保护作出约定"⟩
theorem rule_4579c6346962_7 (e : Evidence) (c : Claim) :
    review check_4579c6346962_7 e c = .matchesText ↔ applies check_4579c6346962_7 e c :=
  matches_iff check_4579c6346962_7 e c
example : tests check_4579c6346962_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第三十条（节选）　鼓励和支持企业、高等学校、科研机构以及其他单位和个人对入湖河道保护治理开展科学研究和技术创新。
鼓励与支持事项
-/
def check_4579c6346962_30 : Rule := ⟨.both, "", none, "企业、高等学校、科研机构以及其他单位和个人对入湖河道保护治理开展科学研究和技术创新"⟩
theorem rule_4579c6346962_30 (e : Evidence) (c : Claim) :
    review check_4579c6346962_30 e c = .matchesText ↔ applies check_4579c6346962_30 e c :=
  matches_iff check_4579c6346962_30 e c
example : tests check_4579c6346962_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十条（节选）　鼓励单位和个人参与保护小区、保护点的建设和管理。
鼓励事项
-/
def check_e51433ff7a1e_10 : Rule := ⟨.encourage, "", none, "单位和个人参与保护小区、保护点的建设和管理"⟩
theorem rule_e51433ff7a1e_10 (e : Evidence) (c : Claim) :
    review check_e51433ff7a1e_10 e c = .matchesText ↔ applies check_e51433ff7a1e_10 e c :=
  matches_iff check_e51433ff7a1e_10 e c
example : tests check_e51433ff7a1e_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十一条（节选）　鼓励企业、高等学校、科研机构以及其他单位和个人针对阳宗海保护、治理开展科学研究和技术创新。
鼓励事项
-/
def check_a6c1c93fcfac_61 : Rule := ⟨.encourage, "", none, "企业、高等学校、科研机构以及其他单位和个人针对阳宗海保护、治理开展科学研究和技术创新"⟩
theorem rule_a6c1c93fcfac_61 (e : Evidence) (c : Claim) :
    review check_a6c1c93fcfac_61 e c = .matchesText ↔ applies check_a6c1c93fcfac_61 e c :=
  matches_iff check_a6c1c93fcfac_61 e c
example : tests check_a6c1c93fcfac_61 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十六条（节选）　鼓励高等院校、学术研究机构、社会团体开展非物质文化遗产的调查研究和学术交流。
鼓励事项
-/
def check_f5ea3bef7e3b_26 : Rule := ⟨.encourage, "", none, "高等院校、学术研究机构、社会团体开展非物质文化遗产的调查研究和学术交流"⟩
theorem rule_f5ea3bef7e3b_26 (e : Evidence) (c : Claim) :
    review check_f5ea3bef7e3b_26 e c = .matchesText ↔ applies check_f5ea3bef7e3b_26 e c :=
  matches_iff check_f5ea3bef7e3b_26 e c
example : tests check_f5ea3bef7e3b_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第二十九条（节选）　鼓励有条件的民族传统文化生态保护区开展特色文化旅游和符合其特色的文化项目的开发经营活动。
鼓励事项
-/
def check_f5ea3bef7e3b_29 : Rule := ⟨.encourage, "", some "有条件的", "民族传统文化生态保护区开展特色文化旅游和符合其特色的文化项目的开发经营活动"⟩
theorem rule_f5ea3bef7e3b_29 (e : Evidence) (c : Claim) :
    review check_f5ea3bef7e3b_29 e c = .matchesText ↔ applies check_f5ea3bef7e3b_29 e c :=
  matches_iff check_f5ea3bef7e3b_29 e c
example : tests check_f5ea3bef7e3b_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
