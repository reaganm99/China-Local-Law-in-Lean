import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十八条（节选）　鼓励采取改善用火和用电消防安全条件、提高耐火性能、设置防火分隔、开辟消防通道、增设消防水源等措施，提升传统风貌建筑消防安全水平。
政策表述与事项
-/
def check_da5f5b2408cd_18 : Rule := ⟨"", [.encourage], .none, "采取改善用火和用电消防安全条件、提高耐火性能、设置防火分隔、开辟消防通道、增设消防水源等措施，提升传统风貌建筑消防安全水平"⟩
theorem rule_da5f5b2408cd_18 (e : Evidence) (cs : List Claim) :
    review check_da5f5b2408cd_18 e cs = .matchesText ↔ applies check_da5f5b2408cd_18 e cs :=
  matches_iff check_da5f5b2408cd_18 e cs
example : tests check_da5f5b2408cd_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十九条（节选）　鼓励、支持农村集体经济组织和村（居）民依法以集体经营性建设用地使用权、闲置农房、资金等方式入股，参与传统村落保护和利用工作，合理享有传统村落保护和利用收益。
政策表述与事项
-/
def check_da5f5b2408cd_19 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织和村（居）民依法以集体经营性建设用地使用权、闲置农房、资金等方式入股，参与传统村落保护和利用工作，合理享有传统村落保护和利用收益"⟩
theorem rule_da5f5b2408cd_19 (e : Evidence) (cs : List Claim) :
    review check_da5f5b2408cd_19 e cs = .matchesText ↔ applies check_da5f5b2408cd_19 e cs :=
  matches_iff check_da5f5b2408cd_19 e cs
example : tests check_da5f5b2408cd_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十二条（节选）　鼓励和支持扶贫济困、扶老救孤、恤病助残、优抚赈灾、捐资助学等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_f2c5ccbe066d_22 : Rule := ⟨"", [.encourage, .support], .none, "扶贫济困、扶老救孤、恤病助残、优抚赈灾、捐资助学等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_f2c5ccbe066d_22 (e : Evidence) (cs : List Claim) :
    review check_f2c5ccbe066d_22 e cs = .matchesText ↔ applies check_f2c5ccbe066d_22 e cs :=
  matches_iff check_f2c5ccbe066d_22 e cs
example : tests check_f2c5ccbe066d_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十条（节选）　鼓励单位和个人设立珠玑文化研究机构，开展珠玑文化研究，对具有重要价值的珠玑古巷历史文化资源原始文献、典籍、资料进行整理、翻译、出版。
政策表述与事项
-/
def check_53ddcadd0308_20 : Rule := ⟨"", [.encourage], .none, "单位和个人设立珠玑文化研究机构，开展珠玑文化研究，对具有重要价值的珠玑古巷历史文化资源原始文献、典籍、资料进行整理、翻译、出版"⟩
theorem rule_53ddcadd0308_20 (e : Evidence) (cs : List Claim) :
    review check_53ddcadd0308_20 e cs = .matchesText ↔ applies check_53ddcadd0308_20 e cs :=
  matches_iff check_53ddcadd0308_20 e cs
example : tests check_53ddcadd0308_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十二条（节选）　鼓励和支持党史地方志工作机构、干部培训机构、高等院校、科研机构等发掘和研究红色资源的文化内涵、历史价值，编纂、出版、制作、宣传、推广红色文化作品。
政策表述与事项
-/
def check_6ed8869a1378_32 : Rule := ⟨"", [.encourage, .support], .none, "党史地方志工作机构、干部培训机构、高等院校、科研机构等发掘和研究红色资源的文化内涵、历史价值，编纂、出版、制作、宣传、推广红色文化作品"⟩
theorem rule_6ed8869a1378_32 (e : Evidence) (cs : List Claim) :
    review check_6ed8869a1378_32 e cs = .matchesText ↔ applies check_6ed8869a1378_32 e cs :=
  matches_iff check_6ed8869a1378_32 e cs
example : tests check_6ed8869a1378_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十五条（节选）　支持和鼓励公民移风易俗，采用绿色、环保、文明方式祭祀。
政策表述与事项
-/
def check_3abda6679910_15 : Rule := ⟨"", [.support, .encourage], .none, "公民移风易俗，采用绿色、环保、文明方式祭祀"⟩
theorem rule_3abda6679910_15 (e : Evidence) (cs : List Claim) :
    review check_3abda6679910_15 e cs = .matchesText ↔ applies check_3abda6679910_15 e cs :=
  matches_iff check_3abda6679910_15 e cs
example : tests check_3abda6679910_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
