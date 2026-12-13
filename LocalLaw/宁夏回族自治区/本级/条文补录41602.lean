import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二十七条（节选）　畜禽进厂（场）台账登记记录、畜禽屠宰检验过程和畜禽产品检验结果、畜禽产品出厂（场）查验记录、畜禽产品无害化处理情况及其相关凭证保存期限不得少于二年。
查验记录及凭证保存期限
-/
-- 查验记录及凭证保存期限。仅原文明列记录和相关凭证，两年按二十四个完整月表示。
def retentionFloor_1c587638c036_27 (specifiedRecord : Bool) (months : Nat) : Bool :=
  specifiedRecord && decide (24 ≤ months)
theorem rule_1c587638c036_27 : retentionFloor_1c587638c036_27 true 24 = true ∧ retentionFloor_1c587638c036_27 true 23 = false := by decide
example : retentionFloor_1c587638c036_27 true 24 = true := by decide
example : retentionFloor_1c587638c036_27 true 25 = true := by decide
example : retentionFloor_1c587638c036_27 true 23 = false := by decide
example : retentionFloor_1c587638c036_27 false 24 = false := by decide

end LocalLaw.Supplement
