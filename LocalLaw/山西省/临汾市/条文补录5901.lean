import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三条（节选）　农村环境卫生综合治理遵循政府主导、属地管理、村民自治、全面治理、因地制宜、注重实效的原则。
多项原则分项复核
-/
def check_d2161f2e7789_3 : Rule :=
  ⟨"农村环境卫生综合治理", "遵循", "政府主导", "属地管理", ["村民自治", "全面治理", "因地制宜", "注重实效"]⟩
theorem rule_d2161f2e7789_3 (e : Evidence) :
    review check_d2161f2e7789_3 e = .met ↔ confirmed check_d2161f2e7789_3 e :=
  met_iff check_d2161f2e7789_3 e
example : tests check_d2161f2e7789_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第三条（节选）　农村自建房屋质量管理遵循户主负责、属地监管、行业指导、便民利民的原则。
多项原则分项复核
-/
def check_78ea5423b7fe_3 : Rule :=
  ⟨"农村自建房屋质量管理", "遵循", "户主负责", "属地监管", ["行业指导", "便民利民"]⟩
theorem rule_78ea5423b7fe_3 (e : Evidence) :
    review check_78ea5423b7fe_3 e = .met ↔ confirmed check_78ea5423b7fe_3 e :=
  met_iff check_78ea5423b7fe_3 e
example : tests check_78ea5423b7fe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第四条（节选）　建筑垃圾处置遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
多项原则分项复核
-/
def check_c74753939a5b_4 : Rule :=
  ⟨"建筑垃圾处置", "遵循", "减量化", "资源化", ["无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_c74753939a5b_4 (e : Evidence) :
    review check_c74753939a5b_4 e = .met ↔ confirmed check_c74753939a5b_4 e :=
  met_iff check_c74753939a5b_4 e
example : tests check_c74753939a5b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，坚持源头治理、生态优先、规划先行、防治结合、污染担责的原则。
多项原则分项复核
-/
def check_d442be7e0010_3 : Rule :=
  ⟨"大气污染防治，应当以改善大气环境质量为目标，", "坚持", "源头治理", "生态优先", ["规划先行", "防治结合", "污染担责"]⟩
theorem rule_d442be7e0010_3 (e : Evidence) :
    review check_d442be7e0010_3 e = .met ↔ confirmed check_d442be7e0010_3 e :=
  met_iff check_d442be7e0010_3 e
example : tests check_d442be7e0010_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第四条（节选）　文明行为促进工作坚持法治与德治结合，遵循以人为本、共建共享、统筹推进的原则，
多项原则分项复核
-/
def check_f2d790909ac1_4 : Rule :=
  ⟨"文明行为促进工作坚持法治与德治结合，", "遵循", "以人为本", "共建共享", ["统筹推进"]⟩
theorem rule_f2d790909ac1_4 (e : Evidence) :
    review check_f2d790909ac1_4 e = .met ↔ confirmed check_f2d790909ac1_4 e :=
  met_iff check_f2d790909ac1_4 e
example : tests check_f2d790909ac1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四条（节选）　文物建筑消防安全管理，实行预防为主、防消结合的方针，遵循政府属地管理、行业依法监管、单位全面负责和谁主管谁负责、谁所有谁负责、谁使用谁负责的原则。
多项原则分项复核
-/
def check_ba257292c685_4 : Rule :=
  ⟨"文物建筑消防安全管理，实行预防为主、防消结合的方针，", "遵循", "政府属地管理", "行业依法监管", ["单位全面负责和谁主管谁负责", "谁所有谁负责", "谁使用谁负责"]⟩
theorem rule_ba257292c685_4 (e : Evidence) :
    review check_ba257292c685_4 e = .met ↔ confirmed check_ba257292c685_4 e :=
  met_iff check_ba257292c685_4 e
example : tests check_ba257292c685_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
