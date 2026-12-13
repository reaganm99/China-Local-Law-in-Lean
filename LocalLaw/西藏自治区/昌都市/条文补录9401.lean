import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十一条（节选）　维修、清理、疏通排水管道、沟渠，维修、更换路灯、电线杆，城市园林绿化作业等产生的废弃物，应当按照规定及时清除。
按明文援引核对办理
-/
def check_aca150766727_31 : Rule :=
  ⟨"维修、清理、疏通排水管道、沟渠，维修、更换路灯、电线杆，城市园林绿化作业等产生的废弃物，应当", "按照", "规定", "及时清除", .direct⟩
theorem rule_aca150766727_31 (e : Evidence) :
    review check_aca150766727_31 e = success check_aca150766727_31.mode ↔
    e.scope check_aca150766727_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aca150766727_31.authority = .yes ∧ e.version check_aca150766727_31.authority = .yes ∧
    route check_aca150766727_31 e = .yes ∧ e.performed check_aca150766727_31.act = .yes ∧
    e.conformity check_aca150766727_31.authority check_aca150766727_31.act = .yes :=
  success_iff check_aca150766727_31 e
example : tests check_aca150766727_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
