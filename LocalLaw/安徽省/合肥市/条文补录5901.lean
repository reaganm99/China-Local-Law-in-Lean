import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第三条（节选）　住宅小区物业管理活动应当坚持党建引领，按照政府监管、业主自治、属地管理、协商共建、科技支撑的工作原则，
多项原则分项复核
-/
def check_acefd529c497_3 : Rule :=
  ⟨"住宅小区物业管理活动应当坚持党建引领，", "按照", "政府监管", "业主自治", ["属地管理", "协商共建", "科技支撑的工作"]⟩
theorem rule_acefd529c497_3 (e : Evidence) :
    review check_acefd529c497_3 e = .met ↔ confirmed check_acefd529c497_3 e :=
  met_iff check_acefd529c497_3 e
example : tests check_acefd529c497_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十八条（节选）　本市集中供热依法实行特许经营，并遵循公开、公平、公正和公共利益优先的原则。
多项原则分项复核
-/
def check_ee7cbd50941c_18 : Rule :=
  ⟨"本市集中供热依法实行特许经营，并", "遵循", "公开", "公平", ["公正和公共利益优先"]⟩
theorem rule_ee7cbd50941c_18 (e : Evidence) :
    review check_ee7cbd50941c_18 e = .met ↔ confirmed check_ee7cbd50941c_18 e :=
  met_iff check_ee7cbd50941c_18 e
example : tests check_ee7cbd50941c_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十三条（节选）　技术经理人在科技成果转化活动中应当遵守法律、法规，维护国家利益，遵循自愿、互利、公平、诚实信用原则，
多项原则分项复核
-/
def check_efe234ed0d7d_13 : Rule :=
  ⟨"技术经理人在科技成果转化活动中应当遵守法律、法规，维护国家利益，", "遵循", "自愿", "互利", ["公平", "诚实信用"]⟩
theorem rule_efe234ed0d7d_13 (e : Evidence) :
    review check_efe234ed0d7d_13 e = .met ↔ confirmed check_efe234ed0d7d_13 e :=
  met_iff check_efe234ed0d7d_13 e
example : tests check_efe234ed0d7d_13 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三条（节选）　河道管理遵循全面规划、统筹兼顾、保护优先、综合治理、合理利用、讲求效益、服从防洪总体安排的原则。
多项原则分项复核
-/
def check_537a7c9d3a5a_3 : Rule :=
  ⟨"河道管理", "遵循", "全面规划", "统筹兼顾", ["保护优先", "综合治理", "合理利用", "讲求效益", "服从防洪总体安排"]⟩
theorem rule_537a7c9d3a5a_3 (e : Evidence) :
    review check_537a7c9d3a5a_3 e = .met ↔ confirmed check_537a7c9d3a5a_3 e :=
  met_iff check_537a7c9d3a5a_3 e
example : tests check_537a7c9d3a5a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第三条（节选）　环城公园管理坚持科学规划、严格保护、永续利用、服务公众的原则。
多项原则分项复核
-/
def check_f0ff3d26269a_3 : Rule :=
  ⟨"环城公园管理", "坚持", "科学规划", "严格保护", ["永续利用", "服务公众"]⟩
theorem rule_f0ff3d26269a_3 (e : Evidence) :
    review check_f0ff3d26269a_3 e = .met ↔ confirmed check_f0ff3d26269a_3 e :=
  met_iff check_f0ff3d26269a_3 e
example : tests check_f0ff3d26269a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
