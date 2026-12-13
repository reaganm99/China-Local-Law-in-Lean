import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二十二条（节选）　环境保护行政主管部门会同市场监督管理部门建立联合检查机制，
会同机构与办理环节
-/
def check_bb0aee8de5a2_22 : Rule :=
  ⟨"环境保护行政主管部门", "市场监督管理部门", "建立联合检查机制", false⟩
theorem rule_bb0aee8de5a2_22 (e : Evidence) :
    review check_bb0aee8de5a2_22 e = .matched ↔ confirmed check_bb0aee8de5a2_22 e :=
  matched_iff check_bb0aee8de5a2_22 e
example : tests check_bb0aee8de5a2_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十七条（节选）　市水行政部门会同相关部门制定农业灌溉用水定额，
会同机构与办理环节
-/
def check_6ecc7719b904_27 : Rule :=
  ⟨"市水行政部门", "相关部门", "制定农业灌溉用水定额", false⟩
theorem rule_6ecc7719b904_27 (e : Evidence) :
    review check_6ecc7719b904_27 e = .matched ↔ confirmed check_6ecc7719b904_27 e :=
  matched_iff check_6ecc7719b904_27 e
example : tests check_6ecc7719b904_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
