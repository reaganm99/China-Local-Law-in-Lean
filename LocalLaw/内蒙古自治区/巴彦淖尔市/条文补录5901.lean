import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第三条（节选）　农田灌溉用水管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循节水优先、科学用水、量水而行、统筹规划、因地制宜、高效利用的原则，
多项原则分项复核
-/
def check_9230279037de_3 : Rule :=
  ⟨"农田灌溉用水管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，", "遵循", "节水优先", "科学用水", ["量水而行", "统筹规划", "因地制宜", "高效利用"]⟩
theorem rule_9230279037de_3 (e : Evidence) :
    review check_9230279037de_3 e = .met ↔ confirmed check_9230279037de_3 e :=
  met_iff check_9230279037de_3 e
example : tests check_9230279037de_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第三条（节选）　城市客运交通管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循统筹兼顾、服务群众、安全可靠、便捷高效、经济适用、绿色低碳的原则。
多项原则分项复核
-/
def check_b15b544c0e05_3 : Rule :=
  ⟨"城市客运交通管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "统筹兼顾", "服务群众", ["安全可靠", "便捷高效", "经济适用", "绿色低碳"]⟩
theorem rule_b15b544c0e05_3 (e : Evidence) :
    review check_b15b544c0e05_3 e = .met ↔ confirmed check_b15b544c0e05_3 e :=
  met_iff check_b15b544c0e05_3 e
example : tests check_b15b544c0e05_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三条（节选）　饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，遵循科学规划、预防为主、生态优先、系统治理、严格监督、确保安全的原则，
多项原则分项复核
-/
def check_53f7e8d3f7b3_3 : Rule :=
  ⟨"饮用水水源保护坚持中国共产党的领导，贯彻习近平生态文明思想，以铸牢中华民族共同体意识为主线，", "遵循", "科学规划", "预防为主", ["生态优先", "系统治理", "严格监督", "确保安全"]⟩
theorem rule_53f7e8d3f7b3_3 (e : Evidence) :
    review check_53f7e8d3f7b3_3 e = .met ↔ confirmed check_53f7e8d3f7b3_3 e :=
  met_iff check_53f7e8d3f7b3_3 e
example : tests check_53f7e8d3f7b3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
