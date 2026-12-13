import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十一条（节选）　历史建筑核心保护范围和建设控制地带的建设活动参照本条例第二十六条规定执行。
按参照援引核对办理
-/
def check_998ca2410280_31 : Rule :=
  ⟨"历史建筑核心保护范围和建设控制地带的建设活动", "参照", "本条例第二十六条规定", "执行", .analogous⟩
theorem rule_998ca2410280_31 (e : Evidence) :
    review check_998ca2410280_31 e = success check_998ca2410280_31.mode ↔
    e.scope check_998ca2410280_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_998ca2410280_31.authority = .yes ∧ e.version check_998ca2410280_31.authority = .yes ∧
    route check_998ca2410280_31 e = .yes ∧ e.performed check_998ca2410280_31.act = .yes ∧
    e.conformity check_998ca2410280_31.authority check_998ca2410280_31.act = .yes :=
  success_iff check_998ca2410280_31 e
example : tests check_998ca2410280_31 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第二十一条（节选）　公共场所的经营管理单位，参照前款规定进行清扫保洁，防止扬尘。
按参照援引核对办理
-/
def check_c1a3000fc9b2_21 : Rule :=
  ⟨"公共场所的经营管理单位，", "参照", "前款规定", "进行清扫保洁，防止扬尘", .analogous⟩
theorem rule_c1a3000fc9b2_21 (e : Evidence) :
    review check_c1a3000fc9b2_21 e = success check_c1a3000fc9b2_21.mode ↔
    e.scope check_c1a3000fc9b2_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1a3000fc9b2_21.authority = .yes ∧ e.version check_c1a3000fc9b2_21.authority = .yes ∧
    route check_c1a3000fc9b2_21 e = .yes ∧ e.performed check_c1a3000fc9b2_21.act = .yes ∧
    e.conformity check_c1a3000fc9b2_21.authority check_c1a3000fc9b2_21.act = .yes :=
  success_iff check_c1a3000fc9b2_21 e
example : tests check_c1a3000fc9b2_21 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十条（节选）　对大力支持残疾人参赛的单位，由市、区残疾人联合会、文化广电旅游体育部门按照规定进行通报表扬。
按明文援引核对办理
-/
def check_ad368ed28607_30 : Rule :=
  ⟨"对大力支持残疾人参赛的单位，由市、区残疾人联合会、文化广电旅游体育部门", "按照", "规定", "进行通报表扬", .direct⟩
theorem rule_ad368ed28607_30 (e : Evidence) :
    review check_ad368ed28607_30 e = success check_ad368ed28607_30.mode ↔
    e.scope check_ad368ed28607_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad368ed28607_30.authority = .yes ∧ e.version check_ad368ed28607_30.authority = .yes ∧
    route check_ad368ed28607_30 e = .yes ∧ e.performed check_ad368ed28607_30.act = .yes ∧
    e.conformity check_ad368ed28607_30.authority check_ad368ed28607_30.act = .yes :=
  success_iff check_ad368ed28607_30 e
example : tests check_ad368ed28607_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十九条（节选）　本市户籍残疾人依照本条例的规定享受各项优惠待遇。
按明文援引核对办理
-/
def check_ad368ed28607_49 : Rule :=
  ⟨"本市户籍残疾人", "依照", "本条例的规定", "享受各项优惠待遇", .direct⟩
theorem rule_ad368ed28607_49 (e : Evidence) :
    review check_ad368ed28607_49 e = success check_ad368ed28607_49.mode ↔
    e.scope check_ad368ed28607_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad368ed28607_49.authority = .yes ∧ e.version check_ad368ed28607_49.authority = .yes ∧
    route check_ad368ed28607_49 e = .yes ∧ e.performed check_ad368ed28607_49.act = .yes ∧
    e.conformity check_ad368ed28607_49.authority check_ad368ed28607_49.act = .yes :=
  success_iff check_ad368ed28607_49 e
example : tests check_ad368ed28607_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
