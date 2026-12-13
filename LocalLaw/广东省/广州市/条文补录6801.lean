import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第六条（节选）　精神文明建设委员会办公室负责组织开展反餐饮浪费的宣传、教育和引导工作，
分工和事项分别核对
-/
def check_dda2d2695802_6 : Rule :=
  ⟨"精神文明建设委员会办公室", "", .responsible, none, "组织开展反餐饮浪费的宣传、教育和引导工作"⟩
theorem rule_dda2d2695802_6 (e : Evidence) :
    review check_dda2d2695802_6 e = .matched ↔ confirmed check_dda2d2695802_6 e :=
  matched_iff check_dda2d2695802_6 e
example : tests check_dda2d2695802_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十四条（节选）　市规划和自然资源行政主管部门组织划定城镇、农业农村、特殊区域等详细规划单元。
分工和事项分别核对
-/
def check_394abda6a156_14 : Rule :=
  ⟨"市规划和自然资源行政主管部门", "", .organize, none, "划定城镇、农业农村、特殊区域等详细规划单元"⟩
theorem rule_394abda6a156_14 (e : Evidence) :
    review check_394abda6a156_14 e = .matched ↔ confirmed check_394abda6a156_14 e :=
  matched_iff check_394abda6a156_14 e
example : tests check_394abda6a156_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第五条（节选）　市房地产行政主管部门负责本市房地产中介服务管理工作和本条例的组织实施。
分工和事项分别核对
-/
def check_b8ecd6139c28_5 : Rule :=
  ⟨"市房地产行政主管部门", "", .responsible, none, "本市房地产中介服务管理工作和本条例的组织实施"⟩
theorem rule_b8ecd6139c28_5 (e : Evidence) :
    review check_b8ecd6139c28_5 e = .matched ↔ confirmed check_b8ecd6139c28_5 e :=
  matched_iff check_b8ecd6139c28_5 e
example : tests check_b8ecd6139c28_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第六条（节选）　市教育行政部门负责组织本条例的实施。
分工和事项分别核对
-/
def check_82e2f0530a7e_6 : Rule :=
  ⟨"市教育行政部门", "", .responsible, none, "组织本条例的实施"⟩
theorem rule_82e2f0530a7e_6 (e : Evidence) :
    review check_82e2f0530a7e_6 e = .matched ↔ confirmed check_82e2f0530a7e_6 e :=
  matched_iff check_82e2f0530a7e_6 e
example : tests check_82e2f0530a7e_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第三条（节选）　市水务行政主管部门负责本市行政区域内水务的统一管理和监督工作，
分工和事项分别核对
-/
def check_ec3525720597_3 : Rule :=
  ⟨"市水务行政主管部门", "", .responsible, none, "本市行政区域内水务的统一管理和监督工作"⟩
theorem rule_ec3525720597_3 (e : Evidence) :
    review check_ec3525720597_3 e = .matched ↔ confirmed check_ec3525720597_3 e :=
  matched_iff check_ec3525720597_3 e
example : tests check_ec3525720597_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第七条（节选）　各级科学技术协会协助科学技术行政主管部门制定科普规划和计划，
分工和事项分别核对
-/
def check_4b067e99f7ea_7 : Rule :=
  ⟨"各级科学技术协会", "", .assist, none, "科学技术行政主管部门制定科普规划和计划"⟩
theorem rule_4b067e99f7ea_7 (e : Evidence) :
    review check_4b067e99f7ea_7 e = .matched ↔ confirmed check_4b067e99f7ea_7 e :=
  matched_iff check_4b067e99f7ea_7 e
example : tests check_4b067e99f7ea_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五条（节选）　市科技行政主管部门负责本市科技创新工作的统筹规划、指导协调和监督管理，
分工和事项分别核对
-/
def check_ff3556877d73_5 : Rule :=
  ⟨"市科技行政主管部门", "", .responsible, none, "本市科技创新工作的统筹规划、指导协调和监督管理"⟩
theorem rule_ff3556877d73_5 (e : Evidence) :
    review check_ff3556877d73_5 e = .matched ↔ confirmed check_ff3556877d73_5 e :=
  matched_iff check_ff3556877d73_5 e
example : tests check_ff3556877d73_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第三条（节选）　各级人民政府负责保障本行政区域内的饮用水水源环境质量，
分工和事项分别核对
-/
def check_3f6dbab5c7fe_3 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "保障本行政区域内的饮用水水源环境质量"⟩
theorem rule_3f6dbab5c7fe_3 (e : Evidence) :
    review check_3f6dbab5c7fe_3 e = .matched ↔ confirmed check_3f6dbab5c7fe_3 e :=
  matched_iff check_3f6dbab5c7fe_3 e
example : tests check_3f6dbab5c7fe_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
