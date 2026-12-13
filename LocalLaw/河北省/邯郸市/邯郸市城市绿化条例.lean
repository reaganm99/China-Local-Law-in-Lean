import Std

/- 《邯郸市城市绿化条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2018-12-17，施行日 2018-12-17
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市绿化条例»

/- 原文
第七条　单位、个人投资建设游园、绿地、行道树、片林或者向具有一定规模的城市绿化建设项目捐资数额较大的，城市人民政府应当给予表彰，经城市人民政府同意，投资、捐资的单位或个人可以取得该绿化设施的冠名权，也可以取得在该绿化设施内三至五年的广告经营权。
-/

/- 广告经营权的取得条件。符合投资建设条件或向达到一定规模的项目大额捐资，经市人民政府同意，可以取得三至五年的设施内广告经营权 -/
def mayObtainAdvertisingRight (qualifyingInvestment projectHasRequiredScale
    substantialDonation cityApproved : Bool) (years : Nat) : Bool :=
  (qualifyingInvestment || (projectHasRequiredScale && substantialDonation)) &&
    cityApproved && decide (3 ≤ years ∧ years ≤ 5)

theorem advertisingRightRequiresApproval (investment scale donation : Bool) (years : Nat) :
    mayObtainAdvertisingRight investment scale donation false years = false := by
  simp [mayObtainAdvertisingRight]

example : mayObtainAdvertisingRight false true true true 5 = true := by decide
example : mayObtainAdvertisingRight true false false true 6 = false := by decide

/- 原文
第十五条　城市人民政府城市规划行政主管部门对设计达不到本条例第十四条规定绿化标准的工程建设项目，不予办理建设工程规划许可证。
城市新建、改建、扩建工程建设项目，完成附属绿化工程建设的时间，不得晚于主体工程竣工后的第二个绿化季节。
-/

/- 附属绿化工程的完成期限。城市新建、改建、扩建工程的附属绿化工程应至迟在主体竣工后的第二个绿化季节完成 -/
def compliesWithGreeningDeadline (coveredUrbanProject : Bool)
    (seasonsAfterMainCompletion : Nat) : Bool :=
  !coveredUrbanProject || decide (seasonsAfterMainCompletion ≤ 2)

theorem secondSeasonIsLastTimelySeason :
    compliesWithGreeningDeadline true 2 = true ∧
    compliesWithGreeningDeadline true 3 = false := by decide

example : compliesWithGreeningDeadline true 1 = true := by decide
example : compliesWithGreeningDeadline true 4 = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城市绿化条例»
