import Std

/- 《黄南藏族自治州黄河支流保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2025-12-12，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州黄河支流保护条例»

/- 原文
第十一条　任何单位和个人都有保护黄河支流的义务，有权对违反本条例规定的违法行为进行投诉和举报。
自治州、县（市）人民政府及其有关部门应当向社会公布违法行为投诉举报的渠道，对举报人的信息予以保密，保护举报人的合法权益。
-/

/- 第二款，投诉举报管理。相关政府和部门应公布渠道、保密举报人信息并保护其合法权益。 -/
def reportingSupport (channelsOpen identityKeptConfidential rightsProtected : Prop) : Prop :=
  channelsOpen ∧ identityKeptConfidential ∧ rightsProtected

theorem reporting_support_requires_rights_protection
    (channelsOpen identityKeptConfidential rightsProtected : Prop)
    (h : reportingSupport channelsOpen identityKeptConfidential rightsProtected) :
    rightsProtected :=
  h.2.2

example : reportingSupport True True True := by simp [reportingSupport]

example : ¬ reportingSupport True False True := by simp [reportingSupport]

/- 原文
第二十条　自治州、县（市）人民政府林业和草原主管部门应当以洮河源国家湿地公园、泽库泽曲国家湿地公园等为重点区域开展湿地保护和恢复、湿地监测与退化湿地治理等工作，保障黄河支流生态系统稳定。
在湿地范围内依法从事旅游、种植、畜牧、水产养殖等利用活动，应当避免改变湿地的自然状况，并采取措施减轻对湿地生态功能的不利影响。
-/

/- 第二款，湿地内依法利用。以已在湿地范围内依法开展的利用活动为前提，要求避免改变自然状况并采取减轻生态功能不利影响的措施。 -/
def wetlandUseRequirements (naturalConditionPreserved mitigatingMeasuresTaken : Prop) :
    Prop :=
  naturalConditionPreserved ∧ mitigatingMeasuresTaken

theorem mitigation_alone_is_insufficient (naturalConditionPreserved mitigatingMeasuresTaken : Prop)
    (h : ¬ naturalConditionPreserved) :
    ¬ wetlandUseRequirements naturalConditionPreserved mitigatingMeasuresTaken :=
  fun requirements => h requirements.1

example : wetlandUseRequirements True True := by simp [wetlandUseRequirements]

example : ¬ wetlandUseRequirements True False := by simp [wetlandUseRequirements]

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州黄河支流保护条例»
