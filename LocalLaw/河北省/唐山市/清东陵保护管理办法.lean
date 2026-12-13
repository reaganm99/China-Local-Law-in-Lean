import Std

/- 《清东陵保护管理办法》
唐山市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
-/

namespace LocalLaw.«河北省».«唐山市».«清东陵保护管理办法»

/- 原文
第四条　清东陵陵区的范围：东以风水墙地基走向向东延伸五十米为界；南以烟墩山、象山、天台山分水线为界；西以黄花山分水线为界；北以昌瑞山分水线为界。
清东陵陵区分为保护范围和建设控制地带。
保护范围是指实施重点保护的各陵寝建筑物、构筑物、文物古迹遗址边沿向外延伸一定距离的区域，含各陵所属的宝山、砂山、案山、朝山、靠山等每个独立的山体及山体外坡脚向外延伸一定距离的区域。具体边界依据清东陵文物保护规划标定。
建设控制地带是对建设项目加以限制的保护范围以外的陵区。具体边界依据清东陵文物保护规划标定。
-/

/- 第一款东界。仅对位于风水墙地基走向以东、沿向东延伸方向的点建模。以向东距离米数表示东界 -/
def eastBoundaryDistance : Nat := 50

def beyondEastBoundary (eastMeters : Nat) : Prop :=
  eastBoundaryDistance < eastMeters

theorem eastBoundaryAtFifty :
    ¬ beyondEastBoundary 50 ∧ ∀ d : Nat, 50 < d → beyondEastBoundary d := by
  constructor
  · unfold beyondEastBoundary
    decide
  · intro d h
    exact h

example : beyondEastBoundary 51 := by
  unfold beyondEastBoundary
  decide
example : ¬ beyondEastBoundary 49 := by
  unfold beyondEastBoundary
  decide

/- 原文
第十条　有下列事迹的单位或者个人，由各级人民政府及其文物行政主管部门或者唐山清东陵保护区管理委员会给予表彰奖励：
（一）长期从事清东陵文物保护工作成绩突出的；
（二）在清东陵文物和科学保护技术的研究、应用中成绩突出的；
（三）对损毁、破坏、盗窃文物或者破坏环境风貌等违法犯罪行为进行举报、劝阻、制止的；
（四）在自然灾害和突发事件中抢救保护清东陵文物有功的；
（五）将清东陵文物捐献给国家，或者在清东陵文物回归国家的过程中成绩突出的。
-/

/- 第一、第二、第五项表彰奖励事迹。选取长期保护且成绩突出、研究应用且成绩突出、捐献给国家或者促成回归且成绩突出四类事迹 -/
def selectedRecognitionGrounds
    (longTermProtection protectionDistinction researchOrApplication researchDistinction
     donatedToState contributedToReturn returnDistinction : Bool) : Bool :=
  (longTermProtection && protectionDistinction) ||
  (researchOrApplication && researchDistinction) ||
  donatedToState ||
  (contributedToReturn && returnDistinction)

theorem donationQualifiesForRecognition (p pd r rd c cd : Bool) :
    selectedRecognitionGrounds p pd r rd true c cd = true := by
  simp [selectedRecognitionGrounds]

example : selectedRecognitionGrounds true true false false false false false = true := by decide
example : selectedRecognitionGrounds true false false false false true false = false := by decide

end LocalLaw.«河北省».«唐山市».«清东陵保护管理办法»
