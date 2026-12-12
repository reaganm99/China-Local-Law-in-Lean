import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十二条（节选）　鼓励和支持可降解材料企业通过多种方式进行融资，设立产业发展基金，增强发展能力。
政策表述与事项
-/
def check_e23b1d2ad508_12 : Rule := ⟨"", [.encourage, .support], .none, "可降解材料企业通过多种方式进行融资，设立产业发展基金，增强发展能力"⟩
theorem rule_e23b1d2ad508_12 (e : Evidence) (cs : List Claim) :
    review check_e23b1d2ad508_12 e cs = .matchesText ↔ applies check_e23b1d2ad508_12 e cs :=
  matches_iff check_e23b1d2ad508_12 e cs
example : tests check_e23b1d2ad508_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十一条（节选）　鼓励土壤污染重点监管单位因地制宜实施管道化、密闭化改造，重点区域防腐防渗改造以及物料、污水、废气管线架空建设和改造，从源头上消除土壤污染。
政策表述与事项
-/
def check_f521d3dd0251_11 : Rule := ⟨"", [.encourage], .none, "土壤污染重点监管单位因地制宜实施管道化、密闭化改造，重点区域防腐防渗改造以及物料、污水、废气管线架空建设和改造，从源头上消除土壤污染"⟩
theorem rule_f521d3dd0251_11 (e : Evidence) (cs : List Claim) :
    review check_f521d3dd0251_11 e cs = .matchesText ↔ applies check_f521d3dd0251_11 e cs :=
  matches_iff check_f521d3dd0251_11 e cs
example : tests check_f521d3dd0251_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十六条（节选）　鼓励工业园区内企业间分质串联用水，梯级用水，实现再生水高效循环利用。
政策表述与事项
-/
def check_8e3948ef8961_26 : Rule := ⟨"", [.encourage], .none, "工业园区内企业间分质串联用水，梯级用水，实现再生水高效循环利用"⟩
theorem rule_8e3948ef8961_26 (e : Evidence) (cs : List Claim) :
    review check_8e3948ef8961_26 e cs = .matchesText ↔ applies check_8e3948ef8961_26 e cs :=
  matches_iff check_8e3948ef8961_26 e cs
example : tests check_8e3948ef8961_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十九条（节选）　鼓励有条件的地区和单位规划建设雨水集蓄和微咸水综合利用工程，科学开发利用雨水、微咸水资源。
政策表述与资格
-/
def check_8e3948ef8961_29 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区和单位规划建设雨水集蓄和微咸水综合利用工程，科学开发利用雨水、微咸水资源"⟩
theorem rule_8e3948ef8961_29 (e : Evidence) (cs : List Claim) :
    review check_8e3948ef8961_29 e cs = .matchesText ↔ applies check_8e3948ef8961_29 e cs :=
  matches_iff check_8e3948ef8961_29 e cs
example : tests check_8e3948ef8961_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第十一条（节选）　鼓励吸纳社会力量和社会资金参与黄河河道治理，共同实现河畅、堤固、水清、岸绿、景美、人和的水生态环境目标。
政策表述与事项
-/
def check_913cf19ad073_11 : Rule := ⟨"", [.encourage], .none, "吸纳社会力量和社会资金参与黄河河道治理，共同实现河畅、堤固、水清、岸绿、景美、人和的水生态环境目标"⟩
theorem rule_913cf19ad073_11 (e : Evidence) (cs : List Claim) :
    review check_913cf19ad073_11 e cs = .matchesText ↔ applies check_913cf19ad073_11 e cs :=
  matches_iff check_913cf19ad073_11 e cs
example : tests check_913cf19ad073_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
