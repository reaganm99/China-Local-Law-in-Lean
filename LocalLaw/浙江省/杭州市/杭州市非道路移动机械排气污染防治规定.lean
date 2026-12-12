import Std

/- 《杭州市非道路移动机械排气污染防治规定》
杭州市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-10-13
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市非道路移动机械排气污染防治规定»

/- 原文
第二十条　违反本规定第十二条第二款规定，承包单位未对进入作业现场的非道路移动机械编码登记信息和大气污染物排放信息进行核验并将核验情况上传至非道路移动机械排气管理信息系统的，由生态环境、城乡建设、交通运输、规划和自然资源、水行政、城市绿化等部门在各自职责范围内责令改正，按照作业现场未核验的非道路移动机械数量处以每台一千元罚款。
-/

/- 承包单位现场核验违法情形的罚款计算。对第十二条第二款所涉违法情形中的作业现场未核验机械按每台一千元计罚 -/
def contractorFineYuan (uncheckedOnSite : Nat) : Nat :=
  uncheckedOnSite * 1000

theorem eachAdditionalUncheckedMachineAddsOneThousand (uncheckedOnSite : Nat) :
    contractorFineYuan (uncheckedOnSite + 1) = contractorFineYuan uncheckedOnSite + 1000 := by
  simp [contractorFineYuan, Nat.add_mul]

example : contractorFineYuan 3 = 3000 := by decide
example : contractorFineYuan 2 ≠ 1000 := by decide
example : contractorFineYuan 0 = 0 := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市非道路移动机械排气污染防治规定»
