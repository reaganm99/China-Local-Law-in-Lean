import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三条（节选）　在本市行政区域内从事出租汽车客运、出租汽车租赁和为其提供服务的经营和管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_4f130a964b2d_3 : Rule := ⟨"本市行政区域内", "从事出租汽车客运、出租汽车租赁和为其提供服务的经营", (some "和管理活动")⟩
theorem rule_4f130a964b2d_3 (e : Evidence) :
    matched (review check_4f130a964b2d_3 e) ↔ (e check_4f130a964b2d_3).withinArea "本市行政区域内" = .yes ∧
      (e check_4f130a964b2d_3).excluded = .no ∧
      ((e check_4f130a964b2d_3).primary "从事出租汽车客运、出租汽车租赁和为其提供服务的经营" = .yes ∨ extensionFact check_4f130a964b2d_3 (e check_4f130a964b2d_3) = .yes) :=
  review_iff check_4f130a964b2d_3 e
example : tests check_4f130a964b2d_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第二条（节选）　本市行政区域内县级以上人民政府所在地的城区市政工程设施的建设、养护、维修和管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_58a254635a00_2 : Rule := ⟨"本市行政区域内", "县级以上人民政府所在地的城区市政工程设施的建设、养护、维修", (some "和管理活动")⟩
theorem rule_58a254635a00_2 (e : Evidence) :
    matched (review check_58a254635a00_2 e) ↔ (e check_58a254635a00_2).withinArea "本市行政区域内" = .yes ∧
      (e check_58a254635a00_2).excluded = .no ∧
      ((e check_58a254635a00_2).primary "县级以上人民政府所在地的城区市政工程设施的建设、养护、维修" = .yes ∨ extensionFact check_58a254635a00_2 (e check_58a254635a00_2) = .yes) :=
  review_iff check_58a254635a00_2 e
example : tests check_58a254635a00_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第二条（节选）　本市行政区域内教育设施的规划、建设及其管理适用本条例。
地域和管理活动扩展核对
-/
def check_cf6832bcf45d_2 : Rule := ⟨"本市行政区域内", "教育设施的规划、建设", (some "及其管理")⟩
theorem rule_cf6832bcf45d_2 (e : Evidence) :
    matched (review check_cf6832bcf45d_2 e) ↔ (e check_cf6832bcf45d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cf6832bcf45d_2).excluded = .no ∧
      ((e check_cf6832bcf45d_2).primary "教育设施的规划、建设" = .yes ∨ extensionFact check_cf6832bcf45d_2 (e check_cf6832bcf45d_2) = .yes) :=
  review_iff check_cf6832bcf45d_2 e
example : tests check_cf6832bcf45d_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第二条（节选）　本市行政区域内市、县级人民政府所在地的城区窨井盖的设置、维护、管理等活动适用本规定。
地域与主事项核对
-/
def check_3ebe4c897f91_2 : Rule := ⟨"本市行政区域内", "市、县级人民政府所在地的城区窨井盖的设置、维护、管理等活动", none⟩
theorem rule_3ebe4c897f91_2 (e : Evidence) :
    matched (review check_3ebe4c897f91_2 e) ↔ (e check_3ebe4c897f91_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3ebe4c897f91_2).excluded = .no ∧
      ((e check_3ebe4c897f91_2).primary "市、县级人民政府所在地的城区窨井盖的设置、维护、管理等活动" = .yes ∨ extensionFact check_3ebe4c897f91_2 (e check_3ebe4c897f91_2) = .yes) :=
  review_iff check_3ebe4c897f91_2 e
example : tests check_3ebe4c897f91_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
