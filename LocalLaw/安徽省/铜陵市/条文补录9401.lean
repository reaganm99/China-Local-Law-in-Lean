import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《铜陵市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
原文节选
第三十五条（节选）　特种设备安全监督等行政管理部门及其工作人员有玩忽职守、滥用职权、徇私舞弊行为的，依照《中华人民共和国特种设备安全法》等有关法律、法规的规定处理。
按明文援引核对办理
-/
def check_4863eca0bb04_35 : Rule :=
  ⟨"特种设备安全监督等行政管理部门及其工作人员有玩忽职守、滥用职权、徇私舞弊行为的，", "依照", "《中华人民共和国特种设备安全法》等有关法律、法规的规定", "处理", .direct⟩
theorem rule_4863eca0bb04_35 (e : Evidence) :
    review check_4863eca0bb04_35 e = success check_4863eca0bb04_35.mode ↔
    e.scope check_4863eca0bb04_35.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4863eca0bb04_35.authority = .yes ∧ e.version check_4863eca0bb04_35.authority = .yes ∧
    route check_4863eca0bb04_35 e = .yes ∧ e.performed check_4863eca0bb04_35.act = .yes ∧
    e.conformity check_4863eca0bb04_35.authority check_4863eca0bb04_35.act = .yes :=
  success_iff check_4863eca0bb04_35 e
example : tests check_4863eca0bb04_35 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
