import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十三条（节选）　设区的市、县（市）人民政府住房城乡建设部门应当会同民政、自然资源等部门，在房地产开发项目建设条件意见书中明确社区养老服务设施的建设标准、投资来源、产权归属、完成时限、移交方式等内容。
会同办理义务核对
-/
def check_04240c5e77a3_13 : Rule := ⟨"", "设区的市、县（市）人民政府住房城乡建设部门", .duty, .joint, "民政、自然资源等部门", "在房地产开发项目建设条件意见书中明确社区养老服务设施的建设标准、投资来源、产权归属、完成时限、移交方式等内容"⟩
theorem rule_04240c5e77a3_13 (e : Evidence) :
    review check_04240c5e77a3_13 e = outcome .duty (e check_04240c5e77a3_13).performed ∧
      outcome .duty (e check_04240c5e77a3_13).performed ≠ .pending ↔
    corresponds check_04240c5e77a3_13 e ∧ outcome .duty (e check_04240c5e77a3_13).performed ≠ .pending :=
  review_iff check_04240c5e77a3_13 e
example : tests check_04240c5e77a3_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第二十七条（节选）　农业机械购置补贴的实施范围、补贴机具目录、申请程序等内容，由县级以上人民政府农业机械化主管部门会同同级财政部门制定，并及时公布。
会同分工核对
-/
def check_5717aae8232a_27 : Rule := ⟨"农业机械购置补贴的实施范围、补贴机具目录、申请程序等内容，", "县级以上人民政府农业机械化主管部门", .assignment, .joint, "同级财政部门", "制定，并及时公布"⟩
theorem rule_5717aae8232a_27 (e : Evidence) :
    review check_5717aae8232a_27 e = outcome .assignment (e check_5717aae8232a_27).performed ∧
      outcome .assignment (e check_5717aae8232a_27).performed ≠ .pending ↔
    corresponds check_5717aae8232a_27 e ∧ outcome .assignment (e check_5717aae8232a_27).performed ≠ .pending :=
  review_iff check_5717aae8232a_27 e
example : tests check_5717aae8232a_27 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第十三条（节选）　农村公路建设项目分为重要建设项目和一般建设项目，具体划分标准由省人民政府交通运输主管部门会同有关部门根据规模、功能、技术复杂程度等因素制定。
会同分工核对
-/
def check_c8ff79c0c7bf_13 : Rule := ⟨"农村公路建设项目分为重要建设项目和一般建设项目，具体划分标准", "省人民政府交通运输主管部门", .assignment, .joint, "有关部门", "根据规模、功能、技术复杂程度等因素制定"⟩
theorem rule_c8ff79c0c7bf_13 (e : Evidence) :
    review check_c8ff79c0c7bf_13 e = outcome .assignment (e check_c8ff79c0c7bf_13).performed ∧
      outcome .assignment (e check_c8ff79c0c7bf_13).performed ≠ .pending ↔
    corresponds check_c8ff79c0c7bf_13 e ∧ outcome .assignment (e check_c8ff79c0c7bf_13).performed ≠ .pending :=
  review_iff check_c8ff79c0c7bf_13 e
example : tests check_c8ff79c0c7bf_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十五条（节选）　乡道、村道的养护工程计划由县级人民政府交通运输主管部门或者具备条件的乡镇人民政府会同相关部门编制，并报县级人民政府同意。
会同分工核对
-/
def check_c8ff79c0c7bf_25 : Rule := ⟨"乡道、村道的养护工程计划", "县级人民政府交通运输主管部门或者具备条件的乡镇人民政府", .assignment, .joint, "相关部门", "编制，并报县级人民政府同意"⟩
theorem rule_c8ff79c0c7bf_25 (e : Evidence) :
    review check_c8ff79c0c7bf_25 e = outcome .assignment (e check_c8ff79c0c7bf_25).performed ∧
      outcome .assignment (e check_c8ff79c0c7bf_25).performed ≠ .pending ↔
    corresponds check_c8ff79c0c7bf_25 e ∧ outcome .assignment (e check_c8ff79c0c7bf_25).performed ≠ .pending :=
  review_iff check_c8ff79c0c7bf_25 e
example : tests check_c8ff79c0c7bf_25 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十七条（节选）　未利用地、复垦土地等拟开垦为耕地的，由县级以上人民政府农业农村部门会同生态环境、自然资源部门进行土壤污染状况调查，依法进行分类管理。
会同分工核对
-/
def check_3bab600ae07f_47 : Rule := ⟨"未利用地、复垦土地等拟开垦为耕地的，", "县级以上人民政府农业农村部门", .assignment, .joint, "生态环境、自然资源部门", "进行土壤污染状况调查，依法进行分类管理"⟩
theorem rule_3bab600ae07f_47 (e : Evidence) :
    review check_3bab600ae07f_47 e = outcome .assignment (e check_3bab600ae07f_47).performed ∧
      outcome .assignment (e check_3bab600ae07f_47).performed ≠ .pending ↔
    corresponds check_3bab600ae07f_47 e ∧ outcome .assignment (e check_3bab600ae07f_47).performed ≠ .pending :=
  review_iff check_3bab600ae07f_47 e
example : tests check_3bab600ae07f_47 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第六十二条（节选）　拒不整改或者经整改仍不合格的，由省人民政府旅游主管部门会同有关部门报请省人民政府予以撤销。
会同分工核对
-/
def check_09bd5585ebde_62 : Rule := ⟨"拒不整改或者经整改仍不合格的，", "省人民政府旅游主管部门", .assignment, .joint, "有关部门", "报请省人民政府予以撤销"⟩
theorem rule_09bd5585ebde_62 (e : Evidence) :
    review check_09bd5585ebde_62 e = outcome .assignment (e check_09bd5585ebde_62).performed ∧
      outcome .assignment (e check_09bd5585ebde_62).performed ≠ .pending ↔
    corresponds check_09bd5585ebde_62 e ∧ outcome .assignment (e check_09bd5585ebde_62).performed ≠ .pending :=
  review_iff check_09bd5585ebde_62 e
example : tests check_09bd5585ebde_62 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第二十三条（节选）　省人民政府水行政主管部门应当会同有关部门，根据国家下达的地下水取水总量控制指标，制定设区的市、县（市、区）地下水取水总量控制指标和地下水水位控制指标，经省人民政府批准后实施。
会同办理义务核对
-/
def check_c2914e3a6f34_23 : Rule := ⟨"", "省人民政府水行政主管部门", .duty, .joint, "有关部门", "根据国家下达的地下水取水总量控制指标，制定设区的市、县（市、区）地下水取水总量控制指标和地下水水位控制指标，经省人民政府批准后实施"⟩
theorem rule_c2914e3a6f34_23 (e : Evidence) :
    review check_c2914e3a6f34_23 e = outcome .duty (e check_c2914e3a6f34_23).performed ∧
      outcome .duty (e check_c2914e3a6f34_23).performed ≠ .pending ↔
    corresponds check_c2914e3a6f34_23 e ∧ outcome .duty (e check_c2914e3a6f34_23).performed ≠ .pending :=
  review_iff check_c2914e3a6f34_23 e
example : tests check_c2914e3a6f34_23 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十九条（节选）　省、设区的市人民政府水行政主管部门应当会同有关部门，建立重点用水单位监督机制，将年取用水量达到国家、省和设区的市规定规模的单位纳入重点用水单位名录，进行重点监控。
会同办理义务核对
-/
def check_227739402b9a_19 : Rule := ⟨"", "省、设区的市人民政府水行政主管部门", .duty, .joint, "有关部门", "建立重点用水单位监督机制，将年取用水量达到国家、省和设区的市规定规模的单位纳入重点用水单位名录，进行重点监控"⟩
theorem rule_227739402b9a_19 (e : Evidence) :
    review check_227739402b9a_19 e = outcome .duty (e check_227739402b9a_19).performed ∧
      outcome .duty (e check_227739402b9a_19).performed ≠ .pending ↔
    corresponds check_227739402b9a_19 e ∧ outcome .duty (e check_227739402b9a_19).performed ≠ .pending :=
  review_iff check_227739402b9a_19 e
example : tests check_227739402b9a_19 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十七条（节选）　对符合改为立体交叉道口条件的既有铁路平交道口，由铁路沿线县级以上人民政府会同铁路产权单位按照国家和省有关规定逐步进行立交改造；
会同分工核对
-/
def check_643007594580_37 : Rule := ⟨"对符合改为立体交叉道口条件的既有铁路平交道口，", "铁路沿线县级以上人民政府", .assignment, .joint, "铁路产权单位", "按照国家和省有关规定逐步进行立交改造"⟩
theorem rule_643007594580_37 (e : Evidence) :
    review check_643007594580_37 e = outcome .assignment (e check_643007594580_37).performed ∧
      outcome .assignment (e check_643007594580_37).performed ≠ .pending ↔
    corresponds check_643007594580_37 e ∧ outcome .assignment (e check_643007594580_37).performed ≠ .pending :=
  review_iff check_643007594580_37 e
example : tests check_643007594580_37 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
