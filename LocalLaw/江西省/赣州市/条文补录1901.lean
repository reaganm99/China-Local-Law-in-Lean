import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十四条（节选）　鼓励建立赣南客家围屋民间保护组织，吸引社会力量参与赣南客家围屋的修缮、认领、展示利用、看护巡查、文化创意、志愿服务等保护利用工作。
政策表述与事项
-/
def check_c6344acd3aa4_34 : Rule := ⟨"", [.encourage], .none, "建立赣南客家围屋民间保护组织，吸引社会力量参与赣南客家围屋的修缮、认领、展示利用、看护巡查、文化创意、志愿服务等保护利用工作"⟩
theorem rule_c6344acd3aa4_34 (e : Evidence) (cs : List Claim) :
    review check_c6344acd3aa4_34 e cs = .matchesText ↔ applies check_c6344acd3aa4_34 e cs :=
  matches_iff check_c6344acd3aa4_34 e cs
example : tests check_c6344acd3aa4_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十八条（节选）　鼓励赣南脐橙生产经营者对脐橙鲜果进行分级销售，推行优质优价，提升赣南脐橙市场竞争力。
政策表述与事项
-/
def check_b5b0f644db03_28 : Rule := ⟨"", [.encourage], .none, "赣南脐橙生产经营者对脐橙鲜果进行分级销售，推行优质优价，提升赣南脐橙市场竞争力"⟩
theorem rule_b5b0f644db03_28 (e : Evidence) (cs : List Claim) :
    review check_b5b0f644db03_28 e cs = .matchesText ↔ applies check_b5b0f644db03_28 e cs :=
  matches_iff check_b5b0f644db03_28 e cs
example : tests check_b5b0f644db03_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十四条（节选）　鼓励单位在招考招聘时，同等条件下优先录用、聘用道德模范、身边好人、见义勇为人员、优秀志愿者、无偿献血奉献奖获得者等先进模范人物。
政策表述与事项
-/
def check_f0eecf66679a_34 : Rule := ⟨"", [.encourage], .none, "单位在招考招聘时，同等条件下优先录用、聘用道德模范、身边好人、见义勇为人员、优秀志愿者、无偿献血奉献奖获得者等先进模范人物"⟩
theorem rule_f0eecf66679a_34 (e : Evidence) (cs : List Claim) :
    review check_f0eecf66679a_34 e cs = .matchesText ↔ applies check_f0eecf66679a_34 e cs :=
  matches_iff check_f0eecf66679a_34 e cs
example : tests check_f0eecf66679a_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十二条（节选）　鼓励行业主管部门或者行业协会建立新经济组织、新社会组织和新就业群体矛盾纠纷调解组织，制定调解规则，化解新领域、新行业矛盾纠纷。
政策表述与事项
-/
def check_12aaa2da370d_32 : Rule := ⟨"", [.encourage], .none, "行业主管部门或者行业协会建立新经济组织、新社会组织和新就业群体矛盾纠纷调解组织，制定调解规则，化解新领域、新行业矛盾纠纷"⟩
theorem rule_12aaa2da370d_32 (e : Evidence) (cs : List Claim) :
    review check_12aaa2da370d_32 e cs = .matchesText ↔ applies check_12aaa2da370d_32 e cs :=
  matches_iff check_12aaa2da370d_32 e cs
example : tests check_12aaa2da370d_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第六条（节选）　鼓励行业协会、学会等社会组织开展促进科技创新活动，参与相关规划编制、技术标准制定、科技成果转化、科学普及等活动。
政策表述与事项
-/
def check_ebc53005dcdc_6 : Rule := ⟨"", [.encourage], .none, "行业协会、学会等社会组织开展促进科技创新活动，参与相关规划编制、技术标准制定、科技成果转化、科学普及等活动"⟩
theorem rule_ebc53005dcdc_6 (e : Evidence) (cs : List Claim) :
    review check_ebc53005dcdc_6 e cs = .matchesText ↔ applies check_ebc53005dcdc_6 e cs :=
  matches_iff check_ebc53005dcdc_6 e cs
example : tests check_ebc53005dcdc_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十二条（节选）　支持绿色低碳领域的新材料、新技术、新装备科技攻关，在稀土新材料以及新能源、新型储能、绿色矿山开采、生态环境保护和修复等领域，推进低碳零碳技术的成果转化。
政策表述与事项
-/
def check_ebc53005dcdc_12 : Rule := ⟨"", [.support], .none, "绿色低碳领域的新材料、新技术、新装备科技攻关，在稀土新材料以及新能源、新型储能、绿色矿山开采、生态环境保护和修复等领域，推进低碳零碳技术的成果转化"⟩
theorem rule_ebc53005dcdc_12 (e : Evidence) (cs : List Claim) :
    review check_ebc53005dcdc_12 e cs = .matchesText ↔ applies check_ebc53005dcdc_12 e cs :=
  matches_iff check_ebc53005dcdc_12 e cs
example : tests check_ebc53005dcdc_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十五条（节选）　鼓励探索跨区域科技成果转化合作模式，推动与粤港澳大湾区、京津冀、长三角等地区的科技资源跨区域共享，促进科技成果跨区域转化。
政策表述与事项
-/
def check_ebc53005dcdc_15 : Rule := ⟨"", [.encourage], .none, "探索跨区域科技成果转化合作模式，推动与粤港澳大湾区、京津冀、长三角等地区的科技资源跨区域共享，促进科技成果跨区域转化"⟩
theorem rule_ebc53005dcdc_15 (e : Evidence) (cs : List Claim) :
    review check_ebc53005dcdc_15 e cs = .matchesText ↔ applies check_ebc53005dcdc_15 e cs :=
  matches_iff check_ebc53005dcdc_15 e cs
example : tests check_ebc53005dcdc_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十八条（节选）　鼓励企业开展科技创新活动，促进各类创新要素向企业集聚，推动企业成为科技创新决策、研发投入、组织科研和成果转化的主体，增强企业科技创新能力。
政策表述与事项
-/
def check_ebc53005dcdc_18 : Rule := ⟨"", [.encourage], .none, "企业开展科技创新活动，促进各类创新要素向企业集聚，推动企业成为科技创新决策、研发投入、组织科研和成果转化的主体，增强企业科技创新能力"⟩
theorem rule_ebc53005dcdc_18 (e : Evidence) (cs : List Claim) :
    review check_ebc53005dcdc_18 e cs = .matchesText ↔ applies check_ebc53005dcdc_18 e cs :=
  matches_iff check_ebc53005dcdc_18 e cs
example : tests check_ebc53005dcdc_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十九条（节选）　支持跨区域孵化和在孵企业的自主创新活动，促进专业化发展，为企业创新创业提供服务。
政策表述与事项
-/
def check_ebc53005dcdc_19 : Rule := ⟨"", [.support], .none, "跨区域孵化和在孵企业的自主创新活动，促进专业化发展，为企业创新创业提供服务"⟩
theorem rule_ebc53005dcdc_19 (e : Evidence) (cs : List Claim) :
    review check_ebc53005dcdc_19 e cs = .matchesText ↔ applies check_ebc53005dcdc_19 e cs :=
  matches_iff check_ebc53005dcdc_19 e cs
example : tests check_ebc53005dcdc_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
