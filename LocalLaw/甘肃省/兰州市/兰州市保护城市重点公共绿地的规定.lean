import Std

/- 《兰州市保护城市重点公共绿地的规定》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286f67c22d8d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市保护城市重点公共绿地的规定»

/- 原文
第二条　本规定适用于本市市区形成一定规模或占据重要位置，需要重点保护的城市公共绿地(含相关设施)。具体包括：
(一)黄河两岸的滨河绿化带；
(二)东方红广场绿地；
(三)文明示范街和标志性道路按规划配置的植物景观；
(四)其他广场、桥头或重要地段超过500平方米的绿地和游园。
前款第(三)、(四)项需要明确具体地点的和以后增加列入本规定保护的城市重点公共绿地，由市人民政府确定并向社会公布。
-/

/- 兰州市市区其他广场、桥头或重要地段的绿地和游园。仅模型化第一款第四项的区位和面积条件，面积须严格超过500平方米。 -/
def meetsOtherGreenSpaceCategory (urban eligibleSite greenSpaceOrPark : Bool)
    (squareMeters : Nat) : Bool :=
  urban && eligibleSite && greenSpaceOrPark && decide (500 < squareMeters)

theorem exactlyFiveHundredExcluded (urban eligibleSite greenSpaceOrPark : Bool) :
    meetsOtherGreenSpaceCategory urban eligibleSite greenSpaceOrPark 500 = false := by
  simp [meetsOtherGreenSpaceCategory]

example : meetsOtherGreenSpaceCategory true true true 501 = true := by decide
example : meetsOtherGreenSpaceCategory true false true 501 = false := by decide

/- 原文
第五条　严禁任何单位和个人占用、出租、转让城市重点公共绿地，改变其用途或者破坏其地形、地貌、水体、植被等；不得在其保护范围内新建与园林景观无关的建(构)筑物和设施。发生上述情形，由城市园林绿化行政主管部门会同城市规划行政主管部门依照有关规定查处。
市政、公用设施建设需要穿越或者临时占用城市重点公共绿地的，须向市城市园林绿化行政主管部门提出申请，经批准并落实恢复绿地和相应的补救措施后方可进行。
-/

/- 市政、公用设施建设确有穿越或临时占用重点公共绿地需要的情形。开工前应向市城市园林绿化行政主管部门申请，并获批准、落实恢复和相应补救措施。 -/
def meetsPublicWorksPrerequisites (applied approved restoration remediation : Bool) : Bool :=
  applied && approved && restoration && remediation

theorem remediationRequiredBeforeWork (applied approved restoration : Bool) :
    meetsPublicWorksPrerequisites applied approved restoration false = false := by
  simp [meetsPublicWorksPrerequisites]

example : meetsPublicWorksPrerequisites true true true true = true := by decide
example : meetsPublicWorksPrerequisites true true false true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市保护城市重点公共绿地的规定»


/- 《兰州市保护城市重点公共绿地的规定》
兰州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286f67c22d8d
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f67c22d8d
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市保护城市重点公共绿地的规定».Extra8

/- 原文
第八条　城市重点公共绿地的日常种植、管护工作，由负责管理的部门向行业和社会招标，确定责任管理单位，并以责任书或合同方式规定相应的权利和义务。
-/

/- 全文。部门招标选定重点公共绿地日常种植管护单位，并以责任书或合同明权责。 -/
def publicGreenTenderAndContract8 (keyPublicGreen managementDepartment tendered responsibleUnit responsibilityDocument contract : Bool) : Bool := keyPublicGreen && managementDepartment && tendered && responsibleUnit && (responsibilityDocument || contract)
theorem publicGreenTenderAndContract8Positive : publicGreenTenderAndContract8 true true true true false true = true := rfl
example : publicGreenTenderAndContract8 true true true true false true = true := rfl
example : publicGreenTenderAndContract8 true true true true false false = false := rfl

end LocalLaw.«甘肃省».«兰州市».«兰州市保护城市重点公共绿地的规定».Extra8
