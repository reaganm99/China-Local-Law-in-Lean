import Std

/- 《南平市海绵城市建设管理条例》
南平市人民代表大会常务委员会 · 索引公布日 2023-04-07，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
-/

namespace LocalLaw.«福建省».«南平市».«南平市海绵城市建设管理条例»

/- 原文
第二十五条　海绵城市设施运营维护单位应当依法履行下列维护管理责任：
（一）建立健全海绵城市设施维护管理制度和操作规程，配备专人管理；
（二）对海绵城市设施进行登记，对隐蔽建设和存在安全风险的海绵城市设施进行标识；
（三）开展日常监测、巡查、养护和维修，保障海绵城市设施正常运行；
（四）法律法规规定的其他责任。
-/

/- 运营维护单位的设施登记和标识。设施应登记，隐蔽建设或存在安全风险的设施还应标识 -/
def meetsRegistrationAndMarking (hidden risky registered marked : Bool) : Bool :=
  registered && (!(hidden || risky) || marked)

theorem registrationAloneRequiresVisibleAndSafe (hidden risky : Bool) :
    meetsRegistrationAndMarking hidden risky true false = (!hidden && !risky) := by
  cases hidden <;> cases risky <;> decide

example : meetsRegistrationAndMarking false true true true = true := by decide
example : meetsRegistrationAndMarking true false true false = false := by decide
example : meetsRegistrationAndMarking false false false true = false := by decide

end LocalLaw.«福建省».«南平市».«南平市海绵城市建设管理条例»
