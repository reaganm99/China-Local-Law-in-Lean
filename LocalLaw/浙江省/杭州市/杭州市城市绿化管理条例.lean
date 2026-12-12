import Std

/- 《杭州市城市绿化管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2011-06-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市城市绿化管理条例»

/- 原文
第十六条　鼓励发展屋顶绿化、垂直绿化等多种形式的立体绿化和开放式绿化。屋顶绿化、垂直绿化面积可按照比例折算为建设工程项目的附属绿地面积，具体办法由市人民政府另行制定。
新建机关、事业单位和文化、体育、教育等公共服务设施以及商业、金融等建设工程项目，其建筑适宜采取屋顶绿化的，应当实施屋顶绿化。
城市高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。
城市主要道路两侧沿线单位，除有特殊安全需要外，应当实施开放式绿化。
-/

/- 第四款沿线单位的开放式绿化义务。城市主要道路两侧沿线单位原则上负有开放式绿化义务，特殊安全需要构成该款例外 -/
def openGreeningRequired (alongMainUrbanRoad specialSafetyNeed : Bool) : Bool :=
  alongMainUrbanRoad && !specialSafetyNeed

theorem specialSafetyNeedExempts (alongMainUrbanRoad : Bool) :
    openGreeningRequired alongMainUrbanRoad true = false := by
  cases alongMainUrbanRoad <;> rfl

example : openGreeningRequired true false = true := rfl
example : openGreeningRequired true true = false := rfl
example : openGreeningRequired false false = false := rfl

/- 原文
第四十一条　本条例第三十三条至第三十九条规定的行政处罚，其违法行为发生在杭州西湖风景名胜区范围内的，由市城市绿化行政主管部门作出决定；其违法行为发生在杭州西湖风景名胜区范围外的，由城市管理行政执法机关作出决定。
-/

/- 第三十三条至第三十九条行政处罚的决定机关。相关违法行为发生在杭州西湖风景名胜区内外，分别由市城市绿化行政主管部门和城市管理行政执法机关决定 -/
inductive GreeningPenaltyAuthority where
  | municipalGreeningDepartment
  | urbanManagementEnforcement
  deriving DecidableEq

def greeningPenaltyAuthority (article : Nat) (insideScenicArea : Bool) :
    Option GreeningPenaltyAuthority :=
  if 33 ≤ article ∧ article ≤ 39 then
    if insideScenicArea then some .municipalGreeningDepartment
    else some .urbanManagementEnforcement
  else none

theorem outsideScenicAreaAuthority (article : Nat)
    (lower : 33 ≤ article) (upper : article ≤ 39) :
    greeningPenaltyAuthority article false = some .urbanManagementEnforcement := by
  simp [greeningPenaltyAuthority, lower, upper]

example : greeningPenaltyAuthority 33 true = some .municipalGreeningDepartment := by decide
example : greeningPenaltyAuthority 39 false = some .urbanManagementEnforcement := by decide
example : greeningPenaltyAuthority 40 true = none := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市城市绿化管理条例»
