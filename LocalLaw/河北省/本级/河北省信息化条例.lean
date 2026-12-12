import Std

/- 《河北省信息化条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
-/

namespace LocalLaw.«河北省».«本级».«河北省信息化条例»

/- 原文
第二十五条　设计、制造信息产业相关产品，应当采用资源利用率高、易回收处理、有利于环境保护的材料、技术、工艺，限制或者淘汰有毒、有害物质的使用。
-/

/- 信息产业产品设计制造的材料、技术、工艺要求。设计或制造信息产业相关产品时，所采用的材料、技术、工艺须符合资源利用率高、易回收处理和有利于环境保护三项要求 -/
def meetsProductProcessCriteria
    (highResourceEfficiency easyToRecycle environmentallyBeneficial : Bool) : Bool :=
  highResourceEfficiency && easyToRecycle && environmentallyBeneficial

theorem productProcessRequiresRecyclability
    (highResourceEfficiency environmentallyBeneficial : Bool) :
    meetsProductProcessCriteria highResourceEfficiency false environmentallyBeneficial = false := by
  simp [meetsProductProcessCriteria]

example : meetsProductProcessCriteria true true true = true := rfl
example : meetsProductProcessCriteria true true false = false := rfl

/- 原文
第三十九条　政务部门应当提升电子政务服务能力，简化优化办事流程，推进业务协同，促进线上线下融合，为个人和组织提供渠道多样、便捷高效的政务服务。
对能够通过法定证照调用、政务部门数据比对、部门间核查、网络核验等信息化方式获取、核验和替代的证明材料，有关政务部门不得要求个人和组织另行提供纸质材料。除法律、行政法规另有规定外，电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。
-/

/- 政务服务中的电子材料。在法律、行政法规无另行规定时，电子证照或加盖电子印章的电子材料可以作为办理政务服务事项的依据 -/
def usableAsDefaultElectronicBasis
    (electronicCredential sealedElectronicMaterial differentProvision : Bool) : Bool :=
  (electronicCredential || sealedElectronicMaterial) && !differentProvision

theorem differentProvisionDisablesDefaultBasis
    (electronicCredential sealedElectronicMaterial : Bool) :
    usableAsDefaultElectronicBasis electronicCredential sealedElectronicMaterial true = false := by
  simp [usableAsDefaultElectronicBasis]

example : usableAsDefaultElectronicBasis true false false = true := rfl
example : usableAsDefaultElectronicBasis false true false = true := rfl
example : usableAsDefaultElectronicBasis false false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省信息化条例»
