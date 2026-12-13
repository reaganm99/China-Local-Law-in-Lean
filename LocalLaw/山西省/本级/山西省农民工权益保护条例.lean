import Std

/- 《山西省农民工权益保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2007-03-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
-/

namespace LocalLaw.«山西省».«本级».«山西省农民工权益保护条例»

/- 原文
第十六条　农民工与本单位其他职工实行同工同酬。农民工工资的确定和增长与本单位其他职工同等对待。
农民工提供正常劳动后，当月收入除延长工作时间工资，在中班、夜班、高温、低温、井下、有毒有害等特殊工作环境、条件下的津贴，法律、法规和国家规定的福利待遇之外，不得低于当地同行业最低工资标准。
农民工试用期工资不得低于当地最低工资标准。
-/

/- 正常劳动的月收入及试用期工资。将延时工资、特殊津贴和福利与正常劳动计薪分开，试用期另按当地最低工资标准判断。 -/
def monthlyWageMeetsFloor (ordinaryPay overtime specialAllowance benefits industryFloor : Nat) : Bool :=
  decide (industryFloor ≤ ordinaryPay + overtime + specialAllowance + benefits - (overtime + specialAllowance + benefits))

def probationWageMeetsFloor (pay localFloor : Nat) : Bool :=
  decide (localFloor ≤ pay)

theorem excludedPayDoesNotRaiseComparableWage (ordinaryPay overtime specialAllowance benefits industryFloor : Nat) :
    monthlyWageMeetsFloor ordinaryPay overtime specialAllowance benefits industryFloor =
      decide (industryFloor ≤ ordinaryPay) := by
  unfold monthlyWageMeetsFloor
  have h : ordinaryPay + overtime + specialAllowance + benefits -
      (overtime + specialAllowance + benefits) = ordinaryPay := by omega
  rw [h]

example : monthlyWageMeetsFloor 2100 300 100 50 2100 = true := by decide
example : monthlyWageMeetsFloor 2099 300 100 50 2100 = false := by decide
example : probationWageMeetsFloor 1999 2000 = false := by decide

/- 原文
第三十五条　用人单位与农民工建立劳动关系未依法签订劳动合同，或者劳动合同期满后存在劳动关系而未续订劳动合同的，由县级以上人民政府劳动和社会保障部门给予警告，责令限期改正;逾期不改正的，对用人单位按照未签订或者未续订劳动合同人数，每涉及1人500元的标准处以罚款。
-/

/- 逾期未改正的劳动合同罚款。人数分别计入未签和劳动关系仍存在时未续签两类，逾期未改正按每人500元计算。 -/
def contractFine (uncorrectedAfterDeadline : Bool) (unsigned unrenewed : Nat) : Nat :=
  if uncorrectedAfterDeadline then 500 * (unsigned + unrenewed) else 0

theorem noFineWhenCorrected (unsigned unrenewed : Nat) :
    contractFine false unsigned unrenewed = 0 := rfl

example : contractFine true 2 3 = 2500 := by decide
example : contractFine false 2 3 = 0 := by decide

end LocalLaw.«山西省».«本级».«山西省农民工权益保护条例»
