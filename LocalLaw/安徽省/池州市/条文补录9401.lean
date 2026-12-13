import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第四十一条（节选）　街道办事处涉及农村村民住房建设管理的，参照本条例对乡镇人民政府的规定执行。
按参照援引核对办理
-/
def check_ae117bee136b_41 : Rule :=
  ⟨"街道办事处涉及农村村民住房建设管理的，", "参照", "本条例对乡镇人民政府的规定", "执行", .analogous⟩
theorem rule_ae117bee136b_41 (e : Evidence) :
    review check_ae117bee136b_41 e = success check_ae117bee136b_41.mode ↔
    e.scope check_ae117bee136b_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ae117bee136b_41.authority = .yes ∧ e.version check_ae117bee136b_41.authority = .yes ∧
    route check_ae117bee136b_41 e = .yes ∧ e.performed check_ae117bee136b_41.act = .yes ∧
    e.conformity check_ae117bee136b_41.authority check_ae117bee136b_41.act = .yes :=
  success_iff check_ae117bee136b_41 e
example : tests check_ae117bee136b_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第二十一条（节选）　市和县、区人民政府及其有关部门、乡镇人民政府、街道办事处的工作人员，在爱国卫生工作中有失职失责行为的，按照规定予以追责和问责。
按明文援引核对办理
-/
def check_1d40e6196a55_21 : Rule :=
  ⟨"市和县、区人民政府及其有关部门、乡镇人民政府、街道办事处的工作人员，在爱国卫生工作中有失职失责行为的，", "按照", "规定", "予以追责和问责", .direct⟩
theorem rule_1d40e6196a55_21 (e : Evidence) :
    review check_1d40e6196a55_21 e = success check_1d40e6196a55_21.mode ↔
    e.scope check_1d40e6196a55_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_1d40e6196a55_21.authority = .yes ∧ e.version check_1d40e6196a55_21.authority = .yes ∧
    route check_1d40e6196a55_21 e = .yes ∧ e.performed check_1d40e6196a55_21.act = .yes ∧
    e.conformity check_1d40e6196a55_21.authority check_1d40e6196a55_21.act = .yes :=
  success_iff check_1d40e6196a55_21 e
example : tests check_1d40e6196a55_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
