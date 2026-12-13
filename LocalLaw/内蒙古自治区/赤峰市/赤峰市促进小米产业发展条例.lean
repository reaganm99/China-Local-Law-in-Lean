import Std

/- 《赤峰市促进小米产业发展条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2024-08-06，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市促进小米产业发展条例»

/- 原文
第三十二条　市、旗县区人民政府农牧和市场监督管理等部门负责小米质量安全的监督管理工作，明确种植、收储、加工、销售等管理职责，加强协调配合和执法衔接，及时共享监督管理信息，并按照职责权限向社会发布。
-/

/- 监督管理信息共享及发布。承担监管工作的部门及时共享监管信息，并按职责权限发布 -/
def informationSharing (responsibleOffice oversightInformation : Bool) : Bool :=
  responsibleOffice && oversightInformation

def publicRelease (responsibleOffice oversightInformation authorized : Bool) : Bool :=
  informationSharing responsibleOffice oversightInformation && authorized

theorem publicRelease_iff (d i a : Bool) :
    publicRelease d i a = true ↔ d = true ∧ i = true ∧ a = true := by
  cases d <;> cases i <;> cases a <;> decide

example : publicRelease true true true = true := rfl
example : informationSharing true true = true ∧ publicRelease true true false = false :=
  ⟨rfl, rfl⟩

/- 原文
第三十九条　违反本条例第三十六条第三款规定，冒用地理标志或者销售冒用地理标志的小米的，由市、旗县区人民政府市场监督管理等部门按照职责依据有关法律、法规的规定给予处罚。
-/

/- 冒用地理标志的处罚职责。冒用地理标志或销售冒用地理标志的小米，由有职责的市、旗县区相关部门依法处罚 -/
def markPenalty (competentLocalOffice legalBasis misuse saleWithMisusedMark : Bool) : Bool :=
  competentLocalOffice && legalBasis && (misuse || saleWithMisusedMark)

theorem markPenalty_iff (c b m s : Bool) :
    markPenalty c b m s = true ↔ c = true ∧ b = true ∧ (m = true ∨ s = true) := by
  cases c <;> cases b <;> cases m <;> cases s <;> decide

example : markPenalty true true false true = true := rfl
example : markPenalty true true true false = true := rfl
example : markPenalty true true false false = false := rfl
example : markPenalty false true true false = false := rfl

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市促进小米产业发展条例»
