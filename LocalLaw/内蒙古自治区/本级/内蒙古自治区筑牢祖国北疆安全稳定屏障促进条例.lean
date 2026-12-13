import Std

/- 《内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc7f7155428f
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例»

/- 原文
第三十八条　加强社会治理应当坚持和发展新时代“枫桥经验”，按照预防为主、调解优先的原则，促进人民调解、行政调解、司法调解有机衔接，形成矛盾纠纷多元化解的大调解工作格局。
加强矛盾纠纷易发多发领域行业性、专业性人民调解委员会建设，优化完善医患纠纷、劳动人事争议纠纷、交通事故损害赔偿纠纷、消费纠纷、物业服务纠纷、婚恋家事纠纷等人民调解工作机制。
-/

/- 第一款三类调解的衔接。以人民调解、行政调解、司法调解为三类，检验衔接机制的列明覆盖范围。 -/
inductive MediationTrack where
  | peoples | administrative | judicial

def allListedMediationTracksIncluded (included : MediationTrack → Bool) : Bool :=
  included .peoples && included .administrative && included .judicial

theorem coordinationCoversEachMediationTrack (included : MediationTrack → Bool) :
    allListedMediationTracksIncluded included = true ↔ ∀ track, included track = true := by
  simp only [allListedMediationTracksIncluded, Bool.and_eq_true]
  constructor
  · rintro ⟨⟨peoples, administrative⟩, judicial⟩ track
    cases track
    · exact peoples
    · exact administrative
    · exact judicial
  · intro all
    exact ⟨⟨all .peoples, all .administrative⟩, all .judicial⟩

example : allListedMediationTracksIncluded (fun _ => true) = true := rfl
example : allListedMediationTracksIncluded (fun track =>
    match track with | .administrative => false | _ => true) = false := rfl

/- 原文
第五十二条　巩固发展民族团结应当继承和弘扬中华优秀传统文化，加强对非物质文化遗产的调查、保存、传承、传播，推动非物质文化遗产在继承中发展，在发展中继承，促进各民族文化传承保护和创新交融。
-/

/- 非物质文化遗产工作所列四项范围。检验非物质文化遗产工作是否涵盖调查、保存、传承和传播。 -/
def coversHeritageWork (survey preserve transmit disseminate : Bool) : Bool :=
  survey && preserve && transmit && disseminate

theorem heritageProgrammeCoversListedWork (survey preserve transmit disseminate : Bool) :
    coversHeritageWork survey preserve transmit disseminate = true ↔
      survey = true ∧ preserve = true ∧ transmit = true ∧ disseminate = true := by
  simp [coversHeritageWork, and_assoc]

example : coversHeritageWork true true true true = true := rfl
example : coversHeritageWork true false true true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区筑牢祖国北疆安全稳定屏障促进条例»
