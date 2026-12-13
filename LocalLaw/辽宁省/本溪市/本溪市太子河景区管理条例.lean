import Std

/- 《本溪市太子河景区管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2020-10-15，施行日 2020-10-15
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市太子河景区管理条例»

/- 原文
第二十二条　违反本条例规定，有下列行为之一的，由景区管理机构除责令其纠正违法行为、采取补救措施外，可以并处罚款：
（一）投放建筑垃圾、生活垃圾、冰雪以及其他废弃物的，责令当事人立即清除，并可处50元以上1000元以下罚款；拒不清除的依法代为清除。
（二）践踏绿地，攀折树木花草、采摘果实、开荒种植的，责令停止违法行为，并处50元以上1000元以下罚款；破坏、损毁花坛、花带、草坪、绿篱等景观设施的，责令停止违法行为，恢复原状，不能恢复原状的，责令赔偿损失，并处以损失价值３倍以下罚款。
（三）破坏、损毁甬道、停车场、照明、喷泉、导向标志、界限标志、解说牌、公告栏、画廊和雕塑等设施的，责令恢复原状、赔偿损失，并处50元罚款。
（四）在建筑物、构筑物、雕塑及其他设施上张贴、刻画、涂写广告或宣传品的，责令立即清洗，并可对违法行为人处50元罚款。
（五）在非指定地点野炊、烧烤的，责令停止违法行为，并可处50元罚款。
（六）刷车、清洗物品和宠物的，责令停止违法行为，并可处50元罚款。
（七）擅自摆摊设点的，责令停止违法行为，并可处50元罚款。
（八）堆放、吊挂、晾晒物品的，责令限期改正，并可处50元罚款。
-/

/- 景区管理机构对列举违法行为的处理。列举各项的具体纠正、补救措施及并处罚款条件。金额按非负整数元建模，金额选项为空表示未并处罚款。 -/
inductive ScenicViolation where
  | waste (refusesRemoval : Bool)
  | greenery
  | landscapeDamage (canRestore : Bool) (loss : Nat)
  | facilityDamage | postingOrMarking | cookingOutsideDesignatedArea
  | washing | unauthorizedStall | storingOrHanging
  deriving DecidableEq

inductive CorrectiveMeasure where
  | removeImmediately | substituteRemovalAccordingToLaw | cease
  | restore | compensate | cleanImmediately | correctByDeadline
  deriving DecidableEq

def correctiveMeasures : ScenicViolation → List CorrectiveMeasure
  | .waste true => [.removeImmediately, .substituteRemovalAccordingToLaw]
  | .waste false => [.removeImmediately]
  | .greenery | .cookingOutsideDesignatedArea | .washing | .unauthorizedStall => [.cease]
  | .landscapeDamage true _ => [.cease, .restore]
  | .landscapeDamage false _ => [.cease, .compensate]
  | .facilityDamage => [.restore, .compensate]
  | .postingOrMarking => [.cleanImmediately]
  | .storingOrHanging => [.correctByDeadline]

def fineDecisionAllowed : ScenicViolation → Option Nat → Prop
  | .waste _, none => True
  | .waste _, some amount | .greenery, some amount => 50 ≤ amount ∧ amount ≤ 1000
  | .landscapeDamage _ loss, some amount => amount ≤ 3 * loss
  | .facilityDamage, some amount => amount = 50
  | .postingOrMarking, some amount | .cookingOutsideDesignatedArea, some amount
  | .washing, some amount | .unauthorizedStall, some amount
  | .storingOrHanging, some amount => amount = 50
  | .greenery, none | .landscapeDamage _ _, none | .facilityDamage, none => False
  | _, none => True

theorem refusedWasteRemovalAndFineBounds (amount : Nat) :
    CorrectiveMeasure.substituteRemovalAccordingToLaw ∈ correctiveMeasures (.waste true) ∧
    (fineDecisionAllowed (.waste true) (some amount) ↔ 50 ≤ amount ∧ amount ≤ 1000) := by
  exact ⟨by decide, Iff.rfl⟩

example : fineDecisionAllowed (.waste false) (some 1000) := by
  unfold fineDecisionAllowed
  decide
example : ¬ fineDecisionAllowed (.greenery) (some 49) := by
  unfold fineDecisionAllowed
  decide
example : CorrectiveMeasure.compensate ∈ correctiveMeasures (.landscapeDamage false 100) := by
  decide
example : ¬ fineDecisionAllowed .facilityDamage none := by
  unfold fineDecisionAllowed
  decide

end LocalLaw.«辽宁省».«本溪市».«本溪市太子河景区管理条例»
