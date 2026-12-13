import Std

/- 《河北省畜禽屠宰管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
-/

namespace LocalLaw.«河北省».«本级».«河北省畜禽屠宰管理条例»

/- 原文
第四十三条　畜禽定点屠宰厂（点）应当按照国家统计调查制度的要求，向农业农村主管部门报送畜禽屠宰、畜禽产品销售等相关信息，每年1月底前将上一年度的生产经营情况和管理制度执行情况向县级人民政府农业农村主管部门报告。
县级以上人民政府农业农村主管部门根据日常监督检查和年度检查情况，对年度报告进行复核。
-/

/- 第一款年度报告。报告须于一月底前提交县级农业农村主管部门，并载明上一年度生产经营及管理制度执行情况 -/
def annualReportMeetsRequirements (byEndOfJanuary countyAgricultureDepartment
    priorYearOperations priorYearManagementExecution : Bool) : Bool :=
  byEndOfJanuary && countyAgricultureDepartment &&
    priorYearOperations && priorYearManagementExecution

theorem annualReportRequiresManagementAccount (timely county operations : Bool) :
    annualReportMeetsRequirements timely county operations false = false := by
  simp [annualReportMeetsRequirements]

example : annualReportMeetsRequirements true true true true = true := by decide
example : annualReportMeetsRequirements true true true false = false := by decide

/- 原文
第四十九条　违反本条例规定，未经许可擅自从事畜禽屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收畜禽、畜禽产品、屠宰工具和设备以及违法所得。屠宰牲畜货值金额不足一万元的，并处五万元以上十万元以下的罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下的罚款。屠宰禽类货值金额不足一千元的，并处五千元以上一万元以下的罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下的罚款。
冒用或者使用伪造的畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，依照前款的规定处罚。
畜禽定点屠宰厂（点）出借、转让畜禽定点屠宰证书或者畜禽定点屠宰标志牌的，由设区的市人民政府吊销畜禽定点屠宰证书，收回畜禽定点屠宰标志牌；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，对畜禽定点屠宰厂并处五万元以上十万元以下的罚款；对畜禽定点屠宰点并处五千元以上一万元以下的罚款。
-/

/- 第一款罚款幅度。按牲畜和禽类分别适用一万元、一千元阈值，达到阈值按货值十至二十倍计罚 -/
inductive FineCategory where
  | livestock
  | poultry

def fineRange (category : FineCategory) (value : Nat) : Nat × Nat :=
  let (threshold, fixedRange) := match category with
    | .livestock => (10000, (50000, 100000))
    | .poultry => (1000, (5000, 10000))
  if value < threshold then fixedRange else (10 * value, 20 * value)

theorem fineAtValueThresholds :
    fineRange .livestock 10000 = (100000, 200000) ∧
      fineRange .poultry 1000 = (10000, 20000) := by decide

example : fineRange .poultry 999 = (5000, 10000) := by decide
example : fineRange .livestock 10000 ≠ (50000, 100000) := by decide

end LocalLaw.«河北省».«本级».«河北省畜禽屠宰管理条例»
