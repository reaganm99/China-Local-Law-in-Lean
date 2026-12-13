import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第三十九条（节选）　经公证的民事法律行为、有法律意义的事实和文书，应当作为认定事实的根据，但有相反证据足以推翻该项公证的除外。
义务事项明示除外核对
-/
def check_250f28f7f8c9_39 : Rule :=
  ⟨"经公证的民事法律行为、有法律意义的事实和文书，", .duty, "作为认定事实的根据", "有相反证据足以推翻该项公证的"⟩
theorem rule_250f28f7f8c9_39 (e : Evidence) :
    (review check_250f28f7f8c9_39 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_250f28f7f8c9_39.exception = .yes) ∧
    (review check_250f28f7f8c9_39 e = ordinary check_250f28f7f8c9_39.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_250f28f7f8c9_39.exception = .no ∧ e.happened check_250f28f7f8c9_39.action = .yes) :=
  ⟨exception_iff check_250f28f7f8c9_39 e, main_iff check_250f28f7f8c9_39 e⟩
example : tests check_250f28f7f8c9_39 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十三条（节选）　除公路防护、养护需要外，禁止在公路建筑控制区内修建永久性建筑物和构筑物；
禁止事项明示除外核对
-/
def check_7a7bb120f123_43 : Rule :=
  ⟨"", .ban, "在公路建筑控制区内修建永久性建筑物和构筑物", "公路防护、养护需要"⟩
theorem rule_7a7bb120f123_43 (e : Evidence) :
    (review check_7a7bb120f123_43 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7a7bb120f123_43.exception = .yes) ∧
    (review check_7a7bb120f123_43 e = ordinary check_7a7bb120f123_43.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7a7bb120f123_43.exception = .no ∧ e.happened check_7a7bb120f123_43.action = .yes) :=
  ⟨exception_iff check_7a7bb120f123_43 e, main_iff check_7a7bb120f123_43 e⟩
example : tests check_7a7bb120f123_43 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第二十三条（节选）　除工程特殊要求外，不得指定生产厂、供应商。
禁止事项明示除外核对
-/
def check_67bb7440d11e_23 : Rule :=
  ⟨"", .ban, "指定生产厂、供应商", "工程特殊要求"⟩
theorem rule_67bb7440d11e_23 (e : Evidence) :
    (review check_67bb7440d11e_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_67bb7440d11e_23.exception = .yes) ∧
    (review check_67bb7440d11e_23 e = ordinary check_67bb7440d11e_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_67bb7440d11e_23.exception = .no ∧ e.happened check_67bb7440d11e_23.action = .yes) :=
  ⟨exception_iff check_67bb7440d11e_23 e, main_iff check_67bb7440d11e_23 e⟩
example : tests check_67bb7440d11e_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十二条（节选）　除公路防护、养护需要外，禁止在农村公路建筑控制区内新建、扩建永久性建筑物和地面构筑物。
禁止事项明示除外核对
-/
def check_2bc483dbde76_22 : Rule :=
  ⟨"", .ban, "在农村公路建筑控制区内新建、扩建永久性建筑物和地面构筑物", "公路防护、养护需要"⟩
theorem rule_2bc483dbde76_22 (e : Evidence) :
    (review check_2bc483dbde76_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2bc483dbde76_22.exception = .yes) ∧
    (review check_2bc483dbde76_22 e = ordinary check_2bc483dbde76_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2bc483dbde76_22.exception = .no ∧ e.happened check_2bc483dbde76_22.action = .yes) :=
  ⟨exception_iff check_2bc483dbde76_22 e, main_iff check_2bc483dbde76_22 e⟩
example : tests check_2bc483dbde76_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十条（节选）　在历史文化名镇、名村以及历史文化街区、历史地段核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_cb72b751a051_30 : Rule :=
  ⟨"在历史文化名镇、名村以及历史文化街区、历史地段核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_cb72b751a051_30 (e : Evidence) :
    (review check_cb72b751a051_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_cb72b751a051_30.exception = .yes) ∧
    (review check_cb72b751a051_30 e = ordinary check_cb72b751a051_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_cb72b751a051_30.exception = .no ∧ e.happened check_cb72b751a051_30.action = .yes) :=
  ⟨exception_iff check_cb72b751a051_30 e, main_iff check_cb72b751a051_30 e⟩
example : tests check_cb72b751a051_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第十四条（节选）　除法律、行政法规和国家另有规定外，非地方金融组织不得在其名称和经营范围中使用相关地方金融业务字样或者可能造成公众误解的近似字样。
禁止事项明示除外核对
-/
def check_3654ed5b08b4_14 : Rule :=
  ⟨"非地方金融组织", .ban, "在其名称和经营范围中使用相关地方金融业务字样或者可能造成公众误解的近似字样", "法律、行政法规和国家另有规定"⟩
theorem rule_3654ed5b08b4_14 (e : Evidence) :
    (review check_3654ed5b08b4_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_3654ed5b08b4_14.exception = .yes) ∧
    (review check_3654ed5b08b4_14 e = ordinary check_3654ed5b08b4_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_3654ed5b08b4_14.exception = .no ∧ e.happened check_3654ed5b08b4_14.action = .yes) :=
  ⟨exception_iff check_3654ed5b08b4_14 e, main_iff check_3654ed5b08b4_14 e⟩
example : tests check_3654ed5b08b4_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第五条（节选）　举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。《中华人民共和国集会游行示威法》规定不需要申请的除外。
义务事项明示除外核对
-/
def check_2a25dc7ad2b1_5 : Rule :=
  ⟨"举行集会、游行、示威，", .duty, "依法向主管机关提出申请并获得许可", "《中华人民共和国集会游行示威法》规定不需要申请的"⟩
theorem rule_2a25dc7ad2b1_5 (e : Evidence) :
    (review check_2a25dc7ad2b1_5 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_2a25dc7ad2b1_5.exception = .yes) ∧
    (review check_2a25dc7ad2b1_5 e = ordinary check_2a25dc7ad2b1_5.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_2a25dc7ad2b1_5.exception = .no ∧ e.happened check_2a25dc7ad2b1_5.action = .yes) :=
  ⟨exception_iff check_2a25dc7ad2b1_5 e, main_iff check_2a25dc7ad2b1_5 e⟩
example : tests check_2a25dc7ad2b1_5 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十三条（节选）　除涉密项目、紧急抢险救灾项目等特殊项目外，房屋建筑和市政基础设施项目可以实施施工图数字化联合审查。
可选事项明示除外核对
-/
def check_35b941641280_23 : Rule :=
  ⟨"房屋建筑和市政基础设施项目", .option, "实施施工图数字化联合审查", "涉密项目、紧急抢险救灾项目等特殊项目"⟩
theorem rule_35b941641280_23 (e : Evidence) :
    (review check_35b941641280_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_35b941641280_23.exception = .yes) ∧
    (review check_35b941641280_23 e = ordinary check_35b941641280_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_35b941641280_23.exception = .no ∧ e.happened check_35b941641280_23.action = .yes) :=
  ⟨exception_iff check_35b941641280_23 e, main_iff check_35b941641280_23 e⟩
example : tests check_35b941641280_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十三条（节选）　政府设立的研究开发机构、高等院校对其持有的科技成果可以自主决定转让、许可或者作价投资，但涉及国家秘密、国家安全的除外；
可选事项明示除外核对
-/
def check_aa89eb196cb2_33 : Rule :=
  ⟨"政府设立的研究开发机构、高等院校对其持有的科技成果", .option, "自主决定转让、许可或者作价投资", "涉及国家秘密、国家安全的"⟩
theorem rule_aa89eb196cb2_33 (e : Evidence) :
    (review check_aa89eb196cb2_33 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_aa89eb196cb2_33.exception = .yes) ∧
    (review check_aa89eb196cb2_33 e = ordinary check_aa89eb196cb2_33.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_aa89eb196cb2_33.exception = .no ∧ e.happened check_aa89eb196cb2_33.action = .yes) :=
  ⟨exception_iff check_aa89eb196cb2_33 e, main_iff check_aa89eb196cb2_33 e⟩
example : tests check_aa89eb196cb2_33 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第九十五条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当交存专项维修资金。但是一个业主所有且与其他物业不具有共用部位、共用设施设备的除外。
义务事项明示除外核对
-/
def check_98bb4f2a7df6_95 : Rule :=
  ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，", .duty, "交存专项维修资金", "一个业主所有且与其他物业不具有共用部位、共用设施设备的"⟩
theorem rule_98bb4f2a7df6_95 (e : Evidence) :
    (review check_98bb4f2a7df6_95 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_98bb4f2a7df6_95.exception = .yes) ∧
    (review check_98bb4f2a7df6_95 e = ordinary check_98bb4f2a7df6_95.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_98bb4f2a7df6_95.exception = .no ∧ e.happened check_98bb4f2a7df6_95.action = .yes) :=
  ⟨exception_iff check_98bb4f2a7df6_95 e, main_iff check_98bb4f2a7df6_95 e⟩
example : tests check_98bb4f2a7df6_95 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第二十四条（节选）　个人作为统计调查对象提供统计资料的，应当由本人签字。统计调查制度规定不需要签字、加盖公章的除外。
义务事项明示除外核对
-/
def check_b0296096f321_24 : Rule :=
  ⟨"个人作为统计调查对象提供统计资料的，", .duty, "由本人签字", "统计调查制度规定不需要签字、加盖公章的"⟩
theorem rule_b0296096f321_24 (e : Evidence) :
    (review check_b0296096f321_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b0296096f321_24.exception = .yes) ∧
    (review check_b0296096f321_24 e = ordinary check_b0296096f321_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b0296096f321_24.exception = .no ∧ e.happened check_b0296096f321_24.action = .yes) :=
  ⟨exception_iff check_b0296096f321_24 e, main_iff check_b0296096f321_24 e⟩
example : tests check_b0296096f321_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第十六条（节选）　超限运输车辆不得上高速公路行驶。但是，经依法批准运载不可解体物品的超限运输车辆除外。
禁止事项明示除外核对
-/
def check_b7611b55c640_16 : Rule :=
  ⟨"超限运输车辆", .ban, "上高速公路行驶", "经依法批准运载不可解体物品的超限运输车辆"⟩
theorem rule_b7611b55c640_16 (e : Evidence) :
    (review check_b7611b55c640_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b7611b55c640_16.exception = .yes) ∧
    (review check_b7611b55c640_16 e = ordinary check_b7611b55c640_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b7611b55c640_16.exception = .no ∧ e.happened check_b7611b55c640_16.action = .yes) :=
  ⟨exception_iff check_b7611b55c640_16 e, main_iff check_b7611b55c640_16 e⟩
example : tests check_b7611b55c640_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第二十三条（节选）　不交纳车辆通行费的，收费单位可以拒绝通行。但是，国家另有规定的除外。
可选事项明示除外核对
-/
def check_b7611b55c640_23 : Rule :=
  ⟨"不交纳车辆通行费的，收费单位", .option, "拒绝通行", "国家另有规定的"⟩
theorem rule_b7611b55c640_23 (e : Evidence) :
    (review check_b7611b55c640_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_b7611b55c640_23.exception = .yes) ∧
    (review check_b7611b55c640_23 e = ordinary check_b7611b55c640_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_b7611b55c640_23.exception = .no ∧ e.happened check_b7611b55c640_23.action = .yes) :=
  ⟨exception_iff check_b7611b55c640_23 e, main_iff check_b7611b55c640_23 e⟩
example : tests check_b7611b55c640_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
