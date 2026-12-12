import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十条（节选）　鼓励金融机构创新金融产品、改善金融服务，加大对人参产业发展的信贷投放。
政策表述与事项
-/
def check_85df2b7f3237_30 : Rule := ⟨"", [.encourage], .none, "金融机构创新金融产品、改善金融服务，加大对人参产业发展的信贷投放"⟩
theorem rule_85df2b7f3237_30 (e : Evidence) (cs : List Claim) :
    review check_85df2b7f3237_30 e cs = .matchesText ↔ applies check_85df2b7f3237_30 e cs :=
  matches_iff check_85df2b7f3237_30 e cs
example : tests check_85df2b7f3237_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十二条（节选）　引导、支持人参产业电子商务健康发展。
政策表述与事项
-/
def check_85df2b7f3237_32 : Rule := ⟨"", [.guide, .support], .none, "人参产业电子商务健康发展"⟩
theorem rule_85df2b7f3237_32 (e : Evidence) (cs : List Claim) :
    review check_85df2b7f3237_32 e cs = .matchesText ↔ applies check_85df2b7f3237_32 e cs :=
  matches_iff check_85df2b7f3237_32 e cs
example : tests check_85df2b7f3237_32 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十四条（节选）　支持重大科技项目研发，对市级重大科技项目研发人才团队给予资助。
政策表述与事项
-/
def check_34d62b761880_14 : Rule := ⟨"", [.support], .none, "重大科技项目研发，对市级重大科技项目研发人才团队给予资助"⟩
theorem rule_34d62b761880_14 (e : Evidence) (cs : List Claim) :
    review check_34d62b761880_14 e cs = .matchesText ↔ applies check_34d62b761880_14 e cs :=
  matches_iff check_34d62b761880_14 e cs
example : tests check_34d62b761880_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第十六条（节选）　支持企事业单位、行业协会以及社会组织开展技术技能类竞赛、交流等活动，促进高技能人才培养开发。
政策表述与事项
-/
def check_34d62b761880_16 : Rule := ⟨"", [.support], .none, "企事业单位、行业协会以及社会组织开展技术技能类竞赛、交流等活动，促进高技能人才培养开发"⟩
theorem rule_34d62b761880_16 (e : Evidence) (cs : List Claim) :
    review check_34d62b761880_16 e cs = .matchesText ↔ applies check_34d62b761880_16 e cs :=
  matches_iff check_34d62b761880_16 e cs
example : tests check_34d62b761880_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第二十五条（节选）　鼓励社会各方面力量参与人才引进，培育和引进人力资源服务机构，促进人力资源服务业发展。
政策表述与事项
-/
def check_34d62b761880_25 : Rule := ⟨"", [.encourage], .none, "社会各方面力量参与人才引进，培育和引进人力资源服务机构，促进人力资源服务业发展"⟩
theorem rule_34d62b761880_25 (e : Evidence) (cs : List Claim) :
    review check_34d62b761880_25 e cs = .matchesText ↔ applies check_34d62b761880_25 e cs :=
  matches_iff check_34d62b761880_25 e cs
example : tests check_34d62b761880_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第六条（节选）　鼓励热经营企业实行规模化经营，加强供热基础设施建设，提高供热保障能力。
政策表述与事项
-/
def check_46eb281add11_6 : Rule := ⟨"", [.encourage], .none, "热经营企业实行规模化经营，加强供热基础设施建设，提高供热保障能力"⟩
theorem rule_46eb281add11_6 (e : Evidence) (cs : List Claim) :
    review check_46eb281add11_6 e cs = .matchesText ↔ applies check_46eb281add11_6 e cs :=
  matches_iff check_46eb281add11_6 e cs
example : tests check_46eb281add11_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第四条（节选）　倡导鲜花、网络、植树缅怀等低碳环保的方式文明祭祀。
政策表述与事项
-/
def check_be7af8d17656_4 : Rule := ⟨"", [.advocate], .none, "鲜花、网络、植树缅怀等低碳环保的方式文明祭祀"⟩
theorem rule_be7af8d17656_4 (e : Evidence) (cs : List Claim) :
    review check_be7af8d17656_4 e cs = .matchesText ↔ applies check_be7af8d17656_4 e cs :=
  matches_iff check_be7af8d17656_4 e cs
example : tests check_be7af8d17656_4 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第六条（节选）　鼓励和支持浑江流域水环境保护科学技术研究、开发和应用，提高环境保护科学技术水平。
政策表述与事项
-/
def check_8f5c0d76b74b_6 : Rule := ⟨"", [.encourage, .support], .none, "浑江流域水环境保护科学技术研究、开发和应用，提高环境保护科学技术水平"⟩
theorem rule_8f5c0d76b74b_6 (e : Evidence) (cs : List Claim) :
    review check_8f5c0d76b74b_6 e cs = .matchesText ↔ applies check_8f5c0d76b74b_6 e cs :=
  matches_iff check_8f5c0d76b74b_6 e cs
example : tests check_8f5c0d76b74b_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00
原文节选
第十五条（节选）　鼓励党员干部、先模人物等社区骨干兼任所在社区、楼栋、单元的网格长、楼栋长、单元长，积极发挥表率示范作用。
政策表述与事项
-/
def check_4c18786bd49a_15 : Rule := ⟨"", [.encourage], .none, "党员干部、先模人物等社区骨干兼任所在社区、楼栋、单元的网格长、楼栋长、单元长，积极发挥表率示范作用"⟩
theorem rule_4c18786bd49a_15 (e : Evidence) (cs : List Claim) :
    review check_4c18786bd49a_15 e cs = .matchesText ↔ applies check_4c18786bd49a_15 e cs :=
  matches_iff check_4c18786bd49a_15 e cs
example : tests check_4c18786bd49a_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十六条（节选）　鼓励各类经营主体投资红色旅游，培育具有行业影响力的旅游企业；
政策表述与事项
-/
def check_910aefe264df_16 : Rule := ⟨"", [.encourage], .none, "各类经营主体投资红色旅游，培育具有行业影响力的旅游企业"⟩
theorem rule_910aefe264df_16 (e : Evidence) (cs : List Claim) :
    review check_910aefe264df_16 e cs = .matchesText ↔ applies check_910aefe264df_16 e cs :=
  matches_iff check_910aefe264df_16 e cs
example : tests check_910aefe264df_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第十八条（节选）　鼓励、支持各类经营主体依托红色文化资源禀赋，发展红色文化创意产业、创作红色文化艺术作品。
政策表述与事项
-/
def check_910aefe264df_18 : Rule := ⟨"", [.encourage, .support], .none, "各类经营主体依托红色文化资源禀赋，发展红色文化创意产业、创作红色文化艺术作品"⟩
theorem rule_910aefe264df_18 (e : Evidence) (cs : List Claim) :
    review check_910aefe264df_18 e cs = .matchesText ↔ applies check_910aefe264df_18 e cs :=
  matches_iff check_910aefe264df_18 e cs
example : tests check_910aefe264df_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第九条（节选）　鼓励组织和个人利用网络制作、复制、发布和传播弘扬社会主义核心价值观内容的信息，宣传通化红色资源、历史底蕴、自然风光、地域文化、风土人情等内容的信息。
政策表述与事项
-/
def check_c0d975ff62b2_9 : Rule := ⟨"", [.encourage], .none, "组织和个人利用网络制作、复制、发布和传播弘扬社会主义核心价值观内容的信息，宣传通化红色资源、历史底蕴、自然风光、地域文化、风土人情等内容的信息"⟩
theorem rule_c0d975ff62b2_9 (e : Evidence) (cs : List Claim) :
    review check_c0d975ff62b2_9 e cs = .matchesText ↔ applies check_c0d975ff62b2_9 e cs :=
  matches_iff check_c0d975ff62b2_9 e cs
example : tests check_c0d975ff62b2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十条（节选）　鼓励行业组织建立完善行业自律机制，制定网络虚假信息治理行业规范和自律公约，指导会员单位建立健全服务规范、依法提供网络信息内容服务、接受社会监督。
政策表述与事项
-/
def check_c0d975ff62b2_10 : Rule := ⟨"", [.encourage], .none, "行业组织建立完善行业自律机制，制定网络虚假信息治理行业规范和自律公约，指导会员单位建立健全服务规范、依法提供网络信息内容服务、接受社会监督"⟩
theorem rule_c0d975ff62b2_10 (e : Evidence) (cs : List Claim) :
    review check_c0d975ff62b2_10 e cs = .matchesText ↔ applies check_c0d975ff62b2_10 e cs :=
  matches_iff check_c0d975ff62b2_10 e cs
example : tests check_c0d975ff62b2_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
