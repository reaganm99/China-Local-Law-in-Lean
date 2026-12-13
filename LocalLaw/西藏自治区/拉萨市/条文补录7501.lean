import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十九条（节选）　选址地点涉及公路等有关设施的，由水行政主管部门会同交通等有关部门审批。
会同机构与办理环节
-/
def check_f6f1d07f3e52_19 : Rule :=
  ⟨"选址地点涉及公路等有关设施的，由水行政主管部门", "交通等有关部门", "审批", false⟩
theorem rule_f6f1d07f3e52_19 (e : Evidence) :
    review check_f6f1d07f3e52_19 e = .matched ↔ confirmed check_f6f1d07f3e52_19 e :=
  matched_iff check_f6f1d07f3e52_19 e
example : tests check_f6f1d07f3e52_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第二十二条（节选）　跨县（区）的中长期用水供求计划，由市水主管部门会同有关部门制定。
会同机构与办理环节
-/
def check_d3f1b09438f5_22 : Rule :=
  ⟨"跨县（区）的中长期用水供求计划，由市水主管部门", "有关部门", "制定", false⟩
theorem rule_d3f1b09438f5_22 (e : Evidence) :
    review check_d3f1b09438f5_22 e = .matched ↔ confirmed check_d3f1b09438f5_22 e :=
  matched_iff check_d3f1b09438f5_22 e
example : tests check_d3f1b09438f5_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五十一条（节选）　市住房和城乡建设主管部门会同市市场监管部门制定全市统一的物业服务合同示范文本。
会同机构与办理环节
-/
def check_6ce3c5d2fad8_51 : Rule :=
  ⟨"市住房和城乡建设主管部门", "市市场监管部门", "制定全市统一的物业服务合同示范文本", false⟩
theorem rule_6ce3c5d2fad8_51 (e : Evidence) :
    review check_6ce3c5d2fad8_51 e = .matched ↔ confirmed check_6ce3c5d2fad8_51 e :=
  matched_iff check_6ce3c5d2fad8_51 e
example : tests check_6ce3c5d2fad8_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
