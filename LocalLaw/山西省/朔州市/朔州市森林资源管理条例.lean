import Std

/- 《朔州市森林资源管理条例》
朔州市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例»

/- 原文
第二十三条　在符合公益林生态区位保护要求和不影响公益林生态功能的前提下，经科学论证，可以适度开展林下种植、养殖、采集加工以及森林旅游等非木质资源开发利用，法律法规规定禁止开发的区域除外。
县（市、区）人民政府应当根据本行政区域公益林林地资源状况和农民种养传统，制定林下经济发展负面清单，合理确定林下经济发展的产业类别、规模以及利用强度。
-/

/- 公益林非木质资源适度开发利用。建模生态区位保护要求、生态功能不受影响、科学论证、适度开发和禁止开发区域例外。 -/
def moderateDevelopmentAllowed (locationProtected functionUnaffected scientificallyReviewed moderate prohibitedArea : Bool) : Bool :=
  locationProtected && functionUnaffected && scientificallyReviewed && moderate && !prohibitedArea

theorem prohibitedAreaExcludesDevelopment (locationProtected functionUnaffected scientificallyReviewed moderate : Bool) :
    moderateDevelopmentAllowed locationProtected functionUnaffected scientificallyReviewed moderate true = false := by
  simp [moderateDevelopmentAllowed]

example : moderateDevelopmentAllowed true true true true false = true := by decide
example : moderateDevelopmentAllowed true true false true false = false := by decide
example : moderateDevelopmentAllowed true true true true true = false := by decide

/- 原文
第四十二条　违反本条例规定，未完成更新造林任务的，由市、县（市、区）人民政府林业主管部门责令限期完成；逾期未完成的，可以处未完成造林任务所需费用二倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 未完成更新造林任务的罚款。建模责令限期完成后逾期未完成时可处的罚款上限，金额与费用采用相同单位。 -/
def fineWithinProvision (unfinishedAfterDeadline : Bool) (cost fine : Nat) : Bool :=
  unfinishedAfterDeadline && decide (fine ≤ 2 * cost)

theorem twiceCostIsWithinFineCeiling (cost : Nat) :
    fineWithinProvision true cost (2 * cost) = true := by
  simp [fineWithinProvision]

example : fineWithinProvision true 100 200 = true := by decide
example : fineWithinProvision true 100 201 = false := by decide
example : fineWithinProvision false 100 100 = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市森林资源管理条例»
