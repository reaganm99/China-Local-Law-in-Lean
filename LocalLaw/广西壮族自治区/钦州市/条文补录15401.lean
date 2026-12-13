import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十九条（节选）　鼓励通过以下方式依法合理利用传统建筑：（一）开办博物馆、纪念馆、村史馆；（二）设立非物质文化遗产传习、展示场所；（三）设立传统文化教育基地、建筑文化实训基地、文化创意产业基地；（四）开办传统作坊、传统商铺、中医中药馆；（五）开办农家旅馆、特色民宿；（六）其他有利于传统建筑保护的利用方式。
连续编号分项核对·列举事项的分项归属
-/
def check_7e4f1afb9755_29 : Rule :=
  ⟨"鼓励通过以下方式依法合理利用传统建筑：", .candidate, ["开办博物馆、纪念馆、村史馆", "设立非物质文化遗产传习、展示场所", "设立传统文化教育基地、建筑文化实训基地、文化创意产业基地", "开办传统作坊、传统商铺、中医中药馆", "开办农家旅馆、特色民宿", "其他有利于传统建筑保护的利用方式"]⟩
theorem rule_7e4f1afb9755_29 (e : Evidence) :
    confirmed check_7e4f1afb9755_29 e = true ↔ e.sameCase = true ∧ e.common check_7e4f1afb9755_29.head = .yes ∧
      (∃ s ∈ check_7e4f1afb9755_29.items, matched check_7e4f1afb9755_29 e s = true) ∧
      (requiresAll check_7e4f1afb9755_29.mode = true → ∀ s ∈ check_7e4f1afb9755_29.items, accounted check_7e4f1afb9755_29 e s = true) :=
  confirmed_iff check_7e4f1afb9755_29 e
set_option maxRecDepth 4096 in
example : tests check_7e4f1afb9755_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第九条（节选）　村民委员会、居民委员会可以根据当地实际情况，将下列事项纳入村规民约、居民公约：（一）爱护农村饮水工程设施、饮用水水源涵养林、饮用水水源保护区警示标志和防护设施的行为规范；（二）维护饮用水水源保护区、农村饮用水水源保护范围以及周边环境卫生的行为规范；（三）倡导爱护饮用水水源的行为，制止、举报影响饮用水水源安全的行为；（四）违反饮用水水源保护村规民约、居民公约的处理措施；（五）其他加强饮用水水源管理，确保饮用水水源安全的行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_6f5d7de4f754_9 : Rule :=
  ⟨"村民委员会、居民委员会可以根据当地实际情况，将下列事项纳入村规民约、居民公约：", .candidate, ["爱护农村饮水工程设施、饮用水水源涵养林、饮用水水源保护区警示标志和防护设施的行为规范", "维护饮用水水源保护区、农村饮用水水源保护范围以及周边环境卫生的行为规范", "倡导爱护饮用水水源的行为，制止、举报影响饮用水水源安全的行为", "违反饮用水水源保护村规民约、居民公约的处理措施", "其他加强饮用水水源管理，确保饮用水水源安全的行为规范"]⟩
theorem rule_6f5d7de4f754_9 (e : Evidence) :
    confirmed check_6f5d7de4f754_9 e = true ↔ e.sameCase = true ∧ e.common check_6f5d7de4f754_9.head = .yes ∧
      (∃ s ∈ check_6f5d7de4f754_9.items, matched check_6f5d7de4f754_9 e s = true) ∧
      (requiresAll check_6f5d7de4f754_9.mode = true → ∀ s ∈ check_6f5d7de4f754_9.items, accounted check_6f5d7de4f754_9 e s = true) :=
  confirmed_iff check_6f5d7de4f754_9 e
set_option maxRecDepth 4096 in
example : tests check_6f5d7de4f754_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
