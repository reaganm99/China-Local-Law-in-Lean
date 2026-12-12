import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十一条（节选）　整改期限届满后，由市住房和城乡建设主管部门会同市文物主管部门组织专家进行审核。
会同分工核对
-/
def check_584f3ba643b1_21 : Rule := ⟨"整改期限届满后，", "市住房和城乡建设主管部门", .assignment, .joint, "市文物主管部门", "组织专家进行审核"⟩
theorem rule_584f3ba643b1_21 (e : Evidence) :
    review check_584f3ba643b1_21 e = outcome .assignment (e check_584f3ba643b1_21).performed ∧
      outcome .assignment (e check_584f3ba643b1_21).performed ≠ .pending ↔
    corresponds check_584f3ba643b1_21 e ∧ outcome .assignment (e check_584f3ba643b1_21).performed ≠ .pending :=
  review_iff check_584f3ba643b1_21 e
example : tests check_584f3ba643b1_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第七条（节选）　市、县（市）市容环境卫生主管部门应当会同自然资源和规划部门，根据城市总体规划的要求，编制城市市容环境卫生设施专项规划，报本级人民政府审批后公布实施。
会同办理义务核对
-/
def check_df9634484fae_7 : Rule := ⟨"", "市、县（市）市容环境卫生主管部门", .duty, .joint, "自然资源和规划部门", "根据城市总体规划的要求，编制城市市容环境卫生设施专项规划，报本级人民政府审批后公布实施"⟩
theorem rule_df9634484fae_7 (e : Evidence) :
    review check_df9634484fae_7 e = outcome .duty (e check_df9634484fae_7).performed ∧
      outcome .duty (e check_df9634484fae_7).performed ≠ .pending ↔
    corresponds check_df9634484fae_7 e ∧ outcome .duty (e check_df9634484fae_7).performed ≠ .pending :=
  review_iff check_df9634484fae_7 e
example : tests check_df9634484fae_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十九条（节选）　遭到破坏的无居民海岛及其周围海域的生态环境，由县（市）、区海洋行政主管部门会同环境保护行政主管部门根据无居民海岛保护与利用规划，组织实施整治。
会同分工核对
-/
def check_f9bcf2b6665a_19 : Rule := ⟨"遭到破坏的无居民海岛及其周围海域的生态环境，", "县（市）、区海洋行政主管部门", .assignment, .joint, "环境保护行政主管部门", "根据无居民海岛保护与利用规划，组织实施整治"⟩
theorem rule_f9bcf2b6665a_19 (e : Evidence) :
    review check_f9bcf2b6665a_19 e = outcome .assignment (e check_f9bcf2b6665a_19).performed ∧
      outcome .assignment (e check_f9bcf2b6665a_19).performed ≠ .pending ↔
    corresponds check_f9bcf2b6665a_19 e ∧ outcome .assignment (e check_f9bcf2b6665a_19).performed ≠ .pending :=
  review_iff check_f9bcf2b6665a_19 e
example : tests check_f9bcf2b6665a_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十四条（节选）　市城市供水区以外地区的水中长期供求计划，由当地县（市）水行政主管部门会同有关部门制定，报本级人民政府发展和改革主管部门审批，纳入城市总体规划、国民经济和社会发展计划。
会同分工核对
-/
def check_684860845023_14 : Rule := ⟨"市城市供水区以外地区的水中长期供求计划，", "当地县（市）水行政主管部门", .assignment, .joint, "有关部门", "制定，报本级人民政府发展和改革主管部门审批，纳入城市总体规划、国民经济和社会发展计划"⟩
theorem rule_684860845023_14 (e : Evidence) :
    review check_684860845023_14 e = outcome .assignment (e check_684860845023_14).performed ∧
      outcome .assignment (e check_684860845023_14).performed ≠ .pending ↔
    corresponds check_684860845023_14 e ∧ outcome .assignment (e check_684860845023_14).performed ≠ .pending :=
  review_iff check_684860845023_14 e
example : tests check_684860845023_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第二十八条（节选）　市和区县（市）司法行政部门应当会同民政等部门健全完善民主法治示范村创建标准，支持村民委员会开展创建活动。
会同办理义务核对
-/
def check_baaeaea0ec70_28 : Rule := ⟨"", "市和区县（市）司法行政部门", .duty, .joint, "民政等部门", "健全完善民主法治示范村创建标准，支持村民委员会开展创建活动"⟩
theorem rule_baaeaea0ec70_28 (e : Evidence) :
    review check_baaeaea0ec70_28 e = outcome .duty (e check_baaeaea0ec70_28).performed ∧
      outcome .duty (e check_baaeaea0ec70_28).performed ≠ .pending ↔
    corresponds check_baaeaea0ec70_28 e ∧ outcome .duty (e check_baaeaea0ec70_28).performed ≠ .pending :=
  review_iff check_baaeaea0ec70_28 e
example : tests check_baaeaea0ec70_28 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十二条（节选）　市科技主管部门、市市场监督管理部门应当会同相关部门，建立重大科技项目与标准化工作联动机制，支持高等学校、科研机构、企业和其他社会力量主导或者参与制定（修订）新技术、新工艺、新材料、新产品标准，及时将先进、适用、原创科技成果融入标准。
会同办理义务核对
-/
def check_934c12544aa9_32 : Rule := ⟨"", "市科技主管部门、市市场监督管理部门", .duty, .joint, "相关部门", "建立重大科技项目与标准化工作联动机制，支持高等学校、科研机构、企业和其他社会力量主导或者参与制定（修订）新技术、新工艺、新材料、新产品标准，及时将先进、适用、原创科技成果融入标准"⟩
theorem rule_934c12544aa9_32 (e : Evidence) :
    review check_934c12544aa9_32 e = outcome .duty (e check_934c12544aa9_32).performed ∧
      outcome .duty (e check_934c12544aa9_32).performed ≠ .pending ↔
    corresponds check_934c12544aa9_32 e ∧ outcome .duty (e check_934c12544aa9_32).performed ≠ .pending :=
  review_iff check_934c12544aa9_32 e
example : tests check_934c12544aa9_32 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十八条（节选）　教育行政部门应当会同有关部门利用终身教育信息化公共服务平台，为学习者建立个人终身学习档案。
会同办理义务核对
-/
def check_c6d7483ef278_18 : Rule := ⟨"", "教育行政部门", .duty, .joint, "有关部门", "利用终身教育信息化公共服务平台，为学习者建立个人终身学习档案"⟩
theorem rule_c6d7483ef278_18 (e : Evidence) :
    review check_c6d7483ef278_18 e = outcome .duty (e check_c6d7483ef278_18).performed ∧
      outcome .duty (e check_c6d7483ef278_18).performed ≠ .pending ↔
    corresponds check_c6d7483ef278_18 e ∧ outcome .duty (e check_c6d7483ef278_18).performed ≠ .pending :=
  review_iff check_c6d7483ef278_18 e
example : tests check_c6d7483ef278_18 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
