import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十六条（节选）　本省对病死动物无害化处理进行补助，具体补助标准和办法由所在地农业农村主管部门会同财政主管部门制定。
会同机构与办理环节
-/
def check_91cccdceef71_36 : Rule :=
  ⟨"本省对病死动物无害化处理进行补助，具体补助标准和办法由所在地农业农村主管部门", "财政主管部门", "制定", false⟩
theorem rule_91cccdceef71_36 (e : Evidence) :
    review check_91cccdceef71_36 e = .matched ↔ confirmed check_91cccdceef71_36 e :=
  matched_iff check_91cccdceef71_36 e
example : tests check_91cccdceef71_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第九条（节选）　基本农田保护区的划定工作由县级人民政府土地行政主管部门会同同级农业行政主管部门组织实施，
会同机构与办理环节
-/
def check_701435618c7e_9 : Rule :=
  ⟨"基本农田保护区的划定工作由县级人民政府土地行政主管部门", "同级农业行政主管部门", "组织实施", false⟩
theorem rule_701435618c7e_9 (e : Evidence) :
    review check_701435618c7e_9 e = .matched ↔ confirmed check_701435618c7e_9 e :=
  matched_iff check_701435618c7e_9 e
example : tests check_701435618c7e_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十六条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_a3679e52960b_26 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_a3679e52960b_26 (e : Evidence) :
    review check_a3679e52960b_26 e = .matched ↔ confirmed check_a3679e52960b_26 e :=
  matched_iff check_a3679e52960b_26 e
example : tests check_a3679e52960b_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十四条（节选）　省人民政府发展计划部门会同有关行政监督部门对各类招标代理机构依法进行监督管理。
会同机构与办理环节
-/
def check_8362e02d1fea_14 : Rule :=
  ⟨"省人民政府发展计划部门", "有关行政监督部门", "对各类招标代理机构依法进行监督管理", false⟩
theorem rule_8362e02d1fea_14 (e : Evidence) :
    review check_8362e02d1fea_14 e = .matched ↔ confirmed check_8362e02d1fea_14 e :=
  matched_iff check_8362e02d1fea_14 e
example : tests check_8362e02d1fea_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第九条（节选）　滦河、子牙新河入海口的整治规划，由省人民政府水行政主管部门会同效能、国土资源管理部门、河系管理机构和有关设区市人民政府制定；
会同机构与办理环节
-/
def check_b1dc87ef592f_9 : Rule :=
  ⟨"滦河、子牙新河入海口的整治规划，由省人民政府水行政主管部门", "效能、国土资源管理部门、河系管理机构和有关设区市人民政府", "制定", false⟩
theorem rule_b1dc87ef592f_9 (e : Evidence) :
    review check_b1dc87ef592f_9 e = .matched ↔ confirmed check_b1dc87ef592f_9 e :=
  matched_iff check_b1dc87ef592f_9 e
example : tests check_b1dc87ef592f_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第三十条（节选）　具体收费标准由省财政、物价部门会同省建设行政主管部门制定。
会同机构与办理环节
-/
def check_b963c3a0416f_30 : Rule :=
  ⟨"具体收费标准由省财政、物价部门", "省建设行政主管部门", "制定", false⟩
theorem rule_b963c3a0416f_30 (e : Evidence) :
    review check_b963c3a0416f_30 e = .matched ↔ confirmed check_b963c3a0416f_30 e :=
  matched_iff check_b963c3a0416f_30 e
example : tests check_b963c3a0416f_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十八条（节选）　民用建筑的太阳能集热条件，由省人民政府建设主管部门会同有关部门制定。
会同机构与办理环节
-/
def check_b8f215997880_38 : Rule :=
  ⟨"民用建筑的太阳能集热条件，由省人民政府建设主管部门", "有关部门", "制定", false⟩
theorem rule_b8f215997880_38 (e : Evidence) :
    review check_b8f215997880_38 e = .matched ↔ confirmed check_b8f215997880_38 e :=
  matched_iff check_b8f215997880_38 e
example : tests check_b8f215997880_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第四十五条（节选）　邮政管理部门会同财政部门建立健全监督检查制度，
会同机构与办理环节
-/
def check_65ee4754b1f2_45 : Rule :=
  ⟨"邮政管理部门", "财政部门", "建立健全监督检查制度", false⟩
theorem rule_65ee4754b1f2_45 (e : Evidence) :
    review check_65ee4754b1f2_45 e = .matched ↔ confirmed check_65ee4754b1f2_45 e :=
  matched_iff check_65ee4754b1f2_45 e
example : tests check_65ee4754b1f2_45 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
