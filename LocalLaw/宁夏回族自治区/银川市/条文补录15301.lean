import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第三十八条（节选）　客运站点、公共交通枢纽、商业聚集区、公共服务机构等人员密集区域的城市道路范围内，公安机关交通管理部门可以根据法律、法规规定和道路交通状况，设置临停快走区域。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed070bb04c60_38 : Rule :=
  ⟨"客运站点、公共交通枢纽、商业聚集区、公共服务机构等人员密集区域的城市道路范围内", "公安机关交通管理部门", "", "根据法律、法规规定和道路交通状况，设置临停快走区域", .choice⟩
theorem rule_ed070bb04c60_38 (e : Evidence) :
    review check_ed070bb04c60_38 e = outcome check_ed070bb04c60_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed070bb04c60_38.context = .yes ∧ e.party check_ed070bb04c60_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed070bb04c60_38.action = .yes ∧ qualification check_ed070bb04c60_38 e = .yes :=
  review_iff check_ed070bb04c60_38 e
example : tests check_ed070bb04c60_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十五条（节选）　鼓励单位和个人除履行植树义务外，可以通过抚育管护、认建认养、捐资捐物等尽责形式支持义务植树。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dee6175aa738_15 : Rule :=
  ⟨"鼓励单位和个人除履行植树义务外，", "本分句依上下文确定的适用主体", "", "通过抚育管护、认建认养、捐资捐物等尽责形式支持义务植树", .choice⟩
theorem rule_dee6175aa738_15 (e : Evidence) :
    review check_dee6175aa738_15 e = outcome check_dee6175aa738_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_dee6175aa738_15.context = .yes ∧ e.party check_dee6175aa738_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dee6175aa738_15.action = .yes ∧ qualification check_dee6175aa738_15 e = .yes :=
  review_iff check_dee6175aa738_15 e
example : tests check_dee6175aa738_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文节选
第八条（节选）　无公共消火栓或者灭火救援给水不足的区域，应当在当地水质、水量有保证的河流、湖泊、沟渠、池塘、水池、水井、水库等水源设置便于消防车取水的设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4396f13557cf_8 : Rule :=
  ⟨"无公共消火栓或者灭火救援给水不足的区域，", "本分句依上下文确定的适用主体", "", "在当地水质、水量有保证的河流、湖泊、沟渠、池塘、水池、水井、水库等水源设置便于消防车取水的设施", .duty⟩
theorem rule_4396f13557cf_8 (e : Evidence) :
    review check_4396f13557cf_8 e = outcome check_4396f13557cf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_4396f13557cf_8.context = .yes ∧ e.party check_4396f13557cf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4396f13557cf_8.action = .yes ∧ qualification check_4396f13557cf_8 e = .yes :=
  review_iff check_4396f13557cf_8 e
example : tests check_4396f13557cf_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第十二条（节选）　《犬只准养证》由市人民政府综合执法监督部门统一制作，任何单位和个人不得涂改、伪造、转让、买卖。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16373920787c_12 : Rule :=
  ⟨"《犬只准养证》由市人民政府综合执法监督部门统一制作", "任何单位和个人", "", "涂改、伪造、转让、买卖", .ban⟩
theorem rule_16373920787c_12 (e : Evidence) :
    review check_16373920787c_12 e = outcome check_16373920787c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_16373920787c_12.context = .yes ∧ e.party check_16373920787c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16373920787c_12.action = .yes ∧ qualification check_16373920787c_12 e = .yes :=
  review_iff check_16373920787c_12 e
example : tests check_16373920787c_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第二十条（节选）　携带犬只乘坐小型出租汽车时，应当征得驾驶员同意，并怀抱，或者为犬只戴嘴套，或者将犬只装入犬袋、犬笼；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16373920787c_20 : Rule :=
  ⟨"携带犬只乘坐小型出租汽车时，", "本分句依上下文确定的适用主体", "", "征得驾驶员同意，并怀抱，或者为犬只戴嘴套，或者将犬只装入犬袋、犬笼", .duty⟩
theorem rule_16373920787c_20 (e : Evidence) :
    review check_16373920787c_20 e = outcome check_16373920787c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_16373920787c_20.context = .yes ∧ e.party check_16373920787c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16373920787c_20.action = .yes ∧ qualification check_16373920787c_20 e = .yes :=
  review_iff check_16373920787c_20 e
example : tests check_16373920787c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第三十二条（节选）　从事犬类展览、表演、比赛等活动的组织者应当在活动开始7日前向县（市）区人民政府综合执法部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16373920787c_32 : Rule :=
  ⟨"从事犬类展览、表演、比赛等活动的组织者", "本分句依上下文确定的适用主体", "", "在活动开始7日前向县（市）区人民政府综合执法部门备案", .duty⟩
theorem rule_16373920787c_32 (e : Evidence) :
    review check_16373920787c_32 e = outcome check_16373920787c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_16373920787c_32.context = .yes ∧ e.party check_16373920787c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16373920787c_32.action = .yes ∧ qualification check_16373920787c_32 e = .yes :=
  review_iff check_16373920787c_32 e
example : tests check_16373920787c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十三条（节选）　对影响和危害古树名木生长的生产、生活设施，古树名木管理部门应当责令有关单位或者个人限期采取措施，消除影响和危害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_43ae04c9d50b_13 : Rule :=
  ⟨"对影响和危害古树名木生长的生产、生活设施", "古树名木管理部门", "", "责令有关单位或者个人限期采取措施，消除影响和危害", .duty⟩
theorem rule_43ae04c9d50b_13 (e : Evidence) :
    review check_43ae04c9d50b_13 e = outcome check_43ae04c9d50b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_43ae04c9d50b_13.context = .yes ∧ e.party check_43ae04c9d50b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_43ae04c9d50b_13.action = .yes ∧ qualification check_43ae04c9d50b_13 e = .yes :=
  review_iff check_43ae04c9d50b_13 e
example : tests check_43ae04c9d50b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四十四条（节选）　自然资源主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地市、县（市）人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b8f1ea5abd0_44 : Rule :=
  ⟨"自然资源主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地市、县（市）人民政府", "", "责成有关部门采取查封施工现场、强制拆除等措施", .choice⟩
theorem rule_1b8f1ea5abd0_44 (e : Evidence) :
    review check_1b8f1ea5abd0_44 e = outcome check_1b8f1ea5abd0_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b8f1ea5abd0_44.context = .yes ∧ e.party check_1b8f1ea5abd0_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b8f1ea5abd0_44.action = .yes ∧ qualification check_1b8f1ea5abd0_44 e = .yes :=
  review_iff check_1b8f1ea5abd0_44 e
example : tests check_1b8f1ea5abd0_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十八条（节选）　按照上款规定需要配套建设再生水利用设施的既有建筑和小区等，应当逐年进行改造，建设再生水利用设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_148f56f02fb0_48 : Rule :=
  ⟨"按照上款规定需要配套建设再生水利用设施的既有建筑和小区等，", "本分句依上下文确定的适用主体", "", "逐年进行改造，建设再生水利用设施", .duty⟩
theorem rule_148f56f02fb0_48 (e : Evidence) :
    review check_148f56f02fb0_48 e = outcome check_148f56f02fb0_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_148f56f02fb0_48.context = .yes ∧ e.party check_148f56f02fb0_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148f56f02fb0_48.action = .yes ∧ qualification check_148f56f02fb0_48 e = .yes :=
  review_iff check_148f56f02fb0_48 e
example : tests check_148f56f02fb0_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十四条（节选）　房地产开发用地应当以出让方式取得；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b968d79ad37_14 : Rule :=
  ⟨"房地产开发用地", "本分句依上下文确定的适用主体", "", "以出让方式取得", .duty⟩
theorem rule_1b968d79ad37_14 (e : Evidence) :
    review check_1b968d79ad37_14 e = outcome check_1b968d79ad37_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b968d79ad37_14.context = .yes ∧ e.party check_1b968d79ad37_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b968d79ad37_14.action = .yes ∧ qualification check_1b968d79ad37_14 e = .yes :=
  review_iff check_1b968d79ad37_14 e
example : tests check_1b968d79ad37_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十六条（节选）　承担绿地管理责任的单位和个人应当根据树木生长情况，按照有关树木修剪技术规范和标准要求，对树木进行修剪。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a474c6cf8a8_16 : Rule :=
  ⟨"承担绿地管理责任的单位和个人", "承担绿地管理责任的单位和个人", "", "根据树木生长情况，按照有关树木修剪技术规范和标准要求，对树木进行修剪", .duty⟩
theorem rule_9a474c6cf8a8_16 (e : Evidence) :
    review check_9a474c6cf8a8_16 e = outcome check_9a474c6cf8a8_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a474c6cf8a8_16.context = .yes ∧ e.party check_9a474c6cf8a8_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a474c6cf8a8_16.action = .yes ∧ qualification check_9a474c6cf8a8_16 e = .yes :=
  review_iff check_9a474c6cf8a8_16 e
example : tests check_9a474c6cf8a8_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第十八条（节选）　城市绿化应当因地制宜，科学选择绿化树种草种，加强监测评估，满足健康、安全、宜居的需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a474c6cf8a8_18 : Rule :=
  ⟨"城市绿化", "本分句依上下文确定的适用主体", "", "因地制宜，科学选择绿化树种草种，加强监测评估，满足健康、安全、宜居的需求", .duty⟩
theorem rule_9a474c6cf8a8_18 (e : Evidence) :
    review check_9a474c6cf8a8_18 e = outcome check_9a474c6cf8a8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a474c6cf8a8_18.context = .yes ∧ e.party check_9a474c6cf8a8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a474c6cf8a8_18.action = .yes ∧ qualification check_9a474c6cf8a8_18 e = .yes :=
  review_iff check_9a474c6cf8a8_18 e
example : tests check_9a474c6cf8a8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第九条（节选）　学生校外就餐休息场所的面积应当与就餐休息的学生人数相适应。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d3559e3e08d8_9 : Rule :=
  ⟨"学生校外就餐休息场所的面积", "本分句依上下文确定的适用主体", "", "与就餐休息的学生人数相适应", .duty⟩
theorem rule_d3559e3e08d8_9 (e : Evidence) :
    review check_d3559e3e08d8_9 e = outcome check_d3559e3e08d8_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3559e3e08d8_9.context = .yes ∧ e.party check_d3559e3e08d8_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3559e3e08d8_9.action = .yes ∧ qualification check_d3559e3e08d8_9 e = .yes :=
  review_iff check_d3559e3e08d8_9 e
example : tests check_d3559e3e08d8_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第二十条（节选）　在城市道路埋设的各种管线发生故障，需要紧急抢修的，可以先行破路抢修，同时通知市、县（市）市政设施主管部门和公安交通管理部门，在二十四小时内按规定补办批准手续，缴纳道路挖掘修复费。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf4c1a855f11_20 : Rule :=
  ⟨"在城市道路埋设的各种管线发生故障，需要紧急抢修的，", "本分句依上下文确定的适用主体", "", "先行破路抢修，同时通知市、县（市）市政设施主管部门和公安交通管理部门，在二十四小时内按规定补办批准手续，缴纳道路挖掘修复费", .choice⟩
theorem rule_bf4c1a855f11_20 (e : Evidence) :
    review check_bf4c1a855f11_20 e = outcome check_bf4c1a855f11_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf4c1a855f11_20.context = .yes ∧ e.party check_bf4c1a855f11_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf4c1a855f11_20.action = .yes ∧ qualification check_bf4c1a855f11_20 e = .yes :=
  review_iff check_bf4c1a855f11_20 e
example : tests check_bf4c1a855f11_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第十五条（节选）　非本市户籍的房屋承租人应当到出租房屋所在地公安机关办理居住证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5bef903a226_15 : Rule :=
  ⟨"非本市户籍的房屋承租人", "本分句依上下文确定的适用主体", "", "到出租房屋所在地公安机关办理居住证", .duty⟩
theorem rule_a5bef903a226_15 (e : Evidence) :
    review check_a5bef903a226_15 e = outcome check_a5bef903a226_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5bef903a226_15.context = .yes ∧ e.party check_a5bef903a226_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5bef903a226_15.action = .yes ∧ qualification check_a5bef903a226_15 e = .yes :=
  review_iff check_a5bef903a226_15 e
example : tests check_a5bef903a226_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十五条（节选）　自然资源、住建、公安、综合执法监督、市政、卫健、生态环境、市场监管、民政、文旅、交通、体育等行政主管部门，应当按照各自职责做好文明行为促进工作，建立完善日常检查制度，及时发现、制止、查处相关领域不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8cd96b0ebe2_25 : Rule :=
  ⟨"自然资源、住建、公安、综合执法监督、市政、卫健、生态环境、市场监管、民政、文旅、交通、体育等行政主管部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好文明行为促进工作，建立完善日常检查制度，及时发现、制止、查处相关领域不文明行为", .duty⟩
theorem rule_c8cd96b0ebe2_25 (e : Evidence) :
    review check_c8cd96b0ebe2_25 e = outcome check_c8cd96b0ebe2_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8cd96b0ebe2_25.context = .yes ∧ e.party check_c8cd96b0ebe2_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8cd96b0ebe2_25.action = .yes ∧ qualification check_c8cd96b0ebe2_25 e = .yes :=
  review_iff check_c8cd96b0ebe2_25 e
example : tests check_c8cd96b0ebe2_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三十条（节选）　市、县（市、区）人民政府应当因地制宜，推广喷灌、微灌、低压管道输水等高效灌溉技术，降低单位面积灌溉用水量，提高农业灌溉水有效利用率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a952116babf_30 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "因地制宜，推广喷灌、微灌、低压管道输水等高效灌溉技术，降低单位面积灌溉用水量，提高农业灌溉水有效利用率", .duty⟩
theorem rule_7a952116babf_30 (e : Evidence) :
    review check_7a952116babf_30 e = outcome check_7a952116babf_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a952116babf_30.context = .yes ∧ e.party check_7a952116babf_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a952116babf_30.action = .yes ∧ qualification check_7a952116babf_30 e = .yes :=
  review_iff check_7a952116babf_30 e
example : tests check_7a952116babf_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第十七条（节选）　海绵城市设施运行维护主体因维护不当造成海绵城市设施损坏或者无法发挥正常功能的，应当按照海绵城市建设标准及时恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3d73bede9706_17 : Rule :=
  ⟨"海绵城市设施运行维护主体因维护不当造成海绵城市设施损坏或者无法发挥正常功能的，", "本分句依上下文确定的适用主体", "", "按照海绵城市建设标准及时恢复", .duty⟩
theorem rule_3d73bede9706_17 (e : Evidence) :
    review check_3d73bede9706_17 e = outcome check_3d73bede9706_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d73bede9706_17.context = .yes ∧ e.party check_3d73bede9706_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d73bede9706_17.action = .yes ∧ qualification check_3d73bede9706_17 e = .yes :=
  review_iff check_3d73bede9706_17 e
example : tests check_3d73bede9706_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第三十九条（节选）　市、县（市）燃气管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_874ad26f884a_39 : Rule :=
  ⟨"市、县（市）燃气管理部门", "市、县（市）燃气管理部门", "", "会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_874ad26f884a_39 (e : Evidence) :
    review check_874ad26f884a_39 e = outcome check_874ad26f884a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_874ad26f884a_39.context = .yes ∧ e.party check_874ad26f884a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_874ad26f884a_39.action = .yes ∧ qualification check_874ad26f884a_39 e = .yes :=
  review_iff check_874ad26f884a_39 e
example : tests check_874ad26f884a_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第三十六条（节选）　果蔬生产基地、农贸市场、超市等产生的厨余垃圾以及尾菜等，应当采用生化处置等技术就近就地或者集中处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ca310dfe2c6_36 : Rule :=
  ⟨"果蔬生产基地、农贸市场、超市等产生的厨余垃圾以及尾菜等，", "本分句依上下文确定的适用主体", "", "采用生化处置等技术就近就地或者集中处置", .duty⟩
theorem rule_2ca310dfe2c6_36 (e : Evidence) :
    review check_2ca310dfe2c6_36 e = outcome check_2ca310dfe2c6_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ca310dfe2c6_36.context = .yes ∧ e.party check_2ca310dfe2c6_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ca310dfe2c6_36.action = .yes ∧ qualification check_2ca310dfe2c6_36 e = .yes :=
  review_iff check_2ca310dfe2c6_36 e
example : tests check_2ca310dfe2c6_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第十五条（节选）　因特殊情况需要进行的，必须保证西夏陵的安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0214f6837fd9_15 : Rule :=
  ⟨"因特殊情况需要进行的，", "本分句依上下文确定的适用主体", "", "保证西夏陵的安全", .duty⟩
theorem rule_0214f6837fd9_15 (e : Evidence) :
    review check_0214f6837fd9_15 e = outcome check_0214f6837fd9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0214f6837fd9_15.context = .yes ∧ e.party check_0214f6837fd9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0214f6837fd9_15.action = .yes ∧ qualification check_0214f6837fd9_15 e = .yes :=
  review_iff check_0214f6837fd9_15 e
example : tests check_0214f6837fd9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第九条（节选）　开发区管委会应当协助科技、人力资源和社会保障、监察、人口和计划生育、环保、统计等行政管理部门在开发区的工作，协调工商、税务、公安、消防等行政管理部门设在开发区派驻机构的工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8d1d272783e_9 : Rule :=
  ⟨"开发区管委会", "本分句依上下文确定的适用主体", "", "协助科技、人力资源和社会保障、监察、人口和计划生育、环保、统计等行政管理部门在开发区的工作，协调工商、税务、公安、消防等行政管理部门设在开发区派驻机构的工作", .duty⟩
theorem rule_d8d1d272783e_9 (e : Evidence) :
    review check_d8d1d272783e_9 e = outcome check_d8d1d272783e_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8d1d272783e_9.context = .yes ∧ e.party check_d8d1d272783e_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8d1d272783e_9.action = .yes ∧ qualification check_d8d1d272783e_9 e = .yes :=
  review_iff check_d8d1d272783e_9 e
example : tests check_d8d1d272783e_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
