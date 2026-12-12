import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第三条（节选）　乡村旅游应当贯彻新发展理念，坚持守正创新、提质增效、融合发展，遵循政府引导、市场运作、生态优先、民生为本、全域统筹、错位发展的原则。
多项原则分项复核
-/
def check_3e788260db51_3 : Rule :=
  ⟨"乡村旅游应当贯彻新发展理念，坚持守正创新、提质增效、融合发展，", "遵循", "政府引导", "市场运作", ["生态优先", "民生为本", "全域统筹", "错位发展"]⟩
theorem rule_3e788260db51_3 (e : Evidence) :
    review check_3e788260db51_3 e = .met ↔ confirmed check_3e788260db51_3 e :=
  met_iff check_3e788260db51_3 e
example : tests check_3e788260db51_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第三条（节选）　农贸市场管理应当践行以人民为中心的发展思想，遵循政府引导、市场运作、科学规划、安全有序、融合发展、提升品质的原则。
多项原则分项复核
-/
def check_c6dcdc1f69a7_3 : Rule :=
  ⟨"农贸市场管理应当践行以人民为中心的发展思想，", "遵循", "政府引导", "市场运作", ["科学规划", "安全有序", "融合发展", "提升品质"]⟩
theorem rule_c6dcdc1f69a7_3 (e : Evidence) :
    review check_c6dcdc1f69a7_3 e = .met ↔ confirmed check_c6dcdc1f69a7_3 e :=
  met_iff check_c6dcdc1f69a7_3 e
example : tests check_c6dcdc1f69a7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第四条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会参与，遵循以人为本、统筹推进、奖惩结合的原则。
多项原则分项复核
-/
def check_e82a6e792077_4 : Rule :=
  ⟨"文明行为促进工作应当坚持党委领导、政府实施、社会参与，", "遵循", "以人为本", "统筹推进", ["奖惩结合"]⟩
theorem rule_e82a6e792077_4 (e : Evidence) :
    review check_e82a6e792077_4 e = .met ↔ confirmed check_e82a6e792077_4 e :=
  met_iff check_e82a6e792077_4 e
example : tests check_e82a6e792077_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第四条（节选）　桑基鱼塘系统保护工作应当遵循在发掘中保护、在利用中传承的方针，坚持保护优先、合理利用、活态传承、协调发展、利益共享的原则。
多项原则分项复核
-/
def check_84f01610e703_4 : Rule :=
  ⟨"桑基鱼塘系统保护工作应当遵循在发掘中保护、在利用中传承的方针，", "坚持", "保护优先", "合理利用", ["活态传承", "协调发展", "利益共享"]⟩
theorem rule_84f01610e703_4 (e : Evidence) :
    review check_84f01610e703_4 e = .met ↔ confirmed check_84f01610e703_4 e :=
  met_iff check_84f01610e703_4 e
example : tests check_84f01610e703_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三条（节选）　生态文明典范城市建设应当坚持中国共产党的领导，以习近平生态文明思想为指引，践行绿水青山就是金山银山理念，遵循生态优先、绿色发展、共富优享、多元共治、改革创新、开放引领、数智赋能的原则。
多项原则分项复核
-/
def check_8e345b48dcf6_3 : Rule :=
  ⟨"生态文明典范城市建设应当坚持中国共产党的领导，以习近平生态文明思想为指引，践行绿水青山就是金山银山理念，", "遵循", "生态优先", "绿色发展", ["共富优享", "多元共治", "改革创新", "开放引领", "数智赋能"]⟩
theorem rule_8e345b48dcf6_3 (e : Evidence) :
    review check_8e345b48dcf6_3 e = .met ↔ confirmed check_8e345b48dcf6_3 e :=
  met_iff check_8e345b48dcf6_3 e
example : tests check_8e345b48dcf6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三条（节选）　绿色金融改革创新应当服务国家战略,支持实体经济,坚持绿色导向、标准引领、数字赋能、市场主导、政策激励、监管约束的原则。
多项原则分项复核
-/
def check_27125dec9468_3 : Rule :=
  ⟨"绿色金融改革创新应当服务国家战略,支持实体经济,", "坚持", "绿色导向", "标准引领", ["数字赋能", "市场主导", "政策激励", "监管约束"]⟩
theorem rule_27125dec9468_3 (e : Evidence) :
    review check_27125dec9468_3 e = .met ↔ confirmed check_27125dec9468_3 e :=
  met_iff check_27125dec9468_3 e
example : tests check_27125dec9468_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第三条（节选）　车辆停放管理应当坚持以生态文明典范城市建设为引领，遵循政府主导、社会协同、统筹规划、绿色发展、安全高效、智慧便民的原则。
多项原则分项复核
-/
def check_613df14624c2_3 : Rule :=
  ⟨"车辆停放管理应当坚持以生态文明典范城市建设为引领，", "遵循", "政府主导", "社会协同", ["统筹规划", "绿色发展", "安全高效", "智慧便民"]⟩
theorem rule_613df14624c2_3 (e : Evidence) :
    review check_613df14624c2_3 e = .met ↔ confirmed check_613df14624c2_3 e :=
  met_iff check_613df14624c2_3 e
example : tests check_613df14624c2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
