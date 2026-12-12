import Std

/-
《“景德镇制”陶瓷保护条例》
制定机关：景德镇市人民代表大会常务委员会
版本：2023年11月23日通过，2024年3月26日江西省人大常委会批准，2024年4月3日公布，2024年5月1日施行
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇制陶瓷保护»

/- 原文 · 第十五条 · 第三款（节录）
第十五条（节录）
陶瓷生产主体申请使用“景德镇制”地理标志证明商标的，应当同时申请使用“景德镇制”陶瓷专用标识。
-/

/- 假定申请人为本条例所涉陶瓷生产主体。记录同一次提交是否包含两项使用申请。
只核对是否同时申请，申请资格、手续及许可结果另行审查。 -/
structure Filing where
  requestsCertificationMark : Bool
  requestsSpecialLabel : Bool

def MeetsConcurrentApplicationRequirement (filing : Filing) : Prop :=
  filing.requestsCertificationMark = true → filing.requestsSpecialLabel = true

theorem trademark_application_requires_concurrent_label_application
    (filing : Filing) (h : filing.requestsCertificationMark = true) :
    MeetsConcurrentApplicationRequirement filing ↔ filing.requestsSpecialLabel = true := by
  simp [MeetsConcurrentApplicationRequirement, h]

example : MeetsConcurrentApplicationRequirement ⟨true, true⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : ¬ MeetsConcurrentApplicationRequirement ⟨true, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]
example : MeetsConcurrentApplicationRequirement ⟨false, false⟩ := by
  simp [MeetsConcurrentApplicationRequirement]

end LocalLaw.«江西省».«景德镇市».«景德镇制陶瓷保护»
