import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十四条（节选）　鼓励养老服务机构按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务。
政策表述与事项
-/
def check_a71f237d9f2d_14 : Rule := ⟨"", [.encourage], .none, "养老服务机构按照养老机构服务内容和标准，在失能老年人家中设置家庭照护床位，提供规范化、专业化养老服务"⟩
theorem rule_a71f237d9f2d_14 (e : Evidence) (cs : List Claim) :
    review check_a71f237d9f2d_14 e cs = .matchesText ↔ applies check_a71f237d9f2d_14 e cs :=
  matches_iff check_a71f237d9f2d_14 e cs
example : tests check_a71f237d9f2d_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第十九条（节选）　鼓励社会力量兴办多层次、多类型养老机构，为老年人提供多样化服务。
政策表述与事项
-/
def check_a71f237d9f2d_19 : Rule := ⟨"", [.encourage], .none, "社会力量兴办多层次、多类型养老机构，为老年人提供多样化服务"⟩
theorem rule_a71f237d9f2d_19 (e : Evidence) (cs : List Claim) :
    review check_a71f237d9f2d_19 e cs = .matchesText ↔ applies check_a71f237d9f2d_19 e cs :=
  matches_iff check_a71f237d9f2d_19 e cs
example : tests check_a71f237d9f2d_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第二十九条（节选）　支持符合条件的医疗机构设立养老服务机构，开展康复和护理医疗服务。
政策表述与资格
-/
def check_a71f237d9f2d_29 : Rule := ⟨"", [.support], .qualification "符合条件的", "医疗机构设立养老服务机构，开展康复和护理医疗服务"⟩
theorem rule_a71f237d9f2d_29 (e : Evidence) (cs : List Claim) :
    review check_a71f237d9f2d_29 e cs = .matchesText ↔ applies check_a71f237d9f2d_29 e cs :=
  matches_iff check_a71f237d9f2d_29 e cs
example : tests check_a71f237d9f2d_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第三十五条（节选）　鼓励保险机构积极参与有关养老保障体系建设，推广适老商业保险产品。
政策表述与事项
-/
def check_a71f237d9f2d_35 : Rule := ⟨"", [.encourage], .none, "保险机构积极参与有关养老保障体系建设，推广适老商业保险产品"⟩
theorem rule_a71f237d9f2d_35 (e : Evidence) (cs : List Claim) :
    review check_a71f237d9f2d_35 e cs = .matchesText ↔ applies check_a71f237d9f2d_35 e cs :=
  matches_iff check_a71f237d9f2d_35 e cs
example : tests check_a71f237d9f2d_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第八条（节选）　鼓励单位、个人和其他组织依法建立和顺古镇保护基金，用于和顺古镇保护和管理工作。
政策表述与事项
-/
def check_28c0b26859f3_8 : Rule := ⟨"", [.encourage], .none, "单位、个人和其他组织依法建立和顺古镇保护基金，用于和顺古镇保护和管理工作"⟩
theorem rule_28c0b26859f3_8 (e : Evidence) (cs : List Claim) :
    review check_28c0b26859f3_8 e cs = .matchesText ↔ applies check_28c0b26859f3_8 e cs :=
  matches_iff check_28c0b26859f3_8 e cs
example : tests check_28c0b26859f3_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十五条（节选）　鼓励单位和个人积极发展茶叶、核桃等绿色生态产业，连片种植水稻、莲藕、油菜等农作物和绿色景观植物，提升产业效益，塑造田园景观。
政策表述与事项
-/
def check_d7ca7bd1ef78_15 : Rule := ⟨"", [.encourage], .none, "单位和个人积极发展茶叶、核桃等绿色生态产业，连片种植水稻、莲藕、油菜等农作物和绿色景观植物，提升产业效益，塑造田园景观"⟩
theorem rule_d7ca7bd1ef78_15 (e : Evidence) (cs : List Claim) :
    review check_d7ca7bd1ef78_15 e cs = .matchesText ↔ applies check_d7ca7bd1ef78_15 e cs :=
  matches_iff check_d7ca7bd1ef78_15 e cs
example : tests check_d7ca7bd1ef78_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
