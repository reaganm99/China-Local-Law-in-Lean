import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十二条（节选）　鼓励更新改造农业提水排灌机电设施，淘汰和更新落后农业机械和渔业船舶装备。
政策表述与事项
-/
def check_50409fafc431_42 : Rule := ⟨"", [.encourage], .none, "更新改造农业提水排灌机电设施，淘汰和更新落后农业机械和渔业船舶装备"⟩
theorem rule_50409fafc431_42 (e : Evidence) (cs : List Claim) :
    review check_50409fafc431_42 e cs = .matchesText ↔ applies check_50409fafc431_42 e cs :=
  matches_iff check_50409fafc431_42 e cs
example : tests check_50409fafc431_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第五条（节选）　鼓励、支持农民专业合作社的发展，发挥其在资金、物资、技术、信息、市场营销等方面的服务功能。
政策表述与事项
-/
def check_d7155a6f3d66_5 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社的发展，发挥其在资金、物资、技术、信息、市场营销等方面的服务功能"⟩
theorem rule_d7155a6f3d66_5 (e : Evidence) (cs : List Claim) :
    review check_d7155a6f3d66_5 e cs = .matchesText ↔ applies check_d7155a6f3d66_5 e cs :=
  matches_iff check_d7155a6f3d66_5 e cs
example : tests check_d7155a6f3d66_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十三条（节选）　鼓励、支持创办荔枝加工企业，延长产业链，增加果品附加值。
政策表述与事项
-/
def check_d7155a6f3d66_23 : Rule := ⟨"", [.encourage, .support], .none, "创办荔枝加工企业，延长产业链，增加果品附加值"⟩
theorem rule_d7155a6f3d66_23 (e : Evidence) (cs : List Claim) :
    review check_d7155a6f3d66_23 e cs = .matchesText ↔ applies check_d7155a6f3d66_23 e cs :=
  matches_iff check_d7155a6f3d66_23 e cs
example : tests check_d7155a6f3d66_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十四条（节选）　鼓励企业、农民专业合作社和个人建设机械冷库、气调冷库等贮藏保鲜设施，发展冷链运输，建立完善从产地到市场的荔枝冷链运输体系。
政策表述与事项
-/
def check_d7155a6f3d66_24 : Rule := ⟨"", [.encourage], .none, "企业、农民专业合作社和个人建设机械冷库、气调冷库等贮藏保鲜设施，发展冷链运输，建立完善从产地到市场的荔枝冷链运输体系"⟩
theorem rule_d7155a6f3d66_24 (e : Evidence) (cs : List Claim) :
    review check_d7155a6f3d66_24 e cs = .matchesText ↔ applies check_d7155a6f3d66_24 e cs :=
  matches_iff check_d7155a6f3d66_24 e cs
example : tests check_d7155a6f3d66_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十八条（节选）　鼓励、支持深入挖掘、整理、传播荔枝文化，开发推广荔枝文化旅游，加强荔枝文化对外宣传与交流，推进荔枝文化和荔枝产业融合发展。
政策表述与事项
-/
def check_d7155a6f3d66_28 : Rule := ⟨"", [.encourage, .support], .none, "深入挖掘、整理、传播荔枝文化，开发推广荔枝文化旅游，加强荔枝文化对外宣传与交流，推进荔枝文化和荔枝产业融合发展"⟩
theorem rule_d7155a6f3d66_28 (e : Evidence) (cs : List Claim) :
    review check_d7155a6f3d66_28 e cs = .matchesText ↔ applies check_d7155a6f3d66_28 e cs :=
  matches_iff check_d7155a6f3d66_28 e cs
example : tests check_d7155a6f3d66_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省荔枝产业保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4ad39f82337
原文节选
第二十九条（节选）　鼓励荔枝产业加强品牌建设，创立名牌产品。
政策表述与事项
-/
def check_d7155a6f3d66_29 : Rule := ⟨"", [.encourage], .none, "荔枝产业加强品牌建设，创立名牌产品"⟩
theorem rule_d7155a6f3d66_29 (e : Evidence) (cs : List Claim) :
    review check_d7155a6f3d66_29 e cs = .matchesText ↔ applies check_d7155a6f3d66_29 e cs :=
  matches_iff check_d7155a6f3d66_29 e cs
example : tests check_d7155a6f3d66_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第七条（节选）　鼓励食品小作坊、食品摊贩组建行业协会或者加入相关食品行业协会，发挥行业自律、维护会员合法权益的作用。
政策表述与事项
-/
def check_3a2b557dc59b_7 : Rule := ⟨"", [.encourage], .none, "食品小作坊、食品摊贩组建行业协会或者加入相关食品行业协会，发挥行业自律、维护会员合法权益的作用"⟩
theorem rule_3a2b557dc59b_7 (e : Evidence) (cs : List Claim) :
    review check_3a2b557dc59b_7 e cs = .matchesText ↔ applies check_3a2b557dc59b_7 e cs :=
  matches_iff check_3a2b557dc59b_7 e cs
example : tests check_3a2b557dc59b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第十八条（节选）　鼓励高危险性体育项目经营者依法投保有关责任保险，消费者依法投保意外伤害保险。
政策表述与事项
-/
def check_85a933f48918_18 : Rule := ⟨"", [.encourage], .none, "高危险性体育项目经营者依法投保有关责任保险，消费者依法投保意外伤害保险"⟩
theorem rule_85a933f48918_18 (e : Evidence) (cs : List Claim) :
    review check_85a933f48918_18 e cs = .matchesText ↔ applies check_85a933f48918_18 e cs :=
  matches_iff check_85a933f48918_18 e cs
example : tests check_85a933f48918_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
