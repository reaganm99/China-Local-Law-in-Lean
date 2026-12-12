import Std

/- 《广西壮族自治区精神卫生条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区精神卫生条例»

/- 原文
第十二条　自治区人民政府应当推动全区心理健康服务平台建设，为社会公众提供心理咨询、心理援助等服务。设区的市应当设立二十四小时心理援助热线，心理援助热线号码应当向社会公布。
各级人民政府和县级以上人民政府有关部门制定的突发事件应急预案，应当包括心理援助的内容。县级以上人民政府卫生健康部门应当建立突发事件心理危机干预专业队伍，并适时演练，根据需要及时开展心理危机干预工作。
-/

/- 第一款设区市热线。设区的市应设立二十四小时心理援助热线，并将号码向社会公布。 -/
def cityHotline (established : Prop) (dailyHours : Nat) (numberPublic : Prop) : Prop :=
  established ∧ dailyHours = 24 ∧ numberPublic

theorem cityHotline_iff (established numberPublic : Prop) (dailyHours : Nat) :
    cityHotline established dailyHours numberPublic ↔
      (established ∧ numberPublic) ∧ dailyHours = 24 := by
  constructor
  · rintro ⟨existsHotline, allDay, published⟩
    exact ⟨⟨existsHotline, published⟩, allDay⟩
  · rintro ⟨⟨existsHotline, published⟩, allDay⟩
    exact ⟨existsHotline, allDay, published⟩

example : cityHotline True 24 True := by unfold cityHotline; decide
example : ¬ cityHotline True 23 True := by unfold cityHotline; decide
example : ¬ cityHotline True 24 False := by unfold cityHotline; decide

/- 原文
第三十七条　县级以上人民政府民政、卫生健康、医疗保障、教育、住房城乡建设、人力资源社会保障等部门应当按照各自职责对符合条件的精神障碍患者提供相应的社会救助。
精神障碍患者合法权益受到侵害，符合司法救助条件的，公安机关、人民检察院、人民法院应当依法为其提供司法救助；符合法律援助条件的，法律援助机构应当依法为其提供法律援助。
-/

/- 第二款司法救助和法律援助。精神障碍患者合法权益受侵害时，司法救助和法律援助分别依其条件由对应机关或机构提供。 -/
def judicialReliefDue (rightsInfringed eligible : Prop) : Prop :=
  rightsInfringed ∧ eligible

def legalAidDue (rightsInfringed eligible : Prop) : Prop :=
  rightsInfringed ∧ eligible

theorem bothLegalSupports_iff (rightsInfringed reliefEligible aidEligible : Prop) :
    judicialReliefDue rightsInfringed reliefEligible ∧ legalAidDue rightsInfringed aidEligible ↔
      rightsInfringed ∧ reliefEligible ∧ aidEligible := by
  constructor
  · rintro ⟨⟨infringed, relief⟩, ⟨_, aid⟩⟩
    exact ⟨infringed, relief, aid⟩
  · rintro ⟨infringed, relief, aid⟩
    exact ⟨⟨infringed, relief⟩, ⟨infringed, aid⟩⟩

example : judicialReliefDue True True ∧ ¬ legalAidDue True False := by
  unfold judicialReliefDue legalAidDue
  decide
example : ¬ judicialReliefDue False True ∧ ¬ legalAidDue False True := by
  unfold judicialReliefDue legalAidDue
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区精神卫生条例»
