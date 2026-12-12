import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第十三条（节选）　民政部门应当会同财政、税务部门，根据慈善组织注册登记和开展慈善活动、信用记录、年度报告、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单，并向社会公告。
会同办理义务核对
-/
def check_c057acaf272e_13 : Rule := ⟨"", "民政部门", .duty, .joint, "财政、税务部门", "根据慈善组织注册登记和开展慈善活动、信用记录、年度报告、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单，并向社会公告"⟩
theorem rule_c057acaf272e_13 (e : Evidence) :
    review check_c057acaf272e_13 e = outcome .duty (e check_c057acaf272e_13).performed ∧
      outcome .duty (e check_c057acaf272e_13).performed ≠ .pending ↔
    corresponds check_c057acaf272e_13 e ∧ outcome .duty (e check_c057acaf272e_13).performed ≠ .pending :=
  review_iff check_c057acaf272e_13 e
example : tests check_c057acaf272e_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十六条（节选）　城市维护建设税中用于城市中小学校舍维修补助的部分，由市、区教育行政部门会同同级财政、建设部门安排使用。
会同分工核对
-/
def check_82e2f0530a7e_16 : Rule := ⟨"城市维护建设税中用于城市中小学校舍维修补助的部分，", "市、区教育行政部门", .assignment, .joint, "同级财政、建设部门", "安排使用"⟩
theorem rule_82e2f0530a7e_16 (e : Evidence) :
    review check_82e2f0530a7e_16 e = outcome .assignment (e check_82e2f0530a7e_16).performed ∧
      outcome .assignment (e check_82e2f0530a7e_16).performed ≠ .pending ↔
    corresponds check_82e2f0530a7e_16 e ∧ outcome .assignment (e check_82e2f0530a7e_16).performed ≠ .pending :=
  review_iff check_82e2f0530a7e_16 e
example : tests check_82e2f0530a7e_16 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第十三条（节选）　市民政部门应当会同市人力资源和社会保障部门采取措施鼓励本市社会工作者取得国家职业资格。
会同办理义务核对
-/
def check_6b7cfa451e48_13 : Rule := ⟨"", "市民政部门", .duty, .joint, "市人力资源和社会保障部门", "采取措施鼓励本市社会工作者取得国家职业资格"⟩
theorem rule_6b7cfa451e48_13 (e : Evidence) :
    review check_6b7cfa451e48_13 e = outcome .duty (e check_6b7cfa451e48_13).performed ∧
      outcome .duty (e check_6b7cfa451e48_13).performed ≠ .pending ↔
    corresponds check_6b7cfa451e48_13 e ∧ outcome .duty (e check_6b7cfa451e48_13).performed ≠ .pending :=
  review_iff check_6b7cfa451e48_13 e
example : tests check_6b7cfa451e48_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《广州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
原文节选
第二十八条（节选）　检察、审判、监察和审计机关应当会同文化广电新闻出版等部门，利用宣传栏、警示教育基地和广播、电视、报刊、互联网等媒体，开展预防职务犯罪宣传教育工作。
会同办理义务核对
-/
def check_d5f65e098446_28 : Rule := ⟨"", "检察、审判、监察和审计机关", .duty, .joint, "文化广电新闻出版等部门", "利用宣传栏、警示教育基地和广播、电视、报刊、互联网等媒体，开展预防职务犯罪宣传教育工作"⟩
theorem rule_d5f65e098446_28 (e : Evidence) :
    review check_d5f65e098446_28 e = outcome .duty (e check_d5f65e098446_28).performed ∧
      outcome .duty (e check_d5f65e098446_28).performed ≠ .pending ↔
    corresponds check_d5f65e098446_28 e ∧ outcome .duty (e check_d5f65e098446_28).performed ≠ .pending :=
  review_iff check_d5f65e098446_28 e
example : tests check_d5f65e098446_28 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
