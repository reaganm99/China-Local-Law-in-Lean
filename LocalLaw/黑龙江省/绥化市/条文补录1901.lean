import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十条（节选）　鼓励、支持和引导人民团体、企事业单位、社会组织以及其他组织和个人，开展有利于中小学校校园周边环境治理的各项活动和服务。
政策表述与事项
-/
def check_3b7ebb80b7b3_10 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企事业单位、社会组织以及其他组织和个人，开展有利于中小学校校园周边环境治理的各项活动和服务"⟩
theorem rule_3b7ebb80b7b3_10 (e : Evidence) (cs : List Claim) :
    review check_3b7ebb80b7b3_10 e cs = .matchesText ↔ applies check_3b7ebb80b7b3_10 e cs :=
  matches_iff check_3b7ebb80b7b3_10 e cs
example : tests check_3b7ebb80b7b3_10 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十五条（节选）　鼓励、支持中小学校与居（村）民委员会、学生父母或者其他监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校及其周边秩序。
政策表述与事项
-/
def check_3b7ebb80b7b3_15 : Rule := ⟨"", [.encourage, .support], .none, "中小学校与居（村）民委员会、学生父母或者其他监护人合作，建立学校安全志愿者队伍，在上下学时段维护学校及其周边秩序"⟩
theorem rule_3b7ebb80b7b3_15 (e : Evidence) (cs : List Claim) :
    review check_3b7ebb80b7b3_15 e cs = .matchesText ↔ applies check_3b7ebb80b7b3_15 e cs :=
  matches_iff check_3b7ebb80b7b3_15 e cs
example : tests check_3b7ebb80b7b3_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第八条（节选）　本市鼓励和引导农村集体经济组织、农民用水合作组织、新型农业经营主体、农民和其他社会力量参与小型农田水利设施建设、运营、管护。
政策表述与事项
-/
def check_eb61a839c594_8 : Rule := ⟨"本市", [.encourage, .guide], .none, "农村集体经济组织、农民用水合作组织、新型农业经营主体、农民和其他社会力量参与小型农田水利设施建设、运营、管护"⟩
theorem rule_eb61a839c594_8 (e : Evidence) (cs : List Claim) :
    review check_eb61a839c594_8 e cs = .matchesText ↔ applies check_eb61a839c594_8 e cs :=
  matches_iff check_eb61a839c594_8 e cs
example : tests check_eb61a839c594_8 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第十四条（节选）　鼓励和支持国家机关、事业单位在加强安全管理的前提下，在非办公期间向社会免费开放停车设施。
政策表述与事项
-/
def check_ccd3b0747a7a_14 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、事业单位在加强安全管理的前提下，在非办公期间向社会免费开放停车设施"⟩
theorem rule_ccd3b0747a7a_14 (e : Evidence) (cs : List Claim) :
    review check_ccd3b0747a7a_14 e cs = .matchesText ↔ applies check_ccd3b0747a7a_14 e cs :=
  matches_iff check_ccd3b0747a7a_14 e cs
example : tests check_ccd3b0747a7a_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第七条（节选）　鼓励有条件的县（市、区）采用必要方式收集畜禽养殖散户的养殖信息和养殖废弃物处置信息，并载入畜禽养殖污染防治数据库。
政策表述与资格
-/
def check_7b4c070c6a9b_7 : Rule := ⟨"", [.encourage], .qualification "有条件的", "县（市、区）采用必要方式收集畜禽养殖散户的养殖信息和养殖废弃物处置信息，并载入畜禽养殖污染防治数据库"⟩
theorem rule_7b4c070c6a9b_7 (e : Evidence) (cs : List Claim) :
    review check_7b4c070c6a9b_7 e cs = .matchesText ↔ applies check_7b4c070c6a9b_7 e cs :=
  matches_iff check_7b4c070c6a9b_7 e cs
example : tests check_7b4c070c6a9b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第九条（节选）　鼓励畜禽养殖产业园区引入粪污处理、饲料生产、畜禽屠宰、有机肥研究等企业和机构，促进畜禽养殖污染防治一体化。
政策表述与事项
-/
def check_7b4c070c6a9b_9 : Rule := ⟨"", [.encourage], .none, "畜禽养殖产业园区引入粪污处理、饲料生产、畜禽屠宰、有机肥研究等企业和机构，促进畜禽养殖污染防治一体化"⟩
theorem rule_7b4c070c6a9b_9 (e : Evidence) (cs : List Claim) :
    review check_7b4c070c6a9b_9 e cs = .matchesText ↔ applies check_7b4c070c6a9b_9 e cs :=
  matches_iff check_7b4c070c6a9b_9 e cs
example : tests check_7b4c070c6a9b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十一条（节选）　鼓励畜禽养殖专业户、畜禽养殖散户根据养殖规模和污染防治需要，建设或者配备相应的畜禽养殖废弃物综合利用和无害化处理设施。
政策表述与事项
-/
def check_7b4c070c6a9b_11 : Rule := ⟨"", [.encourage], .none, "畜禽养殖专业户、畜禽养殖散户根据养殖规模和污染防治需要，建设或者配备相应的畜禽养殖废弃物综合利用和无害化处理设施"⟩
theorem rule_7b4c070c6a9b_11 (e : Evidence) (cs : List Claim) :
    review check_7b4c070c6a9b_11 e cs = .matchesText ↔ applies check_7b4c070c6a9b_11 e cs :=
  matches_iff check_7b4c070c6a9b_11 e cs
example : tests check_7b4c070c6a9b_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十三条（节选）　鼓励畜禽养殖专业户、畜禽养殖散户和农业生产者采取有利于防止土壤污染的种养结合等农业耕作措施，推动生态农业与生态养殖业互促互利协同发展；
政策表述与事项
-/
def check_7b4c070c6a9b_13 : Rule := ⟨"", [.encourage], .none, "畜禽养殖专业户、畜禽养殖散户和农业生产者采取有利于防止土壤污染的种养结合等农业耕作措施，推动生态农业与生态养殖业互促互利协同发展"⟩
theorem rule_7b4c070c6a9b_13 (e : Evidence) (cs : List Claim) :
    review check_7b4c070c6a9b_13 e cs = .matchesText ↔ applies check_7b4c070c6a9b_13 e cs :=
  matches_iff check_7b4c070c6a9b_13 e cs
example : tests check_7b4c070c6a9b_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
