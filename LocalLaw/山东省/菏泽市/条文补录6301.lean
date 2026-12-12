import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十六条（节选）　用途变更为居住、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
明示办理依据核对
-/
def check_b2a94ee0afa3_26 : Rule :=
  ⟨"用途变更为居住、公共管理与公共服务用地的，变更前应当", false, "按照规定", "进行土壤污染状况调查", .rules, false⟩
theorem rule_b2a94ee0afa3_26 (e : Evidence) :
    review check_b2a94ee0afa3_26 e = .met ↔ observed check_b2a94ee0afa3_26 e :=
  met_iff check_b2a94ee0afa3_26 e
example : tests check_b2a94ee0afa3_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第十五条（节选）　市、县人民政府有关行业主管部门应当按照各自职责，根据菏泽市城市总体规划或者县城总体规划的要求组织编制专项规划，
明示办理依据核对
-/
def check_9565b474d907_15 : Rule :=
  ⟨"市、县人民政府有关行业主管部门应当", false, "按照各自职责", "根据菏泽市城市总体规划或者县城总体规划的要求组织编制专项规划", .division, false⟩
theorem rule_9565b474d907_15 (e : Evidence) :
    review check_9565b474d907_15 e = .met ↔ observed check_9565b474d907_15 e :=
  met_iff check_9565b474d907_15 e
example : tests check_9565b474d907_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第三十三条（节选）　排放恶臭污染物的排污单位以及垃圾处置场、污水处理厂，应当按照规定设置合理的防护距离，
明示办理依据核对
-/
def check_27cc98f88101_33 : Rule :=
  ⟨"排放恶臭污染物的排污单位以及垃圾处置场、污水处理厂，应当", false, "按照规定", "设置合理的防护距离", .rules, false⟩
theorem rule_27cc98f88101_33 (e : Evidence) :
    review check_27cc98f88101_33 e = .met ↔ observed check_27cc98f88101_33 e :=
  met_iff check_27cc98f88101_33 e
example : tests check_27cc98f88101_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
