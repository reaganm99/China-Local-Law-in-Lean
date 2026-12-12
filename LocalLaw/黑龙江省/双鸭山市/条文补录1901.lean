import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第十九条（节选）　鼓励和支持公民以合法、适当、安全的方式见义勇为。
政策表述与事项
-/
def check_bfd708fa97c9_19 : Rule := ⟨"", [.encourage, .support], .none, "公民以合法、适当、安全的方式见义勇为"⟩
theorem rule_bfd708fa97c9_19 (e : Evidence) (cs : List Claim) :
    review check_bfd708fa97c9_19 e cs = .matchesText ↔ applies check_bfd708fa97c9_19 e cs :=
  matches_iff check_bfd708fa97c9_19 e cs
example : tests check_bfd708fa97c9_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第二十四条（节选）　鼓励和支持设立爱心服务点，为环卫工人和其他户外工作人员提供饮用水、餐食加热、遮风避寒等便利服务。
政策表述与事项
-/
def check_bfd708fa97c9_24 : Rule := ⟨"", [.encourage, .support], .none, "设立爱心服务点，为环卫工人和其他户外工作人员提供饮用水、餐食加热、遮风避寒等便利服务"⟩
theorem rule_bfd708fa97c9_24 (e : Evidence) (cs : List Claim) :
    review check_bfd708fa97c9_24 e cs = .matchesText ↔ applies check_bfd708fa97c9_24 e cs :=
  matches_iff check_bfd708fa97c9_24 e cs
example : tests check_bfd708fa97c9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十条（节选）　鼓励煤矿在井下进行毛煤预排矸或建设井下智能分选系统，将煤矸石直接在井下用于充填采空区，减少提升能耗和无效运输。
政策表述与事项
-/
def check_b9de4df9ca9e_20 : Rule := ⟨"", [.encourage], .none, "煤矿在井下进行毛煤预排矸或建设井下智能分选系统，将煤矸石直接在井下用于充填采空区，减少提升能耗和无效运输"⟩
theorem rule_b9de4df9ca9e_20 (e : Evidence) (cs : List Claim) :
    review check_b9de4df9ca9e_20 e cs = .matchesText ↔ applies check_b9de4df9ca9e_20 e cs :=
  matches_iff check_b9de4df9ca9e_20 e cs
example : tests check_b9de4df9ca9e_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十一条（节选）　鼓励和支持煤矸石产生、利用、处置单位加大对煤矸石综合利用技术的研发投入，提升技术创新能力。
政策表述与事项
-/
def check_b9de4df9ca9e_21 : Rule := ⟨"", [.encourage, .support], .none, "煤矸石产生、利用、处置单位加大对煤矸石综合利用技术的研发投入，提升技术创新能力"⟩
theorem rule_b9de4df9ca9e_21 (e : Evidence) (cs : List Claim) :
    review check_b9de4df9ca9e_21 e cs = .matchesText ↔ applies check_b9de4df9ca9e_21 e cs :=
  matches_iff check_b9de4df9ca9e_21 e cs
example : tests check_b9de4df9ca9e_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十二条（节选）　鼓励和支持社会力量参与煤矸石污染环境防治和综合利用工作，并按照国家和省有关规定给予政策扶持。
政策表述与事项
-/
def check_b9de4df9ca9e_22 : Rule := ⟨"", [.encourage, .support], .none, "社会力量参与煤矸石污染环境防治和综合利用工作，并按照国家和省有关规定给予政策扶持"⟩
theorem rule_b9de4df9ca9e_22 (e : Evidence) (cs : List Claim) :
    review check_b9de4df9ca9e_22 e cs = .matchesText ↔ applies check_b9de4df9ca9e_22 e cs :=
  matches_iff check_b9de4df9ca9e_22 e cs
example : tests check_b9de4df9ca9e_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十一条（节选）　鼓励和支持代表性传承人通过师徒传承、家族传承、企业培养、学校培训等方式，培养赫哲族鱼皮技艺人才。
政策表述与事项
-/
def check_deaf38dfb11d_11 : Rule := ⟨"", [.encourage, .support], .none, "代表性传承人通过师徒传承、家族传承、企业培养、学校培训等方式，培养赫哲族鱼皮技艺人才"⟩
theorem rule_deaf38dfb11d_11 (e : Evidence) (cs : List Claim) :
    review check_deaf38dfb11d_11 e cs = .matchesText ↔ applies check_deaf38dfb11d_11 e cs :=
  matches_iff check_deaf38dfb11d_11 e cs
example : tests check_deaf38dfb11d_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十二条（节选）　支持广播、电视、网络、报刊等媒体通过图文视频展示、展播赫哲族鱼皮技艺，提升传播力和影响力。
政策表述与事项
-/
def check_deaf38dfb11d_12 : Rule := ⟨"", [.support], .none, "广播、电视、网络、报刊等媒体通过图文视频展示、展播赫哲族鱼皮技艺，提升传播力和影响力"⟩
theorem rule_deaf38dfb11d_12 (e : Evidence) (cs : List Claim) :
    review check_deaf38dfb11d_12 e cs = .matchesText ↔ applies check_deaf38dfb11d_12 e cs :=
  matches_iff check_deaf38dfb11d_12 e cs
example : tests check_deaf38dfb11d_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十四条（节选）　支持个人和组织在保持赫哲族传统工艺流程和核心技艺的前提下，运用先进适用技术，加快技术改进，提高赫哲族鱼皮技艺制品质量和工作效率。
政策表述与事项
-/
def check_deaf38dfb11d_14 : Rule := ⟨"", [.support], .none, "个人和组织在保持赫哲族传统工艺流程和核心技艺的前提下，运用先进适用技术，加快技术改进，提高赫哲族鱼皮技艺制品质量和工作效率"⟩
theorem rule_deaf38dfb11d_14 (e : Evidence) (cs : List Claim) :
    review check_deaf38dfb11d_14 e cs = .matchesText ↔ applies check_deaf38dfb11d_14 e cs :=
  matches_iff check_deaf38dfb11d_14 e cs
example : tests check_deaf38dfb11d_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第十六条（节选）　鼓励支持个人和组织以兴办实体、投资入股等方式，合理利用赫哲族鱼皮技艺资源，开发具有地方特色、民族特色和市场潜力的文化创意产品，推动赫哲族鱼皮技艺与旅游业融合发展。
政策表述与事项
-/
def check_deaf38dfb11d_16 : Rule := ⟨"", [.encourage, .support], .none, "个人和组织以兴办实体、投资入股等方式，合理利用赫哲族鱼皮技艺资源，开发具有地方特色、民族特色和市场潜力的文化创意产品，推动赫哲族鱼皮技艺与旅游业融合发展"⟩
theorem rule_deaf38dfb11d_16 (e : Evidence) (cs : List Claim) :
    review check_deaf38dfb11d_16 e cs = .matchesText ↔ applies check_deaf38dfb11d_16 e cs :=
  matches_iff check_deaf38dfb11d_16 e cs
example : tests check_deaf38dfb11d_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
