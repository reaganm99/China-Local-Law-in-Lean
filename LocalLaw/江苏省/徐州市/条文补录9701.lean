import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六条（节选）　立法应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_c2deb917b3d7_6 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_c2deb917b3d7_6 (e : Evidence) :
    (review check_c2deb917b3d7_6 e = present check_c2deb917b3d7_6.mode ↔ eligible check_c2deb917b3d7_6 e ∧
      e.confirms check_c2deb917b3d7_6.conduct = .yes ∧ e.refutes check_c2deb917b3d7_6.conduct = .no) ∧
    (review check_c2deb917b3d7_6 e = absent check_c2deb917b3d7_6.mode ↔ eligible check_c2deb917b3d7_6 e ∧
      e.confirms check_c2deb917b3d7_6.conduct = .no ∧ e.refutes check_c2deb917b3d7_6.conduct = .yes) ∧
    (review check_c2deb917b3d7_6 e = .conflict ↔ eligible check_c2deb917b3d7_6 e ∧
      e.confirms check_c2deb917b3d7_6.conduct = .yes ∧ e.refutes check_c2deb917b3d7_6.conduct = .yes) :=
  outcomes check_c2deb917b3d7_6 e
example : tests check_c2deb917b3d7_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_c2deb917b3d7_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_c2deb917b3d7_7 (e : Evidence) :
    (review check_c2deb917b3d7_7 e = present check_c2deb917b3d7_7.mode ↔ eligible check_c2deb917b3d7_7 e ∧
      e.confirms check_c2deb917b3d7_7.conduct = .yes ∧ e.refutes check_c2deb917b3d7_7.conduct = .no) ∧
    (review check_c2deb917b3d7_7 e = absent check_c2deb917b3d7_7.mode ↔ eligible check_c2deb917b3d7_7 e ∧
      e.confirms check_c2deb917b3d7_7.conduct = .no ∧ e.refutes check_c2deb917b3d7_7.conduct = .yes) ∧
    (review check_c2deb917b3d7_7 e = .conflict ↔ eligible check_c2deb917b3d7_7 e ∧
      e.confirms check_c2deb917b3d7_7.conduct = .yes ∧ e.refutes check_c2deb917b3d7_7.conduct = .yes) :=
  outcomes check_c2deb917b3d7_7 e
example : tests check_c2deb917b3d7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第三十八条（节选）　建设单位或者个人应当在竣工验收后六个月内，向自然资源和规划主管部门报送建设项目的有关竣工验收资料。
应为事项正反记录核对
-/
def check_759c76a728db_38 : Rule :=
  ⟨"建设单位或者个人", .duty, "在竣工验收后六个月内，向自然资源和规划主管部门报送建设项目的有关竣工验收资料"⟩
theorem rule_759c76a728db_38 (e : Evidence) :
    (review check_759c76a728db_38 e = present check_759c76a728db_38.mode ↔ eligible check_759c76a728db_38 e ∧
      e.confirms check_759c76a728db_38.conduct = .yes ∧ e.refutes check_759c76a728db_38.conduct = .no) ∧
    (review check_759c76a728db_38 e = absent check_759c76a728db_38.mode ↔ eligible check_759c76a728db_38 e ∧
      e.confirms check_759c76a728db_38.conduct = .no ∧ e.refutes check_759c76a728db_38.conduct = .yes) ∧
    (review check_759c76a728db_38 e = .conflict ↔ eligible check_759c76a728db_38 e ∧
      e.confirms check_759c76a728db_38.conduct = .yes ∧ e.refutes check_759c76a728db_38.conduct = .yes) :=
  outcomes check_759c76a728db_38 e
example : tests check_759c76a728db_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第三十九条（节选）　失效的选址意见书或者规划许可证，自然资源和规划主管部门应当予以注销。
应为事项正反记录核对
-/
def check_759c76a728db_39 : Rule :=
  ⟨"失效的选址意见书或者规划许可证，自然资源和规划主管部门", .duty, "予以注销"⟩
theorem rule_759c76a728db_39 (e : Evidence) :
    (review check_759c76a728db_39 e = present check_759c76a728db_39.mode ↔ eligible check_759c76a728db_39 e ∧
      e.confirms check_759c76a728db_39.conduct = .yes ∧ e.refutes check_759c76a728db_39.conduct = .no) ∧
    (review check_759c76a728db_39 e = absent check_759c76a728db_39.mode ↔ eligible check_759c76a728db_39 e ∧
      e.confirms check_759c76a728db_39.conduct = .no ∧ e.refutes check_759c76a728db_39.conduct = .yes) ∧
    (review check_759c76a728db_39 e = .conflict ↔ eligible check_759c76a728db_39 e ∧
      e.confirms check_759c76a728db_39.conduct = .yes ∧ e.refutes check_759c76a728db_39.conduct = .yes) :=
  outcomes check_759c76a728db_39 e
example : tests check_759c76a728db_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十五条（节选）　从事城市地下空间工程勘察、设计、施工、监理、工程质量检测、测绘等作业的单位应当具备与所承揽业务相符的专业资质等级。
应为事项正反记录核对
-/
def check_54790fd5b64a_25 : Rule :=
  ⟨"从事城市地下空间工程勘察、设计、施工、监理、工程质量检测、测绘等作业的单位", .duty, "具备与所承揽业务相符的专业资质等级"⟩
theorem rule_54790fd5b64a_25 (e : Evidence) :
    (review check_54790fd5b64a_25 e = present check_54790fd5b64a_25.mode ↔ eligible check_54790fd5b64a_25 e ∧
      e.confirms check_54790fd5b64a_25.conduct = .yes ∧ e.refutes check_54790fd5b64a_25.conduct = .no) ∧
    (review check_54790fd5b64a_25 e = absent check_54790fd5b64a_25.mode ↔ eligible check_54790fd5b64a_25 e ∧
      e.confirms check_54790fd5b64a_25.conduct = .no ∧ e.refutes check_54790fd5b64a_25.conduct = .yes) ∧
    (review check_54790fd5b64a_25 e = .conflict ↔ eligible check_54790fd5b64a_25 e ∧
      e.confirms check_54790fd5b64a_25.conduct = .yes ∧ e.refutes check_54790fd5b64a_25.conduct = .yes) :=
  outcomes check_54790fd5b64a_25 e
example : tests check_54790fd5b64a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第九条（节选）　用人单位应当协助、配合工会依法开展工会劳动法律监督工作。
应为事项正反记录核对
-/
def check_48f8df0f15a1_9 : Rule :=
  ⟨"用人单位", .duty, "协助、配合工会依法开展工会劳动法律监督工作"⟩
theorem rule_48f8df0f15a1_9 (e : Evidence) :
    (review check_48f8df0f15a1_9 e = present check_48f8df0f15a1_9.mode ↔ eligible check_48f8df0f15a1_9 e ∧
      e.confirms check_48f8df0f15a1_9.conduct = .yes ∧ e.refutes check_48f8df0f15a1_9.conduct = .no) ∧
    (review check_48f8df0f15a1_9 e = absent check_48f8df0f15a1_9.mode ↔ eligible check_48f8df0f15a1_9 e ∧
      e.confirms check_48f8df0f15a1_9.conduct = .no ∧ e.refutes check_48f8df0f15a1_9.conduct = .yes) ∧
    (review check_48f8df0f15a1_9 e = .conflict ↔ eligible check_48f8df0f15a1_9 e ∧
      e.confirms check_48f8df0f15a1_9.conduct = .yes ∧ e.refutes check_48f8df0f15a1_9.conduct = .yes) :=
  outcomes check_48f8df0f15a1_9 e
example : tests check_48f8df0f15a1_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二十一条（节选）　各级人民政府和工会对开展工会劳动法律监督工作有明显成效的单位和个人，以及模范遵守劳动法律、法规的用人单位和个人，应当给予表扬、奖励。
应为事项正反记录核对
-/
def check_48f8df0f15a1_21 : Rule :=
  ⟨"各级人民政府和工会对开展工会劳动法律监督工作有明显成效的单位和个人，以及模范遵守劳动法律、法规的用人单位和个人，", .duty, "给予表扬、奖励"⟩
theorem rule_48f8df0f15a1_21 (e : Evidence) :
    (review check_48f8df0f15a1_21 e = present check_48f8df0f15a1_21.mode ↔ eligible check_48f8df0f15a1_21 e ∧
      e.confirms check_48f8df0f15a1_21.conduct = .yes ∧ e.refutes check_48f8df0f15a1_21.conduct = .no) ∧
    (review check_48f8df0f15a1_21 e = absent check_48f8df0f15a1_21.mode ↔ eligible check_48f8df0f15a1_21 e ∧
      e.confirms check_48f8df0f15a1_21.conduct = .no ∧ e.refutes check_48f8df0f15a1_21.conduct = .yes) ∧
    (review check_48f8df0f15a1_21 e = .conflict ↔ eligible check_48f8df0f15a1_21 e ∧
      e.confirms check_48f8df0f15a1_21.conduct = .yes ∧ e.refutes check_48f8df0f15a1_21.conduct = .yes) :=
  outcomes check_48f8df0f15a1_21 e
example : tests check_48f8df0f15a1_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第十五条（节选）　市容环卫部门和镇人民政府以及街道办事处、开发区管理机构等地方人民政府派出机关应当对市容和环境卫生责任区制度落实情况进行指导、监督、检查。
应为事项正反记录核对
-/
def check_8f2932b79cb1_15 : Rule :=
  ⟨"市容环卫部门和镇人民政府以及街道办事处、开发区管理机构等地方人民政府派出机关", .duty, "对市容和环境卫生责任区制度落实情况进行指导、监督、检查"⟩
theorem rule_8f2932b79cb1_15 (e : Evidence) :
    (review check_8f2932b79cb1_15 e = present check_8f2932b79cb1_15.mode ↔ eligible check_8f2932b79cb1_15 e ∧
      e.confirms check_8f2932b79cb1_15.conduct = .yes ∧ e.refutes check_8f2932b79cb1_15.conduct = .no) ∧
    (review check_8f2932b79cb1_15 e = absent check_8f2932b79cb1_15.mode ↔ eligible check_8f2932b79cb1_15 e ∧
      e.confirms check_8f2932b79cb1_15.conduct = .no ∧ e.refutes check_8f2932b79cb1_15.conduct = .yes) ∧
    (review check_8f2932b79cb1_15 e = .conflict ↔ eligible check_8f2932b79cb1_15 e ∧
      e.confirms check_8f2932b79cb1_15.conduct = .yes ∧ e.refutes check_8f2932b79cb1_15.conduct = .yes) :=
  outcomes check_8f2932b79cb1_15 e
example : tests check_8f2932b79cb1_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四十四条（节选）　产生生活垃圾、建筑垃圾的单位和个人，应当依法缴纳生活垃圾处理费、建筑垃圾处置费。
应为事项正反记录核对
-/
def check_8f2932b79cb1_44 : Rule :=
  ⟨"产生生活垃圾、建筑垃圾的单位和个人，", .duty, "依法缴纳生活垃圾处理费、建筑垃圾处置费"⟩
theorem rule_8f2932b79cb1_44 (e : Evidence) :
    (review check_8f2932b79cb1_44 e = present check_8f2932b79cb1_44.mode ↔ eligible check_8f2932b79cb1_44 e ∧
      e.confirms check_8f2932b79cb1_44.conduct = .yes ∧ e.refutes check_8f2932b79cb1_44.conduct = .no) ∧
    (review check_8f2932b79cb1_44 e = absent check_8f2932b79cb1_44.mode ↔ eligible check_8f2932b79cb1_44 e ∧
      e.confirms check_8f2932b79cb1_44.conduct = .no ∧ e.refutes check_8f2932b79cb1_44.conduct = .yes) ∧
    (review check_8f2932b79cb1_44 e = .conflict ↔ eligible check_8f2932b79cb1_44 e ∧
      e.confirms check_8f2932b79cb1_44.conduct = .yes ∧ e.refutes check_8f2932b79cb1_44.conduct = .yes) :=
  outcomes check_8f2932b79cb1_44 e
example : tests check_8f2932b79cb1_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第三十一条（节选）　鉴定报告应当客观、真实、准确。
应为事项正反记录核对
-/
def check_63d14417e4a3_31 : Rule :=
  ⟨"鉴定报告", .duty, "客观、真实、准确"⟩
theorem rule_63d14417e4a3_31 (e : Evidence) :
    (review check_63d14417e4a3_31 e = present check_63d14417e4a3_31.mode ↔ eligible check_63d14417e4a3_31 e ∧
      e.confirms check_63d14417e4a3_31.conduct = .yes ∧ e.refutes check_63d14417e4a3_31.conduct = .no) ∧
    (review check_63d14417e4a3_31 e = absent check_63d14417e4a3_31.mode ↔ eligible check_63d14417e4a3_31 e ∧
      e.confirms check_63d14417e4a3_31.conduct = .no ∧ e.refutes check_63d14417e4a3_31.conduct = .yes) ∧
    (review check_63d14417e4a3_31 e = .conflict ↔ eligible check_63d14417e4a3_31 e ∧
      e.confirms check_63d14417e4a3_31.conduct = .yes ∧ e.refutes check_63d14417e4a3_31.conduct = .yes) :=
  outcomes check_63d14417e4a3_31 e
example : tests check_63d14417e4a3_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第十五条（节选）　建设工程规划和施工许可管理应当以地下管线综合管理信息系统为依据。
应为事项正反记录核对
-/
def check_a5a38bfea25f_15 : Rule :=
  ⟨"建设工程规划和施工许可管理", .duty, "以地下管线综合管理信息系统为依据"⟩
theorem rule_a5a38bfea25f_15 (e : Evidence) :
    (review check_a5a38bfea25f_15 e = present check_a5a38bfea25f_15.mode ↔ eligible check_a5a38bfea25f_15 e ∧
      e.confirms check_a5a38bfea25f_15.conduct = .yes ∧ e.refutes check_a5a38bfea25f_15.conduct = .no) ∧
    (review check_a5a38bfea25f_15 e = absent check_a5a38bfea25f_15.mode ↔ eligible check_a5a38bfea25f_15 e ∧
      e.confirms check_a5a38bfea25f_15.conduct = .no ∧ e.refutes check_a5a38bfea25f_15.conduct = .yes) ∧
    (review check_a5a38bfea25f_15 e = .conflict ↔ eligible check_a5a38bfea25f_15 e ∧
      e.confirms check_a5a38bfea25f_15.conduct = .yes ∧ e.refutes check_a5a38bfea25f_15.conduct = .yes) :=
  outcomes check_a5a38bfea25f_15 e
example : tests check_a5a38bfea25f_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文节选
第二十六条（节选）　对河道清淤，清理排水管网、泵站产生的污泥，排水行政主管部门应当根据其特性进行安全处理处置。
应为事项正反记录核对
-/
def check_a5a38bfea25f_26 : Rule :=
  ⟨"对河道清淤，清理排水管网、泵站产生的污泥，排水行政主管部门", .duty, "根据其特性进行安全处理处置"⟩
theorem rule_a5a38bfea25f_26 (e : Evidence) :
    (review check_a5a38bfea25f_26 e = present check_a5a38bfea25f_26.mode ↔ eligible check_a5a38bfea25f_26 e ∧
      e.confirms check_a5a38bfea25f_26.conduct = .yes ∧ e.refutes check_a5a38bfea25f_26.conduct = .no) ∧
    (review check_a5a38bfea25f_26 e = absent check_a5a38bfea25f_26.mode ↔ eligible check_a5a38bfea25f_26 e ∧
      e.confirms check_a5a38bfea25f_26.conduct = .no ∧ e.refutes check_a5a38bfea25f_26.conduct = .yes) ∧
    (review check_a5a38bfea25f_26 e = .conflict ↔ eligible check_a5a38bfea25f_26 e ∧
      e.confirms check_a5a38bfea25f_26.conduct = .yes ∧ e.refutes check_a5a38bfea25f_26.conduct = .yes) :=
  outcomes check_a5a38bfea25f_26 e
example : tests check_a5a38bfea25f_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十二条（节选）　村集体经济组织应当建立村务卡结算制度。
应为事项正反记录核对
-/
def check_430f518651dd_12 : Rule :=
  ⟨"村集体经济组织", .duty, "建立村务卡结算制度"⟩
theorem rule_430f518651dd_12 (e : Evidence) :
    (review check_430f518651dd_12 e = present check_430f518651dd_12.mode ↔ eligible check_430f518651dd_12 e ∧
      e.confirms check_430f518651dd_12.conduct = .yes ∧ e.refutes check_430f518651dd_12.conduct = .no) ∧
    (review check_430f518651dd_12 e = absent check_430f518651dd_12.mode ↔ eligible check_430f518651dd_12 e ∧
      e.confirms check_430f518651dd_12.conduct = .no ∧ e.refutes check_430f518651dd_12.conduct = .yes) ∧
    (review check_430f518651dd_12 e = .conflict ↔ eligible check_430f518651dd_12 e ∧
      e.confirms check_430f518651dd_12.conduct = .yes ∧ e.refutes check_430f518651dd_12.conduct = .yes) :=
  outcomes check_430f518651dd_12 e
example : tests check_430f518651dd_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十二条（节选）　盲人、重度残疾人等需要陪护的，必要的陪护人员可以免费进入上述场所。
可选事项正反记录核对
-/
def check_77dfcd2e29d2_22 : Rule :=
  ⟨"盲人、重度残疾人等需要陪护的，必要的陪护人员", .choice, "免费进入上述场所"⟩
theorem rule_77dfcd2e29d2_22 (e : Evidence) :
    (review check_77dfcd2e29d2_22 e = present check_77dfcd2e29d2_22.mode ↔ eligible check_77dfcd2e29d2_22 e ∧
      e.confirms check_77dfcd2e29d2_22.conduct = .yes ∧ e.refutes check_77dfcd2e29d2_22.conduct = .no) ∧
    (review check_77dfcd2e29d2_22 e = absent check_77dfcd2e29d2_22.mode ↔ eligible check_77dfcd2e29d2_22 e ∧
      e.confirms check_77dfcd2e29d2_22.conduct = .no ∧ e.refutes check_77dfcd2e29d2_22.conduct = .yes) ∧
    (review check_77dfcd2e29d2_22 e = .conflict ↔ eligible check_77dfcd2e29d2_22 e ∧
      e.confirms check_77dfcd2e29d2_22.conduct = .yes ∧ e.refutes check_77dfcd2e29d2_22.conduct = .yes) :=
  outcomes check_77dfcd2e29d2_22 e
example : tests check_77dfcd2e29d2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第四条（节选）　老年教育应当坚持普及与提高相结合，以普及为主，发展基层老年教育。
应为事项正反记录核对
-/
def check_b254fc823888_4 : Rule :=
  ⟨"老年教育", .duty, "坚持普及与提高相结合，以普及为主，发展基层老年教育"⟩
theorem rule_b254fc823888_4 (e : Evidence) :
    (review check_b254fc823888_4 e = present check_b254fc823888_4.mode ↔ eligible check_b254fc823888_4 e ∧
      e.confirms check_b254fc823888_4.conduct = .yes ∧ e.refutes check_b254fc823888_4.conduct = .no) ∧
    (review check_b254fc823888_4 e = absent check_b254fc823888_4.mode ↔ eligible check_b254fc823888_4 e ∧
      e.confirms check_b254fc823888_4.conduct = .no ∧ e.refutes check_b254fc823888_4.conduct = .yes) ∧
    (review check_b254fc823888_4 e = .conflict ↔ eligible check_b254fc823888_4 e ∧
      e.confirms check_b254fc823888_4.conduct = .yes ∧ e.refutes check_b254fc823888_4.conduct = .yes) :=
  outcomes check_b254fc823888_4 e
example : tests check_b254fc823888_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第三条（节选）　骆马湖水环境保护应当坚持生态优先、绿色发展、预防为主、系统治理、公众参与、损害担责的原则，预防、控制和减少骆马湖水环境污染和生态破坏，促进骆马湖水环境质量改善。
应为事项正反记录核对
-/
def check_1933e621584d_3 : Rule :=
  ⟨"骆马湖水环境保护", .duty, "坚持生态优先、绿色发展、预防为主、系统治理、公众参与、损害担责的原则，预防、控制和减少骆马湖水环境污染和生态破坏，促进骆马湖水环境质量改善"⟩
theorem rule_1933e621584d_3 (e : Evidence) :
    (review check_1933e621584d_3 e = present check_1933e621584d_3.mode ↔ eligible check_1933e621584d_3 e ∧
      e.confirms check_1933e621584d_3.conduct = .yes ∧ e.refutes check_1933e621584d_3.conduct = .no) ∧
    (review check_1933e621584d_3 e = absent check_1933e621584d_3.mode ↔ eligible check_1933e621584d_3 e ∧
      e.confirms check_1933e621584d_3.conduct = .no ∧ e.refutes check_1933e621584d_3.conduct = .yes) ∧
    (review check_1933e621584d_3 e = .conflict ↔ eligible check_1933e621584d_3 e ∧
      e.confirms check_1933e621584d_3.conduct = .yes ∧ e.refutes check_1933e621584d_3.conduct = .yes) :=
  outcomes check_1933e621584d_3 e
example : tests check_1933e621584d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
原文节选
第二十一条（节选）　市人民政府、相关县级人民政府及其有关部门应当在退圩还湖基础上，实施底泥清理，开展骆马湖近岸带水生态保护与修复，扩大有效调蓄自由水面，提高骆马湖水体自我修复能力。
应为事项正反记录核对
-/
def check_1933e621584d_21 : Rule :=
  ⟨"市人民政府、相关县级人民政府及其有关部门", .duty, "在退圩还湖基础上，实施底泥清理，开展骆马湖近岸带水生态保护与修复，扩大有效调蓄自由水面，提高骆马湖水体自我修复能力"⟩
theorem rule_1933e621584d_21 (e : Evidence) :
    (review check_1933e621584d_21 e = present check_1933e621584d_21.mode ↔ eligible check_1933e621584d_21 e ∧
      e.confirms check_1933e621584d_21.conduct = .yes ∧ e.refutes check_1933e621584d_21.conduct = .no) ∧
    (review check_1933e621584d_21 e = absent check_1933e621584d_21.mode ↔ eligible check_1933e621584d_21 e ∧
      e.confirms check_1933e621584d_21.conduct = .no ∧ e.refutes check_1933e621584d_21.conduct = .yes) ∧
    (review check_1933e621584d_21 e = .conflict ↔ eligible check_1933e621584d_21 e ∧
      e.confirms check_1933e621584d_21.conduct = .yes ∧ e.refutes check_1933e621584d_21.conduct = .yes) :=
  outcomes check_1933e621584d_21 e
example : tests check_1933e621584d_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
