import Std

/- 《齐齐哈尔市殡葬管理条例》
齐齐哈尔市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612879308a368e
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市殡葬管理条例»

/- 原文
第七条　无人认领的遗体，由公安机关确认身份或者办理相关手续后，通知当地民政部门运送。
患传染病死亡者和高度腐烂的遗体，按照有关规定处理后，应当及时火化。
-/

/- 第一款，无人认领遗体的通知程序。无人认领且公安机关已经确认身份或办理相关手续时，由公安机关通知当地民政部门运送。 -/
def notifyLocalCivilAffairs (unclaimed identityConfirmed proceduresHandled : Bool) : Bool :=
  unclaimed && (identityConfirmed || proceduresHandled)
theorem notifyAfterProcedures (identityConfirmed : Bool) :
    notifyLocalCivilAffairs true identityConfirmed true = true := by
  cases identityConfirmed <;> rfl
example : notifyLocalCivilAffairs true true false = true := rfl
example : notifyLocalCivilAffairs true false false = false := rfl
example : notifyLocalCivilAffairs false true false = false := rfl

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市殡葬管理条例»
