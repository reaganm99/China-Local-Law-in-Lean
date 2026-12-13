import Std

/- 《滨州市渤海老区革命遗址遗迹保护条例》
滨州市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市渤海老区革命遗址遗迹保护条例»

/- 原文
第一条　为了加强革命遗址遗迹的保护管理，发挥革命遗址遗迹的爱国主义和革命传统教育作用，传承和弘扬"不屈不挠、艰苦奋斗、顾全大局、无私奉献"的老渤海精神，根据《中华人民共和国文物保护法》《烈士褒扬条例》《山东省文物保护条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举条例保护管理、教育和精神传承的目标。 -/
inductive ProtectionAim where | management | education | heritage | parking
def isProtectionAim : ProtectionAim → Bool
  | .parking => false
  | _ => true
theorem includesEducationAndHeritage :
    isProtectionAim .education = true ∧ isProtectionAim .heritage = true := by decide
example : isProtectionAim .management = true := by decide
example : isProtectionAim .parking = false := by decide

/- 原文
第三条　本条例所称革命遗址遗迹是指本市行政区域内渤海老区形成的各种与新民主主义革命有关的遗址、遗迹和纪念设施。主要包括：
（一）重要机构原址、旧址；
（二）重要人物故居、旧居及其原址、活动地；
（三）重要事件、重大战斗原址、遗址、遗迹；
（四）具有重要影响的烈士事迹发生地、纪念设施；
（五）与渤海革命老区有关的各类纪念馆、展览馆、基地等纪念设施。
-/

/- 革命遗址遗迹地域和历史要件。本市行政区域、渤海老区形成及新民主主义革命关联共同构成要件。 -/
def meetsSiteCriteria (inCity formedInOldArea linkedToRevolution : Bool) : Bool :=
  inCity && formedInOldArea && linkedToRevolution
theorem revolutionaryConnectionRequired (city oldArea : Bool) :
    meetsSiteCriteria city oldArea false = false := by cases city <;> cases oldArea <;> decide
example : meetsSiteCriteria true true true = true := by decide
example : meetsSiteCriteria false true true = false := by decide

/- 原文
第十七条　革命遗址遗迹保护单位保护管理责任人享有接受培训、阅读相关法律法规及政策文件、参与制定保护方案和申请资助修缮等权利。
-/

/- 保护管理责任人权利。责任人享有培训、阅读文件、参与制定方案和申请资助修缮等权利。 -/
inductive ProtectionActivity where
  | training | readingDocuments | planning | applyingForRepairFunding | receivingRepairFunding
def isListedRight (responsible : Bool) (activity : ProtectionActivity) : Bool :=
  responsible && (match activity with
    | .receivingRepairFunding => false
    | _ => true)
theorem repairFundingApplicationListed :
    isListedRight true .applyingForRepairFunding = true := by decide
example : isListedRight true .planning = true := by decide
example : isListedRight true .receivingRepairFunding = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市渤海老区革命遗址遗迹保护条例»
