import Std

/- 《哈尔滨市城乡规划条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2018-12-27，施行日 2018-12-27
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城乡规划条例»

/- 原文
第三十九条　在乡、村庄规划区内，村民个人在原有宅基地上新建、重建、改建、扩建住宅及其功能配套性建筑物、构筑物，属平房的，由乡、镇人民政府或者街道办事处根据城乡规划主管部门委托办理乡村建设规划许可证；属二层以上的，按照本条例第三十七条规定办理乡村建设规划许可证。
-/

/- 乡、村庄规划区内村民个人在原宅基地实施的住宅及配套建设。平房由受委托的乡镇政府或街道办办理，二层以上按第三十七条办理。 -/
inductive PermitRoute where
  | delegatedLocalOffice
  | article37
  deriving DecidableEq

def permitRoute (additionalFloors : Nat) : PermitRoute :=
  match additionalFloors with
  | 0 => .delegatedLocalOffice
  | _ + 1 => .article37

theorem multistoryUsesArticle37 (upperFloors : Nat) :
    permitRoute (upperFloors + 1) = .article37 := rfl

example : permitRoute 0 = .delegatedLocalOffice := rfl
example : permitRoute 1 ≠ .delegatedLocalOffice := by decide

/- 原文
第五十三条　市、县（市）房产管理部门在办理商品房预售许可时，对城乡规划主管部门抄告的违反规划条件商品房建设项目，应当征求城乡规划主管部门意见，对违规建设尚未处理完毕的，不得核发商品房预售许可证。
-/

/- 房产管理部门办理商品房预售许可。对规划主管部门抄告的违规项目征求意见，违规建设未处理完毕时不得核发。 -/
-- 只核对所列抄告情形。未触发本项禁令不能推出可以发证。
def mustConsultPlanningAuthority (handlingPreSale reported : Bool) : Bool :=
  handlingPreSale && reported

def preSalePermitBarred (handlingPreSale reported unresolved : Bool) : Bool :=
  handlingPreSale && reported && unresolved

theorem reportedUnresolvedProjectRequiresConsultationAndBarsPermit (h r u : Bool) :
    (mustConsultPlanningAuthority h r = true ∧ preSalePermitBarred h r u = true) ↔
    h = true ∧ r = true ∧ u = true := by
  cases h <;> cases r <;> cases u <;> decide

example : preSalePermitBarred true true true = true := rfl
example : preSalePermitBarred true true false = false := rfl
example : mustConsultPlanningAuthority true true = true := rfl
example : mustConsultPlanningAuthority false true = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市城乡规划条例»
