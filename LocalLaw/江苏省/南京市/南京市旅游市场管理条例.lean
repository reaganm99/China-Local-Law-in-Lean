import Std

/- 《南京市旅游市场管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2004-07-06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
-/

namespace LocalLaw.«江苏省».«南京市».«南京市旅游市场管理条例»

/- 原文
第二十一条　旅游景区、景点应当设置符合国家标准且规范合理的公共信息图形标志。
禁止在景区、景点内圈地占点，妨碍旅游者观景、摄影。
-/

/- 旅游景区、景点的公共信息图形标志。公共信息图形标志须符合国家标准，并且规范合理。 -/
def publicSignsComply (meetsNationalStandards isProper isReasonable : Bool) : Bool :=
  meetsNationalStandards && isProper && isReasonable

theorem standardFailurePreventsSignCompliance (isProper isReasonable : Bool) :
    publicSignsComply false isProper isReasonable = false := by
  cases isProper <;> cases isReasonable <;> decide

example : publicSignsComply true true true = true := by decide
example : publicSignsComply true true false = false := by decide

/- 原文
第二十七条　旅游者合法权益受到侵害时，可以选择下列方式解决：
（一）与旅游经营者协商解决；
（二）向旅游管理等有关部门或者消费者协会投诉；
（三）依据仲裁协议申请仲裁机构仲裁；
（四）依法向人民法院提起诉讼。
-/

/- 旅游者合法权益受到侵害后的解决方式。本条列出协商、投诉、依据仲裁协议申请仲裁和依法起诉。模型将仲裁协议及起诉是否合法作为独立输入。 -/
inductive ResolutionRoute where
  | negotiation | complaint | arbitration | lawsuit

def resolutionAvailable (rightsViolated hasArbitrationAgreement lawfulSuit : Bool)
    (route : ResolutionRoute) : Bool :=
  rightsViolated && (match route with
    | .negotiation | .complaint => true
    | .arbitration => hasArbitrationAgreement
    | .lawsuit => lawfulSuit)

theorem arbitrationRequiresAgreement (rightsViolated lawfulSuit : Bool) :
    resolutionAvailable rightsViolated false lawfulSuit .arbitration = false := by
  cases rightsViolated <;> rfl

example : resolutionAvailable true true false .arbitration = true := by decide
example : resolutionAvailable true false true .arbitration = false := by decide
example : resolutionAvailable true false true .lawsuit = true := by decide

end LocalLaw.«江苏省».«南京市».«南京市旅游市场管理条例»


/- 《南京市旅游市场管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2004-07-06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
-/

namespace LocalLaw.«江苏省».«南京市».«南京市旅游市场管理条例».Extra15

/- 原文
第十五条　旅游经营者依法自主经营，有权拒绝违反法律、法规规定的收费和摊派，有权拒绝旅游者违反法律、法规和社会公德以及超出旅游合同约定内容的要求。
-/

/- 全文。旅游经营者可拒绝违法收费摊派及违法、违背公德或超合同要求。 -/
def tourOperationRefusal15 (tourOperator unlawfulFee unlawfulApportionment unlawfulDemand publicMoralsViolation exceedsContract : Bool) : Bool := tourOperator && (unlawfulFee || unlawfulApportionment || unlawfulDemand || publicMoralsViolation || exceedsContract)
theorem tourOperationRefusal15Positive : tourOperationRefusal15 true false false false false true = true := rfl
example : tourOperationRefusal15 true false false false false true = true := rfl
example : tourOperationRefusal15 false false false false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市旅游市场管理条例».Extra15
