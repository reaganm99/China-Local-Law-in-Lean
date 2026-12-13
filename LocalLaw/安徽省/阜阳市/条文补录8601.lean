import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十三条（节选）　除法律、法规、国务院决定规定的中介服务事项外，不得以任何形式要求申请人委托中介服务机构开展服务或者提供相关中介服务材料。
禁止事项明示除外核对
-/
def check_3c6a2eefc720_13 : Rule :=
  ⟨"", .ban, "以任何形式要求申请人委托中介服务机构开展服务或者提供相关中介服务材料", "法律、法规、国务院决定规定的中介服务事项"⟩
theorem rule_3c6a2eefc720_13 (e : Evidence) :
    (review check_3c6a2eefc720_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3c6a2eefc720_13.exception = .yes) ∧
    (review check_3c6a2eefc720_13 e = ordinary check_3c6a2eefc720_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3c6a2eefc720_13.exception = .no ∧ e.happened check_3c6a2eefc720_13.action = .yes) :=
  ⟨exception_iff check_3c6a2eefc720_13 e, main_iff check_3c6a2eefc720_13 e⟩
example : tests check_3c6a2eefc720_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《阜阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61
原文节选
第三十七条（节选）　禁止在本市市区建成区、县（市）人民政府所在地镇（街道）建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_9747cfaed074_37 : Rule :=
  ⟨"", .ban, "在本市市区建成区、县（市）人民政府所在地镇（街道）建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_9747cfaed074_37 (e : Evidence) :
    (review check_9747cfaed074_37 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9747cfaed074_37.exception = .yes) ∧
    (review check_9747cfaed074_37 e = ordinary check_9747cfaed074_37.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9747cfaed074_37.exception = .no ∧ e.happened check_9747cfaed074_37.action = .yes) :=
  ⟨exception_iff check_9747cfaed074_37 e, main_iff check_9747cfaed074_37 e⟩
example : tests check_9747cfaed074_37 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
