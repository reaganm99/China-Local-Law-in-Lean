import Std

/- 《漯河市城市市容和环境卫生管理条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市城市市容和环境卫生管理条例»

/- 原文
第十二条　市容和环境卫生责任主体的责任：
（一）保持市容整洁，无占道经营、店外经营、乱贴乱画、乱挂乱晒、乱摆乱放、乱发宣传品、违规设置牌匾等情形；
（二）保持环境卫生清洁，无暴露垃圾、粪便、污水污迹、渣土、杂草、蚊蝇孳生，水域无明显聚集漂浮物和污染物；
（三）保持市容和环境卫生设施整洁、完好；
（四）遇有降雪结冰，及时清除；
（五）市、县（区）人民政府确定的其他责任。
-/

/- 责任主体的五类责任。市容和环境卫生应当保持清洁，设施应整洁完好，遇降雪结冰应及时清除，并履行地方政府确定的其他责任。 -/
def dutiesMet (appearance sanitation facilities snowOrIce timelyClearance otherDutiesMet : Bool) : Bool :=
  appearance && sanitation && facilities && (!snowOrIce || timelyClearance) && otherDutiesMet

theorem untimelyClearanceFails (appearance sanitation facilities otherDutiesMet : Bool) :
    dutiesMet appearance sanitation facilities true false otherDutiesMet = false := by
  simp [dutiesMet]

example : dutiesMet true true true true true true = true := by decide
example : dutiesMet true true true true false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市城市市容和环境卫生管理条例»
