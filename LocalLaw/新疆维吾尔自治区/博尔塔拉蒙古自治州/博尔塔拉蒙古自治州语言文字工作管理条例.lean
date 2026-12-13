import Std

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
博尔塔拉蒙古自治州人民代表大会常务委员会 · 索引公布日 2017-06-21，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州语言文字工作管理条例»

/- 原文
第六条　国家通用语言文字、蒙古语言文字、维吾尔语言文字为自治州通用语言文字。
-/

/- 自治州通用语言文字的法定列举。。列举国家通用、蒙古和维吾尔语言文字。 -/
inductive LanguageKind where
  | national | mongolian | uyghur | other

def commonLanguage : LanguageKind → Bool
  | .national | .mongolian | .uyghur => true
  | .other => false

theorem other_not_common : commonLanguage .other = false := rfl

example : commonLanguage .uyghur = true := rfl
example : commonLanguage .other = false := rfl

/- 原文
第十六条　乡（镇）以上人民代表大会和村（居）民委员会的换届选举，印制选民证、选民名单、候选人名单、选票、当选证书等文本，在使用国家通用语言文字和蒙古语言文字的同时，根据需要选用其他少数民族语言文字中的一种。
-/

/- 有关换届选举印制文本的语言文字要求。。国家通用语言文字及蒙古语言文字均需使用。需要时另选一种其他少数民族语言文字。 -/
def electionTextLanguages (national mongolian needed : Bool) (additional : Nat) : Bool :=
  national && mongolian && (!needed || additional == 1)

theorem needed_language_cannot_be_omitted :
    electionTextLanguages true true true 0 = false := rfl

example : electionTextLanguages true true true 1 = true := rfl
example : electionTextLanguages true true true 2 = false := rfl

/- 原文
第十八条　有下列情形之一的，应当在使用规范国家通用语言文字、蒙古语言文字的同时，根据需要选用其他通用语言文字。
（一）单位名称、门牌、印章、证件、公文和印有单位名称的信笺、信封等用字；
（二）公共场所、公用设施以及公共服务行业的名称牌、指示牌、标识牌、招牌、说明书、宣传材料等用字；
（三）公益广告等用字；
（四）自治州行政区域内地名用字，县（市、管理委员会）和乡（镇、场）、村（队）界线上设立的界桩用字；
（五）铁路、公路、民航站名等用字；
（六）其他社会用字。
-/

/- 单位名称用字的语言文字要求。。使用规范国家通用语言文字及蒙古语言文字，有需要时另选其他通用语言文字。 -/
def entityNameLanguages (standardNational mongolian needed additionalCommon : Bool) : Bool :=
  standardNational && mongolian && (!needed || additionalCommon)

theorem needed_common_language_cannot_be_omitted :
    entityNameLanguages true true true false = false := rfl

example : entityNameLanguages true true false false = true := rfl
example : entityNameLanguages true true true false = false := rfl

/- 原文
第二十七条　对依照本条例作出的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
-/

/- 对依本条例作出行政处罚不服的救济途径。。对该处罚不服时可依法申请复议或提起行政诉讼。 -/
inductive Remedy where
  | review | litigation

def penaltyRemedy (underRegulation contests lawfulReview lawfulLitigation : Bool)
    (remedy : Remedy) : Bool :=
  underRegulation && contests && (match remedy with
    | .review => lawfulReview
    | .litigation => lawfulLitigation)

theorem review_independent_of_litigation (lawfulLitigation : Bool) :
    penaltyRemedy true true true lawfulLitigation .review = true := rfl

example : penaltyRemedy true true false true .litigation = true := rfl
example : penaltyRemedy true false true true .review = false := rfl

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«博尔塔拉蒙古自治州语言文字工作管理条例»
