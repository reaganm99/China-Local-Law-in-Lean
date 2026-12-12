import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第九条（节选）　市、吴中区自然资源和规划、生态环境、园林和绿化管理、水务等部门应当会同金庭镇人民政府，对太湖生态岛的自然资源、生态环境和水环境进行动态监测，及时预警生态风险。
会同办理义务核对
-/
def check_a43f45a88a07_9 : Rule := ⟨"", "市、吴中区自然资源和规划、生态环境、园林和绿化管理、水务等部门", .duty, .joint, "金庭镇人民政府", "对太湖生态岛的自然资源、生态环境和水环境进行动态监测，及时预警生态风险"⟩
theorem rule_a43f45a88a07_9 (e : Evidence) :
    review check_a43f45a88a07_9 e = outcome .duty (e check_a43f45a88a07_9).performed ∧
      outcome .duty (e check_a43f45a88a07_9).performed ≠ .pending ↔
    corresponds check_a43f45a88a07_9 e ∧ outcome .duty (e check_a43f45a88a07_9).performed ≠ .pending :=
  review_iff check_a43f45a88a07_9 e
example : tests check_a43f45a88a07_9 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第十三条（节选）　生态补偿范围位于县级市的，由县级市财政部门会同有关部门对申报材料予以审核。
会同分工核对
-/
def check_e4caa582a66f_13 : Rule := ⟨"生态补偿范围位于县级市的，", "县级市财政部门", .assignment, .joint, "有关部门", "对申报材料予以审核"⟩
theorem rule_e4caa582a66f_13 (e : Evidence) :
    review check_e4caa582a66f_13 e = outcome .assignment (e check_e4caa582a66f_13).performed ∧
      outcome .assignment (e check_e4caa582a66f_13).performed ≠ .pending ↔
    corresponds check_e4caa582a66f_13 e ∧ outcome .assignment (e check_e4caa582a66f_13).performed ≠ .pending :=
  review_iff check_e4caa582a66f_13 e
example : tests check_e4caa582a66f_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十二条（节选）　实施抄表到户的区域，居民生活用水实行阶梯式计量水价，阶梯式计量水价分档水量以及水价标准由发展和改革部门会同水行政主管部门履行听证程序后制定。
会同分工核对
-/
def check_768ada05973f_12 : Rule := ⟨"实施抄表到户的区域，居民生活用水实行阶梯式计量水价，阶梯式计量水价分档水量以及水价标准", "发展和改革部门", .assignment, .joint, "水行政主管部门", "履行听证程序后制定"⟩
theorem rule_768ada05973f_12 (e : Evidence) :
    review check_768ada05973f_12 e = outcome .assignment (e check_768ada05973f_12).performed ∧
      outcome .assignment (e check_768ada05973f_12).performed ≠ .pending ↔
    corresponds check_768ada05973f_12 e ∧ outcome .assignment (e check_768ada05973f_12).performed ≠ .pending :=
  review_iff check_768ada05973f_12 e
example : tests check_768ada05973f_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
