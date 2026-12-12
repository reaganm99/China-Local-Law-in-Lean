import Std

/- 《绍兴市电梯安全管理规定》
绍兴市人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市电梯安全管理规定»

/- 原文
第八条　电梯所有权人应当承担电梯修理、改造、更新、维护保养、检验、检测、日常运行、保险等相关费用。合同另有约定的，从其约定。
电梯所有权人已缴纳物业专项维修资金的，可以在物业专项维修资金中电梯所有权人的分账户列支由其承担的电梯修理、改造、更新以及电梯运行智能化装置、机房环境温度控制设备等费用。
经业主共同决定，利用住宅电梯投放商业广告的收入可以优先用于电梯维护保养、修理和保险等支出。
推行电梯安全责任保险，鼓励保险机构创新电梯安全综合保险产品，提供风险管理服务。
县（市、区）人民政府可以根据本行政区域老旧住宅电梯安全管理的需要，探索建立老旧住宅电梯安全评估及修理、改造、更新等经费筹措补助机制，为其筹措资金提供必要支持。
-/

/- 第二款电梯所有权人分账户列支。按本款列支须已缴纳物业专项维修资金，且费用由该所有权人承担并属于本款规定范围 -/
def mayDrawFromElevatorSubaccount (paid ownerBears coveredExpense : Bool) : Bool :=
  paid && ownerBears && coveredExpense

theorem ineligibleExpenseCannotUseSubaccount (paid ownerBears : Bool) :
    mayDrawFromElevatorSubaccount paid ownerBears false = false := by
  simp [mayDrawFromElevatorSubaccount]

example : mayDrawFromElevatorSubaccount true true true = true := rfl
example : mayDrawFromElevatorSubaccount false true true = false := rfl

/- 原文
第十六条　电梯维护保养单位对维护保养质量负责，并遵守下列规定：
（一）严格执行安全技术规范和相关标准等要求，保证其维护保养的电梯安全技术性能；
（二）确保维护保养人员具有相应资格，在维护保养现场落实安全防护措施，保证作业安全；
（三）公开维护保养项目、内容、时间、责任人以及执行标准、质量目标等信息；
（四）监督维护保养人员严格落实工作质量要求，定期对各维护保养人员的工作质量进行现场检查，确保维护保养记录完整、真实并经电梯使用单位确认；
（五）发现故障或者接到故障通知后，应当及时排除电梯故障，故障难以当场排除的，书面通知电梯使用单位，并采取安全防护措施；
（六）做好应急救援和故障处置记录，如实记载应急救援和故障处置等情况，记录至少保存四年；
（七）规范设置救援点，配备应急救援人员、装备和二十四小时应急救援电话，服从电梯应急救援处置平台指挥调度，保证抵达救援现场时间不超过三十分钟，并及时反馈救援情况；
（八）在维护保养过程中，发现电梯存在严重事故隐患，或者发现使用未经检验、检测以及检验不合格、检测存在较严重不符合安全要求的电梯的，及时向所在地的县（市、区）市场监督管理部门报告；
（九）更换的电梯零部件应当具有产品质量合格证明，安全保护装置应当具有型式试验证明；
（十）不得采用技术手段限制、干扰电梯正常使用，不得取消电梯安全保护功能，影响电梯安全运行；
（十一）未经电梯使用单位书面同意，不得转包、分包或者变相转包、分包维护保养业务；
（十二）法律、法规、安全技术规范和相关标准等规定的其他义务。
-/

/- 第十一项维护保养业务转包或分包。转包、分包及其变相形式未经电梯使用单位书面同意均被禁止 -/
inductive MaintenanceArrangement where
  | direct | transfer | subcontract | disguisedTransfer | disguisedSubcontract

def prohibitedByConsentRule (arrangement : MaintenanceArrangement)
    (writtenConsent : Bool) : Bool :=
  match arrangement with
  | .direct => false
  | .transfer | .subcontract | .disguisedTransfer | .disguisedSubcontract =>
      !writtenConsent

theorem disguisedSubcontractWithoutConsentProhibited :
    prohibitedByConsentRule .disguisedSubcontract false = true := rfl

example : prohibitedByConsentRule .transfer false = true := rfl
example : prohibitedByConsentRule .subcontract true = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市电梯安全管理规定»
