import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第五条（节选）　依法设置、使用无线电台和研制、生产、进口、销售、维修无线电发射设备的，其合法权益依法予以保护。
地方事项的权利保障与职责
-/
-- 针对条文明列的合法活动核对权益保护范围，不涉及设备操作。
def legitimateInterest_e46d7b36361b_5 (listedStationActivity listedEquipmentActivity lawfulActivity legitimateRight : Bool) : Bool :=
  (listedStationActivity || listedEquipmentActivity) && lawfulActivity && legitimateRight
theorem rule_e46d7b36361b_5 : legitimateInterest_e46d7b36361b_5 false true true true = true ∧ legitimateInterest_e46d7b36361b_5 false true false true = false := by decide
example : legitimateInterest_e46d7b36361b_5 false true true true = true := by decide
example : legitimateInterest_e46d7b36361b_5 false true false true = false := by decide
example : legitimateInterest_e46d7b36361b_5 true false false true = false := by decide
example : legitimateInterest_e46d7b36361b_5 false false true true = false := by decide

end LocalLaw.Supplement
