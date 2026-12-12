import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三条（节选）　人才发展促进工作应当坚持中国共产党的全面领导，遵循服务发展大局、突出市场导向、体现分类施策的原则，
多项原则分项复核
-/
def check_f33efc3ecf96_3 : Rule :=
  ⟨"人才发展促进工作应当坚持中国共产党的全面领导，", "遵循", "服务发展大局", "突出市场导向", ["体现分类施策"]⟩
theorem rule_f33efc3ecf96_3 (e : Evidence) :
    review check_f33efc3ecf96_3 e = .met ↔ confirmed check_f33efc3ecf96_3 e :=
  met_iff check_f33efc3ecf96_3 e
example : tests check_f33efc3ecf96_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第四条（节选）　恐龙地质遗迹保护遵循统筹规划、保护为主、科研优先、合理利用的原则。
多项原则分项复核
-/
def check_ba3344b437b2_4 : Rule :=
  ⟨"恐龙地质遗迹保护", "遵循", "统筹规划", "保护为主", ["科研优先", "合理利用"]⟩
theorem rule_ba3344b437b2_4 (e : Evidence) :
    review check_ba3344b437b2_4 e = .met ↔ confirmed check_ba3344b437b2_4 e :=
  met_iff check_ba3344b437b2_4 e
example : tests check_ba3344b437b2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第四条（节选）　革命旧址的保护，应当遵循保护为主、科学规划、分类管理、合理利用的原则，
多项原则分项复核
-/
def check_3639ae57cd04_4 : Rule :=
  ⟨"革命旧址的保护，应当", "遵循", "保护为主", "科学规划", ["分类管理", "合理利用"]⟩
theorem rule_3639ae57cd04_4 (e : Evidence) :
    review check_3639ae57cd04_4 e = .met ↔ confirmed check_3639ae57cd04_4 e :=
  met_iff check_3639ae57cd04_4 e
example : tests check_3639ae57cd04_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
