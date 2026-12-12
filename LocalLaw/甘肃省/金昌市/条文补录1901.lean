import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第七条（节选）　鼓励采取聘请清洁服务机构、村民个体承包等方式，推进农村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务。
政策表述与事项
-/
def check_5a0cacbf064b_7 : Rule := ⟨"", [.encourage], .none, "采取聘请清洁服务机构、村民个体承包等方式，推进农村生产生活垃圾清扫、收集、转运、处理的专业化、社会化服务"⟩
theorem rule_5a0cacbf064b_7 (e : Evidence) (cs : List Claim) :
    review check_5a0cacbf064b_7 e cs = .matchesText ↔ applies check_5a0cacbf064b_7 e cs :=
  matches_iff check_5a0cacbf064b_7 e cs
example : tests check_5a0cacbf064b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十八条（节选）　鼓励逐步实施农村生活垃圾分类处置，实现无害化、减量化、资源化处理。
政策表述与事项
-/
def check_5a0cacbf064b_18 : Rule := ⟨"", [.encourage], .none, "逐步实施农村生活垃圾分类处置，实现无害化、减量化、资源化处理"⟩
theorem rule_5a0cacbf064b_18 (e : Evidence) (cs : List Claim) :
    review check_5a0cacbf064b_18 e cs = .matchesText ↔ applies check_5a0cacbf064b_18 e cs :=
  matches_iff check_5a0cacbf064b_18 e cs
example : tests check_5a0cacbf064b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十五条（节选）　鼓励和引导村民进行庭院绿化美化。
政策表述与事项
-/
def check_5a0cacbf064b_25 : Rule := ⟨"", [.encourage, .guide], .none, "村民进行庭院绿化美化"⟩
theorem rule_5a0cacbf064b_25 (e : Evidence) (cs : List Claim) :
    review check_5a0cacbf064b_25 e cs = .matchesText ↔ applies check_5a0cacbf064b_25 e cs :=
  matches_iff check_5a0cacbf064b_25 e cs
example : tests check_5a0cacbf064b_25 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第三十条（节选）　鼓励再生资源回收经营者建立再生资源回收利用信息化平台，向社会公众提供预约回收服务以及可回收物目录、回收价格、回收方式等信息。
政策表述与事项
-/
def check_640436e9e365_30 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者建立再生资源回收利用信息化平台，向社会公众提供预约回收服务以及可回收物目录、回收价格、回收方式等信息"⟩
theorem rule_640436e9e365_30 (e : Evidence) (cs : List Claim) :
    review check_640436e9e365_30 e cs = .matchesText ↔ applies check_640436e9e365_30 e cs :=
  matches_iff check_640436e9e365_30 e cs
example : tests check_640436e9e365_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十二条（节选）　鼓励支持全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升文明素养。
政策表述与事项
-/
def check_50a9c0b106b1_22 : Rule := ⟨"", [.encourage, .support], .none, "全社会弘扬中华民族传统美德，开展中华优秀传统文化、红色文化、社会主义先进文化的传播和普及活动，提升文明素养"⟩
theorem rule_50a9c0b106b1_22 (e : Evidence) (cs : List Claim) :
    review check_50a9c0b106b1_22 e cs = .matchesText ↔ applies check_50a9c0b106b1_22 e cs :=
  matches_iff check_50a9c0b106b1_22 e cs
example : tests check_50a9c0b106b1_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十五条（节选）　鼓励支持组织和个人参与志愿服务活动，依法成立志愿服务组织，保障志愿者和志愿服务组织的合法权益，为志愿服务活动提供必要的便利和保障。
政策表述与事项
-/
def check_50a9c0b106b1_25 : Rule := ⟨"", [.encourage, .support], .none, "组织和个人参与志愿服务活动，依法成立志愿服务组织，保障志愿者和志愿服务组织的合法权益，为志愿服务活动提供必要的便利和保障"⟩
theorem rule_50a9c0b106b1_25 (e : Evidence) (cs : List Claim) :
    review check_50a9c0b106b1_25 e cs = .matchesText ↔ applies check_50a9c0b106b1_25 e cs :=
  matches_iff check_50a9c0b106b1_25 e cs
example : tests check_50a9c0b106b1_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第二十八条（节选）　鼓励个人为需要急救的人员拨打急救电话，提供必要帮助。
政策表述与事项
-/
def check_50a9c0b106b1_28 : Rule := ⟨"", [.encourage], .none, "个人为需要急救的人员拨打急救电话，提供必要帮助"⟩
theorem rule_50a9c0b106b1_28 (e : Evidence) (cs : List Claim) :
    review check_50a9c0b106b1_28 e cs = .matchesText ↔ applies check_50a9c0b106b1_28 e cs :=
  matches_iff check_50a9c0b106b1_28 e cs
example : tests check_50a9c0b106b1_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第七条（节选）　鼓励采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，推进智慧社区建设。
政策表述与事项
-/
def check_376494846322_7 : Rule := ⟨"", [.encourage], .none, "采用互联网、物联网等信息化、智能化技术，提升物业服务质量和管理水平，推进智慧社区建设"⟩
theorem rule_376494846322_7 (e : Evidence) (cs : List Claim) :
    review check_376494846322_7 e cs = .matchesText ↔ applies check_376494846322_7 e cs :=
  matches_iff check_376494846322_7 e cs
example : tests check_376494846322_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
