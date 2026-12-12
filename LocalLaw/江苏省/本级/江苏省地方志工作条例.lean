import Std

/- 《江苏省地方志工作条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-09-21，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省地方志工作条例»

/- 原文
第十七条　地方志的著作权由地方志工作机构享有，参与编纂的人员享有署名权。地方志工作机构、承编单位应当依照国家和省有关规定，向参与编纂、评审的人员支付报酬。
-/

/- 参与编纂及评审人员的署名和报酬。参与编纂的人员有署名权，地方志工作机构、承编单位应按规定向参与编纂或评审人员支付报酬 -/
def hasAttributionRight (participatedInCompilation : Bool) : Bool :=
  participatedInCompilation

def receivesCompensationUnderArticle (participatedInCompilation participatedInReview : Bool) : Bool :=
  participatedInCompilation || participatedInReview

theorem review_only_compensation :
    receivesCompensationUnderArticle false true = true ∧ hasAttributionRight false = false := by decide

example : receivesCompensationUnderArticle true false = true ∧ hasAttributionRight true = true := by decide
example : receivesCompensationUnderArticle false false = false := by decide

/- 原文
第三十一条　鼓励组织编纂部门志、行业志、乡镇（街道）志以及村（社区）志等其他志书，鼓励部门、乡镇（街道）编纂年鉴。
列入中国传统村落名录的村，省人民政府批准公布的历史文化名镇、名村，应当编纂志书，由乡镇人民政府、街道办事处组织编纂。地方志工作机构应当加强指导。
本条规定的志书和年鉴的编纂、开发利用和管理工作，参照本条例执行。
-/

/- 第二款村镇志书的编纂义务。传统村落名录中的村及省政府批准公布的历史文化名镇、名村应当编纂志书 -/
inductive SettlementKind where
  | village
  | town
  | other

def requiresGazetteer (kind : SettlementKind)
    (listedTraditionalVillage historicalDesignation provinciallyApproved publiclyAnnounced : Bool) : Bool :=
  let qualifiesAsHistoric := historicalDesignation && provinciallyApproved && publiclyAnnounced
  match kind with
  | .village => listedTraditionalVillage || qualifiesAsHistoric
  | .town => qualifiesAsHistoric
  | .other => false

theorem unlisted_historic_village_requires_provincial_approval_and_publication
    (approved announced : Bool) :
    requiresGazetteer .village false true approved announced = (approved && announced) := by
  rfl

example : requiresGazetteer .village true false false false = true := by decide
example : requiresGazetteer .town false true true true = true := by decide
example : requiresGazetteer .town false true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省地方志工作条例»
