import Std

/- 《芜湖铁画保护和发展条例》
芜湖市人民代表大会常务委员会 · 施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖铁画保护和发展条例»

/- 原文
第十八条　市和有关县（区）人民政府应当保护、恢复或者修建反映芜湖铁画历史、体现芜湖铁画特色且与芜湖铁画锻制技艺直接关联的建筑物、场所、遗迹及其附属物，具备条件的应当免费向公众开放。
-/

/- 相关建筑物、场所、遗迹及附属物的免费开放。反映芜湖铁画历史、体现其特色并与锻制技艺直接关联的对象，具备条件时应免费向公众开放 -/
def ironPaintingFreeOpening (reflectsHistory showsFeatures directlyAssociated ready : Bool) : Bool :=
  reflectsHistory && showsFeatures && directlyAssociated && ready

theorem freeOpeningRequiresDirectAssociation (reflectsHistory showsFeatures ready : Bool) :
    ironPaintingFreeOpening reflectsHistory showsFeatures false ready = false := by
  simp [ironPaintingFreeOpening]

example : ironPaintingFreeOpening true true true true = true := by decide
example : ironPaintingFreeOpening true true true false = false := by decide

/- 原文
第二十五条　芜湖铁画锻制技艺代表性传承人、芜湖铁画大师和从事芜湖铁画制作的工艺美术大师创办企业或者建立个人工作室的，享受市和有关县（区）人民政府的创业扶持政策。
-/

/- 市和有关县区的创业扶持。代表性传承人、芜湖铁画大师或者从事芜湖铁画制作的工艺美术大师，在创办企业或建立个人工作室时享受创业扶持政策 -/
def ironPaintingBusinessSupport
    (representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting startsEnterprise opensStudio : Bool) : Bool :=
  (representativeInheritor || wuhuMaster || (artsCraftsMaster && makesWuhuIronPainting)) &&
    (startsEnterprise || opensStudio)

theorem studioQualifiesForBusinessSupport
    (representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting : Bool) :
    ironPaintingBusinessSupport representativeInheritor wuhuMaster artsCraftsMaster makesWuhuIronPainting false true =
      (representativeInheritor || wuhuMaster || (artsCraftsMaster && makesWuhuIronPainting)) := by
  simp [ironPaintingBusinessSupport]

example : ironPaintingBusinessSupport false false true true false true = true := by decide
example : ironPaintingBusinessSupport false false true false true false = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖铁画保护和发展条例»
