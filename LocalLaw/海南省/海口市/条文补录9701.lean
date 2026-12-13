import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二条（节选）　代表建议、批评和意见的提出和办理工作应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，始终同人民群众保持密切联系，着力推动解决人民群众最关心、最直接、最现实的利益问题。
应为事项正反记录核对
-/
def check_d452c2f4128a_2 : Rule :=
  ⟨"代表建议、批评和意见的提出和办理工作", .duty, "坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，践行全过程人民民主，始终同人民群众保持密切联系，着力推动解决人民群众最关心、最直接、最现实的利益问题"⟩
theorem rule_d452c2f4128a_2 (e : Evidence) :
    (review check_d452c2f4128a_2 e = present check_d452c2f4128a_2.mode ↔ eligible check_d452c2f4128a_2 e ∧
      e.confirms check_d452c2f4128a_2.conduct = .yes ∧ e.refutes check_d452c2f4128a_2.conduct = .no) ∧
    (review check_d452c2f4128a_2 e = absent check_d452c2f4128a_2.mode ↔ eligible check_d452c2f4128a_2 e ∧
      e.confirms check_d452c2f4128a_2.conduct = .no ∧ e.refutes check_d452c2f4128a_2.conduct = .yes) ∧
    (review check_d452c2f4128a_2 e = .conflict ↔ eligible check_d452c2f4128a_2 e ∧
      e.confirms check_d452c2f4128a_2.conduct = .yes ∧ e.refutes check_d452c2f4128a_2.conduct = .yes) :=
  outcomes check_d452c2f4128a_2 e
example : tests check_d452c2f4128a_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第六条（节选）　对属于上述情形的，向代表说明情况后，可以退回代表或者由代表修改完善后再次提交。
可选事项正反记录核对
-/
def check_d452c2f4128a_6 : Rule :=
  ⟨"对属于上述情形的，向代表说明情况后，", .choice, "退回代表或者由代表修改完善后再次提交"⟩
theorem rule_d452c2f4128a_6 (e : Evidence) :
    (review check_d452c2f4128a_6 e = present check_d452c2f4128a_6.mode ↔ eligible check_d452c2f4128a_6 e ∧
      e.confirms check_d452c2f4128a_6.conduct = .yes ∧ e.refutes check_d452c2f4128a_6.conduct = .no) ∧
    (review check_d452c2f4128a_6 e = absent check_d452c2f4128a_6.mode ↔ eligible check_d452c2f4128a_6 e ∧
      e.confirms check_d452c2f4128a_6.conduct = .no ∧ e.refutes check_d452c2f4128a_6.conduct = .yes) ∧
    (review check_d452c2f4128a_6 e = .conflict ↔ eligible check_d452c2f4128a_6 e ∧
      e.confirms check_d452c2f4128a_6.conduct = .yes ∧ e.refutes check_d452c2f4128a_6.conduct = .yes) :=
  outcomes check_d452c2f4128a_6 e
example : tests check_d452c2f4128a_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第八条（节选）　市人民代表大会会议举行前，常务委员会、市人民政府、市中级人民法院、市人民检察院应当通过多种形式，征求代表对有关工作报告稿的意见。
应为事项正反记录核对
-/
def check_7088bbed4a44_8 : Rule :=
  ⟨"市人民代表大会会议举行前，常务委员会、市人民政府、市中级人民法院、市人民检察院", .duty, "通过多种形式，征求代表对有关工作报告稿的意见"⟩
theorem rule_7088bbed4a44_8 (e : Evidence) :
    (review check_7088bbed4a44_8 e = present check_7088bbed4a44_8.mode ↔ eligible check_7088bbed4a44_8 e ∧
      e.confirms check_7088bbed4a44_8.conduct = .yes ∧ e.refutes check_7088bbed4a44_8.conduct = .no) ∧
    (review check_7088bbed4a44_8 e = absent check_7088bbed4a44_8.mode ↔ eligible check_7088bbed4a44_8 e ∧
      e.confirms check_7088bbed4a44_8.conduct = .no ∧ e.refutes check_7088bbed4a44_8.conduct = .yes) ∧
    (review check_7088bbed4a44_8 e = .conflict ↔ eligible check_7088bbed4a44_8 e ∧
      e.confirms check_7088bbed4a44_8.conduct = .yes ∧ e.refutes check_7088bbed4a44_8.conduct = .yes) :=
  outcomes check_7088bbed4a44_8 e
example : tests check_7088bbed4a44_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十一条（节选）　各项工作报告应当在会议举行前印发代表。
应为事项正反记录核对
-/
def check_7088bbed4a44_31 : Rule :=
  ⟨"各项工作报告", .duty, "在会议举行前印发代表"⟩
theorem rule_7088bbed4a44_31 (e : Evidence) :
    (review check_7088bbed4a44_31 e = present check_7088bbed4a44_31.mode ↔ eligible check_7088bbed4a44_31 e ∧
      e.confirms check_7088bbed4a44_31.conduct = .yes ∧ e.refutes check_7088bbed4a44_31.conduct = .no) ∧
    (review check_7088bbed4a44_31 e = absent check_7088bbed4a44_31.mode ↔ eligible check_7088bbed4a44_31 e ∧
      e.confirms check_7088bbed4a44_31.conduct = .no ∧ e.refutes check_7088bbed4a44_31.conduct = .yes) ∧
    (review check_7088bbed4a44_31 e = .conflict ↔ eligible check_7088bbed4a44_31 e ∧
      e.confirms check_7088bbed4a44_31.conduct = .yes ∧ e.refutes check_7088bbed4a44_31.conduct = .yes) :=
  outcomes check_7088bbed4a44_31 e
example : tests check_7088bbed4a44_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十四条（节选）　市人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_7088bbed4a44_54 : Rule :=
  ⟨"市人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_7088bbed4a44_54 (e : Evidence) :
    (review check_7088bbed4a44_54 e = present check_7088bbed4a44_54.mode ↔ eligible check_7088bbed4a44_54 e ∧
      e.confirms check_7088bbed4a44_54.conduct = .yes ∧ e.refutes check_7088bbed4a44_54.conduct = .no) ∧
    (review check_7088bbed4a44_54 e = absent check_7088bbed4a44_54.mode ↔ eligible check_7088bbed4a44_54 e ∧
      e.confirms check_7088bbed4a44_54.conduct = .no ∧ e.refutes check_7088bbed4a44_54.conduct = .yes) ∧
    (review check_7088bbed4a44_54 e = .conflict ↔ eligible check_7088bbed4a44_54 e ∧
      e.confirms check_7088bbed4a44_54.conduct = .yes ∧ e.refutes check_7088bbed4a44_54.conduct = .yes) :=
  outcomes check_7088bbed4a44_54 e
example : tests check_7088bbed4a44_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四条（节选）　涉及土地利用和空间安排的各类专项规划应当服从城市总体规划和土地利用总体规划。
应为事项正反记录核对
-/
def check_bfbbf9ab7d58_4 : Rule :=
  ⟨"涉及土地利用和空间安排的各类专项规划", .duty, "服从城市总体规划和土地利用总体规划"⟩
theorem rule_bfbbf9ab7d58_4 (e : Evidence) :
    (review check_bfbbf9ab7d58_4 e = present check_bfbbf9ab7d58_4.mode ↔ eligible check_bfbbf9ab7d58_4 e ∧
      e.confirms check_bfbbf9ab7d58_4.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_4.conduct = .no) ∧
    (review check_bfbbf9ab7d58_4 e = absent check_bfbbf9ab7d58_4.mode ↔ eligible check_bfbbf9ab7d58_4 e ∧
      e.confirms check_bfbbf9ab7d58_4.conduct = .no ∧ e.refutes check_bfbbf9ab7d58_4.conduct = .yes) ∧
    (review check_bfbbf9ab7d58_4 e = .conflict ↔ eligible check_bfbbf9ab7d58_4 e ∧
      e.confirms check_bfbbf9ab7d58_4.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_4.conduct = .yes) :=
  outcomes check_bfbbf9ab7d58_4 e
example : tests check_bfbbf9ab7d58_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第二十九条（节选）　市、区、镇人民政府应当依据城市、镇、特定地区的总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关和本级人民代表大会常务委员会备案，或者向镇人民代表大会报告。
应为事项正反记录核对
-/
def check_bfbbf9ab7d58_29 : Rule :=
  ⟨"市、区、镇人民政府", .duty, "依据城市、镇、特定地区的总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，报总体规划审批机关和本级人民代表大会常务委员会备案，或者向镇人民代表大会报告"⟩
theorem rule_bfbbf9ab7d58_29 (e : Evidence) :
    (review check_bfbbf9ab7d58_29 e = present check_bfbbf9ab7d58_29.mode ↔ eligible check_bfbbf9ab7d58_29 e ∧
      e.confirms check_bfbbf9ab7d58_29.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_29.conduct = .no) ∧
    (review check_bfbbf9ab7d58_29 e = absent check_bfbbf9ab7d58_29.mode ↔ eligible check_bfbbf9ab7d58_29 e ∧
      e.confirms check_bfbbf9ab7d58_29.conduct = .no ∧ e.refutes check_bfbbf9ab7d58_29.conduct = .yes) ∧
    (review check_bfbbf9ab7d58_29 e = .conflict ↔ eligible check_bfbbf9ab7d58_29 e ∧
      e.confirms check_bfbbf9ab7d58_29.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_29.conduct = .yes) :=
  outcomes check_bfbbf9ab7d58_29 e
example : tests check_bfbbf9ab7d58_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十二条（节选）　以划拨方式提供国有土地使用权以外的建设项目用地不需要申请选址意见书，有关部门在批准、核准或者备案前，应当征求同级城乡规划主管部门对项目选址的意见。
应为事项正反记录核对
-/
def check_bfbbf9ab7d58_32 : Rule :=
  ⟨"以划拨方式提供国有土地使用权以外的建设项目用地不需要申请选址意见书，有关部门在批准、核准或者备案前，", .duty, "征求同级城乡规划主管部门对项目选址的意见"⟩
theorem rule_bfbbf9ab7d58_32 (e : Evidence) :
    (review check_bfbbf9ab7d58_32 e = present check_bfbbf9ab7d58_32.mode ↔ eligible check_bfbbf9ab7d58_32 e ∧
      e.confirms check_bfbbf9ab7d58_32.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_32.conduct = .no) ∧
    (review check_bfbbf9ab7d58_32 e = absent check_bfbbf9ab7d58_32.mode ↔ eligible check_bfbbf9ab7d58_32 e ∧
      e.confirms check_bfbbf9ab7d58_32.conduct = .no ∧ e.refutes check_bfbbf9ab7d58_32.conduct = .yes) ∧
    (review check_bfbbf9ab7d58_32 e = .conflict ↔ eligible check_bfbbf9ab7d58_32 e ∧
      e.confirms check_bfbbf9ab7d58_32.conduct = .yes ∧ e.refutes check_bfbbf9ab7d58_32.conduct = .yes) :=
  outcomes check_bfbbf9ab7d58_32 e
example : tests check_bfbbf9ab7d58_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第九条（节选）　城市公共交通客运专项规划应当包括各种城市公共交通方式的构成比例和规模、公共交通服务设施的用地范围、公交客运线路布局、枢纽和场站布局、车辆配置、设施配置、公共汽车专用道等。
应为事项正反记录核对
-/
def check_11d0d8697cc2_9 : Rule :=
  ⟨"城市公共交通客运专项规划", .duty, "包括各种城市公共交通方式的构成比例和规模、公共交通服务设施的用地范围、公交客运线路布局、枢纽和场站布局、车辆配置、设施配置、公共汽车专用道等"⟩
theorem rule_11d0d8697cc2_9 (e : Evidence) :
    (review check_11d0d8697cc2_9 e = present check_11d0d8697cc2_9.mode ↔ eligible check_11d0d8697cc2_9 e ∧
      e.confirms check_11d0d8697cc2_9.conduct = .yes ∧ e.refutes check_11d0d8697cc2_9.conduct = .no) ∧
    (review check_11d0d8697cc2_9 e = absent check_11d0d8697cc2_9.mode ↔ eligible check_11d0d8697cc2_9 e ∧
      e.confirms check_11d0d8697cc2_9.conduct = .no ∧ e.refutes check_11d0d8697cc2_9.conduct = .yes) ∧
    (review check_11d0d8697cc2_9 e = .conflict ↔ eligible check_11d0d8697cc2_9 e ∧
      e.confirms check_11d0d8697cc2_9.conduct = .yes ∧ e.refutes check_11d0d8697cc2_9.conduct = .yes) :=
  outcomes check_11d0d8697cc2_9 e
example : tests check_11d0d8697cc2_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第九条（节选）　国土空间总体规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。
应为事项正反记录核对
-/
def check_3b0caa63b752_9 : Rule :=
  ⟨"国土空间总体规划", .duty, "安排与城市性质、规模和发展需要相适应的绿化用地面积"⟩
theorem rule_3b0caa63b752_9 (e : Evidence) :
    (review check_3b0caa63b752_9 e = present check_3b0caa63b752_9.mode ↔ eligible check_3b0caa63b752_9 e ∧
      e.confirms check_3b0caa63b752_9.conduct = .yes ∧ e.refutes check_3b0caa63b752_9.conduct = .no) ∧
    (review check_3b0caa63b752_9 e = absent check_3b0caa63b752_9.mode ↔ eligible check_3b0caa63b752_9 e ∧
      e.confirms check_3b0caa63b752_9.conduct = .no ∧ e.refutes check_3b0caa63b752_9.conduct = .yes) ∧
    (review check_3b0caa63b752_9 e = .conflict ↔ eligible check_3b0caa63b752_9 e ∧
      e.confirms check_3b0caa63b752_9.conduct = .yes ∧ e.refutes check_3b0caa63b752_9.conduct = .yes) :=
  outcomes check_3b0caa63b752_9 e
example : tests check_3b0caa63b752_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第十二条（节选）　市、区人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老基本公共服务内容，提高服务标准，扩大服务保障对象。
应为事项正反记录核对
-/
def check_53b99561f587_12 : Rule :=
  ⟨"市、区人民政府", .duty, "根据人口老龄化程度、经济社会发展水平和养老服务供给状况，逐步增加居家养老基本公共服务内容，提高服务标准，扩大服务保障对象"⟩
theorem rule_53b99561f587_12 (e : Evidence) :
    (review check_53b99561f587_12 e = present check_53b99561f587_12.mode ↔ eligible check_53b99561f587_12 e ∧
      e.confirms check_53b99561f587_12.conduct = .yes ∧ e.refutes check_53b99561f587_12.conduct = .no) ∧
    (review check_53b99561f587_12 e = absent check_53b99561f587_12.mode ↔ eligible check_53b99561f587_12 e ∧
      e.confirms check_53b99561f587_12.conduct = .no ∧ e.refutes check_53b99561f587_12.conduct = .yes) ∧
    (review check_53b99561f587_12 e = .conflict ↔ eligible check_53b99561f587_12 e ∧
      e.confirms check_53b99561f587_12.conduct = .yes ∧ e.refutes check_53b99561f587_12.conduct = .yes) :=
  outcomes check_53b99561f587_12 e
example : tests check_53b99561f587_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第七条（节选）　市政设施建设和管理应当服务培育壮大城市发展新动能，加强园区、商圈市政设施配套保障，强化现代移动通信网络、算力设施系统建设，为园区发展、产业聚集、商业配套、服务升级等提供新型市政基础设施供给。
应为事项正反记录核对
-/
def check_49e1a0e23cd7_7 : Rule :=
  ⟨"市政设施建设和管理", .duty, "服务培育壮大城市发展新动能，加强园区、商圈市政设施配套保障，强化现代移动通信网络、算力设施系统建设，为园区发展、产业聚集、商业配套、服务升级等提供新型市政基础设施供给"⟩
theorem rule_49e1a0e23cd7_7 (e : Evidence) :
    (review check_49e1a0e23cd7_7 e = present check_49e1a0e23cd7_7.mode ↔ eligible check_49e1a0e23cd7_7 e ∧
      e.confirms check_49e1a0e23cd7_7.conduct = .yes ∧ e.refutes check_49e1a0e23cd7_7.conduct = .no) ∧
    (review check_49e1a0e23cd7_7 e = absent check_49e1a0e23cd7_7.mode ↔ eligible check_49e1a0e23cd7_7 e ∧
      e.confirms check_49e1a0e23cd7_7.conduct = .no ∧ e.refutes check_49e1a0e23cd7_7.conduct = .yes) ∧
    (review check_49e1a0e23cd7_7 e = .conflict ↔ eligible check_49e1a0e23cd7_7 e ∧
      e.confirms check_49e1a0e23cd7_7.conduct = .yes ∧ e.refutes check_49e1a0e23cd7_7.conduct = .yes) :=
  outcomes check_49e1a0e23cd7_7 e
example : tests check_49e1a0e23cd7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十九条（节选）　对不符合与道路照明设施安全距离标准、影响照明效果或者危及道路照明设施安全运行的树木，城市管理部门或者城市道路照明维护管理单位应当按照有关规定及时进行修剪。
应为事项正反记录核对
-/
def check_49e1a0e23cd7_49 : Rule :=
  ⟨"对不符合与道路照明设施安全距离标准、影响照明效果或者危及道路照明设施安全运行的树木，城市管理部门或者城市道路照明维护管理单位", .duty, "按照有关规定及时进行修剪"⟩
theorem rule_49e1a0e23cd7_49 (e : Evidence) :
    (review check_49e1a0e23cd7_49 e = present check_49e1a0e23cd7_49.mode ↔ eligible check_49e1a0e23cd7_49 e ∧
      e.confirms check_49e1a0e23cd7_49.conduct = .yes ∧ e.refutes check_49e1a0e23cd7_49.conduct = .no) ∧
    (review check_49e1a0e23cd7_49 e = absent check_49e1a0e23cd7_49.mode ↔ eligible check_49e1a0e23cd7_49 e ∧
      e.confirms check_49e1a0e23cd7_49.conduct = .no ∧ e.refutes check_49e1a0e23cd7_49.conduct = .yes) ∧
    (review check_49e1a0e23cd7_49 e = .conflict ↔ eligible check_49e1a0e23cd7_49 e ∧
      e.confirms check_49e1a0e23cd7_49.conduct = .yes ∧ e.refutes check_49e1a0e23cd7_49.conduct = .yes) :=
  outcomes check_49e1a0e23cd7_49 e
example : tests check_49e1a0e23cd7_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第四十四条（节选）　街道办事处、镇人民政府应当在区房屋行政管理部门指导下建立居民自建房屋安全管理制度,建立辖区居民自建房屋安全管理档案，加强辖区内居民自建房屋安全的巡查，做好日常监督管理工作。
应为事项正反记录核对
-/
def check_60382a2061a4_44 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "在区房屋行政管理部门指导下建立居民自建房屋安全管理制度,建立辖区居民自建房屋安全管理档案，加强辖区内居民自建房屋安全的巡查，做好日常监督管理工作"⟩
theorem rule_60382a2061a4_44 (e : Evidence) :
    (review check_60382a2061a4_44 e = present check_60382a2061a4_44.mode ↔ eligible check_60382a2061a4_44 e ∧
      e.confirms check_60382a2061a4_44.conduct = .yes ∧ e.refutes check_60382a2061a4_44.conduct = .no) ∧
    (review check_60382a2061a4_44 e = absent check_60382a2061a4_44.mode ↔ eligible check_60382a2061a4_44 e ∧
      e.confirms check_60382a2061a4_44.conduct = .no ∧ e.refutes check_60382a2061a4_44.conduct = .yes) ∧
    (review check_60382a2061a4_44 e = .conflict ↔ eligible check_60382a2061a4_44 e ∧
      e.confirms check_60382a2061a4_44.conduct = .yes ∧ e.refutes check_60382a2061a4_44.conduct = .yes) :=
  outcomes check_60382a2061a4_44 e
example : tests check_60382a2061a4_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十条（节选）　专项风险资金应当专款专用，市、区教育行政部门依法对专项风险资金的预留、管理和处置进行监督。
应为事项正反记录核对
-/
def check_039f9bb9df6c_30 : Rule :=
  ⟨"专项风险资金", .duty, "专款专用，市、区教育行政部门依法对专项风险资金的预留、管理和处置进行监督"⟩
theorem rule_039f9bb9df6c_30 (e : Evidence) :
    (review check_039f9bb9df6c_30 e = present check_039f9bb9df6c_30.mode ↔ eligible check_039f9bb9df6c_30 e ∧
      e.confirms check_039f9bb9df6c_30.conduct = .yes ∧ e.refutes check_039f9bb9df6c_30.conduct = .no) ∧
    (review check_039f9bb9df6c_30 e = absent check_039f9bb9df6c_30.mode ↔ eligible check_039f9bb9df6c_30 e ∧
      e.confirms check_039f9bb9df6c_30.conduct = .no ∧ e.refutes check_039f9bb9df6c_30.conduct = .yes) ∧
    (review check_039f9bb9df6c_30 e = .conflict ↔ eligible check_039f9bb9df6c_30 e ∧
      e.confirms check_039f9bb9df6c_30.conduct = .yes ∧ e.refutes check_039f9bb9df6c_30.conduct = .yes) :=
  outcomes check_039f9bb9df6c_30 e
example : tests check_039f9bb9df6c_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第七条（节选）　社区居委会服务场所的设置应当方便居民办事和生活。
应为事项正反记录核对
-/
def check_55762765ede7_7 : Rule :=
  ⟨"社区居委会服务场所的设置", .duty, "方便居民办事和生活"⟩
theorem rule_55762765ede7_7 (e : Evidence) :
    (review check_55762765ede7_7 e = present check_55762765ede7_7.mode ↔ eligible check_55762765ede7_7 e ∧
      e.confirms check_55762765ede7_7.conduct = .yes ∧ e.refutes check_55762765ede7_7.conduct = .no) ∧
    (review check_55762765ede7_7 e = absent check_55762765ede7_7.mode ↔ eligible check_55762765ede7_7 e ∧
      e.confirms check_55762765ede7_7.conduct = .no ∧ e.refutes check_55762765ede7_7.conduct = .yes) ∧
    (review check_55762765ede7_7 e = .conflict ↔ eligible check_55762765ede7_7 e ∧
      e.confirms check_55762765ede7_7.conduct = .yes ∧ e.refutes check_55762765ede7_7.conduct = .yes) :=
  outcomes check_55762765ede7_7 e
example : tests check_55762765ede7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十五条（节选）　科普工作应当面向全市公民，以未成年人、农民、城镇劳动人口、领导干部和公务员等重点人群的科学素质行动，带动全民科学素质的整体提高。
应为事项正反记录核对
-/
def check_beea3571e9a6_25 : Rule :=
  ⟨"科普工作", .duty, "面向全市公民，以未成年人、农民、城镇劳动人口、领导干部和公务员等重点人群的科学素质行动，带动全民科学素质的整体提高"⟩
theorem rule_beea3571e9a6_25 (e : Evidence) :
    (review check_beea3571e9a6_25 e = present check_beea3571e9a6_25.mode ↔ eligible check_beea3571e9a6_25 e ∧
      e.confirms check_beea3571e9a6_25.conduct = .yes ∧ e.refutes check_beea3571e9a6_25.conduct = .no) ∧
    (review check_beea3571e9a6_25 e = absent check_beea3571e9a6_25.mode ↔ eligible check_beea3571e9a6_25 e ∧
      e.confirms check_beea3571e9a6_25.conduct = .no ∧ e.refutes check_beea3571e9a6_25.conduct = .yes) ∧
    (review check_beea3571e9a6_25 e = .conflict ↔ eligible check_beea3571e9a6_25 e ∧
      e.confirms check_beea3571e9a6_25.conduct = .yes ∧ e.refutes check_beea3571e9a6_25.conduct = .yes) :=
  outcomes check_beea3571e9a6_25 e
example : tests check_beea3571e9a6_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十三条（节选）　在革命历史文化保护传承中作出突出贡献和成绩的单位、个人，市、区人民政府应当给予表扬、奖励。
应为事项正反记录核对
-/
def check_b695aa2c037e_23 : Rule :=
  ⟨"在革命历史文化保护传承中作出突出贡献和成绩的单位、个人，市、区人民政府", .duty, "给予表扬、奖励"⟩
theorem rule_b695aa2c037e_23 (e : Evidence) :
    (review check_b695aa2c037e_23 e = present check_b695aa2c037e_23.mode ↔ eligible check_b695aa2c037e_23 e ∧
      e.confirms check_b695aa2c037e_23.conduct = .yes ∧ e.refutes check_b695aa2c037e_23.conduct = .no) ∧
    (review check_b695aa2c037e_23 e = absent check_b695aa2c037e_23.mode ↔ eligible check_b695aa2c037e_23 e ∧
      e.confirms check_b695aa2c037e_23.conduct = .no ∧ e.refutes check_b695aa2c037e_23.conduct = .yes) ∧
    (review check_b695aa2c037e_23 e = .conflict ↔ eligible check_b695aa2c037e_23 e ∧
      e.confirms check_b695aa2c037e_23.conduct = .yes ∧ e.refutes check_b695aa2c037e_23.conduct = .yes) :=
  outcomes check_b695aa2c037e_23 e
example : tests check_b695aa2c037e_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
