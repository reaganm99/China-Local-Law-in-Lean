import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第十四条（节选）　在申报单位的建设控制地带内进行建设工程，不得破坏文物的历史风貌。
直接禁止行为
-/
def check_6d93b3acc809_14 : Rule := ⟨.direct, "在申报单位的建设控制地带内进行建设工程，", "", "破坏文物的历史风貌"⟩
theorem rule_6d93b3acc809_14 (e : Evidence) :
    review check_6d93b3acc809_14 e = .conflict ↔ conflictFacts check_6d93b3acc809_14 e :=
  conflict_iff check_6d93b3acc809_14 e
example : tests check_6d93b3acc809_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第七条（节选）　许可证不得涂改、出租、出借、买卖。
直接禁止行为
-/
def check_94c101192deb_7 : Rule := ⟨.direct, "许可证", "", "涂改、出租、出借、买卖"⟩
theorem rule_94c101192deb_7 (e : Evidence) :
    review check_94c101192deb_7 e = .conflict ↔ conflictFacts check_94c101192deb_7 e :=
  conflict_iff check_94c101192deb_7 e
example : tests check_94c101192deb_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十五条（节选）　从业人员资格证书不得涂改、出租、出借、买卖。
直接禁止行为
-/
def check_94c101192deb_15 : Rule := ⟨.direct, "从业人员资格证书", "", "涂改、出租、出借、买卖"⟩
theorem rule_94c101192deb_15 (e : Evidence) :
    review check_94c101192deb_15 e = .conflict ↔ conflictFacts check_94c101192deb_15 e :=
  conflict_iff check_94c101192deb_15 e
example : tests check_94c101192deb_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十七条（节选）　体育场馆和其他体育专营活动场所不得接纳未依法取得相应许可证件或者批准手续的体育经营活动。
直接禁止行为
-/
def check_94c101192deb_17 : Rule := ⟨.direct, "体育场馆和其他体育专营活动场所", "", "接纳未依法取得相应许可证件或者批准手续的体育经营活动"⟩
theorem rule_94c101192deb_17 (e : Evidence) :
    review check_94c101192deb_17 e = .conflict ↔ conflictFacts check_94c101192deb_17 e :=
  conflict_iff check_94c101192deb_17 e
example : tests check_94c101192deb_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第七条（节选）　在饮用水水源保护区内，禁止一切污染水质的活动。
直接禁止行为
-/
def check_eebe28fada6e_7 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "一切污染水质的活动"⟩
theorem rule_eebe28fada6e_7 (e : Evidence) :
    review check_eebe28fada6e_7 e = .conflict ↔ conflictFacts check_eebe28fada6e_7 e :=
  conflict_iff check_eebe28fada6e_7 e
example : tests check_eebe28fada6e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十三条（节选）　禁止擅自将自建设施供水管网系统与公共供水管网系统连接；
擅自行为限制
-/
def check_eebe28fada6e_13 : Rule := ⟨.unilateral, "", "擅自", "将自建设施供水管网系统与公共供水管网系统连接"⟩
theorem rule_eebe28fada6e_13 (e : Evidence) :
    review check_eebe28fada6e_13 e = .conflict ↔ conflictFacts check_eebe28fada6e_13 e :=
  conflict_iff check_eebe28fada6e_13 e
example : tests check_eebe28fada6e_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十二条（节选）　向社会公众供热的供热单位不得拒绝用户合理的订立合同要求。
直接禁止行为
-/
def check_374104cb7bb5_22 : Rule := ⟨.direct, "向社会公众供热的供热单位", "", "拒绝用户合理的订立合同要求"⟩
theorem rule_374104cb7bb5_22 (e : Evidence) :
    review check_374104cb7bb5_22 e = .conflict ↔ conflictFacts check_374104cb7bb5_22 e :=
  conflict_iff check_374104cb7bb5_22 e
example : tests check_374104cb7bb5_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四十六条（节选）　鼓励和支持对历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区进行保护传承、合理利用，但不得破坏当地自然景观、人文景观和历史文化资源。
直接禁止行为
-/
def check_2028b2c6187d_46 : Rule := ⟨.direct, "鼓励和支持对历史文化名镇、历史文化名村、历史文化街区、历史文化风貌区进行保护传承、合理利用，但", "", "破坏当地自然景观、人文景观和历史文化资源"⟩
theorem rule_2028b2c6187d_46 (e : Evidence) :
    review check_2028b2c6187d_46 e = .conflict ↔ conflictFacts check_2028b2c6187d_46 e :=
  conflict_iff check_2028b2c6187d_46 e
example : tests check_2028b2c6187d_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十八条（节选）　消费者权益保证金用于对消费者合法权益的保障，不得挪作他用。
直接禁止行为
-/
def check_ba7d9dd75abb_18 : Rule := ⟨.direct, "消费者权益保证金用于对消费者合法权益的保障，", "", "挪作他用"⟩
theorem rule_ba7d9dd75abb_18 (e : Evidence) :
    review check_ba7d9dd75abb_18 e = .conflict ↔ conflictFacts check_ba7d9dd75abb_18 e :=
  conflict_iff check_ba7d9dd75abb_18 e
example : tests check_ba7d9dd75abb_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十八条（节选）　城镇集中开发建设用地不得突破城镇开发边界。
直接禁止行为
-/
def check_a10de80f26eb_28 : Rule := ⟨.direct, "城镇集中开发建设用地", "", "突破城镇开发边界"⟩
theorem rule_a10de80f26eb_28 (e : Evidence) :
    review check_a10de80f26eb_28 e = .conflict ↔ conflictFacts check_a10de80f26eb_28 e :=
  conflict_iff check_a10de80f26eb_28 e
example : tests check_a10de80f26eb_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十九条（节选）　严格控制生态空间转换为城镇空间和农业空间，禁止生态保护红线内的生态空间违法转换为城镇空间和农业空间。
直接禁止行为
-/
def check_a10de80f26eb_29 : Rule := ⟨.direct, "严格控制生态空间转换为城镇空间和农业空间，", "", "生态保护红线内的生态空间违法转换为城镇空间和农业空间"⟩
theorem rule_a10de80f26eb_29 (e : Evidence) :
    review check_a10de80f26eb_29 e = .conflict ↔ conflictFacts check_a10de80f26eb_29 e :=
  conflict_iff check_a10de80f26eb_29 e
example : tests check_a10de80f26eb_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十九条（节选）　市、县（市）人民政府自然资源主管部门不得擅自改变作为国有建设用地使用权出让合同组成部分的规划条件。
擅自行为限制
-/
def check_a10de80f26eb_49 : Rule := ⟨.unilateral, "市、县（市）人民政府自然资源主管部门", "擅自", "改变作为国有建设用地使用权出让合同组成部分的规划条件"⟩
theorem rule_a10de80f26eb_49 (e : Evidence) :
    review check_a10de80f26eb_49 e = .conflict ↔ conflictFacts check_a10de80f26eb_49 e :=
  conflict_iff check_a10de80f26eb_49 e
example : tests check_a10de80f26eb_49 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第九条（节选）　商业网点的产权人或使用人未经商品流通管理部门批准不得改变其使用功能、减少使用面积。
须事先取得批准
-/
def check_fbce7f0e6a3a_9 : Rule := ⟨.prior .approval, "商业网点的产权人或使用人未经商品流通管理部门批准", "未经商品流通管理部门批准", "改变其使用功能、减少使用面积"⟩
theorem rule_fbce7f0e6a3a_9 (e : Evidence) :
    review check_fbce7f0e6a3a_9 e = .conflict ↔ conflictFacts check_fbce7f0e6a3a_9 e :=
  conflict_iff check_fbce7f0e6a3a_9 e
example : tests check_fbce7f0e6a3a_9 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三十六条（节选）　禁止擅自在城市道路、桥梁、隧道、广场、绿地、车站、码头等公共场所悬挂、散发或者张贴宣传品以及设置充气模型。
擅自行为限制
-/
def check_9298c057eda6_36 : Rule := ⟨.unilateral, "", "擅自", "在城市道路、桥梁、隧道、广场、绿地、车站、码头等公共场所悬挂、散发或者张贴宣传品以及设置充气模型"⟩
theorem rule_9298c057eda6_36 (e : Evidence) :
    review check_9298c057eda6_36 e = .conflict ↔ conflictFacts check_9298c057eda6_36 e :=
  conflict_iff check_9298c057eda6_36 e
example : tests check_9298c057eda6_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第三十七条（节选）　禁止在建筑物、构筑物外墙、楼道、电梯等公共区域涂写、刻画。
直接禁止行为
-/
def check_9298c057eda6_37 : Rule := ⟨.direct, "", "", "在建筑物、构筑物外墙、楼道、电梯等公共区域涂写、刻画"⟩
theorem rule_9298c057eda6_37 (e : Evidence) :
    review check_9298c057eda6_37 e = .conflict ↔ conflictFacts check_9298c057eda6_37 e :=
  conflict_iff check_9298c057eda6_37 e
example : tests check_9298c057eda6_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十一条（节选）　建筑垃圾消纳场不得受纳工业固体废物、有毒有害垃圾以及其他非建筑垃圾。
直接禁止行为
-/
def check_48e1b85af5a7_31 : Rule := ⟨.direct, "建筑垃圾消纳场", "", "受纳工业固体废物、有毒有害垃圾以及其他非建筑垃圾"⟩
theorem rule_48e1b85af5a7_31 (e : Evidence) :
    review check_48e1b85af5a7_31 e = .conflict ↔ conflictFacts check_48e1b85af5a7_31 e :=
  conflict_iff check_48e1b85af5a7_31 e
example : tests check_48e1b85af5a7_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十三条（节选）　生活垃圾处理费全部用于生活垃圾的收集、运输（中转）和处置的设施建设、维护和运行管理，任何单位和个人不得擅自减免、截留或者挪用。
擅自行为限制
-/
def check_48e1b85af5a7_33 : Rule := ⟨.unilateral, "生活垃圾处理费全部用于生活垃圾的收集、运输（中转）和处置的设施建设、维护和运行管理，任何单位和个人", "擅自", "减免、截留或者挪用"⟩
theorem rule_48e1b85af5a7_33 (e : Evidence) :
    review check_48e1b85af5a7_33 e = .conflict ↔ conflictFacts check_48e1b85af5a7_33 e :=
  conflict_iff check_48e1b85af5a7_33 e
example : tests check_48e1b85af5a7_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二十一条（节选）　任何单位或者组织未经批准不得将清单外事项交由网格协办或者代办。
须事先取得批准
-/
def check_39094a5725f9_21 : Rule := ⟨.prior .approval, "任何单位或者组织未经批准", "未经批准", "将清单外事项交由网格协办或者代办"⟩
theorem rule_39094a5725f9_21 (e : Evidence) :
    review check_39094a5725f9_21 e = .conflict ↔ conflictFacts check_39094a5725f9_21 e :=
  conflict_iff check_39094a5725f9_21 e
example : tests check_39094a5725f9_21 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第二十四条（节选）　市及区（市）县人民政府有关部门、乡镇人民政府、街道办事处不得要求居（村）民委员会承担清单以外的工作事项。
直接禁止行为
-/
def check_39094a5725f9_24 : Rule := ⟨.direct, "市及区（市）县人民政府有关部门、乡镇人民政府、街道办事处", "", "要求居（村）民委员会承担清单以外的工作事项"⟩
theorem rule_39094a5725f9_24 (e : Evidence) :
    review check_39094a5725f9_24 e = .conflict ↔ conflictFacts check_39094a5725f9_24 e :=
  conflict_iff check_39094a5725f9_24 e
example : tests check_39094a5725f9_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第七条（节选）　机动车辆在原水输水管道、暗渠上方行驶，不得违反限重规定。
直接禁止行为
-/
def check_f432d589e71f_7 : Rule := ⟨.direct, "机动车辆在原水输水管道、暗渠上方行驶，", "", "违反限重规定"⟩
theorem rule_f432d589e71f_7 (e : Evidence) :
    review check_f432d589e71f_7 e = .conflict ↔ conflictFacts check_f432d589e71f_7 e :=
  conflict_iff check_f432d589e71f_7 e
example : tests check_f432d589e71f_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十四条（节选）　禁止过度包装。
直接禁止行为
-/
def check_97356cbeecd9_14 : Rule := ⟨.direct, "", "", "过度包装"⟩
theorem rule_97356cbeecd9_14 (e : Evidence) :
    review check_97356cbeecd9_14 e = .conflict ↔ conflictFacts check_97356cbeecd9_14 e :=
  conflict_iff check_97356cbeecd9_14 e
example : tests check_97356cbeecd9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十六条（节选）　禁止生产黏土砖。
直接禁止行为
-/
def check_97356cbeecd9_16 : Rule := ⟨.direct, "", "", "生产黏土砖"⟩
theorem rule_97356cbeecd9_16 (e : Evidence) :
    review check_97356cbeecd9_16 e = .conflict ↔ conflictFacts check_97356cbeecd9_16 e :=
  conflict_iff check_97356cbeecd9_16 e
example : tests check_97356cbeecd9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十条（节选）　公共机构建筑装修完成后八年内能够正常使用的，不得再次装修。
直接禁止行为
-/
def check_97356cbeecd9_20 : Rule := ⟨.direct, "公共机构建筑装修完成后八年内能够正常使用的，", "", "再次装修"⟩
theorem rule_97356cbeecd9_20 (e : Evidence) :
    review check_97356cbeecd9_20 e = .conflict ↔ conflictFacts check_97356cbeecd9_20 e :=
  conflict_iff check_97356cbeecd9_20 e
example : tests check_97356cbeecd9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第十条（节选）　广告的经营者和发布者不得设计、制作、代理和发布内容不实、证明文件不全的技术商品广告。
直接禁止行为
-/
def check_24e467591258_10 : Rule := ⟨.direct, "广告的经营者和发布者", "", "设计、制作、代理和发布内容不实、证明文件不全的技术商品广告"⟩
theorem rule_24e467591258_10 (e : Evidence) :
    review check_24e467591258_10 e = .conflict ↔ conflictFacts check_24e467591258_10 e :=
  conflict_iff check_24e467591258_10 e
example : tests check_24e467591258_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第十一条（节选）　禁止非法转让、出租、炒买炒卖墓（格）位。
直接禁止行为
-/
def check_e2dbbb55ca39_11 : Rule := ⟨.direct, "", "", "非法转让、出租、炒买炒卖墓（格）位"⟩
theorem rule_e2dbbb55ca39_11 (e : Evidence) :
    review check_e2dbbb55ca39_11 e = .conflict ↔ conflictFacts check_e2dbbb55ca39_11 e :=
  conflict_iff check_e2dbbb55ca39_11 e
example : tests check_e2dbbb55ca39_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十六条（节选）　禁止将骨灰装棺再葬。
直接禁止行为
-/
def check_e2dbbb55ca39_26 : Rule := ⟨.direct, "", "", "将骨灰装棺再葬"⟩
theorem rule_e2dbbb55ca39_26 (e : Evidence) :
    review check_e2dbbb55ca39_26 e = .conflict ↔ conflictFacts check_e2dbbb55ca39_26 e :=
  conflict_iff check_e2dbbb55ca39_26 e
example : tests check_e2dbbb55ca39_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第三十二条（节选）　禁止制造、销售、运输封建迷信殡葬用品和棺材等土葬用品。
直接禁止行为
-/
def check_e2dbbb55ca39_32 : Rule := ⟨.direct, "", "", "制造、销售、运输封建迷信殡葬用品和棺材等土葬用品"⟩
theorem rule_e2dbbb55ca39_32 (e : Evidence) :
    review check_e2dbbb55ca39_32 e = .conflict ↔ conflictFacts check_e2dbbb55ca39_32 e :=
  conflict_iff check_e2dbbb55ca39_32 e
example : tests check_e2dbbb55ca39_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十条（节选）　在未划定水功能区的水域进行开发利用活动，不得影响相邻水功能区的使用功能。
直接禁止行为
-/
def check_0e48293ea89e_20 : Rule := ⟨.direct, "在未划定水功能区的水域进行开发利用活动，", "", "影响相邻水功能区的使用功能"⟩
theorem rule_0e48293ea89e_20 (e : Evidence) :
    review check_0e48293ea89e_20 e = .conflict ↔ conflictFacts check_0e48293ea89e_20 e :=
  conflict_iff check_0e48293ea89e_20 e
example : tests check_0e48293ea89e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十九条（节选）　在海域使用权争议解决前，任何一方不得改变海域使用现状。
直接禁止行为
-/
def check_b0d9c219fc9c_29 : Rule := ⟨.direct, "在海域使用权争议解决前，任何一方", "", "改变海域使用现状"⟩
theorem rule_b0d9c219fc9c_29 (e : Evidence) :
    review check_b0d9c219fc9c_29 e = .conflict ↔ conflictFacts check_b0d9c219fc9c_29 e :=
  conflict_iff check_b0d9c219fc9c_29 e
example : tests check_b0d9c219fc9c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第五十七条（节选）　物业服务人代收代缴供水、供电、供气、通信、有线电视等费用，不得向业主收取手续费等额外费用。
直接禁止行为
-/
def check_588eaf6617b7_57 : Rule := ⟨.direct, "物业服务人代收代缴供水、供电、供气、通信、有线电视等费用，", "", "向业主收取手续费等额外费用"⟩
theorem rule_588eaf6617b7_57 (e : Evidence) :
    review check_588eaf6617b7_57 e = .conflict ↔ conflictFacts check_588eaf6617b7_57 e :=
  conflict_iff check_588eaf6617b7_57 e
example : tests check_588eaf6617b7_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第六条（节选）　严禁在特种海产品种质资源保护区内投放外来同类苗种。
直接禁止行为
-/
def check_dd30426d3c99_6 : Rule := ⟨.direct, "", "", "在特种海产品种质资源保护区内投放外来同类苗种"⟩
theorem rule_dd30426d3c99_6 (e : Evidence) :
    review check_dd30426d3c99_6 e = .conflict ↔ conflictFacts check_dd30426d3c99_6 e :=
  conflict_iff check_dd30426d3c99_6 e
example : tests check_dd30426d3c99_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第七条（节选）　严禁在禁渔期内采捕特种海产品。
直接禁止行为
-/
def check_dd30426d3c99_7 : Rule := ⟨.direct, "", "", "在禁渔期内采捕特种海产品"⟩
theorem rule_dd30426d3c99_7 (e : Evidence) :
    review check_dd30426d3c99_7 e = .conflict ↔ conflictFacts check_dd30426d3c99_7 e :=
  conflict_iff check_dd30426d3c99_7 e
example : tests check_dd30426d3c99_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第九条（节选）　特种海产品专项捕捞许可证，不得买卖、出租或者以其他形式非法转让。
直接禁止行为
-/
def check_dd30426d3c99_9 : Rule := ⟨.direct, "特种海产品专项捕捞许可证，", "", "买卖、出租或者以其他形式非法转让"⟩
theorem rule_dd30426d3c99_9 (e : Evidence) :
    review check_dd30426d3c99_9 e = .conflict ↔ conflictFacts check_dd30426d3c99_9 e :=
  conflict_iff check_dd30426d3c99_9 e
example : tests check_dd30426d3c99_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十四条（节选）　增养殖海域使用权争议解决之前，任何一方不得破坏增养殖生产。
直接禁止行为
-/
def check_dd30426d3c99_14 : Rule := ⟨.direct, "增养殖海域使用权争议解决之前，任何一方", "", "破坏增养殖生产"⟩
theorem rule_dd30426d3c99_14 (e : Evidence) :
    review check_dd30426d3c99_14 e = .conflict ↔ conflictFacts check_dd30426d3c99_14 e :=
  conflict_iff check_dd30426d3c99_14 e
example : tests check_dd30426d3c99_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十七条（节选）　任何单位和个人不得偷捕、抢夺增养殖海域的特种海产品；
直接禁止行为
-/
def check_dd30426d3c99_17 : Rule := ⟨.direct, "任何单位和个人", "", "偷捕、抢夺增养殖海域的特种海产品"⟩
theorem rule_dd30426d3c99_17 (e : Evidence) :
    review check_dd30426d3c99_17 e = .conflict ↔ conflictFacts check_dd30426d3c99_17 e :=
  conflict_iff check_dd30426d3c99_17 e
example : tests check_dd30426d3c99_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第六十二条（节选）　评价不得向排污单位收取费用。
直接禁止行为
-/
def check_320925f3caed_62 : Rule := ⟨.direct, "评价", "", "向排污单位收取费用"⟩
theorem rule_320925f3caed_62 (e : Evidence) :
    review check_320925f3caed_62 e = .conflict ↔ conflictFacts check_320925f3caed_62 e :=
  conflict_iff check_320925f3caed_62 e
example : tests check_320925f3caed_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十五条（节选）　餐饮服务提供者和餐饮配送服务提供者不得主动向消费者提供一次性筷子、调羹等餐具。
直接禁止行为
-/
def check_4f9a76a581cd_25 : Rule := ⟨.direct, "餐饮服务提供者和餐饮配送服务提供者", "", "主动向消费者提供一次性筷子、调羹等餐具"⟩
theorem rule_4f9a76a581cd_25 (e : Evidence) :
    review check_4f9a76a581cd_25 e = .conflict ↔ conflictFacts check_4f9a76a581cd_25 e :=
  conflict_iff check_4f9a76a581cd_25 e
example : tests check_4f9a76a581cd_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第十三条（节选）　不得建设畜禽养殖场、养殖小区的区域依照法律法规和国家、省有关规定执行。
直接禁止行为
-/
def check_2ee7efad73e6_13 : Rule := ⟨.direct, "", "", "建设畜禽养殖场、养殖小区的区域依照法律法规和国家、省有关规定执行"⟩
theorem rule_2ee7efad73e6_13 (e : Evidence) :
    review check_2ee7efad73e6_13 e = .conflict ↔ conflictFacts check_2ee7efad73e6_13 e :=
  conflict_iff check_2ee7efad73e6_13 e
example : tests check_2ee7efad73e6_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十五条（节选）　具备通信线路入地条件的，无正当理由不得建设架空通信线路。
直接禁止行为
-/
def check_b27b22a96bca_15 : Rule := ⟨.direct, "具备通信线路入地条件的，无正当理由", "", "建设架空通信线路"⟩
theorem rule_b27b22a96bca_15 (e : Evidence) :
    review check_b27b22a96bca_15 e = .conflict ↔ conflictFacts check_b27b22a96bca_15 e :=
  conflict_iff check_b27b22a96bca_15 e
example : tests check_b27b22a96bca_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十五条（节选）　不得砍伐风景名胜区内的林木；
直接禁止行为
-/
def check_5dda7c4c56ac_15 : Rule := ⟨.direct, "", "", "砍伐风景名胜区内的林木"⟩
theorem rule_5dda7c4c56ac_15 (e : Evidence) :
    review check_5dda7c4c56ac_15 e = .conflict ↔ conflictFacts check_5dda7c4c56ac_15 e :=
  conflict_iff check_5dda7c4c56ac_15 e
example : tests check_5dda7c4c56ac_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
