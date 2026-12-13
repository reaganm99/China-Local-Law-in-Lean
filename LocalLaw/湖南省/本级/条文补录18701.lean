import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第十一条（节选）　乡镇人民代表大会对预算草案及其报告，重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会预算决议的要求；
列举首项与共同条件之按项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3165bd450e6_11 : Rule :=
  ⟨"乡镇人民代表大会对预算草案及其报告，重点审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会预算决议的要求；"]⟩
theorem rule_a3165bd450e6_11 (e : Evidence) :
    review check_a3165bd450e6_11 1 e = positive check_a3165bd450e6_11.mode ↔
    e.scope check_a3165bd450e6_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3165bd450e6_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3165bd450e6_11 1 e
set_option maxRecDepth 4096 in
example : tests check_a3165bd450e6_11 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3165bd450e6_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十八条（节选）　违反本条例规定，乡镇人民政府及其工作机构、有关单位有下列行为之一的，按照国家有关财政违法行为处罚处分的规定执行：（一）擅自在金融机构设置、使用账户；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3165bd450e6_38 : Rule :=
  ⟨"违反本条例规定，乡镇人民政府及其工作机构、有关单位有下列行为之一的，按照国家有关财政违法行为处罚处分的规定执行：", .includeItem, ["擅自在金融机构设置、使用账户；"]⟩
theorem rule_a3165bd450e6_38 (e : Evidence) :
    review check_a3165bd450e6_38 1 e = positive check_a3165bd450e6_38.mode ↔
    e.scope check_a3165bd450e6_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3165bd450e6_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3165bd450e6_38 1 e
set_option maxRecDepth 4096 in
example : tests check_a3165bd450e6_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3165bd450e6_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第十八条（节选）　职工方协商代表除有下列情形外，企业不得解除其劳动合同：（一）在试用期间被证明不符合录用条件的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_89b834292f78_18 : Rule :=
  ⟨"职工方协商代表除有下列情形外，企业不得解除其劳动合同：", .includeItem, ["在试用期间被证明不符合录用条件的；"]⟩
theorem rule_89b834292f78_18 (e : Evidence) :
    review check_89b834292f78_18 1 e = positive check_89b834292f78_18.mode ↔
    e.scope check_89b834292f78_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89b834292f78_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_89b834292f78_18 1 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_89b834292f78_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十四条（节选）　企业应当在工资集体协议签订之日起五个工作日内，按照《中华人民共和国劳动合同法》的有关规定，将下列资料报送有管辖权的人力资源和社会保障主管部门备案：（一）要约书、答复书；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_89b834292f78_34 : Rule :=
  ⟨"企业应当在工资集体协议签订之日起五个工作日内，按照《中华人民共和国劳动合同法》的有关规定，将下列资料报送有管辖权的人力资源和社会保障主管部门备案：", .duty, ["要约书、答复书；"]⟩
theorem rule_89b834292f78_34 (e : Evidence) :
    review check_89b834292f78_34 1 e = positive check_89b834292f78_34.mode ↔
    e.scope check_89b834292f78_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89b834292f78_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_89b834292f78_34 1 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_89b834292f78_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第三十九条（节选）　有下列情形之一的，企业方或者职工方可以解除工资集体协议：（一）因不可抗力或者企业因兼并、解散、破产等原因，致使工资集体协议无法履行的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_89b834292f78_39 : Rule :=
  ⟨"有下列情形之一的，企业方或者职工方可以解除工资集体协议：", .includeItem, ["因不可抗力或者企业因兼并、解散、破产等原因，致使工资集体协议无法履行的；"]⟩
theorem rule_89b834292f78_39 (e : Evidence) :
    review check_89b834292f78_39 1 e = positive check_89b834292f78_39.mode ↔
    e.scope check_89b834292f78_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89b834292f78_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_89b834292f78_39 1 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_89b834292f78_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十条（节选）　企业方或者职工方不得有下列行为：（一）无正当理由拒绝或者拖延工资集体协商的；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_89b834292f78_40 : Rule :=
  ⟨"企业方或者职工方不得有下列行为：", .ban, ["无正当理由拒绝或者拖延工资集体协商的；"]⟩
theorem rule_89b834292f78_40 (e : Evidence) :
    review check_89b834292f78_40 1 e = positive check_89b834292f78_40.mode ↔
    e.scope check_89b834292f78_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89b834292f78_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_89b834292f78_40 1 e
set_option maxRecDepth 4096 in
example : tests check_89b834292f78_40 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_89b834292f78_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第十八条（节选）　旅行社具有下列行为之一的，可以被认定为欺骗、强制旅游购物：（一）旅行社未经旅游者书面同意，安排购物的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfc04408d493_18 : Rule :=
  ⟨"旅行社具有下列行为之一的，可以被认定为欺骗、强制旅游购物：", .includeItem, ["旅行社未经旅游者书面同意，安排购物的；"]⟩
theorem rule_bfc04408d493_18 (e : Evidence) :
    review check_bfc04408d493_18 1 e = positive check_bfc04408d493_18.mode ↔
    e.scope check_bfc04408d493_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfc04408d493_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfc04408d493_18 1 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfc04408d493_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第二十八条（节选）　高风险旅游项目按照国家相关规定由下列部门依法进行监管：（一）利用滑翔机、载人气球、载人飞艇等实施高空旅游项目的，由民用航空管理部门监管；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfc04408d493_28 : Rule :=
  ⟨"高风险旅游项目按照国家相关规定由下列部门依法进行监管：", .includeItem, ["利用滑翔机、载人气球、载人飞艇等实施高空旅游项目的，由民用航空管理部门监管；"]⟩
theorem rule_bfc04408d493_28 (e : Evidence) :
    review check_bfc04408d493_28 1 e = positive check_bfc04408d493_28.mode ↔
    e.scope check_bfc04408d493_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfc04408d493_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfc04408d493_28 1 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfc04408d493_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十条（节选）　旅游从业人员在旅游活动中不得有下列行为：（一）价格欺诈、强迫交易、欺骗诱导游客消费；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfc04408d493_30 : Rule :=
  ⟨"旅游从业人员在旅游活动中不得有下列行为：", .ban, ["价格欺诈、强迫交易、欺骗诱导游客消费；"]⟩
theorem rule_bfc04408d493_30 (e : Evidence) :
    review check_bfc04408d493_30 1 e = positive check_bfc04408d493_30.mode ↔
    e.scope check_bfc04408d493_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfc04408d493_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfc04408d493_30 1 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfc04408d493_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十一条（节选）　旅游者在旅游活动中不得有下列行为：（一）扰乱航空器、车船或者其他公共交通工具秩序；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfc04408d493_31 : Rule :=
  ⟨"旅游者在旅游活动中不得有下列行为：", .ban, ["扰乱航空器、车船或者其他公共交通工具秩序；"]⟩
theorem rule_bfc04408d493_31 (e : Evidence) :
    review check_bfc04408d493_31 1 e = positive check_bfc04408d493_31.mode ↔
    e.scope check_bfc04408d493_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfc04408d493_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfc04408d493_31 1 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfc04408d493_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第三十六条（节选）　县级以上人民政府及旅游主管部门和有关部门有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予行政处分：（一）不核定、公布景区最大承载量；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bfc04408d493_36 : Rule :=
  ⟨"县级以上人民政府及旅游主管部门和有关部门有下列行为之一的，对直接负责的主管人员和直接责任人员依法给予行政处分：", .includeItem, ["不核定、公布景区最大承载量；"]⟩
theorem rule_bfc04408d493_36 (e : Evidence) :
    review check_bfc04408d493_36 1 e = positive check_bfc04408d493_36.mode ↔
    e.scope check_bfc04408d493_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfc04408d493_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bfc04408d493_36 1 e
set_option maxRecDepth 4096 in
example : tests check_bfc04408d493_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bfc04408d493_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第九条（节选）　下列事项应当由村民小组会议讨论决定:\(一)按照《中华人民共和国农村土地承包法》作出的对村民小组集体所有的土地的承包及调整方案；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6e5d76538edc_9 : Rule :=
  ⟨"下列事项应当由村民小组会议讨论决定:", .includeItem, ["按照《中华人民共和国农村土地承包法》作出的对村民小组集体所有的土地的承包及调整方案；"]⟩
theorem rule_6e5d76538edc_9 (e : Evidence) :
    review check_6e5d76538edc_9 1 e = positive check_6e5d76538edc_9.mode ↔
    e.scope check_6e5d76538edc_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e5d76538edc_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6e5d76538edc_9 1 e
set_option maxRecDepth 4096 in
example : tests check_6e5d76538edc_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6e5d76538edc_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十三条（节选）　民主评议的程序:\(一)村务监督委员会在民主评议会议召开十日前将民主评议实施方案向村民公布，并书面告知评议对象。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6e5d76538edc_13 : Rule :=
  ⟨"民主评议的程序:", .includeItem, ["村务监督委员会在民主评议会议召开十日前将民主评议实施方案向村民公布，并书面告知评议对象。"]⟩
theorem rule_6e5d76538edc_13 (e : Evidence) :
    review check_6e5d76538edc_13 1 e = positive check_6e5d76538edc_13.mode ↔
    e.scope check_6e5d76538edc_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6e5d76538edc_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6e5d76538edc_13 1 e
set_option maxRecDepth 4096 in
example : tests check_6e5d76538edc_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6e5d76538edc_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第八条（节选）　志愿服务活动组织者包括：（一）志愿服务组织；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2c037b88ce_8 : Rule :=
  ⟨"志愿服务活动组织者包括：", .includeItem, ["志愿服务组织；"]⟩
theorem rule_5f2c037b88ce_8 (e : Evidence) :
    review check_5f2c037b88ce_8 1 e = positive check_5f2c037b88ce_8.mode ↔
    e.scope check_5f2c037b88ce_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2c037b88ce_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2c037b88ce_8 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2c037b88ce_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2c037b88ce_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十五条（节选）　志愿者享有以下权利：（一）根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2c037b88ce_15 : Rule :=
  ⟨"志愿者享有以下权利：", .right, ["根据自己的意愿和时间、能力等条件，选择参加志愿服务活动；"]⟩
theorem rule_5f2c037b88ce_15 (e : Evidence) :
    review check_5f2c037b88ce_15 1 e = positive check_5f2c037b88ce_15.mode ↔
    e.scope check_5f2c037b88ce_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2c037b88ce_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2c037b88ce_15 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2c037b88ce_15 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2c037b88ce_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十六条（节选）　志愿者应当履行下列义务：（一）接受志愿服务活动组织者的指导和安排，履行志愿服务承诺；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f2c037b88ce_16 : Rule :=
  ⟨"志愿者应当履行下列义务：", .duty, ["接受志愿服务活动组织者的指导和安排，履行志愿服务承诺；"]⟩
theorem rule_5f2c037b88ce_16 (e : Evidence) :
    review check_5f2c037b88ce_16 1 e = positive check_5f2c037b88ce_16.mode ↔
    e.scope check_5f2c037b88ce_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f2c037b88ce_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f2c037b88ce_16 1 e
set_option maxRecDepth 4096 in
example : tests check_5f2c037b88ce_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f2c037b88ce_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第八条（节选）　公民对下列事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_750fb3fb3356_8 : Rule :=
  ⟨"公民对下列事项，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .includeItem, ["依法请求国家赔偿的；"]⟩
theorem rule_750fb3fb3356_8 (e : Evidence) :
    review check_750fb3fb3356_8 1 e = positive check_750fb3fb3356_8.mode ↔
    e.scope check_750fb3fb3356_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_750fb3fb3356_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_750fb3fb3356_8 1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_750fb3fb3356_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十一条（节选）　法律援助的方式：（一）法律咨询、代拟法律文书；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_750fb3fb3356_11 : Rule :=
  ⟨"法律援助的方式：", .includeItem, ["法律咨询、代拟法律文书；"]⟩
theorem rule_750fb3fb3356_11 (e : Evidence) :
    review check_750fb3fb3356_11 1 e = positive check_750fb3fb3356_11.mode ↔
    e.scope check_750fb3fb3356_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_750fb3fb3356_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_750fb3fb3356_11 1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_750fb3fb3356_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十二条（节选）　法律援助人员在开展法律援助工作中享有下列权利：（一）要求受援人依法履行相关义务；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_750fb3fb3356_22 : Rule :=
  ⟨"法律援助人员在开展法律援助工作中享有下列权利：", .right, ["要求受援人依法履行相关义务；"]⟩
theorem rule_750fb3fb3356_22 (e : Evidence) :
    review check_750fb3fb3356_22 1 e = positive check_750fb3fb3356_22.mode ↔
    e.scope check_750fb3fb3356_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_750fb3fb3356_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_750fb3fb3356_22 1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_22 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_750fb3fb3356_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十五条（节选）　受援人应当履行下列义务：（一）如实陈述案件事实及相关情况；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_750fb3fb3356_25 : Rule :=
  ⟨"受援人应当履行下列义务：", .duty, ["如实陈述案件事实及相关情况；"]⟩
theorem rule_750fb3fb3356_25 (e : Evidence) :
    review check_750fb3fb3356_25 1 e = positive check_750fb3fb3356_25.mode ↔
    e.scope check_750fb3fb3356_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_750fb3fb3356_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_750fb3fb3356_25 1 e
set_option maxRecDepth 4096 in
example : tests check_750fb3fb3356_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_750fb3fb3356_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十五条（节选）　在铁路线路安全保护区内，禁止实施以下危及铁路安全的行为：（一）排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ae299a7a036a_15 : Rule :=
  ⟨"在铁路线路安全保护区内，禁止实施以下危及铁路安全的行为：", .ban, ["排污、倾倒垃圾、堆放弃土或者放置其他危害铁路安全的物质；"]⟩
theorem rule_ae299a7a036a_15 (e : Evidence) :
    review check_ae299a7a036a_15 1 e = positive check_ae299a7a036a_15.mode ↔
    e.scope check_ae299a7a036a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ae299a7a036a_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ae299a7a036a_15 1 e
set_option maxRecDepth 4096 in
example : tests check_ae299a7a036a_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ae299a7a036a_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第三十二条（节选）　在韶山风景名胜区内，禁止下列行为：（一）纠缠、胁迫、诱骗游客购买商品、接受服务，索要或者骗取游客额外费用；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0810c7e216df_32 : Rule :=
  ⟨"在韶山风景名胜区内，禁止下列行为：", .ban, ["纠缠、胁迫、诱骗游客购买商品、接受服务，索要或者骗取游客额外费用；"]⟩
theorem rule_0810c7e216df_32 (e : Evidence) :
    review check_0810c7e216df_32 1 e = positive check_0810c7e216df_32.mode ↔
    e.scope check_0810c7e216df_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0810c7e216df_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0810c7e216df_32 1 e
set_option maxRecDepth 4096 in
example : tests check_0810c7e216df_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0810c7e216df_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
