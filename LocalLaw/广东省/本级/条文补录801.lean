import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第四条（节选）　有关行政部门按照各自职责负责本系统、本行业继续教育的组织管理工作。
职责分工事项
-/
def check_b2edb1bc5388_4 : Rule := ⟨.allocated, "有关行政部门", "负责本系统、本行业继续教育的组织管理工作"⟩
theorem rule_b2edb1bc5388_4 (x : Record) :
    assess check_b2edb1bc5388_4 x = .missing ↔
      x.inScope check_b2edb1bc5388_4.office check_b2edb1bc5388_4.matter = .yes ∧
      allocation check_b2edb1bc5388_4 x = .yes ∧ x.performed check_b2edb1bc5388_4.office check_b2edb1bc5388_4.matter = .no :=
  missing_iff _ _
example : tests check_b2edb1bc5388_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第五条（节选）　县级以上人民政府专利行政部门负责本行政区域内的专利保护和管理工作。
直接负责事项
-/
def check_507b1c70ffe5_5 : Rule := ⟨.direct, "县级以上人民政府专利行政部门", "本行政区域内的专利保护和管理工作"⟩
theorem rule_507b1c70ffe5_5 (x : Record) :
    assess check_507b1c70ffe5_5 x = .missing ↔
      x.inScope check_507b1c70ffe5_5.office check_507b1c70ffe5_5.matter = .yes ∧
      allocation check_507b1c70ffe5_5 x = .yes ∧ x.performed check_507b1c70ffe5_5.office check_507b1c70ffe5_5.matter = .no :=
  missing_iff _ _
example : tests check_507b1c70ffe5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第四条（节选）　省人民政府水行政主管部门负责流域水资源的统一管理和监督工作。
直接负责事项
-/
def check_7ddfa9096da2_4 : Rule := ⟨.direct, "省人民政府水行政主管部门", "流域水资源的统一管理和监督工作"⟩
theorem rule_7ddfa9096da2_4 (x : Record) :
    assess check_7ddfa9096da2_4 x = .missing ↔
      x.inScope check_7ddfa9096da2_4.office check_7ddfa9096da2_4.matter = .yes ∧
      allocation check_7ddfa9096da2_4 x = .yes ∧ x.performed check_7ddfa9096da2_4.office check_7ddfa9096da2_4.matter = .no :=
  missing_iff _ _
example : tests check_7ddfa9096da2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十一条（节选）　代表资格审查委员会负责对补选的本届乡镇人民代表大会代表和换届选出的下一届乡镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_771f7932214d_31 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡镇人民代表大会代表和换届选出的下一届乡镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_771f7932214d_31 (x : Record) :
    assess check_771f7932214d_31 x = .missing ↔
      x.inScope check_771f7932214d_31.office check_771f7932214d_31.matter = .yes ∧
      allocation check_771f7932214d_31 x = .yes ∧ x.performed check_771f7932214d_31.office check_771f7932214d_31.matter = .no :=
  missing_iff _ _
example : tests check_771f7932214d_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三条（节选）　省人民政府技术监督管理部门负责组织、协调全省的产品质量监督工作；
直接负责事项
-/
def check_8eac5d407c67_3 : Rule := ⟨.direct, "省人民政府技术监督管理部门", "组织、协调全省的产品质量监督工作"⟩
theorem rule_8eac5d407c67_3 (x : Record) :
    assess check_8eac5d407c67_3 x = .missing ↔
      x.inScope check_8eac5d407c67_3.office check_8eac5d407c67_3.matter = .yes ∧
      allocation check_8eac5d407c67_3 x = .yes ∧ x.performed check_8eac5d407c67_3.office check_8eac5d407c67_3.matter = .no :=
  missing_iff _ _
example : tests check_8eac5d407c67_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第三条（节选）　各级人民政府其他有关部门按照各自职责，协助做好体育设施的建设和管理工作。
职责分工事项
-/
def check_0000635c91b0_3 : Rule := ⟨.allocated, "各级人民政府其他有关部门", "协助做好体育设施的建设和管理工作"⟩
theorem rule_0000635c91b0_3 (x : Record) :
    assess check_0000635c91b0_3 x = .missing ↔
      x.inScope check_0000635c91b0_3.office check_0000635c91b0_3.matter = .yes ∧
      allocation check_0000635c91b0_3 x = .yes ∧ x.performed check_0000635c91b0_3.office check_0000635c91b0_3.matter = .no :=
  missing_iff _ _
example : tests check_0000635c91b0_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第五条（节选）　县级以上人民政府有关部门在各自职责范围内负责中小企业促进工作。
职责分工事项
-/
def check_319a5831a2b3_5 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "负责中小企业促进工作"⟩
theorem rule_319a5831a2b3_5 (x : Record) :
    assess check_319a5831a2b3_5 x = .missing ↔
      x.inScope check_319a5831a2b3_5.office check_319a5831a2b3_5.matter = .yes ∧
      allocation check_319a5831a2b3_5 x = .yes ∧ x.performed check_319a5831a2b3_5.office check_319a5831a2b3_5.matter = .no :=
  missing_iff _ _
example : tests check_319a5831a2b3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四条（节选）　各级人民政府负责管理、指导和协调本行政区域内的科技成果转化促进工作。
直接负责事项
-/
def check_2f3252d08cc9_4 : Rule := ⟨.direct, "各级人民政府", "管理、指导和协调本行政区域内的科技成果转化促进工作"⟩
theorem rule_2f3252d08cc9_4 (x : Record) :
    assess check_2f3252d08cc9_4 x = .missing ↔
      x.inScope check_2f3252d08cc9_4.office check_2f3252d08cc9_4.matter = .yes ∧
      allocation check_2f3252d08cc9_4 x = .yes ∧ x.performed check_2f3252d08cc9_4.office check_2f3252d08cc9_4.matter = .no :=
  missing_iff _ _
example : tests check_2f3252d08cc9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第五条（节选）　绿化委员会办公室负责本级绿化委员会的日常工作。
直接负责事项
-/
def check_e41fec5872eb_5 : Rule := ⟨.direct, "绿化委员会办公室", "本级绿化委员会的日常工作"⟩
theorem rule_e41fec5872eb_5 (x : Record) :
    assess check_e41fec5872eb_5 x = .missing ↔
      x.inScope check_e41fec5872eb_5.office check_e41fec5872eb_5.matter = .yes ∧
      allocation check_e41fec5872eb_5 x = .yes ∧ x.performed check_e41fec5872eb_5.office check_e41fec5872eb_5.matter = .no :=
  missing_iff _ _
example : tests check_e41fec5872eb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第五条（节选）　发展改革、教育、科技、财政等其他有关部门在各自职责范围内负责相关公共文化服务工作。
职责分工事项
-/
def check_984b277318d8_5 : Rule := ⟨.allocated, "发展改革、教育、科技、财政等其他有关部门", "负责相关公共文化服务工作"⟩
theorem rule_984b277318d8_5 (x : Record) :
    assess check_984b277318d8_5 x = .missing ↔
      x.inScope check_984b277318d8_5.office check_984b277318d8_5.matter = .yes ∧
      allocation check_984b277318d8_5 x = .yes ∧ x.performed check_984b277318d8_5.office check_984b277318d8_5.matter = .no :=
  missing_iff _ _
example : tests check_984b277318d8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三条（节选）　乡、民族乡、镇人民政府负责本行政区域内乡道、村道的建设和养护工作。
直接负责事项
-/
def check_98c9515980b5_3 : Rule := ⟨.direct, "乡、民族乡、镇人民政府", "本行政区域内乡道、村道的建设和养护工作"⟩
theorem rule_98c9515980b5_3 (x : Record) :
    assess check_98c9515980b5_3 x = .missing ↔
      x.inScope check_98c9515980b5_3.office check_98c9515980b5_3.matter = .yes ∧
      allocation check_98c9515980b5_3 x = .yes ∧ x.performed check_98c9515980b5_3.office check_98c9515980b5_3.matter = .no :=
  missing_iff _ _
example : tests check_98c9515980b5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十八条（节选）　省人民政府交通主管部门负责对全省公路联网收费的规划、设计、建设和运营实施管理。
直接负责事项
-/
def check_98c9515980b5_38 : Rule := ⟨.direct, "省人民政府交通主管部门", "对全省公路联网收费的规划、设计、建设和运营实施管理"⟩
theorem rule_98c9515980b5_38 (x : Record) :
    assess check_98c9515980b5_38 x = .missing ↔
      x.inScope check_98c9515980b5_38.office check_98c9515980b5_38.matter = .yes ∧
      allocation check_98c9515980b5_38 x = .yes ∧ x.performed check_98c9515980b5_38.office check_98c9515980b5_38.matter = .no :=
  missing_iff _ _
example : tests check_98c9515980b5_38 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第六条（节选）　县级以上人民政府民政部门负责统筹推进、督促指导、监督管理养老服务工作。
直接负责事项
-/
def check_5097f06455cc_6 : Rule := ⟨.direct, "县级以上人民政府民政部门", "统筹推进、督促指导、监督管理养老服务工作"⟩
theorem rule_5097f06455cc_6 (x : Record) :
    assess check_5097f06455cc_6 x = .missing ↔
      x.inScope check_5097f06455cc_6.office check_5097f06455cc_6.matter = .yes ∧
      allocation check_5097f06455cc_6 x = .yes ∧ x.performed check_5097f06455cc_6.office check_5097f06455cc_6.matter = .no :=
  missing_iff _ _
example : tests check_5097f06455cc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责农村供水工程规划建设、运行管护和供水用水的监督管理等工作。
直接负责事项
-/
def check_941dbcbe1aaf_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "农村供水工程规划建设、运行管护和供水用水的监督管理等工作"⟩
theorem rule_941dbcbe1aaf_5 (x : Record) :
    assess check_941dbcbe1aaf_5 x = .missing ↔
      x.inScope check_941dbcbe1aaf_5.office check_941dbcbe1aaf_5.matter = .yes ∧
      allocation check_941dbcbe1aaf_5 x = .yes ∧ x.performed check_941dbcbe1aaf_5.office check_941dbcbe1aaf_5.matter = .no :=
  missing_iff _ _
example : tests check_941dbcbe1aaf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的农村公路建设、养护和管理工作。
直接负责事项
-/
def check_03304b9e1c24_6 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的农村公路建设、养护和管理工作"⟩
theorem rule_03304b9e1c24_6 (x : Record) :
    assess check_03304b9e1c24_6 x = .missing ↔
      x.inScope check_03304b9e1c24_6.office check_03304b9e1c24_6.matter = .yes ∧
      allocation check_03304b9e1c24_6 x = .yes ∧ x.performed check_03304b9e1c24_6.office check_03304b9e1c24_6.matter = .no :=
  missing_iff _ _
example : tests check_03304b9e1c24_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第五条（节选）　县级以上人民政府工业和信息化主管部门负责本行政区域内促进制造业高质量发展的服务和管理等工作。
直接负责事项
-/
def check_6c2d48c4bdde_5 : Rule := ⟨.direct, "县级以上人民政府工业和信息化主管部门", "本行政区域内促进制造业高质量发展的服务和管理等工作"⟩
theorem rule_6c2d48c4bdde_5 (x : Record) :
    assess check_6c2d48c4bdde_5 x = .missing ↔
      x.inScope check_6c2d48c4bdde_5.office check_6c2d48c4bdde_5.matter = .yes ∧
      allocation check_6c2d48c4bdde_5 x = .yes ∧ x.performed check_6c2d48c4bdde_5.office check_6c2d48c4bdde_5.matter = .no :=
  missing_iff _ _
example : tests check_6c2d48c4bdde_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d73181204133c
原文节选
第十五条（节选）　省人民政府发展改革、工业和信息化、科技、商务等有关部门应当按照各自职责推进经济技术开发区、高新技术产业开发区、省产业园等制造业发展载体建设。
职责分工事项
-/
def check_6c2d48c4bdde_15 : Rule := ⟨.allocated, "省人民政府发展改革、工业和信息化、科技、商务等有关部门", "推进经济技术开发区、高新技术产业开发区、省产业园等制造业发展载体建设"⟩
theorem rule_6c2d48c4bdde_15 (x : Record) :
    assess check_6c2d48c4bdde_15 x = .missing ↔
      x.inScope check_6c2d48c4bdde_15.office check_6c2d48c4bdde_15.matter = .yes ∧
      allocation check_6c2d48c4bdde_15 x = .yes ∧ x.performed check_6c2d48c4bdde_15.office check_6c2d48c4bdde_15.matter = .no :=
  missing_iff _ _
example : tests check_6c2d48c4bdde_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自的职责范围内负责与医疗废物处置有关的监督管理工作。
职责分工事项
-/
def check_2ea226a6781a_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责与医疗废物处置有关的监督管理工作"⟩
theorem rule_2ea226a6781a_5 (x : Record) :
    assess check_2ea226a6781a_5 x = .missing ↔
      x.inScope check_2ea226a6781a_5.office check_2ea226a6781a_5.matter = .yes ∧
      allocation check_2ea226a6781a_5 x = .yes ∧ x.performed check_2ea226a6781a_5.office check_2ea226a6781a_5.matter = .no :=
  missing_iff _ _
example : tests check_2ea226a6781a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省危险货物道路运输安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e94019010a5d4a607c0
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的危险货物道路运输管理工作。
直接负责事项
-/
def check_65a54c1eeb4b_5 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的危险货物道路运输管理工作"⟩
theorem rule_65a54c1eeb4b_5 (x : Record) :
    assess check_65a54c1eeb4b_5 x = .missing ↔
      x.inScope check_65a54c1eeb4b_5.office check_65a54c1eeb4b_5.matter = .yes ∧
      allocation check_65a54c1eeb4b_5 x = .yes ∧ x.performed check_65a54c1eeb4b_5.office check_65a54c1eeb4b_5.matter = .no :=
  missing_iff _ _
example : tests check_65a54c1eeb4b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第六条（节选）　企业有关部门负责厂务公开的日常工作；
直接负责事项
-/
def check_49e727816ee5_6 : Rule := ⟨.direct, "企业有关部门", "厂务公开的日常工作"⟩
theorem rule_49e727816ee5_6 (x : Record) :
    assess check_49e727816ee5_6 x = .missing ↔
      x.inScope check_49e727816ee5_6.office check_49e727816ee5_6.matter = .yes ∧
      allocation check_49e727816ee5_6 x = .yes ∧ x.performed check_49e727816ee5_6.office check_49e727816ee5_6.matter = .no :=
  missing_iff _ _
example : tests check_49e727816ee5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第五条（节选）　市场监督管理部门负责查处市场交易、网络交易中经营无合法来源证明进口货物、物品的违法行为；
直接负责事项
-/
def check_88046a98248f_5 : Rule := ⟨.direct, "市场监督管理部门", "查处市场交易、网络交易中经营无合法来源证明进口货物、物品的违法行为"⟩
theorem rule_88046a98248f_5 (x : Record) :
    assess check_88046a98248f_5 x = .missing ↔
      x.inScope check_88046a98248f_5.office check_88046a98248f_5.matter = .yes ∧
      allocation check_88046a98248f_5 x = .yes ∧ x.performed check_88046a98248f_5.office check_88046a98248f_5.matter = .no :=
  missing_iff _ _
example : tests check_88046a98248f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7db4e7e0ffe
原文节选
第二十一条（节选）　海关、海警机构、公安机关以及海事、海洋综合执法等部门应当按照各自职责，查缉无船名船号、无船舶证书、无船籍港的船舶以及使用上述船舶、非法改装机动车参与走私等违法犯罪活动的行为；
职责分工事项
-/
def check_88046a98248f_21 : Rule := ⟨.allocated, "海关、海警机构、公安机关以及海事、海洋综合执法等部门", "查缉无船名船号、无船舶证书、无船籍港的船舶以及使用上述船舶、非法改装机动车参与走私等违法犯罪活动的行为"⟩
theorem rule_88046a98248f_21 (x : Record) :
    assess check_88046a98248f_21 x = .missing ↔
      x.inScope check_88046a98248f_21.office check_88046a98248f_21.matter = .yes ∧
      allocation check_88046a98248f_21 x = .yes ∧ x.performed check_88046a98248f_21.office check_88046a98248f_21.matter = .no :=
  missing_iff _ _
example : tests check_88046a98248f_21 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五条（节选）　省人民政府司法行政部门负责全省司法鉴定机构、司法鉴定人的登记管理以及对其执业活动的指导和监督管理等工作。
直接负责事项
-/
def check_30a0141263f9_5 : Rule := ⟨.direct, "省人民政府司法行政部门", "全省司法鉴定机构、司法鉴定人的登记管理以及对其执业活动的指导和监督管理等工作"⟩
theorem rule_30a0141263f9_5 (x : Record) :
    assess check_30a0141263f9_5 x = .missing ↔
      x.inScope check_30a0141263f9_5.office check_30a0141263f9_5.matter = .yes ∧
      allocation check_30a0141263f9_5 x = .yes ∧ x.performed check_30a0141263f9_5.office check_30a0141263f9_5.matter = .no :=
  missing_iff _ _
example : tests check_30a0141263f9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第四条（节选）　公安、税务、卫生健康、农业农村等有关部门按照各自职责，协同做好市场的监督检查工作。
职责分工事项
-/
def check_a240eddbb710_4 : Rule := ⟨.allocated, "公安、税务、卫生健康、农业农村等有关部门", "协同做好市场的监督检查工作"⟩
theorem rule_a240eddbb710_4 (x : Record) :
    assess check_a240eddbb710_4 x = .missing ↔
      x.inScope check_a240eddbb710_4.office check_a240eddbb710_4.matter = .yes ∧
      allocation check_a240eddbb710_4 x = .yes ∧ x.performed check_a240eddbb710_4.office check_a240eddbb710_4.matter = .no :=
  missing_iff _ _
example : tests check_a240eddbb710_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省商品房预售管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284216cf0198
原文节选
第四条（节选）　政府其他有关行政管理部门在各自的职责范围内，做好商品房预售管理工作。
职责分工事项
-/
def check_104061040fa4_4 : Rule := ⟨.allocated, "政府其他有关行政管理部门", "做好商品房预售管理工作"⟩
theorem rule_104061040fa4_4 (x : Record) :
    assess check_104061040fa4_4 x = .missing ↔
      x.inScope check_104061040fa4_4.office check_104061040fa4_4.matter = .yes ∧
      allocation check_104061040fa4_4 x = .yes ∧ x.performed check_104061040fa4_4.office check_104061040fa4_4.matter = .no :=
  missing_iff _ _
example : tests check_104061040fa4_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第七条（节选）　县级以上人民政府发展改革、工业和信息化、公安、自然资源、城市管理、住房城乡建设、交通运输、农业农村、商务、卫生健康等主管部门在各自职责范围内负责固体废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_1a1749b365d1_7 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、公安、自然资源、城市管理、住房城乡建设、交通运输、农业农村、商务、卫生健康等主管部门", "负责固体废物污染环境防治的监督管理工作"⟩
theorem rule_1a1749b365d1_7 (x : Record) :
    assess check_1a1749b365d1_7 x = .missing ↔
      x.inScope check_1a1749b365d1_7.office check_1a1749b365d1_7.matter = .yes ∧
      allocation check_1a1749b365d1_7 x = .yes ∧ x.performed check_1a1749b365d1_7.office check_1a1749b365d1_7.matter = .no :=
  missing_iff _ _
example : tests check_1a1749b365d1_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三条（节选）　县级以上人民政府自然资源主管部门负责土地管理和监督工作。
直接负责事项
-/
def check_1495b88b4382_3 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "土地管理和监督工作"⟩
theorem rule_1495b88b4382_3 (x : Record) :
    assess check_1495b88b4382_3 x = .missing ↔
      x.inScope check_1495b88b4382_3.office check_1495b88b4382_3.matter = .yes ∧
      allocation check_1495b88b4382_3 x = .yes ∧ x.performed check_1495b88b4382_3.office check_1495b88b4382_3.matter = .no :=
  missing_iff _ _
example : tests check_1495b88b4382_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十九条（节选）　省人民代表大会有关的专门委员会在各自职责范围内组织实施。
职责分工事项
-/
def check_a9ef6a47ad76_19 : Rule := ⟨.allocated, "省人民代表大会有关的专门委员会", "组织实施"⟩
theorem rule_a9ef6a47ad76_19 (x : Record) :
    assess check_a9ef6a47ad76_19 x = .missing ↔
      x.inScope check_a9ef6a47ad76_19.office check_a9ef6a47ad76_19.matter = .yes ∧
      allocation check_a9ef6a47ad76_19 x = .yes ∧ x.performed check_a9ef6a47ad76_19.office check_a9ef6a47ad76_19.matter = .no :=
  missing_iff _ _
example : tests check_a9ef6a47ad76_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第四条（节选）　县级以上人民政府知识产权部门负责本行政区域内地理标志运用、保护、管理和服务等工作。
直接负责事项
-/
def check_10d10634e36c_4 : Rule := ⟨.direct, "县级以上人民政府知识产权部门", "本行政区域内地理标志运用、保护、管理和服务等工作"⟩
theorem rule_10d10634e36c_4 (x : Record) :
    assess check_10d10634e36c_4 x = .missing ↔
      x.inScope check_10d10634e36c_4.office check_10d10634e36c_4.matter = .yes ∧
      allocation check_10d10634e36c_4 x = .yes ∧ x.performed check_10d10634e36c_4.office check_10d10634e36c_4.matter = .no :=
  missing_iff _ _
example : tests check_10d10634e36c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责指导全省城乡生活垃圾的管理工作。
直接负责事项
-/
def check_f58a6e422c0b_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "指导全省城乡生活垃圾的管理工作"⟩
theorem rule_f58a6e422c0b_5 (x : Record) :
    assess check_f58a6e422c0b_5 x = .missing ↔
      x.inScope check_f58a6e422c0b_5.office check_f58a6e422c0b_5.matter = .yes ∧
      allocation check_f58a6e422c0b_5 x = .yes ∧ x.performed check_f58a6e422c0b_5.office check_f58a6e422c0b_5.matter = .no :=
  missing_iff _ _
example : tests check_f58a6e422c0b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第四十一条（节选）　地级以上市、县级人民政府负责对农村生活垃圾管理的经费保障。
直接负责事项
-/
def check_f58a6e422c0b_41 : Rule := ⟨.direct, "地级以上市、县级人民政府", "对农村生活垃圾管理的经费保障"⟩
theorem rule_f58a6e422c0b_41 (x : Record) :
    assess check_f58a6e422c0b_41 x = .missing ↔
      x.inScope check_f58a6e422c0b_41.office check_f58a6e422c0b_41.matter = .yes ∧
      allocation check_f58a6e422c0b_41 x = .yes ∧ x.performed check_f58a6e422c0b_41.office check_f58a6e422c0b_41.matter = .no :=
  missing_iff _ _
example : tests check_f58a6e422c0b_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六十六条（节选）　城乡规划、建设、国土资源、环境保护、林业、农业、海洋渔业、交通运输、水利、旅游、城市管理等部门应当在各自职责范围内，负责自然风貌区的保护工作。
职责分工事项
-/
def check_af315c3996bd_66 : Rule := ⟨.allocated, "城乡规划、建设、国土资源、环境保护、林业、农业、海洋渔业、交通运输、水利、旅游、城市管理等部门", "负责自然风貌区的保护工作"⟩
theorem rule_af315c3996bd_66 (x : Record) :
    assess check_af315c3996bd_66 x = .missing ↔
      x.inScope check_af315c3996bd_66.office check_af315c3996bd_66.matter = .yes ∧
      allocation check_af315c3996bd_66 x = .yes ∧ x.performed check_af315c3996bd_66.office check_af315c3996bd_66.matter = .no :=
  missing_iff _ _
example : tests check_af315c3996bd_66 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第四条（节选）　市、县（区）人民政府城市绿化主管部门负责本行政区域内城市绿化工作。
直接负责事项
-/
def check_1048d414593e_4 : Rule := ⟨.direct, "市、县（区）人民政府城市绿化主管部门", "本行政区域内城市绿化工作"⟩
theorem rule_1048d414593e_4 (x : Record) :
    assess check_1048d414593e_4 x = .missing ↔
      x.inScope check_1048d414593e_4.office check_1048d414593e_4.matter = .yes ∧
      allocation check_1048d414593e_4 x = .yes ∧ x.performed check_1048d414593e_4.office check_1048d414593e_4.matter = .no :=
  missing_iff _ _
example : tests check_1048d414593e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第四条（节选）　市、县级人民政府负责本行政区域的城镇华侨房屋的征收补偿工作。
直接负责事项
-/
def check_f3b68abb5c63_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域的城镇华侨房屋的征收补偿工作"⟩
theorem rule_f3b68abb5c63_4 (x : Record) :
    assess check_f3b68abb5c63_4 x = .missing ↔
      x.inScope check_f3b68abb5c63_4.office check_f3b68abb5c63_4.matter = .yes ∧
      allocation check_f3b68abb5c63_4 x = .yes ∧ x.performed check_f3b68abb5c63_4.office check_f3b68abb5c63_4.matter = .no :=
  missing_iff _ _
example : tests check_f3b68abb5c63_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第五条（节选）　县以上人民政府住房城乡建设主管部门负责房屋租赁的管理工作。
直接负责事项
-/
def check_82befb60cb79_5 : Rule := ⟨.direct, "县以上人民政府住房城乡建设主管部门", "房屋租赁的管理工作"⟩
theorem rule_82befb60cb79_5 (x : Record) :
    assess check_82befb60cb79_5 x = .missing ↔
      x.inScope check_82befb60cb79_5.office check_82befb60cb79_5.matter = .yes ∧
      allocation check_82befb60cb79_5 x = .yes ∧ x.performed check_82befb60cb79_5.office check_82befb60cb79_5.matter = .no :=
  missing_iff _ _
example : tests check_82befb60cb79_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四条（节选）　工业和信息化主管部门负责组织推动工业企业技术改造和升级、落后产能淘汰及相关监督管理工作；
直接负责事项
-/
def check_2365ca7868c5_4 : Rule := ⟨.direct, "工业和信息化主管部门", "组织推动工业企业技术改造和升级、落后产能淘汰及相关监督管理工作"⟩
theorem rule_2365ca7868c5_4 (x : Record) :
    assess check_2365ca7868c5_4 x = .missing ↔
      x.inScope check_2365ca7868c5_4.office check_2365ca7868c5_4.matter = .yes ∧
      allocation check_2365ca7868c5_4 x = .yes ∧ x.performed check_2365ca7868c5_4.office check_2365ca7868c5_4.matter = .no :=
  missing_iff _ _
example : tests check_2365ca7868c5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第五条（节选）　社会保险费征收机构负责失业保险费的征收工作。
直接负责事项
-/
def check_9a248f14b8e5_5 : Rule := ⟨.direct, "社会保险费征收机构", "失业保险费的征收工作"⟩
theorem rule_9a248f14b8e5_5 (x : Record) :
    assess check_9a248f14b8e5_5 x = .missing ↔
      x.inScope check_9a248f14b8e5_5.office check_9a248f14b8e5_5.matter = .yes ∧
      allocation check_9a248f14b8e5_5 x = .yes ∧ x.performed check_9a248f14b8e5_5.office check_9a248f14b8e5_5.matter = .no :=
  missing_iff _ _
example : tests check_9a248f14b8e5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第四条（节选）　县级以上人民政府教育、人力资源社会保障等学校主管部门按照各自职责对学校落实安全制度情况进行指导、监督、检查。
职责分工事项
-/
def check_1f6be3fb7d81_4 : Rule := ⟨.allocated, "县级以上人民政府教育、人力资源社会保障等学校主管部门", "对学校落实安全制度情况进行指导、监督、检查"⟩
theorem rule_1f6be3fb7d81_4 (x : Record) :
    assess check_1f6be3fb7d81_4 x = .missing ↔
      x.inScope check_1f6be3fb7d81_4.office check_1f6be3fb7d81_4.matter = .yes ∧
      allocation check_1f6be3fb7d81_4 x = .yes ∧ x.performed check_1f6be3fb7d81_4.office check_1f6be3fb7d81_4.matter = .no :=
  missing_iff _ _
example : tests check_1f6be3fb7d81_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第三十二条（节选）　举办地的乡镇人民政府和县级以上人民政府有关部门应当按照各自职责进行管理和指导。
职责分工事项
-/
def check_64a6d65d61f0_32 : Rule := ⟨.allocated, "举办地的乡镇人民政府和县级以上人民政府有关部门", "进行管理和指导"⟩
theorem rule_64a6d65d61f0_32 (x : Record) :
    assess check_64a6d65d61f0_32 x = .missing ↔
      x.inScope check_64a6d65d61f0_32.office check_64a6d65d61f0_32.matter = .yes ∧
      allocation check_64a6d65d61f0_32 x = .yes ∧ x.performed check_64a6d65d61f0_32.office check_64a6d65d61f0_32.matter = .no :=
  missing_iff _ _
example : tests check_64a6d65d61f0_32 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五条（节选）　县级以上人民政府司法行政部门负责指导本行政区域的人民调解工作。
直接负责事项
-/
def check_7bba3c8420ee_5 : Rule := ⟨.direct, "县级以上人民政府司法行政部门", "指导本行政区域的人民调解工作"⟩
theorem rule_7bba3c8420ee_5 (x : Record) :
    assess check_7bba3c8420ee_5 x = .missing ↔
      x.inScope check_7bba3c8420ee_5.office check_7bba3c8420ee_5.matter = .yes ∧
      allocation check_7bba3c8420ee_5 x = .yes ∧ x.performed check_7bba3c8420ee_5.office check_7bba3c8420ee_5.matter = .no :=
  missing_iff _ _
example : tests check_7bba3c8420ee_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第三条（节选）　计划、规划、建设等有关部门在各自的职责范围内负责有关的人民防空工作。
职责分工事项
-/
def check_310e80837642_3 : Rule := ⟨.allocated, "计划、规划、建设等有关部门", "负责有关的人民防空工作"⟩
theorem rule_310e80837642_3 (x : Record) :
    assess check_310e80837642_3 x = .missing ↔
      x.inScope check_310e80837642_3.office check_310e80837642_3.matter = .yes ∧
      allocation check_310e80837642_3 x = .yes ∧ x.performed check_310e80837642_3.office check_310e80837642_3.matter = .no :=
  missing_iff _ _
example : tests check_310e80837642_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第六条（节选）　公安、民政、司法行政、教育、卫生健康、广播电视、新闻出版等相关部门和人民法院、人民检察院应当按照各自职责，共同做好反家庭暴力工作。
职责分工事项
-/
def check_ba712d508c39_6 : Rule := ⟨.allocated, "公安、民政、司法行政、教育、卫生健康、广播电视、新闻出版等相关部门和人民法院、人民检察院", "共同做好反家庭暴力工作"⟩
theorem rule_ba712d508c39_6 (x : Record) :
    assess check_ba712d508c39_6 x = .missing ↔
      x.inScope check_ba712d508c39_6.office check_ba712d508c39_6.matter = .yes ∧
      allocation check_ba712d508c39_6 x = .yes ∧ x.performed check_ba712d508c39_6.office check_ba712d508c39_6.matter = .no :=
  missing_iff _ _
example : tests check_ba712d508c39_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第十六条（节选）　县级以上人民政府统计部门负责有关反家庭暴力统计工作的指导、监督和管理。
直接负责事项
-/
def check_ba712d508c39_16 : Rule := ⟨.direct, "县级以上人民政府统计部门", "有关反家庭暴力统计工作的指导、监督和管理"⟩
theorem rule_ba712d508c39_16 (x : Record) :
    assess check_ba712d508c39_16 x = .missing ↔
      x.inScope check_ba712d508c39_16.office check_ba712d508c39_16.matter = .yes ∧
      allocation check_ba712d508c39_16 x = .yes ∧ x.performed check_ba712d508c39_16.office check_ba712d508c39_16.matter = .no :=
  missing_iff _ _
example : tests check_ba712d508c39_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第三条（节选）　各级人民政府教育行政部门按照各自职责负责本行政区域内的教师工作。
职责分工事项
-/
def check_af53c6979373_3 : Rule := ⟨.allocated, "各级人民政府教育行政部门", "负责本行政区域内的教师工作"⟩
theorem rule_af53c6979373_3 (x : Record) :
    assess check_af53c6979373_3 x = .missing ↔
      x.inScope check_af53c6979373_3.office check_af53c6979373_3.matter = .yes ∧
      allocation check_af53c6979373_3 x = .yes ∧ x.performed check_af53c6979373_3.office check_af53c6979373_3.matter = .no :=
  missing_iff _ _
example : tests check_af53c6979373_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第五条（节选）　各级人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_796684305ebc_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_796684305ebc_5 (x : Record) :
    assess check_796684305ebc_5 x = .missing ↔
      x.inScope check_796684305ebc_5.office check_796684305ebc_5.matter = .yes ∧
      allocation check_796684305ebc_5 x = .yes ∧ x.performed check_796684305ebc_5.office check_796684305ebc_5.matter = .no :=
  missing_iff _ _
example : tests check_796684305ebc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第九条（节选）　县级以上人民政府水行政主管部门负责本行政区域内水资源的统一管理和监督工作。
直接负责事项
-/
def check_f60d1610963a_9 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内水资源的统一管理和监督工作"⟩
theorem rule_f60d1610963a_9 (x : Record) :
    assess check_f60d1610963a_9 x = .missing ↔
      x.inScope check_f60d1610963a_9.office check_f60d1610963a_9.matter = .yes ∧
      allocation check_f60d1610963a_9 x = .yes ∧ x.performed check_f60d1610963a_9.office check_f60d1610963a_9.matter = .no :=
  missing_iff _ _
example : tests check_f60d1610963a_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_376e2d9f083a_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的消防工作"⟩
theorem rule_376e2d9f083a_4 (x : Record) :
    assess check_376e2d9f083a_4 x = .missing ↔
      x.inScope check_376e2d9f083a_4.office check_376e2d9f083a_4.matter = .yes ∧
      allocation check_376e2d9f083a_4 x = .yes ∧ x.performed check_376e2d9f083a_4.office check_376e2d9f083a_4.matter = .no :=
  missing_iff _ _
example : tests check_376e2d9f083a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第四条（节选）　县级以上人民政府有关行政管理部门按照各自职责做好有关的计量监督管理工作。
职责分工事项
-/
def check_ee598fe0c04e_4 : Rule := ⟨.allocated, "县级以上人民政府有关行政管理部门", "做好有关的计量监督管理工作"⟩
theorem rule_ee598fe0c04e_4 (x : Record) :
    assess check_ee598fe0c04e_4 x = .missing ↔
      x.inScope check_ee598fe0c04e_4.office check_ee598fe0c04e_4.matter = .yes ∧
      allocation check_ee598fe0c04e_4 x = .yes ∧ x.performed check_ee598fe0c04e_4.office check_ee598fe0c04e_4.matter = .no :=
  missing_iff _ _
example : tests check_ee598fe0c04e_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第五条（节选）　珠江三角洲地区各级人民政府负责规划纲要在本行政区域内的实施工作。
直接负责事项
-/
def check_7ac62ae1d96d_5 : Rule := ⟨.direct, "珠江三角洲地区各级人民政府", "规划纲要在本行政区域内的实施工作"⟩
theorem rule_7ac62ae1d96d_5 (x : Record) :
    assess check_7ac62ae1d96d_5 x = .missing ↔
      x.inScope check_7ac62ae1d96d_5.office check_7ac62ae1d96d_5.matter = .yes ∧
      allocation check_7ac62ae1d96d_5 x = .yes ∧ x.performed check_7ac62ae1d96d_5.office check_7ac62ae1d96d_5.matter = .no :=
  missing_iff _ _
example : tests check_7ac62ae1d96d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十四条（节选）　省人民政府各部门应当在各自职责范围内，做好实施规划纲要的监督检查工作。
职责分工事项
-/
def check_7ac62ae1d96d_34 : Rule := ⟨.allocated, "省人民政府各部门", "做好实施规划纲要的监督检查工作"⟩
theorem rule_7ac62ae1d96d_34 (x : Record) :
    assess check_7ac62ae1d96d_34 x = .missing ↔
      x.inScope check_7ac62ae1d96d_34.office check_7ac62ae1d96d_34.matter = .yes ∧
      allocation check_7ac62ae1d96d_34 x = .yes ∧ x.performed check_7ac62ae1d96d_34.office check_7ac62ae1d96d_34.matter = .no :=
  missing_iff _ _
example : tests check_7ac62ae1d96d_34 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第五条（节选）　各级人民政府负责本行政区域内的封山育林工作。
直接负责事项
-/
def check_5507fd7bc510_5 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的封山育林工作"⟩
theorem rule_5507fd7bc510_5 (x : Record) :
    assess check_5507fd7bc510_5 x = .missing ↔
      x.inScope check_5507fd7bc510_5.office check_5507fd7bc510_5.matter = .yes ∧
      allocation check_5507fd7bc510_5 x = .yes ∧ x.performed check_5507fd7bc510_5.office check_5507fd7bc510_5.matter = .no :=
  missing_iff _ _
example : tests check_5507fd7bc510_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内化橘红、广陈皮、广藿香、广佛手和种植在农用地的阳春砂、巴戟天、何首乌等岭南中药材种源、产地、种植的保护工作。
直接负责事项
-/
def check_9a527fc6e3f4_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内化橘红、广陈皮、广藿香、广佛手和种植在农用地的阳春砂、巴戟天、何首乌等岭南中药材种源、产地、种植的保护工作"⟩
theorem rule_9a527fc6e3f4_4 (x : Record) :
    assess check_9a527fc6e3f4_4 x = .missing ↔
      x.inScope check_9a527fc6e3f4_4.office check_9a527fc6e3f4_4.matter = .yes ∧
      allocation check_9a527fc6e3f4_4 x = .yes ∧ x.performed check_9a527fc6e3f4_4.office check_9a527fc6e3f4_4.matter = .no :=
  missing_iff _ _
example : tests check_9a527fc6e3f4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五条（节选）　市、县（区）人民政府社会保险行政部门负责本行政区域内的工伤保险工作。
直接负责事项
-/
def check_bc79c915c2e6_5 : Rule := ⟨.direct, "市、县（区）人民政府社会保险行政部门", "本行政区域内的工伤保险工作"⟩
theorem rule_bc79c915c2e6_5 (x : Record) :
    assess check_bc79c915c2e6_5 x = .missing ↔
      x.inScope check_bc79c915c2e6_5.office check_bc79c915c2e6_5.matter = .yes ∧
      allocation check_bc79c915c2e6_5 x = .yes ∧ x.performed check_bc79c915c2e6_5.office check_bc79c915c2e6_5.matter = .no :=
  missing_iff _ _
example : tests check_bc79c915c2e6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十八条（节选）　县级以上人民政府社会保险行政部门、财政部门和审计机关按照各自职责依法对工伤保险基金的收支、管理等情况进行监督。
职责分工事项
-/
def check_bc79c915c2e6_48 : Rule := ⟨.allocated, "县级以上人民政府社会保险行政部门、财政部门和审计机关", "依法对工伤保险基金的收支、管理等情况进行监督"⟩
theorem rule_bc79c915c2e6_48 (x : Record) :
    assess check_bc79c915c2e6_48 x = .missing ↔
      x.inScope check_bc79c915c2e6_48.office check_bc79c915c2e6_48.matter = .yes ∧
      allocation check_bc79c915c2e6_48 x = .yes ∧ x.performed check_bc79c915c2e6_48.office check_bc79c915c2e6_48.matter = .no :=
  missing_iff _ _
example : tests check_bc79c915c2e6_48 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第四条（节选）　县级以上人民政府教育、人力资源社会保障、文化和旅游、市场监督管理等有关部门按照各自职责，负责工艺美术保护和发展有关工作。
职责分工事项
-/
def check_b2616f76cfd7_4 : Rule := ⟨.allocated, "县级以上人民政府教育、人力资源社会保障、文化和旅游、市场监督管理等有关部门", "负责工艺美术保护和发展有关工作"⟩
theorem rule_b2616f76cfd7_4 (x : Record) :
    assess check_b2616f76cfd7_4 x = .missing ↔
      x.inScope check_b2616f76cfd7_4.office check_b2616f76cfd7_4.matter = .yes ∧
      allocation check_b2616f76cfd7_4 x = .yes ∧ x.performed check_b2616f76cfd7_4.office check_b2616f76cfd7_4.matter = .no :=
  missing_iff _ _
example : tests check_b2616f76cfd7_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障部门负责对本行政区域内用人单位的工资支付行为进行指导和监督检查。
直接负责事项
-/
def check_f9550d03b971_6 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "对本行政区域内用人单位的工资支付行为进行指导和监督检查"⟩
theorem rule_f9550d03b971_6 (x : Record) :
    assess check_f9550d03b971_6 x = .missing ↔
      x.inScope check_f9550d03b971_6.office check_f9550d03b971_6.matter = .yes ∧
      allocation check_f9550d03b971_6 x = .yes ∧ x.performed check_f9550d03b971_6.office check_f9550d03b971_6.matter = .no :=
  missing_iff _ _
example : tests check_f9550d03b971_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第四条（节选）　县级以上人民政府住房城乡建设、城市管理、自然资源、生态环境、交通运输、农业农村、水利、公安等管理部门和海事管理机构在各自职责范围内做好建筑垃圾管理的相关工作。
职责分工事项
-/
def check_c9fd52e585b6_4 : Rule := ⟨.allocated, "县级以上人民政府住房城乡建设、城市管理、自然资源、生态环境、交通运输、农业农村、水利、公安等管理部门和海事管理机构", "做好建筑垃圾管理的相关工作"⟩
theorem rule_c9fd52e585b6_4 (x : Record) :
    assess check_c9fd52e585b6_4 x = .missing ↔
      x.inScope check_c9fd52e585b6_4.office check_c9fd52e585b6_4.matter = .yes ∧
      allocation check_c9fd52e585b6_4 x = .yes ∧ x.performed check_c9fd52e585b6_4.office check_c9fd52e585b6_4.matter = .no :=
  missing_iff _ _
example : tests check_c9fd52e585b6_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第十九条（节选）　地级以上市人民政府建筑垃圾主管部门和其他有关部门应当按照各自职责，对建筑垃圾跨区域平衡处置工作实施监督管理。
职责分工事项
-/
def check_c9fd52e585b6_19 : Rule := ⟨.allocated, "地级以上市人民政府建筑垃圾主管部门和其他有关部门", "对建筑垃圾跨区域平衡处置工作实施监督管理"⟩
theorem rule_c9fd52e585b6_19 (x : Record) :
    assess check_c9fd52e585b6_19 x = .missing ↔
      x.inScope check_c9fd52e585b6_19.office check_c9fd52e585b6_19.matter = .yes ∧
      allocation check_c9fd52e585b6_19 x = .yes ∧ x.performed check_c9fd52e585b6_19.office check_c9fd52e585b6_19.matter = .no :=
  missing_iff _ _
example : tests check_c9fd52e585b6_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第三条（节选）　县级以上人民政府建设行政主管部门负责本行政区域内建设工程勘察、设计活动的监督管理。
直接负责事项
-/
def check_7dc95508f848_3 : Rule := ⟨.direct, "县级以上人民政府建设行政主管部门", "本行政区域内建设工程勘察、设计活动的监督管理"⟩
theorem rule_7dc95508f848_3 (x : Record) :
    assess check_7dc95508f848_3 x = .missing ↔
      x.inScope check_7dc95508f848_3.office check_7dc95508f848_3.matter = .yes ∧
      allocation check_7dc95508f848_3 x = .yes ∧ x.performed check_7dc95508f848_3.office check_7dc95508f848_3.matter = .no :=
  missing_iff _ _
example : tests check_7dc95508f848_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第三条（节选）　省、市、县建设行政主管部门负责本辖区建设工程项目使用袋装水泥和现场搅拌混凝土的管理工作。
直接负责事项
-/
def check_5213b25b3178_3 : Rule := ⟨.direct, "省、市、县建设行政主管部门", "本辖区建设工程项目使用袋装水泥和现场搅拌混凝土的管理工作"⟩
theorem rule_5213b25b3178_3 (x : Record) :
    assess check_5213b25b3178_3 x = .missing ↔
      x.inScope check_5213b25b3178_3.office check_5213b25b3178_3.matter = .yes ∧
      allocation check_5213b25b3178_3 x = .yes ∧ x.performed check_5213b25b3178_3.office check_5213b25b3178_3.matter = .no :=
  missing_iff _ _
example : tests check_5213b25b3178_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省征收农民集体所有土地各项补偿费管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e2f4e0ce0
原文节选
第三条（节选）　乡级人民政府集体经济管理机构负责指导、监督征地各项补偿费的使用和收益分配。
直接负责事项
-/
def check_62d26dceae56_3 : Rule := ⟨.direct, "乡级人民政府集体经济管理机构", "指导、监督征地各项补偿费的使用和收益分配"⟩
theorem rule_62d26dceae56_3 (x : Record) :
    assess check_62d26dceae56_3 x = .missing ↔
      x.inScope check_62d26dceae56_3.office check_62d26dceae56_3.matter = .yes ∧
      allocation check_62d26dceae56_3 x = .yes ∧ x.performed check_62d26dceae56_3.office check_62d26dceae56_3.matter = .no :=
  missing_iff _ _
example : tests check_62d26dceae56_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责，负责与志愿服务有关的工作。
职责分工事项
-/
def check_2965f1952397_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责与志愿服务有关的工作"⟩
theorem rule_2965f1952397_5 (x : Record) :
    assess check_2965f1952397_5 x = .missing ↔
      x.inScope check_2965f1952397_5.office check_2965f1952397_5.matter = .yes ∧
      allocation check_2965f1952397_5 x = .yes ∧ x.performed check_2965f1952397_5.office check_2965f1952397_5.matter = .no :=
  missing_iff _ _
example : tests check_2965f1952397_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第九条（节选）　县级以上人民政府民政部门负责志愿服务组织标识工作。
直接负责事项
-/
def check_2965f1952397_9 : Rule := ⟨.direct, "县级以上人民政府民政部门", "志愿服务组织标识工作"⟩
theorem rule_2965f1952397_9 (x : Record) :
    assess check_2965f1952397_9 x = .missing ↔
      x.inScope check_2965f1952397_9.office check_2965f1952397_9.matter = .yes ∧
      allocation check_2965f1952397_9 x = .yes ∧ x.performed check_2965f1952397_9.office check_2965f1952397_9.matter = .no :=
  missing_iff _ _
example : tests check_2965f1952397_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四条（节选）　省、地级以上市邮政管理机构负责本行政区域内快递业的监督管理工作。
直接负责事项
-/
def check_cddbaa8c4725_4 : Rule := ⟨.direct, "省、地级以上市邮政管理机构", "本行政区域内快递业的监督管理工作"⟩
theorem rule_cddbaa8c4725_4 (x : Record) :
    assess check_cddbaa8c4725_4 x = .missing ↔
      x.inScope check_cddbaa8c4725_4.office check_cddbaa8c4725_4.matter = .yes ∧
      allocation check_cddbaa8c4725_4 x = .yes ∧ x.performed check_cddbaa8c4725_4.office check_cddbaa8c4725_4.matter = .no :=
  missing_iff _ _
example : tests check_cddbaa8c4725_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第九条（节选）　省人民政府成品油流通主管部门负责编制全省高速公路成品油零售网点发展规划。
直接负责事项
-/
def check_c1cb9277218b_9 : Rule := ⟨.direct, "省人民政府成品油流通主管部门", "编制全省高速公路成品油零售网点发展规划"⟩
theorem rule_c1cb9277218b_9 (x : Record) :
    assess check_c1cb9277218b_9 x = .missing ↔
      x.inScope check_c1cb9277218b_9.office check_c1cb9277218b_9.matter = .yes ∧
      allocation check_c1cb9277218b_9 x = .yes ∧ x.performed check_c1cb9277218b_9.office check_c1cb9277218b_9.matter = .no :=
  missing_iff _ _
example : tests check_c1cb9277218b_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障部门负责本地区技能人才发展的统筹管理、组织推动和服务指导工作。
直接负责事项
-/
def check_eeaad685b987_5 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "本地区技能人才发展的统筹管理、组织推动和服务指导工作"⟩
theorem rule_eeaad685b987_5 (x : Record) :
    assess check_eeaad685b987_5 x = .missing ↔
      x.inScope check_eeaad685b987_5.office check_eeaad685b987_5.matter = .yes ∧
      allocation check_eeaad685b987_5 x = .yes ∧ x.performed check_eeaad685b987_5.office check_eeaad685b987_5.matter = .no :=
  missing_iff _ _
example : tests check_eeaad685b987_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第六条（节选）　各级人民政府发展改革、自然资源、市场监督管理、公安、卫生健康等有关行政管理部门在各自的职责范围内，做好文化设施监督管理工作。
职责分工事项
-/
def check_296539ecca20_6 : Rule := ⟨.allocated, "各级人民政府发展改革、自然资源、市场监督管理、公安、卫生健康等有关行政管理部门", "做好文化设施监督管理工作"⟩
theorem rule_296539ecca20_6 (x : Record) :
    assess check_296539ecca20_6 x = .missing ↔
      x.inScope check_296539ecca20_6.office check_296539ecca20_6.matter = .yes ∧
      allocation check_296539ecca20_6 x = .yes ∧ x.performed check_296539ecca20_6.office check_296539ecca20_6.matter = .no :=
  missing_iff _ _
example : tests check_296539ecca20_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第五条（节选）　县级以上精神文明建设委员会办事机构负责本行政区域内文明行为促进工作的组织协调、督促检查等工作。
直接负责事项
-/
def check_74e9b18dd9da_5 : Rule := ⟨.direct, "县级以上精神文明建设委员会办事机构", "本行政区域内文明行为促进工作的组织协调、督促检查等工作"⟩
theorem rule_74e9b18dd9da_5 (x : Record) :
    assess check_74e9b18dd9da_5 x = .missing ↔
      x.inScope check_74e9b18dd9da_5.office check_74e9b18dd9da_5.matter = .yes ∧
      allocation check_74e9b18dd9da_5 x = .yes ∧ x.performed check_74e9b18dd9da_5.office check_74e9b18dd9da_5.matter = .no :=
  missing_iff _ _
example : tests check_74e9b18dd9da_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第十条（节选）　县级以上人民政府发展改革、民政、财政、人力资源社会保障、自然资源、住房城乡建设、国有资产监督管理、消防救援等有关部门和机构应当在各自职责范围内给予支持、协调和指导。
职责分工事项
-/
def check_dcaef41681b2_10 : Rule := ⟨.allocated, "县级以上人民政府发展改革、民政、财政、人力资源社会保障、自然资源、住房城乡建设、国有资产监督管理、消防救援等有关部门和机构", "给予支持、协调和指导"⟩
theorem rule_dcaef41681b2_10 (x : Record) :
    assess check_dcaef41681b2_10 x = .missing ↔
      x.inScope check_dcaef41681b2_10.office check_dcaef41681b2_10.matter = .yes ∧
      allocation check_dcaef41681b2_10 x = .yes ∧ x.performed check_dcaef41681b2_10.office check_dcaef41681b2_10.matter = .no :=
  missing_iff _ _
example : tests check_dcaef41681b2_10 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第五条（节选）　县级以上人民政府旅游主管部门负责本行政区域内旅游工作的统筹协调、行业指导、旅游推广、公共服务和监督管理；
直接负责事项
-/
def check_42272f657f0e_5 : Rule := ⟨.direct, "县级以上人民政府旅游主管部门", "本行政区域内旅游工作的统筹协调、行业指导、旅游推广、公共服务和监督管理"⟩
theorem rule_42272f657f0e_5 (x : Record) :
    assess check_42272f657f0e_5 x = .missing ↔
      x.inScope check_42272f657f0e_5.office check_42272f657f0e_5.matter = .yes ∧
      allocation check_42272f657f0e_5 x = .yes ∧ x.performed check_42272f657f0e_5.office check_42272f657f0e_5.matter = .no :=
  missing_iff _ _
example : tests check_42272f657f0e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第六条（节选）　民航、铁路、海事、广播电视、农业农村、市场监督管理、生态环境、公安等有关部门按照各自职责，做好有关无线电管理工作。
职责分工事项
-/
def check_ef99b9ac4dbb_6 : Rule := ⟨.allocated, "民航、铁路、海事、广播电视、农业农村、市场监督管理、生态环境、公安等有关部门", "做好有关无线电管理工作"⟩
theorem rule_ef99b9ac4dbb_6 (x : Record) :
    assess check_ef99b9ac4dbb_6 x = .missing ↔
      x.inScope check_ef99b9ac4dbb_6.office check_ef99b9ac4dbb_6.matter = .yes ∧
      allocation check_ef99b9ac4dbb_6 x = .yes ∧ x.performed check_ef99b9ac4dbb_6.office check_ef99b9ac4dbb_6.matter = .no :=
  missing_iff _ _
example : tests check_ef99b9ac4dbb_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016a0a80a76170e7
原文节选
第二十七条（节选）　民航、铁路、海事、广播电视、农业农村、市场监督管理等有关部门在各自职责范围内，做好相应的监督检查工作。
职责分工事项
-/
def check_ef99b9ac4dbb_27 : Rule := ⟨.allocated, "民航、铁路、海事、广播电视、农业农村、市场监督管理等有关部门", "做好相应的监督检查工作"⟩
theorem rule_ef99b9ac4dbb_27 (x : Record) :
    assess check_ef99b9ac4dbb_27 x = .missing ↔
      x.inScope check_ef99b9ac4dbb_27.office check_ef99b9ac4dbb_27.matter = .yes ∧
      allocation check_ef99b9ac4dbb_27 x = .yes ∧ x.performed check_ef99b9ac4dbb_27.office check_ef99b9ac4dbb_27.matter = .no :=
  missing_iff _ _
example : tests check_ef99b9ac4dbb_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第三条（节选）　公安、交通运输、市场监督管理、能源等主管部门根据各自职责，对机动车排气污染防治实施监督管理。
职责分工事项
-/
def check_648788fd1c7e_3 : Rule := ⟨.allocated, "公安、交通运输、市场监督管理、能源等主管部门", "对机动车排气污染防治实施监督管理"⟩
theorem rule_648788fd1c7e_3 (x : Record) :
    assess check_648788fd1c7e_3 x = .missing ↔
      x.inScope check_648788fd1c7e_3.office check_648788fd1c7e_3.matter = .yes ∧
      allocation check_648788fd1c7e_3 x = .yes ∧ x.performed check_648788fd1c7e_3.office check_648788fd1c7e_3.matter = .no :=
  missing_iff _ _
example : tests check_648788fd1c7e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十九条（节选）　省市场监督管理部门负责对机动车排放检验机构的计量认证管理。
直接负责事项
-/
def check_648788fd1c7e_19 : Rule := ⟨.direct, "省市场监督管理部门", "对机动车排放检验机构的计量认证管理"⟩
theorem rule_648788fd1c7e_19 (x : Record) :
    assess check_648788fd1c7e_19 x = .missing ↔
      x.inScope check_648788fd1c7e_19.office check_648788fd1c7e_19.matter = .yes ∧
      allocation check_648788fd1c7e_19 x = .yes ∧ x.performed check_648788fd1c7e_19.office check_648788fd1c7e_19.matter = .no :=
  missing_iff _ _
example : tests check_648788fd1c7e_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fcd760f9b
原文节选
第五条（节选）　县级以上人民政府民政主管部门负责本行政区域内村务公开工作的组织、指导和协调。
直接负责事项
-/
def check_1cfec205f617_5 : Rule := ⟨.direct, "县级以上人民政府民政主管部门", "本行政区域内村务公开工作的组织、指导和协调"⟩
theorem rule_1cfec205f617_5 (x : Record) :
    assess check_1cfec205f617_5 x = .missing ↔
      x.inScope check_1cfec205f617_5.office check_1cfec205f617_5.matter = .yes ∧
      allocation check_1cfec205f617_5 x = .yes ∧ x.performed check_1cfec205f617_5.office check_1cfec205f617_5.matter = .no :=
  missing_iff _ _
example : tests check_1cfec205f617_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四条（节选）　有关部门按照各自职责配合做好林权争议调处工作。
职责分工事项
-/
def check_49b213a3db02_4 : Rule := ⟨.allocated, "有关部门", "配合做好林权争议调处工作"⟩
theorem rule_49b213a3db02_4 (x : Record) :
    assess check_49b213a3db02_4 x = .missing ↔
      x.inScope check_49b213a3db02_4.office check_49b213a3db02_4.matter = .yes ∧
      allocation check_49b213a3db02_4 x = .yes ∧ x.performed check_49b213a3db02_4.office check_49b213a3db02_4.matter = .no :=
  missing_iff _ _
example : tests check_49b213a3db02_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四条（节选）　各级人民政府负责组织领导本行政区域内查处生产、销售假冒伪劣商品违法行为的工作。
直接负责事项
-/
def check_cc1bc7fc310f_4 : Rule := ⟨.direct, "各级人民政府", "组织领导本行政区域内查处生产、销售假冒伪劣商品违法行为的工作"⟩
theorem rule_cc1bc7fc310f_4 (x : Record) :
    assess check_cc1bc7fc310f_4 x = .missing ↔
      x.inScope check_cc1bc7fc310f_4.office check_cc1bc7fc310f_4.matter = .yes ∧
      allocation check_cc1bc7fc310f_4 x = .yes ∧ x.performed check_cc1bc7fc310f_4.office check_cc1bc7fc310f_4.matter = .no :=
  missing_iff _ _
example : tests check_cc1bc7fc310f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第十二条（节选）　省人民政府标准化行政主管部门负责组织制定地方标准。
直接负责事项
-/
def check_847b7b9ab5dc_12 : Rule := ⟨.direct, "省人民政府标准化行政主管部门", "组织制定地方标准"⟩
theorem rule_847b7b9ab5dc_12 (x : Record) :
    assess check_847b7b9ab5dc_12 x = .missing ↔
      x.inScope check_847b7b9ab5dc_12.office check_847b7b9ab5dc_12.matter = .yes ∧
      allocation check_847b7b9ab5dc_12 x = .yes ∧ x.performed check_847b7b9ab5dc_12.office check_847b7b9ab5dc_12.matter = .no :=
  missing_iff _ _
example : tests check_847b7b9ab5dc_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第四条（节选）　发展改革、财政、民政、人力资源社会保障、公安、医疗保障、市场监督管理等部门应当在各自职责范围内，配合做好母婴保健工作。
职责分工事项
-/
def check_fadcd7aa31ed_4 : Rule := ⟨.allocated, "发展改革、财政、民政、人力资源社会保障、公安、医疗保障、市场监督管理等部门", "配合做好母婴保健工作"⟩
theorem rule_fadcd7aa31ed_4 (x : Record) :
    assess check_fadcd7aa31ed_4 x = .missing ↔
      x.inScope check_fadcd7aa31ed_4.office check_fadcd7aa31ed_4.matter = .yes ∧
      allocation check_fadcd7aa31ed_4 x = .yes ∧ x.performed check_fadcd7aa31ed_4.office check_fadcd7aa31ed_4.matter = .no :=
  missing_iff _ _
example : tests check_fadcd7aa31ed_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第五条（节选）　省级核事故应急协调委员会负责组织、协调本行政区域内的核事故预防和应急的管理工作。
直接负责事项
-/
def check_c7da45bb7b2d_5 : Rule := ⟨.direct, "省级核事故应急协调委员会", "组织、协调本行政区域内的核事故预防和应急的管理工作"⟩
theorem rule_c7da45bb7b2d_5 (x : Record) :
    assess check_c7da45bb7b2d_5 x = .missing ↔
      x.inScope check_c7da45bb7b2d_5.office check_c7da45bb7b2d_5.matter = .yes ∧
      allocation check_c7da45bb7b2d_5 x = .yes ∧ x.performed check_c7da45bb7b2d_5.office check_c7da45bb7b2d_5.matter = .no :=
  missing_iff _ _
example : tests check_c7da45bb7b2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、科技、自然资源、生态环境、住房城乡建设、水利、农业农村、文化和旅游等有关部门应当按照各自职责，共同做好气候资源保护和开发利用的相关工作。
职责分工事项
-/
def check_c97c41010556_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、教育、科技、自然资源、生态环境、住房城乡建设、水利、农业农村、文化和旅游等有关部门", "共同做好气候资源保护和开发利用的相关工作"⟩
theorem rule_c97c41010556_5 (x : Record) :
    assess check_c97c41010556_5 x = .missing ↔
      x.inScope check_c97c41010556_5.office check_c97c41010556_5.matter = .yes ∧
      allocation check_c97c41010556_5 x = .yes ∧ x.performed check_c97c41010556_5.office check_c97c41010556_5.matter = .no :=
  missing_iff _ _
example : tests check_c97c41010556_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十五条（节选）　省水文机构负责全省水情信息、水文监测资料的收集、处理与汇编工作。
直接负责事项
-/
def check_a1b48d54ba55_25 : Rule := ⟨.direct, "省水文机构", "全省水情信息、水文监测资料的收集、处理与汇编工作"⟩
theorem rule_a1b48d54ba55_25 (x : Record) :
    assess check_a1b48d54ba55_25 x = .missing ↔
      x.inScope check_a1b48d54ba55_25.office check_a1b48d54ba55_25.matter = .yes ∧
      allocation check_a1b48d54ba55_25 x = .yes ∧ x.performed check_a1b48d54ba55_25.office check_a1b48d54ba55_25.matter = .no :=
  missing_iff _ _
example : tests check_a1b48d54ba55_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第五条（节选）　县级以上人民政府自然资源、生态环境、农业农村、交通运输等主管部门以及海事管理机构按照各自职责，做好河道管理的有关工作。
职责分工事项
-/
def check_0a4d2fb00dff_5 : Rule := ⟨.allocated, "县级以上人民政府自然资源、生态环境、农业农村、交通运输等主管部门以及海事管理机构", "做好河道管理的有关工作"⟩
theorem rule_0a4d2fb00dff_5 (x : Record) :
    assess check_0a4d2fb00dff_5 x = .missing ↔
      x.inScope check_0a4d2fb00dff_5.office check_0a4d2fb00dff_5.matter = .yes ∧
      allocation check_0a4d2fb00dff_5 x = .yes ∧ x.performed check_0a4d2fb00dff_5.office check_0a4d2fb00dff_5.matter = .no :=
  missing_iff _ _
example : tests check_0a4d2fb00dff_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责河道采砂的管理和监督工作。
直接负责事项
-/
def check_bdb86caab565_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "河道采砂的管理和监督工作"⟩
theorem rule_bdb86caab565_5 (x : Record) :
    assess check_bdb86caab565_5 x = .missing ↔
      x.inScope check_bdb86caab565_5.office check_bdb86caab565_5.matter = .yes ∧
      allocation check_bdb86caab565_5 x = .yes ∧ x.performed check_bdb86caab565_5.office check_bdb86caab565_5.matter = .no :=
  missing_iff _ _
example : tests check_bdb86caab565_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第三十三条（节选）　地级以上市、县级人民政府水行政主管部门负责组织安装和管理采砂专用监控设备。
直接负责事项
-/
def check_bdb86caab565_33 : Rule := ⟨.direct, "地级以上市、县级人民政府水行政主管部门", "组织安装和管理采砂专用监控设备"⟩
theorem rule_bdb86caab565_33 (x : Record) :
    assess check_bdb86caab565_33 x = .missing ↔
      x.inScope check_bdb86caab565_33.office check_bdb86caab565_33.matter = .yes ∧
      allocation check_bdb86caab565_33 x = .yes ∧ x.performed check_bdb86caab565_33.office check_bdb86caab565_33.matter = .no :=
  missing_iff _ _
example : tests check_bdb86caab565_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第七条（节选）　公安机关负责流动人口的居住登记、居住变更登记和居住证管理工作。
直接负责事项
-/
def check_a6d1dc385501_7 : Rule := ⟨.direct, "公安机关", "流动人口的居住登记、居住变更登记和居住证管理工作"⟩
theorem rule_a6d1dc385501_7 (x : Record) :
    assess check_a6d1dc385501_7 x = .missing ↔
      x.inScope check_a6d1dc385501_7.office check_a6d1dc385501_7.matter = .yes ∧
      allocation check_a6d1dc385501_7 x = .yes ∧ x.performed check_a6d1dc385501_7.office check_a6d1dc385501_7.matter = .no :=
  missing_iff _ _
example : tests check_a6d1dc385501_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第五条（节选）　省人民政府海洋行政主管部门负责全省海域使用的监督管理。
直接负责事项
-/
def check_fc170a2f30e4_5 : Rule := ⟨.direct, "省人民政府海洋行政主管部门", "全省海域使用的监督管理"⟩
theorem rule_fc170a2f30e4_5 (x : Record) :
    assess check_fc170a2f30e4_5 x = .missing ↔
      x.inScope check_fc170a2f30e4_5.office check_fc170a2f30e4_5.matter = .yes ∧
      allocation check_fc170a2f30e4_5 x = .yes ∧ x.performed check_fc170a2f30e4_5.office check_fc170a2f30e4_5.matter = .no :=
  missing_iff _ _
example : tests check_fc170a2f30e4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三条（节选）　县级以上人民政府渔业主管部门负责本行政区域内渔港和渔业船舶的管理工作。
直接负责事项
-/
def check_1f04223f90c3_3 : Rule := ⟨.direct, "县级以上人民政府渔业主管部门", "本行政区域内渔港和渔业船舶的管理工作"⟩
theorem rule_1f04223f90c3_3 (x : Record) :
    assess check_1f04223f90c3_3 x = .missing ↔
      x.inScope check_1f04223f90c3_3.office check_1f04223f90c3_3.matter = .yes ∧
      allocation check_1f04223f90c3_3 x = .yes ∧ x.performed check_1f04223f90c3_3.office check_1f04223f90c3_3.matter = .no :=
  missing_iff _ _
example : tests check_1f04223f90c3_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四条（节选）　县级以上人民政府负责港口行政管理的部门具体实施对港口的行政管理。
直接负责事项
-/
def check_5cb5fa1f73a2_4 : Rule := ⟨.direct, "县级以上人民政府", "港口行政管理的部门具体实施对港口的行政管理"⟩
theorem rule_5cb5fa1f73a2_4 (x : Record) :
    assess check_5cb5fa1f73a2_4 x = .missing ↔
      x.inScope check_5cb5fa1f73a2_4.office check_5cb5fa1f73a2_4.matter = .yes ∧
      allocation check_5cb5fa1f73a2_4 x = .yes ∧ x.performed check_5cb5fa1f73a2_4.office check_5cb5fa1f73a2_4.matter = .no :=
  missing_iff _ _
example : tests check_5cb5fa1f73a2_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第五条（节选）　水行政主管部门负责湖泊湿地、河流湿地、水库湿地的保护工作；
直接负责事项
-/
def check_282842e0aa2d_5 : Rule := ⟨.direct, "水行政主管部门", "湖泊湿地、河流湿地、水库湿地的保护工作"⟩
theorem rule_282842e0aa2d_5 (x : Record) :
    assess check_282842e0aa2d_5 x = .missing ↔
      x.inScope check_282842e0aa2d_5.office check_282842e0aa2d_5.matter = .yes ∧
      allocation check_282842e0aa2d_5 x = .yes ∧ x.performed check_282842e0aa2d_5.office check_282842e0aa2d_5.matter = .no :=
  missing_iff _ _
example : tests check_282842e0aa2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第十二条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内湿地确权登记工作。
直接负责事项
-/
def check_282842e0aa2d_12 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内湿地确权登记工作"⟩
theorem rule_282842e0aa2d_12 (x : Record) :
    assess check_282842e0aa2d_12 x = .missing ↔
      x.inScope check_282842e0aa2d_12.office check_282842e0aa2d_12.matter = .yes ∧
      allocation check_282842e0aa2d_12 x = .yes ∧ x.performed check_282842e0aa2d_12.office check_282842e0aa2d_12.matter = .no :=
  missing_iff _ _
example : tests check_282842e0aa2d_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第五条（节选）　省人民政府住房城乡建设管理部门负责全省的燃气管理工作。
直接负责事项
-/
def check_73217265eb57_5 : Rule := ⟨.direct, "省人民政府住房城乡建设管理部门", "全省的燃气管理工作"⟩
theorem rule_73217265eb57_5 (x : Record) :
    assess check_73217265eb57_5 x = .missing ↔
      x.inScope check_73217265eb57_5.office check_73217265eb57_5.matter = .yes ∧
      allocation check_73217265eb57_5 x = .yes ∧ x.performed check_73217265eb57_5.office check_73217265eb57_5.matter = .no :=
  missing_iff _ _
example : tests check_73217265eb57_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第四条（节选）　省人民政府住房城乡建设主管部门负责全省物业管理活动的监督管理工作。
直接负责事项
-/
def check_ed8512bba398_4 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省物业管理活动的监督管理工作"⟩
theorem rule_ed8512bba398_4 (x : Record) :
    assess check_ed8512bba398_4 x = .missing ↔
      x.inScope check_ed8512bba398_4.office check_ed8512bba398_4.matter = .yes ∧
      allocation check_ed8512bba398_4 x = .yes ∧ x.performed check_ed8512bba398_4.office check_ed8512bba398_4.matter = .no :=
  missing_iff _ _
example : tests check_ed8512bba398_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a210958ccf05c0
原文节选
第三条（节选）　县级以上人民政府有关部门在各自职责范围内依法对自然资源保护和污染防治等生态环境保护工作实施监督管理。
职责分工事项
-/
def check_64dad8361302_3 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "依法对自然资源保护和污染防治等生态环境保护工作实施监督管理"⟩
theorem rule_64dad8361302_3 (x : Record) :
    assess check_64dad8361302_3 x = .missing ↔
      x.inScope check_64dad8361302_3.office check_64dad8361302_3.matter = .yes ∧
      allocation check_64dad8361302_3 x = .yes ∧ x.performed check_64dad8361302_3.office check_64dad8361302_3.matter = .no :=
  missing_iff _ _
example : tests check_64dad8361302_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第六条（节选）　各级人民政府卫生行政部门负责加碘食盐（以下简称碘盐）的卫生监督管理工作。
直接负责事项
-/
def check_c7a0b5ac66f3_6 : Rule := ⟨.direct, "各级人民政府卫生行政部门", "加碘食盐（以下简称碘盐）的卫生监督管理工作"⟩
theorem rule_c7a0b5ac66f3_6 (x : Record) :
    assess check_c7a0b5ac66f3_6 x = .missing ↔
      x.inScope check_c7a0b5ac66f3_6.office check_c7a0b5ac66f3_6.matter = .yes ∧
      allocation check_c7a0b5ac66f3_6 x = .yes ∧ x.performed check_c7a0b5ac66f3_6.office check_c7a0b5ac66f3_6.matter = .no :=
  missing_iff _ _
example : tests check_c7a0b5ac66f3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四条（节选）　县级以上人民政府市场监管部门负责专利、商标、地理标志产品和商业秘密的行政保护工作。
直接负责事项
-/
def check_8e1f04055e97_4 : Rule := ⟨.direct, "县级以上人民政府市场监管部门", "专利、商标、地理标志产品和商业秘密的行政保护工作"⟩
theorem rule_8e1f04055e97_4 (x : Record) :
    assess check_8e1f04055e97_4 x = .missing ↔
      x.inScope check_8e1f04055e97_4.office check_8e1f04055e97_4.matter = .yes ∧
      allocation check_8e1f04055e97_4 x = .yes ∧ x.performed check_8e1f04055e97_4.office check_8e1f04055e97_4.matter = .no :=
  missing_iff _ _
example : tests check_8e1f04055e97_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第八条（节选）　县级以上人民政府财政部门、审计机关和社会保险费征收机构在各自的职责范围内负责有关的社会保险基金监督工作。
职责分工事项
-/
def check_1f31acfacfe0_8 : Rule := ⟨.allocated, "县级以上人民政府财政部门、审计机关和社会保险费征收机构", "负责有关的社会保险基金监督工作"⟩
theorem rule_1f31acfacfe0_8 (x : Record) :
    assess check_1f31acfacfe0_8 x = .missing ↔
      x.inScope check_1f31acfacfe0_8.office check_1f31acfacfe0_8.matter = .yes ∧
      allocation check_1f31acfacfe0_8 x = .yes ∧ x.performed check_1f31acfacfe0_8.office check_1f31acfacfe0_8.matter = .no :=
  missing_iff _ _
example : tests check_1f31acfacfe0_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十条（节选）　各级人民政府教育部门负责本行政区域教育救助的组织和实施。
直接负责事项
-/
def check_8df9b92c80c1_40 : Rule := ⟨.direct, "各级人民政府教育部门", "本行政区域教育救助的组织和实施"⟩
theorem rule_8df9b92c80c1_40 (x : Record) :
    assess check_8df9b92c80c1_40 x = .missing ↔
      x.inScope check_8df9b92c80c1_40.office check_8df9b92c80c1_40.matter = .yes ∧
      allocation check_8df9b92c80c1_40 x = .yes ∧ x.performed check_8df9b92c80c1_40.office check_8df9b92c80c1_40.matter = .no :=
  missing_iff _ _
example : tests check_8df9b92c80c1_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第六条（节选）　省人民政府科技主管部门负责全省科技创新工作的组织管理、统筹协调、服务保障和监督实施。
直接负责事项
-/
def check_85cd4dd0c58e_6 : Rule := ⟨.direct, "省人民政府科技主管部门", "全省科技创新工作的组织管理、统筹协调、服务保障和监督实施"⟩
theorem rule_85cd4dd0c58e_6 (x : Record) :
    assess check_85cd4dd0c58e_6 x = .missing ↔
      x.inScope check_85cd4dd0c58e_6.office check_85cd4dd0c58e_6.matter = .yes ∧
      allocation check_85cd4dd0c58e_6 x = .yes ∧ x.performed check_85cd4dd0c58e_6.office check_85cd4dd0c58e_6.matter = .no :=
  missing_iff _ _
example : tests check_85cd4dd0c58e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第四条（节选）　各级公安机关负责本行政区域内租赁房屋的治安管理工作。
直接负责事项
-/
def check_d6857baa7519_4 : Rule := ⟨.direct, "各级公安机关", "本行政区域内租赁房屋的治安管理工作"⟩
theorem rule_d6857baa7519_4 (x : Record) :
    assess check_d6857baa7519_4 x = .missing ↔
      x.inScope check_d6857baa7519_4.office check_d6857baa7519_4.matter = .yes ∧
      allocation check_d6857baa7519_4 x = .yes ∧ x.performed check_d6857baa7519_4.office check_d6857baa7519_4.matter = .no :=
  missing_iff _ _
example : tests check_d6857baa7519_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第十一条（节选）　各级医疗、疾病预防控制、卫生监督等机构按照各自职责分工，负责突发事件日常监测、报告、预警和应急现场处理。
职责分工事项
-/
def check_e2a7e3873933_11 : Rule := ⟨.allocated, "各级医疗、疾病预防控制、卫生监督等机构", "负责突发事件日常监测、报告、预警和应急现场处理"⟩
theorem rule_e2a7e3873933_11 (x : Record) :
    assess check_e2a7e3873933_11 x = .missing ↔
      x.inScope check_e2a7e3873933_11.office check_e2a7e3873933_11.matter = .yes ∧
      allocation check_e2a7e3873933_11 x = .yes ∧ x.performed check_e2a7e3873933_11.office check_e2a7e3873933_11.matter = .no :=
  missing_iff _ _
example : tests check_e2a7e3873933_11 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第四条（节选）　省和内地九市人民政府药品监督管理部门负责本行政区域内的急需港澳药械监督管理工作。
直接负责事项
-/
def check_8311c39bb2bf_4 : Rule := ⟨.direct, "省和内地九市人民政府药品监督管理部门", "本行政区域内的急需港澳药械监督管理工作"⟩
theorem rule_8311c39bb2bf_4 (x : Record) :
    assess check_8311c39bb2bf_4 x = .missing ↔
      x.inScope check_8311c39bb2bf_4.office check_8311c39bb2bf_4.matter = .yes ∧
      allocation check_8311c39bb2bf_4 x = .yes ∧ x.performed check_8311c39bb2bf_4.office check_8311c39bb2bf_4.matter = .no :=
  missing_iff _ _
example : tests check_8311c39bb2bf_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第七条（节选）　省人民政府教育行政部门负责职业教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_dcad5e46f835_7 : Rule := ⟨.direct, "省人民政府教育行政部门", "职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_dcad5e46f835_7 (x : Record) :
    assess check_dcad5e46f835_7 x = .missing ↔
      x.inScope check_dcad5e46f835_7.office check_dcad5e46f835_7.matter = .yes ∧
      allocation check_dcad5e46f835_7 x = .yes ∧ x.performed check_dcad5e46f835_7.office check_dcad5e46f835_7.matter = .no :=
  missing_iff _ _
example : tests check_dcad5e46f835_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三条（节选）　各级航道部门负责本辖区的航道及航道设施的建设、养护和管理。
直接负责事项
-/
def check_07285a1726b2_3 : Rule := ⟨.direct, "各级航道部门", "本辖区的航道及航道设施的建设、养护和管理"⟩
theorem rule_07285a1726b2_3 (x : Record) :
    assess check_07285a1726b2_3 x = .missing ↔
      x.inScope check_07285a1726b2_3.office check_07285a1726b2_3.matter = .yes ∧
      allocation check_07285a1726b2_3 x = .yes ∧ x.performed check_07285a1726b2_3.office check_07285a1726b2_3.matter = .no :=
  missing_iff _ _
example : tests check_07285a1726b2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第七条（节选）　县级以上人民政府主管节能工作的部门负责本行政区域内节能监督管理工作。
直接负责事项
-/
def check_50409fafc431_7 : Rule := ⟨.direct, "县级以上人民政府主管节能工作的部门", "本行政区域内节能监督管理工作"⟩
theorem rule_50409fafc431_7 (x : Record) :
    assess check_50409fafc431_7 x = .missing ↔
      x.inScope check_50409fafc431_7.office check_50409fafc431_7.matter = .yes ∧
      allocation check_50409fafc431_7 x = .yes ∧ x.performed check_50409fafc431_7.office check_50409fafc431_7.matter = .no :=
  missing_iff _ _
example : tests check_50409fafc431_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第七条（节选）　其他有关部门在各自职责范围内依法对行业协会进行相关业务指导。
职责分工事项
-/
def check_1ed78d4841c5_7 : Rule := ⟨.allocated, "其他有关部门", "依法对行业协会进行相关业务指导"⟩
theorem rule_1ed78d4841c5_7 (x : Record) :
    assess check_1ed78d4841c5_7 x = .missing ↔
      x.inScope check_1ed78d4841c5_7.office check_1ed78d4841c5_7.matter = .yes ∧
      allocation check_1ed78d4841c5_7 x = .yes ∧ x.performed check_1ed78d4841c5_7.office check_1ed78d4841c5_7.matter = .no :=
  missing_iff _ _
example : tests check_1ed78d4841c5_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四条（节选）　各级人民政府所属部门负责法制工作的机构承担本部门建立行政执法责任制的具体工作。
直接负责事项
-/
def check_42a641fe546f_4 : Rule := ⟨.direct, "各级人民政府所属部门", "法制工作的机构承担本部门建立行政执法责任制的具体工作"⟩
theorem rule_42a641fe546f_4 (x : Record) :
    assess check_42a641fe546f_4 x = .missing ↔
      x.inScope check_42a641fe546f_4.office check_42a641fe546f_4.matter = .yes ∧
      allocation check_42a641fe546f_4 x = .yes ∧ x.performed check_42a641fe546f_4.office check_42a641fe546f_4.matter = .no :=
  missing_iff _ _
example : tests check_42a641fe546f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十五条（节选）　县级以上人民政府负责对所属部门和下级人民政府实施评议考核；
直接负责事项
-/
def check_42a641fe546f_25 : Rule := ⟨.direct, "县级以上人民政府", "对所属部门和下级人民政府实施评议考核"⟩
theorem rule_42a641fe546f_25 (x : Record) :
    assess check_42a641fe546f_25 x = .missing ↔
      x.inScope check_42a641fe546f_25.office check_42a641fe546f_25.matter = .yes ∧
      allocation check_42a641fe546f_25 x = .yes ∧ x.performed check_42a641fe546f_25.office check_42a641fe546f_25.matter = .no :=
  missing_iff _ _
example : tests check_42a641fe546f_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第四条（节选）　教育、民政、司法行政、财政、人力资源社会保障、住房城乡建设、卫生健康、退役军人事务、医疗保障等有关部门按照各自职责，做好见义勇为人员奖励和保障工作。
职责分工事项
-/
def check_7bee37c14c0c_4 : Rule := ⟨.allocated, "教育、民政、司法行政、财政、人力资源社会保障、住房城乡建设、卫生健康、退役军人事务、医疗保障等有关部门", "做好见义勇为人员奖励和保障工作"⟩
theorem rule_7bee37c14c0c_4 (x : Record) :
    assess check_7bee37c14c0c_4 x = .missing ↔
      x.inScope check_7bee37c14c0c_4.office check_7bee37c14c0c_4.matter = .yes ∧
      allocation check_7bee37c14c0c_4 x = .yes ∧ x.performed check_7bee37c14c0c_4.office check_7bee37c14c0c_4.matter = .no :=
  missing_iff _ _
example : tests check_7bee37c14c0c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d06925f5
原文节选
第五条（节选）　县级以上人民政府国家安全机关、保密工作部门、密码管理部门和其他有关部门在各自职责范围内做好计算机信息系统的安全保护工作。
职责分工事项
-/
def check_ff0f08617738_5 : Rule := ⟨.allocated, "县级以上人民政府国家安全机关、保密工作部门、密码管理部门和其他有关部门", "做好计算机信息系统的安全保护工作"⟩
theorem rule_ff0f08617738_5 (x : Record) :
    assess check_ff0f08617738_5 x = .missing ↔
      x.inScope check_ff0f08617738_5.office check_ff0f08617738_5.matter = .yes ∧
      allocation check_ff0f08617738_5 x = .yes ∧ x.performed check_ff0f08617738_5.office check_ff0f08617738_5.matter = .no :=
  missing_iff _ _
example : tests check_ff0f08617738_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_9798e26ad56c_3 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_9798e26ad56c_3 (x : Record) :
    assess check_9798e26ad56c_3 x = .missing ↔
      x.inScope check_9798e26ad56c_3.office check_9798e26ad56c_3.matter = .yes ∧
      allocation check_9798e26ad56c_3 x = .yes ∧ x.performed check_9798e26ad56c_3.office check_9798e26ad56c_3.matter = .no :=
  missing_iff _ _
example : tests check_9798e26ad56c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门负责本行政区域的道路运输管理工作。
直接负责事项
-/
def check_853061e5b1f4_4 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域的道路运输管理工作"⟩
theorem rule_853061e5b1f4_4 (x : Record) :
    assess check_853061e5b1f4_4 x = .missing ↔
      x.inScope check_853061e5b1f4_4.office check_853061e5b1f4_4.matter = .yes ∧
      allocation check_853061e5b1f4_4 x = .yes ∧ x.performed check_853061e5b1f4_4.office check_853061e5b1f4_4.matter = .no :=
  missing_iff _ _
example : tests check_853061e5b1f4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第六条（节选）　县级以上人民政府文化和旅游主管部门负责本行政区域内革命遗址保护工作的组织实施和指导监督。
直接负责事项
-/
def check_7bb08f1a1c01_6 : Rule := ⟨.direct, "县级以上人民政府文化和旅游主管部门", "本行政区域内革命遗址保护工作的组织实施和指导监督"⟩
theorem rule_7bb08f1a1c01_6 (x : Record) :
    assess check_7bb08f1a1c01_6 x = .missing ↔
      x.inScope check_7bb08f1a1c01_6.office check_7bb08f1a1c01_6.matter = .yes ∧
      allocation check_7bb08f1a1c01_6 x = .yes ∧ x.performed check_7bb08f1a1c01_6.office check_7bb08f1a1c01_6.matter = .no :=
  missing_iff _ _
example : tests check_7bb08f1a1c01_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813004ac1df5
原文节选
第五条（节选）　县级以上人民政府食品安全监督管理部门负责本行政区域内食品生产经营活动的监督管理。
直接负责事项
-/
def check_963e732d8d37_5 : Rule := ⟨.direct, "县级以上人民政府食品安全监督管理部门", "本行政区域内食品生产经营活动的监督管理"⟩
theorem rule_963e732d8d37_5 (x : Record) :
    assess check_963e732d8d37_5 x = .missing ↔
      x.inScope check_963e732d8d37_5.office check_963e732d8d37_5.matter = .yes ∧
      allocation check_963e732d8d37_5 x = .yes ∧ x.performed check_963e732d8d37_5.office check_963e732d8d37_5.matter = .no :=
  missing_iff _ _
example : tests check_963e732d8d37_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省高危险性体育项目经营活动管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766083f7017676
原文节选
第三条（节选）　县级以上人民政府体育主管部门负责本行政区域内高危险性体育项目经营活动的监督管理工作。
直接负责事项
-/
def check_85a933f48918_3 : Rule := ⟨.direct, "县级以上人民政府体育主管部门", "本行政区域内高危险性体育项目经营活动的监督管理工作"⟩
theorem rule_85a933f48918_3 (x : Record) :
    assess check_85a933f48918_3 x = .missing ↔
      x.inScope check_85a933f48918_3.office check_85a933f48918_3.matter = .yes ∧
      allocation check_85a933f48918_3 x = .yes ∧ x.performed check_85a933f48918_3.office check_85a933f48918_3.matter = .no :=
  missing_iff _ _
example : tests check_85a933f48918_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第四条（节选）　县级以上人民政府教育、人力资源和社会保障主管部门按照各自职责，负责学生实习工作的指导、协调和监督管理。
职责分工事项
-/
def check_ba9d2c273243_4 : Rule := ⟨.allocated, "县级以上人民政府教育、人力资源和社会保障主管部门", "负责学生实习工作的指导、协调和监督管理"⟩
theorem rule_ba9d2c273243_4 (x : Record) :
    assess check_ba9d2c273243_4 x = .missing ↔
      x.inScope check_ba9d2c273243_4.office check_ba9d2c273243_4.matter = .yes ∧
      allocation check_ba9d2c273243_4 x = .yes ∧ x.performed check_ba9d2c273243_4.office check_ba9d2c273243_4.matter = .no :=
  missing_iff _ _
example : tests check_ba9d2c273243_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
