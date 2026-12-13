import Std

/- 《大同市学校校园和周边环境保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
-/

namespace LocalLaw.«山西省».«大同市».«大同市学校校园和周边环境保护条例»

/- 原文
第十七条　学校的教学活动由市、县（区）教育行政部门统一管理。
除国家统一规定外，未经市、县（区）教育行政部门批准，任何组织和个人不得责令学校停课、放假或抽调教师、学生进行商业活动和其他非教学活动。
-/

/- 第二款的禁止性条件。责令停课、放假或抽调教师学生参加非教学活动时，国家统一规定或教育行政部门批准均排除本款的禁止 -/
def barredSchoolInstruction (coveredAction nationalRule educationApproval : Bool) : Bool :=
  coveredAction && !nationalRule && !educationApproval

theorem approvedInstructionNotBarred (coveredAction nationalRule : Bool) :
    barredSchoolInstruction coveredAction nationalRule true = false := by
  cases coveredAction <;> cases nationalRule <;> decide

example : barredSchoolInstruction true false false = true := by decide
example : barredSchoolInstruction true true false = false := by decide

/- 原文
第三十三条　违反本条例规定，在学校门前和两侧五十米设置各种小商品、维修、食品摊点等，县级以上城市管理部门应当予以取缔。
-/

/- 学校门前及两侧的摊点。小商品、维修、食品等摊点设在学校门前或两侧五十米范围内的，触发取缔义务 -/
def stallRemovalRequired (coveredStall atEntrance : Bool) (sideDistance : Option Nat) : Bool :=
  coveredStall && (atEntrance || sideDistance.any (fun meters => decide (meters ≤ 50)))

theorem sideStallBeyondFiftyNotCovered (coveredStall : Bool) (meters : Nat)
    (outside : 50 < meters) :
    stallRemovalRequired coveredStall false (some meters) = false := by
  have notWithin : ¬ meters ≤ 50 := Nat.not_le_of_gt outside
  simp [stallRemovalRequired, Option.any, notWithin]

example : stallRemovalRequired true false (some 50) = true := by decide
example : stallRemovalRequired true false (some 51) = false := by decide

end LocalLaw.«山西省».«大同市».«大同市学校校园和周边环境保护条例»
