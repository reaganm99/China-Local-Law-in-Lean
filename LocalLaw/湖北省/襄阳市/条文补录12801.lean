import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第十九条（节选）　下列区域禁止设置建筑垃圾消纳场所：（一）生态保护红线区域、自然保护地；（二）永久基本农田集中区域和公益林；（三）饮用水水源保护区；（四）河流、湖泊、水库、渠道等水域保护区；（五）地下水集中供水水源地及补给区；（六）法律、法规规定的其他区域。
列举禁令的行为命中
-/
def check_98cb4917326c_19 : Rule :=
  ⟨"下列区域禁止设置建筑垃圾消纳场所：", .prohibited, ["生态保护红线区域、自然保护地", "永久基本农田集中区域和公益林", "饮用水水源保护区", "河流、湖泊、水库、渠道等水域保护区", "地下水集中供水水源地及补给区", "法律、法规规定的其他区域"]⟩
theorem rule_98cb4917326c_19 (e : Evidence) :
    confirmed check_98cb4917326c_19 e = true ↔ e.sameCase = true ∧ e.common check_98cb4917326c_19.head = .yes ∧
      (∃ s ∈ check_98cb4917326c_19.items, matched check_98cb4917326c_19 e s = true) ∧
      (requiresAll check_98cb4917326c_19.mode = true → ∀ s ∈ check_98cb4917326c_19.items, accounted check_98cb4917326c_19 e s = true) :=
  confirmed_iff check_98cb4917326c_19 e
set_option maxRecDepth 4096 in
example : tests check_98cb4917326c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第二十七条（节选）　鼓励依法开展下列有利于长渠遗产传承、利用的活动：（一）依托长渠遗产发展休闲观光农业、文旅产业，打造兼具现代灌溉功能和历史文化功能的农田水利生态风光区；开展研学活动，推进长渠遗产与其他地域特色文化融合发展；（二）开设与长渠遗产保护相关的博物馆、展览馆、遗产公园、观光游览区等展示体验场所；（三）开展与长渠遗产有关的文艺创作、文创产品开发和宣传推介；（四）依托长渠遗产开展爱国主义教育、中华优秀传统文化教育和水情教育；（五）其他有利于长渠遗产传承、利用的活动。
列举事项的分项归属
-/
def check_43be02072cd9_27 : Rule :=
  ⟨"鼓励依法开展下列有利于长渠遗产传承、利用的活动：", .candidate, ["依托长渠遗产发展休闲观光农业、文旅产业，打造兼具现代灌溉功能和历史文化功能的农田水利生态风光区；开展研学活动，推进长渠遗产与其他地域特色文化融合发展", "开设与长渠遗产保护相关的博物馆、展览馆、遗产公园、观光游览区等展示体验场所", "开展与长渠遗产有关的文艺创作、文创产品开发和宣传推介", "依托长渠遗产开展爱国主义教育、中华优秀传统文化教育和水情教育", "其他有利于长渠遗产传承、利用的活动"]⟩
theorem rule_43be02072cd9_27 (e : Evidence) :
    confirmed check_43be02072cd9_27 e = true ↔ e.sameCase = true ∧ e.common check_43be02072cd9_27.head = .yes ∧
      (∃ s ∈ check_43be02072cd9_27.items, matched check_43be02072cd9_27 e s = true) ∧
      (requiresAll check_43be02072cd9_27.mode = true → ∀ s ∈ check_43be02072cd9_27.items, accounted check_43be02072cd9_27 e s = true) :=
  confirmed_iff check_43be02072cd9_27 e
set_option maxRecDepth 4096 in
example : tests check_43be02072cd9_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
