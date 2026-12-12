import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化、便利化原则，
多项原则分项复核
-/
def check_17ce3eecf48b_3 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化", "便利化"]⟩
theorem rule_17ce3eecf48b_3 (e : Evidence) :
    review check_17ce3eecf48b_3 e = .met ↔ confirmed check_17ce3eecf48b_3 e :=
  met_iff check_17ce3eecf48b_3 e
example : tests check_17ce3eecf48b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第八条（节选）　各级人民政府按照属地管理、分级负责、条块结合、无缝对接的原则，
多项原则分项复核
-/
def check_3c1549533e0f_8 : Rule :=
  ⟨"各级人民政府", "按照", "属地管理", "分级负责", ["条块结合", "无缝对接"]⟩
theorem rule_3c1549533e0f_8 (e : Evidence) :
    review check_3c1549533e0f_8 e = .met ↔ confirmed check_3c1549533e0f_8 e :=
  met_iff check_3c1549533e0f_8 e
example : tests check_3c1549533e0f_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第三条（节选）　文物工作坚持保护为主、抢救第一、合理利用、加强管理的方针，遵循属地管理、分级负责的原则。
并列原则分项复核
-/
def check_c1b4f83ac9bc_3 : Rule :=
  ⟨"文物工作坚持保护为主、抢救第一、合理利用、加强管理的方针，", "遵循", "属地管理", "分级负责", []⟩
theorem rule_c1b4f83ac9bc_3 (e : Evidence) :
    review check_c1b4f83ac9bc_3 e = .met ↔ confirmed check_c1b4f83ac9bc_3 e :=
  met_iff check_c1b4f83ac9bc_3 e
example : tests check_c1b4f83ac9bc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第三条（节选）　月季产业发展工作应当遵循新发展理念，坚持政府引导、市场主导的原则，
并列原则分项复核
-/
def check_16e515d3cf45_3 : Rule :=
  ⟨"月季产业发展工作应当遵循新发展理念，", "坚持", "政府引导", "市场主导", []⟩
theorem rule_16e515d3cf45_3 (e : Evidence) :
    review check_16e515d3cf45_3 e = .met ↔ confirmed check_16e515d3cf45_3 e :=
  met_iff check_16e515d3cf45_3 e
example : tests check_16e515d3cf45_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第三条（节选）　河湖保护与管理应当坚持中国共产党的领导，全面贯彻习近平生态文明思想，坚持科学规划、综合治理、生态优先、合理利用原则。
多项原则分项复核
-/
def check_3ecf2e2ebba4_3 : Rule :=
  ⟨"河湖保护与管理应当坚持中国共产党的领导，全面贯彻习近平生态文明思想，", "坚持", "科学规划", "综合治理", ["生态优先", "合理利用"]⟩
theorem rule_3ecf2e2ebba4_3 (e : Evidence) :
    review check_3ecf2e2ebba4_3 e = .met ↔ confirmed check_3ecf2e2ebba4_3 e :=
  met_iff check_3ecf2e2ebba4_3 e
example : tests check_3ecf2e2ebba4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持源头治理、规划先行、防治结合、违法担责的原则，
多项原则分项复核
-/
def check_1626f539fee1_20 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "源头治理", "规划先行", ["防治结合", "违法担责"]⟩
theorem rule_1626f539fee1_20 (e : Evidence) :
    review check_1626f539fee1_20 e = .met ↔ confirmed check_1626f539fee1_20 e :=
  met_iff check_1626f539fee1_20 e
example : tests check_1626f539fee1_20 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第四条（节选）　水环境保护坚持科学规划、预防为主、防治结合、分级保护、综合治理的原则，
多项原则分项复核
-/
def check_041fa2996583_4 : Rule :=
  ⟨"水环境保护", "坚持", "科学规划", "预防为主", ["防治结合", "分级保护", "综合治理"]⟩
theorem rule_041fa2996583_4 (e : Evidence) :
    review check_041fa2996583_4 e = .met ↔ confirmed check_041fa2996583_4 e :=
  met_iff check_041fa2996583_4 e
example : tests check_041fa2996583_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
