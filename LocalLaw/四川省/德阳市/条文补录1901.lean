import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十四条（节选）　鼓励新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用。
政策表述与事项
-/
def check_493a3e7989c6_44 : Rule := ⟨"", [.encourage], .none, "新闻媒体及时曝光损害营商环境的行为和典型案件，发挥舆论监督作用"⟩
theorem rule_493a3e7989c6_44 (e : Evidence) (cs : List Claim) :
    review check_493a3e7989c6_44 e cs = .matchesText ↔ applies check_493a3e7989c6_44 e cs :=
  matches_iff check_493a3e7989c6_44 e cs
example : tests check_493a3e7989c6_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第十六条（节选）　鼓励企业事业单位和其他生产经营者将其大气污染防治设施，委托具有合法资质的第三方专业机构建设、运行维护。
政策表述与事项
-/
def check_2f28138581ab_16 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他生产经营者将其大气污染防治设施，委托具有合法资质的第三方专业机构建设、运行维护"⟩
theorem rule_2f28138581ab_16 (e : Evidence) (cs : List Claim) :
    review check_2f28138581ab_16 e cs = .matchesText ↔ applies check_2f28138581ab_16 e cs :=
  matches_iff check_2f28138581ab_16 e cs
example : tests check_2f28138581ab_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十一条（节选）　鼓励和支持成立绵竹年画行业组织和市场服务机构，加强行业自律，提供交易平台和市场化服务。
政策表述与事项
-/
def check_2ce8be850ce8_21 : Rule := ⟨"", [.encourage, .support], .none, "成立绵竹年画行业组织和市场服务机构，加强行业自律，提供交易平台和市场化服务"⟩
theorem rule_2ce8be850ce8_21 (e : Evidence) (cs : List Claim) :
    review check_2ce8be850ce8_21 e cs = .matchesText ↔ applies check_2ce8be850ce8_21 e cs :=
  matches_iff check_2ce8be850ce8_21 e cs
example : tests check_2ce8be850ce8_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文节选
第二十二条（节选）　鼓励和引导绵竹年画行业组织、生产企业和公民个人依法申请绵竹年画及衍生品注册商标或者专利，规范使用地理标志证明商标、集体商标，加强知识产权保护，规范生产经营，维护合法权益。
政策表述与事项
-/
def check_2ce8be850ce8_22 : Rule := ⟨"", [.encourage, .guide], .none, "绵竹年画行业组织、生产企业和公民个人依法申请绵竹年画及衍生品注册商标或者专利，规范使用地理标志证明商标、集体商标，加强知识产权保护，规范生产经营，维护合法权益"⟩
theorem rule_2ce8be850ce8_22 (e : Evidence) (cs : List Claim) :
    review check_2ce8be850ce8_22 e cs = .matchesText ↔ applies check_2ce8be850ce8_22 e cs :=
  matches_iff check_2ce8be850ce8_22 e cs
example : tests check_2ce8be850ce8_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
