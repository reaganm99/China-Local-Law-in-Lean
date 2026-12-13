import Std

/- 《本溪市城市房屋室内装饰装修管理条例》
本溪市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280328ba44d1
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市房屋室内装饰装修管理条例»

/- 原文
第十八条　禁止下列房屋进行室内装饰装修：
（一）经鉴定为C、D级危险房屋的；
（二）纳入征收范围的；
（三）司法机关依法查封和进入仲裁、诉讼程序的。
-/

/- 城市房屋室内装饰装修的禁止情形。危险房屋、纳入征收范围的房屋，以及被依法查封并已进入仲裁或诉讼程序的房屋，禁止室内装修。 -/
def renovationBarred (dangerousGradeCD inExpropriation lawfullySeized inProceeding : Bool) : Bool :=
  dangerousGradeCD || inExpropriation || (lawfullySeized && inProceeding)

theorem seizureWithProceedingBarsRenovation (dangerousGradeCD inExpropriation : Bool) :
    renovationBarred dangerousGradeCD inExpropriation true true = true := by
  cases dangerousGradeCD <;> cases inExpropriation <;> decide

example : renovationBarred false false true false = false := by decide
example : renovationBarred false true false false = true := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市房屋室内装饰装修管理条例»
