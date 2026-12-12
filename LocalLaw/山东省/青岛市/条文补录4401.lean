import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十六条（节选）　发展改革、市场监督管理等部门应当会同金融部门，建立健全品牌增信融资制度。
会同办理义务核对
-/
def check_c76aa3e69189_26 : Rule := ⟨"", "发展改革、市场监督管理等部门", .duty, .joint, "金融部门", "建立健全品牌增信融资制度"⟩
theorem rule_c76aa3e69189_26 (e : Evidence) :
    review check_c76aa3e69189_26 e = outcome .duty (e check_c76aa3e69189_26).performed ∧
      outcome .duty (e check_c76aa3e69189_26).performed ≠ .pending ↔
    corresponds check_c76aa3e69189_26 e ∧ outcome .duty (e check_c76aa3e69189_26).performed ≠ .pending :=
  review_iff check_c76aa3e69189_26 e
example : tests check_c76aa3e69189_26 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第二十四条（节选）　市交通行政主管部门、县级市城市公共汽车客运管理部门应当配合财政、价格等部门定期对客运经营的成本费用进行评价,核定客运经营的计价成本。
配合办理义务核对
-/
def check_aad1d9883f2f_24 : Rule := ⟨"", "市交通行政主管部门、县级市城市公共汽车客运管理部门", .duty, .cooperate, "财政、价格等部门", "定期对客运经营的成本费用进行评价,核定客运经营的计价成本"⟩
theorem rule_aad1d9883f2f_24 (e : Evidence) :
    review check_aad1d9883f2f_24 e = outcome .duty (e check_aad1d9883f2f_24).performed ∧
      outcome .duty (e check_aad1d9883f2f_24).performed ≠ .pending ↔
    corresponds check_aad1d9883f2f_24 e ∧ outcome .duty (e check_aad1d9883f2f_24).performed ≠ .pending :=
  review_iff check_aad1d9883f2f_24 e
example : tests check_aad1d9883f2f_24 =
    [.otherArrangement, .otherArrangement, .fulfilled, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十二条（节选）　城市公共汽车客运服务设施由市道路运输管理机构、县级市城市公共汽车客运管理部门会同有关部门实施管理。
会同分工核对
-/
def check_aad1d9883f2f_32 : Rule := ⟨"城市公共汽车客运服务设施", "市道路运输管理机构、县级市城市公共汽车客运管理部门", .assignment, .joint, "有关部门", "实施管理"⟩
theorem rule_aad1d9883f2f_32 (e : Evidence) :
    review check_aad1d9883f2f_32 e = outcome .assignment (e check_aad1d9883f2f_32).performed ∧
      outcome .assignment (e check_aad1d9883f2f_32).performed ≠ .pending ↔
    corresponds check_aad1d9883f2f_32 e ∧ outcome .assignment (e check_aad1d9883f2f_32).performed ≠ .pending :=
  review_iff check_aad1d9883f2f_32 e
example : tests check_aad1d9883f2f_32 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第六条（节选）　市发展改革部门应当会同市交通运输主管部门，建立完善巡游车运价动态调整机制。
会同办理义务核对
-/
def check_ad6801cd932a_6 : Rule := ⟨"", "市发展改革部门", .duty, .joint, "市交通运输主管部门", "建立完善巡游车运价动态调整机制"⟩
theorem rule_ad6801cd932a_6 (e : Evidence) :
    review check_ad6801cd932a_6 e = outcome .duty (e check_ad6801cd932a_6).performed ∧
      outcome .duty (e check_ad6801cd932a_6).performed ≠ .pending ↔
    corresponds check_ad6801cd932a_6 e ∧ outcome .duty (e check_ad6801cd932a_6).performed ≠ .pending :=
  review_iff check_ad6801cd932a_6 e
example : tests check_ad6801cd932a_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第三条（节选）　无居民海岛名录由市海洋主管部门会同民政部门根据国家确定和发布的标准名称编制，报市人民政府公布。
会同分工核对
-/
def check_73d64131dfb5_3 : Rule := ⟨"无居民海岛名录", "市海洋主管部门", .assignment, .joint, "民政部门", "根据国家确定和发布的标准名称编制，报市人民政府公布"⟩
theorem rule_73d64131dfb5_3 (e : Evidence) :
    review check_73d64131dfb5_3 e = outcome .assignment (e check_73d64131dfb5_3).performed ∧
      outcome .assignment (e check_73d64131dfb5_3).performed ≠ .pending ↔
    corresponds check_73d64131dfb5_3 e ∧ outcome .assignment (e check_73d64131dfb5_3).performed ≠ .pending :=
  review_iff check_73d64131dfb5_3 e
example : tests check_73d64131dfb5_3 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十九条（节选）　机关事务管理部门管理范围内的既有民用建筑不符合节能要求的，由机关事务管理部门会同建设主管部门制定节能改造计划，并组织实施。
会同分工核对
-/
def check_f571ba7bf12b_19 : Rule := ⟨"机关事务管理部门管理范围内的既有民用建筑不符合节能要求的，", "机关事务管理部门", .assignment, .joint, "建设主管部门", "制定节能改造计划，并组织实施"⟩
theorem rule_f571ba7bf12b_19 (e : Evidence) :
    review check_f571ba7bf12b_19 e = outcome .assignment (e check_f571ba7bf12b_19).performed ∧
      outcome .assignment (e check_f571ba7bf12b_19).performed ≠ .pending ↔
    corresponds check_f571ba7bf12b_19 e ∧ outcome .assignment (e check_f571ba7bf12b_19).performed ≠ .pending :=
  review_iff check_f571ba7bf12b_19 e
example : tests check_f571ba7bf12b_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十四条（节选）　跨区（市）的饮用水水源保护区的划定，由市生态环境主管部门会同水务、自然资源和规划、交通运输、卫生健康等部门，组织相关区（市）人民政府提出划定方案。
会同分工核对
-/
def check_018cd44129b4_14 : Rule := ⟨"跨区（市）的饮用水水源保护区的划定，", "市生态环境主管部门", .assignment, .joint, "水务、自然资源和规划、交通运输、卫生健康等部门", "组织相关区（市）人民政府提出划定方案"⟩
theorem rule_018cd44129b4_14 (e : Evidence) :
    review check_018cd44129b4_14 e = outcome .assignment (e check_018cd44129b4_14).performed ∧
      outcome .assignment (e check_018cd44129b4_14).performed ≠ .pending ↔
    corresponds check_018cd44129b4_14 e ∧ outcome .assignment (e check_018cd44129b4_14).performed ≠ .pending :=
  review_iff check_018cd44129b4_14 e
example : tests check_018cd44129b4_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
