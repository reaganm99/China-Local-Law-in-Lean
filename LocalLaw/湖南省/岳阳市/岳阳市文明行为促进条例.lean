import Std

/- 《岳阳市文明行为促进条例》
岳阳市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例»

/- 原文
第三十七条　实施本条例第三章规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。
-/

/- 从重处罚裁量。第三章规定的不文明行为存在拒不改正或多次违反情形时，可在法定处罚幅度内从重处罚。 -/
def mayAggravate (chapterThree refuses repeated withinRange : Bool) : Bool :=
  chapterThree && (refuses || repeated) && withinRange

theorem aggravation_alternatives (refuses repeated : Bool) :
    mayAggravate true refuses repeated true = (refuses || repeated) := by
  cases refuses <;> cases repeated <;> rfl

example : mayAggravate true false true true = true := by decide
example : mayAggravate true true true false = false := by decide

/- 原文
第三十九条　因违反本条例规定应当受到行政罚款处罚的，违法行为人自愿参加相关社会服务，有关行政执法部门可以安排其参加相应的社会服务，并根据违法行为人完成社会服务的情况，依法从轻、减轻或者免除对违法行为人的处罚。
-/

/- 自愿社会服务及处罚裁量。对依本条例应受行政罚款且自愿参加相关社会服务的行为人，执法部门可安排服务，并结合完成情况依法裁量。 -/
def mayArrangeService (finedUnderRegulation volunteers : Bool) : Bool :=
  finedUnderRegulation && volunteers

def mayAdjustPenalty (finedUnderRegulation volunteers basedOnCompletion lawful : Bool) : Bool :=
  mayArrangeService finedUnderRegulation volunteers && basedOnCompletion && lawful

theorem service_requires_voluntariness (finedUnderRegulation : Bool) :
    mayArrangeService finedUnderRegulation false = false := by
  cases finedUnderRegulation <;> rfl

example : mayAdjustPenalty true true true true = true := by decide
example : mayAdjustPenalty true true false true = false := by decide

end LocalLaw.«湖南省».«岳阳市».«岳阳市文明行为促进条例»
