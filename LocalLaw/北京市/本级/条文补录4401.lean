import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十六条（节选）　示范区管理机构应当会同市有关部门，制定示范区创新创业型人才发展规划，建立健全人才培养、引进、使用、流动、评价等制度，为示范区内的人才发展提供服务和保障。
会同办理义务核对
-/
def check_735b9808b856_36 : Rule := ⟨"", "示范区管理机构", .duty, .joint, "市有关部门", "制定示范区创新创业型人才发展规划，建立健全人才培养、引进、使用、流动、评价等制度，为示范区内的人才发展提供服务和保障"⟩
theorem rule_735b9808b856_36 (e : Evidence) :
    review check_735b9808b856_36 e = outcome .duty (e check_735b9808b856_36).performed ∧
      outcome .duty (e check_735b9808b856_36).performed ≠ .pending ↔
    corresponds check_735b9808b856_36 e ∧ outcome .duty (e check_735b9808b856_36).performed ≠ .pending :=
  review_iff check_735b9808b856_36 e
example : tests check_735b9808b856_36 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十六条（节选）　公路补偿费标准由市交通行政管理部门会同市发展改革、财政等行政管理部门根据公路工程造价定额标准制定和调整，并向社会公布。
会同分工核对
-/
def check_45c91a7b44e6_36 : Rule := ⟨"公路补偿费标准", "市交通行政管理部门", .assignment, .joint, "市发展改革、财政等行政管理部门", "根据公路工程造价定额标准制定和调整，并向社会公布"⟩
theorem rule_45c91a7b44e6_36 (e : Evidence) :
    review check_45c91a7b44e6_36 e = outcome .assignment (e check_45c91a7b44e6_36).performed ∧
      outcome .assignment (e check_45c91a7b44e6_36).performed ≠ .pending ↔
    corresponds check_45c91a7b44e6_36 e ∧ outcome .assignment (e check_45c91a7b44e6_36).performed ≠ .pending :=
  review_iff check_45c91a7b44e6_36 e
example : tests check_45c91a7b44e6_36 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十条（节选）　农业农村、园林绿化部门应当会同生态环境、规划自然资源等部门，根据国家和本市有关规定，建立耕地、园地的土壤环境质量类别分类清单，并动态更新。
会同办理义务核对
-/
def check_d51425112e1d_30 : Rule := ⟨"", "农业农村、园林绿化部门", .duty, .joint, "生态环境、规划自然资源等部门", "根据国家和本市有关规定，建立耕地、园地的土壤环境质量类别分类清单，并动态更新"⟩
theorem rule_d51425112e1d_30 (e : Evidence) :
    review check_d51425112e1d_30 e = outcome .duty (e check_d51425112e1d_30).performed ∧
      outcome .duty (e check_d51425112e1d_30).performed ≠ .pending ↔
    corresponds check_d51425112e1d_30 e ∧ outcome .duty (e check_d51425112e1d_30).performed ≠ .pending :=
  review_iff check_d51425112e1d_30 e
example : tests check_d51425112e1d_30 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十三条（节选）　市住房城乡建设、规划自然资源部门应当会同有关部门，建立科学合理的并联办理工作机制，优化程序，提高效率。
会同办理义务核对
-/
def check_491eeed24ef3_43 : Rule := ⟨"", "市住房城乡建设、规划自然资源部门", .duty, .joint, "有关部门", "建立科学合理的并联办理工作机制，优化程序，提高效率"⟩
theorem rule_491eeed24ef3_43 (e : Evidence) :
    review check_491eeed24ef3_43 e = outcome .duty (e check_491eeed24ef3_43).performed ∧
      outcome .duty (e check_491eeed24ef3_43).performed ≠ .pending ↔
    corresponds check_491eeed24ef3_43 e ∧ outcome .duty (e check_491eeed24ef3_43).performed ≠ .pending :=
  review_iff check_491eeed24ef3_43 e
example : tests check_491eeed24ef3_43 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十八条（节选）　工业园区目录由市经济信息化行政主管部门会同有关部门制定并公布。
会同分工核对
-/
def check_070b03337fb1_48 : Rule := ⟨"工业园区目录", "市经济信息化行政主管部门", .assignment, .joint, "有关部门", "制定并公布"⟩
theorem rule_070b03337fb1_48 (e : Evidence) :
    review check_070b03337fb1_48 e = outcome .assignment (e check_070b03337fb1_48).performed ∧
      outcome .assignment (e check_070b03337fb1_48).performed ≠ .pending ↔
    corresponds check_070b03337fb1_48 e ∧ outcome .assignment (e check_070b03337fb1_48).performed ≠ .pending :=
  review_iff check_070b03337fb1_48 e
example : tests check_070b03337fb1_48 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第五十四条（节选）　市住房城乡建设、规划行政主管部门应当会同有关部门，推进既有建筑节能改造，执行新建建筑强制性节能标准，减少能源消耗和大气污染物排放。
会同办理义务核对
-/
def check_070b03337fb1_54 : Rule := ⟨"", "市住房城乡建设、规划行政主管部门", .duty, .joint, "有关部门", "推进既有建筑节能改造，执行新建建筑强制性节能标准，减少能源消耗和大气污染物排放"⟩
theorem rule_070b03337fb1_54 (e : Evidence) :
    review check_070b03337fb1_54 e = outcome .duty (e check_070b03337fb1_54).performed ∧
      outcome .duty (e check_070b03337fb1_54).performed ≠ .pending ↔
    corresponds check_070b03337fb1_54 e ∧ outcome .duty (e check_070b03337fb1_54).performed ≠ .pending :=
  review_iff check_070b03337fb1_54 e
example : tests check_070b03337fb1_54 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十三条（节选）　人力资源社会保障、交通运输、市场监管、邮政、网信等部门应当会同同级总工会，按照职责分工指导平台企业、平台用工合作企业依法规范用工，建立健全保障平台用工劳动者权益的协商协调机制。
会同办理义务核对
-/
def check_b6dee3f2f244_23 : Rule := ⟨"", "人力资源社会保障、交通运输、市场监管、邮政、网信等部门", .duty, .joint, "同级总工会", "按照职责分工指导平台企业、平台用工合作企业依法规范用工，建立健全保障平台用工劳动者权益的协商协调机制"⟩
theorem rule_b6dee3f2f244_23 (e : Evidence) :
    review check_b6dee3f2f244_23 e = outcome .duty (e check_b6dee3f2f244_23).performed ∧
      outcome .duty (e check_b6dee3f2f244_23).performed ≠ .pending ↔
    corresponds check_b6dee3f2f244_23 e ∧ outcome .duty (e check_b6dee3f2f244_23).performed ≠ .pending :=
  review_iff check_b6dee3f2f244_23 e
example : tests check_b6dee3f2f244_23 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十一条（节选）　市园林绿化部门应当会同财政、农业农村、生态环境等有关部门，根据公益林资源总量、生态产品价值、碳汇量增长情况、全市国民经济和社会发展水平等因素，健全公益林生态效益补偿动态调整机制。
会同办理义务核对
-/
def check_663cc1b16af1_31 : Rule := ⟨"", "市园林绿化部门", .duty, .joint, "财政、农业农村、生态环境等有关部门", "根据公益林资源总量、生态产品价值、碳汇量增长情况、全市国民经济和社会发展水平等因素，健全公益林生态效益补偿动态调整机制"⟩
theorem rule_663cc1b16af1_31 (e : Evidence) :
    review check_663cc1b16af1_31 e = outcome .duty (e check_663cc1b16af1_31).performed ∧
      outcome .duty (e check_663cc1b16af1_31).performed ≠ .pending ↔
    corresponds check_663cc1b16af1_31 e ∧ outcome .duty (e check_663cc1b16af1_31).performed ≠ .pending :=
  review_iff check_663cc1b16af1_31 e
example : tests check_663cc1b16af1_31 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十九条（节选）　发展改革、经济和信息化、科技、商务等部门应当会同知识产权部门，对政府投资的重大经济科技项目组织开展知识产权综合分析与评估，防范和化解知识产权风险。
会同办理义务核对
-/
def check_37cf4ece56e5_39 : Rule := ⟨"", "发展改革、经济和信息化、科技、商务等部门", .duty, .joint, "知识产权部门", "对政府投资的重大经济科技项目组织开展知识产权综合分析与评估，防范和化解知识产权风险"⟩
theorem rule_37cf4ece56e5_39 (e : Evidence) :
    review check_37cf4ece56e5_39 e = outcome .duty (e check_37cf4ece56e5_39).performed ∧
      outcome .duty (e check_37cf4ece56e5_39).performed ≠ .pending ↔
    corresponds check_37cf4ece56e5_39 e ∧ outcome .duty (e check_37cf4ece56e5_39).performed ≠ .pending :=
  review_iff check_37cf4ece56e5_39 e
example : tests check_37cf4ece56e5_39 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十一条（节选）　市、区文化和旅游主管部门应当会同有关部门，组织代表性传承人、后继人才及相关从业者等参加相关研修、研习和培训，提高其文化艺术素养、技能水平、项目运营管理能力等。
会同办理义务核对
-/
def check_b5d83e6244aa_31 : Rule := ⟨"", "市、区文化和旅游主管部门", .duty, .joint, "有关部门", "组织代表性传承人、后继人才及相关从业者等参加相关研修、研习和培训，提高其文化艺术素养、技能水平、项目运营管理能力等"⟩
theorem rule_b5d83e6244aa_31 (e : Evidence) :
    review check_b5d83e6244aa_31 e = outcome .duty (e check_b5d83e6244aa_31).performed ∧
      outcome .duty (e check_b5d83e6244aa_31).performed ≠ .pending ↔
    corresponds check_b5d83e6244aa_31 e ∧ outcome .duty (e check_b5d83e6244aa_31).performed ≠ .pending :=
  review_iff check_b5d83e6244aa_31 e
example : tests check_b5d83e6244aa_31 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第五十二条（节选）　市文化和旅游主管部门应当会同科技、经济信息化等部门，组织开展与非物质文化遗产有关的科学技术研究；
会同办理义务核对
-/
def check_b5d83e6244aa_52 : Rule := ⟨"", "市文化和旅游主管部门", .duty, .joint, "科技、经济信息化等部门", "组织开展与非物质文化遗产有关的科学技术研究"⟩
theorem rule_b5d83e6244aa_52 (e : Evidence) :
    review check_b5d83e6244aa_52 e = outcome .duty (e check_b5d83e6244aa_52).performed ∧
      outcome .duty (e check_b5d83e6244aa_52).performed ≠ .pending ↔
    corresponds check_b5d83e6244aa_52 e ∧ outcome .duty (e check_b5d83e6244aa_52).performed ≠ .pending :=
  review_iff check_b5d83e6244aa_52 e
example : tests check_b5d83e6244aa_52 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
