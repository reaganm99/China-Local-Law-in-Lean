import Std

/- 《日照市物业管理条例》
日照市人民代表大会常务委员会 · 索引公布日 2024-11-25，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
-/

namespace LocalLaw.«山东省».«日照市».«日照市物业管理条例»

/- 原文
第二十条　前期物业服务期间，建设单位已经注销或者无法履行相关义务，但是尚未成立业主大会的，物业服务人应当自退出物业服务区域六个月前书面告知业主以及物业所在地乡镇人民政府、街道办事处。
乡镇人民政府、街道办事处应当在物业服务人退出前，依法组织业主决定管理模式。
-/

/- 第一款退出前书面告知的触发及期限。前期物业服务期间，建设单位注销或无法履责且业主大会尚未成立时，物业服务人须提前六个月向规定对象书面告知 -/
def exitNoticeRequired (preliminary deregistered unable assemblyEstablished : Bool) : Bool :=
  preliminary && (deregistered || unable) && !assemblyEstablished

def sixMonthWrittenNotice
    (ownersNotified townshipOrSubdistrictNotified inWriting : Bool) (monthsBeforeExit : Nat) :
    Bool :=
  ownersNotified && townshipOrSubdistrictNotified && inWriting && decide (6 ≤ monthsBeforeExit)

theorem noticeTriggerExcludesEstablishedAssembly (preliminary deregistered unable : Bool) :
    exitNoticeRequired preliminary deregistered unable true = false := by
  simp [exitNoticeRequired]

example : exitNoticeRequired true false true false = true := by decide
example : sixMonthWrittenNotice true true true 6 = true := by decide
example : sixMonthWrittenNotice true true true 5 = false := by decide
example : sixMonthWrittenNotice true false true 6 = false := by decide

/- 原文
第五十八条　业主、物业使用人不得违反法律、法规以及管理规约、临时管理规约，将住宅（含车库、储藏室）改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约以外，应当经有利害关系的业主一致同意。
-/

/- 第一款住宅改变为经营性用房的条件。业主和物业使用人不得违规改变住宅用途，业主改变住宅用途还须取得利害关系业主的一致同意 -/
def residentialBusinessConversionMeetsArticle
    (owner compliesWithLaws compliesWithCovenants unanimousInterestedOwners : Bool) : Bool :=
  compliesWithLaws && compliesWithCovenants && (!owner || unanimousInterestedOwners)

theorem ownerConversionRequiresUnanimousConsent (laws covenants : Bool) :
    residentialBusinessConversionMeetsArticle true laws covenants false = false := by
  simp [residentialBusinessConversionMeetsArticle]

example : residentialBusinessConversionMeetsArticle true true true true = true := by decide
example : residentialBusinessConversionMeetsArticle true true false true = false := by decide

end LocalLaw.«山东省».«日照市».«日照市物业管理条例»
