import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第八条（节选）　支持市场主体依法成立行业组织，加强行业自律建设，促进行业规范、健康发展，探索建立行业创新机制。
政策表述与事项
-/
def check_b7eb3b047e78_8 : Rule := ⟨"", [.support], .none, "市场主体依法成立行业组织，加强行业自律建设，促进行业规范、健康发展，探索建立行业创新机制"⟩
theorem rule_b7eb3b047e78_8 (e : Evidence) (cs : List Claim) :
    review check_b7eb3b047e78_8 e cs = .matchesText ↔ applies check_b7eb3b047e78_8 e cs :=
  matches_iff check_b7eb3b047e78_8 e cs
example : tests check_b7eb3b047e78_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十七条（节选）　鼓励个人汇聚其来源于多个途径的个人信息数据，通过授权使用等方式参与数据创新应用，发挥个人信息数据的价值。
政策表述与事项
-/
def check_b7eb3b047e78_17 : Rule := ⟨"", [.encourage], .none, "个人汇聚其来源于多个途径的个人信息数据，通过授权使用等方式参与数据创新应用，发挥个人信息数据的价值"⟩
theorem rule_b7eb3b047e78_17 (e : Evidence) (cs : List Claim) :
    review check_b7eb3b047e78_17 e cs = .matchesText ↔ applies check_b7eb3b047e78_17 e cs :=
  matches_iff check_b7eb3b047e78_17 e cs
example : tests check_b7eb3b047e78_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第二十三条（节选）　鼓励自然人、法人和非法人组织参与数据要素市场建设，依法依规采取开放、合作、交易等方式流通使用数据。
政策表述与事项
-/
def check_b7eb3b047e78_23 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织参与数据要素市场建设，依法依规采取开放、合作、交易等方式流通使用数据"⟩
theorem rule_b7eb3b047e78_23 (e : Evidence) (cs : List Claim) :
    review check_b7eb3b047e78_23 e cs = .matchesText ↔ applies check_b7eb3b047e78_23 e cs :=
  matches_iff check_b7eb3b047e78_23 e cs
example : tests check_b7eb3b047e78_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第四十三条（节选）　鼓励自然人、法人和非法人组织建立重要系统和核心数据的灾备机制，定期开展数据恢复性测试。
政策表述与事项
-/
def check_b7eb3b047e78_43 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织建立重要系统和核心数据的灾备机制，定期开展数据恢复性测试"⟩
theorem rule_b7eb3b047e78_43 (e : Evidence) (cs : List Claim) :
    review check_b7eb3b047e78_43 e cs = .matchesText ↔ applies check_b7eb3b047e78_43 e cs :=
  matches_iff check_b7eb3b047e78_43 e cs
example : tests check_b7eb3b047e78_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十七条（节选）　鼓励专用停车场在满足本单位或者组织、本住宅小区业主停车需求的前提下，向公众全天或者时段性开放，提供停车服务。
政策表述与事项
-/
def check_ca3aba27e2bb_37 : Rule := ⟨"", [.encourage], .none, "专用停车场在满足本单位或者组织、本住宅小区业主停车需求的前提下，向公众全天或者时段性开放，提供停车服务"⟩
theorem rule_ca3aba27e2bb_37 (e : Evidence) (cs : List Claim) :
    review check_ca3aba27e2bb_37 e cs = .matchesText ↔ applies check_ca3aba27e2bb_37 e cs :=
  matches_iff check_ca3aba27e2bb_37 e cs
example : tests check_ca3aba27e2bb_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十七条（节选）　鼓励公益慈善组织、社会工作服务机构、企业事业单位、志愿服务组织等社会力量通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务等方式，开展助残公益活动。
政策表述与事项
-/
def check_4df25df5a7c3_27 : Rule := ⟨"", [.encourage], .none, "公益慈善组织、社会工作服务机构、企业事业单位、志愿服务组织等社会力量通过捐赠、设立帮扶项目、创办服务机构、提供志愿服务等方式，开展助残公益活动"⟩
theorem rule_4df25df5a7c3_27 (e : Evidence) (cs : List Claim) :
    review check_4df25df5a7c3_27 e cs = .matchesText ↔ applies check_4df25df5a7c3_27 e cs :=
  matches_iff check_4df25df5a7c3_27 e cs
example : tests check_4df25df5a7c3_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
