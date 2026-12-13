import Std

/- 《天津市农村集体资产管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
-/

namespace LocalLaw.«天津市».«本级».«天津市农村集体资产管理条例»

/- 原文
第十七条　村集体经济组织成员大会或者村集体经济组织成员代表大会民主推选民主理财监督小组，对村集体资产的管理进行监督。
-/

/- 村集体资产监督组产生方式。由村集体成员大会或代表大会民主推选民主理财监督小组监督管理 -/
def villageAssetOversightElection (generalMembershipMeeting representativeAssembly democraticSelection villageAssetOversight : Bool) : Bool :=
  (generalMembershipMeeting || representativeAssembly) && democraticSelection && villageAssetOversight

theorem villageAssetOversightElectionBoundary :
    villageAssetOversightElection true true true true = true ∧ villageAssetOversightElection true true true false = false := by decide

example : villageAssetOversightElection true true true true = true := by decide
example : villageAssetOversightElection true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市农村集体资产管理条例»
