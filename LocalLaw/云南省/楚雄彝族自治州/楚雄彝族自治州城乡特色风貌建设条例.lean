import Std

/- 《楚雄彝族自治州城乡特色风貌建设条例》
楚雄彝族自治州人民代表大会常务委员会 · 索引公布日 2019-06-04，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c3c122b8301b9
-/

namespace LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡特色风貌建设条例»

/- 原文
第十条　编制城乡特色风貌专项规划或者设置特色风貌规划专篇应当按照法定程序进行。
报送审批前，编制单位应当将规划草案依法予以公告，公开征求专家和公众意见；报送审批时，应当报送意见采纳情况及理由。
-/

/- 特色风貌规划草案报批的意见征集和说明。报批前须依法公告草案并公开征求专家和公众意见，报批时须提交意见采纳情况及理由。 -/
def planSubmissionMeetsConsultationRule
    (draftAnnounced expertsConsulted publicConsulted treatmentReported reasonsReported : Bool) : Bool :=
  draftAnnounced && expertsConsulted && publicConsulted && treatmentReported && reasonsReported

theorem planSubmissionNeedsReasons (announced experts publicConsulted treatment : Bool) :
    planSubmissionMeetsConsultationRule announced experts publicConsulted treatment false = false := by
  simp [planSubmissionMeetsConsultationRule]

example : planSubmissionMeetsConsultationRule true true true true true = true := by decide
example : planSubmissionMeetsConsultationRule true true true true false = false := by decide

/- 原文
第十九条　用地面积5000平方米以上的广场和公园，机场、火车（高铁）站、汽车客运站等客运场站应当配置与城乡特色风貌协调的公共环境艺术品。
-/

/- 公共环境艺术品配置范围。用地达到五千平方米的广场和公园，以及客运场站，应配置与城乡特色风貌协调的公共环境艺术品。 -/
inductive ArtSite where
  | square
  | park
  | passengerTerminal

def needsCoordinatedArt (site : ArtSite) (areaSqM : Nat) : Bool :=
  match site with
  | .square | .park => decide (5000 ≤ areaSqM)
  | .passengerTerminal => true

theorem coordinatedArtRequiredAtBoundary (terminalArea : Nat) :
    needsCoordinatedArt .square 5000 = true ∧
    needsCoordinatedArt .park 5000 = true ∧
    needsCoordinatedArt .passengerTerminal terminalArea = true := by
  exact ⟨by decide, by decide, rfl⟩

example : needsCoordinatedArt .park 4999 = false := by decide
example : needsCoordinatedArt .passengerTerminal 4999 = true := by decide

end LocalLaw.«云南省».«楚雄彝族自治州».«楚雄彝族自治州城乡特色风貌建设条例»
