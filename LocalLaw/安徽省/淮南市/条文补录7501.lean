import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第八条（节选）　地名通名命名的具体规范和标准，由市地名主管部门会同有关部门制定。
会同机构与办理环节
-/
def check_d817c29c4d9b_8 : Rule :=
  ⟨"地名通名命名的具体规范和标准，由市地名主管部门", "有关部门", "制定", false⟩
theorem rule_d817c29c4d9b_8 (e : Evidence) :
    review check_d817c29c4d9b_8 e = .matched ↔ confirmed check_d817c29c4d9b_8 e :=
  matched_iff check_d817c29c4d9b_8 e
example : tests check_d817c29c4d9b_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第二十五条（节选）　规范的行政执法文书由市城市管理行政执法部门会同有关部门确定。
会同机构与办理环节
-/
def check_d5683fd7101c_25 : Rule :=
  ⟨"规范的行政执法文书由市城市管理行政执法部门", "有关部门", "确定", false⟩
theorem rule_d5683fd7101c_25 (e : Evidence) :
    review check_d5683fd7101c_25 e = .matched ↔ confirmed check_d5683fd7101c_25 e :=
  matched_iff check_d5683fd7101c_25 e
example : tests check_d5683fd7101c_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三十六条（节选）　建立健全优抚对象抚恤补助标准与社会经济发展、人民生活同步提高的自然增长机制，具体办法由民政部门会同有关部门制定。
会同机构与办理环节
-/
def check_1733519e77a0_36 : Rule :=
  ⟨"建立健全优抚对象抚恤补助标准与社会经济发展、人民生活同步提高的自然增长机制，具体办法由民政部门", "有关部门", "制定", false⟩
theorem rule_1733519e77a0_36 (e : Evidence) :
    review check_1733519e77a0_36 e = .matched ↔ confirmed check_1733519e77a0_36 e :=
  matched_iff check_1733519e77a0_36 e
example : tests check_1733519e77a0_36 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
