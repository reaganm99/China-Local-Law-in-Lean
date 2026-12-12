import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三条（节选）　优化营商环境工作应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_3c6a2eefc720_3 : Rule :=
  ⟨"优化营商环境工作应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_3c6a2eefc720_3 (e : Evidence) :
    review check_3c6a2eefc720_3 e = .met ↔ confirmed check_3c6a2eefc720_3 e :=
  met_iff check_3c6a2eefc720_3 e
example : tests check_3c6a2eefc720_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第三条（节选）　城市绿化坚持保护生态、统一规划、因地制宜、建管结合的原则。
多项原则分项复核
-/
def check_a46551985046_3 : Rule :=
  ⟨"城市绿化", "坚持", "保护生态", "统一规划", ["因地制宜", "建管结合"]⟩
theorem rule_a46551985046_3 (e : Evidence) :
    review check_a46551985046_3 e = .met ↔ confirmed check_a46551985046_3 e :=
  met_iff check_a46551985046_3 e
example : tests check_a46551985046_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第三条（节选）　生活垃圾管理工作遵循城乡一体、科学规划、综合利用的原则，
多项原则分项复核
-/
def check_3e9bab3be2d2_3 : Rule :=
  ⟨"生活垃圾管理工作", "遵循", "城乡一体", "科学规划", ["综合利用"]⟩
theorem rule_3e9bab3be2d2_3 (e : Evidence) :
    review check_3e9bab3be2d2_3 e = .met ↔ confirmed check_3e9bab3be2d2_3 e :=
  met_iff check_3e9bab3be2d2_3 e
example : tests check_3e9bab3be2d2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第三条（节选）　饮用水水源保护坚持科学规划、预防为主、保护优先、综合治理、保障安全的原则。
多项原则分项复核
-/
def check_52420e97313a_3 : Rule :=
  ⟨"饮用水水源保护", "坚持", "科学规划", "预防为主", ["保护优先", "综合治理", "保障安全"]⟩
theorem rule_52420e97313a_3 (e : Evidence) :
    review check_52420e97313a_3 e = .met ↔ confirmed check_52420e97313a_3 e :=
  met_iff check_52420e97313a_3 e
example : tests check_52420e97313a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
