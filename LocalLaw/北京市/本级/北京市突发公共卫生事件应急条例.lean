import Std

/-
《北京市突发公共卫生事件应急条例》 · 2020年9月25日通过，自公布之日起施行
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
-/

namespace LocalLaw.«北京市».«突发公共卫生事件应急»

/- 原文
第十二条　市、区人民政府作出应对突发公共卫生事件的决定、命令，应当报本级人民代表大会常务委员会备案；突发公共卫生事件应急处置结束后，应当向本级人民代表大会常务委员会作出专项工作报告。
-/

-- 仅建模市、区政府备案和作出专项工作报告的触发条件。两个手续均以本级人大常委会为接收机关。
@[reducible]
def meetsLegislativeOversight
    (decisionOrOrderMade responseEnded filedWithStandingCommittee
      specialReportToStandingCommittee : Bool) : Prop :=
  (decisionOrOrderMade = true → filedWithStandingCommittee = true) ∧
  (responseEnded = true → specialReportToStandingCommittee = true)

theorem decisionAndEndRequireBothProcedures (filed reported : Bool) :
    meetsLegislativeOversight true true filed reported ↔
      filed = true ∧ reported = true := by
  simp [meetsLegislativeOversight]

example : meetsLegislativeOversight true true true true := by decide
example : ¬ meetsLegislativeOversight true true false true := by decide
example : ¬ meetsLegislativeOversight true true true false := by decide
example : meetsLegislativeOversight true false true false := by decide

end LocalLaw.«北京市».«突发公共卫生事件应急»
