import Std

/- 《驻马店市电梯安全管理条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2024-08-21，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市电梯安全管理条例»

/- 原文
第二十三条　住宅小区电梯的改造、修理、更新以及加装视频监控设施、配置备用电源或者电梯自动救援操作装置，需要使用专项维修资金的，依照有关规定核准并拨付。
-/

/- 住宅小区符合本条范围的电梯项目使用专项维修资金。属于列举事项且需要使用专项维修资金时，依有关规定核准并拨付。 -/
def fundProcedureRequired (residential listedWork needsSpecialFunds : Bool) : Bool :=
  residential && listedWork && needsSpecialFunds

theorem no_fund_procedure_without_need (residential listedWork : Bool) :
    fundProcedureRequired residential listedWork false = false := by
  cases residential <;> cases listedWork <;> decide

example : fundProcedureRequired true true true = true := by decide
example : fundProcedureRequired true false true = false := by decide

/- 原文
第三十三条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依据本条例做好本辖区电梯安全管理工作。
-/

/- 市政府设立的开发区管理机构承担电梯管理工作。以市政府授权和本辖区为条件，依条例开展管理工作。 -/
def delegatedDistrictDuty (establishedByCity authorized byTerritory : Bool) : Bool :=
  establishedByCity && authorized && byTerritory

theorem no_district_duty_without_authorization (establishedByCity byTerritory : Bool) :
    delegatedDistrictDuty establishedByCity false byTerritory = false := by
  cases establishedByCity <;> cases byTerritory <;> decide

example : delegatedDistrictDuty true true true = true := by decide
example : delegatedDistrictDuty true true false = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市电梯安全管理条例»
