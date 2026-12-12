import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第八条（节选）　市、旗区人民政府编制本行政区域有关规划，应当根据文物保护的需要，事先由有关部门会同文物行政部门商定本行政区域内不可移动文物的保护措施，并纳入规划。
并列行为核对
-/
def check_d45f46b5e009_8 : Rule := ⟨"市、旗区人民政府编制本行政区域有关规划，", "根据文物保护的需要，事先由有关部门会同文物行政部门商定本行政区域内不可移动文物的保护措施", .none, "纳入规划"⟩
theorem rule_d45f46b5e009_8 (e : Evidence) :
    review check_d45f46b5e009_8 e = .met ↔ fulfilled check_d45f46b5e009_8 e :=
  met_iff check_d45f46b5e009_8 e
example : tests check_d45f46b5e009_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289e72b06bd2
原文节选
第十条（节选）　市、旗区人民政府文物行政部门应当开展不可移动文物的调查、认定、登记和公布工作，根据需要制定本级不可移动文物的具体保护措施，向同级人民政府报告，并公告施行。
并列行为核对
-/
def check_d45f46b5e009_10 : Rule := ⟨"市、旗区人民政府文物行政部门", "开展不可移动文物的调查、认定、登记和公布工作，根据需要制定本级不可移动文物的具体保护措施，向同级人民政府报告", .none, "公告施行"⟩
theorem rule_d45f46b5e009_10 (e : Evidence) :
    review check_d45f46b5e009_10 e = .met ↔ fulfilled check_d45f46b5e009_10 e :=
  met_iff check_d45f46b5e009_10 e
example : tests check_d45f46b5e009_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第八条（节选）　市、旗区人民政府教育主管部门应当会同自然资源部门，至少每三年对中小学校、幼儿园布局专项规划实施情况进行一次评估，并向本级人民政府提交评估报告。
并列行为核对
-/
def check_b76a7efce8a9_8 : Rule := ⟨"市、旗区人民政府教育主管部门", "会同自然资源部门，至少每三年对中小学校、幼儿园布局专项规划实施情况进行一次评估", .none, "向本级人民政府提交评估报告"⟩
theorem rule_b76a7efce8a9_8 (e : Evidence) :
    review check_b76a7efce8a9_8 e = .met ↔ fulfilled check_b76a7efce8a9_8 e :=
  met_iff check_b76a7efce8a9_8 e
example : tests check_b76a7efce8a9_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十一条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_9a8ce6c14dde_61 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_9a8ce6c14dde_61 (e : Evidence) :
    review check_9a8ce6c14dde_61 e = .met ↔ fulfilled check_9a8ce6c14dde_61 e :=
  met_iff check_9a8ce6c14dde_61 e
example : tests check_9a8ce6c14dde_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第十三条（节选）　公共停车场建设应当按照无障碍设施工程建设标准设置无障碍停车泊位，并设置显著标志标识。
并列行为核对
-/
def check_445459cded0a_13 : Rule := ⟨"公共停车场建设", "按照无障碍设施工程建设标准设置无障碍停车泊位", .none, "设置显著标志标识"⟩
theorem rule_445459cded0a_13 (e : Evidence) :
    review check_445459cded0a_13 e = .met ↔ fulfilled check_445459cded0a_13 e :=
  met_iff check_445459cded0a_13 e
example : tests check_445459cded0a_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第四十四条（节选）　市、旗区人民政府应当对符合条件的养老机构给予建设、运营补贴，对提供居家社区养老服务的社会组织给予运营补贴，并逐步提高补贴标准。
并列行为核对
-/
def check_9f28d338bd12_44 : Rule := ⟨"市、旗区人民政府", "对符合条件的养老机构给予建设、运营补贴，对提供居家社区养老服务的社会组织给予运营补贴", .none, "逐步提高补贴标准"⟩
theorem rule_9f28d338bd12_44 (e : Evidence) :
    review check_9f28d338bd12_44 e = .met ↔ fulfilled check_9f28d338bd12_44 e :=
  met_iff check_9f28d338bd12_44 e
example : tests check_9f28d338bd12_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十四条（节选）　旗区人民政府城市园林绿化主管部门应当对本行政区域内城市规划区的绿地建设进行监督检查并给予技术指导。
并列行为核对
-/
def check_0e45be31b32d_14 : Rule := ⟨"旗区人民政府城市园林绿化主管部门", "对本行政区域内城市规划区的绿地建设进行监督检查", .none, "给予技术指导"⟩
theorem rule_0e45be31b32d_14 (e : Evidence) :
    review check_0e45be31b32d_14 e = .met ↔ fulfilled check_0e45be31b32d_14 e :=
  met_iff check_0e45be31b32d_14 e
example : tests check_0e45be31b32d_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第十六条（节选）　城市内河、湖等水体周围以及铁路、公路两侧应当按照规划和技术规范绿化，并符合河道防洪、铁路、公路安全运输等要求。
并列行为核对
-/
def check_0e45be31b32d_16 : Rule := ⟨"城市内河、湖等水体周围以及铁路、公路两侧", "按照规划和技术规范绿化", .none, "符合河道防洪、铁路、公路安全运输等要求"⟩
theorem rule_0e45be31b32d_16 (e : Evidence) :
    review check_0e45be31b32d_16 e = .met ↔ fulfilled check_0e45be31b32d_16 e :=
  met_iff check_0e45be31b32d_16 e
example : tests check_0e45be31b32d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四十二条（节选）　矿山、填埋场和消纳场应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_b092dfed780c_42 : Rule := ⟨"矿山、填埋场和消纳场", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_b092dfed780c_42 (e : Evidence) :
    review check_b092dfed780c_42 e = .met ↔ fulfilled check_b092dfed780c_42 e :=
  met_iff check_b092dfed780c_42 e
example : tests check_b092dfed780c_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十条（节选）　天然气开发单位应当制定突发生态环境事件应急预案并报生态环境主管部门备案；
并列行为核对
-/
def check_f22cbfba19cb_10 : Rule := ⟨"天然气开发单位", "制定突发生态环境事件应急预案", .none, "报生态环境主管部门备案"⟩
theorem rule_f22cbfba19cb_10 (e : Evidence) :
    review check_f22cbfba19cb_10 e = .met ↔ fulfilled check_f22cbfba19cb_10 e :=
  met_iff check_f22cbfba19cb_10 e
example : tests check_f22cbfba19cb_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十八条（节选）　治理任务完成后，经验收合格的，应当发给治理合格证明文件并明确后续管护责任主体和管护模式；
并列行为核对
-/
def check_d1405020d9d6_18 : Rule := ⟨"治理任务完成后，经验收合格的，", "发给治理合格证明文件", .none, "明确后续管护责任主体和管护模式"⟩
theorem rule_d1405020d9d6_18 (e : Evidence) :
    review check_d1405020d9d6_18 e = .met ↔ fulfilled check_d1405020d9d6_18 e :=
  met_iff check_d1405020d9d6_18 e
example : tests check_d1405020d9d6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第二十八条（节选）　市、旗区应当开展文明城市、文明村镇、文明单位、文明家庭、文明校园、道德模范、身边好人、优秀志愿者、美德少年等精神文明创建评选工作，并按照有关规定表彰奖励。
并列行为核对
-/
def check_23258f84f155_28 : Rule := ⟨"市、旗区", "开展文明城市、文明村镇、文明单位、文明家庭、文明校园、道德模范、身边好人、优秀志愿者、美德少年等精神文明创建评选工作", .none, "按照有关规定表彰奖励"⟩
theorem rule_23258f84f155_28 (e : Evidence) :
    review check_23258f84f155_28 e = .met ↔ fulfilled check_23258f84f155_28 e :=
  met_iff check_23258f84f155_28 e
example : tests check_23258f84f155_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十九条（节选）　智能网联汽车以及功能型无人车的应用主体应当对智能网联汽车、自动驾驶系统和其他涉及安全的设施设备进行出行前检查和定期维护，及时消除安全隐患，并按照有关规定对车辆进行安全技术检验。
并列行为核对
-/
def check_f34818534d4b_39 : Rule := ⟨"智能网联汽车以及功能型无人车的应用主体", "对智能网联汽车、自动驾驶系统和其他涉及安全的设施设备进行出行前检查和定期维护，及时消除安全隐患", .none, "按照有关规定对车辆进行安全技术检验"⟩
theorem rule_f34818534d4b_39 (e : Evidence) :
    review check_f34818534d4b_39 e = .met ↔ fulfilled check_f34818534d4b_39 e :=
  met_iff check_f34818534d4b_39 e
example : tests check_f34818534d4b_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十条（节选）　智能网联汽车以及功能型无人车的应用主体在应用活动中，应当提前向搭载货物的所有人、管理人和搭载人员告知风险，并采取必要安全措施。
并列行为核对
-/
def check_f34818534d4b_40 : Rule := ⟨"智能网联汽车以及功能型无人车的应用主体在应用活动中，", "提前向搭载货物的所有人、管理人和搭载人员告知风险", .none, "采取必要安全措施"⟩
theorem rule_f34818534d4b_40 (e : Evidence) :
    review check_f34818534d4b_40 e = .met ↔ fulfilled check_f34818534d4b_40 e :=
  met_iff check_f34818534d4b_40 e
example : tests check_f34818534d4b_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十六条（节选）　使用权人通过水权转让获得水指标的，市、旗区人民政府水行政主管部门在处置回收其闲置水指标时，应当从已缴费用中扣除占用水指标期间的节水工程建设和运行维护等费用，并返还剩余部分。
并列行为核对
-/
def check_50b22565abb8_26 : Rule := ⟨"使用权人通过水权转让获得水指标的，市、旗区人民政府水行政主管部门在处置回收其闲置水指标时，", "从已缴费用中扣除占用水指标期间的节水工程建设和运行维护等费用", .none, "返还剩余部分"⟩
theorem rule_50b22565abb8_26 (e : Evidence) :
    review check_50b22565abb8_26 e = .met ↔ fulfilled check_50b22565abb8_26 e :=
  met_iff check_50b22565abb8_26 e
example : tests check_50b22565abb8_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第二十条（节选）　因城市管理、工程建设等原因，确需挖掘、拆除、改动、占用海绵城市设施及其配套监测设施的，建设单位应当按照管理权限报经市、旗区人民政府住房和城乡建设等相关主管部门同意，并承担恢复、改建等相关费用。
并列行为核对
-/
def check_3c3d3079b2da_20 : Rule := ⟨"因城市管理、工程建设等原因，确需挖掘、拆除、改动、占用海绵城市设施及其配套监测设施的，建设单位", "按照管理权限报经市、旗区人民政府住房和城乡建设等相关主管部门同意", .none, "承担恢复、改建等相关费用"⟩
theorem rule_3c3d3079b2da_20 (e : Evidence) :
    review check_3c3d3079b2da_20 e = .met ↔ fulfilled check_3c3d3079b2da_20 e :=
  met_iff check_3c3d3079b2da_20 e
example : tests check_3c3d3079b2da_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十七条（节选）　石油、天然气矿山应当对技术关闭井、报废井实施安全封堵，并将相关资料报旗区人民政府自然资源、生态环境主管部门备案。
并列行为核对
-/
def check_4a2dd4f781f3_27 : Rule := ⟨"石油、天然气矿山", "对技术关闭井、报废井实施安全封堵", .none, "将相关资料报旗区人民政府自然资源、生态环境主管部门备案"⟩
theorem rule_4a2dd4f781f3_27 (e : Evidence) :
    review check_4a2dd4f781f3_27 e = .met ↔ fulfilled check_4a2dd4f781f3_27 e :=
  met_iff check_4a2dd4f781f3_27 e
example : tests check_4a2dd4f781f3_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第八条（节选）　市、旗区人民政府水行政主管部门应当按照管理权限会同有关部门组织编制本行政区域内的河道防洪、河道岸线、河道采砂等专业规划，报本级人民政府批准，并报上一级人民政府水行政主管部门备案。
并列行为核对
-/
def check_149fc2916d13_8 : Rule := ⟨"市、旗区人民政府水行政主管部门", "按照管理权限会同有关部门组织编制本行政区域内的河道防洪、河道岸线、河道采砂等专业规划，报本级人民政府批准", .none, "报上一级人民政府水行政主管部门备案"⟩
theorem rule_149fc2916d13_8 (e : Evidence) :
    review check_149fc2916d13_8 e = .met ↔ fulfilled check_149fc2916d13_8 e :=
  met_iff check_149fc2916d13_8 e
example : tests check_149fc2916d13_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
