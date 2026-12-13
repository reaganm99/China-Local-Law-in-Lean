import Std

/- 《唐山市农村集体资产管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市农村集体资产管理条例»

/- 原文
第九条　农村集体资产所有权的权属纠纷，由当事人协商解决。协商不成的，由当地人民政府协调处理，也可以直接向人民法院提起诉讼，但法律、法规另有规定的除外。
-/

/- 农村集体资产所有权纠纷的一般处理程序。当事人通过协商解决，协商不成可由当地人民政府协调处理或直接诉讼，法律、法规另有规定的除外。 -/
inductive AssetDisputeRoute where
  | localGovernmentCoordination
  | directLitigation

def assetDisputeRouteAvailable (negotiationFailed specialRule : Bool)
    (_route : AssetDisputeRoute) : Prop :=
  negotiationFailed = true ∧ specialRule = false

theorem disputeOptionsAfterNegotiationFails (negotiationFailed specialRule : Bool)
    (hFailed : negotiationFailed = true) (hGeneral : specialRule = false) :
    assetDisputeRouteAvailable negotiationFailed specialRule .localGovernmentCoordination ∧
    assetDisputeRouteAvailable negotiationFailed specialRule .directLitigation :=
  ⟨⟨hFailed, hGeneral⟩, ⟨hFailed, hGeneral⟩⟩

example : assetDisputeRouteAvailable true false .directLitigation := by
  unfold assetDisputeRouteAvailable
  decide

example : ¬ assetDisputeRouteAvailable true true .localGovernmentCoordination := by
  unfold assetDisputeRouteAvailable
  decide

/- 原文
第三十三条　农村集体经济组织实行集体资产公开制度。承包费、租金、征收、征用土地补偿费、干部补贴、兴办公益事业收费、上级拨付的补贴及其他资产的收支情况，应当以公开栏的形式逐笔如实公布，资产权属变更等重要事项应当随时公布。
-/

/- 农村集体资产公开。资产收支以公开栏形式逐笔如实公布，资产权属变更等重要事项应当随时公布。 -/
def assetDisclosureCompliant (byPublicBoard itemized accurate importantMatter
    disclosedAsArising : Bool) : Prop :=
  byPublicBoard = true ∧ itemized = true ∧ accurate = true ∧
    (importantMatter = true → disclosedAsArising = true)

theorem importantAssetMatterDisclosure (board itemized accurate timely : Bool)
    (h : assetDisclosureCompliant board itemized accurate true timely) :
    board = true ∧ itemized = true ∧ accurate = true ∧ timely = true :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2 rfl⟩

example : assetDisclosureCompliant true true true true true := by
  unfold assetDisclosureCompliant
  decide

example : ¬ assetDisclosureCompliant true true true true false := by
  unfold assetDisclosureCompliant
  decide

example : ¬ assetDisclosureCompliant true false true false false := by
  unfold assetDisclosureCompliant
  decide

end LocalLaw.«河北省».«唐山市».«唐山市农村集体资产管理条例»


/- 《唐山市农村集体资产管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2010-10-08，施行日 2010-10-08
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市农村集体资产管理条例».Extra5

/- 原文
第五条　农村集体资产属于该集体经济组织的全体成员集体所有。农村集体经济组织成员对本组织的资产有经营、监督、管理的权利和保护的义务。
-/

/- 集体资产成员权与保护义务。本组织全体成员集体所有农村集体资产，成员有经营监督管理权并负有保护义务 -/
def rightsAndProtectionDutyOfMember (ruralCollectiveAsset memberOfOwningCollective : Bool) : Bool :=
  ruralCollectiveAsset && memberOfOwningCollective

theorem rightsAndProtectionDutyOfMemberBoundary :
    rightsAndProtectionDutyOfMember true true = true ∧ rightsAndProtectionDutyOfMember true false = false := by decide

example : rightsAndProtectionDutyOfMember true true = true := by decide
example : rightsAndProtectionDutyOfMember true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市农村集体资产管理条例».Extra5
