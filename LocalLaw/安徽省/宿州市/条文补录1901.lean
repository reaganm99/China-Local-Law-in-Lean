import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十九条（节选）　鼓励公园管理单位、志愿服务组织开展选聘市民园长、特邀管理员等活动，组织志愿者参与公园管理与服务。
政策表述与事项
-/
def check_ad63e44c3c02_19 : Rule := ⟨"", [.encourage], .none, "公园管理单位、志愿服务组织开展选聘市民园长、特邀管理员等活动，组织志愿者参与公园管理与服务"⟩
theorem rule_ad63e44c3c02_19 (e : Evidence) (cs : List Claim) :
    review check_ad63e44c3c02_19 e cs = .matchesText ↔ applies check_ad63e44c3c02_19 e cs :=
  matches_iff check_ad63e44c3c02_19 e cs
example : tests check_ad63e44c3c02_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第三十二条（节选）　鼓励建立公园综合管理服务数字平台，逐步实现信息公开和动态监管，提高公园管理和服务质量。
政策表述与事项
-/
def check_ad63e44c3c02_32 : Rule := ⟨"", [.encourage], .none, "建立公园综合管理服务数字平台，逐步实现信息公开和动态监管，提高公园管理和服务质量"⟩
theorem rule_ad63e44c3c02_32 (e : Evidence) (cs : List Claim) :
    review check_ad63e44c3c02_32 e cs = .matchesText ↔ applies check_ad63e44c3c02_32 e cs :=
  matches_iff check_ad63e44c3c02_32 e cs
example : tests check_ad63e44c3c02_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第七条（节选）　鼓励、支持垃圾处理的科技创新，促进垃圾减量化、资源化、无害化先进技术、工艺的研究开发与转化应用，提高垃圾再利用和资源化的科技水平。
政策表述与事项
-/
def check_224267fe70b0_7 : Rule := ⟨"", [.encourage, .support], .none, "垃圾处理的科技创新，促进垃圾减量化、资源化、无害化先进技术、工艺的研究开发与转化应用，提高垃圾再利用和资源化的科技水平"⟩
theorem rule_224267fe70b0_7 (e : Evidence) (cs : List Claim) :
    review check_224267fe70b0_7 e cs = .matchesText ↔ applies check_224267fe70b0_7 e cs :=
  matches_iff check_224267fe70b0_7 e cs
example : tests check_224267fe70b0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第五条（节选）　鼓励单位和个人以投资、捐资、认建、认养等形式，参与城镇绿化的建设和养护。
政策表述与事项
-/
def check_1f22c159645e_5 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认建、认养等形式，参与城镇绿化的建设和养护"⟩
theorem rule_1f22c159645e_5 (e : Evidence) (cs : List Claim) :
    review check_1f22c159645e_5 e cs = .matchesText ↔ applies check_1f22c159645e_5 e cs :=
  matches_iff check_1f22c159645e_5 e cs
example : tests check_1f22c159645e_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十七条（节选）　鼓励通过政府与社会资本合作方式，推进公共设施市场化建设运营。
政策表述与方式
-/
def check_14f988fc7124_27 : Rule := ⟨"", [.encourage], .method "通过政府与社会资本合作方式", "推进公共设施市场化建设运营"⟩
theorem rule_14f988fc7124_27 (e : Evidence) (cs : List Claim) :
    review check_14f988fc7124_27 e cs = .matchesText ↔ applies check_14f988fc7124_27 e cs :=
  matches_iff check_14f988fc7124_27 e cs
example : tests check_14f988fc7124_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第三十条（节选）　倡导志愿者组织参与市容治理，在环境、卫生等领域开展志愿服务活动。
政策表述与事项
-/
def check_14f988fc7124_30 : Rule := ⟨"", [.advocate], .none, "志愿者组织参与市容治理，在环境、卫生等领域开展志愿服务活动"⟩
theorem rule_14f988fc7124_30 (e : Evidence) (cs : List Claim) :
    review check_14f988fc7124_30 e cs = .matchesText ↔ applies check_14f988fc7124_30 e cs :=
  matches_iff check_14f988fc7124_30 e cs
example : tests check_14f988fc7124_30 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三十九条（节选）　鼓励有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动。
政策表述与事项
-/
def check_194f2de6a466_39 : Rule := ⟨"", [.encourage], .none, "有关部门和单位利用区域淮海战役红色资源组建淮海战役红色教育联盟，开展党史学习教育、爱国主义教育、理想信念教育，进行现场教学、红色寻访、社会实践等活动"⟩
theorem rule_194f2de6a466_39 (e : Evidence) (cs : List Claim) :
    review check_194f2de6a466_39 e cs = .matchesText ↔ applies check_194f2de6a466_39 e cs :=
  matches_iff check_194f2de6a466_39 e cs
example : tests check_194f2de6a466_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第二十条（节选）　鼓励和支持砀山酥梨生产经营企业、农民专业合作社、农业社会化服务组织、家庭农场、种植户等建立紧密型利益联结机制，推进砀山酥梨产业化经营。
政策表述与事项
-/
def check_e0b3d5aa808d_20 : Rule := ⟨"", [.encourage, .support], .none, "砀山酥梨生产经营企业、农民专业合作社、农业社会化服务组织、家庭农场、种植户等建立紧密型利益联结机制，推进砀山酥梨产业化经营"⟩
theorem rule_e0b3d5aa808d_20 (e : Evidence) (cs : List Claim) :
    review check_e0b3d5aa808d_20 e cs = .matchesText ↔ applies check_e0b3d5aa808d_20 e cs :=
  matches_iff check_e0b3d5aa808d_20 e cs
example : tests check_e0b3d5aa808d_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第九条（节选）　鼓励和支持符离集烧鸡生产经营主体研发生产绿色健康产品，小型化、方便化的休闲类产品，以及其他符合市场需求的烧鸡衍生品和文化创意产品等。
政策表述与事项
-/
def check_0f1cb2e3f6ed_9 : Rule := ⟨"", [.encourage, .support], .none, "符离集烧鸡生产经营主体研发生产绿色健康产品，小型化、方便化的休闲类产品，以及其他符合市场需求的烧鸡衍生品和文化创意产品等"⟩
theorem rule_0f1cb2e3f6ed_9 (e : Evidence) (cs : List Claim) :
    review check_0f1cb2e3f6ed_9 e cs = .matchesText ↔ applies check_0f1cb2e3f6ed_9 e cs :=
  matches_iff check_0f1cb2e3f6ed_9 e cs
example : tests check_0f1cb2e3f6ed_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
