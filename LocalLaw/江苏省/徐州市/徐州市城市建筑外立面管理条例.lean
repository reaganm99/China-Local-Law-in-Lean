import Std

/- 《徐州市城市建筑外立面管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市建筑外立面管理条例»

/- 原文
第五条　新建、扩建、改建的建（构）筑物应当保持城市风貌，体现城市特色，其造型、装饰装修等应当与周边环境相协调。
现有建（构）筑物应当保持外形完好、整洁，保持设计建造时的形态和色彩，符合街景要求。破损的建（构）筑物外立面应当及时整修。
-/

/- 新建、扩建、改建和现有建构筑物的外立面要求。新建、扩建、改建须保持城市风貌、体现城市特色并与周边协调；现有建筑须保持完好整洁、原设计形态色彩及符合街景，破损外立面须及时整修 -/
inductive FacadeWork where
  | construction | extension | alteration | existing

def facadeConforms (work : FacadeWork)
    (cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired : Bool) : Prop :=
  match work with
  | .construction | .extension | .alteration =>
    cityCharacter = true ∧ localFeatures = true ∧ surroundings = true
  | .existing =>
    intact = true ∧ originalAppearance = true ∧ streetView = true ∧
      (damaged = true → repaired = true)

theorem damagedExistingFacadeRequiresRepair
    (cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired : Bool)
    (h : facadeConforms .existing cityCharacter localFeatures surroundings intact originalAppearance streetView damaged repaired)
    (damage : damaged = true) : repaired = true :=
  h.2.2.2 damage

example : facadeConforms .existing false false false true true true true true := by
  unfold facadeConforms
  decide

example : ¬ facadeConforms .existing false false false true true true true false := by
  unfold facadeConforms
  decide

/- 原文
第十九条　建（构）筑物和其他设施所有权人是城市建筑外立面的管理责任人；所有权人、使用人、管理人对建筑外立面的管理责任另有约定的，从其约定。
管理责任人应当对城市建筑外立面及其附着物进行日常维护和安全检查，对破损、脱落、锈蚀、变色、污浊的，及时修复、清洗、粉刷、更换或者拆除。
-/

/- 城市建筑外立面管理责任人与日常管理。管理责任依所有权人、使用人、管理人另有约定的内容确定；无约定则由所有权人承担。日常维护、安全检查，以及有列举缺陷时及时处置，属于责任事项 -/
def facadeManager (owner : Nat) (agreedManager : Option Nat) : Nat :=
  agreedManager.getD owner

def facadeMaintained (routineMaintenance inspection listedDefect promptRemedy : Bool) : Prop :=
  routineMaintenance = true ∧ inspection = true ∧
    (listedDefect = true → promptRemedy = true)

theorem agreementControlsOwnerResponsibility (owner designee : Nat) :
    facadeManager owner (some designee) = owner ↔ designee = owner := by
  rfl

example : facadeManager 2 none = 2 ∧ facadeMaintained true true true true := by
  unfold facadeManager facadeMaintained
  decide

example : facadeManager 2 (some 3) ≠ 2 ∧ ¬ facadeMaintained true true true false := by
  unfold facadeManager facadeMaintained
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市城市建筑外立面管理条例»
