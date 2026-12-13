import Std

/- 《深圳市食用农产品安全条例》
深圳市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市食用农产品安全条例»

/- 原文
第八条　从事动物饲养、经营和动物产品生产、经营活动应当依法向动物防疫监督机构申请动物防疫合格证。
-/

/- 动物防疫合格证申请。动物饲养、经营或动物产品生产、经营者应向动物防疫监督机构申请动物防疫合格证。 -/
def diseaseCertificateApplicationRequired
    (raising tradingAnimals producingAnimalProducts tradingAnimalProducts : Bool) : Bool :=
  raising || tradingAnimals || producingAnimalProducts || tradingAnimalProducts
theorem animalProductTradeRequiresApplication :
    diseaseCertificateApplicationRequired false false false true = true := by decide
example : diseaseCertificateApplicationRequired true false false false = true := by decide
example : diseaseCertificateApplicationRequired false false false false = false := by decide

/- 原文
第十一条　畜禽屠宰场的环境卫生、屠宰加工过程和废弃物的处置，应当符合相关卫生标准和技术规范的要求。
动物养殖场、畜禽屠宰场发现经检疫不合格或者病死、死因不明的动物及其产品、染疫动物的排泄物，应当送交指定场所进行无害化处理。
其他农产品生产场所发现有前款情形的，生产者应当在动物防疫监督机构的指导下进行无害化处理，或者送交指定场所进行无害化处理。
-/

/- 屠宰场标准合规条件。屠宰场的环境卫生、加工过程与废弃物处置均应符合卫生标准及技术规范。 -/
def slaughterhouseMeetsArticle11FirstParagraph
    (environment processing waste : Bool) : Bool :=
  environment && processing && waste
theorem wasteComplianceIsRequired (environment processing : Bool) :
    slaughterhouseMeetsArticle11FirstParagraph environment processing false = false := by
  cases environment <;> cases processing <;> decide
example : slaughterhouseMeetsArticle11FirstParagraph true true true = true := by decide
example : slaughterhouseMeetsArticle11FirstParagraph false true true = false := by decide

/- 原文
第十八条　进入各类农产品经营场所的农产品，供货人应当提供每批次农产品的合格证明或者相关检验、检疫合格证明，以及证明农产品来源的票证，并保存原件或者复印件。
-/

/- 农产品入场票证。每批须有合格证明或者相关检验、检疫合格证明，同时提供来源票证并留存原件或复印件。 -/
def batchDocumentsMeetArticle18
    (batchCertificate inspectionCertificate originDocument originalKept copyKept : Bool) : Bool :=
  (batchCertificate || inspectionCertificate) && originDocument && (originalKept || copyKept)
theorem missingOriginDocumentFailsArticle18
    (batchCertificate inspectionCertificate originalKept copyKept : Bool) :
    batchDocumentsMeetArticle18 batchCertificate inspectionCertificate false originalKept copyKept =
      false := by cases batchCertificate <;> cases inspectionCertificate <;>
        cases originalKept <;> cases copyKept <;> decide
example : batchDocumentsMeetArticle18 false true true false true = true := by decide
example : batchDocumentsMeetArticle18 true false true false false = false := by decide

/- 原文
第二十七条　违反本条例第八条规定，未依法取得动物防疫合格证从事动物饲养、经营和动物产品生产、经营活动的，由动物防疫监督机构依照有关法律法规规定处罚。
-/

/- 无证经营的处罚机关。未依法取得证件且从事本条所列活动的，由动物防疫监督机构依法处罚。 -/
def article27EnforcementTriggered (coveredActivity hasCertificate : Bool) : Bool :=
  coveredActivity && !hasCertificate
theorem certificatePrecludesArticle27Trigger (coveredActivity : Bool) :
    article27EnforcementTriggered coveredActivity true = false := by cases coveredActivity <;> decide
example : article27EnforcementTriggered true false = true := by decide
example : article27EnforcementTriggered false false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市食用农产品安全条例»
