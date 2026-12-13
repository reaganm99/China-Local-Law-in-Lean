import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第三十四条（节选）　省和片区所在地设区的市人民政府及其有关部门应当支持自贸试验区在下列方面加强创新能力建设：（一）建设海外创新孵化中心、海外人才离岸创新创业基地等创新平台，鼓励自贸试验区内的企业、高等学校、科研机构参与国际科技项目合作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4568229a5cfb_34 : Rule :=
  ⟨"省和片区所在地设区的市人民政府及其有关部门应当支持自贸试验区在下列方面加强创新能力建设", .includeItem, ["建设海外创新孵化中心、海外人才离岸创新创业基地等创新平台，鼓励自贸试验区内的企业、高等学校、科研机构参与国际科技项目合作"]⟩
theorem rule_4568229a5cfb_34 (e : Evidence) :
    review check_4568229a5cfb_34 1 e = positive check_4568229a5cfb_34.mode ↔
    e.scope check_4568229a5cfb_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4568229a5cfb_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4568229a5cfb_34 1 e
set_option maxRecDepth 4096 in
example : tests check_4568229a5cfb_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4568229a5cfb_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第四十一条（节选）　省人民政府和青岛市、烟台市人民政府应当采取措施，引导海洋高端装备、海洋生物医药、海洋智能制造、涉海高端服务等产业要素向自贸试验区聚集，重点发展下列海洋产业和项目：（一）建设现代化水产品加工以及贸易中心；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4568229a5cfb_41 : Rule :=
  ⟨"省人民政府和青岛市、烟台市人民政府应当采取措施，引导海洋高端装备、海洋生物医药、海洋智能制造、涉海高端服务等产业要素向自贸试验区聚集，重点发展下列海洋产业和项目", .duty, ["建设现代化水产品加工以及贸易中心"]⟩
theorem rule_4568229a5cfb_41 (e : Evidence) :
    review check_4568229a5cfb_41 1 e = positive check_4568229a5cfb_41.mode ↔
    e.scope check_4568229a5cfb_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4568229a5cfb_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4568229a5cfb_41 1 e
set_option maxRecDepth 4096 in
example : tests check_4568229a5cfb_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4568229a5cfb_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第二十三条（节选）　禁止在东平湖生态保护和高质量发展规划范围内从事下列行为:（一）填湖造地、围湖造田、筑坝拦汊或者侵占、分割湖泊；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_600ca6f4045e_23 : Rule :=
  ⟨"禁止在东平湖生态保护和高质量发展规划范围内从事下列行为", .includeItem, ["填湖造地、围湖造田、筑坝拦汊或者侵占、分割湖泊"]⟩
theorem rule_600ca6f4045e_23 (e : Evidence) :
    review check_600ca6f4045e_23 1 e = positive check_600ca6f4045e_23.mode ↔
    e.scope check_600ca6f4045e_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_600ca6f4045e_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_600ca6f4045e_23 1 e
set_option maxRecDepth 4096 in
example : tests check_600ca6f4045e_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_600ca6f4045e_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十六条（节选）　下列人员准予行使选举权利，应予选民登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1e09e07284c3_26 : Rule :=
  ⟨"下列人员准予行使选举权利，应予选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_1e09e07284c3_26 (e : Evidence) :
    review check_1e09e07284c3_26 1 e = positive check_1e09e07284c3_26.mode ↔
    e.scope check_1e09e07284c3_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e09e07284c3_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1e09e07284c3_26 1 e
set_option maxRecDepth 4096 in
example : tests check_1e09e07284c3_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1e09e07284c3_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdd2b20dd8
原文节选
第八条（节选）　国家安全机关审批涉及国家安全事项的建设项目，审查下列内容：（一）选址和用途；
首项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68e7e3060abe_8 : Rule :=
  ⟨"国家安全机关审批涉及国家安全事项的建设项目，审查下列内容", .agenda, ["选址和用途"]⟩
theorem rule_68e7e3060abe_8 (e : Evidence) :
    review check_68e7e3060abe_8 1 e = positive check_68e7e3060abe_8.mode ↔
    e.scope check_68e7e3060abe_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68e7e3060abe_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68e7e3060abe_8 1 e
set_option maxRecDepth 4096 in
example : tests check_68e7e3060abe_8 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68e7e3060abe_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第十三条（节选）　生产经营单位应当具备下列安全生产条件：（一）生产经营场所和设备、设施、工艺符合规定要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f2944509df6c_13 : Rule :=
  ⟨"生产经营单位应当具备下列安全生产条件", .duty, ["生产经营场所和设备、设施、工艺符合规定要求"]⟩
theorem rule_f2944509df6c_13 (e : Evidence) :
    review check_f2944509df6c_13 1 e = positive check_f2944509df6c_13.mode ↔
    e.scope check_f2944509df6c_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f2944509df6c_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f2944509df6c_13 1 e
set_option maxRecDepth 4096 in
example : tests check_f2944509df6c_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f2944509df6c_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第二十四条（节选）　对下列单位和个人，由省人民政府和省红十字会给予表彰和奖励：（一）无偿献血累计四千毫升以上的个人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a7041358959_24 : Rule :=
  ⟨"对下列单位和个人，由省人民政府和省红十字会给予表彰和奖励", .includeItem, ["无偿献血累计四千毫升以上的个人"]⟩
theorem rule_0a7041358959_24 (e : Evidence) :
    review check_0a7041358959_24 1 e = positive check_0a7041358959_24.mode ↔
    e.scope check_0a7041358959_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a7041358959_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a7041358959_24 1 e
set_option maxRecDepth 4096 in
example : tests check_0a7041358959_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a7041358959_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十八条（节选）　在文物保护单位的保护范围内，禁止从事下列行为：（一）进行文物保护工程以外的其他建设工程；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf4fbe9dcf81_18 : Rule :=
  ⟨"在文物保护单位的保护范围内，禁止从事下列行为", .ban, ["进行文物保护工程以外的其他建设工程"]⟩
theorem rule_bf4fbe9dcf81_18 (e : Evidence) :
    review check_bf4fbe9dcf81_18 1 e = positive check_bf4fbe9dcf81_18.mode ↔
    e.scope check_bf4fbe9dcf81_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf4fbe9dcf81_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf4fbe9dcf81_18 1 e
set_option maxRecDepth 4096 in
example : tests check_bf4fbe9dcf81_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf4fbe9dcf81_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第三十九条（节选）　本条例下列用语的含义：（一）标准化指导性技术文件，是指为仍处于技术发展过程中的标准化工作提供指南，供科研、设计、生产、使用和管理等人员参考使用，不宜由标准引用使其具有强制性或者行政约束力的文件。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9a2c971c9263_39 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["标准化指导性技术文件，是指为仍处于技术发展过程中的标准化工作提供指南，供科研、设计、生产、使用和管理等人员参考使用，不宜由标准引用使其具有强制性或者行政约束力的文件"]⟩
theorem rule_9a2c971c9263_39 (e : Evidence) :
    review check_9a2c971c9263_39 1 e = positive check_9a2c971c9263_39.mode ↔
    e.scope check_9a2c971c9263_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a2c971c9263_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9a2c971c9263_39 1 e
set_option maxRecDepth 4096 in
example : tests check_9a2c971c9263_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9a2c971c9263_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十五条（节选）　禁止实施下列危害气象设施的行为:（一）侵占、损毁、盗窃或者未经批准擅自移动气象设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ccd185ade6df_15 : Rule :=
  ⟨"禁止实施下列危害气象设施的行为", .ban, ["侵占、损毁、盗窃或者未经批准擅自移动气象设施"]⟩
theorem rule_ccd185ade6df_15 (e : Evidence) :
    review check_ccd185ade6df_15 1 e = positive check_ccd185ade6df_15.mode ↔
    e.scope check_ccd185ade6df_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccd185ade6df_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ccd185ade6df_15 1 e
set_option maxRecDepth 4096 in
example : tests check_ccd185ade6df_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ccd185ade6df_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十三条（节选）　村民委员会、居民委员会开展下列群众性消防工作：（一）确定本村庄、社区的消防安全管理人，制定防火安全公约并公布实施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca9dd422bfcd_13 : Rule :=
  ⟨"村民委员会、居民委员会开展下列群众性消防工作", .includeItem, ["确定本村庄、社区的消防安全管理人，制定防火安全公约并公布实施"]⟩
theorem rule_ca9dd422bfcd_13 (e : Evidence) :
    review check_ca9dd422bfcd_13 1 e = positive check_ca9dd422bfcd_13.mode ↔
    e.scope check_ca9dd422bfcd_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca9dd422bfcd_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca9dd422bfcd_13 1 e
set_option maxRecDepth 4096 in
example : tests check_ca9dd422bfcd_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca9dd422bfcd_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十一条（节选）　县级以上人民政府消防救援机构等单位进行消防监督检查，有权采取下列措施：（一）调阅有关消防工作的文件、记录，核查消防安全制度的落实情况；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca9dd422bfcd_61 : Rule :=
  ⟨"县级以上人民政府消防救援机构等单位进行消防监督检查，有权采取下列措施", .includeItem, ["调阅有关消防工作的文件、记录，核查消防安全制度的落实情况"]⟩
theorem rule_ca9dd422bfcd_61 (e : Evidence) :
    review check_ca9dd422bfcd_61 1 e = positive check_ca9dd422bfcd_61.mode ↔
    e.scope check_ca9dd422bfcd_61.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca9dd422bfcd_61 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca9dd422bfcd_61 1 e
set_option maxRecDepth 4096 in
example : tests check_ca9dd422bfcd_61 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca9dd422bfcd_61 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第六十三条（节选）　违反本条例，各级人民政府、禁毒委员会及其成员单位和其他有关部门有下列情形之一的，由上级人民政府、禁毒委员会或者主管机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定开展禁毒宣传教育的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6858842852fa_63 : Rule :=
  ⟨"违反本条例，各级人民政府、禁毒委员会及其成员单位和其他有关部门有下列情形之一的，由上级人民政府、禁毒委员会或者主管机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未按照规定开展禁毒宣传教育的"]⟩
theorem rule_6858842852fa_63 (e : Evidence) :
    review check_6858842852fa_63 1 e = positive check_6858842852fa_63.mode ↔
    e.scope check_6858842852fa_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6858842852fa_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6858842852fa_63 1 e
set_option maxRecDepth 4096 in
example : tests check_6858842852fa_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6858842852fa_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第十四条（节选）　用药人设置仓库储存药品的，应当按照下列规定对仓库实行色标管理：（一）合格药品区为绿色；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5fa8420741b_14 : Rule :=
  ⟨"用药人设置仓库储存药品的，应当按照下列规定对仓库实行色标管理", .duty, ["合格药品区为绿色"]⟩
theorem rule_e5fa8420741b_14 (e : Evidence) :
    review check_e5fa8420741b_14 1 e = positive check_e5fa8420741b_14.mode ↔
    e.scope check_e5fa8420741b_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5fa8420741b_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5fa8420741b_14 1 e
set_option maxRecDepth 4096 in
example : tests check_e5fa8420741b_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5fa8420741b_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第三十七条（节选）　违反本条例规定，用药人有下列行为之一的，由药品监督管理部门责令改正，给予警告；情节严重的，依照下列规定处以罚款：（一）购进药品，没有真实、完整购进验收记录的，处以五千元以上二万元以下的罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5fa8420741b_37 : Rule :=
  ⟨"违反本条例规定，用药人有下列行为之一的，由药品监督管理部门责令改正，给予警告；情节严重的，依照下列规定处以罚款", .includeItem, ["购进药品，没有真实、完整购进验收记录的，处以五千元以上二万元以下的罚款"]⟩
theorem rule_e5fa8420741b_37 (e : Evidence) :
    review check_e5fa8420741b_37 1 e = positive check_e5fa8420741b_37.mode ↔
    e.scope check_e5fa8420741b_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5fa8420741b_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5fa8420741b_37 1 e
set_option maxRecDepth 4096 in
example : tests check_e5fa8420741b_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5fa8420741b_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省药品使用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e42a1f23072
原文节选
第四十二条（节选）　违反本条例规定，药品监督管理、卫生健康部门和其他有关部门的工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）利用职权向用药人推荐使用药品牟取私利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5fa8420741b_42 : Rule :=
  ⟨"违反本条例规定，药品监督管理、卫生健康部门和其他有关部门的工作人员有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["利用职权向用药人推荐使用药品牟取私利的"]⟩
theorem rule_e5fa8420741b_42 (e : Evidence) :
    review check_e5fa8420741b_42 1 e = positive check_e5fa8420741b_42.mode ↔
    e.scope check_e5fa8420741b_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5fa8420741b_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5fa8420741b_42 1 e
set_option maxRecDepth 4096 in
example : tests check_e5fa8420741b_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5fa8420741b_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省长岛海洋生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed9ffef3cb3
原文节选
第五十二条（节选）　本条例下列用语的含义：（一）晒场，是指晾晒、存放养殖和捕捞物资以及海产品的场地。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14f0b1457cd0_52 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["晒场，是指晾晒、存放养殖和捕捞物资以及海产品的场地"]⟩
theorem rule_14f0b1457cd0_52 (e : Evidence) :
    review check_14f0b1457cd0_52 1 e = positive check_14f0b1457cd0_52.mode ↔
    e.scope check_14f0b1457cd0_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14f0b1457cd0_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14f0b1457cd0_52 1 e
set_option maxRecDepth 4096 in
example : tests check_14f0b1457cd0_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14f0b1457cd0_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十七条（节选）　本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0384efc776c0_37 : Rule :=
  ⟨"本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_0384efc776c0_37 (e : Evidence) :
    review check_0384efc776c0_37 1 e = positive check_0384efc776c0_37.mode ↔
    e.scope check_0384efc776c0_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0384efc776c0_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0384efc776c0_37 1 e
set_option maxRecDepth 4096 in
example : tests check_0384efc776c0_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0384efc776c0_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十一条（节选）　在黄河河道管理范围内进行下列活动，应当经黄河河道主管机关批准；涉及其他部门的，由黄河河道主管机关会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_538932b88f87_21 : Rule :=
  ⟨"在黄河河道管理范围内进行下列活动，应当经黄河河道主管机关批准；涉及其他部门的，由黄河河道主管机关会同有关部门批准", .duty, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_538932b88f87_21 (e : Evidence) :
    review check_538932b88f87_21 1 e = positive check_538932b88f87_21.mode ↔
    e.scope check_538932b88f87_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_538932b88f87_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_538932b88f87_21 1 e
set_option maxRecDepth 4096 in
example : tests check_538932b88f87_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_538932b88f87_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十四条（节选）　禁止在齐长城保护范围内从事下列活动：（一）在齐长城保护规划禁止工程建设的保护范围内进行工程建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9b110b0239be_24 : Rule :=
  ⟨"禁止在齐长城保护范围内从事下列活动", .includeItem, ["在齐长城保护规划禁止工程建设的保护范围内进行工程建设"]⟩
theorem rule_9b110b0239be_24 (e : Evidence) :
    review check_9b110b0239be_24 1 e = positive check_9b110b0239be_24.mode ↔
    e.scope check_9b110b0239be_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9b110b0239be_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9b110b0239be_24 1 e
set_option maxRecDepth 4096 in
example : tests check_9b110b0239be_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9b110b0239be_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
