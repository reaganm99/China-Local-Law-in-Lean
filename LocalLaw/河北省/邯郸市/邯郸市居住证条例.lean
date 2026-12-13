import Std

/- 《邯郸市居住证条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例»

/- 原文
第十条　在本市市区居住，具有下列情形之一的，本人及其共同居住生活的配偶、子女、夫妻双方父母等，可以在居住地申请登记常住户口；不选择申请登记常住户口的，可以在居住地申领居住证。
（一）合法稳定就业；
（二）合法稳定住所；
（三）市人民政府规定的其他情况。
-/

/- 市区居民的户口登记与居住证选择。市区居住者满足三项之一时，本人及共同居住生活的相关家属可申请常住户口，未选择登记可申领居住证 -/
def urbanResidenceOptions (urban inCoveredHousehold stableJob stableHome
    otherCityCondition choosesRegistration : Bool) : Bool × Bool :=
  let eligible := urban && inCoveredHousehold && (stableJob || stableHome || otherCityCondition)
  (eligible, eligible && !choosesRegistration)

theorem choosingRegistrationClosesPermitBranch (urban household job home other : Bool) :
    (urbanResidenceOptions urban household job home other true).2 = false := by
  unfold urbanResidenceOptions
  simp

example : urbanResidenceOptions true true false true false false = (true, true) := rfl
example : urbanResidenceOptions true true true false false true = (true, false) := rfl
example : urbanResidenceOptions true true false false false false = (false, false) := rfl
example : urbanResidenceOptions true false true false false false = (false, false) := rfl

/- 原文
第二十九条　本市市区、县级市市区及下辖建制镇、县政府驻地镇及其他建制镇，应当以派出所或者社区为单位，在具有归属居委会的实体地址上，设立社区公共户口。
对符合申请登记常住户口条件，但无法在实际居住地址落户的迁入人员，可以在社区公共户口落户。
在社区公共户口落户的人员与其他具有本地常住户口人员享有同等权益。
-/

/- 社区公共户口的落户条件和同等权益。符合申请登记常住户口条件且无法在实际居住地址落户的迁入人员可在社区公共户口落户，落户人员享有同等权益 -/
def communityRegistrationOptions (movingIn qualifies actualAddressAvailable
    registeredInCommunity : Bool) : Bool × Bool :=
  (movingIn && qualifies && !actualAddressAvailable, registeredInCommunity)

theorem actualAddressLimitsCommunityRegistration (movingIn qualifies registered : Bool) :
    communityRegistrationOptions movingIn qualifies true registered = (false, registered) := by
  unfold communityRegistrationOptions
  simp

example : communityRegistrationOptions true true false false = (true, false) := rfl
example : communityRegistrationOptions true false false false = (false, false) := rfl
example : communityRegistrationOptions true true true false = (false, false) := rfl
example : communityRegistrationOptions true true false true = (true, true) := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例»


/- 《邯郸市居住证条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例».Extra7

/- 原文
第七条　非本市户籍公民到本市居住半年以上，或者本市户籍公民离开常住户口所在地到其他县（市、区）居住半年以上（不含本市市区间跨区居住），具有下列情形之一的，可以在居住地申领居住证：
（一）合法稳定就业。具体包括：被国家机关、社会团体、事业单位录用或者聘用；与用人单位依法签订劳动合同；从事第二、三产业，并取得营业执照；虽未与用人单位建立劳动关系，但有不低于当地最低生活保障标准的合法经济收入（含养老保险金、退休金、银行存款利息、固定投资收益等）；
（二）合法稳定住所。具体包括：通过购买、赠与、继承、自建等方式拥有房屋所有权的住房（含银行按揭的商品住房）；暂未取得房屋所有权证或者不动产权证，但具有其他合法手续的住房；政府、单位授权个人使用的保障性住房、单位公产房、公共租赁房、单位集体宿舍；亲属住所、借用租赁他人的房屋等；
（三）合法连续就读。具体包括：在全日制小学、初级中学、高级中学、中等职业学校、中等师范学校、中等专业学校、特殊学校、技工学校等机构就读，并取得学籍；
（四）市人民政府规定的其他情况。
-/

/- 只处理在居住地提出居住证申请的条件。将四种资格按可选条件处理，并将本市市区间跨区居住排除在本市户籍分支之外。 -/
def mayApply (months : Nat) (localRegistration movedCounty urbanMove employed housed studying other : Bool) : Bool :=
  decide (6 ≤ months) && (!localRegistration || (movedCounty && !urbanMove)) &&
    (employed || housed || studying || other)

theorem urban_move_excluded (months : Nat) (move e h s o : Bool) :
    mayApply months true move true e h s o = false := by
  simp [mayApply]

example : mayApply 6 false false false false true false false = true := by decide
example : mayApply 5 false false false false true false false = false := by decide

/- 原文
第三十条　本条例所称本市市区的具体范围是丛台区、邯山区、复兴区、永年区、肥乡区、峰峰矿区以及邯郸经济技术开发区和冀南新区托管的区域。
-/

/- 本市市区范围。列入条文点名的八类区域，托管区域按所属开发区或新区记录。 -/
inductive Area where
  | congtai | hanshan | fuxing | yongnian | feixiang | fengfeng
  | developmentZoneManaged | jinanNewAreaManaged | other

def isUrban : Area → Bool
  | .other => false
  | _ => true

theorem managed_areas_included :
    isUrban .developmentZoneManaged = true ∧ isUrban .jinanNewAreaManaged = true :=
  ⟨rfl, rfl⟩

example : isUrban .congtai = true := rfl
example : isUrban .other = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例».Extra7
