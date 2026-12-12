import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十二条（节选）　《继续教育证书》按照国家和自治区有关规定，由市人事行政部门统一验印。
两类引用要求核对
-/
def check_5b2e5c24f544_12 : Rule :=
  ⟨"《继续教育证书》", "按照国家和自治区有关规定", .national, (some .regional), "由市人事行政部门统一验印"⟩
theorem rule_5b2e5c24f544_12 (e : Evidence) :
    review check_5b2e5c24f544_12 e = .conforms ↔ aligned check_5b2e5c24f544_12 e :=
  aligned_iff check_5b2e5c24f544_12 e
example : tests check_5b2e5c24f544_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第十七条（节选）　用人单位招聘人员，应当依照法律、法规的规定与被招聘人员签订劳动（聘用）合同，并到相应的劳动和社会保障、人事行政主管部门办理合同鉴证和社会保险手续。
两类引用要求核对
-/
def check_114b03176ccc_17 : Rule :=
  ⟨"用人单位招聘人员，应当", "依照法律、法规的规定", .laws, (some .regulations), "与被招聘人员签订劳动（聘用）合同，并到相应的劳动和社会保障、人事行政主管部门办理合同鉴证和社会保险手续"⟩
theorem rule_114b03176ccc_17 (e : Evidence) :
    review check_114b03176ccc_17 e = .conforms ↔ aligned check_114b03176ccc_17 e :=
  aligned_iff check_114b03176ccc_17 e
example : tests check_114b03176ccc_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第五十一条（节选）　超定额累进加价、高额累进加价及阶梯式计量水价标准按照国家和自治区有关规定执行。
两类引用要求核对
-/
def check_dd076b7da067_51 : Rule :=
  ⟨"超定额累进加价、高额累进加价及阶梯式计量水价标准", "按照国家和自治区有关规定", .national, (some .regional), "执行"⟩
theorem rule_dd076b7da067_51 (e : Evidence) :
    review check_dd076b7da067_51 e = .conforms ↔ aligned check_dd076b7da067_51 e :=
  aligned_iff check_dd076b7da067_51 e
example : tests check_dd076b7da067_51 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第二十八条（节选）　擅自占用城市总体规划确定的商业网点建设用地的，由规划行政主管部门按照有关法律、法规的规定处罚。
两类引用要求核对
-/
def check_16cacf10d39e_28 : Rule :=
  ⟨"擅自占用城市总体规划确定的商业网点建设用地的，由规划行政主管部门", "按照有关法律、法规的规定", .laws, (some .regulations), "处罚"⟩
theorem rule_16cacf10d39e_28 (e : Evidence) :
    review check_16cacf10d39e_28 e = .conforms ↔ aligned check_16cacf10d39e_28 e :=
  aligned_iff check_16cacf10d39e_28 e
example : tests check_16cacf10d39e_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第十七条（节选）　市政设施在保修期内出现工程质量问题，由施工单位及有关责任单位按照有关法律、法规规定承担责任。
两类引用要求核对
-/
def check_2adbdcce9b70_17 : Rule :=
  ⟨"市政设施在保修期内出现工程质量问题，由施工单位及有关责任单位", "按照有关法律、法规规定", .laws, (some .regulations), "承担责任"⟩
theorem rule_2adbdcce9b70_17 (e : Evidence) :
    review check_2adbdcce9b70_17 e = .conforms ↔ aligned check_2adbdcce9b70_17 e :=
  aligned_iff check_2adbdcce9b70_17 e
example : tests check_2adbdcce9b70_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第十六条（节选）　旗县区人民政府水行政主管部门按照国家、自治区相关规定负责审核用水计划建议、下达用水计划、用水计划执行情况监督和考核管理等工作。
两类引用要求核对
-/
def check_58721e56d333_16 : Rule :=
  ⟨"旗县区人民政府水行政主管部门", "按照国家、自治区相关规定", .national, (some .regional), "负责审核用水计划建议、下达用水计划、用水计划执行情况监督和考核管理等工作"⟩
theorem rule_58721e56d333_16 (e : Evidence) :
    review check_58721e56d333_16 e = .conforms ↔ aligned check_58721e56d333_16 e :=
  aligned_iff check_58721e56d333_16 e
example : tests check_58721e56d333_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三十八条（节选）　黄河干流及其它跨盟市河道的管理按照国家、自治区的有关规定执行。
两类引用要求核对
-/
def check_882f73f9d970_38 : Rule :=
  ⟨"黄河干流及其它跨盟市河道的管理", "按照国家、自治区的有关规定", .national, (some .regional), "执行"⟩
theorem rule_882f73f9d970_38 (e : Evidence) :
    review check_882f73f9d970_38 e = .conforms ↔ aligned check_882f73f9d970_38 e :=
  aligned_iff check_882f73f9d970_38 e
example : tests check_882f73f9d970_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第七条（节选）　市人民政府燃气主管部门、发展改革部门根据国家有关规定，在职责范围内协调燃气气源供应，平衡全市用气需求。
单类引用要求核对
-/
def check_7ab5320e6888_7 : Rule :=
  ⟨"市人民政府燃气主管部门、发展改革部门", "根据国家有关规定", .national, none, "在职责范围内协调燃气气源供应，平衡全市用气需求"⟩
theorem rule_7ab5320e6888_7 (e : Evidence) :
    review check_7ab5320e6888_7 e = .conforms ↔ aligned check_7ab5320e6888_7 e :=
  aligned_iff check_7ab5320e6888_7 e
example : tests check_7ab5320e6888_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第三十条（节选）　电梯、避雷、消防、监控系统等设施设备的维修和更新改造费用，超过保修期的，按照国家和自治区的有关规定申请使用房屋专项维修资金。
两类引用要求核对
-/
def check_e2279b50fbf3_30 : Rule :=
  ⟨"电梯、避雷、消防、监控系统等设施设备的维修和更新改造费用，超过保修期的，", "按照国家和自治区的有关规定", .national, (some .regional), "申请使用房屋专项维修资金"⟩
theorem rule_e2279b50fbf3_30 (e : Evidence) :
    review check_e2279b50fbf3_30 e = .conforms ↔ aligned check_e2279b50fbf3_30 e :=
  aligned_iff check_e2279b50fbf3_30 e
example : tests check_e2279b50fbf3_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十五条（节选）　出版科普类读物以及开展科普性有偿服务活动，按照国家和自治区有关规定享受优惠政策。
两类引用要求核对
-/
def check_db1eac3e8e24_25 : Rule :=
  ⟨"出版科普类读物以及开展科普性有偿服务活动，", "按照国家和自治区有关规定", .national, (some .regional), "享受优惠政策"⟩
theorem rule_db1eac3e8e24_25 (e : Evidence) :
    review check_db1eac3e8e24_25 e = .conforms ↔ aligned check_db1eac3e8e24_25 e :=
  aligned_iff check_db1eac3e8e24_25 e
example : tests check_db1eac3e8e24_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十一条（节选）　开发区管委会根据国家有关规定，组建初级、中级专业技术职称评审委员会，负责开发区专业技术职称的评聘管理工作。
单类引用要求核对
-/
def check_5fef78e1f209_21 : Rule :=
  ⟨"开发区管委会", "根据国家有关规定", .national, none, "组建初级、中级专业技术职称评审委员会，负责开发区专业技术职称的评聘管理工作"⟩
theorem rule_5fef78e1f209_21 (e : Evidence) :
    review check_5fef78e1f209_21 e = .conforms ↔ aligned check_5fef78e1f209_21 e :=
  aligned_iff check_5fef78e1f209_21 e
example : tests check_5fef78e1f209_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第十一条（节选）　跨旗县区的饮用水水源保护区的划定，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_bf934df222ff_11 : Rule :=
  ⟨"跨旗县区的饮用水水源保护区的划定，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_bf934df222ff_11 (e : Evidence) :
    review check_bf934df222ff_11 e = .conforms ↔ aligned check_bf934df222ff_11 e :=
  aligned_iff check_bf934df222ff_11 e
example : tests check_bf934df222ff_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
