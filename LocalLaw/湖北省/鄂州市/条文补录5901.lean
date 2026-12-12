import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第三条（节选）　建筑垃圾管理遵循源头减量、资源化利用、无害化处理、谁产生谁负责的原则，
多项原则分项复核
-/
def check_e953b6735b21_3 : Rule :=
  ⟨"建筑垃圾管理", "遵循", "源头减量", "资源化利用", ["无害化处理", "谁产生谁负责"]⟩
theorem rule_e953b6735b21_3 (e : Evidence) :
    review check_e953b6735b21_3 e = .met ↔ confirmed check_e953b6735b21_3 e :=
  met_iff check_e953b6735b21_3 e
example : tests check_e953b6735b21_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第三条（节选）　扬尘污染防治坚持预防为主、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_07c1cb5ad336_3 : Rule :=
  ⟨"扬尘污染防治", "坚持", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_07c1cb5ad336_3 (e : Evidence) :
    review check_07c1cb5ad336_3 e = .met ↔ confirmed check_07c1cb5ad336_3 e :=
  met_iff check_07c1cb5ad336_3 e
example : tests check_07c1cb5ad336_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第三条（节选）　餐饮服务业油烟污染防治坚持规划先行、预防为主、综合治理、损害担责的原则。
多项原则分项复核
-/
def check_641d34ee6e63_3 : Rule :=
  ⟨"餐饮服务业油烟污染防治", "坚持", "规划先行", "预防为主", ["综合治理", "损害担责"]⟩
theorem rule_641d34ee6e63_3 (e : Evidence) :
    review check_641d34ee6e63_3 e = .met ↔ confirmed check_641d34ee6e63_3 e :=
  met_iff check_641d34ee6e63_3 e
example : tests check_641d34ee6e63_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
