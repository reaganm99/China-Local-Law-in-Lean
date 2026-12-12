import Std

/- 《南京市农田水利条例》
南京市人民代表大会常务委员会 · 索引公布日 2022-08-08，施行日 2022-08-08
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市农田水利条例»

/- 原文
第十四条　农田水利工程监测、通讯、道路、房屋等管护设施应当与农田水利工程同时设计、同时建设、同时投入使用，其建设资金应当纳入工程概算。
-/

/- 农田水利工程管护设施。管护设施须与工程同时设计、建设和投入使用，建设资金须纳入工程概算。 -/
def article14Compliant (design build use budget : Bool) : Bool :=
  design && build && use && budget

theorem article14_budget_required :
    article14Compliant true true true false = false := by decide

example : article14Compliant true true true true = true := by decide
example : article14Compliant true true false true = false := by decide

/- 原文
第二十三条　农田水利工程符合下列情形之一的，其所有者或者管理主体应当依法向水行政主管部门申请注销登记，并按照有关规定及时处置：
（一）超过设计使用年限，不能使用的；
（二）严重毁坏或者灌溉、排水功能基本丧失，不能使用的；
（三）被其他工程替代或者服务对象的用途发生变化，已无使用必要的；
（四）法律、法规规定的其他情形。
-/

/- 农田水利工程注销与处置。超期或严重毁坏或灌排功能基本丧失，须同时不能使用。被替代或服务对象用途变化，须同时已无使用必要。法律法规规定的其他情形独立触发。 -/
def article23Triggered
    (expired destroyed functionLost unusable replaced purposeChanged unnecessary otherGround : Bool) : Bool :=
  ((expired || destroyed || functionLost) && unusable) ||
  ((replaced || purposeChanged) && unnecessary) || otherGround

theorem article23_expiry_alone_insufficient :
    article23Triggered true false false false false false false false = false := by decide

example : article23Triggered false false false false true false true false = true := by decide
example : article23Triggered false false true true false false false false = true := by decide
example : article23Triggered false false false false true false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市农田水利条例»
