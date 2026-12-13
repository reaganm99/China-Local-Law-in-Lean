import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第四十二条（节选）　益阳高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会按照市人民政府的规定在本区域内履行扬尘污染防治职责。
按明文援引核对办理
-/
def check_729396205fcc_42 : Rule :=
  ⟨"益阳高新技术产业开发区管理委员会、大通湖区管理委员会、湖南长株潭城市群两型社会示范区益阳东部新区管理委员会", "按照", "市人民政府的规定", "在本区域内履行扬尘污染防治职责", .direct⟩
theorem rule_729396205fcc_42 (e : Evidence) :
    review check_729396205fcc_42 e = success check_729396205fcc_42.mode ↔
    e.scope check_729396205fcc_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_729396205fcc_42.authority = .yes ∧ e.version check_729396205fcc_42.authority = .yes ∧
    route check_729396205fcc_42 e = .yes ∧ e.performed check_729396205fcc_42.act = .yes ∧
    e.conformity check_729396205fcc_42.authority check_729396205fcc_42.act = .yes :=
  success_iff check_729396205fcc_42 e
example : tests check_729396205fcc_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十五条（节选）　畜禽养殖场、养殖小区的污染防治设施建设和管理按照国家、省相关规定执行。
按明文援引核对办理
-/
def check_dde632f7bb66_15 : Rule :=
  ⟨"畜禽养殖场、养殖小区的污染防治设施建设和管理", "按照", "国家、省相关规定", "执行", .direct⟩
theorem rule_dde632f7bb66_15 (e : Evidence) :
    review check_dde632f7bb66_15 e = success check_dde632f7bb66_15.mode ↔
    e.scope check_dde632f7bb66_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dde632f7bb66_15.authority = .yes ∧ e.version check_dde632f7bb66_15.authority = .yes ∧
    route check_dde632f7bb66_15 e = .yes ∧ e.performed check_dde632f7bb66_15.act = .yes ∧
    e.conformity check_dde632f7bb66_15.authority check_dde632f7bb66_15.act = .yes :=
  success_iff check_dde632f7bb66_15 e
example : tests check_dde632f7bb66_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
