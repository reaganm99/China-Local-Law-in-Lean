import Std

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2020-09-19，施行日 2020-09-19
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第十八条　居民会议必须由全体18周岁以上的居民或者户的代表或者居民小组选举的代表过半数出席，才能举行。会议的决定，由出席人的过半数通过。
-/

/- 居民会议出席和表决。按所采用的人员类别计算出席人数，按出席人数计算赞成人数 -/
def decisionAdopted (eligible attending inFavor : Nat) : Prop :=
  attending ≤ eligible ∧ inFavor ≤ attending ∧
    eligible < 2 * attending ∧ attending < 2 * inFavor

theorem adoption_requires_quorum {eligible attending inFavor : Nat}
    (h : decisionAdopted eligible attending inFavor) :
    eligible < 2 * attending := h.2.2.1

example : decisionAdopted 10 6 4 := by
  unfold decisionAdopted
  decide

example : ¬ decisionAdopted 10 6 3 := by
  unfold decisionAdopted
  decide

/- 原文
第二十二条　居民委员会办理本居住地区公益事业所需的费用，经居民会议讨论决定，可以根据自愿的原则向居民筹集，也可以向本居住地区的受益单位筹集，但必须经受益单位同意。其收支账目应当及时公布，接受居民和受益单位的监督。
-/

/- 本居住地区公益事业筹资。居民会议讨论决定后，居民出资须自愿，受益单位出资须征得其同意 -/
inductive ContributionSource where
  | resident
  | beneficiaryUnit

def collectionAllowed (source : ContributionSource) (meetingDecided consent : Bool) : Prop :=
  meetingDecided = true ∧
    match source with
    | .resident => consent = true
    | .beneficiaryUnit => consent = true

theorem beneficiary_collection_requires_consent {meetingDecided consent : Bool}
    (h : collectionAllowed .beneficiaryUnit meetingDecided consent) :
    consent = true := h.2

example : collectionAllowed .resident true true := by
  unfold collectionAllowed
  decide

example : ¬ collectionAllowed .beneficiaryUnit true false := by
  unfold collectionAllowed
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法»
