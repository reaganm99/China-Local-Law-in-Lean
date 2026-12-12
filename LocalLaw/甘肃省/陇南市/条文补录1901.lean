import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第二十四条（节选）　支持鼓励具备条件的学校设置心理辅导室，配备专兼职心理辅导教师，开展生理、心理健康教育，对行为有偏差、心理有障碍的留守儿童给予关心指导，并及时与其监护人沟通。
政策表述与资格
-/
def check_6181c52bb955_24 : Rule := ⟨"", [.support, .encourage], .qualification "具备条件的", "学校设置心理辅导室，配备专兼职心理辅导教师，开展生理、心理健康教育，对行为有偏差、心理有障碍的留守儿童给予关心指导，并及时与其监护人沟通"⟩
theorem rule_6181c52bb955_24 (e : Evidence) (cs : List Claim) :
    review check_6181c52bb955_24 e cs = .matchesText ↔ applies check_6181c52bb955_24 e cs :=
  matches_iff check_6181c52bb955_24 e cs
example : tests check_6181c52bb955_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第三十一条（节选）　支持和鼓励社会组织、个人依托哈达铺红军长征旧址红色文化元素，创作和开发形式多样、特色鲜明的红色文学艺术作品、文化创意产品。
政策表述与事项
-/
def check_df932d460ccb_31 : Rule := ⟨"", [.support, .encourage], .none, "社会组织、个人依托哈达铺红军长征旧址红色文化元素，创作和开发形式多样、特色鲜明的红色文学艺术作品、文化创意产品"⟩
theorem rule_df932d460ccb_31 (e : Evidence) (cs : List Claim) :
    review check_df932d460ccb_31 e cs = .matchesText ↔ applies check_df932d460ccb_31 e cs :=
  matches_iff check_df932d460ccb_31 e cs
example : tests check_df932d460ccb_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
