import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三条（节选）　优化营商环境，应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_d487ee24f5d7_3 : Rule :=
  ⟨"优化营商环境，应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_d487ee24f5d7_3 (e : Evidence) :
    review check_d487ee24f5d7_3 e = .met ↔ confirmed check_d487ee24f5d7_3 e :=
  met_iff check_d487ee24f5d7_3 e
example : tests check_d487ee24f5d7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第四条（节选）　城市管理应当坚持城市内涵式发展，遵循以人为本、绿色发展、集约高效、依法治理、统筹协调的原则。
多项原则分项复核
-/
def check_4cba56d63f79_4 : Rule :=
  ⟨"城市管理应当坚持城市内涵式发展，", "遵循", "以人为本", "绿色发展", ["集约高效", "依法治理", "统筹协调"]⟩
theorem rule_4cba56d63f79_4 (e : Evidence) :
    review check_4cba56d63f79_4 e = .met ↔ confirmed check_4cba56d63f79_4 e :=
  met_iff check_4cba56d63f79_4 e
example : tests check_4cba56d63f79_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第四条（节选）　建筑垃圾处理实行减量化、资源化、无害化和谁产生、谁承担处理责任的原则，
多项原则分项复核
-/
def check_d62f32ccbf35_4 : Rule :=
  ⟨"建筑垃圾处理", "实行", "减量化", "资源化", ["无害化和谁产生", "谁承担处理责任"]⟩
theorem rule_d62f32ccbf35_4 (e : Evidence) :
    review check_d62f32ccbf35_4 e = .met ↔ confirmed check_d62f32ccbf35_4 e :=
  met_iff check_d62f32ccbf35_4 e
example : tests check_d62f32ccbf35_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第三条（节选）　爱国卫生工作坚持以人民健康为中心，坚持党委领导、政府主导、部门协作、属地管理、社会动员、预防为主、群防群治的原则。
多项原则分项复核
-/
def check_89b5bd1e1f8d_3 : Rule :=
  ⟨"爱国卫生工作坚持以人民健康为中心，", "坚持", "党委领导", "政府主导", ["部门协作", "属地管理", "社会动员", "预防为主", "群防群治"]⟩
theorem rule_89b5bd1e1f8d_3 (e : Evidence) :
    review check_89b5bd1e1f8d_3 e = .met ↔ confirmed check_89b5bd1e1f8d_3 e :=
  met_iff check_89b5bd1e1f8d_3 e
example : tests check_89b5bd1e1f8d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
