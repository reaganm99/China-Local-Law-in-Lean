import Std

/-
《普洱市古茶树资源保护条例》 · 2018年4月3日公布，2018年7月1日施行
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
-/

namespace LocalLaw.«云南省».«普洱市».«普洱市古茶树资源保护条例»

/- 原文 · 第十五条
第十五条　单位或者个人在古茶树资源保护范围内依法建设建筑物、构筑物或者其他工程，在进行项目规划、设计、施工时，应当对古茶树资源采取避让或者保护措施。
-/

structure Measures where
  avoidance : Bool
  protection : Bool

def takesMeasure (measures : Measures) : Bool :=
  measures.avoidance || measures.protection

/-- 输入为在保护范围内依法建设的项目，各阶段分别判断。 -/
def meetsArticleFifteen (planning design construction : Measures) : Bool :=
  takesMeasure planning && takesMeasure design && takesMeasure construction

theorem missingDesignMeasuresFails (planning construction : Measures) :
    meetsArticleFifteen planning ⟨false, false⟩ construction = false := by
  simp [meetsArticleFifteen, takesMeasure]

example : meetsArticleFifteen ⟨true, false⟩ ⟨false, true⟩ ⟨true, true⟩ = true := by decide
example : meetsArticleFifteen ⟨true, true⟩ ⟨false, false⟩ ⟨true, true⟩ = false := by decide

end LocalLaw.«云南省».«普洱市».«普洱市古茶树资源保护条例»
