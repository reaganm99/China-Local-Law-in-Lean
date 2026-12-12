import Std

/- 《扬州市旅游促进条例》
扬州市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市旅游促进条例»

/- 原文
第三十一条　市、县（市、区）人民政府应当组织制定、实施旅游国际化行动计划，与境外城市建立旅游协作机制。
旅游经营者应当在显著位置设置规范的公共信息图形符号。公共信息图形符号有文字说明的，除中文外，还应当标注英文以及本地主要客源国文字。
推进扬州泰州机场增开国际航线，扩大入境旅游客源规模。
-/

/- 第二款有文字说明的公共信息图形符号。有文字说明时，须同时标注中文、英文以及本地主要客源国文字 -/
def symbolTextComplies (hasText chinese english mainVisitorLanguages : Bool) : Bool :=
  !hasText || (chinese && english && mainVisitorLanguages)

theorem mainVisitorLanguagesRequired (chinese english : Bool) :
    symbolTextComplies true chinese english false = false := by
  simp [symbolTextComplies]

example : symbolTextComplies true true true true = true := by decide
example : symbolTextComplies true true false true = false := by decide
example : symbolTextComplies false false false false = true := by decide

/- 原文
第四十六条　行业协会、俱乐部、车友会、教育培训机构以及其他召集旅游者的单位和个人，未取得旅行社业务经营许可的，不得从事旅行社经营业务。
-/

/- 召集旅游者的单位和个人从事旅行社经营业务。条文所列行业协会等及其他召集旅游者的单位和个人从事旅行社经营业务须取得旅行社业务经营许可 -/
def violatesTravelBusinessRestriction (covered operates licensed : Bool) : Bool :=
  covered && operates && !licensed

theorem coveredOrganizerNeedsLicense (licensed : Bool) :
    violatesTravelBusinessRestriction true true licensed = false ↔ licensed = true := by
  cases licensed <;> decide

example : violatesTravelBusinessRestriction true true false = true := by decide
example : violatesTravelBusinessRestriction true false false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市旅游促进条例»
