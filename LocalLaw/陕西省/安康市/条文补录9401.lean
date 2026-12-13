import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十五条（节选）　商业户外广告设施设置人应当按照有关法律、法规和户外广告设置规划的规定，在商业户外广告设施上发布一定比例或者数量的公益广告。
按明文援引核对办理
-/
def check_551502af1f56_15 : Rule :=
  ⟨"商业户外广告设施设置人应当", "按照", "有关法律、法规和户外广告设置规划的规定", "在商业户外广告设施上发布一定比例或者数量的公益广告", .direct⟩
theorem rule_551502af1f56_15 (e : Evidence) :
    review check_551502af1f56_15 e = success check_551502af1f56_15.mode ↔
    e.scope check_551502af1f56_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_551502af1f56_15.authority = .yes ∧ e.version check_551502af1f56_15.authority = .yes ∧
    route check_551502af1f56_15 e = .yes ∧ e.performed check_551502af1f56_15.act = .yes ∧
    e.conformity check_551502af1f56_15.authority check_551502af1f56_15.act = .yes :=
  success_iff check_551502af1f56_15 e
example : tests check_551502af1f56_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十一条（节选）　除此之外，其他类型物业的停车服务费实行市场调节价，收费标准由业主与物业服务人按照物业服务区域停车服务收费有关法规、政策规定，在停车服务合同中约定。
按明文援引核对办理
-/
def check_653562bb8a03_71 : Rule :=
  ⟨"除此之外，其他类型物业的停车服务费实行市场调节价，收费标准由业主与物业服务人", "按照", "物业服务区域停车服务收费有关法规、政策规定", "在停车服务合同中约定", .direct⟩
theorem rule_653562bb8a03_71 (e : Evidence) :
    review check_653562bb8a03_71 e = success check_653562bb8a03_71.mode ↔
    e.scope check_653562bb8a03_71.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_653562bb8a03_71.authority = .yes ∧ e.version check_653562bb8a03_71.authority = .yes ∧
    route check_653562bb8a03_71 e = .yes ∧ e.performed check_653562bb8a03_71.act = .yes ∧
    e.conformity check_653562bb8a03_71.authority check_653562bb8a03_71.act = .yes :=
  success_iff check_653562bb8a03_71 e
example : tests check_653562bb8a03_71 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
