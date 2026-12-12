import Std

/- 《宁夏回族自治区慈善条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区慈善条例»

/- 原文
第十九条　慈善组织开展公开募捐活动，应当依法制定募捐方案，并在开展公开募捐活动十日前将募捐方案报送民政部门备案。对备案材料齐全的，民政部门予以备案并向社会公开；备案材料不齐全的，应当自收到备案材料之日起五日内一次性书面告知需要补交的材料，慈善组织应当自收到书面告知之日起五日内提交补交材料。
慈善组织开展的每一项公开募捐活动应当单独备案，不得合并备案，不得用同一个公开募捐备案编号开展多项公开募捐活动。
-/

/- 第一款关于公开募捐备案及补交的期限。方案应于活动十日前报送。材料不齐全时，民政部门应在收件后五日内一次性书面通知，慈善组织应在收通知后五日内补交。以自然数表示各阶段经过日数。 -/
def timelyPublicFundraisingFiling (daysBeforeStart : Nat) : Prop :=
  10 ≤ daysBeforeStart

def timelyIncompleteFilingResponse (daysToNotice daysToSupplement : Nat)
    (singleWrittenNotice : Bool) : Prop :=
  daysToNotice ≤ 5 ∧ daysToSupplement ≤ 5 ∧ singleWrittenNotice = true

theorem supplementIntervalAtMostTen {daysToNotice daysToSupplement : Nat}
    {singleWrittenNotice : Bool}
    (h : timelyIncompleteFilingResponse daysToNotice daysToSupplement singleWrittenNotice) :
    daysToNotice + daysToSupplement ≤ 10 := by
  exact Nat.add_le_add h.1 h.2.1

example : timelyPublicFundraisingFiling 10 ∧ timelyIncompleteFilingResponse 5 5 true := by
  unfold timelyPublicFundraisingFiling timelyIncompleteFilingResponse
  decide

example : ¬ timelyIncompleteFilingResponse 6 4 true := by
  unfold timelyIncompleteFilingResponse
  decide

/- 原文
第三十六条　慈善组织受委托对社区慈善项目进行管理的，应当在慈善项目设立三十日内通过国家统一的慈善信息平台将项目名称、设立时间、存续情况、业务范围等进行公开。
慈善组织为社区慈善项目开展公开募捐活动，应当依法进行公开募捐活动备案和信息公开。
-/

/- 第一款关于受委托管理的社区慈善项目公开。慈善组织受委托管理社区慈善项目时，项目设立后三十日内通过国家统一慈善信息平台公开项目名称、设立时间、存续情况和业务范围。 -/
def delegatedProjectDisclosure (elapsedDays : Nat)
    (onNationalPlatform namePublished establishmentTimePublished statusPublished
      scopePublished : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ onNationalPlatform = true ∧ namePublished = true ∧
    establishmentTimePublished = true ∧ statusPublished = true ∧ scopePublished = true

theorem disclosureOnDayThirtyOneIsLate (onPlatform name time status scope : Bool) :
    ¬ delegatedProjectDisclosure 31 onPlatform name time status scope := by
  intro h
  exact (by decide : ¬ (31 : Nat) ≤ 30) h.1

example : delegatedProjectDisclosure 30 true true true true true := by
  unfold delegatedProjectDisclosure
  decide

example : ¬ delegatedProjectDisclosure 20 true true true false true := by
  unfold delegatedProjectDisclosure
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区慈善条例»
