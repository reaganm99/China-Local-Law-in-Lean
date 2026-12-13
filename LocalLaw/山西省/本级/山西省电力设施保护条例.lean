import Std

/- 《山西省电力设施保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2014-07-25，施行日 2014-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
-/

namespace LocalLaw.«山西省».«本级».«山西省电力设施保护条例»

/- 原文
第十七条　通信、广播等线路设施需要交叉跨越电力线路设施的，建设单位应当征得电力线路设施所有权人同意，并采取安全措施，保证电力线路安全。
-/

/- 通信或广播线路交叉跨越的所有权人同意。通信、广播等线路需要交叉跨越电力线路时，建设单位须取得电力线路设施所有权人同意 -/
inductive CrossingLineKind where
  | communications | broadcast | similar | unrelated

def ownerConsentRequired (kind : CrossingLineKind) (crossesPowerLine : Bool) : Bool :=
  match kind with
  | .communications | .broadcast | .similar => crossesPowerLine
  | .unrelated => false

theorem ownerConsentForCommunicationsOrBroadcast (crossesPowerLine : Bool) :
    (ownerConsentRequired .communications crossesPowerLine = true ∧
      ownerConsentRequired .broadcast crossesPowerLine = true) ↔
      crossesPowerLine = true := by
  cases crossesPowerLine <;> decide

example : ownerConsentRequired .broadcast true = true := by decide
example : ownerConsentRequired .communications false = false := by decide

/- 原文
第二十条　露天开采煤炭等矿产资源，确需对电力线路设施进行迁移的，开采企业应当提前与电力设施所有权人协商，迁移所需费用由开采企业承担。
-/

/- 露天采矿所需迁移的权责。露天开采矿产资源确需迁移电力线路设施时，企业须提前协商并承担迁移费用 -/
def miningRelocationDuties (openPitMining necessaryRelocation : Bool) : Bool × Bool :=
  (openPitMining && necessaryRelocation, openPitMining && necessaryRelocation)

theorem miningRelocationObligations (openPitMining necessaryRelocation : Bool) :
    miningRelocationDuties openPitMining necessaryRelocation = (true, true) ↔
      openPitMining = true ∧ necessaryRelocation = true := by
  cases openPitMining <;> cases necessaryRelocation <;> decide

example : miningRelocationDuties true true = (true, true) := by decide
example : miningRelocationDuties true false = (false, false) := by decide

end LocalLaw.«山西省».«本级».«山西省电力设施保护条例»
