import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十七条（节选）　市财政部门应当会同市地方金融等部门，建立信贷风险补偿和奖励机制。
会同办理义务核对
-/
def check_9f983cac7d49_57 : Rule := ⟨"", "市财政部门", .duty, .joint, "市地方金融等部门", "建立信贷风险补偿和奖励机制"⟩
theorem rule_9f983cac7d49_57 (e : Evidence) :
    review check_9f983cac7d49_57 e = outcome .duty (e check_9f983cac7d49_57).performed ∧
      outcome .duty (e check_9f983cac7d49_57).performed ≠ .pending ↔
    corresponds check_9f983cac7d49_57 e ∧ outcome .duty (e check_9f983cac7d49_57).performed ≠ .pending :=
  review_iff check_9f983cac7d49_57 e
example : tests check_9f983cac7d49_57 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第二十二条（节选）　乡、镇人民政府或者街道办事处应当会同区房屋行政管理部门定期组织业主委员会委员，进行物业管理相关法律、法规、规章、规范性文件和日常运作规范等培训。
会同办理义务核对
-/
def check_8951bc663b8b_22 : Rule := ⟨"", "乡、镇人民政府或者街道办事处", .duty, .joint, "区房屋行政管理部门", "定期组织业主委员会委员，进行物业管理相关法律、法规、规章、规范性文件和日常运作规范等培训"⟩
theorem rule_8951bc663b8b_22 (e : Evidence) :
    review check_8951bc663b8b_22 e = outcome .duty (e check_8951bc663b8b_22).performed ∧
      outcome .duty (e check_8951bc663b8b_22).performed ≠ .pending ↔
    corresponds check_8951bc663b8b_22 e ∧ outcome .duty (e check_8951bc663b8b_22).performed ≠ .pending :=
  review_iff check_8951bc663b8b_22 e
example : tests check_8951bc663b8b_22 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第三十六条（节选）　市中小企业工作主管部门应当会同市有关部门采取措施，引导中介服务机构提高为中小企业服务的质量，对服务质量和信誉良好的中介服务机构给予扶持。
会同办理义务核对
-/
def check_475433db1909_36 : Rule := ⟨"", "市中小企业工作主管部门", .duty, .joint, "市有关部门", "采取措施，引导中介服务机构提高为中小企业服务的质量，对服务质量和信誉良好的中介服务机构给予扶持"⟩
theorem rule_475433db1909_36 (e : Evidence) :
    review check_475433db1909_36 e = outcome .duty (e check_475433db1909_36).performed ∧
      outcome .duty (e check_475433db1909_36).performed ≠ .pending ↔
    corresponds check_475433db1909_36 e ∧ outcome .duty (e check_475433db1909_36).performed ≠ .pending :=
  review_iff check_475433db1909_36 e
example : tests check_475433db1909_36 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第十四条（节选）　商务区各片区控制性详细规划，依据单元规划，由市规划资源部门会同商务区管委会、相关区人民政府组织编制，并按照法定程序报请市人民政府批准。
会同分工核对
-/
def check_303415c401bf_14 : Rule := ⟨"商务区各片区控制性详细规划，依据单元规划，", "市规划资源部门", .assignment, .joint, "商务区管委会、相关区人民政府", "组织编制，并按照法定程序报请市人民政府批准"⟩
theorem rule_303415c401bf_14 (e : Evidence) :
    review check_303415c401bf_14 e = outcome .assignment (e check_303415c401bf_14).performed ∧
      outcome .assignment (e check_303415c401bf_14).performed ≠ .pending ↔
    corresponds check_303415c401bf_14 e ∧ outcome .assignment (e check_303415c401bf_14).performed ≠ .pending :=
  review_iff check_303415c401bf_14 e
example : tests check_303415c401bf_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第五十七条（节选）　收费公路的车辆通行费收费标准，由市交通行政管理部门会同市财政、物价部门根据国家和本市有关规定确定。
会同分工核对
-/
def check_a738fb39af4d_57 : Rule := ⟨"收费公路的车辆通行费收费标准，", "市交通行政管理部门", .assignment, .joint, "市财政、物价部门", "根据国家和本市有关规定确定"⟩
theorem rule_a738fb39af4d_57 (e : Evidence) :
    review check_a738fb39af4d_57 e = outcome .assignment (e check_a738fb39af4d_57).performed ∧
      outcome .assignment (e check_a738fb39af4d_57).performed ≠ .pending ↔
    corresponds check_a738fb39af4d_57 e ∧ outcome .assignment (e check_a738fb39af4d_57).performed ≠ .pending :=
  review_iff check_a738fb39af4d_57 e
example : tests check_a738fb39af4d_57 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第十七条（节选）　进场经营合同的示范文本，由市经济贸易行政管理部门会同市市场监督管理部门制定并推荐使用。
会同分工核对
-/
def check_4f1af66b8aff_17 : Rule := ⟨"进场经营合同的示范文本，", "市经济贸易行政管理部门", .assignment, .joint, "市市场监督管理部门", "制定并推荐使用"⟩
theorem rule_4f1af66b8aff_17 (e : Evidence) :
    review check_4f1af66b8aff_17 e = outcome .assignment (e check_4f1af66b8aff_17).performed ∧
      outcome .assignment (e check_4f1af66b8aff_17).performed ≠ .pending ↔
    corresponds check_4f1af66b8aff_17 e ∧ outcome .assignment (e check_4f1af66b8aff_17).performed ≠ .pending :=
  review_iff check_4f1af66b8aff_17 e
example : tests check_4f1af66b8aff_17 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十一条（节选）　涉及地下空间安排的各类专项规划，由市有关专业管理部门会同市规划资源行政管理部门组织编制，经批准后纳入相应的城乡规划。
会同分工核对
-/
def check_4e0a855a74b7_11 : Rule := ⟨"涉及地下空间安排的各类专项规划，", "市有关专业管理部门", .assignment, .joint, "市规划资源行政管理部门", "组织编制，经批准后纳入相应的城乡规划"⟩
theorem rule_4e0a855a74b7_11 (e : Evidence) :
    review check_4e0a855a74b7_11 e = outcome .assignment (e check_4e0a855a74b7_11).performed ∧
      outcome .assignment (e check_4e0a855a74b7_11).performed ≠ .pending ↔
    corresponds check_4e0a855a74b7_11 e ∧ outcome .assignment (e check_4e0a855a74b7_11).performed ≠ .pending :=
  review_iff check_4e0a855a74b7_11 e
example : tests check_4e0a855a74b7_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十条（节选）　市、区建设行政管理部门应当会同相关部门，加强建设工程材料的监督管理，建立和完善建设工程材料质量安全追溯体系，对建设工程材料生产、销售和使用实施全过程管理。
会同办理义务核对
-/
def check_c911e051243c_10 : Rule := ⟨"", "市、区建设行政管理部门", .duty, .joint, "相关部门", "加强建设工程材料的监督管理，建立和完善建设工程材料质量安全追溯体系，对建设工程材料生产、销售和使用实施全过程管理"⟩
theorem rule_c911e051243c_10 (e : Evidence) :
    review check_c911e051243c_10 e = outcome .duty (e check_c911e051243c_10).performed ∧
      outcome .duty (e check_c911e051243c_10).performed ≠ .pending ↔
    corresponds check_c911e051243c_10 e ∧ outcome .duty (e check_c911e051243c_10).performed ≠ .pending :=
  review_iff check_c911e051243c_10 e
example : tests check_c911e051243c_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第四十一条（节选）　在中央金融管理部门的指导下，市地方金融部门应当会同中央金融管理部门在沪机构、市有关部门，通过政策支持、创新激励、项目资助等推动金融基础设施运营机构、金融机构加快关键软硬件技术应用，推进金融行业数字化转型。
会同办理义务核对
-/
def check_7d11432b70f0_41 : Rule := ⟨"在中央金融管理部门的指导下，", "市地方金融部门", .duty, .joint, "中央金融管理部门", "在沪机构、市有关部门，通过政策支持、创新激励、项目资助等推动金融基础设施运营机构、金融机构加快关键软硬件技术应用，推进金融行业数字化转型"⟩
theorem rule_7d11432b70f0_41 (e : Evidence) :
    review check_7d11432b70f0_41 e = outcome .duty (e check_7d11432b70f0_41).performed ∧
      outcome .duty (e check_7d11432b70f0_41).performed ≠ .pending ↔
    corresponds check_7d11432b70f0_41 e ∧ outcome .duty (e check_7d11432b70f0_41).performed ≠ .pending :=
  review_iff check_7d11432b70f0_41 e
example : tests check_7d11432b70f0_41 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第八条（节选）　市和区、县民族事务行政主管部门应当会同有关部门及时向社会公告清真食品基本供应点。
会同办理义务核对
-/
def check_75d74e810280_8 : Rule := ⟨"", "市和区、县民族事务行政主管部门", .duty, .joint, "有关部门", "及时向社会公告清真食品基本供应点"⟩
theorem rule_75d74e810280_8 (e : Evidence) :
    review check_75d74e810280_8 e = outcome .duty (e check_75d74e810280_8).performed ∧
      outcome .duty (e check_75d74e810280_8).performed ≠ .pending ↔
    corresponds check_75d74e810280_8 e ∧ outcome .duty (e check_75d74e810280_8).performed ≠ .pending :=
  review_iff check_75d74e810280_8 e
example : tests check_75d74e810280_8 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十七条（节选）　市发展改革部门应当会同市住房城乡建设管理部门，确定天然气资源储备的目标任务、规划布局、保障措施等。
会同办理义务核对
-/
def check_177d5a71248a_17 : Rule := ⟨"", "市发展改革部门", .duty, .joint, "市住房城乡建设管理部门", "确定天然气资源储备的目标任务、规划布局、保障措施等"⟩
theorem rule_177d5a71248a_17 (e : Evidence) :
    review check_177d5a71248a_17 e = outcome .duty (e check_177d5a71248a_17).performed ∧
      outcome .duty (e check_177d5a71248a_17).performed ≠ .pending ↔
    corresponds check_177d5a71248a_17 e ∧ outcome .duty (e check_177d5a71248a_17).performed ≠ .pending :=
  review_iff check_177d5a71248a_17 e
example : tests check_177d5a71248a_17 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十二条（节选）　内河航道规划控制线方案由市交通行政管理部门会同市水行政管理部门提出，经市规划资源行政管理部门批准后施行。
会同分工核对
-/
def check_3b2b686147cd_12 : Rule := ⟨"内河航道规划控制线方案", "市交通行政管理部门", .assignment, .joint, "市水行政管理部门", "提出，经市规划资源行政管理部门批准后施行"⟩
theorem rule_3b2b686147cd_12 (e : Evidence) :
    review check_3b2b686147cd_12 e = outcome .assignment (e check_3b2b686147cd_12).performed ∧
      outcome .assignment (e check_3b2b686147cd_12).performed ≠ .pending ↔
    corresponds check_3b2b686147cd_12 e ∧ outcome .assignment (e check_3b2b686147cd_12).performed ≠ .pending :=
  review_iff check_3b2b686147cd_12 e
example : tests check_3b2b686147cd_12 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
