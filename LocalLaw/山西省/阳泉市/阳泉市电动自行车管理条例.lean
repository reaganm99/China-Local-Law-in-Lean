import Std

/- 《阳泉市电动自行车管理条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市电动自行车管理条例»

/- 原文
第三十三条　电动自行车停放影响行人和车辆正常通行的，公安机关交通管理部门可以将其拖移、搬离至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放，并及时告知电动自行车所有权人在限期内领取。
-/

/- 电动自行车停放影响正常通行。拖移或搬离可选两类停放地点，并应及时告知所有权人限期领取。 -/
def compliantRelocation (obstructsPassage nonObstructingSite designatedSite timelyOwnerNotice : Bool) : Bool :=
  obstructsPassage && (nonObstructingSite || designatedSite) && timelyOwnerNotice

theorem relocation_requires_notice (obstructsPassage nonObstructingSite designatedSite : Bool) :
    compliantRelocation obstructsPassage nonObstructingSite designatedSite false = false := by
  simp [compliantRelocation]

example : compliantRelocation true false true true = true := by decide
example : compliantRelocation true false false true = false := by decide
example : compliantRelocation false true true true = false := by decide

/- 原文
第三十八条　对违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门应当坚持教育为主，处罚与教育相结合，指出违法行为，给予口头警告后放行。
-/

/- 电动自行车轻微违法处理。违法情节轻微且不影响道路通行时，指出违法行为并给予口头警告后放行。 -/
def warningReleaseApplies (violation minor affectsPassage : Bool) : Bool :=
  violation && minor && !affectsPassage

theorem obstruction_excludes_warning_release (violation minor : Bool) :
    warningReleaseApplies violation minor true = false := by
  simp [warningReleaseApplies]

example : warningReleaseApplies true true false = true := by decide
example : warningReleaseApplies true false false = false := by decide
example : warningReleaseApplies false true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市电动自行车管理条例»
