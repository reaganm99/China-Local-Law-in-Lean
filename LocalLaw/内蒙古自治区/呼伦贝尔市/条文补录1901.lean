import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十二条（节选）　引导、鼓励嘎查村（居）民根据乡村特色和地域特点，建设与乡村整体风貌相协调的宜居住房。
政策表述与事项
-/
def check_23f7c63f326b_12 : Rule := ⟨"", [.guide, .encourage], .none, "嘎查村（居）民根据乡村特色和地域特点，建设与乡村整体风貌相协调的宜居住房"⟩
theorem rule_23f7c63f326b_12 (e : Evidence) (cs : List Claim) :
    review check_23f7c63f326b_12 e cs = .matchesText ↔ applies check_23f7c63f326b_12 e cs :=
  matches_iff check_23f7c63f326b_12 e cs
example : tests check_23f7c63f326b_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第三十一条（节选）　鼓励、支持历史建筑保护与特色文化产业融合利用，弘扬中华优秀传统文化，促进历史文化遗产创造性转化和创新性发展，实现保护和利用相互促进、协调发展。
政策表述与事项
-/
def check_52afc730ab25_31 : Rule := ⟨"", [.encourage, .support], .none, "历史建筑保护与特色文化产业融合利用，弘扬中华优秀传统文化，促进历史文化遗产创造性转化和创新性发展，实现保护和利用相互促进、协调发展"⟩
theorem rule_52afc730ab25_31 (e : Evidence) (cs : List Claim) :
    review check_52afc730ab25_31 e cs = .matchesText ↔ applies check_52afc730ab25_31 e cs :=
  matches_iff check_52afc730ab25_31 e cs
example : tests check_52afc730ab25_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378
原文节选
第三十二条（节选）　鼓励、支持社会组织和个人在保护、继承的基础上，对历史建筑合理利用，开展休闲旅游、文化研究、非物质文化遗产展示、特色文化体验，开办展览馆和博物馆等特色经营活动或者公益活动。
政策表述与事项
-/
def check_52afc730ab25_32 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人在保护、继承的基础上，对历史建筑合理利用，开展休闲旅游、文化研究、非物质文化遗产展示、特色文化体验，开办展览馆和博物馆等特色经营活动或者公益活动"⟩
theorem rule_52afc730ab25_32 (e : Evidence) (cs : List Claim) :
    review check_52afc730ab25_32 e cs = .matchesText ↔ applies check_52afc730ab25_32 e cs :=
  matches_iff check_52afc730ab25_32 e cs
example : tests check_52afc730ab25_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第六条（节选）　鼓励组织和个人以投资、捐资、认养、植树纪念等形式，参与城镇绿化建设和养护工作。
政策表述与事项
-/
def check_716b915a4f5e_6 : Rule := ⟨"", [.encourage], .none, "组织和个人以投资、捐资、认养、植树纪念等形式，参与城镇绿化建设和养护工作"⟩
theorem rule_716b915a4f5e_6 (e : Evidence) (cs : List Claim) :
    review check_716b915a4f5e_6 e cs = .matchesText ↔ applies check_716b915a4f5e_6 e cs :=
  matches_iff check_716b915a4f5e_6 e cs
example : tests check_716b915a4f5e_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十四条（节选）　倡导全社会关爱空巢老人、失智老人、失能老人、留守儿童、失独家庭、残疾人等特殊社会群体。
政策表述与事项
-/
def check_f609c299a580_24 : Rule := ⟨"", [.advocate], .none, "全社会关爱空巢老人、失智老人、失能老人、留守儿童、失独家庭、残疾人等特殊社会群体"⟩
theorem rule_f609c299a580_24 (e : Evidence) (cs : List Claim) :
    review check_f609c299a580_24 e cs = .matchesText ↔ applies check_f609c299a580_24 e cs :=
  matches_iff check_f609c299a580_24 e cs
example : tests check_f609c299a580_24 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十七条（节选）　倡导全民阅读、全民健身、绿色出行、绿色消费、健康生活。
政策表述与事项
-/
def check_f609c299a580_27 : Rule := ⟨"", [.advocate], .none, "全民阅读、全民健身、绿色出行、绿色消费、健康生活"⟩
theorem rule_f609c299a580_27 (e : Evidence) (cs : List Claim) :
    review check_f609c299a580_27 e cs = .matchesText ↔ applies check_f609c299a580_27 e cs :=
  matches_iff check_f609c299a580_27 e cs
example : tests check_f609c299a580_27 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二十九条（节选）　鼓励和支持国家机关、企业事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点，为环卫工人和需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_f609c299a580_29 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点，为环卫工人和需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_f609c299a580_29 (e : Evidence) (cs : List Claim) :
    review check_f609c299a580_29 e cs = .matchesText ↔ applies check_f609c299a580_29 e cs :=
  matches_iff check_f609c299a580_29 e cs
example : tests check_f609c299a580_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
