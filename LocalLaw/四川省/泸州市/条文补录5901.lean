import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三条（节选）　历史风貌建筑保护工作，应当坚持党委领导、政府负责、人大监督和社会参与的工作机制，遵循统一规划、科学管理、有效保护和合理利用的原则。
多项原则分项复核
-/
def check_05671ee0ffd9_3 : Rule :=
  ⟨"历史风貌建筑保护工作，应当坚持党委领导、政府负责、人大监督和社会参与的工作机制，", "遵循", "统一规划", "科学管理", ["有效保护和合理利用"]⟩
theorem rule_05671ee0ffd9_3 (e : Evidence) :
    review check_05671ee0ffd9_3 e = .met ↔ confirmed check_05671ee0ffd9_3 e :=
  met_iff check_05671ee0ffd9_3 e
example : tests check_05671ee0ffd9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第四条（节选）　红色资源保护传承必须坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_4236045c0ac9_4 : Rule :=
  ⟨"红色资源保护传承必须坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["分类保护", "分级管理", "合理利用", "强化教育", "永续传承"]⟩
theorem rule_4236045c0ac9_4 (e : Evidence) :
    review check_4236045c0ac9_4 e = .met ↔ confirmed check_4236045c0ac9_4 e :=
  met_iff check_4236045c0ac9_4 e
example : tests check_4236045c0ac9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第四条（节选）　违法建设治理遵循属地管理、分级负责、预防为主、依法治理的原则。
多项原则分项复核
-/
def check_c33ddbb2cd12_4 : Rule :=
  ⟨"违法建设治理", "遵循", "属地管理", "分级负责", ["预防为主", "依法治理"]⟩
theorem rule_c33ddbb2cd12_4 (e : Evidence) :
    review check_c33ddbb2cd12_4 e = .met ↔ confirmed check_c33ddbb2cd12_4 e :=
  met_iff check_c33ddbb2cd12_4 e
example : tests check_c33ddbb2cd12_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
