import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第三十四条（节选）　市人民政府应当会同龙岩市人民政府建立韩江—汀江流域上下游暴雨灾害预警与响应工作联席会议制度，
会同机构与办理环节
-/
def check_4ea2c4fcaf04_34 : Rule :=
  ⟨"市人民政府应当", "龙岩市人民政府", "建立韩江—汀江流域上下游暴雨灾害预警与响应工作联席会议制度", false⟩
theorem rule_4ea2c4fcaf04_34 (e : Evidence) :
    review check_4ea2c4fcaf04_34 e = .matched ↔ confirmed check_4ea2c4fcaf04_34 e :=
  matched_iff check_4ea2c4fcaf04_34 e
example : tests check_4ea2c4fcaf04_34 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十六条（节选）　住房城乡建设主管部门会同有关部门对建设项目中海绵城市设施的原材料、施工质量等进行监督检查，
会同机构与办理环节
-/
def check_28e0f18d3994_26 : Rule :=
  ⟨"住房城乡建设主管部门", "有关部门", "对建设项目中海绵城市设施的原材料、施工质量等进行监督检查", false⟩
theorem rule_28e0f18d3994_26 (e : Evidence) :
    review check_28e0f18d3994_26 e = .matched ↔ confirmed check_28e0f18d3994_26 e :=
  matched_iff check_28e0f18d3994_26 e
example : tests check_28e0f18d3994_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十五条（节选）　青少年足球工作量的计算标准、计算方式等由市人民政府教育行政部门会同体育、人力资源社会保障行政部门另行规定。
会同机构与办理环节
-/
def check_3a98f472df22_25 : Rule :=
  ⟨"青少年足球工作量的计算标准、计算方式等由市人民政府教育行政部门", "体育、人力资源社会保障行政部门", "另行规定", false⟩
theorem rule_3a98f472df22_25 (e : Evidence) :
    review check_3a98f472df22_25 e = .matched ↔ confirmed check_3a98f472df22_25 e :=
  matched_iff check_3a98f472df22_25 e
example : tests check_3a98f472df22_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十五条（节选）　开放的具体办法由市人民政府教育行政部门会同体育等行政部门制定。
会同机构与办理环节
-/
def check_3a98f472df22_35 : Rule :=
  ⟨"开放的具体办法由市人民政府教育行政部门", "体育等行政部门", "制定", false⟩
theorem rule_3a98f472df22_35 (e : Evidence) :
    review check_3a98f472df22_35 e = .matched ↔ confirmed check_3a98f472df22_35 e :=
  matched_iff check_3a98f472df22_35 e
example : tests check_3a98f472df22_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
