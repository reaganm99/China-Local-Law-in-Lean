import Std

/- 《杭州市湿地保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市湿地保护条例»

/- 原文
第十七条　本市严格控制占用湿地。
国家重要湿地和省级重要湿地的占用管控，按照国家和省的有关规定执行。
禁止占用市级湿地、县级湿地，市级以上重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等除外。
建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用，并采取必要措施减轻对湿地生态功能的不利影响。
建设项目规划选址、选线审批或者核准时，涉及一般湿地的，应当征求所在地区、县（市）林业主管部门的意见，其中涉及市级湿地的，还应当征求市林业主管部门的意见。
涉及湿地的建设项目，建设单位编制的建设项目环境影响评价文件应当包括湿地生态功能影响评价，并制定相应的湿地保护方案，生态环境主管部门在批准占用湿地的建设项目环境影响评价文件前，应当征求林业主管部门的意见。
-/

/- 第五款规划选址选线审批或核准的征求意见。涉及一般湿地须征求所在地的区县级林业主管部门意见，涉及市级湿地还须征求市林业主管部门意见 -/
def sitingForestryOpinions (sitingApprovalOrVerification involvesGeneralWetland
    involvesMunicipalWetland : Bool) : Bool × Bool :=
  (sitingApprovalOrVerification && (involvesGeneralWetland || involvesMunicipalWetland),
   sitingApprovalOrVerification && involvesMunicipalWetland)

theorem municipalWetlandRequiresBothOpinions (involvesGeneralWetland : Bool) :
    sitingForestryOpinions true involvesGeneralWetland true = (true, true) := by
  cases involvesGeneralWetland <;> rfl

example : sitingForestryOpinions true true false = (true, false) := rfl
example : sitingForestryOpinions false true true = (false, false) := rfl

/- 原文
第三十一条　违反本条例第十八条规定，建设单位未按照规定恢复或者建设湿地的，由林业主管部门责令限期恢复、建设湿地；逾期未改正的，由林业主管部门委托他人代为履行，所需费用由建设单位承担，并按照占用湿地面积每平方米二百元以上一千元以下处以罚款。
-/

/- 违反第十八条恢复或建设义务且逾期未改正的罚款幅度。占用面积按整平方米计的示例中，罚款区间为占用面积分别乘以每平方米二百元和一千元，包含两端 -/
def restorationFineBounds (failedRequiredRestorationOrConstruction overdueUncorrected : Bool)
    (occupiedSquareMeters : Nat) : Option (Nat × Nat) :=
  if failedRequiredRestorationOrConstruction && overdueUncorrected then
    some (200 * occupiedSquareMeters, 1000 * occupiedSquareMeters)
  else none

theorem overdueFineLowerBound (occupiedSquareMeters lower upper : Nat)
    (bounds : restorationFineBounds true true occupiedSquareMeters = some (lower, upper)) :
    lower = 200 * occupiedSquareMeters := by
  have amounts := Option.some.inj bounds
  exact (congrArg Prod.fst amounts).symm

example : restorationFineBounds true true 15 = some (3000, 15000) := rfl
example : restorationFineBounds true false 15 = none := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市湿地保护条例»


/- 《杭州市湿地保护条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市湿地保护条例».Extra26

/- 原文
第二十六条　市和区、县（市）林业主管部门负责湿地范围内野生动物疫源疫病监测防控的组织、实施、监督和管理工作，因生物防疫需要在湿地范围内投放药物的，林业主管部门应当会同其他有关部门进行论证，采取安全预防措施，避免对湿地生物资源造成危害。
-/

/- 湿地野生动物疫病管理职权。市县区林业主管部门负责湿地野生动物疫病监测防控的组织、实施和监督管理 -/
def wetlandForestryOversightAuthority (municipalOrDistrictCountyForestryAuthority withinWetland wildlifeDiseaseOversight : Bool) : Bool :=
  municipalOrDistrictCountyForestryAuthority && withinWetland && wildlifeDiseaseOversight

theorem wetlandForestryOversightAuthorityBoundary :
    wetlandForestryOversightAuthority true true true = true ∧ wetlandForestryOversightAuthority true true false = false := by decide

example : wetlandForestryOversightAuthority true true true = true := by decide
example : wetlandForestryOversightAuthority true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市湿地保护条例».Extra26
