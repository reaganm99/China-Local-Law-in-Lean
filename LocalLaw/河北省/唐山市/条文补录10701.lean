import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十四条（节选）　在县道、乡道上增设平面交叉道口，应当报经县级人民政府确定的部门批准，按照有关技术要求，设置道路排水设施，保证排水畅通。
主语或事项与履行记录
-/
def check_ac3e881e7463_34 : Rule :=
  ⟨"在县道、乡道上增设平面交叉道口，", .subject, "应当报经县级人民政府确定的部门批准，按照有关技术要求，设置道路排水设施，保证排水畅通"⟩
theorem rule_ac3e881e7463_34 (e : Evidence) :
    review check_ac3e881e7463_34 e = .supports ↔ e.scope check_ac3e881e7463_34.lead = .yes ∧
      e.subject check_ac3e881e7463_34.lead = .yes ∧ frameMatches check_ac3e881e7463_34 e = .yes ∧ e.excepted = .no ∧
      found check_ac3e881e7463_34 e true = true ∧ found check_ac3e881e7463_34 e false = false :=
  support_iff check_ac3e881e7463_34 e
example : tests check_ac3e881e7463_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二条（节选）　在本市行政区域内制定、实施、修改城乡规划，监督检查规划实施，以及在规划区内进行建设活动，应当遵守本条例。
主语或事项与履行记录
-/
def check_67ab0d795a1d_2 : Rule :=
  ⟨"在本市行政区域内制定、实施、修改城乡规划，监督检查规划实施，以及在规划区内进行建设活动，", .subject, "应当遵守本条例"⟩
theorem rule_67ab0d795a1d_2 (e : Evidence) :
    review check_67ab0d795a1d_2 e = .supports ↔ e.scope check_67ab0d795a1d_2.lead = .yes ∧
      e.subject check_67ab0d795a1d_2.lead = .yes ∧ frameMatches check_67ab0d795a1d_2 e = .yes ∧ e.excepted = .no ∧
      found check_67ab0d795a1d_2 e true = true ∧ found check_67ab0d795a1d_2 e false = false :=
  support_iff check_67ab0d795a1d_2 e
example : tests check_67ab0d795a1d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第五十二条（节选）　建设单位和个人在城市、镇规划区内进行工程建设，应当向市、县（市）人民政府城乡规划主管部门或者省人民政府授权的镇人民政府申请办理建设工程规划许可证。
主语或事项与履行记录
-/
def check_67ab0d795a1d_52 : Rule :=
  ⟨"建设单位和个人在城市、镇规划区内进行工程建设，", .subject, "应当向市、县（市）人民政府城乡规划主管部门或者省人民政府授权的镇人民政府申请办理建设工程规划许可证"⟩
theorem rule_67ab0d795a1d_52 (e : Evidence) :
    review check_67ab0d795a1d_52 e = .supports ↔ e.scope check_67ab0d795a1d_52.lead = .yes ∧
      e.subject check_67ab0d795a1d_52.lead = .yes ∧ frameMatches check_67ab0d795a1d_52 e = .yes ∧ e.excepted = .no ∧
      found check_67ab0d795a1d_52 e true = true ∧ found check_67ab0d795a1d_52 e false = false :=
  support_iff check_67ab0d795a1d_52 e
example : tests check_67ab0d795a1d_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十四条（节选）　城市公共供水设施建设、更新改造应当以政府投入为主，所需经费纳入城市建设投资计划和年度财政预算。
主语或事项与履行记录
-/
def check_8f7c494d0a49_14 : Rule :=
  ⟨"城市公共供水设施建设、更新改造", .subject, "应当以政府投入为主，所需经费纳入城市建设投资计划和年度财政预算"⟩
theorem rule_8f7c494d0a49_14 (e : Evidence) :
    review check_8f7c494d0a49_14 e = .supports ↔ e.scope check_8f7c494d0a49_14.lead = .yes ∧
      e.subject check_8f7c494d0a49_14.lead = .yes ∧ frameMatches check_8f7c494d0a49_14 e = .yes ∧ e.excepted = .no ∧
      found check_8f7c494d0a49_14 e true = true ∧ found check_8f7c494d0a49_14 e false = false :=
  support_iff check_8f7c494d0a49_14 e
example : tests check_8f7c494d0a49_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三十一条（节选）　新闻媒体应当积极无偿开展志愿服务的公益性宣传，推广志愿服务理念。
主语或事项与履行记录
-/
def check_871dc37d252a_31 : Rule :=
  ⟨"新闻媒体", .subject, "应当积极无偿开展志愿服务的公益性宣传，推广志愿服务理念"⟩
theorem rule_871dc37d252a_31 (e : Evidence) :
    review check_871dc37d252a_31 e = .supports ↔ e.scope check_871dc37d252a_31.lead = .yes ∧
      e.subject check_871dc37d252a_31.lead = .yes ∧ frameMatches check_871dc37d252a_31 e = .yes ∧ e.excepted = .no ∧
      found check_871dc37d252a_31 e true = true ∧ found check_871dc37d252a_31 e false = false :=
  support_iff check_871dc37d252a_31 e
example : tests check_871dc37d252a_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十六条（节选）　市、县（市、区）人民政府地震工作主管部门应当会同同级人民政府自然资源和规划主管部门，依法划定地震观测环境保护范围，并将其纳入当地国土空间规划。
主语或事项与履行记录
-/
def check_514c960d3cd1_16 : Rule :=
  ⟨"市、县（市、区）人民政府地震工作主管部门", .subject, "应当会同同级人民政府自然资源和规划主管部门，依法划定地震观测环境保护范围，并将其纳入当地国土空间规划"⟩
theorem rule_514c960d3cd1_16 (e : Evidence) :
    review check_514c960d3cd1_16 e = .supports ↔ e.scope check_514c960d3cd1_16.lead = .yes ∧
      e.subject check_514c960d3cd1_16.lead = .yes ∧ frameMatches check_514c960d3cd1_16 e = .yes ∧ e.excepted = .no ∧
      found check_514c960d3cd1_16 e true = true ∧ found check_514c960d3cd1_16 e false = false :=
  support_iff check_514c960d3cd1_16 e
example : tests check_514c960d3cd1_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第九条（节选）　有条件的一级保护区应当实行封闭管理。
主语或事项与履行记录
-/
def check_481b91635ff2_9 : Rule :=
  ⟨"有条件的一级保护区", .subject, "应当实行封闭管理"⟩
theorem rule_481b91635ff2_9 (e : Evidence) :
    review check_481b91635ff2_9 e = .supports ↔ e.scope check_481b91635ff2_9.lead = .yes ∧
      e.subject check_481b91635ff2_9.lead = .yes ∧ frameMatches check_481b91635ff2_9 e = .yes ∧ e.excepted = .no ∧
      found check_481b91635ff2_9 e true = true ∧ found check_481b91635ff2_9 e false = false :=
  support_iff check_481b91635ff2_9 e
example : tests check_481b91635ff2_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
