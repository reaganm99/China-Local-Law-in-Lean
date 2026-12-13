import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十七条（节选）　代表建议、批评和意见的内容以及承办单位的办理答复等信息，应当通过上海人大网向社会公开，但涉及国家秘密、商业秘密、个人隐私等不宜公开的内容除外。
义务分支的明文例外
-/
def check_51bcb0cf8e0a_27 : Rule :=
  ⟨"代表建议、批评和意见的内容以及承办单位的办理答复等信息，应当通过上海人大网向社会公开，但涉及国家秘密、商业秘密、个人隐私等不宜公开的内容除外。", "代表建议、批评和意见的内容以及承办单位的办理答复等信息，应当通过上海人大网向社会公开", "涉及国家秘密、商业秘密、个人隐私等不宜公开的内容", .duty⟩
theorem rule_51bcb0cf8e0a_27 (e : Evidence) :
    (review check_51bcb0cf8e0a_27 e = .setAside ↔ e.generalCase check_51bcb0cf8e0a_27.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_51bcb0cf8e0a_27.exception = .yes) ∧
    (e.generalCase check_51bcb0cf8e0a_27.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_51bcb0cf8e0a_27.exception = .no → review check_51bcb0cf8e0a_27 e = active check_51bcb0cf8e0a_27 e) :=
  ⟨exception_iff check_51bcb0cf8e0a_27 e, ordinary check_51bcb0cf8e0a_27 e⟩
example : tests check_51bcb0cf8e0a_27 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十四条（节选）　代表议案的内容应当通过上海人大网向社会公开，但涉及国家秘密、商业秘密、个人隐私等不宜公开的内容除外。
义务分支的明文例外
-/
def check_8b14ba6289a5_24 : Rule :=
  ⟨"代表议案的内容应当通过上海人大网向社会公开，但涉及国家秘密、商业秘密、个人隐私等不宜公开的内容除外。", "代表议案的内容应当通过上海人大网向社会公开", "涉及国家秘密、商业秘密、个人隐私等不宜公开的内容", .duty⟩
theorem rule_8b14ba6289a5_24 (e : Evidence) :
    (review check_8b14ba6289a5_24 e = .setAside ↔ e.generalCase check_8b14ba6289a5_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8b14ba6289a5_24.exception = .yes) ∧
    (e.generalCase check_8b14ba6289a5_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8b14ba6289a5_24.exception = .no → review check_8b14ba6289a5_24 e = active check_8b14ba6289a5_24 e) :=
  ⟨exception_iff check_8b14ba6289a5_24 e, ordinary check_8b14ba6289a5_24 e⟩
example : tests check_8b14ba6289a5_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十五条（节选）　经营者不得为排挤竞争对手以低于成本价格倾销商品，销售鲜活、呆滞、季节性商品或者因清偿债务、转产、歇业降价销售的除外。
禁止分支的明文例外
-/
def check_af5ba4684db7_25 : Rule :=
  ⟨"经营者不得为排挤竞争对手以低于成本价格倾销商品，销售鲜活、呆滞、季节性商品或者因清偿债务、转产、歇业降价销售的除外。", "经营者不得为排挤竞争对手以低于成本价格倾销商品", "销售鲜活、呆滞、季节性商品或者因清偿债务、转产、歇业降价销售的", .ban⟩
theorem rule_af5ba4684db7_25 (e : Evidence) :
    (review check_af5ba4684db7_25 e = .setAside ↔ e.generalCase check_af5ba4684db7_25.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_af5ba4684db7_25.exception = .yes) ∧
    (e.generalCase check_af5ba4684db7_25.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_af5ba4684db7_25.exception = .no → review check_af5ba4684db7_25 e = active check_af5ba4684db7_25 e) :=
  ⟨exception_iff check_af5ba4684db7_25 e, ordinary check_af5ba4684db7_25 e⟩
example : tests check_af5ba4684db7_25 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文节选
第三条（节选）　除客运出租汽车外，禁止对其他汽车喷涂客运出租汽车专用车身颜色、安装客运出租汽车专用营运标识和设施。
禁止分支的明文例外
-/
def check_eed2b0ea80db_3 : Rule :=
  ⟨"除客运出租汽车外，禁止对其他汽车喷涂客运出租汽车专用车身颜色、安装客运出租汽车专用营运标识和设施。", "禁止对其他汽车喷涂客运出租汽车专用车身颜色、安装客运出租汽车专用营运标识和设施", "客运出租汽车", .ban⟩
theorem rule_eed2b0ea80db_3 (e : Evidence) :
    (review check_eed2b0ea80db_3 e = .setAside ↔ e.generalCase check_eed2b0ea80db_3.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_eed2b0ea80db_3.exception = .yes) ∧
    (e.generalCase check_eed2b0ea80db_3.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_eed2b0ea80db_3.exception = .no → review check_eed2b0ea80db_3 e = active check_eed2b0ea80db_3 e) :=
  ⟨exception_iff check_eed2b0ea80db_3 e, ordinary check_eed2b0ea80db_3 e⟩
example : tests check_eed2b0ea80db_3 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十四条（节选）　采集市场信用信息，涉及个人信息的，应当经信息主体本人同意，但是依照法律、行政法规规定公开的信息除外。
义务分支的明文例外
-/
def check_a75a1106ebe2_14 : Rule :=
  ⟨"采集市场信用信息，涉及个人信息的，应当经信息主体本人同意，但是依照法律、行政法规规定公开的信息除外。", "采集市场信用信息，涉及个人信息的，应当经信息主体本人同意", "依照法律、行政法规规定公开的信息", .duty⟩
theorem rule_a75a1106ebe2_14 (e : Evidence) :
    (review check_a75a1106ebe2_14 e = .setAside ↔ e.generalCase check_a75a1106ebe2_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a75a1106ebe2_14.exception = .yes) ∧
    (e.generalCase check_a75a1106ebe2_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a75a1106ebe2_14.exception = .no → review check_a75a1106ebe2_14 e = active check_a75a1106ebe2_14 e) :=
  ⟨exception_iff check_a75a1106ebe2_14 e, ordinary check_a75a1106ebe2_14 e⟩
example : tests check_a75a1106ebe2_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十二条（节选）　市和区人民政府统计机构应当通过政府网站等渠道，公布地方统计调查项目名称、制定单位、有效期限、批准文号等信息，但涉及国家秘密的除外。
义务分支的明文例外
-/
def check_09241ef1afe9_22 : Rule :=
  ⟨"市和区人民政府统计机构应当通过政府网站等渠道，公布地方统计调查项目名称、制定单位、有效期限、批准文号等信息，但涉及国家秘密的除外。", "市和区人民政府统计机构应当通过政府网站等渠道，公布地方统计调查项目名称、制定单位、有效期限、批准文号等信息", "涉及国家秘密的", .duty⟩
theorem rule_09241ef1afe9_22 (e : Evidence) :
    (review check_09241ef1afe9_22 e = .setAside ↔ e.generalCase check_09241ef1afe9_22.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_09241ef1afe9_22.exception = .yes) ∧
    (e.generalCase check_09241ef1afe9_22.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_09241ef1afe9_22.exception = .no → review check_09241ef1afe9_22 e = active check_09241ef1afe9_22 e) :=
  ⟨exception_iff check_09241ef1afe9_22 e, ordinary check_09241ef1afe9_22 e⟩
example : tests check_09241ef1afe9_22 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
