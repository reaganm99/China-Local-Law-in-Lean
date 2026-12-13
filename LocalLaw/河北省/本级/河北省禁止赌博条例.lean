import Std

/- 《河北省禁止赌博条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128772c41351b
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
-/

namespace LocalLaw.«河北省».«本级».«河北省禁止赌博条例»

/- 原文
第五条　村民委员会、居民委员会等基层群众性自治组织负有对村民、居民进行禁止赌博的宣传教育责任，并把禁止赌博的内容列入村规民约、街规民约，经常予以检查。
-/

/- 基层群众性自治组织职责。宣传教育、将禁赌内容纳入适用规约及经常检查均属明列职责 -/
def grassrootsDuties (education includedInRules regularInspections : Bool) : Bool :=
  education && includedInRules && regularInspections

theorem educationAloneDoesNotFulfillDuties (education : Bool) :
    grassrootsDuties education false true = false ∧
      grassrootsDuties education true false = false := by
  cases education <;> decide

example : grassrootsDuties true true true = true := by decide
example : grassrootsDuties true true false = false := by decide

/- 原文
第十八条　参与赌博有下列情节之一的，可以从轻、减轻或者免予处罚：
（一）主动交代赌博行为，并表示悔改的；
（二）检举他人赌博的；
（三）受他人胁迫、诱骗而赌博的；
（四）其他法律、法规规定可以从轻、减轻或者免予处罚的。
-/

/- 参与赌博时可适用的宽减情节。主动交代并表示悔改、检举、受胁迫或诱骗、其他法定情节中有一项即可进入裁量范围 -/
def discretionaryLeniency (participated disclosed remorse reported coerced deceived
    otherLegalGround : Bool) : Bool :=
  participated && ((disclosed && remorse) || reported || coerced || deceived || otherLegalGround)

theorem disclosurePathRequiresRemorse (remorse : Bool) :
    discretionaryLeniency true true remorse false false false false = remorse := by
  cases remorse <;> decide

example : discretionaryLeniency true true true false false false false = true := by decide
example : discretionaryLeniency true true false false false false false = false := by decide
example : discretionaryLeniency true false false false false true false = true := by decide

end LocalLaw.«河北省».«本级».«河北省禁止赌博条例»
