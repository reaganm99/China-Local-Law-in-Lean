import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十一条（节选）　鼓励道路工程的建设单位在满足使用功能、保障工程质量的前提下，优先选用建筑垃圾综合利用产品作为筑路材料。
政策表述与事项
-/
def check_331d1c6e4aec_31 : Rule := ⟨"", [.encourage], .none, "道路工程的建设单位在满足使用功能、保障工程质量的前提下，优先选用建筑垃圾综合利用产品作为筑路材料"⟩
theorem rule_331d1c6e4aec_31 (e : Evidence) (cs : List Claim) :
    review check_331d1c6e4aec_31 e cs = .matchesText ↔ applies check_331d1c6e4aec_31 e cs :=
  matches_iff check_331d1c6e4aec_31 e cs
example : tests check_331d1c6e4aec_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十条（节选）　倡导鼓励全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升公民文明素养。
政策表述与事项
-/
def check_59343dd7948c_20 : Rule := ⟨"", [.advocate, .encourage], .none, "全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升公民文明素养"⟩
theorem rule_59343dd7948c_20 (e : Evidence) (cs : List Claim) :
    review check_59343dd7948c_20 e cs = .matchesText ↔ applies check_59343dd7948c_20 e cs :=
  matches_iff check_59343dd7948c_20 e cs
example : tests check_59343dd7948c_20 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十三条（节选）　倡导鼓励开展全民阅读。
政策表述与事项
-/
def check_59343dd7948c_23 : Rule := ⟨"", [.advocate, .encourage], .none, "开展全民阅读"⟩
theorem rule_59343dd7948c_23 (e : Evidence) (cs : List Claim) :
    review check_59343dd7948c_23 e cs = .matchesText ↔ applies check_59343dd7948c_23 e cs :=
  matches_iff check_59343dd7948c_23 e cs
example : tests check_59343dd7948c_23 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十四条（节选）　倡导鼓励单位和个人弘扬拥军优属优良传统，尊崇英雄烈士，尊重、关爱军人及其家属。
政策表述与事项
-/
def check_59343dd7948c_24 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人弘扬拥军优属优良传统，尊崇英雄烈士，尊重、关爱军人及其家属"⟩
theorem rule_59343dd7948c_24 (e : Evidence) (cs : List Claim) :
    review check_59343dd7948c_24 e cs = .matchesText ↔ applies check_59343dd7948c_24 e cs :=
  matches_iff check_59343dd7948c_24 e cs
example : tests check_59343dd7948c_24 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十五条（节选）　鼓励见义勇为，依法保护见义勇为人员。
政策表述与事项
-/
def check_59343dd7948c_25 : Rule := ⟨"", [.encourage], .none, "见义勇为，依法保护见义勇为人员"⟩
theorem rule_59343dd7948c_25 (e : Evidence) (cs : List Claim) :
    review check_59343dd7948c_25 e cs = .matchesText ↔ applies check_59343dd7948c_25 e cs :=
  matches_iff check_59343dd7948c_25 e cs
example : tests check_59343dd7948c_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十六条（节选）　倡导鼓励单位和个人积极参与和开展文明城市、文明单位、文明村镇、文明校园、文明家庭等创建活动和志愿服务。
政策表述与事项
-/
def check_59343dd7948c_26 : Rule := ⟨"", [.advocate, .encourage], .none, "单位和个人积极参与和开展文明城市、文明单位、文明村镇、文明校园、文明家庭等创建活动和志愿服务"⟩
theorem rule_59343dd7948c_26 (e : Evidence) (cs : List Claim) :
    review check_59343dd7948c_26 e cs = .matchesText ↔ applies check_59343dd7948c_26 e cs :=
  matches_iff check_59343dd7948c_26 e cs
example : tests check_59343dd7948c_26 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
