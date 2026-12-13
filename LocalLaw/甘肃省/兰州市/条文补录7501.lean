import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第二十七条（节选）　测温办法由市供热用热管理机构会同市场监督管理部门制定并发布。
会同机构与办理环节
-/
def check_196f303b1151_27 : Rule :=
  ⟨"测温办法由市供热用热管理机构", "市场监督管理部门", "制定并发布", false⟩
theorem rule_196f303b1151_27 (e : Evidence) :
    review check_196f303b1151_27 e = .matched ↔ confirmed check_196f303b1151_27 e :=
  matched_iff check_196f303b1151_27 e
example : tests check_196f303b1151_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十九条（节选）　用水单位经过考核符合节约用水奖励条件的，经市城市节约用水主管部门会同有关部门审核批准，
会同机构与办理环节
-/
def check_56c3efcd5cb8_19 : Rule :=
  ⟨"用水单位经过考核符合节约用水奖励条件的，经市城市节约用水主管部门", "有关部门", "审核批准", false⟩
theorem rule_56c3efcd5cb8_19 (e : Evidence) :
    review check_56c3efcd5cb8_19 e = .matched ↔ confirmed check_56c3efcd5cb8_19 e :=
  matched_iff check_56c3efcd5cb8_19 e
example : tests check_56c3efcd5cb8_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十六条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，
会同机构与办理环节
-/
def check_e5b7f3e671d2_36 : Rule :=
  ⟨"市人民政府有关部门", "三市（州）人民政府有关部门", "建立健全黄河文化信息共享系统", false⟩
theorem rule_e5b7f3e671d2_36 (e : Evidence) :
    review check_e5b7f3e671d2_36 e = .matched ↔ confirmed check_e5b7f3e671d2_36 e :=
  matched_iff check_e5b7f3e671d2_36 e
example : tests check_e5b7f3e671d2_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十七条（节选）　市人民政府会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护，
会同机构与办理环节
-/
def check_e5b7f3e671d2_37 : Rule :=
  ⟨"市人民政府", "三市（州）人民政府", "加强对黄河水利遗产、红色文化遗产、工业遗产和长城遗址、丝路古道等线性、带状文化遗产的协同保护", false⟩
theorem rule_e5b7f3e671d2_37 (e : Evidence) :
    review check_e5b7f3e671d2_37 e = .matched ↔ confirmed check_e5b7f3e671d2_37 e :=
  matched_iff check_e5b7f3e671d2_37 e
example : tests check_e5b7f3e671d2_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第三十八条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门共同推动设计开发系列化、特色化的黄河文化创意产品，
会同机构与办理环节
-/
def check_e5b7f3e671d2_38 : Rule :=
  ⟨"市人民政府有关部门", "三市（州）人民政府有关部门", "共同推动设计开发系列化、特色化的黄河文化创意产品", false⟩
theorem rule_e5b7f3e671d2_38 (e : Evidence) :
    review check_e5b7f3e671d2_38 e = .matched ↔ confirmed check_e5b7f3e671d2_38 e :=
  matched_iff check_e5b7f3e671d2_38 e
example : tests check_e5b7f3e671d2_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
