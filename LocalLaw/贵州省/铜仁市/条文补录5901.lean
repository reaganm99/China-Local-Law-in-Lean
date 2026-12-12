import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第十一条（节选）　业主大会、业主委员会按照集体讨论、少数服从多数的议事原则，
并列原则分项复核
-/
def check_adebd5adb14a_11 : Rule :=
  ⟨"业主大会、业主委员会", "按照", "集体讨论", "少数服从多数的议事", []⟩
theorem rule_adebd5adb14a_11 (e : Evidence) :
    review check_adebd5adb14a_11 e = .met ↔ confirmed check_adebd5adb14a_11 e :=
  met_iff check_adebd5adb14a_11 e
example : tests check_adebd5adb14a_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文节选
第十七条（节选）　农村饮用水工程是公益性基础设施，按照以水养水、公平负担的原则，
并列原则分项复核
-/
def check_d65ba0f938fb_17 : Rule :=
  ⟨"农村饮用水工程是公益性基础设施，", "按照", "以水养水", "公平负担", []⟩
theorem rule_d65ba0f938fb_17 (e : Evidence) :
    review check_d65ba0f938fb_17 e = .met ↔ confirmed check_d65ba0f938fb_17 e :=
  met_iff check_d65ba0f938fb_17 e
example : tests check_d65ba0f938fb_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第三条（节选）　梵净山保护坚持生态优先、绿色发展、统一管理、共抓保护、科学规划、永续利用的原则。
多项原则分项复核
-/
def check_8ecb6571db9f_3 : Rule :=
  ⟨"梵净山保护", "坚持", "生态优先", "绿色发展", ["统一管理", "共抓保护", "科学规划", "永续利用"]⟩
theorem rule_8ecb6571db9f_3 (e : Evidence) :
    review check_8ecb6571db9f_3 e = .met ↔ confirmed check_8ecb6571db9f_3 e :=
  met_iff check_8ecb6571db9f_3 e
example : tests check_8ecb6571db9f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第三条（节选）　红色遗址遗迹保护工作坚持保护第一、属地管理、依靠群众、传承利用的原则，
多项原则分项复核
-/
def check_810167d00c5b_3 : Rule :=
  ⟨"红色遗址遗迹保护工作", "坚持", "保护第一", "属地管理", ["依靠群众", "传承利用"]⟩
theorem rule_810167d00c5b_3 (e : Evidence) :
    review check_810167d00c5b_3 e = .met ↔ confirmed check_810167d00c5b_3 e :=
  met_iff check_810167d00c5b_3 e
example : tests check_810167d00c5b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
