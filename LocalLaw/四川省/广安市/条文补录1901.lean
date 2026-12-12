import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第六条（节选）　鼓励采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营污水处理设施。
政策表述与事项
-/
def check_7a56283a42de_6 : Rule := ⟨"", [.encourage], .none, "采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营污水处理设施"⟩
theorem rule_7a56283a42de_6 (e : Evidence) (cs : List Claim) :
    review check_7a56283a42de_6 e cs = .matchesText ↔ applies check_7a56283a42de_6 e cs :=
  matches_iff check_7a56283a42de_6 e cs
example : tests check_7a56283a42de_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十一条（节选）　支持和引导建设生态停车场、停车位。
政策表述与事项
-/
def check_95a3f9332520_31 : Rule := ⟨"", [.support, .guide], .none, "建设生态停车场、停车位"⟩
theorem rule_95a3f9332520_31 (e : Evidence) (cs : List Claim) :
    review check_95a3f9332520_31 e cs = .matchesText ↔ applies check_95a3f9332520_31 e cs :=
  matches_iff check_95a3f9332520_31 e cs
example : tests check_95a3f9332520_31 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十一条（节选）　鼓励、支持构建新时代文明实践机制，开展文明实践活动。
政策表述与事项
-/
def check_f7999c9f8478_31 : Rule := ⟨"", [.encourage, .support], .none, "构建新时代文明实践机制，开展文明实践活动"⟩
theorem rule_f7999c9f8478_31 (e : Evidence) (cs : List Claim) :
    review check_f7999c9f8478_31 e cs = .matchesText ↔ applies check_f7999c9f8478_31 e cs :=
  matches_iff check_f7999c9f8478_31 e cs
example : tests check_f7999c9f8478_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第六条（节选）　鼓励广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传，普及海绵城市知识，进行舆论监督。
政策表述与事项
-/
def check_5e4999fb96d6_6 : Rule := ⟨"", [.encourage], .none, "广播、电视、报刊、网络等媒体开展海绵城市建设管理的公益宣传，普及海绵城市知识，进行舆论监督"⟩
theorem rule_5e4999fb96d6_6 (e : Evidence) (cs : List Claim) :
    review check_5e4999fb96d6_6 e cs = .matchesText ↔ applies check_5e4999fb96d6_6 e cs :=
  matches_iff check_5e4999fb96d6_6 e cs
example : tests check_5e4999fb96d6_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十五条（节选）　鼓励红色主题博物馆、纪念馆等运用现代科技手段，加强红色资源数字化展示利用，增强陈列展览的生动性、互动性、体验性。
政策表述与事项
-/
def check_f9e301db3516_25 : Rule := ⟨"", [.encourage], .none, "红色主题博物馆、纪念馆等运用现代科技手段，加强红色资源数字化展示利用，增强陈列展览的生动性、互动性、体验性"⟩
theorem rule_f9e301db3516_25 (e : Evidence) (cs : List Claim) :
    review check_f9e301db3516_25 e cs = .matchesText ↔ applies check_f9e301db3516_25 e cs :=
  matches_iff check_f9e301db3516_25 e cs
example : tests check_f9e301db3516_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第二十七条（节选）　鼓励和支持文艺工作者、文艺团体和演出经营单位等开展具有广安特色，体现改革开放元素和红岩精神的红色主题文艺作品创作、展演展映展播等活动。
政策表述与事项
-/
def check_f9e301db3516_27 : Rule := ⟨"", [.encourage, .support], .none, "文艺工作者、文艺团体和演出经营单位等开展具有广安特色，体现改革开放元素和红岩精神的红色主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_f9e301db3516_27 (e : Evidence) (cs : List Claim) :
    review check_f9e301db3516_27 e cs = .matchesText ↔ applies check_f9e301db3516_27 e cs :=
  matches_iff check_f9e301db3516_27 e cs
example : tests check_f9e301db3516_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第九条（节选）　鼓励公民、法人和其他组织以志愿行动等方式，参与西溪河岸线保护与监督。
政策表述与事项
-/
def check_35c5acb87b53_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织以志愿行动等方式，参与西溪河岸线保护与监督"⟩
theorem rule_35c5acb87b53_9 (e : Evidence) (cs : List Claim) :
    review check_35c5acb87b53_9 e cs = .matchesText ↔ applies check_35c5acb87b53_9 e cs :=
  matches_iff check_35c5acb87b53_9 e cs
example : tests check_35c5acb87b53_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十四条（节选）　鼓励和支持高等院校、党校（干部学院）、科研院所、文博单位、社会团体等跨行政区域开展邓小平故里历史文化遗存合作研究，挖掘、阐释其精神内涵和时代价值。
政策表述与事项
-/
def check_23d23624f703_34 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、党校（干部学院）、科研院所、文博单位、社会团体等跨行政区域开展邓小平故里历史文化遗存合作研究，挖掘、阐释其精神内涵和时代价值"⟩
theorem rule_23d23624f703_34 (e : Evidence) (cs : List Claim) :
    review check_23d23624f703_34 e cs = .matchesText ↔ applies check_23d23624f703_34 e cs :=
  matches_iff check_23d23624f703_34 e cs
example : tests check_23d23624f703_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十五条（节选）　鼓励创新传播方式，拓展传播渠道，增强传播效果。
政策表述与事项
-/
def check_23d23624f703_35 : Rule := ⟨"", [.encourage], .none, "创新传播方式，拓展传播渠道，增强传播效果"⟩
theorem rule_23d23624f703_35 (e : Evidence) (cs : List Claim) :
    review check_23d23624f703_35 e cs = .matchesText ↔ applies check_23d23624f703_35 e cs :=
  matches_iff check_23d23624f703_35 e cs
example : tests check_23d23624f703_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
