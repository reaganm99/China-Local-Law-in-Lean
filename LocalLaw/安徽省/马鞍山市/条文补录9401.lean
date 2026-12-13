import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第十九条（节选）　鼓励和支持非政府投资的重大工程项目参照本条例规定进行健康影响评估。
按参照援引核对办理
-/
def check_7ec458a6a509_19 : Rule :=
  ⟨"鼓励和支持非政府投资的重大工程项目", "参照", "本条例规定", "进行健康影响评估", .analogous⟩
theorem rule_7ec458a6a509_19 (e : Evidence) :
    review check_7ec458a6a509_19 e = success check_7ec458a6a509_19.mode ↔
    e.scope check_7ec458a6a509_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7ec458a6a509_19.authority = .yes ∧ e.version check_7ec458a6a509_19.authority = .yes ∧
    route check_7ec458a6a509_19 e = .yes ∧ e.performed check_7ec458a6a509_19.act = .yes ∧
    e.conformity check_7ec458a6a509_19.authority check_7ec458a6a509_19.act = .yes :=
  success_iff check_7ec458a6a509_19 e
example : tests check_7ec458a6a509_19 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十条（节选）　出租车驾驶员应当文明待客、规范服务，保持车辆干净整洁，上下客时有序停靠，按照规定出具相应车费票据。
按明文援引核对办理
-/
def check_7a374cbff06e_20 : Rule :=
  ⟨"出租车驾驶员应当文明待客、规范服务，保持车辆干净整洁，上下客时有序停靠，", "按照", "规定", "出具相应车费票据", .direct⟩
theorem rule_7a374cbff06e_20 (e : Evidence) :
    review check_7a374cbff06e_20 e = success check_7a374cbff06e_20.mode ↔
    e.scope check_7a374cbff06e_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7a374cbff06e_20.authority = .yes ∧ e.version check_7a374cbff06e_20.authority = .yes ∧
    route check_7a374cbff06e_20 e = .yes ∧ e.performed check_7a374cbff06e_20.act = .yes ∧
    e.conformity check_7a374cbff06e_20.authority check_7a374cbff06e_20.act = .yes :=
  success_iff check_7a374cbff06e_20 e
example : tests check_7a374cbff06e_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十一条（节选）　传承人的认定程序，参照本条例关于代表性项目评审程序的规定执行。
按参照援引核对办理
-/
def check_db93bfc20414_11 : Rule :=
  ⟨"传承人的认定程序，", "参照", "本条例关于代表性项目评审程序的规定", "执行", .analogous⟩
theorem rule_db93bfc20414_11 (e : Evidence) :
    review check_db93bfc20414_11 e = success check_db93bfc20414_11.mode ↔
    e.scope check_db93bfc20414_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_db93bfc20414_11.authority = .yes ∧ e.version check_db93bfc20414_11.authority = .yes ∧
    route check_db93bfc20414_11 e = .yes ∧ e.performed check_db93bfc20414_11.act = .yes ∧
    e.conformity check_db93bfc20414_11.authority check_db93bfc20414_11.act = .yes :=
  success_iff check_db93bfc20414_11 e
example : tests check_db93bfc20414_11 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
