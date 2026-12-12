import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第七条（节选）　鼓励和支持村（居）民委员会、农村集体经济组织及其依法设立或者参与设立的公司、农民专业合作社等组织、吸纳村（居）民通过以工代赈、投工投劳等方式，参与农村人居环境治理项目和管护工作。
政策表述与事项
-/
def check_2d4b794c1475_7 : Rule := ⟨"", [.encourage, .support], .none, "村（居）民委员会、农村集体经济组织及其依法设立或者参与设立的公司、农民专业合作社等组织、吸纳村（居）民通过以工代赈、投工投劳等方式，参与农村人居环境治理项目和管护工作"⟩
theorem rule_2d4b794c1475_7 (e : Evidence) (cs : List Claim) :
    review check_2d4b794c1475_7 e cs = .matchesText ↔ applies check_2d4b794c1475_7 e cs :=
  matches_iff check_2d4b794c1475_7 e cs
example : tests check_2d4b794c1475_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十四条（节选）　鼓励有条件的村庄建设乡风民俗展示馆、乡村博物馆、村史馆等基层文化阵地，践行社会主义核心价值观，丰富农村文化生活，培育文明乡风、良好家风、淳朴民风。
政策表述与资格
-/
def check_2d4b794c1475_34 : Rule := ⟨"", [.encourage], .qualification "有条件的", "村庄建设乡风民俗展示馆、乡村博物馆、村史馆等基层文化阵地，践行社会主义核心价值观，丰富农村文化生活，培育文明乡风、良好家风、淳朴民风"⟩
theorem rule_2d4b794c1475_34 (e : Evidence) (cs : List Claim) :
    review check_2d4b794c1475_34 e cs = .matchesText ↔ applies check_2d4b794c1475_34 e cs :=
  matches_iff check_2d4b794c1475_34 e cs
example : tests check_2d4b794c1475_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第七条（节选）　鼓励单位和个人以捐资、认养、志愿服务等方式，参与城镇绿化建设和养护。
政策表述与事项
-/
def check_841d63c6c2e1_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以捐资、认养、志愿服务等方式，参与城镇绿化建设和养护"⟩
theorem rule_841d63c6c2e1_7 (e : Evidence) (cs : List Claim) :
    review check_841d63c6c2e1_7 e cs = .matchesText ↔ applies check_841d63c6c2e1_7 e cs :=
  matches_iff check_841d63c6c2e1_7 e cs
example : tests check_841d63c6c2e1_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第六条（节选）　鼓励、引导社会力量依法参与泉域水资源保护和合理开发利用。
政策表述与事项
-/
def check_aa6ea792ce09_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量依法参与泉域水资源保护和合理开发利用"⟩
theorem rule_aa6ea792ce09_6 (e : Evidence) (cs : List Claim) :
    review check_aa6ea792ce09_6 e cs = .matchesText ↔ applies check_aa6ea792ce09_6 e cs :=
  matches_iff check_aa6ea792ce09_6 e cs
example : tests check_aa6ea792ce09_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二十三条（节选）　鼓励、支持村（居）民从事具有当地特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用等活动，促进名城原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_6b0a80e7f27c_23 : Rule := ⟨"", [.encourage, .support], .none, "村（居）民从事具有当地特色的传统手工业、特色产品的生产经营和非物质文化遗产传承利用等活动，促进名城原有形态、生活方式的延续传承"⟩
theorem rule_6b0a80e7f27c_23 (e : Evidence) (cs : List Claim) :
    review check_6b0a80e7f27c_23 e cs = .matchesText ↔ applies check_6b0a80e7f27c_23 e cs :=
  matches_iff check_6b0a80e7f27c_23 e cs
example : tests check_6b0a80e7f27c_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十条（节选）　鼓励、支持单位和个人以资助、捐赠、志愿服务等方式参与革命遗址的保护，开展革命遗址保护公益事业。
政策表述与事项
-/
def check_5db6512e4cd0_10 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人以资助、捐赠、志愿服务等方式参与革命遗址的保护，开展革命遗址保护公益事业"⟩
theorem rule_5db6512e4cd0_10 (e : Evidence) (cs : List Claim) :
    review check_5db6512e4cd0_10 e cs = .matchesText ↔ applies check_5db6512e4cd0_10 e cs :=
  matches_iff check_5db6512e4cd0_10 e cs
example : tests check_5db6512e4cd0_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
