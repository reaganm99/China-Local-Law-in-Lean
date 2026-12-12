import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《铜川市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
原文节选
第十四条（节选）　支持中医药行业协会、学会、研究会等开展学术交流、技术推广、宣传教育、培训、咨询和合作等活动。
支持事项
-/
def check_f2ddba0326f9_14 : Rule := ⟨.support, "", none, "中医药行业协会、学会、研究会等开展学术交流、技术推广、宣传教育、培训、咨询和合作等活动"⟩
theorem rule_f2ddba0326f9_14 (e : Evidence) (c : Claim) :
    review check_f2ddba0326f9_14 e c = .matchesText ↔ applies check_f2ddba0326f9_14 e c :=
  matches_iff check_f2ddba0326f9_14 e c
example : tests check_f2ddba0326f9_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第五条（节选）　鼓励企业和科研机构研发生产节能节水、安全高效、净化水质的二次供水设施。
鼓励事项
-/
def check_08fe3243240e_5 : Rule := ⟨.encourage, "", none, "企业和科研机构研发生产节能节水、安全高效、净化水质的二次供水设施"⟩
theorem rule_08fe3243240e_5 (e : Evidence) (c : Claim) :
    review check_08fe3243240e_5 e c = .matchesText ↔ applies check_08fe3243240e_5 e c :=
  matches_iff check_08fe3243240e_5 e c
example : tests check_08fe3243240e_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十四条（节选）　鼓励、支持单位和个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚、助学、赈灾等慈善公益活动。
鼓励与支持事项
-/
def check_f20c5e627f87_24 : Rule := ⟨.both, "", none, "单位和个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚、助学、赈灾等慈善公益活动"⟩
theorem rule_f20c5e627f87_24 (e : Evidence) (c : Claim) :
    review check_f20c5e627f87_24 e c = .matchesText ↔ applies check_f20c5e627f87_24 e c :=
  matches_iff check_f20c5e627f87_24 e c
example : tests check_f20c5e627f87_24 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十五条（节选）　鼓励公民为需要急救的人员拨打急救电话并提供必要帮助。
鼓励事项
-/
def check_f20c5e627f87_25 : Rule := ⟨.encourage, "", none, "公民为需要急救的人员拨打急救电话并提供必要帮助"⟩
theorem rule_f20c5e627f87_25 (e : Evidence) (c : Claim) :
    review check_f20c5e627f87_25 e c = .matchesText ↔ applies check_f20c5e627f87_25 e c :=
  matches_iff check_f20c5e627f87_25 e c
example : tests check_f20c5e627f87_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十七条（节选）　鼓励、支持单位和个人依法设立志愿服务组织。
鼓励与支持事项
-/
def check_f20c5e627f87_27 : Rule := ⟨.both, "", none, "单位和个人依法设立志愿服务组织"⟩
theorem rule_f20c5e627f87_27 (e : Evidence) (c : Claim) :
    review check_f20c5e627f87_27 e c = .matchesText ↔ applies check_f20c5e627f87_27 e c :=
  matches_iff check_f20c5e627f87_27 e c
example : tests check_f20c5e627f87_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十八条（节选）　鼓励专业社工、法律服务、心理咨询等社会专业力量帮扶未成年人、老年人、妇女、残疾人等。
鼓励事项
-/
def check_f20c5e627f87_28 : Rule := ⟨.encourage, "", none, "专业社工、法律服务、心理咨询等社会专业力量帮扶未成年人、老年人、妇女、残疾人等"⟩
theorem rule_f20c5e627f87_28 (e : Evidence) (c : Claim) :
    review check_f20c5e627f87_28 e c = .matchesText ↔ applies check_f20c5e627f87_28 e c :=
  matches_iff check_f20c5e627f87_28 e c
example : tests check_f20c5e627f87_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位和其他组织开展文明单位、文明校园、文明家庭等文明创建活动。
鼓励事项
-/
def check_f20c5e627f87_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和其他组织开展文明单位、文明校园、文明家庭等文明创建活动"⟩
theorem rule_f20c5e627f87_30 (e : Evidence) (c : Claim) :
    review check_f20c5e627f87_30 e c = .matchesText ↔ applies check_f20c5e627f87_30 e c :=
  matches_iff check_f20c5e627f87_30 e c
example : tests check_f20c5e627f87_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十七条（节选）　鼓励志愿者、社区居民担任生活垃圾分类督导员。
鼓励事项
-/
def check_b3e9e3a88205_47 : Rule := ⟨.encourage, "", none, "志愿者、社区居民担任生活垃圾分类督导员"⟩
theorem rule_b3e9e3a88205_47 (e : Evidence) (c : Claim) :
    review check_b3e9e3a88205_47 e c = .matchesText ↔ applies check_b3e9e3a88205_47 e c :=
  matches_iff check_b3e9e3a88205_47 e c
example : tests check_b3e9e3a88205_47 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十三条（节选）　支持耀州窑陶瓷相关景区、博物馆等场所免费开放。
支持事项
-/
def check_5f837c21fe33_13 : Rule := ⟨.support, "", none, "耀州窑陶瓷相关景区、博物馆等场所免费开放"⟩
theorem rule_5f837c21fe33_13 (e : Evidence) (c : Claim) :
    review check_5f837c21fe33_13 e c = .matchesText ↔ applies check_5f837c21fe33_13 e c :=
  matches_iff check_5f837c21fe33_13 e c
example : tests check_5f837c21fe33_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
