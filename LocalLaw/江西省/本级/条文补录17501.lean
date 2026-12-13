import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第三十八条（节选）　省、设区的市人民政府应当将中医药科学研究和技术开发纳入科技发展规划，采取下列措施提升中医药科技创新能力：（一）建立和完善中医药科技创新体系、评价体系和管理体制；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6d8b49744c72_38 : Rule :=
  ⟨"省、设区的市人民政府应当将中医药科学研究和技术开发纳入科技发展规划，采取下列措施提升中医药科技创新能力", .duty, ["建立和完善中医药科技创新体系、评价体系和管理体制"]⟩
theorem rule_6d8b49744c72_38 (e : Evidence) :
    review check_6d8b49744c72_38 1 e = positive check_6d8b49744c72_38.mode ↔
    e.scope check_6d8b49744c72_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6d8b49744c72_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6d8b49744c72_38 1 e
set_option maxRecDepth 4096 in
example : tests check_6d8b49744c72_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6d8b49744c72_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第六十条（节选）　违反本条例的规定，各级人民政府、有关部门有下列情形之一的，由上级人民政府或者上级人民政府有关部门给予通报批评，责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未确定本行政区域内每所公办学校接收学生的区域范围和人数并向社会公布的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2df52d3c7884_60 : Rule :=
  ⟨"违反本条例的规定，各级人民政府、有关部门有下列情形之一的，由上级人民政府或者上级人民政府有关部门给予通报批评，责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未确定本行政区域内每所公办学校接收学生的区域范围和人数并向社会公布的"]⟩
theorem rule_2df52d3c7884_60 (e : Evidence) :
    review check_2df52d3c7884_60 1 e = positive check_2df52d3c7884_60.mode ↔
    e.scope check_2df52d3c7884_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2df52d3c7884_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2df52d3c7884_60 1 e
set_option maxRecDepth 4096 in
example : tests check_2df52d3c7884_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2df52d3c7884_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十六条（节选）　工资集体协商一般包括以下内容：（一）工资集体合同的期限；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_835ef11d152a_16 : Rule :=
  ⟨"工资集体协商一般包括以下内容", .includeItem, ["工资集体合同的期限"]⟩
theorem rule_835ef11d152a_16 (e : Evidence) :
    review check_835ef11d152a_16 1 e = positive check_835ef11d152a_16.mode ↔
    e.scope check_835ef11d152a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_835ef11d152a_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_835ef11d152a_16 1 e
set_option maxRecDepth 4096 in
example : tests check_835ef11d152a_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_835ef11d152a_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第三十一条（节选）　县级以上人民政府企业负担监督主管部门和财政、发展改革、市场监督管理、审计等部门及其工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）包庇或者纵容违法增加企业负担行为的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9c6fca3bdf23_31 : Rule :=
  ⟨"县级以上人民政府企业负担监督主管部门和财政、发展改革、市场监督管理、审计等部门及其工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["包庇或者纵容违法增加企业负担行为的"]⟩
theorem rule_9c6fca3bdf23_31 (e : Evidence) :
    review check_9c6fca3bdf23_31 1 e = positive check_9c6fca3bdf23_31.mode ↔
    e.scope check_9c6fca3bdf23_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c6fca3bdf23_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9c6fca3bdf23_31 1 e
set_option maxRecDepth 4096 in
example : tests check_9c6fca3bdf23_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9c6fca3bdf23_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十七条（节选）　县级以上人民政府农业农村主管部门，依法负责本行政区域内的下列农业机械安全监督管理工作：（一）拖拉机、联合收割机的登记、核发牌证和安全技术检验；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_da1a1e9ed21e_37 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门，依法负责本行政区域内的下列农业机械安全监督管理工作", .includeItem, ["拖拉机、联合收割机的登记、核发牌证和安全技术检验"]⟩
theorem rule_da1a1e9ed21e_37 (e : Evidence) :
    review check_da1a1e9ed21e_37 1 e = positive check_da1a1e9ed21e_37.mode ↔
    e.scope check_da1a1e9ed21e_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_da1a1e9ed21e_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_da1a1e9ed21e_37 1 e
set_option maxRecDepth 4096 in
example : tests check_da1a1e9ed21e_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_da1a1e9ed21e_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十七条（节选）　医务人员违反本条例第十八条规定，有下列行为之一的，由县级以上人民政府卫生健康主管部门依照《中华人民共和国执业医师法》《中华人民共和国药品管理法》和国务院《护士条例》等有关法律、法规予以处罚；构成犯罪的，依法追究刑事责任：（一）违反诊疗规范、常规，实施不必要的检查的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6bc161365c4e_57 : Rule :=
  ⟨"医务人员违反本条例第十八条规定，有下列行为之一的，由县级以上人民政府卫生健康主管部门依照《中华人民共和国执业医师法》《中华人民共和国药品管理法》和国务院《护士条例》等有关法律、法规予以处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["违反诊疗规范、常规，实施不必要的检查的"]⟩
theorem rule_6bc161365c4e_57 (e : Evidence) :
    review check_6bc161365c4e_57 1 e = positive check_6bc161365c4e_57.mode ↔
    e.scope check_6bc161365c4e_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6bc161365c4e_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6bc161365c4e_57 1 e
set_option maxRecDepth 4096 in
example : tests check_6bc161365c4e_57 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6bc161365c4e_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第十九条（节选）　鉴定人在执业活动中享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f31bf9506cb9_19 : Rule :=
  ⟨"鉴定人在执业活动中享有下列权利", .right, ["了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等"]⟩
theorem rule_f31bf9506cb9_19 (e : Evidence) :
    review check_f31bf9506cb9_19 1 e = positive check_f31bf9506cb9_19.mode ↔
    e.scope check_f31bf9506cb9_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f31bf9506cb9_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f31bf9506cb9_19 1 e
set_option maxRecDepth 4096 in
example : tests check_f31bf9506cb9_19 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f31bf9506cb9_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十二条（节选）　下列人员分别由执行机关或者其居住地的选区进行选民登记：(一)被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a29e12877af3_22 : Rule :=
  ⟨"下列人员分别由执行机关或者其居住地的选区进行选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_a29e12877af3_22 (e : Evidence) :
    review check_a29e12877af3_22 1 e = positive check_a29e12877af3_22.mode ↔
    e.scope check_a29e12877af3_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a29e12877af3_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a29e12877af3_22 1 e
set_option maxRecDepth 4096 in
example : tests check_a29e12877af3_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a29e12877af3_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十四条（节选）　学校应当建立健全下列安全管理制度：（一）建立以校长为第一责任人的学生安全管理责任制，明确专门机构或者人员具体负责安全管理工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16bc05201aec_14 : Rule :=
  ⟨"学校应当建立健全下列安全管理制度", .duty, ["建立以校长为第一责任人的学生安全管理责任制，明确专门机构或者人员具体负责安全管理工作"]⟩
theorem rule_16bc05201aec_14 (e : Evidence) :
    review check_16bc05201aec_14 1 e = positive check_16bc05201aec_14.mode ↔
    e.scope check_16bc05201aec_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16bc05201aec_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16bc05201aec_14 1 e
set_option maxRecDepth 4096 in
example : tests check_16bc05201aec_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16bc05201aec_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第十三条（节选）　生产经营单位应当具备有关法律、行政法规和国家标准或者行业标准规定的下列安全生产条件；不具备安全生产条件的，不得从事生产经营活动：（一）生产经营场所和设施、设备、工艺符合有关安全生产法律、行政法规的规定和有关国家标准或者行业标准的要求；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3dc590c7f321_13 : Rule :=
  ⟨"生产经营单位应当具备有关法律、行政法规和国家标准或者行业标准规定的下列安全生产条件；不具备安全生产条件的，不得从事生产经营活动", .includeItem, ["生产经营场所和设施、设备、工艺符合有关安全生产法律、行政法规的规定和有关国家标准或者行业标准的要求"]⟩
theorem rule_3dc590c7f321_13 (e : Evidence) :
    review check_3dc590c7f321_13 1 e = positive check_3dc590c7f321_13.mode ↔
    e.scope check_3dc590c7f321_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3dc590c7f321_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3dc590c7f321_13 1 e
set_option maxRecDepth 4096 in
example : tests check_3dc590c7f321_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3dc590c7f321_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第五条（节选）　县级以上人民政府应当以国家气象事业为依托，根据当地社会经济发展需要，大力发展下列地方气象事业：（一）建立省、设区的市气象卫星综合应用业务系统和县级气象防灾减灾系统；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9cd050fb1b9_5 : Rule :=
  ⟨"县级以上人民政府应当以国家气象事业为依托，根据当地社会经济发展需要，大力发展下列地方气象事业", .duty, ["建立省、设区的市气象卫星综合应用业务系统和县级气象防灾减灾系统"]⟩
theorem rule_f9cd050fb1b9_5 (e : Evidence) :
    review check_f9cd050fb1b9_5 1 e = positive check_f9cd050fb1b9_5.mode ↔
    e.scope check_f9cd050fb1b9_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9cd050fb1b9_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9cd050fb1b9_5 1 e
set_option maxRecDepth 4096 in
example : tests check_f9cd050fb1b9_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9cd050fb1b9_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十三条（节选）　未经省人民政府批准，在下列场所周边距离十米至三百米内，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_406dceff1c4c_23 : Rule :=
  ⟨"未经省人民政府批准，在下列场所周边距离十米至三百米内，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_406dceff1c4c_23 (e : Evidence) :
    review check_406dceff1c4c_23 1 e = positive check_406dceff1c4c_23.mode ↔
    e.scope check_406dceff1c4c_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_406dceff1c4c_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_406dceff1c4c_23 1 e
set_option maxRecDepth 4096 in
example : tests check_406dceff1c4c_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_406dceff1c4c_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第六条（节选）　平安建设的主要任务是：（一）维护国家政治安全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_27be0a16f300_6 : Rule :=
  ⟨"平安建设的主要任务是", .includeItem, ["维护国家政治安全"]⟩
theorem rule_27be0a16f300_6 (e : Evidence) :
    review check_27be0a16f300_6 1 e = positive check_27be0a16f300_6.mode ↔
    e.scope check_27be0a16f300_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27be0a16f300_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_27be0a16f300_6 1 e
set_option maxRecDepth 4096 in
example : tests check_27be0a16f300_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_27be0a16f300_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第三十五条（节选）　违反本条例规定，有下列情形之一的，依照法律、法规有关规定予以处罚；构成犯罪的，依法追究刑事责任：(一)妨碍征兵工作人员依法执行公务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b1f4b07838ae_35 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，依照法律、法规有关规定予以处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["妨碍征兵工作人员依法执行公务的"]⟩
theorem rule_b1f4b07838ae_35 (e : Evidence) :
    review check_b1f4b07838ae_35 1 e = positive check_b1f4b07838ae_35.mode ↔
    e.scope check_b1f4b07838ae_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1f4b07838ae_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b1f4b07838ae_35 1 e
set_option maxRecDepth 4096 in
example : tests check_b1f4b07838ae_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b1f4b07838ae_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第三十六条（节选）　农业农村部门以及植物保护机构的工作人员有下列行为之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）截留、挪用植物保护专项经费和物资的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_57b3eac4a48f_36 : Rule :=
  ⟨"农业农村部门以及植物保护机构的工作人员有下列行为之一的，由其所在单位或者上级主管机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["截留、挪用植物保护专项经费和物资的"]⟩
theorem rule_57b3eac4a48f_36 (e : Evidence) :
    review check_57b3eac4a48f_36 1 e = positive check_57b3eac4a48f_36.mode ↔
    e.scope check_57b3eac4a48f_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57b3eac4a48f_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_57b3eac4a48f_36 1 e
set_option maxRecDepth 4096 in
example : tests check_57b3eac4a48f_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_57b3eac4a48f_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第五十三条（节选）　武夷山国家公园管理机构应当会同福建省武夷山国家公园管理机构，共同开展下列工作：（一）加强区域内生物资源与环境要素调查、监测与研究工作，推动科研监测平台深度融合，开展共同研究，共享科研成果。
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_48e7f3ed55fa_53 : Rule :=
  ⟨"武夷山国家公园管理机构应当会同福建省武夷山国家公园管理机构，共同开展下列工作", .task, ["加强区域内生物资源与环境要素调查、监测与研究工作，推动科研监测平台深度融合，开展共同研究，共享科研成果"]⟩
theorem rule_48e7f3ed55fa_53 (e : Evidence) :
    review check_48e7f3ed55fa_53 1 e = positive check_48e7f3ed55fa_53.mode ↔
    e.scope check_48e7f3ed55fa_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48e7f3ed55fa_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_48e7f3ed55fa_53 1 e
set_option maxRecDepth 4096 in
example : tests check_48e7f3ed55fa_53 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_48e7f3ed55fa_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第三十三条（节选）　县级以上人民政府可以根据气象灾害应急处置需要，依法组织有关部门和单位采取下列措施：（一）标明危险区域并公告；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_161f3c56700e_33 : Rule :=
  ⟨"县级以上人民政府可以根据气象灾害应急处置需要，依法组织有关部门和单位采取下列措施", .includeItem, ["标明危险区域并公告"]⟩
theorem rule_161f3c56700e_33 (e : Evidence) :
    review check_161f3c56700e_33 1 e = positive check_161f3c56700e_33.mode ↔
    e.scope check_161f3c56700e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_161f3c56700e_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_161f3c56700e_33 1 e
set_option maxRecDepth 4096 in
example : tests check_161f3c56700e_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_161f3c56700e_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十一条（节选）　在河道管理范围内进行下列活动，必须报经河道主管机关批准：（一）采砂、采石、取土、淘金（以下统称采砂）；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_228549236539_31 : Rule :=
  ⟨"在河道管理范围内进行下列活动，必须报经河道主管机关批准", .includeItem, ["采砂、采石、取土、淘金（以下统称采砂）"]⟩
theorem rule_228549236539_31 (e : Evidence) :
    review check_228549236539_31 1 e = positive check_228549236539_31.mode ↔
    e.scope check_228549236539_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_228549236539_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_228549236539_31 1 e
set_option maxRecDepth 4096 in
example : tests check_228549236539_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_228549236539_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十三条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）贯彻实施消防法律、法规、规章，编制消防规划并组织实施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af7a4912421b_13 : Rule :=
  ⟨"县级以上人民政府应当履行下列消防工作职责", .duty, ["贯彻实施消防法律、法规、规章，编制消防规划并组织实施"]⟩
theorem rule_af7a4912421b_13 (e : Evidence) :
    review check_af7a4912421b_13 1 e = positive check_af7a4912421b_13.mode ↔
    e.scope check_af7a4912421b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af7a4912421b_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af7a4912421b_13 1 e
set_option maxRecDepth 4096 in
example : tests check_af7a4912421b_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af7a4912421b_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第四十七条（节选）　物业服务企业应当建立和保存下列档案和资料，供业主委员会查验：（一）共有部分经营管理档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6f620ce6e5e2_47 : Rule :=
  ⟨"物业服务企业应当建立和保存下列档案和资料，供业主委员会查验", .duty, ["共有部分经营管理档案"]⟩
theorem rule_6f620ce6e5e2_47 (e : Evidence) :
    review check_6f620ce6e5e2_47 1 e = positive check_6f620ce6e5e2_47.mode ↔
    e.scope check_6f620ce6e5e2_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f620ce6e5e2_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6f620ce6e5e2_47 1 e
set_option maxRecDepth 4096 in
example : tests check_6f620ce6e5e2_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6f620ce6e5e2_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第十五条（节选）　禁止销售、出租、出借有下列情形的特种设备：（一）未取得许可生产的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b111b306bc3f_15 : Rule :=
  ⟨"禁止销售、出租、出借有下列情形的特种设备", .includeItem, ["未取得许可生产的"]⟩
theorem rule_b111b306bc3f_15 (e : Evidence) :
    review check_b111b306bc3f_15 1 e = positive check_b111b306bc3f_15.mode ↔
    e.scope check_b111b306bc3f_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b111b306bc3f_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b111b306bc3f_15 1 e
set_option maxRecDepth 4096 in
example : tests check_b111b306bc3f_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b111b306bc3f_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第十一条（节选）　事业单位职工代表大会行使下列职权：（一）听取和审议单位负责人所作的工作报告，对本单位发展规划，重大改革方案，财务工作报告，事务公开情况，就涉及职工切身利益的其他有关重大问题的决策和重要规章制度的制定、修订，提出意见和建议。
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e4717c4274ad_11 : Rule :=
  ⟨"事业单位职工代表大会行使下列职权", .role, ["听取和审议单位负责人所作的工作报告，对本单位发展规划，重大改革方案，财务工作报告，事务公开情况，就涉及职工切身利益的其他有关重大问题的决策和重要规章制度的制定、修订，提出意见和建议"]⟩
theorem rule_e4717c4274ad_11 (e : Evidence) :
    review check_e4717c4274ad_11 1 e = positive check_e4717c4274ad_11.mode ↔
    e.scope check_e4717c4274ad_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e4717c4274ad_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e4717c4274ad_11 1 e
set_option maxRecDepth 4096 in
example : tests check_e4717c4274ad_11 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e4717c4274ad_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第四十条（节选）　对地方政府债务重点审查监督下列内容：（一）政府债务限额分配方案；
首项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3bed69c150c6_40 : Rule :=
  ⟨"对地方政府债务重点审查监督下列内容", .agenda, ["政府债务限额分配方案"]⟩
theorem rule_3bed69c150c6_40 (e : Evidence) :
    review check_3bed69c150c6_40 1 e = positive check_3bed69c150c6_40.mode ↔
    e.scope check_3bed69c150c6_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3bed69c150c6_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3bed69c150c6_40 1 e
set_option maxRecDepth 4096 in
example : tests check_3bed69c150c6_40 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3bed69c150c6_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十四条（节选）　从事小餐饮经营活动应当符合下列条件，取得食品经营登记证：（一）具有与经营规模相适应的固定经营场所，并与有毒、有害场所和其他污染源保持安全距离；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b335a1bc4d0c_24 : Rule :=
  ⟨"从事小餐饮经营活动应当符合下列条件，取得食品经营登记证", .duty, ["具有与经营规模相适应的固定经营场所，并与有毒、有害场所和其他污染源保持安全距离"]⟩
theorem rule_b335a1bc4d0c_24 (e : Evidence) :
    review check_b335a1bc4d0c_24 1 e = positive check_b335a1bc4d0c_24.mode ↔
    e.scope check_b335a1bc4d0c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b335a1bc4d0c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b335a1bc4d0c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_b335a1bc4d0c_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b335a1bc4d0c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十五条（节选）　从事小食杂店经营活动应当符合下列条件，取得食品经营登记证：（一）具有与所销售的食品品种、数量相适应的场所，保持该场所环境整洁；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b335a1bc4d0c_25 : Rule :=
  ⟨"从事小食杂店经营活动应当符合下列条件，取得食品经营登记证", .duty, ["具有与所销售的食品品种、数量相适应的场所，保持该场所环境整洁"]⟩
theorem rule_b335a1bc4d0c_25 (e : Evidence) :
    review check_b335a1bc4d0c_25 1 e = positive check_b335a1bc4d0c_25.mode ↔
    e.scope check_b335a1bc4d0c_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b335a1bc4d0c_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b335a1bc4d0c_25 1 e
set_option maxRecDepth 4096 in
example : tests check_b335a1bc4d0c_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b335a1bc4d0c_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
