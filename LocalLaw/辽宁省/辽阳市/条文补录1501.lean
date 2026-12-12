import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十一条（节选）　鼓励社会力量参与不可移动文物的技术保护、文物监控监测、检查巡查、安全保卫等工作。
鼓励事项
-/
def check_43395950b01d_31 : Rule := ⟨.encourage, "", none, "社会力量参与不可移动文物的技术保护、文物监控监测、检查巡查、安全保卫等工作"⟩
theorem rule_43395950b01d_31 (e : Evidence) (c : Claim) :
    review check_43395950b01d_31 e c = .matchesText ↔ applies check_43395950b01d_31 e c :=
  matches_iff check_43395950b01d_31 e c
example : tests check_43395950b01d_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十八条（节选）　鼓励社会组织、高校研究机构和个人开展与历史文化名城保护有关的学术研究、实践创新、文化产品转化、文化宣传、国学教育和人才培养等工作。
鼓励事项
-/
def check_645ab9e87136_28 : Rule := ⟨.encourage, "", none, "社会组织、高校研究机构和个人开展与历史文化名城保护有关的学术研究、实践创新、文化产品转化、文化宣传、国学教育和人才培养等工作"⟩
theorem rule_645ab9e87136_28 (e : Evidence) (c : Claim) :
    review check_645ab9e87136_28 e c = .matchesText ↔ applies check_645ab9e87136_28 e c :=
  matches_iff check_645ab9e87136_28 e c
example : tests check_645ab9e87136_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第十九条（节选）　鼓励和支持国家机关、企业事业单位节假日开放停车场；
鼓励与支持事项
-/
def check_94b247d91894_19 : Rule := ⟨.both, "", none, "国家机关、企业事业单位节假日开放停车场"⟩
theorem rule_94b247d91894_19 (e : Evidence) (c : Claim) :
    review check_94b247d91894_19 e c = .matchesText ↔ applies check_94b247d91894_19 e c :=
  matches_iff check_94b247d91894_19 e c
example : tests check_94b247d91894_19 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十四条（节选）　鼓励依法利用荒山、荒地、荒滩、废弃矿山等开发旅游项目。
鼓励事项
-/
def check_a1555adecda5_14 : Rule := ⟨.encourage, "", none, "依法利用荒山、荒地、荒滩、废弃矿山等开发旅游项目"⟩
theorem rule_a1555adecda5_14 (e : Evidence) (c : Claim) :
    review check_a1555adecda5_14 e c = .matchesText ↔ applies check_a1555adecda5_14 e c :=
  matches_iff check_a1555adecda5_14 e c
example : tests check_a1555adecda5_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第十七条（节选）　鼓励商业中心、旅游景区、旅游饭店、车站、高速公路服务区等场所在显著位置为旅游形象宣传提供广告展位。
鼓励事项
-/
def check_a1555adecda5_17 : Rule := ⟨.encourage, "", none, "商业中心、旅游景区、旅游饭店、车站、高速公路服务区等场所在显著位置为旅游形象宣传提供广告展位"⟩
theorem rule_a1555adecda5_17 (e : Evidence) (c : Claim) :
    review check_a1555adecda5_17 e c = .matchesText ↔ applies check_a1555adecda5_17 e c :=
  matches_iff check_a1555adecda5_17 e c
example : tests check_a1555adecda5_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十条（节选）　支持民营经济组织设立科技创新平台和研发机构；
支持事项
-/
def check_ff4d8589746a_20 : Rule := ⟨.support, "", none, "民营经济组织设立科技创新平台和研发机构"⟩
theorem rule_ff4d8589746a_20 (e : Evidence) (c : Claim) :
    review check_ff4d8589746a_20 e c = .matchesText ↔ applies check_ff4d8589746a_20 e c :=
  matches_iff check_ff4d8589746a_20 e c
example : tests check_ff4d8589746a_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文节选
第二十二条（节选）　鼓励银行业金融机构探索开展产业链、供应链融资和知识产权等质押融资。
鼓励事项
-/
def check_ff4d8589746a_22 : Rule := ⟨.encourage, "", none, "银行业金融机构探索开展产业链、供应链融资和知识产权等质押融资"⟩
theorem rule_ff4d8589746a_22 (e : Evidence) (c : Claim) :
    review check_ff4d8589746a_22 e c = .matchesText ↔ applies check_ff4d8589746a_22 e c :=
  matches_iff check_ff4d8589746a_22 e c
example : tests check_ff4d8589746a_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
