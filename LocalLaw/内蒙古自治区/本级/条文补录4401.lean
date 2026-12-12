import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第三十一条（节选）　公路补偿、赔偿费标准由自治区交通运输主管部门会同发展改革、财政等部门根据公路工程造价定额标准制定和调整，并向社会公布。
会同分工核对
-/
def check_4efbf2d4673e_31 : Rule := ⟨"公路补偿、赔偿费标准", "自治区交通运输主管部门", .assignment, .joint, "发展改革、财政等部门", "根据公路工程造价定额标准制定和调整，并向社会公布"⟩
theorem rule_4efbf2d4673e_31 (e : Evidence) :
    review check_4efbf2d4673e_31 e = outcome .assignment (e check_4efbf2d4673e_31).performed ∧
      outcome .assignment (e check_4efbf2d4673e_31).performed ≠ .pending ↔
    corresponds check_4efbf2d4673e_31 e ∧ outcome .assignment (e check_4efbf2d4673e_31).performed ≠ .pending :=
  review_iff check_4efbf2d4673e_31 e
example : tests check_4efbf2d4673e_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第三十三条（节选）　永久性绿地名录由盟行政公署、设区的市人民政府城镇绿化主管部门会同有关部门认定，经本级人民政府批准后向社会公布，并报自治区人民政府住房和城乡建设主管部门备案。
会同分工核对
-/
def check_06852a159302_33 : Rule := ⟨"永久性绿地名录", "盟行政公署、设区的市人民政府城镇绿化主管部门", .assignment, .joint, "有关部门", "认定，经本级人民政府批准后向社会公布，并报自治区人民政府住房和城乡建设主管部门备案"⟩
theorem rule_06852a159302_33 (e : Evidence) :
    review check_06852a159302_33 e = outcome .assignment (e check_06852a159302_33).performed ∧
      outcome .assignment (e check_06852a159302_33).performed ≠ .pending ↔
    corresponds check_06852a159302_33 e ∧ outcome .assignment (e check_06852a159302_33).performed ≠ .pending :=
  review_iff check_06852a159302_33 e
example : tests check_06852a159302_33 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十条（节选）　根据保护文物的实际需要，经自治区人民政府批准，自治区人民政府文物行政部门可以会同同级自然资源部门在全国重点文物保护单位和自治区级文物保护单位的周围划出一定的建设控制地带，并予以公布。
会同办理许可核对
-/
def check_7a8372014cb8_20 : Rule := ⟨"根据保护文物的实际需要，经自治区人民政府批准，", "自治区人民政府文物行政部门", .option, .joint, "同级自然资源部门", "在全国重点文物保护单位和自治区级文物保护单位的周围划出一定的建设控制地带，并予以公布"⟩
theorem rule_7a8372014cb8_20 (e : Evidence) :
    review check_7a8372014cb8_20 e = outcome .option (e check_7a8372014cb8_20).performed ∧
      outcome .option (e check_7a8372014cb8_20).performed ≠ .pending ↔
    corresponds check_7a8372014cb8_20 e ∧ outcome .option (e check_7a8372014cb8_20).performed ≠ .pending :=
  review_iff check_7a8372014cb8_20 e
example : tests check_7a8372014cb8_20 =
    [.optional, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .optional, .optional, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
原文节选
第二十一条（节选）　考试工作由司法行政部门会同有关部门组织实施。
会同分工核对
-/
def check_b811b8fb2bad_21 : Rule := ⟨"考试工作", "司法行政部门", .assignment, .joint, "有关部门", "组织实施"⟩
theorem rule_b811b8fb2bad_21 (e : Evidence) :
    review check_b811b8fb2bad_21 e = outcome .assignment (e check_b811b8fb2bad_21).performed ∧
      outcome .assignment (e check_b811b8fb2bad_21).performed ≠ .pending ↔
    corresponds check_b811b8fb2bad_21 e ∧ outcome .assignment (e check_b811b8fb2bad_21).performed ≠ .pending :=
  review_iff check_b811b8fb2bad_21 e
example : tests check_b811b8fb2bad_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区革命文物保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4894d00c65
原文节选
第三十条（节选）　全国重点革命文物保护单位的建设控制地带，经自治区人民政府批准，由自治区人民政府的文物行政部门会同城乡规划行政部门划定并公布。
会同分工核对
-/
def check_2076cf565ee9_30 : Rule := ⟨"全国重点革命文物保护单位的建设控制地带，经自治区人民政府批准，", "自治区人民政府的文物行政部门", .assignment, .joint, "城乡规划行政部门", "划定并公布"⟩
theorem rule_2076cf565ee9_30 (e : Evidence) :
    review check_2076cf565ee9_30 e = outcome .assignment (e check_2076cf565ee9_30).performed ∧
      outcome .assignment (e check_2076cf565ee9_30).performed ≠ .pending ↔
    corresponds check_2076cf565ee9_30 e ∧ outcome .assignment (e check_2076cf565ee9_30).performed ≠ .pending :=
  review_iff check_2076cf565ee9_30 e
example : tests check_2076cf565ee9_30 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第二十二条（节选）　旗县级以上人民政府农牧主管部门应当会同有关部门推广科学的耕作制度，因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕；
会同办理义务核对
-/
def check_25dcaf5699e7_22 : Rule := ⟨"", "旗县级以上人民政府农牧主管部门", .duty, .joint, "有关部门", "推广科学的耕作制度，因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕"⟩
theorem rule_25dcaf5699e7_22 (e : Evidence) :
    review check_25dcaf5699e7_22 e = outcome .duty (e check_25dcaf5699e7_22).performed ∧
      outcome .duty (e check_25dcaf5699e7_22).performed ≠ .pending ↔
    corresponds check_25dcaf5699e7_22 e ∧ outcome .duty (e check_25dcaf5699e7_22).performed ≠ .pending :=
  review_iff check_25dcaf5699e7_22 e
example : tests check_25dcaf5699e7_22 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
