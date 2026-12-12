import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第三条（节选）　房屋使用安全管理遵循属地管理、城乡统筹、预防为主、防治结合、确保安全的原则。
多项原则分项复核
-/
def check_07aa9b60418a_3 : Rule :=
  ⟨"房屋使用安全管理", "遵循", "属地管理", "城乡统筹", ["预防为主", "防治结合", "确保安全"]⟩
theorem rule_07aa9b60418a_3 (e : Evidence) :
    review check_07aa9b60418a_3 e = .met ↔ confirmed check_07aa9b60418a_3 e :=
  met_iff check_07aa9b60418a_3 e
example : tests check_07aa9b60418a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第三条（节选）　本市发展数字经济遵循创新驱动、数据赋能、开放融合、政府引导、市场主导、系统协调、安全有序的原则。
多项原则分项复核
-/
def check_2e22afbcfe0a_3 : Rule :=
  ⟨"本市发展数字经济", "遵循", "创新驱动", "数据赋能", ["开放融合", "政府引导", "市场主导", "系统协调", "安全有序"]⟩
theorem rule_2e22afbcfe0a_3 (e : Evidence) :
    review check_2e22afbcfe0a_3 e = .met ↔ confirmed check_2e22afbcfe0a_3 e :=
  met_iff check_2e22afbcfe0a_3 e
example : tests check_2e22afbcfe0a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第三条（节选）　文明行为促进工作实行法治与德治相结合，坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_b4325cb4e769_3 : Rule :=
  ⟨"文明行为促进工作实行法治与德治相结合，", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_b4325cb4e769_3 (e : Evidence) :
    review check_b4325cb4e769_3 e = .met ↔ confirmed check_b4325cb4e769_3 e :=
  met_iff check_b4325cb4e769_3 e
example : tests check_b4325cb4e769_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三条（节选）　海上交通安全工作遵循以人为本、安全第一、预防为主、便利通行、综合治理的原则，
多项原则分项复核
-/
def check_f8f28f0c95a6_3 : Rule :=
  ⟨"海上交通安全工作", "遵循", "以人为本", "安全第一", ["预防为主", "便利通行", "综合治理"]⟩
theorem rule_f8f28f0c95a6_3 (e : Evidence) :
    review check_f8f28f0c95a6_3 e = .met ↔ confirmed check_f8f28f0c95a6_3 e :=
  met_iff check_f8f28f0c95a6_3 e
example : tests check_f8f28f0c95a6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三条（节选）　节约用水工作应当坚持中国共产党的领导，遵循统筹规划、综合施策、总量控制、因地制宜、分类指导、高效利用的原则，
多项原则分项复核
-/
def check_6401d47f0ce9_3 : Rule :=
  ⟨"节约用水工作应当坚持中国共产党的领导，", "遵循", "统筹规划", "综合施策", ["总量控制", "因地制宜", "分类指导", "高效利用"]⟩
theorem rule_6401d47f0ce9_3 (e : Evidence) :
    review check_6401d47f0ce9_3 e = .met ↔ confirmed check_6401d47f0ce9_3 e :=
  met_iff check_6401d47f0ce9_3 e
example : tests check_6401d47f0ce9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
