import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第六条（节选）　鼓励开展文化教育、医疗卫生、体育健身等社区服务活动。
鼓励事项
-/
def check_03e880ae9453_6 : Rule := ⟨.encourage, "", none, "开展文化教育、医疗卫生、体育健身等社区服务活动"⟩
theorem rule_03e880ae9453_6 (e : Evidence) (c : Claim) :
    review check_03e880ae9453_6 e c = .matchesText ↔ applies check_03e880ae9453_6 e c :=
  matches_iff check_03e880ae9453_6 e c
example : tests check_03e880ae9453_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文节选
第九条（节选）　鼓励已建成的住宅小区设置电动车停放场地和充电设施。
鼓励事项
-/
def check_03e880ae9453_9 : Rule := ⟨.encourage, "", none, "已建成的住宅小区设置电动车停放场地和充电设施"⟩
theorem rule_03e880ae9453_9 (e : Evidence) (c : Claim) :
    review check_03e880ae9453_9 e c = .matchesText ↔ applies check_03e880ae9453_9 e c :=
  matches_iff check_03e880ae9453_9 e c
example : tests check_03e880ae9453_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二十一条（节选）　鼓励单位和个人投资建设技术含量高、工艺先进的再生资源综合利用项目。
鼓励事项
-/
def check_e06515dc428c_21 : Rule := ⟨.encourage, "", none, "单位和个人投资建设技术含量高、工艺先进的再生资源综合利用项目"⟩
theorem rule_e06515dc428c_21 (e : Evidence) (c : Claim) :
    review check_e06515dc428c_21 e c = .matchesText ↔ applies check_e06515dc428c_21 e c :=
  matches_iff check_e06515dc428c_21 e c
example : tests check_e06515dc428c_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第六条（节选）　鼓励和支持农业劳动者和农业生产经营组织应用先进的农业技术。
鼓励与支持事项
-/
def check_d819d76c342a_6 : Rule := ⟨.both, "", none, "农业劳动者和农业生产经营组织应用先进的农业技术"⟩
theorem rule_d819d76c342a_6 (e : Evidence) (c : Claim) :
    review check_d819d76c342a_6 e c = .matchesText ↔ applies check_d819d76c342a_6 e c :=
  matches_iff check_d819d76c342a_6 e c
example : tests check_d819d76c342a_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十一条（节选）　各级人民政府鼓励农村集体经济组织、农民专业合作社、涉农企业和其他社会力量在农村开展农业技术培训。
鼓励事项
-/
def check_d819d76c342a_21 : Rule := ⟨.encourage, "各级人民政府", none, "农村集体经济组织、农民专业合作社、涉农企业和其他社会力量在农村开展农业技术培训"⟩
theorem rule_d819d76c342a_21 (e : Evidence) (c : Claim) :
    review check_d819d76c342a_21 e c = .matchesText ↔ applies check_d819d76c342a_21 e c :=
  matches_iff check_d819d76c342a_21 e c
example : tests check_d819d76c342a_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第八条（节选）　鼓励单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史街区、历史建筑的保护。
鼓励事项
-/
def check_7677cf8e5ebb_8 : Rule := ⟨.encourage, "", none, "单位和个人以捐赠、资助、提供技术服务或者提出建议等方式参与历史街区、历史建筑的保护"⟩
theorem rule_7677cf8e5ebb_8 (e : Evidence) (c : Claim) :
    review check_7677cf8e5ebb_8 e c = .matchesText ↔ applies check_7677cf8e5ebb_8 e c :=
  matches_iff check_7677cf8e5ebb_8 e c
example : tests check_7677cf8e5ebb_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十一条（节选）　鼓励城市供水企业对二次供水设施统建统管。
鼓励事项
-/
def check_1245f874bc44_11 : Rule := ⟨.encourage, "", none, "城市供水企业对二次供水设施统建统管"⟩
theorem rule_1245f874bc44_11 (e : Evidence) (c : Claim) :
    review check_1245f874bc44_11 e c = .matchesText ↔ applies check_1245f874bc44_11 e c :=
  matches_iff check_1245f874bc44_11 e c
example : tests check_1245f874bc44_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第六条（节选）　鼓励单位和个人以捐资、认建、认养等形式参与城市绿化建设和养护工作。
鼓励事项
-/
def check_cfa8b89b2fd6_6 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认建、认养等形式参与城市绿化建设和养护工作"⟩
theorem rule_cfa8b89b2fd6_6 (e : Evidence) (c : Claim) :
    review check_cfa8b89b2fd6_6 e c = .matchesText ↔ applies check_cfa8b89b2fd6_6 e c :=
  matches_iff check_cfa8b89b2fd6_6 e c
example : tests check_cfa8b89b2fd6_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第七条（节选）　鼓励境内外投资者开发利用本市旅游资源。
鼓励事项
-/
def check_ce9593fa4c29_7 : Rule := ⟨.encourage, "", none, "境内外投资者开发利用本市旅游资源"⟩
theorem rule_ce9593fa4c29_7 (e : Evidence) (c : Claim) :
    review check_ce9593fa4c29_7 e c = .matchesText ↔ applies check_ce9593fa4c29_7 e c :=
  matches_iff check_ce9593fa4c29_7 e c
example : tests check_ce9593fa4c29_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第六条（节选）　鼓励社会组织和个人为残疾人提供慈善捐赠、服务和就业机会。
鼓励事项
-/
def check_c2108b97db0c_6 : Rule := ⟨.encourage, "", none, "社会组织和个人为残疾人提供慈善捐赠、服务和就业机会"⟩
theorem rule_c2108b97db0c_6 (e : Evidence) (c : Claim) :
    review check_c2108b97db0c_6 e c = .matchesText ↔ applies check_c2108b97db0c_6 e c :=
  matches_iff check_c2108b97db0c_6 e c
example : tests check_c2108b97db0c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
