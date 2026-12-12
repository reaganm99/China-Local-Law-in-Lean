import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第四条（节选）　乡村旅游发展坚持政府引导、科学规划、市场运作、生态优先、因地制宜、融合发展、守正创新的原则。
多项原则分项复核
-/
def check_35e5170346a1_4 : Rule :=
  ⟨"乡村旅游发展", "坚持", "政府引导", "科学规划", ["市场运作", "生态优先", "因地制宜", "融合发展", "守正创新"]⟩
theorem rule_35e5170346a1_4 (e : Evidence) :
    review check_35e5170346a1_4 e = .met ↔ confirmed check_35e5170346a1_4 e :=
  met_iff check_35e5170346a1_4 e
example : tests check_35e5170346a1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第三条（节选）　农村道路交通安全管理坚持政府主导、部门协同、属地管理、分级负责、综合治理、联防联控的原则。
多项原则分项复核
-/
def check_909a72c6ec99_3 : Rule :=
  ⟨"农村道路交通安全管理", "坚持", "政府主导", "部门协同", ["属地管理", "分级负责", "综合治理", "联防联控"]⟩
theorem rule_909a72c6ec99_3 (e : Evidence) :
    review check_909a72c6ec99_3 e = .met ↔ confirmed check_909a72c6ec99_3 e :=
  met_iff check_909a72c6ec99_3 e
example : tests check_909a72c6ec99_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第三条（节选）　反餐饮浪费坚持厉行节约、反对浪费的原则，
并列原则分项复核
-/
def check_771c1fab33d0_3 : Rule :=
  ⟨"反餐饮浪费", "坚持", "厉行节约", "反对浪费", []⟩
theorem rule_771c1fab33d0_3 (e : Evidence) :
    review check_771c1fab33d0_3 e = .met ↔ confirmed check_771c1fab33d0_3 e :=
  met_iff check_771c1fab33d0_3 e
example : tests check_771c1fab33d0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第四条（节选）　城市管理应当坚持以人为本、依法治理、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_3bc1c66bd82d_4 : Rule :=
  ⟨"城市管理应当", "坚持", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_3bc1c66bd82d_4 (e : Evidence) :
    review check_3bc1c66bd82d_4 e = .met ↔ confirmed check_3bc1c66bd82d_4 e :=
  met_iff check_3bc1c66bd82d_4 e
example : tests check_3bc1c66bd82d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第四条（节选）　旅游区管理遵循科学规划、统一管理、严格保护、持续利用的原则。
多项原则分项复核
-/
def check_84e558ed9ea2_4 : Rule :=
  ⟨"旅游区管理", "遵循", "科学规划", "统一管理", ["严格保护", "持续利用"]⟩
theorem rule_84e558ed9ea2_4 (e : Evidence) :
    review check_84e558ed9ea2_4 e = .met ↔ confirmed check_84e558ed9ea2_4 e :=
  met_iff check_84e558ed9ea2_4 e
example : tests check_84e558ed9ea2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第三条（节选）　本市市容和环境卫生管理工作坚持统一领导、分级负责、专业管理、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_0a0afbdea6a5_3 : Rule :=
  ⟨"本市市容和环境卫生管理工作", "坚持", "统一领导", "分级负责", ["专业管理", "公众参与和社会监督"]⟩
theorem rule_0a0afbdea6a5_3 (e : Evidence) :
    review check_0a0afbdea6a5_3 e = .met ↔ confirmed check_0a0afbdea6a5_3 e :=
  met_iff check_0a0afbdea6a5_3 e
example : tests check_0a0afbdea6a5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第四条（节选）　草原生态保护实行科学规划、全面保护、重点建设、合理利用的方针，坚持依法管理、严格保护、加强建设、科学利用的原则。
多项原则分项复核
-/
def check_d2b66277f2e8_4 : Rule :=
  ⟨"草原生态保护实行科学规划、全面保护、重点建设、合理利用的方针，", "坚持", "依法管理", "严格保护", ["加强建设", "科学利用"]⟩
theorem rule_d2b66277f2e8_4 (e : Evidence) :
    review check_d2b66277f2e8_4 e = .met ↔ confirmed check_d2b66277f2e8_4 e :=
  met_iff check_d2b66277f2e8_4 e
example : tests check_d2b66277f2e8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
