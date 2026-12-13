import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第八条（节选）　井冈山风景名胜区详细规划由省人民政府林业主管部门会同井冈山管理局和井冈山市人民政府组织编制，
会同机构与办理环节
-/
def check_764ab554921e_8 : Rule :=
  ⟨"井冈山风景名胜区详细规划由省人民政府林业主管部门", "井冈山管理局和井冈山市人民政府", "组织编制", false⟩
theorem rule_764ab554921e_8 (e : Evidence) :
    review check_764ab554921e_8 e = .matched ↔ confirmed check_764ab554921e_8 e :=
  matched_iff check_764ab554921e_8 e
example : tests check_764ab554921e_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十八条（节选）　企业工会经费和工会筹备金的具体收缴办法，由省总工会会同省人民政府有关部门及省税务机关制定。
会同机构与办理环节
-/
def check_12f2dd1ceadb_38 : Rule :=
  ⟨"企业工会经费和工会筹备金的具体收缴办法，由省总工会", "省人民政府有关部门及省税务机关", "制定", false⟩
theorem rule_12f2dd1ceadb_38 (e : Evidence) :
    review check_12f2dd1ceadb_38 e = .matched ↔ confirmed check_12f2dd1ceadb_38 e :=
  matched_iff check_12f2dd1ceadb_38 e
example : tests check_12f2dd1ceadb_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文节选
第三十八条（节选）　具体补助标准和办法由县级以上人民政府财政部门会同农业农村、林业等有关部门制定。
会同机构与办理环节
-/
def check_e318118f0e45_38 : Rule :=
  ⟨"具体补助标准和办法由县级以上人民政府财政部门", "农业农村、林业等有关部门", "制定", false⟩
theorem rule_e318118f0e45_38 (e : Evidence) :
    review check_e318118f0e45_38 e = .matched ↔ confirmed check_e318118f0e45_38 e :=
  matched_iff check_e318118f0e45_38 e
example : tests check_e318118f0e45_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十一条（节选）　县级以上人民政府自然资源主管部门会同住房和城乡建设、水利、农业农村、林业、统计等有关部门组织实施土地调查，
会同机构与办理环节
-/
def check_a99591739121_11 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "住房和城乡建设、水利、农业农村、林业、统计等有关部门", "组织实施土地调查", false⟩
theorem rule_a99591739121_11 (e : Evidence) :
    review check_a99591739121_11 e = .matched ↔ confirmed check_a99591739121_11 e :=
  matched_iff check_a99591739121_11 e
example : tests check_a99591739121_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第五十一条（节选）　依照《土地管理法》第七十四条、第七十五条、第七十七条的规定责令恢复土地原状、限期改正的，按照职责权限，由县级以上人民政府自然资源主管部门会同农业农村、林业、生态环境等有关部门对恢复和改正情况进行验收。
会同机构与办理环节
-/
def check_a99591739121_51 : Rule :=
  ⟨"依照《土地管理法》第七十四条、第七十五条、第七十七条的规定责令恢复土地原状、限期改正的，按照职责权限，由县级以上人民政府自然资源主管部门", "农业农村、林业、生态环境等有关部门", "对恢复和改正情况进行验收", false⟩
theorem rule_a99591739121_51 (e : Evidence) :
    review check_a99591739121_51 e = .matched ↔ confirmed check_a99591739121_51 e :=
  matched_iff check_a99591739121_51 e
example : tests check_a99591739121_51 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第二十四条（节选）　生态功能保护区的具体范围由省发展改革部门会同环保、水利、林业、农业、国土资源等部门划定，
会同机构与办理环节
-/
def check_d9d8aef24565_24 : Rule :=
  ⟨"生态功能保护区的具体范围由省发展改革部门", "环保、水利、林业、农业、国土资源等部门", "划定", false⟩
theorem rule_d9d8aef24565_24 (e : Evidence) :
    review check_d9d8aef24565_24 e = .matched ↔ confirmed check_d9d8aef24565_24 e :=
  matched_iff check_d9d8aef24565_24 e
example : tests check_d9d8aef24565_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
