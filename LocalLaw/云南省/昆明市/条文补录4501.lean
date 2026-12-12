import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二十三条（节选）　市城乡规划主管部门根据国家标准和技术规范，结合本地实际制定城乡规划管理技术规定，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_56aa018d56cd_23 : Rule := ⟨"市城乡规划主管部门根据国家标准和技术规范，结合本地实际制定城乡规划管理技术规定，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_56aa018d56cd_23 (e : Evidence) : review check_56aa018d56cd_23 e = .met ↔ inOrder check_56aa018d56cd_23 e :=
  ordered_iff check_56aa018d56cd_23 e
example : tests check_56aa018d56cd_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第六条（节选）　市、县（市、区）城市供水用水行政主管部门应当按照管理职责范围，依据国民经济和社会发展规划、国土空间总体规划、水资源综合规划，会同发展改革、自然资源规划、住房城乡建设、生态环境等有关行政管理部门共同编制城市供水专项规划，报经本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_bc9b53592022_6 : Rule := ⟨"市、县（市、区）城市供水用水行政主管部门应当按照管理职责范围，依据国民经济和社会发展规划、国土空间总体规划、水资源综合规划，会同发展改革、自然资源规划、住房城乡建设、生态环境等有关行政管理部门共同编制城市供水专项规划，", "报经", "本级人民政府", .approval, .organize, none⟩
theorem rule_bc9b53592022_6 (e : Evidence) : review check_bc9b53592022_6 e = .met ↔ inOrder check_bc9b53592022_6 e :=
  ordered_iff check_bc9b53592022_6 e
example : tests check_bc9b53592022_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第五条（节选）　城市节约用水专业规划由市城市节约用水行政主管部门会同有关部门编制，并纳入水资源综合规划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_07a174633bef_5 : Rule := ⟨"城市节约用水专业规划由市城市节约用水行政主管部门会同有关部门编制，并纳入水资源综合规划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_07a174633bef_5 (e : Evidence) : review check_07a174633bef_5 e = .met ↔ inOrder check_07a174633bef_5 e :=
  ordered_iff check_07a174633bef_5 e
example : tests check_07a174633bef_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第九条（节选）　市节约用水管理机构根据水资源和供水状况、用水需求以及用水定额，组织编制非居民用水单位年度计划用水指标，报市城市节约用水行政主管部门批准后执行。
报批后单项程序核对
-/
def check_07a174633bef_9 : Rule := ⟨"市节约用水管理机构根据水资源和供水状况、用水需求以及用水定额，组织编制非居民用水单位年度计划用水指标，", "报", "市城市节约用水行政主管部门", .approval, .execute, none⟩
theorem rule_07a174633bef_9 (e : Evidence) : review check_07a174633bef_9 e = .met ↔ inOrder check_07a174633bef_9 e :=
  ordered_iff check_07a174633bef_9 e
example : tests check_07a174633bef_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
