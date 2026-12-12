import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第七条（节选）　城市管理部门应当定期组织开展停车场的资源普查，
周期办理
-/
def check_4110ab6fce75_7 : Rule := ⟨.period, "城市管理部门", "定期", "组织开展停车场的资源普查"⟩
theorem rule_4110ab6fce75_7 (e : Evidence) :
    review check_4110ab6fce75_7 e = .complete ↔ fulfilled check_4110ab6fce75_7 e :=
  complete_iff check_4110ab6fce75_7 e
example : tests check_4110ab6fce75_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第二十六条（节选）　道路停车泊位评估调整、撤除情况应当及时向社会公布。
及时办理
-/
def check_4110ab6fce75_26 : Rule := ⟨.time, "道路停车泊位评估调整、撤除情况", "及时", "向社会公布"⟩
theorem rule_4110ab6fce75_26 (e : Evidence) :
    review check_4110ab6fce75_26 e = .complete ↔ fulfilled check_4110ab6fce75_26 e :=
  complete_iff check_4110ab6fce75_26 e
example : tests check_4110ab6fce75_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第二十条（节选）　开办者应当及时维修、维护农贸市场内的通风、采光、给排水、消防、供电、卫生、停车等基础设施，
及时办理
-/
def check_9e8259f8f749_20 : Rule := ⟨.time, "开办者", "及时", "维修、维护农贸市场内的通风、采光、给排水、消防、供电、卫生、停车等基础设施"⟩
theorem rule_9e8259f8f749_20 (e : Evidence) :
    review check_9e8259f8f749_20 e = .complete ↔ fulfilled check_9e8259f8f749_20 e :=
  complete_iff check_9e8259f8f749_20 e
example : tests check_9e8259f8f749_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第五条（节选）　物业服务人对物业管理区域内发生违法或者违反管理规约的养犬行为应当及时劝阻、制止；
及时办理
-/
def check_ac45902f3a66_5 : Rule := ⟨.time, "物业服务人对物业管理区域内发生违法或者违反管理规约的养犬行为", "及时", "劝阻、制止"⟩
theorem rule_ac45902f3a66_5 (e : Evidence) :
    review check_ac45902f3a66_5 e = .complete ↔ fulfilled check_ac45902f3a66_5 e :=
  complete_iff check_ac45902f3a66_5 e
example : tests check_ac45902f3a66_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第十四条（节选）　犬只伤害他人的，养犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_ac45902f3a66_14 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_ac45902f3a66_14 (e : Evidence) :
    review check_ac45902f3a66_14 e = .complete ↔ fulfilled check_ac45902f3a66_14 e :=
  complete_iff check_ac45902f3a66_14 e
example : tests check_ac45902f3a66_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十一条（节选）　经自治区人民代表大会常务委员会批准的地方性法规，应当及时在市人民代表大会常务委员会公报、本级人民代表大会网站和常务委员会指定的报纸刊载。
及时办理
-/
def check_43791976b6d3_61 : Rule := ⟨.time, "经自治区人民代表大会常务委员会批准的地方性法规，", "及时", "在市人民代表大会常务委员会公报、本级人民代表大会网站和常务委员会指定的报纸刊载"⟩
theorem rule_43791976b6d3_61 (e : Evidence) :
    review check_43791976b6d3_61 e = .complete ↔ fulfilled check_43791976b6d3_61 e :=
  complete_iff check_43791976b6d3_61 e
example : tests check_43791976b6d3_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告上一年度饮用水水源保护工作情况。
逐年办理
-/
def check_6f5d7de4f754_10 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告上一年度饮用水水源保护工作情况"⟩
theorem rule_6f5d7de4f754_10 (e : Evidence) :
    review check_6f5d7de4f754_10 e = .complete ↔ fulfilled check_6f5d7de4f754_10 e :=
  complete_iff check_6f5d7de4f754_10 e
example : tests check_6f5d7de4f754_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十一条（节选）　市、县（区）人民政府应当依照法律、法规的规定对饮用水水源一级、二级、准保护区，
依指定依据办理
-/
def check_6f5d7de4f754_21 : Rule := ⟨.basis, "市、县（区）人民政府", "依照法律、法规的规定", "对饮用水水源一级、二级、准保护区"⟩
theorem rule_6f5d7de4f754_21 (e : Evidence) :
    review check_6f5d7de4f754_21 e = .complete ↔ fulfilled check_6f5d7de4f754_21 e :=
  complete_iff check_6f5d7de4f754_21 e
example : tests check_6f5d7de4f754_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
