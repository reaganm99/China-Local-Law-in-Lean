import Std

/- 《南京市房屋使用安全管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-07-31，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
-/

namespace LocalLaw.«江苏省».«南京市».«南京市房屋使用安全管理条例»

/- 原文
第九条　本市建立房屋使用安全投诉举报奖励制度。
房屋安全行政主管部门应当公布投诉、举报受理方式，对实名投诉、举报实行限时回复。依法查处违法违规行为，并对实名投诉、举报人个人信息予以保密。对于投诉、举报属实的，按照规定给予奖励。具体办法由市人民政府另行制定，并向社会公布。
-/

/- 投诉举报回复、保密与奖励。实名引发限时回复和个人信息保密；属实则按规定给予奖励。 -/
structure Article9Handling where
  timedReply : Bool
  confidentialPersonalInfo : Bool
  rewardUnderRules : Bool
  deriving DecidableEq

def article9Handling (named substantiated : Bool) : Article9Handling :=
  ⟨named, named, substantiated⟩

theorem article9_namedUnsubstantiatedReport :
    article9Handling true false = ⟨true, true, false⟩ := rfl

example : article9Handling true true = ⟨true, true, true⟩ := by decide
example : article9Handling false false = ⟨false, false, false⟩ := by decide

/- 原文
第四十条　建设单位在办理房屋所有权首次登记手续时，应当向不动产登记行政主管部门出具房屋白蚁预防的证明文件。建设单位未提供证明文件的，不动产登记行政主管部门应当书面告知房屋安全行政主管部门，但不得将证明材料作为不动产登记的申请要件。
-/

/- 房屋所有权首次登记的白蚁预防证明。办理首次登记时建设单位应出具证明。未提供则登记主管部门应书面告知房屋安全行政主管部门，证明材料不得成为申请要件。 -/
structure Article40ProofHandling where
  developerMustProduce : Bool
  registryMustNotifyInWriting : Bool
  proofIsApplicationRequirement : Bool
  deriving DecidableEq

def article40ProofHandling (firstRegistration proofProvided : Bool) : Article40ProofHandling :=
  ⟨firstRegistration, firstRegistration && !proofProvided, false⟩

theorem article40_missingProofRequiresNotice :
    article40ProofHandling true false = ⟨true, true, false⟩ := rfl

example : article40ProofHandling true true = ⟨true, false, false⟩ := by decide
example : article40ProofHandling false false = ⟨false, false, false⟩ := by decide

end LocalLaw.«江苏省».«南京市».«南京市房屋使用安全管理条例»
