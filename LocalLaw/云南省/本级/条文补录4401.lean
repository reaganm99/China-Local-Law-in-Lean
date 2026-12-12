import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十五条（节选）　推广农业机械产品，推广前应当由省农业机械管理部门会同有关部门组织专家评审鉴定。
会同办理义务核对
-/
def check_98bcad48424e_15 : Rule := ⟨"推广农业机械产品，推广前", "省农业机械管理部门", .duty, .joint, "有关部门", "组织专家评审鉴定"⟩
theorem rule_98bcad48424e_15 (e : Evidence) :
    review check_98bcad48424e_15 e = outcome .duty (e check_98bcad48424e_15).performed ∧
      outcome .duty (e check_98bcad48424e_15).performed ≠ .pending ↔
    corresponds check_98bcad48424e_15 e ∧ outcome .duty (e check_98bcad48424e_15).performed ≠ .pending :=
  review_iff check_98bcad48424e_15 e
example : tests check_98bcad48424e_15 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十三条（节选）　发展改革、工业和信息化等部门应当会同同级地震工作主管部门，对需要进行地震安全性评价的建设工程的预可行性研究或者可行性研究报告进行论证、审查；
会同办理义务核对
-/
def check_6f45621a6835_13 : Rule := ⟨"", "发展改革、工业和信息化等部门", .duty, .joint, "同级地震工作主管部门", "对需要进行地震安全性评价的建设工程的预可行性研究或者可行性研究报告进行论证、审查"⟩
theorem rule_6f45621a6835_13 (e : Evidence) :
    review check_6f45621a6835_13 e = outcome .duty (e check_6f45621a6835_13).performed ∧
      outcome .duty (e check_6f45621a6835_13).performed ≠ .pending ↔
    corresponds check_6f45621a6835_13 e ∧ outcome .duty (e check_6f45621a6835_13).performed ≠ .pending :=
  review_iff check_6f45621a6835_13 e
example : tests check_6f45621a6835_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十七条（节选）　省人民政府民政部门应当会同财政、税务部门，优化慈善组织税收优惠资格申请程序和认定机制。
会同办理义务核对
-/
def check_df51939f6279_27 : Rule := ⟨"", "省人民政府民政部门", .duty, .joint, "财政、税务部门", "优化慈善组织税收优惠资格申请程序和认定机制"⟩
theorem rule_df51939f6279_27 (e : Evidence) :
    review check_df51939f6279_27 e = outcome .duty (e check_df51939f6279_27).performed ∧
      outcome .duty (e check_df51939f6279_27).performed ≠ .pending ↔
    corresponds check_df51939f6279_27 e ∧ outcome .duty (e check_df51939f6279_27).performed ≠ .pending :=
  review_iff check_df51939f6279_27 e
example : tests check_df51939f6279_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第二十二条（节选）　担任领导职务的国家工作人员的法律知识考试，由同级人民政府法制宣传教育主管机关会同有关部门组织实施。
会同分工核对
-/
def check_1b19e59470e3_22 : Rule := ⟨"担任领导职务的国家工作人员的法律知识考试，", "同级人民政府法制宣传教育主管机关", .assignment, .joint, "有关部门", "组织实施"⟩
theorem rule_1b19e59470e3_22 (e : Evidence) :
    review check_1b19e59470e3_22 e = outcome .assignment (e check_1b19e59470e3_22).performed ∧
      outcome .assignment (e check_1b19e59470e3_22).performed ≠ .pending ↔
    corresponds check_1b19e59470e3_22 e ∧ outcome .assignment (e check_1b19e59470e3_22).performed ≠ .pending :=
  review_iff check_1b19e59470e3_22 e
example : tests check_1b19e59470e3_22 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第二十九条（节选）　法律援助补贴的标准，由省人民政府司法行政部门会同同级财政部门根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整。
会同分工核对
-/
def check_88ed7bdd31cf_29 : Rule := ⟨"法律援助补贴的标准，", "省人民政府司法行政部门", .assignment, .joint, "同级财政部门", "根据本省经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整"⟩
theorem rule_88ed7bdd31cf_29 (e : Evidence) :
    review check_88ed7bdd31cf_29 e = outcome .assignment (e check_88ed7bdd31cf_29).performed ∧
      outcome .assignment (e check_88ed7bdd31cf_29).performed ≠ .pending ↔
    corresponds check_88ed7bdd31cf_29 e ∧ outcome .assignment (e check_88ed7bdd31cf_29).performed ≠ .pending :=
  review_iff check_88ed7bdd31cf_29 e
example : tests check_88ed7bdd31cf_29 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十二条（节选）　纳入取水许可管理的单位和使用城镇公共供水且日均用水量达到30立方米以上的用水单位，实行计划用水管理，由水行政主管部门会同有关行政主管部门建立用水单位重点监控名录。
会同分工核对
-/
def check_61bb90e5f8bb_12 : Rule := ⟨"纳入取水许可管理的单位和使用城镇公共供水且日均用水量达到30立方米以上的用水单位，实行计划用水管理，", "水行政主管部门", .assignment, .joint, "有关行政主管部门", "建立用水单位重点监控名录"⟩
theorem rule_61bb90e5f8bb_12 (e : Evidence) :
    review check_61bb90e5f8bb_12 e = outcome .assignment (e check_61bb90e5f8bb_12).performed ∧
      outcome .assignment (e check_61bb90e5f8bb_12).performed ≠ .pending ↔
    corresponds check_61bb90e5f8bb_12 e ∧ outcome .assignment (e check_61bb90e5f8bb_12).performed ≠ .pending :=
  review_iff check_61bb90e5f8bb_12 e
example : tests check_61bb90e5f8bb_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
