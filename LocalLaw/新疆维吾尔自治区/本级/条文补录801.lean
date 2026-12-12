import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第二十七条（节选）　县级以上人民政府民族事务部门负责本区域民族团结进步创建工作的综合协调、调研指导、督促检查、考核奖惩等工作。
直接负责事项
-/
def check_4959a571f2ad_27 : Rule := ⟨.direct, "县级以上人民政府民族事务部门", "本区域民族团结进步创建工作的综合协调、调研指导、督促检查、考核奖惩等工作"⟩
theorem rule_4959a571f2ad_27 (x : Record) :
    assess check_4959a571f2ad_27 x = .missing ↔
      x.inScope check_4959a571f2ad_27.office check_4959a571f2ad_27.matter = .yes ∧
      allocation check_4959a571f2ad_27 x = .yes ∧ x.performed check_4959a571f2ad_27.office check_4959a571f2ad_27.matter = .no :=
  missing_iff _ _
example : tests check_4959a571f2ad_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五条（节选）　县级以上人民政府科学技术主管部门负责本行政区域内科技创新工作的组织管理、统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_a983a44f3999_5 : Rule := ⟨.direct, "县级以上人民政府科学技术主管部门", "本行政区域内科技创新工作的组织管理、统筹协调、服务保障和监督实施"⟩
theorem rule_a983a44f3999_5 (x : Record) :
    assess check_a983a44f3999_5 x = .missing ↔
      x.inScope check_a983a44f3999_5.office check_a983a44f3999_5.matter = .yes ∧
      allocation check_a983a44f3999_5 x = .yes ∧ x.performed check_a983a44f3999_5.office check_a983a44f3999_5.matter = .no :=
  missing_iff _ _
example : tests check_a983a44f3999_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第五条（节选）　自治区通信管理机构负责全区通信设施建设和保护的组织协调及监督管理工作。
直接负责事项
-/
def check_3afcb192b6e7_5 : Rule := ⟨.direct, "自治区通信管理机构", "全区通信设施建设和保护的组织协调及监督管理工作"⟩
theorem rule_3afcb192b6e7_5 (x : Record) :
    assess check_3afcb192b6e7_5 x = .missing ↔
      x.inScope check_3afcb192b6e7_5.office check_3afcb192b6e7_5.matter = .yes ∧
      allocation check_3afcb192b6e7_5 x = .yes ∧ x.performed check_3afcb192b6e7_5.office check_3afcb192b6e7_5.matter = .no :=
  missing_iff _ _
example : tests check_3afcb192b6e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
