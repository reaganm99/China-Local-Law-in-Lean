import Std

/- 《三亚市乡村民宿促进和管理条例》
三亚市人民代表大会常务委员会 · 索引公布日 2021-06-30，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市乡村民宿促进和管理条例»

/- 原文
第二十九条　区旅游文化主管部门应当统筹协调有关部门按照各自职责，通过"双随机、一公开"监管、跨部门联合监管等方式，加强对乡村民宿经营活动的事中事后监管，发现乡村民宿未按照有关规定办理开办手续、不符合法定经营条件或者存在其他违法经营行为的，依照有关法律、法规的规定进行处理。
-/

/- 区旅游文化主管部门统筹协调事中事后监管及发现违法经营后的处理。区旅游文化主管部门应当统筹协调有关部门按各自职责，通过双随机、一公开监管、跨部门联合监管等方式加强事中事后监管。发现未按规定办理开办手续、不符合法定经营条件或其他违法经营行为时，依照有关法律、法规处理。 -/
def districtRuralHomestayOversightRequirements
    (foundMissingStartupProcedures foundUnmetOperatingConditions
      foundOtherUnlawfulOperation : Bool) : List String :=
  ["统筹协调有关部门按照各自职责，通过双随机、一公开监管、跨部门联合监管等方式加强事中事后监管"] ++
    (if foundMissingStartupProcedures || foundUnmetOperatingConditions ||
        foundOtherUnlawfulOperation then
      ["依照有关法律、法规处理"]
    else [])

theorem processingRequiredWhenOperatingConditionsUnmet
    (foundMissingStartupProcedures foundOtherUnlawfulOperation : Bool) :
    "依照有关法律、法规处理" ∈
      districtRuralHomestayOversightRequirements foundMissingStartupProcedures true
        foundOtherUnlawfulOperation := by
  cases foundMissingStartupProcedures <;> simp [districtRuralHomestayOversightRequirements]

example : "依照有关法律、法规处理" ∈
    districtRuralHomestayOversightRequirements true false false := by decide

example : "依照有关法律、法规处理" ∈
    districtRuralHomestayOversightRequirements false false true := by decide

example : "依照有关法律、法规处理" ∉
    districtRuralHomestayOversightRequirements false false false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市乡村民宿促进和管理条例»
