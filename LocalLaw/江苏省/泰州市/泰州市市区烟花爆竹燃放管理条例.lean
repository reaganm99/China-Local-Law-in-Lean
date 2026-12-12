import Std

/- 《泰州市市区烟花爆竹燃放管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例»

/- 原文
第十四条　在禁止燃放烟花爆竹区域内的宾馆、酒店经营者应当承担下列烟花爆竹燃放管理责任：
（一）在醒目位置明示禁止燃放烟花爆竹。
（二）事先向消费者告知禁止燃放烟花爆竹的有关规定。
（三）对在其市容环境卫生责任区内燃放烟花爆竹的行为予以劝阻；对不听劝阻的，及时向公安机关报告。
-/

/- 第十四条第一、二项经营者的告示和事先告知义务。位于禁放区域内的宾馆和酒店经营者须在醒目位置明示禁放，并事先向消费者告知有关规定 -/
def lodgingNoticeRequirementsMet (coveredLodging : Bool)
    (prominentSign advanceNotice : Bool) : Prop :=
  coveredLodging = true → prominentSign = true ∧ advanceNotice = true

theorem coveredLodgingNeedsBothNotices (sign notice : Bool) :
    lodgingNoticeRequirementsMet true sign notice ↔
      sign = true ∧ notice = true := by
  simp [lodgingNoticeRequirementsMet]

example : lodgingNoticeRequirementsMet true true true := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true true false := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true false true := by
  simp [lodgingNoticeRequirementsMet]

/- 原文
第十六条　任何单位和个人发现违反本条例规定销售、燃放烟花爆竹，有权进行劝阻，或者向公安机关、应急管理等部门举报。
公安机关、应急管理等部门接到举报后，应当及时查处，查证属实的，可以给予举报人奖励。
-/

/- 第十六条第二款受理机关查处及举报奖励。有关部门接到举报后应及时查处，查证属实的可以给予奖励 -/
def reportResponse (received verified : Bool) : Bool × Bool :=
  (received, received && verified)

theorem receivedReportsRequireTimelyHandling (verified : Bool) :
    (reportResponse true verified).1 = true := by
  rfl

example : reportResponse true true = (true, true) := by decide
example : reportResponse true false = (true, false) := by decide
example : reportResponse false false = (false, false) := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例»
