import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第四十一条（节选）　鼓励单位和个人通过线上、线下交易等方式，促进闲置物品再利用。
政策表述与事项
-/
def check_c9757f2a337c_41 : Rule := ⟨"", [.encourage], .none, "单位和个人通过线上、线下交易等方式，促进闲置物品再利用"⟩
theorem rule_c9757f2a337c_41 (e : Evidence) (cs : List Claim) :
    review check_c9757f2a337c_41 e cs = .matchesText ↔ applies check_c9757f2a337c_41 e cs :=
  matches_iff check_c9757f2a337c_41 e cs
example : tests check_c9757f2a337c_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十二条（节选）　倡导简约适度、绿色低碳生活方式，从源头减少生活垃圾产生。
政策表述与事项
-/
def check_c9757f2a337c_52 : Rule := ⟨"", [.advocate], .none, "简约适度、绿色低碳生活方式，从源头减少生活垃圾产生"⟩
theorem rule_c9757f2a337c_52 (e : Evidence) (cs : List Claim) :
    review check_c9757f2a337c_52 e cs = .matchesText ↔ applies check_c9757f2a337c_52 e cs :=
  matches_iff check_c9757f2a337c_52 e cs
example : tests check_c9757f2a337c_52 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第五十三条（节选）　鼓励和引导社会资本依法参与生活垃圾分类收集、运输、处理等工作。
政策表述与事项
-/
def check_c9757f2a337c_53 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本依法参与生活垃圾分类收集、运输、处理等工作"⟩
theorem rule_c9757f2a337c_53 (e : Evidence) (cs : List Claim) :
    review check_c9757f2a337c_53 e cs = .matchesText ↔ applies check_c9757f2a337c_53 e cs :=
  matches_iff check_c9757f2a337c_53 e cs
example : tests check_c9757f2a337c_53 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
