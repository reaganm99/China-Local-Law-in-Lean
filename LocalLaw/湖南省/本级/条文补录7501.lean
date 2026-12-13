import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第九条（节选）　工会会同企业、事业单位组织职工积极参加经济建设，
会同机构与办理环节
-/
def check_5b42be4ab311_9 : Rule :=
  ⟨"工会", "企业、事业单位", "组织职工积极参加经济建设", false⟩
theorem rule_5b42be4ab311_9 (e : Evidence) :
    review check_5b42be4ab311_9 e = .matched ↔ confirmed check_5b42be4ab311_9 e :=
  matched_iff check_5b42be4ab311_9 e
example : tests check_5b42be4ab311_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第二十四条（节选）　家庭监护能力评估的具体规定由省人民政府民政部门会同省人民检察院、省高级人民法院制定。
会同机构与办理环节
-/
def check_b35fcc6b4aaa_24 : Rule :=
  ⟨"家庭监护能力评估的具体规定由省人民政府民政部门", "省人民检察院、省高级人民法院", "制定", false⟩
theorem rule_b35fcc6b4aaa_24 (e : Evidence) :
    review check_b35fcc6b4aaa_24 e = .matched ↔ confirmed check_b35fcc6b4aaa_24 e :=
  matched_iff check_b35fcc6b4aaa_24 e
example : tests check_b35fcc6b4aaa_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第九条（节选）　全国重点文物保护单位和省级文物保护单位的保护范围，由当地县级人民政府文物行政部门会同规划行政部门提出意见，
会同机构与办理环节
-/
def check_62f449e0197c_9 : Rule :=
  ⟨"全国重点文物保护单位和省级文物保护单位的保护范围，由当地县级人民政府文物行政部门", "规划行政部门", "提出意见", false⟩
theorem rule_62f449e0197c_9 (e : Evidence) :
    review check_62f449e0197c_9 e = .matched ↔ confirmed check_62f449e0197c_9 e :=
  matched_iff check_62f449e0197c_9 e
example : tests check_62f449e0197c_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十条（节选）　全国重点文物保护单位和省级文物保护单位的建设控制地带，由当地县级人民政府文物行政部门会同规划行政部门提出意见，
会同机构与办理环节
-/
def check_62f449e0197c_10 : Rule :=
  ⟨"全国重点文物保护单位和省级文物保护单位的建设控制地带，由当地县级人民政府文物行政部门", "规划行政部门", "提出意见", false⟩
theorem rule_62f449e0197c_10 (e : Evidence) :
    review check_62f449e0197c_10 e = .matched ↔ confirmed check_62f449e0197c_10 e :=
  matched_iff check_62f449e0197c_10 e
example : tests check_62f449e0197c_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三十四条（节选）　具体办法由省财政行政部门会同省文物行政等有关部门制定。
会同机构与办理环节
-/
def check_62f449e0197c_34 : Rule :=
  ⟨"具体办法由省财政行政部门", "省文物行政等有关部门", "制定", false⟩
theorem rule_62f449e0197c_34 (e : Evidence) :
    review check_62f449e0197c_34 e = .matched ↔ confirmed check_62f449e0197c_34 e :=
  matched_iff check_62f449e0197c_34 e
example : tests check_62f449e0197c_34 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
