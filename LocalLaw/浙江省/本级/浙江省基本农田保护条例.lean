import Std

/- 《浙江省基本农田保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb136e2877b9
-/

namespace LocalLaw.«浙江省».«本级».«浙江省基本农田保护条例»

/- 原文
第七条　符合国务院《基本农田保护条例》第十条规定的耕地应当划入基本农田保护区。
土地开发、整理后建成的标准农田和新增加的连片耕地、良种繁育基地以及其他按规定需要实行特殊保护的耕地，可以划入基本农田保护区。
-/

/- 第一款、第二款。符合所引国务院条例条款的耕地应划入。对第二款列举的耕地识别可划入情形，未覆盖的情形在模型中留空 -/
inductive InclusionRule where
  | required | permitted | unspecified

def inclusionRule
    (meetsStateCouncilArticle10 developedStandardFarmland newlyAddedContiguousFarmland
      breedingBase otherwiseNeedsSpecialProtection : Bool) : InclusionRule :=
  if meetsStateCouncilArticle10 then .required
  else if developedStandardFarmland || newlyAddedContiguousFarmland ||
      breedingBase || otherwiseNeedsSpecialProtection then .permitted
  else .unspecified

theorem mandatoryInclusionTakesPrecedence
    (standard contiguous breeding special : Bool) :
    inclusionRule true standard contiguous breeding special = .required := rfl

example : inclusionRule false true false false false = .permitted := rfl
example : inclusionRule false false false false false = .unspecified := rfl

/- 原文
第十一条　基本农田保护区一经划定，任何单位和个人不得擅自改变或者占用。国家和省人民政府批准立项的能源、交通、水利、军事设施等重点建设项目选址，确实无法避开基本农田保护区，需要占用基本农田，涉及农用地转用或者征用土地的，应当经省人民政府审核同意后，报国务院批准。其中涉及占用蔬菜生产基地的，报省人民政府审核前，应当征得省农业行政主管部门的同意。
建设项目占用基本农田经依法批准后，当地人民政府应当依法修改土地利用总体规划和基本农田保护规划，并补充划入数量和质量相当的基本农田。补充划入基本农田工作由省人民政府土地行政主管部门会同农业行政主管部门监督实施和验收。
-/

/- 第二款补划要求。建设项目占用基本农田经依法批准后，补充划入的基本农田应在数量和质量上均与占用地相当 -/
def replacementMeetsComparability (comparableQuantity comparableQuality : Bool) : Bool :=
  comparableQuantity && comparableQuality

theorem comparableQualityCannotReplaceQuantity :
    replacementMeetsComparability false true = false := rfl

example : replacementMeetsComparability true true = true := rfl
example : replacementMeetsComparability true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省基本农田保护条例»
