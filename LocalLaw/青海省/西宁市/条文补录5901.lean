import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十八条（节选）　承包方用于南北山绿化的苗木，由南北山绿化主管部门纳入计划，按照因地制宜、适地适树的原则，
并列原则分项复核
-/
def check_313ea1f1c963_18 : Rule :=
  ⟨"承包方用于南北山绿化的苗木，由南北山绿化主管部门纳入计划，", "按照", "因地制宜", "适地适树", []⟩
theorem rule_313ea1f1c963_18 (e : Evidence) :
    review check_313ea1f1c963_18 e = .met ↔ confirmed check_313ea1f1c963_18 e :=
  met_iff check_313ea1f1c963_18 e
example : tests check_313ea1f1c963_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三条（节选）　城市供水用水坚持统一规划、计划用水、节约用水、安全卫生的原则，
多项原则分项复核
-/
def check_a9b90ffd6e59_3 : Rule :=
  ⟨"城市供水用水", "坚持", "统一规划", "计划用水", ["节约用水", "安全卫生"]⟩
theorem rule_a9b90ffd6e59_3 (e : Evidence) :
    review check_a9b90ffd6e59_3 e = .met ↔ confirmed check_a9b90ffd6e59_3 e :=
  met_iff check_a9b90ffd6e59_3 e
example : tests check_a9b90ffd6e59_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第四条（节选）　技术交易当事人在技术交易活动中应当遵守法律法规，遵循自愿、互利、公平、诚实信用的原则。
多项原则分项复核
-/
def check_c66e1fa99fdb_4 : Rule :=
  ⟨"技术交易当事人在技术交易活动中应当遵守法律法规，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_c66e1fa99fdb_4 (e : Evidence) :
    review check_c66e1fa99fdb_4 e = .met ↔ confirmed check_c66e1fa99fdb_4 e :=
  met_iff check_c66e1fa99fdb_4 e
example : tests check_c66e1fa99fdb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第三条（节选）　节约用水工作坚持统筹规划、合理配置、总量控制、节水优先、高效利用、因地制宜、分类指导的原则。
多项原则分项复核
-/
def check_10aa276102e6_3 : Rule :=
  ⟨"节约用水工作", "坚持", "统筹规划", "合理配置", ["总量控制", "节水优先", "高效利用", "因地制宜", "分类指导"]⟩
theorem rule_10aa276102e6_3 (e : Evidence) :
    review check_10aa276102e6_3 e = .met ↔ confirmed check_10aa276102e6_3 e :=
  met_iff check_10aa276102e6_3 e
example : tests check_10aa276102e6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
