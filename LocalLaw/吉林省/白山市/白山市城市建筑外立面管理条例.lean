import Std

/- 《白山市城市建筑外立面管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2018-04-08，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例»

/- 原文
第十四条　禁止在建筑外立面上擅自刻画、涂写、喷涂、胶贴等行为。
-/

/- 建筑外立面刻画、涂写、喷涂、胶贴。在建筑外立面实施列举行为且属擅自实施时，触发本条禁令。 -/
def facadeMarkingProhibited (onFacade listedAct authorized : Bool) : Bool :=
  onFacade && listedAct && !authorized

theorem unauthorizedFacadeMarkingProhibited (onFacade listedAct authorized : Bool)
    (hFacade : onFacade = true) (hAct : listedAct = true)
    (hAuth : authorized = false) :
    facadeMarkingProhibited onFacade listedAct authorized = true := by
  simp [facadeMarkingProhibited, hFacade, hAct, hAuth]

example : facadeMarkingProhibited true true false = true := by decide
example : facadeMarkingProhibited true true true = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市建筑外立面管理条例»
