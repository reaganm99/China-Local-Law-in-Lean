import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第二十六条（节选）　鼓励有条件的专用停车场在满足本单位或者居住区停车需求的前提下，有偿向社会开放。
政策表述与资格
-/
def check_eda5b6702c72_26 : Rule := ⟨"", [.encourage], .qualification "有条件的", "专用停车场在满足本单位或者居住区停车需求的前提下，有偿向社会开放"⟩
theorem rule_eda5b6702c72_26 (e : Evidence) (cs : List Claim) :
    review check_eda5b6702c72_26 e cs = .matchesText ↔ applies check_eda5b6702c72_26 e cs :=
  matches_iff check_eda5b6702c72_26 e cs
example : tests check_eda5b6702c72_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第八条（节选）　鼓励农村公路养护推行绿色低碳公路养护模式，应用新技术、新材料、新工艺、新设备，推广低成本、高效率、标准化、易操作的养护技术。
政策表述与事项
-/
def check_755d4a1cd18f_8 : Rule := ⟨"", [.encourage], .none, "农村公路养护推行绿色低碳公路养护模式，应用新技术、新材料、新工艺、新设备，推广低成本、高效率、标准化、易操作的养护技术"⟩
theorem rule_755d4a1cd18f_8 (e : Evidence) (cs : List Claim) :
    review check_755d4a1cd18f_8 e cs = .matchesText ↔ applies check_755d4a1cd18f_8 e cs :=
  matches_iff check_755d4a1cd18f_8 e cs
example : tests check_755d4a1cd18f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《孝感市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a216a585445d59
原文节选
第十二条（节选）　鼓励通过政府购买服务、设置公益性岗位等方式逐步建立相对稳定的群众性养护队伍，优先吸纳就业困难人员。
政策表述与事项
-/
def check_755d4a1cd18f_12 : Rule := ⟨"", [.encourage], .none, "通过政府购买服务、设置公益性岗位等方式逐步建立相对稳定的群众性养护队伍，优先吸纳就业困难人员"⟩
theorem rule_755d4a1cd18f_12 (e : Evidence) (cs : List Claim) :
    review check_755d4a1cd18f_12 e cs = .matchesText ↔ applies check_755d4a1cd18f_12 e cs :=
  matches_iff check_755d4a1cd18f_12 e cs
example : tests check_755d4a1cd18f_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二十五条（节选）　鼓励社会资本依法有序参与既有住宅加装电梯，建立投资主体多元的加装电梯工作模式。
政策表述与事项
-/
def check_20238084f8b0_25 : Rule := ⟨"", [.encourage], .none, "社会资本依法有序参与既有住宅加装电梯，建立投资主体多元的加装电梯工作模式"⟩
theorem rule_20238084f8b0_25 (e : Evidence) (cs : List Claim) :
    review check_20238084f8b0_25 e cs = .matchesText ↔ applies check_20238084f8b0_25 e cs :=
  matches_iff check_20238084f8b0_25 e cs
example : tests check_20238084f8b0_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第六条（节选）　鼓励和支持单位、个人参与孝感麻糖米酒保护和发展工作，对做出突出贡献的给予褒扬激励。
政策表述与事项
-/
def check_7a7881f19f3e_6 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人参与孝感麻糖米酒保护和发展工作，对做出突出贡献的给予褒扬激励"⟩
theorem rule_7a7881f19f3e_6 (e : Evidence) (cs : List Claim) :
    review check_7a7881f19f3e_6 e cs = .matchesText ↔ applies check_7a7881f19f3e_6 e cs :=
  matches_iff check_7a7881f19f3e_6 e cs
example : tests check_7a7881f19f3e_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
