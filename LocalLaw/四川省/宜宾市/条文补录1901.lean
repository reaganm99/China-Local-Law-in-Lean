import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十七条（节选）　鼓励畜禽散养户对畜禽实行圈养模式，畜禽圈舍与卫生厕所等生活区分开设置。
政策表述与事项
-/
def check_b4f1c5c264b9_37 : Rule := ⟨"", [.encourage], .none, "畜禽散养户对畜禽实行圈养模式，畜禽圈舍与卫生厕所等生活区分开设置"⟩
theorem rule_b4f1c5c264b9_37 (e : Evidence) (cs : List Claim) :
    review check_b4f1c5c264b9_37 e cs = .matchesText ↔ applies check_b4f1c5c264b9_37 e cs :=
  matches_iff check_b4f1c5c264b9_37 e cs
example : tests check_b4f1c5c264b9_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第四十四条（节选）　鼓励支持农村集体经济组织、农民专业合作经济组织、企业在乡（镇、街道）和村设立秸秆收贮点，开展秸秆收集、贮存、运输、处置和综合利用服务。
政策表述与事项
-/
def check_b4f1c5c264b9_44 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织、农民专业合作经济组织、企业在乡（镇、街道）和村设立秸秆收贮点，开展秸秆收集、贮存、运输、处置和综合利用服务"⟩
theorem rule_b4f1c5c264b9_44 (e : Evidence) (cs : List Claim) :
    review check_b4f1c5c264b9_44 e cs = .matchesText ↔ applies check_b4f1c5c264b9_44 e cs :=
  matches_iff check_b4f1c5c264b9_44 e cs
example : tests check_b4f1c5c264b9_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第七条（节选）　鼓励、支持地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，推进地下管线数字化、智能化管理和应用。
政策表述与事项
-/
def check_5791222809b9_7 : Rule := ⟨"", [.encourage, .support], .none, "地下管线科学技术研究和创新，推广使用新技术、新材料和新工艺，推进地下管线数字化、智能化管理和应用"⟩
theorem rule_5791222809b9_7 (e : Evidence) (cs : List Claim) :
    review check_5791222809b9_7 e cs = .matchesText ↔ applies check_5791222809b9_7 e cs :=
  matches_iff check_5791222809b9_7 e cs
example : tests check_5791222809b9_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第八条（节选）　鼓励单位和个人以投资、捐资、认养、植树纪念等形式，参与绿化建设和管护。
政策表述与事项
-/
def check_861b96fa9ff0_8 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养、植树纪念等形式，参与绿化建设和管护"⟩
theorem rule_861b96fa9ff0_8 (e : Evidence) (cs : List Claim) :
    review check_861b96fa9ff0_8 e cs = .matchesText ↔ applies check_861b96fa9ff0_8 e cs :=
  matches_iff check_861b96fa9ff0_8 e cs
example : tests check_861b96fa9ff0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十五条（节选）　鼓励支持公民、法人和其他组织设立避暑点、遮雨棚、母婴室等场所，创造条件向社会开放停车场、运动场所和内部厕所等服务场所或者设施。
政策表述与事项
-/
def check_614c6c0a2801_15 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织设立避暑点、遮雨棚、母婴室等场所，创造条件向社会开放停车场、运动场所和内部厕所等服务场所或者设施"⟩
theorem rule_614c6c0a2801_15 (e : Evidence) (cs : List Claim) :
    review check_614c6c0a2801_15 e cs = .matchesText ↔ applies check_614c6c0a2801_15 e cs :=
  matches_iff check_614c6c0a2801_15 e cs
example : tests check_614c6c0a2801_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第三十四条（节选）　鼓励支持市、县级、乡（镇）人民政府，街道办事处、村（居）民委员会建立文明实践活动平台，整合各级各类公共服务资源，发展文明实践志愿者队伍，全面开展文明实践活动。
政策表述与事项
-/
def check_614c6c0a2801_34 : Rule := ⟨"", [.encourage, .support], .none, "市、县级、乡（镇）人民政府，街道办事处、村（居）民委员会建立文明实践活动平台，整合各级各类公共服务资源，发展文明实践志愿者队伍，全面开展文明实践活动"⟩
theorem rule_614c6c0a2801_34 (e : Evidence) (cs : List Claim) :
    review check_614c6c0a2801_34 e cs = .matchesText ↔ applies check_614c6c0a2801_34 e cs :=
  matches_iff check_614c6c0a2801_34 e cs
example : tests check_614c6c0a2801_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第三十六条（节选）　鼓励公民、法人和其他组织结合文化活动和节庆，发展特色文化创意产业。
政策表述与事项
-/
def check_d25f127fa427_36 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织结合文化活动和节庆，发展特色文化创意产业"⟩
theorem rule_d25f127fa427_36 (e : Evidence) (cs : List Claim) :
    review check_d25f127fa427_36 e cs = .matchesText ↔ applies check_d25f127fa427_36 e cs :=
  matches_iff check_d25f127fa427_36 e cs
example : tests check_d25f127fa427_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十五条（节选）　鼓励和支持酒类生产企业加强企业文化建设，挖掘白酒历史文化资源，发展工业旅游，促进文化与旅游、酒产业与旅游业融合发展。
政策表述与事项
-/
def check_bfd71880517c_35 : Rule := ⟨"", [.encourage, .support], .none, "酒类生产企业加强企业文化建设，挖掘白酒历史文化资源，发展工业旅游，促进文化与旅游、酒产业与旅游业融合发展"⟩
theorem rule_bfd71880517c_35 (e : Evidence) (cs : List Claim) :
    review check_bfd71880517c_35 e cs = .matchesText ↔ applies check_bfd71880517c_35 e cs :=
  matches_iff check_bfd71880517c_35 e cs
example : tests check_bfd71880517c_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第三十八条（节选）　鼓励和支持白酒传统酿造技艺项目保护单位建立生产性保护基地和传承基地，在不改变白酒传统酿造技艺的基础上，提高传统工艺传承和创新能力。
政策表述与事项
-/
def check_bfd71880517c_38 : Rule := ⟨"", [.encourage, .support], .none, "白酒传统酿造技艺项目保护单位建立生产性保护基地和传承基地，在不改变白酒传统酿造技艺的基础上，提高传统工艺传承和创新能力"⟩
theorem rule_bfd71880517c_38 (e : Evidence) (cs : List Claim) :
    review check_bfd71880517c_38 e cs = .matchesText ↔ applies check_bfd71880517c_38 e cs :=
  matches_iff check_bfd71880517c_38 e cs
example : tests check_bfd71880517c_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第四十条（节选）　鼓励和支持白酒历史文化资源所有人、管理人和使用人，与高等院校、科研机构、职业学校等共建教学研究和实践基地，开展生产研究和教学实践活动，培养专业人才，促进成果转化。
政策表述与事项
-/
def check_bfd71880517c_40 : Rule := ⟨"", [.encourage, .support], .none, "白酒历史文化资源所有人、管理人和使用人，与高等院校、科研机构、职业学校等共建教学研究和实践基地，开展生产研究和教学实践活动，培养专业人才，促进成果转化"⟩
theorem rule_bfd71880517c_40 (e : Evidence) (cs : List Claim) :
    review check_bfd71880517c_40 e cs = .matchesText ↔ applies check_bfd71880517c_40 e cs :=
  matches_iff check_bfd71880517c_40 e cs
example : tests check_bfd71880517c_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十二条（节选）　鼓励支持公民、法人和其他组织宣传、展示、创作茶文化，或者将其所有的茶文化相关代表性实物捐赠、出借给博物馆、图书馆、文化馆等。
政策表述与事项
-/
def check_e092c89d0bea_12 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织宣传、展示、创作茶文化，或者将其所有的茶文化相关代表性实物捐赠、出借给博物馆、图书馆、文化馆等"⟩
theorem rule_e092c89d0bea_12 (e : Evidence) (cs : List Claim) :
    review check_e092c89d0bea_12 e cs = .matchesText ↔ applies check_e092c89d0bea_12 e cs :=
  matches_iff check_e092c89d0bea_12 e cs
example : tests check_e092c89d0bea_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
