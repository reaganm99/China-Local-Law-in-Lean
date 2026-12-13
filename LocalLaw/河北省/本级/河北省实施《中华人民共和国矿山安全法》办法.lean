import Std

/- 《河北省实施《中华人民共和国矿山安全法》办法》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286e65292ca5
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国矿山安全法》办法»

/- 原文
第二十条　矿山安全监督员必须认真履行矿山安全监督职责并严格遵守下列规定：
（一）执行职务时，必须出示《矿山安全监督员证》；
（二）定期对管辖区内的矿山企业作业现场进行安全检查，发现违反矿山安全法律、法规的行为，应当要求矿山企业或有关人员立即改正或者限期整改，必要时发出《矿山安全监督指令书》；
（三）发现有危及职工人身安全的紧急险情时，应当要求矿山企业在危险区域内立即停止作业，撤出作业人员并采取有效措施予以处理；
（四）不得与受其监督的矿山企业和个体采矿户有任何直接、间接的利益关系；
（五）不得泄露执行职务时所接触的矿山企业的商业秘密和技术资料。
-/

/- 第四项。监督员与受其监督的矿山企业、个体采矿户不得有直接或者间接利益关系 -/
def violatesInterestRule (supervised direct indirect : Bool) : Bool :=
  supervised && (direct || indirect)

theorem indirectInterestViolates :
    violatesInterestRule true false true = true := by decide

example : violatesInterestRule true true false = true := by decide
example : violatesInterestRule true false false = false := by decide
example : violatesInterestRule false true true = false := by decide

/- 原文
第二十四条　实施《中华人民共和国矿山安全法》第四十条规定的处罚，罚款数额按《中华人民共和国矿山安全法实施条例》第五十二条规定执行。
实施《中华人民共和国矿山安全法》第四十三条规定的处罚，罚款数额按《中华人民共和国矿山安全法实施条例》第五十三条规定执行。
-/

/- 两款罚款数额的转引。实施矿山安全法第四十条、第四十三条规定的处罚时，罚款数额分别按实施条例第五十二条、第五十三条执行 -/
def referencedFineArticle : Nat → Option Nat
  | 40 => some 52
  | 43 => some 53
  | _ => none

theorem fineReferencesDiffer :
    referencedFineArticle 40 ≠ referencedFineArticle 43 := by decide

example : referencedFineArticle 40 = some 52 := by decide
example : referencedFineArticle 43 = some 53 := by decide
example : referencedFineArticle 42 = none := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国矿山安全法》办法»
