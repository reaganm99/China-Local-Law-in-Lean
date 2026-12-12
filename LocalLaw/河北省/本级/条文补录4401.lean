import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十三条（节选）　省人大常委会代表工作机构应当会同有关方面，加强对代表建议、批评和意见办理工作的综合协调，建立和健全代表建议、批评和意见处理信息化工作平台；
会同办理义务核对
-/
def check_4a7ff8c618e2_33 : Rule := ⟨"", "省人大常委会代表工作机构", .duty, .joint, "有关方面", "加强对代表建议、批评和意见办理工作的综合协调，建立和健全代表建议、批评和意见处理信息化工作平台"⟩
theorem rule_4a7ff8c618e2_33 (e : Evidence) :
    review check_4a7ff8c618e2_33 e = outcome .duty (e check_4a7ff8c618e2_33).performed ∧
      outcome .duty (e check_4a7ff8c618e2_33).performed ≠ .pending ↔
    corresponds check_4a7ff8c618e2_33 e ∧ outcome .duty (e check_4a7ff8c618e2_33).performed ≠ .pending :=
  review_iff check_4a7ff8c618e2_33 e
example : tests check_4a7ff8c618e2_33 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十条（节选）　县级以上总工会应当联合同级共青团、妇联、残联等群团组织，组织企业青年、妇女、残疾人等职工群体开展特色竞赛活动。
联合办理义务核对
-/
def check_a2bb8f6914d8_10 : Rule := ⟨"", "县级以上总工会", .duty, .combine, "同级共青团、妇联、残联等群团组织", "组织企业青年、妇女、残疾人等职工群体开展特色竞赛活动"⟩
theorem rule_a2bb8f6914d8_10 (e : Evidence) :
    review check_a2bb8f6914d8_10 e = outcome .duty (e check_a2bb8f6914d8_10).performed ∧
      outcome .duty (e check_a2bb8f6914d8_10).performed ≠ .pending ↔
    corresponds check_a2bb8f6914d8_10 e ∧ outcome .duty (e check_a2bb8f6914d8_10).performed ≠ .pending :=
  review_iff check_a2bb8f6914d8_10 e
example : tests check_a2bb8f6914d8_10 =
    [.otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .fulfilled, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十三条（节选）　县（市、区）以上综治机构应当会同有关部门，健全对见义勇为行为人的长期跟踪服务和权益保障制度，协调有关部门和单位落实对见义勇为行为人的各项优惠待遇。
会同办理义务核对
-/
def check_98777e5c8912_23 : Rule := ⟨"", "县（市、区）以上综治机构", .duty, .joint, "有关部门", "健全对见义勇为行为人的长期跟踪服务和权益保障制度，协调有关部门和单位落实对见义勇为行为人的各项优惠待遇"⟩
theorem rule_98777e5c8912_23 (e : Evidence) :
    review check_98777e5c8912_23 e = outcome .duty (e check_98777e5c8912_23).performed ∧
      outcome .duty (e check_98777e5c8912_23).performed ≠ .pending ↔
    corresponds check_98777e5c8912_23 e ∧ outcome .duty (e check_98777e5c8912_23).performed ≠ .pending :=
  review_iff check_98777e5c8912_23 e
example : tests check_98777e5c8912_23 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四十六条（节选）　对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，执行机构应当会同当地人民政府教育行政主管部门，按照国家规定的教育教学内容和课程进行义务教育，所需经费由人民政府予以保障。
会同办理义务核对
-/
def check_f9114d1f9da8_46 : Rule := ⟨"对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，", "执行机构", .duty, .joint, "当地人民政府", "教育行政主管部门，按照国家规定的教育教学内容和课程进行义务教育，所需经费由人民政府予以保障"⟩
theorem rule_f9114d1f9da8_46 (e : Evidence) :
    review check_f9114d1f9da8_46 e = outcome .duty (e check_f9114d1f9da8_46).performed ∧
      outcome .duty (e check_f9114d1f9da8_46).performed ≠ .pending ↔
    corresponds check_f9114d1f9da8_46 e ∧ outcome .duty (e check_f9114d1f9da8_46).performed ≠ .pending :=
  review_iff check_f9114d1f9da8_46 e
example : tests check_f9114d1f9da8_46 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第十条（节选）　洪泛区、蓄滞洪区、防洪保护区的范围，由省人民政府水行政主管部门会同国土资源管理等有关部门在防洪规划或者防御洪水方案中划定，经省人民政府批准后予以公告。
会同分工核对
-/
def check_b1dc87ef592f_10 : Rule := ⟨"洪泛区、蓄滞洪区、防洪保护区的范围，", "省人民政府水行政主管部门", .assignment, .joint, "国土资源管理等有关部门", "在防洪规划或者防御洪水方案中划定，经省人民政府批准后予以公告"⟩
theorem rule_b1dc87ef592f_10 (e : Evidence) :
    review check_b1dc87ef592f_10 e = outcome .assignment (e check_b1dc87ef592f_10).performed ∧
      outcome .assignment (e check_b1dc87ef592f_10).performed ≠ .pending ↔
    corresponds check_b1dc87ef592f_10 e ∧ outcome .assignment (e check_b1dc87ef592f_10).performed ≠ .pending :=
  review_iff check_b1dc87ef592f_10 e
example : tests check_b1dc87ef592f_10 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第八十条（节选）　省、设区的市人民政府科学技术行政主管部门应当会同统计等部门，建立科学技术创新调查制度，完善科学技术创新统计、监测、评价体系。
会同办理义务核对
-/
def check_cbd3cffa2f55_80 : Rule := ⟨"", "省、设区的市人民政府科学技术行政主管部门", .duty, .joint, "统计等部门", "建立科学技术创新调查制度，完善科学技术创新统计、监测、评价体系"⟩
theorem rule_cbd3cffa2f55_80 (e : Evidence) :
    review check_cbd3cffa2f55_80 e = outcome .duty (e check_cbd3cffa2f55_80).performed ∧
      outcome .duty (e check_cbd3cffa2f55_80).performed ≠ .pending ↔
    corresponds check_cbd3cffa2f55_80 e ∧ outcome .duty (e check_cbd3cffa2f55_80).performed ≠ .pending :=
  review_iff check_cbd3cffa2f55_80 e
example : tests check_cbd3cffa2f55_80 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十条（节选）　非物质文化遗产保护专项资金的使用，由县级以上人民政府文化主管部门按照有关规定提出方案报同级财政部门审核后，由财政部门会同文化主管部门执行，并定期向社会公布资金使用情况。
会同分工核对
-/
def check_0930f9e5febf_30 : Rule := ⟨"非物质文化遗产保护专项资金的使用，由县级以上人民政府文化主管部门按照有关规定提出方案报同级财政部门审核后，", "财政部门", .assignment, .joint, "文化主管部门", "执行，并定期向社会公布资金使用情况"⟩
theorem rule_0930f9e5febf_30 (e : Evidence) :
    review check_0930f9e5febf_30 e = outcome .assignment (e check_0930f9e5febf_30).performed ∧
      outcome .assignment (e check_0930f9e5febf_30).performed ≠ .pending ↔
    corresponds check_0930f9e5febf_30 e ∧ outcome .assignment (e check_0930f9e5febf_30).performed ≠ .pending :=
  review_iff check_0930f9e5febf_30 e
example : tests check_0930f9e5febf_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
