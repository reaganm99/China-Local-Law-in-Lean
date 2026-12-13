import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第九条（节选）　校园环境建设应当优美、文明、整洁，要有鲜明的教育、科学、文化氛围。
应为事项正反记录核对
-/
def check_4a7065597de8_9 : Rule :=
  ⟨"校园环境建设", .duty, "优美、文明、整洁，要有鲜明的教育、科学、文化氛围"⟩
theorem rule_4a7065597de8_9 (e : Evidence) :
    (review check_4a7065597de8_9 e = present check_4a7065597de8_9.mode ↔ eligible check_4a7065597de8_9 e ∧
      e.confirms check_4a7065597de8_9.conduct = .yes ∧ e.refutes check_4a7065597de8_9.conduct = .no) ∧
    (review check_4a7065597de8_9 e = absent check_4a7065597de8_9.mode ↔ eligible check_4a7065597de8_9 e ∧
      e.confirms check_4a7065597de8_9.conduct = .no ∧ e.refutes check_4a7065597de8_9.conduct = .yes) ∧
    (review check_4a7065597de8_9 e = .conflict ↔ eligible check_4a7065597de8_9 e ∧
      e.confirms check_4a7065597de8_9.conduct = .yes ∧ e.refutes check_4a7065597de8_9.conduct = .yes) :=
  outcomes check_4a7065597de8_9 e
example : tests check_4a7065597de8_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十九条（节选）　学生的父母或者其他监护人应当经常检查学生校外活动内容，对学生参与有害身心健康的活动，要及时制止，教育其改正。
应为事项正反记录核对
-/
def check_4a7065597de8_29 : Rule :=
  ⟨"学生的父母或者其他监护人", .duty, "经常检查学生校外活动内容，对学生参与有害身心健康的活动，要及时制止，教育其改正"⟩
theorem rule_4a7065597de8_29 (e : Evidence) :
    (review check_4a7065597de8_29 e = present check_4a7065597de8_29.mode ↔ eligible check_4a7065597de8_29 e ∧
      e.confirms check_4a7065597de8_29.conduct = .yes ∧ e.refutes check_4a7065597de8_29.conduct = .no) ∧
    (review check_4a7065597de8_29 e = absent check_4a7065597de8_29.mode ↔ eligible check_4a7065597de8_29 e ∧
      e.confirms check_4a7065597de8_29.conduct = .no ∧ e.refutes check_4a7065597de8_29.conduct = .yes) ∧
    (review check_4a7065597de8_29 e = .conflict ↔ eligible check_4a7065597de8_29 e ∧
      e.confirms check_4a7065597de8_29.conduct = .yes ∧ e.refutes check_4a7065597de8_29.conduct = .yes) :=
  outcomes check_4a7065597de8_29 e
example : tests check_4a7065597de8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十二条（节选）　村级组织应当对本村范围内农村自建房进行摸底调查，对房屋信息登记造册，归档管理。
应为事项正反记录核对
-/
def check_76cfd516c917_52 : Rule :=
  ⟨"村级组织", .duty, "对本村范围内农村自建房进行摸底调查，对房屋信息登记造册，归档管理"⟩
theorem rule_76cfd516c917_52 (e : Evidence) :
    (review check_76cfd516c917_52 e = present check_76cfd516c917_52.mode ↔ eligible check_76cfd516c917_52 e ∧
      e.confirms check_76cfd516c917_52.conduct = .yes ∧ e.refutes check_76cfd516c917_52.conduct = .no) ∧
    (review check_76cfd516c917_52 e = absent check_76cfd516c917_52.mode ↔ eligible check_76cfd516c917_52 e ∧
      e.confirms check_76cfd516c917_52.conduct = .no ∧ e.refutes check_76cfd516c917_52.conduct = .yes) ∧
    (review check_76cfd516c917_52 e = .conflict ↔ eligible check_76cfd516c917_52 e ∧
      e.confirms check_76cfd516c917_52.conduct = .yes ∧ e.refutes check_76cfd516c917_52.conduct = .yes) :=
  outcomes check_76cfd516c917_52 e
example : tests check_76cfd516c917_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十四条（节选）　鼓励农民专业合作社参加农产品交易会、博览会，有关部门应当给予补贴。
应为事项正反记录核对
-/
def check_e843eefbe43f_34 : Rule :=
  ⟨"鼓励农民专业合作社参加农产品交易会、博览会，有关部门", .duty, "给予补贴"⟩
theorem rule_e843eefbe43f_34 (e : Evidence) :
    (review check_e843eefbe43f_34 e = present check_e843eefbe43f_34.mode ↔ eligible check_e843eefbe43f_34 e ∧
      e.confirms check_e843eefbe43f_34.conduct = .yes ∧ e.refutes check_e843eefbe43f_34.conduct = .no) ∧
    (review check_e843eefbe43f_34 e = absent check_e843eefbe43f_34.mode ↔ eligible check_e843eefbe43f_34 e ∧
      e.confirms check_e843eefbe43f_34.conduct = .no ∧ e.refutes check_e843eefbe43f_34.conduct = .yes) ∧
    (review check_e843eefbe43f_34 e = .conflict ↔ eligible check_e843eefbe43f_34 e ∧
      e.confirms check_e843eefbe43f_34.conduct = .yes ∧ e.refutes check_e843eefbe43f_34.conduct = .yes) :=
  outcomes check_e843eefbe43f_34 e
example : tests check_e843eefbe43f_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第三十条（节选）　在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的核心保护范围内，不得进行新建、扩建活动。
禁止事项正反记录核对
-/
def check_0484d56bea63_30 : Rule :=
  ⟨"在历史文化名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划确定的核心保护范围内，", .ban, "进行新建、扩建活动"⟩
theorem rule_0484d56bea63_30 (e : Evidence) :
    (review check_0484d56bea63_30 e = present check_0484d56bea63_30.mode ↔ eligible check_0484d56bea63_30 e ∧
      e.confirms check_0484d56bea63_30.conduct = .yes ∧ e.refutes check_0484d56bea63_30.conduct = .no) ∧
    (review check_0484d56bea63_30 e = absent check_0484d56bea63_30.mode ↔ eligible check_0484d56bea63_30 e ∧
      e.confirms check_0484d56bea63_30.conduct = .no ∧ e.refutes check_0484d56bea63_30.conduct = .yes) ∧
    (review check_0484d56bea63_30 e = .conflict ↔ eligible check_0484d56bea63_30 e ∧
      e.confirms check_0484d56bea63_30.conduct = .yes ∧ e.refutes check_0484d56bea63_30.conduct = .yes) :=
  outcomes check_0484d56bea63_30 e
example : tests check_0484d56bea63_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十一条（节选）　商业网点的设计应当经济适用，新颖美观，符合不同行业不同网点的要求。
应为事项正反记录核对
-/
def check_8a78364c442b_11 : Rule :=
  ⟨"商业网点的设计", .duty, "经济适用，新颖美观，符合不同行业不同网点的要求"⟩
theorem rule_8a78364c442b_11 (e : Evidence) :
    (review check_8a78364c442b_11 e = present check_8a78364c442b_11.mode ↔ eligible check_8a78364c442b_11 e ∧
      e.confirms check_8a78364c442b_11.conduct = .yes ∧ e.refutes check_8a78364c442b_11.conduct = .no) ∧
    (review check_8a78364c442b_11 e = absent check_8a78364c442b_11.mode ↔ eligible check_8a78364c442b_11 e ∧
      e.confirms check_8a78364c442b_11.conduct = .no ∧ e.refutes check_8a78364c442b_11.conduct = .yes) ∧
    (review check_8a78364c442b_11 e = .conflict ↔ eligible check_8a78364c442b_11 e ∧
      e.confirms check_8a78364c442b_11.conduct = .yes ∧ e.refutes check_8a78364c442b_11.conduct = .yes) :=
  outcomes check_8a78364c442b_11 e
example : tests check_8a78364c442b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十四条（节选）　城乡环境卫生处理、处置设施应当统筹布局，推进园区化建设，建立垃圾综合处置体系，对垃圾进行综合利用。
应为事项正反记录核对
-/
def check_a40f2a7cf73e_14 : Rule :=
  ⟨"城乡环境卫生处理、处置设施", .duty, "统筹布局，推进园区化建设，建立垃圾综合处置体系，对垃圾进行综合利用"⟩
theorem rule_a40f2a7cf73e_14 (e : Evidence) :
    (review check_a40f2a7cf73e_14 e = present check_a40f2a7cf73e_14.mode ↔ eligible check_a40f2a7cf73e_14 e ∧
      e.confirms check_a40f2a7cf73e_14.conduct = .yes ∧ e.refutes check_a40f2a7cf73e_14.conduct = .no) ∧
    (review check_a40f2a7cf73e_14 e = absent check_a40f2a7cf73e_14.mode ↔ eligible check_a40f2a7cf73e_14 e ∧
      e.confirms check_a40f2a7cf73e_14.conduct = .no ∧ e.refutes check_a40f2a7cf73e_14.conduct = .yes) ∧
    (review check_a40f2a7cf73e_14 e = .conflict ↔ eligible check_a40f2a7cf73e_14 e ∧
      e.confirms check_a40f2a7cf73e_14.conduct = .yes ∧ e.refutes check_a40f2a7cf73e_14.conduct = .yes) :=
  outcomes check_a40f2a7cf73e_14 e
example : tests check_a40f2a7cf73e_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十一条（节选）　工程施工影响城市供水设施安全的，建设单位或者施工单位应当与城市供水企业商定保护措施，城市供水企业监督实施。
应为事项正反记录核对
-/
def check_ab59f7882512_41 : Rule :=
  ⟨"工程施工影响城市供水设施安全的，建设单位或者施工单位", .duty, "与城市供水企业商定保护措施，城市供水企业监督实施"⟩
theorem rule_ab59f7882512_41 (e : Evidence) :
    (review check_ab59f7882512_41 e = present check_ab59f7882512_41.mode ↔ eligible check_ab59f7882512_41 e ∧
      e.confirms check_ab59f7882512_41.conduct = .yes ∧ e.refutes check_ab59f7882512_41.conduct = .no) ∧
    (review check_ab59f7882512_41 e = absent check_ab59f7882512_41.mode ↔ eligible check_ab59f7882512_41 e ∧
      e.confirms check_ab59f7882512_41.conduct = .no ∧ e.refutes check_ab59f7882512_41.conduct = .yes) ∧
    (review check_ab59f7882512_41 e = .conflict ↔ eligible check_ab59f7882512_41 e ∧
      e.confirms check_ab59f7882512_41.conduct = .yes ∧ e.refutes check_ab59f7882512_41.conduct = .yes) :=
  outcomes check_ab59f7882512_41 e
example : tests check_ab59f7882512_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十一条（节选）　在城市规划区内以划拨形式供地的建设项目和地方产业政策扶持的项目，建设单位应当持有关批准文件或者批准的项目建议书向规划主管部门申请选址。
应为事项正反记录核对
-/
def check_177735afc76c_21 : Rule :=
  ⟨"在城市规划区内以划拨形式供地的建设项目和地方产业政策扶持的项目，建设单位", .duty, "持有关批准文件或者批准的项目建议书向规划主管部门申请选址"⟩
theorem rule_177735afc76c_21 (e : Evidence) :
    (review check_177735afc76c_21 e = present check_177735afc76c_21.mode ↔ eligible check_177735afc76c_21 e ∧
      e.confirms check_177735afc76c_21.conduct = .yes ∧ e.refutes check_177735afc76c_21.conduct = .no) ∧
    (review check_177735afc76c_21 e = absent check_177735afc76c_21.mode ↔ eligible check_177735afc76c_21 e ∧
      e.confirms check_177735afc76c_21.conduct = .no ∧ e.refutes check_177735afc76c_21.conduct = .yes) ∧
    (review check_177735afc76c_21 e = .conflict ↔ eligible check_177735afc76c_21 e ∧
      e.confirms check_177735afc76c_21.conduct = .yes ∧ e.refutes check_177735afc76c_21.conduct = .yes) :=
  outcomes check_177735afc76c_21 e
example : tests check_177735afc76c_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三条（节选）　学校安全工作应当坚持以人为本、预防为主，遵循政府负责、部门配合、属地管理、家校协同、社会参与、综合治理的原则。
应为事项正反记录核对
-/
def check_be0e44880a10_3 : Rule :=
  ⟨"学校安全工作", .duty, "坚持以人为本、预防为主，遵循政府负责、部门配合、属地管理、家校协同、社会参与、综合治理的原则"⟩
theorem rule_be0e44880a10_3 (e : Evidence) :
    (review check_be0e44880a10_3 e = present check_be0e44880a10_3.mode ↔ eligible check_be0e44880a10_3 e ∧
      e.confirms check_be0e44880a10_3.conduct = .yes ∧ e.refutes check_be0e44880a10_3.conduct = .no) ∧
    (review check_be0e44880a10_3 e = absent check_be0e44880a10_3.mode ↔ eligible check_be0e44880a10_3 e ∧
      e.confirms check_be0e44880a10_3.conduct = .no ∧ e.refutes check_be0e44880a10_3.conduct = .yes) ∧
    (review check_be0e44880a10_3 e = .conflict ↔ eligible check_be0e44880a10_3 e ∧
      e.confirms check_be0e44880a10_3.conduct = .yes ∧ e.refutes check_be0e44880a10_3.conduct = .yes) :=
  outcomes check_be0e44880a10_3 e
example : tests check_be0e44880a10_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十九条（节选）　市容环境卫生作业服务项目的承担单位，可以由市容环境卫生主管部门或者责任单位采取招标、委托等方式确定。
可选事项正反记录核对
-/
def check_978e1ca95937_49 : Rule :=
  ⟨"市容环境卫生作业服务项目的承担单位，", .choice, "由市容环境卫生主管部门或者责任单位采取招标、委托等方式确定"⟩
theorem rule_978e1ca95937_49 (e : Evidence) :
    (review check_978e1ca95937_49 e = present check_978e1ca95937_49.mode ↔ eligible check_978e1ca95937_49 e ∧
      e.confirms check_978e1ca95937_49.conduct = .yes ∧ e.refutes check_978e1ca95937_49.conduct = .no) ∧
    (review check_978e1ca95937_49 e = absent check_978e1ca95937_49.mode ↔ eligible check_978e1ca95937_49 e ∧
      e.confirms check_978e1ca95937_49.conduct = .no ∧ e.refutes check_978e1ca95937_49.conduct = .yes) ∧
    (review check_978e1ca95937_49 e = .conflict ↔ eligible check_978e1ca95937_49 e ∧
      e.confirms check_978e1ca95937_49.conduct = .yes ∧ e.refutes check_978e1ca95937_49.conduct = .yes) :=
  outcomes check_978e1ca95937_49 e
example : tests check_978e1ca95937_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十二条（节选）　设置户外广告设施的单位和个人，应当到规划行政部门申请办理户外广告设施建设工程规划许可证。
应为事项正反记录核对
-/
def check_ade98f2ce3fb_22 : Rule :=
  ⟨"设置户外广告设施的单位和个人，", .duty, "到规划行政部门申请办理户外广告设施建设工程规划许可证"⟩
theorem rule_ade98f2ce3fb_22 (e : Evidence) :
    (review check_ade98f2ce3fb_22 e = present check_ade98f2ce3fb_22.mode ↔ eligible check_ade98f2ce3fb_22 e ∧
      e.confirms check_ade98f2ce3fb_22.conduct = .yes ∧ e.refutes check_ade98f2ce3fb_22.conduct = .no) ∧
    (review check_ade98f2ce3fb_22 e = absent check_ade98f2ce3fb_22.mode ↔ eligible check_ade98f2ce3fb_22 e ∧
      e.confirms check_ade98f2ce3fb_22.conduct = .no ∧ e.refutes check_ade98f2ce3fb_22.conduct = .yes) ∧
    (review check_ade98f2ce3fb_22 e = .conflict ↔ eligible check_ade98f2ce3fb_22 e ∧
      e.confirms check_ade98f2ce3fb_22.conduct = .yes ∧ e.refutes check_ade98f2ce3fb_22.conduct = .yes) :=
  outcomes check_ade98f2ce3fb_22 e
example : tests check_ade98f2ce3fb_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第十六条（节选）　凡在晋祠重点保护区从事经营活动的单位和个人，应当征得市文物行政管理部门的同意。
应为事项正反记录核对
-/
def check_b1be7eda5f05_16 : Rule :=
  ⟨"凡在晋祠重点保护区从事经营活动的单位和个人，", .duty, "征得市文物行政管理部门的同意"⟩
theorem rule_b1be7eda5f05_16 (e : Evidence) :
    (review check_b1be7eda5f05_16 e = present check_b1be7eda5f05_16.mode ↔ eligible check_b1be7eda5f05_16 e ∧
      e.confirms check_b1be7eda5f05_16.conduct = .yes ∧ e.refutes check_b1be7eda5f05_16.conduct = .no) ∧
    (review check_b1be7eda5f05_16 e = absent check_b1be7eda5f05_16.mode ↔ eligible check_b1be7eda5f05_16 e ∧
      e.confirms check_b1be7eda5f05_16.conduct = .no ∧ e.refutes check_b1be7eda5f05_16.conduct = .yes) ∧
    (review check_b1be7eda5f05_16 e = .conflict ↔ eligible check_b1be7eda5f05_16 e ∧
      e.confirms check_b1be7eda5f05_16.conduct = .yes ∧ e.refutes check_b1be7eda5f05_16.conduct = .yes) :=
  outcomes check_b1be7eda5f05_16 e
example : tests check_b1be7eda5f05_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第六条（节选）　晋阳湖保护区所在地的镇人民政府、街道办事处应当在上级人民政府的领导下，做好晋阳湖生态保护与修复的有关工作。
应为事项正反记录核对
-/
def check_d7d3b02e592c_6 : Rule :=
  ⟨"晋阳湖保护区所在地的镇人民政府、街道办事处", .duty, "在上级人民政府的领导下，做好晋阳湖生态保护与修复的有关工作"⟩
theorem rule_d7d3b02e592c_6 (e : Evidence) :
    (review check_d7d3b02e592c_6 e = present check_d7d3b02e592c_6.mode ↔ eligible check_d7d3b02e592c_6 e ∧
      e.confirms check_d7d3b02e592c_6.conduct = .yes ∧ e.refutes check_d7d3b02e592c_6.conduct = .no) ∧
    (review check_d7d3b02e592c_6 e = absent check_d7d3b02e592c_6.mode ↔ eligible check_d7d3b02e592c_6 e ∧
      e.confirms check_d7d3b02e592c_6.conduct = .no ∧ e.refutes check_d7d3b02e592c_6.conduct = .yes) ∧
    (review check_d7d3b02e592c_6 e = .conflict ↔ eligible check_d7d3b02e592c_6 e ∧
      e.confirms check_d7d3b02e592c_6.conduct = .yes ∧ e.refutes check_d7d3b02e592c_6.conduct = .yes) :=
  outcomes check_d7d3b02e592c_6 e
example : tests check_d7d3b02e592c_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第六条（节选）　法律、法规允许土葬的死亡人员，凡本人生前留有遗嘱或者家属自愿实行火葬的，应当给予支持。
应为事项正反记录核对
-/
def check_da2ff37411b1_6 : Rule :=
  ⟨"法律、法规允许土葬的死亡人员，凡本人生前留有遗嘱或者家属自愿实行火葬的，", .duty, "给予支持"⟩
theorem rule_da2ff37411b1_6 (e : Evidence) :
    (review check_da2ff37411b1_6 e = present check_da2ff37411b1_6.mode ↔ eligible check_da2ff37411b1_6 e ∧
      e.confirms check_da2ff37411b1_6.conduct = .yes ∧ e.refutes check_da2ff37411b1_6.conduct = .no) ∧
    (review check_da2ff37411b1_6 e = absent check_da2ff37411b1_6.mode ↔ eligible check_da2ff37411b1_6 e ∧
      e.confirms check_da2ff37411b1_6.conduct = .no ∧ e.refutes check_da2ff37411b1_6.conduct = .yes) ∧
    (review check_da2ff37411b1_6 e = .conflict ↔ eligible check_da2ff37411b1_6 e ∧
      e.confirms check_da2ff37411b1_6.conduct = .yes ∧ e.refutes check_da2ff37411b1_6.conduct = .yes) :=
  outcomes check_da2ff37411b1_6 e
example : tests check_da2ff37411b1_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第二十九条（节选）　法律援助人员依法查询、复制有关资料，有关机关、团体及事业单位应当免收费用。
应为事项正反记录核对
-/
def check_7b021c09fea8_29 : Rule :=
  ⟨"法律援助人员依法查询、复制有关资料，有关机关、团体及事业单位", .duty, "免收费用"⟩
theorem rule_7b021c09fea8_29 (e : Evidence) :
    (review check_7b021c09fea8_29 e = present check_7b021c09fea8_29.mode ↔ eligible check_7b021c09fea8_29 e ∧
      e.confirms check_7b021c09fea8_29.conduct = .yes ∧ e.refutes check_7b021c09fea8_29.conduct = .no) ∧
    (review check_7b021c09fea8_29 e = absent check_7b021c09fea8_29.mode ↔ eligible check_7b021c09fea8_29 e ∧
      e.confirms check_7b021c09fea8_29.conduct = .no ∧ e.refutes check_7b021c09fea8_29.conduct = .yes) ∧
    (review check_7b021c09fea8_29 e = .conflict ↔ eligible check_7b021c09fea8_29 e ∧
      e.confirms check_7b021c09fea8_29.conduct = .yes ∧ e.refutes check_7b021c09fea8_29.conduct = .yes) :=
  outcomes check_7b021c09fea8_29 e
example : tests check_7b021c09fea8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第七条（节选）　产生生活垃圾的单位和个人应当缴纳生活垃圾处理费。
应为事项正反记录核对
-/
def check_785c70d9d9af_7 : Rule :=
  ⟨"产生生活垃圾的单位和个人", .duty, "缴纳生活垃圾处理费"⟩
theorem rule_785c70d9d9af_7 (e : Evidence) :
    (review check_785c70d9d9af_7 e = present check_785c70d9d9af_7.mode ↔ eligible check_785c70d9d9af_7 e ∧
      e.confirms check_785c70d9d9af_7.conduct = .yes ∧ e.refutes check_785c70d9d9af_7.conduct = .no) ∧
    (review check_785c70d9d9af_7 e = absent check_785c70d9d9af_7.mode ↔ eligible check_785c70d9d9af_7 e ∧
      e.confirms check_785c70d9d9af_7.conduct = .no ∧ e.refutes check_785c70d9d9af_7.conduct = .yes) ∧
    (review check_785c70d9d9af_7 e = .conflict ↔ eligible check_785c70d9d9af_7 e ∧
      e.confirms check_785c70d9d9af_7.conduct = .yes ∧ e.refutes check_785c70d9d9af_7.conduct = .yes) :=
  outcomes check_785c70d9d9af_7 e
example : tests check_785c70d9d9af_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第十三条（节选）　银行及其他金融机构对符合贷款条件的科研机构和政府认定的科技型企业、高新技术企业、民营科技企业，应当根据科技项目优先给予流动资金贷款。
应为事项正反记录核对
-/
def check_7aa0757f96b2_13 : Rule :=
  ⟨"银行及其他金融机构对符合贷款条件的科研机构和政府认定的科技型企业、高新技术企业、民营科技企业，", .duty, "根据科技项目优先给予流动资金贷款"⟩
theorem rule_7aa0757f96b2_13 (e : Evidence) :
    (review check_7aa0757f96b2_13 e = present check_7aa0757f96b2_13.mode ↔ eligible check_7aa0757f96b2_13 e ∧
      e.confirms check_7aa0757f96b2_13.conduct = .yes ∧ e.refutes check_7aa0757f96b2_13.conduct = .no) ∧
    (review check_7aa0757f96b2_13 e = absent check_7aa0757f96b2_13.mode ↔ eligible check_7aa0757f96b2_13 e ∧
      e.confirms check_7aa0757f96b2_13.conduct = .no ∧ e.refutes check_7aa0757f96b2_13.conduct = .yes) ∧
    (review check_7aa0757f96b2_13 e = .conflict ↔ eligible check_7aa0757f96b2_13 e ∧
      e.confirms check_7aa0757f96b2_13.conduct = .yes ∧ e.refutes check_7aa0757f96b2_13.conduct = .yes) :=
  outcomes check_7aa0757f96b2_13 e
example : tests check_7aa0757f96b2_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十一条（节选）　各类科技投资机构筹集的资金应当主要用于科技开发和成果转化。
应为事项正反记录核对
-/
def check_7aa0757f96b2_31 : Rule :=
  ⟨"各类科技投资机构筹集的资金", .duty, "主要用于科技开发和成果转化"⟩
theorem rule_7aa0757f96b2_31 (e : Evidence) :
    (review check_7aa0757f96b2_31 e = present check_7aa0757f96b2_31.mode ↔ eligible check_7aa0757f96b2_31 e ∧
      e.confirms check_7aa0757f96b2_31.conduct = .yes ∧ e.refutes check_7aa0757f96b2_31.conduct = .no) ∧
    (review check_7aa0757f96b2_31 e = absent check_7aa0757f96b2_31.mode ↔ eligible check_7aa0757f96b2_31 e ∧
      e.confirms check_7aa0757f96b2_31.conduct = .no ∧ e.refutes check_7aa0757f96b2_31.conduct = .yes) ∧
    (review check_7aa0757f96b2_31 e = .conflict ↔ eligible check_7aa0757f96b2_31 e ∧
      e.confirms check_7aa0757f96b2_31.conduct = .yes ∧ e.refutes check_7aa0757f96b2_31.conduct = .yes) :=
  outcomes check_7aa0757f96b2_31 e
example : tests check_7aa0757f96b2_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十二条（节选）　鼓励中介服务机构与其他市场主体依法设立信用担保机构，可以为科技风险投资机构及科技型创业企业提供以融资担保为主的信用担保。
可选事项正反记录核对
-/
def check_4bca7d91571b_32 : Rule :=
  ⟨"鼓励中介服务机构与其他市场主体依法设立信用担保机构，", .choice, "为科技风险投资机构及科技型创业企业提供以融资担保为主的信用担保"⟩
theorem rule_4bca7d91571b_32 (e : Evidence) :
    (review check_4bca7d91571b_32 e = present check_4bca7d91571b_32.mode ↔ eligible check_4bca7d91571b_32 e ∧
      e.confirms check_4bca7d91571b_32.conduct = .yes ∧ e.refutes check_4bca7d91571b_32.conduct = .no) ∧
    (review check_4bca7d91571b_32 e = absent check_4bca7d91571b_32.mode ↔ eligible check_4bca7d91571b_32 e ∧
      e.confirms check_4bca7d91571b_32.conduct = .no ∧ e.refutes check_4bca7d91571b_32.conduct = .yes) ∧
    (review check_4bca7d91571b_32 e = .conflict ↔ eligible check_4bca7d91571b_32 e ∧
      e.confirms check_4bca7d91571b_32.conduct = .yes ∧ e.refutes check_4bca7d91571b_32.conduct = .yes) :=
  outcomes check_4bca7d91571b_32 e
example : tests check_4bca7d91571b_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济社会高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_ed9f88aacf0d_5 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市经济社会高质量发展提供法治保障"⟩
theorem rule_ed9f88aacf0d_5 (e : Evidence) :
    (review check_ed9f88aacf0d_5 e = present check_ed9f88aacf0d_5.mode ↔ eligible check_ed9f88aacf0d_5 e ∧
      e.confirms check_ed9f88aacf0d_5.conduct = .yes ∧ e.refutes check_ed9f88aacf0d_5.conduct = .no) ∧
    (review check_ed9f88aacf0d_5 e = absent check_ed9f88aacf0d_5.mode ↔ eligible check_ed9f88aacf0d_5 e ∧
      e.confirms check_ed9f88aacf0d_5.conduct = .no ∧ e.refutes check_ed9f88aacf0d_5.conduct = .yes) ∧
    (review check_ed9f88aacf0d_5 e = .conflict ↔ eligible check_ed9f88aacf0d_5 e ∧
      e.confirms check_ed9f88aacf0d_5.conduct = .yes ∧ e.refutes check_ed9f88aacf0d_5.conduct = .yes) :=
  outcomes check_ed9f88aacf0d_5 e
example : tests check_ed9f88aacf0d_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十一条（节选）　常务委员会会议审议法规案时，常务委员会办公室应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会、常务委员会工作机构，并根据需要，印发常务委员会会议。
应为事项正反记录核对
-/
def check_ed9f88aacf0d_41 : Rule :=
  ⟨"常务委员会会议审议法规案时，常务委员会办公室", .duty, "收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会、常务委员会工作机构，并根据需要，印发常务委员会会议"⟩
theorem rule_ed9f88aacf0d_41 (e : Evidence) :
    (review check_ed9f88aacf0d_41 e = present check_ed9f88aacf0d_41.mode ↔ eligible check_ed9f88aacf0d_41 e ∧
      e.confirms check_ed9f88aacf0d_41.conduct = .yes ∧ e.refutes check_ed9f88aacf0d_41.conduct = .no) ∧
    (review check_ed9f88aacf0d_41 e = absent check_ed9f88aacf0d_41.mode ↔ eligible check_ed9f88aacf0d_41 e ∧
      e.confirms check_ed9f88aacf0d_41.conduct = .no ∧ e.refutes check_ed9f88aacf0d_41.conduct = .yes) ∧
    (review check_ed9f88aacf0d_41 e = .conflict ↔ eligible check_ed9f88aacf0d_41 e ∧
      e.confirms check_ed9f88aacf0d_41.conduct = .yes ∧ e.refutes check_ed9f88aacf0d_41.conduct = .yes) :=
  outcomes check_ed9f88aacf0d_41 e
example : tests check_ed9f88aacf0d_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
