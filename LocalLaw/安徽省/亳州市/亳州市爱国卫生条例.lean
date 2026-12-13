import Std

/- 《亳州市爱国卫生条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08508593b2aee
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市爱国卫生条例»

/- 原文
第七条　农（集）贸市场应当实施标准化建设，科学设置市场功能分区，实行生熟分离、干湿分离；活禽销售区域应当相对独立设置，逐步实现市场无活禽交易。落实定期清洗消毒制度，维护市场及周边环境卫生。
早市、夜市等临时便民市场应当落实清扫保洁制度，划定临时停车区域，保障周边市容环境卫生、交通秩序和群众正常生活秩序。
-/

/- 第二款临时便民市场的属地秩序义务。早市、夜市等临时便民市场应落实清扫保洁制度、划定临时停车区域，并保障周边市容环境卫生、交通秩序和群众正常生活秩序。 -/
def temporaryMarketCompliant
    (temporaryMarket cleaning parking surroundings traffic normalLife : Bool) : Bool :=
  !temporaryMarket || (cleaning && parking && surroundings && traffic && normalLife)

theorem temporaryMarketRequiresParkingArea (cleaning parking surroundings traffic normalLife : Bool)
    (hCompliant : temporaryMarketCompliant true cleaning parking surroundings traffic normalLife = true) :
    parking = true := by
  cases parking
  · simp [temporaryMarketCompliant] at hCompliant
  · rfl

example : temporaryMarketCompliant true true true true true true = true := by decide
example : temporaryMarketCompliant true true false true true true = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市爱国卫生条例»
