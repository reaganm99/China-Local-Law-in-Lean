import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第十三条（节选）　危害文物保护单位安全，破坏、污染文物保护单位历史风貌的建筑物、构筑物及设施，由当地文物行政主管部门会同规划、环保等行政主管部门提出处理意见，
会同机构与办理环节
-/
def check_1205c19a06f3_13 : Rule :=
  ⟨"危害文物保护单位安全，破坏、污染文物保护单位历史风貌的建筑物、构筑物及设施，由当地文物行政主管部门", "规划、环保等行政主管部门", "提出处理意见", false⟩
theorem rule_1205c19a06f3_13 (e : Evidence) :
    review check_1205c19a06f3_13 e = .matched ↔ confirmed check_1205c19a06f3_13 e :=
  matched_iff check_1205c19a06f3_13 e
example : tests check_1205c19a06f3_13 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第三十八条（节选）　国有文物收藏单位达不到保管条件的，由市文物行政主管部门会同有关部门责令限期整改；
会同机构与办理环节
-/
def check_1205c19a06f3_38 : Rule :=
  ⟨"国有文物收藏单位达不到保管条件的，由市文物行政主管部门", "有关部门", "责令限期整改", false⟩
theorem rule_1205c19a06f3_38 (e : Evidence) :
    review check_1205c19a06f3_38 e = .matched ↔ confirmed check_1205c19a06f3_38 e :=
  matched_iff check_1205c19a06f3_38 e
example : tests check_1205c19a06f3_38 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第九条（节选）　水源保护区的地理界线，由市环境保护行政主管部门会同盘龙区、嵩明县人民政府及市级有关部门提出，
会同机构与办理环节
-/
def check_846d07661d62_9 : Rule :=
  ⟨"水源保护区的地理界线，由市环境保护行政主管部门", "盘龙区、嵩明县人民政府及市级有关部门", "提出", false⟩
theorem rule_846d07661d62_9 (e : Evidence) :
    review check_846d07661d62_9 e = .matched ↔ confirmed check_846d07661d62_9 e :=
  matched_iff check_846d07661d62_9 e
example : tests check_846d07661d62_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
