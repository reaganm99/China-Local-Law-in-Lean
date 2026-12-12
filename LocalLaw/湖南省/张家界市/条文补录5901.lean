import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十二条（节选）　编制和实施全域旅游发展规划，应当遵循严格保护、统一规划、整体布局、优化利用原则，
多项原则分项复核
-/
def check_3511dabcf897_12 : Rule :=
  ⟨"编制和实施全域旅游发展规划，应当", "遵循", "严格保护", "统一规划", ["整体布局", "优化利用"]⟩
theorem rule_3511dabcf897_12 (e : Evidence) :
    review check_3511dabcf897_12 e = .met ↔ confirmed check_3511dabcf897_12 e :=
  met_iff check_3511dabcf897_12 e
example : tests check_3511dabcf897_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第四条（节选）　城乡建筑风貌管理应当传承历史文化，遵循科学规划、保护优先、安全适用、突出特色的原则。
多项原则分项复核
-/
def check_bad13381ab3a_4 : Rule :=
  ⟨"城乡建筑风貌管理应当传承历史文化，", "遵循", "科学规划", "保护优先", ["安全适用", "突出特色"]⟩
theorem rule_bad13381ab3a_4 (e : Evidence) :
    review check_bad13381ab3a_4 e = .met ↔ confirmed check_bad13381ab3a_4 e :=
  met_iff check_bad13381ab3a_4 e
example : tests check_bad13381ab3a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第四条（节选）　扬尘污染防治遵循谁管辖谁负责、谁审批谁监管、谁污染谁治理的原则，
多项原则分项复核
-/
def check_9cc4ad6b4b80_4 : Rule :=
  ⟨"扬尘污染防治", "遵循", "谁管辖谁负责", "谁审批谁监管", ["谁污染谁治理"]⟩
theorem rule_9cc4ad6b4b80_4 (e : Evidence) :
    review check_9cc4ad6b4b80_4 e = .met ↔ confirmed check_9cc4ad6b4b80_4 e :=
  met_iff check_9cc4ad6b4b80_4 e
example : tests check_9cc4ad6b4b80_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第三条（节选）　文明行为促进坚持党委领导、政府主导、社会协同的原则，
多项原则分项复核
-/
def check_6ec67b33b8f9_3 : Rule :=
  ⟨"文明行为促进", "坚持", "党委领导", "政府主导", ["社会协同"]⟩
theorem rule_6ec67b33b8f9_3 (e : Evidence) :
    review check_6ec67b33b8f9_3 e = .met ↔ confirmed check_6ec67b33b8f9_3 e :=
  met_iff check_6ec67b33b8f9_3 e
example : tests check_6ec67b33b8f9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第三条（节选）　机动车停车坚持统筹规划、规范管理、共享利用、属地管理的原则。
多项原则分项复核
-/
def check_ccf69c6c2aaf_3 : Rule :=
  ⟨"机动车停车", "坚持", "统筹规划", "规范管理", ["共享利用", "属地管理"]⟩
theorem rule_ccf69c6c2aaf_3 (e : Evidence) :
    review check_ccf69c6c2aaf_3 e = .met ↔ confirmed check_ccf69c6c2aaf_3 e :=
  met_iff check_ccf69c6c2aaf_3 e
example : tests check_ccf69c6c2aaf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
