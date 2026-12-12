import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第十一条（节选）　鼓励和支持市内外高等学校、研究机构、社会团体和个人开展京族文化调查研究和京族文化题材文艺创作，依法保护研究成果，提倡资源共享。
政策表述与事项
-/
def check_f631fac10cb9_11 : Rule := ⟨"", [.encourage, .support], .none, "市内外高等学校、研究机构、社会团体和个人开展京族文化调查研究和京族文化题材文艺创作，依法保护研究成果，提倡资源共享"⟩
theorem rule_f631fac10cb9_11 (e : Evidence) (cs : List Claim) :
    review check_f631fac10cb9_11 e cs = .matchesText ↔ applies check_f631fac10cb9_11 e cs :=
  matches_iff check_f631fac10cb9_11 e cs
example : tests check_f631fac10cb9_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十七条（节选）　支持边民成立互市贸易互助组（合作社），协助海关、边检等单位采取委托申报、集中申报、集中通关等措施，为边民互市贸易提供便利化服务。
政策表述与事项
-/
def check_cad716ad2233_17 : Rule := ⟨"", [.support], .none, "边民成立互市贸易互助组（合作社），协助海关、边检等单位采取委托申报、集中申报、集中通关等措施，为边民互市贸易提供便利化服务"⟩
theorem rule_cad716ad2233_17 (e : Evidence) (cs : List Claim) :
    review check_cad716ad2233_17 e cs = .matchesText ↔ applies check_cad716ad2233_17 e cs :=
  matches_iff check_cad716ad2233_17 e cs
example : tests check_cad716ad2233_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第八条（节选）　鼓励有条件的农贸市场开办者建立农贸市场信息管理平台，实现交易溯源、计量监管、价格监测等智慧经营和管理。
政策表述与资格
-/
def check_46ffe9ea3ee1_8 : Rule := ⟨"", [.encourage], .qualification "有条件的", "农贸市场开办者建立农贸市场信息管理平台，实现交易溯源、计量监管、价格监测等智慧经营和管理"⟩
theorem rule_46ffe9ea3ee1_8 (e : Evidence) (cs : List Claim) :
    review check_46ffe9ea3ee1_8 e cs = .matchesText ↔ applies check_46ffe9ea3ee1_8 e cs :=
  matches_iff check_46ffe9ea3ee1_8 e cs
example : tests check_46ffe9ea3ee1_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十一条（节选）　鼓励公民、法人或者其他组织投资、捐资建设市容和环境卫生设施，建立多元化的投融资机制，并依法保障投资者、捐资者的合法权益。
政策表述与事项
-/
def check_4ea739918036_11 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织投资、捐资建设市容和环境卫生设施，建立多元化的投融资机制，并依法保障投资者、捐资者的合法权益"⟩
theorem rule_4ea739918036_11 (e : Evidence) (cs : List Claim) :
    review check_4ea739918036_11 e cs = .matchesText ↔ applies check_4ea739918036_11 e cs :=
  matches_iff check_4ea739918036_11 e cs
example : tests check_4ea739918036_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第三十条（节选）　鼓励新建、改建、扩建的各类工程项目在保证公众健康和工程质量的前提下，优先使用建筑垃圾综合利用产品。
政策表述与事项
-/
def check_896600d8b3fc_30 : Rule := ⟨"", [.encourage], .none, "新建、改建、扩建的各类工程项目在保证公众健康和工程质量的前提下，优先使用建筑垃圾综合利用产品"⟩
theorem rule_896600d8b3fc_30 (e : Evidence) (cs : List Claim) :
    review check_896600d8b3fc_30 e cs = .matchesText ↔ applies check_896600d8b3fc_30 e cs :=
  matches_iff check_896600d8b3fc_30 e cs
example : tests check_896600d8b3fc_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第三十一条（节选）　鼓励有条件的国家机关、企事业单位将专用停车场在非工作时间向社会开放，实行错时共享停车，具体办法由市、县（市、区）人民政府制定并向社会公布。
政策表述与资格
-/
def check_834900aadf97_31 : Rule := ⟨"", [.encourage], .qualification "有条件的", "国家机关、企事业单位将专用停车场在非工作时间向社会开放，实行错时共享停车，具体办法由市、县（市、区）人民政府制定并向社会公布"⟩
theorem rule_834900aadf97_31 (e : Evidence) (cs : List Claim) :
    review check_834900aadf97_31 e cs = .matchesText ↔ applies check_834900aadf97_31 e cs :=
  matches_iff check_834900aadf97_31 e cs
example : tests check_834900aadf97_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
