import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《莆田市分级诊疗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783
原文节选
第六条（节选）　引导常见病、多发病和诊断明确、病情稳定的慢性病患者首选基层医疗卫生机构进行日常治疗，实行首诊负责制和转诊审核责任制。
政策表述与事项
-/
def check_ead69f0e87cd_6 : Rule := ⟨"", [.guide], .none, "常见病、多发病和诊断明确、病情稳定的慢性病患者首选基层医疗卫生机构进行日常治疗，实行首诊负责制和转诊审核责任制"⟩
theorem rule_ead69f0e87cd_6 (e : Evidence) (cs : List Claim) :
    review check_ead69f0e87cd_6 e cs = .matchesText ↔ applies check_ead69f0e87cd_6 e cs :=
  matches_iff check_ead69f0e87cd_6 e cs
example : tests check_ead69f0e87cd_6 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十五条（节选）　鼓励原住居民依据保护规划要求在原址居住，从事当地特色产业的生产经营等相关活动，以房屋、资金入股等多种形式参与保护利用，享有合理收益。
政策表述与事项
-/
def check_13d559671429_25 : Rule := ⟨"", [.encourage], .none, "原住居民依据保护规划要求在原址居住，从事当地特色产业的生产经营等相关活动，以房屋、资金入股等多种形式参与保护利用，享有合理收益"⟩
theorem rule_13d559671429_25 (e : Evidence) (cs : List Claim) :
    review check_13d559671429_25 e cs = .matchesText ↔ applies check_13d559671429_25 e cs :=
  matches_iff check_13d559671429_25 e cs
example : tests check_13d559671429_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十七条（节选）　鼓励结合重大历史事件等，依托革命史迹组织开展纪念活动，注重发掘整理、宣传展陈史料和英烈史迹，弘扬爱国主义和革命传统精神。
政策表述与事项
-/
def check_13d559671429_27 : Rule := ⟨"", [.encourage], .none, "结合重大历史事件等，依托革命史迹组织开展纪念活动，注重发掘整理、宣传展陈史料和英烈史迹，弘扬爱国主义和革命传统精神"⟩
theorem rule_13d559671429_27 (e : Evidence) (cs : List Claim) :
    review check_13d559671429_27 e cs = .matchesText ↔ applies check_13d559671429_27 e cs :=
  matches_iff check_13d559671429_27 e cs
example : tests check_13d559671429_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十三条（节选）　鼓励、支持环境卫生的科学技术研究，推广、运用先进技术和智能系统，建立垃圾收集、运输、处置信息平台，提高城乡环境卫生管理水平。
政策表述与事项
-/
def check_eed03bb2e2ef_33 : Rule := ⟨"", [.encourage, .support], .none, "环境卫生的科学技术研究，推广、运用先进技术和智能系统，建立垃圾收集、运输、处置信息平台，提高城乡环境卫生管理水平"⟩
theorem rule_eed03bb2e2ef_33 (e : Evidence) (cs : List Claim) :
    review check_eed03bb2e2ef_33 e cs = .matchesText ↔ applies check_eed03bb2e2ef_33 e cs :=
  matches_iff check_eed03bb2e2ef_33 e cs
example : tests check_eed03bb2e2ef_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第八条（节选）　鼓励和支持公民、法人或者其他组织参与城市内河管理，建立健全多级联动的群众监督机制。
政策表述与事项
-/
def check_af721c0a1854_8 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人或者其他组织参与城市内河管理，建立健全多级联动的群众监督机制"⟩
theorem rule_af721c0a1854_8 (e : Evidence) (cs : List Claim) :
    review check_af721c0a1854_8 e cs = .matchesText ↔ applies check_af721c0a1854_8 e cs :=
  matches_iff check_af721c0a1854_8 e cs
example : tests check_af721c0a1854_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十三条（节选）　倡导尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助等家庭美德，培育和传承优良家风家训。
政策表述与事项
-/
def check_cbbd90c03a4a_13 : Rule := ⟨"", [.advocate], .none, "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助等家庭美德，培育和传承优良家风家训"⟩
theorem rule_cbbd90c03a4a_13 (e : Evidence) (cs : List Claim) :
    review check_cbbd90c03a4a_13 e cs = .matchesText ↔ applies check_cbbd90c03a4a_13 e cs :=
  matches_iff check_cbbd90c03a4a_13 e cs
example : tests check_cbbd90c03a4a_13 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十九条（节选）　鼓励公民采取合法、适当的方式实施见义勇为行为。
政策表述与事项
-/
def check_cbbd90c03a4a_19 : Rule := ⟨"", [.encourage], .none, "公民采取合法、适当的方式实施见义勇为行为"⟩
theorem rule_cbbd90c03a4a_19 (e : Evidence) (cs : List Claim) :
    review check_cbbd90c03a4a_19 e cs = .matchesText ↔ applies check_cbbd90c03a4a_19 e cs :=
  matches_iff check_cbbd90c03a4a_19 e cs
example : tests check_cbbd90c03a4a_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十条（节选）　鼓励公民为需要急救的人员拨打急救电话呼救，并提供必要的帮助。
政策表述与事项
-/
def check_cbbd90c03a4a_20 : Rule := ⟨"", [.encourage], .none, "公民为需要急救的人员拨打急救电话呼救，并提供必要的帮助"⟩
theorem rule_cbbd90c03a4a_20 (e : Evidence) (cs : List Claim) :
    review check_cbbd90c03a4a_20 e cs = .matchesText ↔ applies check_cbbd90c03a4a_20 e cs :=
  matches_iff check_cbbd90c03a4a_20 e cs
example : tests check_cbbd90c03a4a_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十二条（节选）　鼓励和支持慈善活动，关爱留守老人、困境未成年人、失独家庭和残障人士等特殊群体。
政策表述与事项
-/
def check_cbbd90c03a4a_22 : Rule := ⟨"", [.encourage, .support], .none, "慈善活动，关爱留守老人、困境未成年人、失独家庭和残障人士等特殊群体"⟩
theorem rule_cbbd90c03a4a_22 (e : Evidence) (cs : List Claim) :
    review check_cbbd90c03a4a_22 e cs = .matchesText ↔ applies check_cbbd90c03a4a_22 e cs :=
  matches_iff check_cbbd90c03a4a_22 e cs
example : tests check_cbbd90c03a4a_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第五条（节选）　鼓励社会组织和其他社会力量以出资、捐赠、志愿服务活动等方式，参与河湖林田保护和管理。
政策表述与事项
-/
def check_684c6c0030a3_5 : Rule := ⟨"", [.encourage], .none, "社会组织和其他社会力量以出资、捐赠、志愿服务活动等方式，参与河湖林田保护和管理"⟩
theorem rule_684c6c0030a3_5 (e : Evidence) (cs : List Claim) :
    review check_684c6c0030a3_5 e cs = .matchesText ↔ applies check_684c6c0030a3_5 e cs :=
  matches_iff check_684c6c0030a3_5 e cs
example : tests check_684c6c0030a3_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十六条（节选）　支持公安机关、人民检察院、人民法院运用生态恢复性司法机制，在办理破坏河湖林田环境资源的各类刑事、行政、民事案件中，依法责令相关行为人履行生态恢复责任。
政策表述与事项
-/
def check_684c6c0030a3_16 : Rule := ⟨"", [.support], .none, "公安机关、人民检察院、人民法院运用生态恢复性司法机制，在办理破坏河湖林田环境资源的各类刑事、行政、民事案件中，依法责令相关行为人履行生态恢复责任"⟩
theorem rule_684c6c0030a3_16 (e : Evidence) (cs : List Claim) :
    review check_684c6c0030a3_16 e cs = .matchesText ↔ applies check_684c6c0030a3_16 e cs :=
  matches_iff check_684c6c0030a3_16 e cs
example : tests check_684c6c0030a3_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《莆田市莆仙戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03
原文节选
第十四条（节选）　支持公民、法人和其他组织通过捐资、依法设立公益基金、开展戏剧创作和理论研究、开发具有莆仙戏特色的文化产品和文化服务等方式，参与莆仙戏保护传承工作，推动莆仙戏创造性转化、创新性发展。
政策表述与事项
-/
def check_17ec0f94fb37_14 : Rule := ⟨"", [.support], .none, "公民、法人和其他组织通过捐资、依法设立公益基金、开展戏剧创作和理论研究、开发具有莆仙戏特色的文化产品和文化服务等方式，参与莆仙戏保护传承工作，推动莆仙戏创造性转化、创新性发展"⟩
theorem rule_17ec0f94fb37_14 (e : Evidence) (cs : List Claim) :
    review check_17ec0f94fb37_14 e cs = .matchesText ↔ applies check_17ec0f94fb37_14 e cs :=
  matches_iff check_17ec0f94fb37_14 e cs
example : tests check_17ec0f94fb37_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
