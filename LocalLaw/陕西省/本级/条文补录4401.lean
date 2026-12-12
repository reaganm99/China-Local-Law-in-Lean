import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十六条（节选）　收费公路与其他公路或者城市道路的分界，由省交通运输主管部门会同有关部门划定并设置分界标志，明确管理和养护责任。
会同分工核对
-/
def check_d932bb9df816_56 : Rule := ⟨"收费公路与其他公路或者城市道路的分界，", "省交通运输主管部门", .assignment, .joint, "有关部门", "划定并设置分界标志，明确管理和养护责任"⟩
theorem rule_d932bb9df816_56 (e : Evidence) :
    review check_d932bb9df816_56 e = outcome .assignment (e check_d932bb9df816_56).performed ∧
      outcome .assignment (e check_d932bb9df816_56).performed ≠ .pending ↔
    corresponds check_d932bb9df816_56 e ∧ outcome .assignment (e check_d932bb9df816_56).performed ≠ .pending :=
  review_iff check_d932bb9df816_56 e
example : tests check_d932bb9df816_56 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十八条（节选）　本省县级以上地下水取水总量控制指标和地下水水位控制指标，由省水行政主管部门会同有关部门，根据国家下达的地下水取水总量控制指标制定，经省人民政府批准后下达实施，并报国务院水行政主管部门或者其授权的流域管理机构备案。
会同分工核对
-/
def check_5cbe3c1717c0_18 : Rule := ⟨"本省县级以上地下水取水总量控制指标和地下水水位控制指标，", "省水行政主管部门", .assignment, .joint, "有关部门", "根据国家下达的地下水取水总量控制指标制定，经省人民政府批准后下达实施，并报国务院水行政主管部门或者其授权的流域管理机构备案"⟩
theorem rule_5cbe3c1717c0_18 (e : Evidence) :
    review check_5cbe3c1717c0_18 e = outcome .assignment (e check_5cbe3c1717c0_18).performed ∧
      outcome .assignment (e check_5cbe3c1717c0_18).performed ≠ .pending ↔
    corresponds check_5cbe3c1717c0_18 e ∧ outcome .assignment (e check_5cbe3c1717c0_18).performed ≠ .pending :=
  review_iff check_5cbe3c1717c0_18 e
example : tests check_5cbe3c1717c0_18 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十二条（节选）　民政部门应当会同有关部门推动敬老优待工作程序和相关证件的电子化、便利化。
会同办理义务核对
-/
def check_d8db80da7842_52 : Rule := ⟨"", "民政部门", .duty, .joint, "有关部门", "推动敬老优待工作程序和相关证件的电子化、便利化"⟩
theorem rule_d8db80da7842_52 (e : Evidence) :
    review check_d8db80da7842_52 e = outcome .duty (e check_d8db80da7842_52).performed ∧
      outcome .duty (e check_d8db80da7842_52).performed ≠ .pending ↔
    corresponds check_d8db80da7842_52 e ∧ outcome .duty (e check_d8db80da7842_52).performed ≠ .pending :=
  review_iff check_d8db80da7842_52 e
example : tests check_d8db80da7842_52 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十一条（节选）　法律援助适用的经济困难标准由省司法行政部门会同财政、民政部门，根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报省人民政府确定后实施并向社会公布。
会同分工核对
-/
def check_2567c2f6331b_21 : Rule := ⟨"法律援助适用的经济困难标准", "省司法行政部门", .assignment, .joint, "财政、民政部门", "根据国民经济与社会发展现状、城乡居民收入状况和法律援助工作需要等因素提出，报省人民政府确定后实施并向社会公布"⟩
theorem rule_2567c2f6331b_21 (e : Evidence) :
    review check_2567c2f6331b_21 e = outcome .assignment (e check_2567c2f6331b_21).performed ∧
      outcome .assignment (e check_2567c2f6331b_21).performed ≠ .pending ↔
    corresponds check_2567c2f6331b_21 e ∧ outcome .assignment (e check_2567c2f6331b_21).performed ≠ .pending :=
  review_iff check_2567c2f6331b_21 e
example : tests check_2567c2f6331b_21 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十三条（节选）　建设控制地带经省人民政府批准，由省文物行政主管部门会同建设行政主管部门依法划定并公布。
会同分工核对
-/
def check_e26d9d33de57_13 : Rule := ⟨"建设控制地带经省人民政府批准，", "省文物行政主管部门", .assignment, .joint, "建设行政主管部门", "依法划定并公布"⟩
theorem rule_e26d9d33de57_13 (e : Evidence) :
    review check_e26d9d33de57_13 e = outcome .assignment (e check_e26d9d33de57_13).performed ∧
      outcome .assignment (e check_e26d9d33de57_13).performed ≠ .pending ↔
    corresponds check_e26d9d33de57_13 e ∧ outcome .assignment (e check_e26d9d33de57_13).performed ≠ .pending :=
  review_iff check_e26d9d33de57_13 e
example : tests check_e26d9d33de57_13 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十八条（节选）　守信激励措施清单由省社会信用体系建设主管部门会同有关部门依照法律、法规和国家有关规定编制。
会同分工核对
-/
def check_4f2315f8572f_28 : Rule := ⟨"守信激励措施清单", "省社会信用体系建设主管部门", .assignment, .joint, "有关部门", "依照法律、法规和国家有关规定编制"⟩
theorem rule_4f2315f8572f_28 (e : Evidence) :
    review check_4f2315f8572f_28 e = outcome .assignment (e check_4f2315f8572f_28).performed ∧
      outcome .assignment (e check_4f2315f8572f_28).performed ≠ .pending ↔
    corresponds check_4f2315f8572f_28 e ∧ outcome .assignment (e check_4f2315f8572f_28).performed ≠ .pending :=
  review_iff check_4f2315f8572f_28 e
example : tests check_4f2315f8572f_28 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十一条（节选）　省重点保护野生植物名录由省林业主管部门会同省农业农村、住房城乡建设等主管部门编制和调整，经省人民政府批准并公布，报国务院备案。
会同分工核对
-/
def check_dfa9e110d150_11 : Rule := ⟨"省重点保护野生植物名录", "省林业主管部门", .assignment, .joint, "省农业农村、住房城乡建设等主管部门", "编制和调整，经省人民政府批准并公布，报国务院备案"⟩
theorem rule_dfa9e110d150_11 (e : Evidence) :
    review check_dfa9e110d150_11 e = outcome .assignment (e check_dfa9e110d150_11).performed ∧
      outcome .assignment (e check_dfa9e110d150_11).performed ≠ .pending ↔
    corresponds check_dfa9e110d150_11 e ∧ outcome .assignment (e check_dfa9e110d150_11).performed ≠ .pending :=
  review_iff check_dfa9e110d150_11 e
example : tests check_dfa9e110d150_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
