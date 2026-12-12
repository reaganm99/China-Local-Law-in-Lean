import Std

/- 《浙江省统计工作监督管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省统计工作监督管理条例»

/- 原文
第八条　统计工作监督管理的范围是：
（一）填报统计资料是否准确、及时、全面；
（二）制发统计调查表是否依法定程序经过审查、批准或备案；
（三）统计资料是否依法定权限统一管理；
（四）公布统计资料是否依法定程序经过核定和批准；
（五）管理、使用、公布统计资料是否符合保密规定；
（六）调动统计人员是否按国家规定征求统计机构和统计负责人意见或征得同意；
（七）统计机构和统计人员依法行使统计调查、统计报告和统计监督等职权是否受到妨碍；
（八）其他执行统计法律、法规的情况。
-/

/- 统计资料填报监督。填报统计资料分别检查准确性、及时性和全面性 -/
def filingChecksPass (accurate timely complete : Bool) : Bool :=
  accurate && timely && complete

theorem timelyAccurateButIncomplete : filingChecksPass true true false = false := by
  rfl

example : filingChecksPass true true true = true := by
  rfl

example : filingChecksPass true false true = false := by
  rfl

/- 原文
第十六条　对违反统计法律、法规，应当予以处分的人员，县级以上人民政府统计机构可以向有关部门、单位提出处分建议；有关部门、单位应当依法及时处理。
-/

/- 统计违法处分建议。有统计违法且应予处分时，县级以上政府统计机构可以向有关部门、单位提出处分建议 -/
def mayRecommendDiscipline
    (countyLevelOrHigher statisticalViolation disciplineWarranted : Bool) : Bool :=
  countyLevelOrHigher && statisticalViolation && disciplineWarranted

theorem belowCountyCannotRecommend :
    mayRecommendDiscipline false true true = false := by
  rfl

example : mayRecommendDiscipline true true true = true := by
  rfl

example : mayRecommendDiscipline true true false = false := by
  rfl

end LocalLaw.«浙江省».«本级».«浙江省统计工作监督管理条例»
