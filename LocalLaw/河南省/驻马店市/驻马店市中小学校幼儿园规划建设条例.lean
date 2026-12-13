import Std

/- 《驻马店市中小学校幼儿园规划建设条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2021-06-28，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市中小学校幼儿园规划建设条例»

/- 原文
第十一条　各乡（镇）人民政府所在地至少规划建设一所公办幼儿园、一所公办小学和一所公办初中。
县（区）人民政府应当根据学龄人口变动情况，在边远农村合理规划设置小学教学点、寄宿制学校。
-/

/- 第一款。乡镇政府所在地分别达到三类公办学校的最低规划建设数量 -/
def meetsTownMinimum (kindergarten primary junior : Nat) : Bool :=
  (kindergarten >= 1) && (primary >= 1) && (junior >= 1)

theorem zeroPrimaryFails (kindergarten junior : Nat) :
    meetsTownMinimum kindergarten 0 junior = false := by
  simp [meetsTownMinimum]

example : meetsTownMinimum 1 1 1 = true := by decide
example : meetsTownMinimum 2 1 0 = false := by decide

/- 原文
第十三条　经批准的中小学校、幼儿园专项规划，任何单位和个人不得擅自变更。
因国家和省重大建设工程或者经评估确需变更的，应当按照
法定程序报批、备案，并向社会公布。
-/

/- 第二款。重大工程引起或经评估确需的规划变更履行法定报批、备案与公开程序 -/
def meetsChangeProcedure (majorProject assessedNecessary approved filed published : Bool) : Bool :=
  (majorProject || assessedNecessary) && approved && filed && published

theorem unpublishedChangeFails (project assessment approval filing : Bool) :
    meetsChangeProcedure project assessment approval filing false = false := by
  simp [meetsChangeProcedure]

example : meetsChangeProcedure false true true true true = true := by decide
example : meetsChangeProcedure true false true false true = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市中小学校幼儿园规划建设条例»
