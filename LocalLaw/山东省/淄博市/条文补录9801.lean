import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第八条（节选）　土地治理项目生产路、林网、排水沟、桥涵的管护，由项目区乡镇人民政府具体负责。
办理事项与权限核对
-/
def check_214e34e24580_8 : Rule :=
  ⟨"土地治理项目生产路、林网、排水沟、桥涵的管护，", "项目区乡镇人民政府", none, "具体负责", false⟩
theorem rule_214e34e24580_8 (e : Evidence) :
    review check_214e34e24580_8 e = seen check_214e34e24580_8 ↔
    e.scope check_214e34e24580_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_214e34e24580_8.principal = .yes ∧ e.competent check_214e34e24580_8.principal check_214e34e24580_8.act = .yes ∧
    partnerStatus check_214e34e24580_8 e = .yes ∧ e.recorded check_214e34e24580_8.act = .yes :=
  seen_iff check_214e34e24580_8 e
example : tests check_214e34e24580_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第八条（节选）　在国土绿化工作中做出显著成绩的单位和个人,由市、区县人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_4eb250060ce2_8 : Rule :=
  ⟨"在国土绿化工作中做出显著成绩的单位和个人,", "市、区县人民政府", none, "给予表彰和奖励", false⟩
theorem rule_4eb250060ce2_8 (e : Evidence) :
    review check_4eb250060ce2_8 e = seen check_4eb250060ce2_8 ↔
    e.scope check_4eb250060ce2_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4eb250060ce2_8.principal = .yes ∧ e.competent check_4eb250060ce2_8.principal check_4eb250060ce2_8.act = .yes ∧
    partnerStatus check_4eb250060ce2_8 e = .yes ∧ e.recorded check_4eb250060ce2_8.act = .yes :=
  seen_iff check_4eb250060ce2_8 e
example : tests check_4eb250060ce2_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第二十四条（节选）　城市桥梁下方空间利用方案由区县城市管理部门制定。
办理事项与权限核对
-/
def check_a706f4520460_24 : Rule :=
  ⟨"城市桥梁下方空间利用方案", "区县城市管理部门", none, "制定", false⟩
theorem rule_a706f4520460_24 (e : Evidence) :
    review check_a706f4520460_24 e = seen check_a706f4520460_24 ↔
    e.scope check_a706f4520460_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a706f4520460_24.principal = .yes ∧ e.competent check_a706f4520460_24.principal check_a706f4520460_24.act = .yes ∧
    partnerStatus check_a706f4520460_24 e = .yes ∧ e.recorded check_a706f4520460_24.act = .yes :=
  seen_iff check_a706f4520460_24 e
example : tests check_a706f4520460_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第二十八条（节选）　城市公共设施保持整洁，由设施经营管理单位负责。
办理事项与权限核对
-/
def check_1c37f3c31ecf_28 : Rule :=
  ⟨"城市公共设施保持整洁，", "设施经营管理单位", none, "负责", false⟩
theorem rule_1c37f3c31ecf_28 (e : Evidence) :
    review check_1c37f3c31ecf_28 e = seen check_1c37f3c31ecf_28 ↔
    e.scope check_1c37f3c31ecf_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1c37f3c31ecf_28.principal = .yes ∧ e.competent check_1c37f3c31ecf_28.principal check_1c37f3c31ecf_28.act = .yes ∧
    partnerStatus check_1c37f3c31ecf_28 e = .yes ∧ e.recorded check_1c37f3c31ecf_28.act = .yes :=
  seen_iff check_1c37f3c31ecf_28 e
example : tests check_1c37f3c31ecf_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第三十一条（节选）　其中，招标项目属于技术复杂、专业性强或者国家有特殊要求，采取随机抽取方式确定的专家难以保证胜任评标工作的，可以由招标人直接确定评标专家。
可选办理事项与权限核对
-/
def check_c4f65ec0abb4_31 : Rule :=
  ⟨"其中，招标项目属于技术复杂、专业性强或者国家有特殊要求，采取随机抽取方式确定的专家难以保证胜任评标工作的，可以", "招标人", none, "直接确定评标专家", true⟩
theorem rule_c4f65ec0abb4_31 (e : Evidence) :
    review check_c4f65ec0abb4_31 e = seen check_c4f65ec0abb4_31 ↔
    e.scope check_c4f65ec0abb4_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c4f65ec0abb4_31.principal = .yes ∧ e.competent check_c4f65ec0abb4_31.principal check_c4f65ec0abb4_31.act = .yes ∧
    partnerStatus check_c4f65ec0abb4_31 e = .yes ∧ e.recorded check_c4f65ec0abb4_31.act = .yes :=
  seen_iff check_c4f65ec0abb4_31 e
example : tests check_c4f65ec0abb4_31 =
    [.optionUsed, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .optionUsed, .optionUsed, .optionNotUsed, .pending] := by rfl

end LocalLaw.Supplement
