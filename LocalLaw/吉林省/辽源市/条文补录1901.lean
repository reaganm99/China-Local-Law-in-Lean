import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第十九条（节选）　鼓励挖掘传统民间民俗冰雪娱乐活动，推广多样化全民冰雪运动，推动多业态融合发展。
政策表述与事项
-/
def check_da4e42fac18c_19 : Rule := ⟨"", [.encourage], .none, "挖掘传统民间民俗冰雪娱乐活动，推广多样化全民冰雪运动，推动多业态融合发展"⟩
theorem rule_da4e42fac18c_19 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_19 e cs = .matchesText ↔ applies check_da4e42fac18c_19 e cs :=
  matches_iff check_da4e42fac18c_19 e cs
example : tests check_da4e42fac18c_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十三条（节选）　支持发展冰雪文娱新业态，创作具有时代特色的冰雪演艺产品，打造具有地域和民族特色的演艺品牌和剧目。
政策表述与事项
-/
def check_da4e42fac18c_23 : Rule := ⟨"", [.support], .none, "发展冰雪文娱新业态，创作具有时代特色的冰雪演艺产品，打造具有地域和民族特色的演艺品牌和剧目"⟩
theorem rule_da4e42fac18c_23 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_23 e cs = .matchesText ↔ applies check_da4e42fac18c_23 e cs :=
  matches_iff check_da4e42fac18c_23 e cs
example : tests check_da4e42fac18c_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第二十七条（节选）　支持企业承接冰雪运动器材零部件生产，完善零部件配套产业。
政策表述与事项
-/
def check_da4e42fac18c_27 : Rule := ⟨"", [.support], .none, "企业承接冰雪运动器材零部件生产，完善零部件配套产业"⟩
theorem rule_da4e42fac18c_27 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_27 e cs = .matchesText ↔ applies check_da4e42fac18c_27 e cs :=
  matches_iff check_da4e42fac18c_27 e cs
example : tests check_da4e42fac18c_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十一条（节选）　鼓励各地依托地域特色资源，研发推广绿色健康食品、特色饮品等旅游产品。
政策表述与事项
-/
def check_da4e42fac18c_31 : Rule := ⟨"", [.encourage], .none, "各地依托地域特色资源，研发推广绿色健康食品、特色饮品等旅游产品"⟩
theorem rule_da4e42fac18c_31 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_31 e cs = .matchesText ↔ applies check_da4e42fac18c_31 e cs :=
  matches_iff check_da4e42fac18c_31 e cs
example : tests check_da4e42fac18c_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十四条（节选）　鼓励有条件的地方增设景点、景区公交线路或者旅游定制线路，开通公路、铁路、航班接驳班车，实现旅游交通安全、便捷、畅通。
政策表述与资格
-/
def check_da4e42fac18c_34 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方增设景点、景区公交线路或者旅游定制线路，开通公路、铁路、航班接驳班车，实现旅游交通安全、便捷、畅通"⟩
theorem rule_da4e42fac18c_34 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_34 e cs = .matchesText ↔ applies check_da4e42fac18c_34 e cs :=
  matches_iff check_da4e42fac18c_34 e cs
example : tests check_da4e42fac18c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第三十九条（节选）　支持冰雪科研中介机构，为科研创新项目评估、管理咨询、风险投资和融资担保等进行指导，为科研成果、测试检验和知识产权保护等提供专业服务。
政策表述与事项
-/
def check_da4e42fac18c_39 : Rule := ⟨"", [.support], .none, "冰雪科研中介机构，为科研创新项目评估、管理咨询、风险投资和融资担保等进行指导，为科研成果、测试检验和知识产权保护等提供专业服务"⟩
theorem rule_da4e42fac18c_39 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_39 e cs = .matchesText ↔ applies check_da4e42fac18c_39 e cs :=
  matches_iff check_da4e42fac18c_39 e cs
example : tests check_da4e42fac18c_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市冰雪产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
原文节选
第四十条（节选）　支持构建冰雪体验、冰雪文化、冰雪观赏等旅游品牌体系，举办各类冰雪节庆主题活动，开展冰雪产品推介，形成具有本地特色的冰雪产品标识。
政策表述与事项
-/
def check_da4e42fac18c_40 : Rule := ⟨"", [.support], .none, "构建冰雪体验、冰雪文化、冰雪观赏等旅游品牌体系，举办各类冰雪节庆主题活动，开展冰雪产品推介，形成具有本地特色的冰雪产品标识"⟩
theorem rule_da4e42fac18c_40 (e : Evidence) (cs : List Claim) :
    review check_da4e42fac18c_40 e cs = .matchesText ↔ applies check_da4e42fac18c_40 e cs :=
  matches_iff check_da4e42fac18c_40 e cs
example : tests check_da4e42fac18c_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第七条（节选）　鼓励和支持供热经营企业规模化经营，加强供热基础设施建设，提高供热保障能力。
政策表述与事项
-/
def check_8899824e13c3_7 : Rule := ⟨"", [.encourage, .support], .none, "供热经营企业规模化经营，加强供热基础设施建设，提高供热保障能力"⟩
theorem rule_8899824e13c3_7 (e : Evidence) (cs : List Claim) :
    review check_8899824e13c3_7 e cs = .matchesText ↔ applies check_8899824e13c3_7 e cs :=
  matches_iff check_8899824e13c3_7 e cs
example : tests check_8899824e13c3_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十七条（节选）　鼓励和支持扶老、助残、济困、助学、赈灾、医疗救助等慈善公益和红十字活动，依法保护慈善和红十字活动参与者的合法权益。
政策表述与事项
-/
def check_4bd7faafca9d_17 : Rule := ⟨"", [.encourage, .support], .none, "扶老、助残、济困、助学、赈灾、医疗救助等慈善公益和红十字活动，依法保护慈善和红十字活动参与者的合法权益"⟩
theorem rule_4bd7faafca9d_17 (e : Evidence) (cs : List Claim) :
    review check_4bd7faafca9d_17 e cs = .matchesText ↔ applies check_4bd7faafca9d_17 e cs :=
  matches_iff check_4bd7faafca9d_17 e cs
example : tests check_4bd7faafca9d_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十一条（节选）　鼓励和支持国家机关、企事业单位、社会团体和基层群众性自治组织利用本单位场所设立爱心服务区，积极创造条件向社会开放停车场、运动场所和厕所等内部设施。
政策表述与事项
-/
def check_4bd7faafca9d_21 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位、社会团体和基层群众性自治组织利用本单位场所设立爱心服务区，积极创造条件向社会开放停车场、运动场所和厕所等内部设施"⟩
theorem rule_4bd7faafca9d_21 (e : Evidence) (cs : List Claim) :
    review check_4bd7faafca9d_21 e cs = .matchesText ↔ applies check_4bd7faafca9d_21 e cs :=
  matches_iff check_4bd7faafca9d_21 e cs
example : tests check_4bd7faafca9d_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第五条（节选）　鼓励、支持柞蚕行业协会和柞蚕专业合作社的发展，发挥其在资金、物资、技术、信息、市场营销等方面的服务功能。
政策表述与事项
-/
def check_70e8aa592c56_5 : Rule := ⟨"", [.encourage, .support], .none, "柞蚕行业协会和柞蚕专业合作社的发展，发挥其在资金、物资、技术、信息、市场营销等方面的服务功能"⟩
theorem rule_70e8aa592c56_5 (e : Evidence) (cs : List Claim) :
    review check_70e8aa592c56_5 e cs = .matchesText ↔ applies check_70e8aa592c56_5 e cs :=
  matches_iff check_70e8aa592c56_5 e cs
example : tests check_70e8aa592c56_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第三十八条（节选）　鼓励深入挖掘柞蚕在生产、生活、生态和文化等领域的价值，加强老工艺、老字号、老品种的保护与传承。
政策表述与事项
-/
def check_70e8aa592c56_38 : Rule := ⟨"", [.encourage], .none, "深入挖掘柞蚕在生产、生活、生态和文化等领域的价值，加强老工艺、老字号、老品种的保护与传承"⟩
theorem rule_70e8aa592c56_38 (e : Evidence) (cs : List Claim) :
    review check_70e8aa592c56_38 e cs = .matchesText ↔ applies check_70e8aa592c56_38 e cs :=
  matches_iff check_70e8aa592c56_38 e cs
example : tests check_70e8aa592c56_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第七条（节选）　鼓励依法成立梅花鹿产业发展协会、商会等组织，规范行业管理，维护公平竞争，开展对外交流合作。
政策表述与事项
-/
def check_4376fc22870e_7 : Rule := ⟨"", [.encourage], .none, "依法成立梅花鹿产业发展协会、商会等组织，规范行业管理，维护公平竞争，开展对外交流合作"⟩
theorem rule_4376fc22870e_7 (e : Evidence) (cs : List Claim) :
    review check_4376fc22870e_7 e cs = .matchesText ↔ applies check_4376fc22870e_7 e cs :=
  matches_iff check_4376fc22870e_7 e cs
example : tests check_4376fc22870e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十八条（节选）　支持企业提高梅花鹿产品加工能力，推动梅花鹿初级加工产品向精深加工产品转变，大力开发梅花鹿功能食品、保健食品，延长产业链条，提升产品附加值。
政策表述与事项
-/
def check_4376fc22870e_18 : Rule := ⟨"", [.support], .none, "企业提高梅花鹿产品加工能力，推动梅花鹿初级加工产品向精深加工产品转变，大力开发梅花鹿功能食品、保健食品，延长产业链条，提升产品附加值"⟩
theorem rule_4376fc22870e_18 (e : Evidence) (cs : List Claim) :
    review check_4376fc22870e_18 e cs = .matchesText ↔ applies check_4376fc22870e_18 e cs :=
  matches_iff check_4376fc22870e_18 e cs
example : tests check_4376fc22870e_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十九条（节选）　鼓励梅花鹿产品生产企业制定和申报梅花鹿产品加工相关技术标准，依据加工技术标准生产梅花鹿产品。
政策表述与事项
-/
def check_4376fc22870e_19 : Rule := ⟨"", [.encourage], .none, "梅花鹿产品生产企业制定和申报梅花鹿产品加工相关技术标准，依据加工技术标准生产梅花鹿产品"⟩
theorem rule_4376fc22870e_19 (e : Evidence) (cs : List Claim) :
    review check_4376fc22870e_19 e cs = .matchesText ↔ applies check_4376fc22870e_19 e cs :=
  matches_iff check_4376fc22870e_19 e cs
example : tests check_4376fc22870e_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第二十九条（节选）　鼓励支持梅花鹿产业科学知识的研究、传播和普及，加快科技成果转化和产业化，促进梅花鹿产业科学技术进步。
政策表述与事项
-/
def check_4376fc22870e_29 : Rule := ⟨"", [.encourage, .support], .none, "梅花鹿产业科学知识的研究、传播和普及，加快科技成果转化和产业化，促进梅花鹿产业科学技术进步"⟩
theorem rule_4376fc22870e_29 (e : Evidence) (cs : List Claim) :
    review check_4376fc22870e_29 e cs = .matchesText ↔ applies check_4376fc22870e_29 e cs :=
  matches_iff check_4376fc22870e_29 e cs
example : tests check_4376fc22870e_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
