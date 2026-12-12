import Std

/- 《宁波市节约能源条例》
宁波市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280e576f4ebe
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市节约能源条例»

/- 原文
第十一条　依法实行固定资产投资项目节能评估和审查制度。对年综合耗能超过国家和省、市规定限额的新建、改建、扩建和更新改造的固定资产投资项目，应当进行节能评估和审查。未经节能评估和审查的项目以及不符合强制性节能标准的项目，投资主管部门不得批准或者核准建设。
-/

/- 建设批准或者核准的节能限制。将节能评估、节能审查和符合强制性节能标准分别设为条件，适用于应进行节能评估和审查的固定资产投资项目 -/
def approvalBarredByArticle11 (assessmentRequired assessed reviewed standardsMet : Bool) : Bool :=
  !standardsMet || (assessmentRequired && (!assessed || !reviewed))

theorem mandatoryStandardsStillRequired (assessmentRequired : Bool) :
    approvalBarredByArticle11 assessmentRequired true true false = true := by
  rfl

example : approvalBarredByArticle11 true true false true = true := by
  rfl

example : approvalBarredByArticle11 true true true true = false := by
  rfl

/- 原文
第四十四条　违反本条例第二十六条第二款规定，商品房业主或非业主使用人未按照住宅使用说明书的要求使用房屋，在装修时损坏住宅保温层等节能设施的，由建设行政主管部门责令其限期改正。
-/

/- 装修损坏节能设施的责令限期改正。限于商品房业主或者非业主使用人，合并未按住宅使用说明书使用及装修时损坏节能设施两项事实 -/
def correctionOrderRequired (commercialHousingOwnerOrUser followedInstructions
    damagedDuringRenovation : Bool) : Bool :=
  commercialHousingOwnerOrUser && !followedInstructions && damagedDuringRenovation

theorem coveredRenovationRequiresCorrectionOrder :
    correctionOrderRequired true false true = true := by
  rfl

example : correctionOrderRequired true false false = false := by
  rfl

example : correctionOrderRequired true true true = false := by
  rfl

end LocalLaw.«浙江省».«宁波市».«宁波市节约能源条例»
