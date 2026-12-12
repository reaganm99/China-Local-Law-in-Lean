import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第十三条（节选）　老年人体育组织应当根据自身特点，因地制宜地组织老年人开展形式多样的健身活动。
遵照依据核对
-/
def check_786d8fad970a_13 : Rule := ⟨"老年人体育组织", .source, "根据", "自身特点", "因地制宜地组织老年人开展形式多样的健身活动"⟩
theorem rule_786d8fad970a_13 (e : Evidence) :
    review check_786d8fad970a_13 e = .met ↔ fulfilled check_786d8fad970a_13 e :=
  met_iff check_786d8fad970a_13 e
example : tests check_786d8fad970a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十二条（节选）　公园应当按照依法批准的土地用途和规划进行建设。
遵照依据核对
-/
def check_d3134a3c0314_12 : Rule := ⟨"公园", .source, "按照", "依法批准的土地用途和规划", "进行建设"⟩
theorem rule_d3134a3c0314_12 (e : Evidence) :
    review check_d3134a3c0314_12 e = .met ↔ fulfilled check_d3134a3c0314_12 e :=
  met_iff check_d3134a3c0314_12 e
example : tests check_d3134a3c0314_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十七条（节选）　公共厕所、停车场、果皮箱、园灯、路标、导游牌、监控等公用设施应当按照规定设置。
遵照依据核对
-/
def check_d3134a3c0314_17 : Rule := ⟨"公共厕所、停车场、果皮箱、园灯、路标、导游牌、监控等公用设施", .source, "按照", "规定", "设置"⟩
theorem rule_d3134a3c0314_17 (e : Evidence) :
    review check_d3134a3c0314_17 e = .met ↔ fulfilled check_d3134a3c0314_17 e :=
  met_iff check_d3134a3c0314_17 e
example : tests check_d3134a3c0314_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第十九条（节选）　公园内的餐厅、茶座、咖啡厅、商亭等配套商业服务设施应当按照规划要求设置，
遵照依据核对
-/
def check_d3134a3c0314_19 : Rule := ⟨"公园内的餐厅、茶座、咖啡厅、商亭等配套商业服务设施", .source, "按照", "规划要求", "设置"⟩
theorem rule_d3134a3c0314_19 (e : Evidence) :
    review check_d3134a3c0314_19 e = .met ↔ fulfilled check_d3134a3c0314_19 e :=
  met_iff check_d3134a3c0314_19 e
example : tests check_d3134a3c0314_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十六条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_0246cfbb068a_26 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_0246cfbb068a_26 (e : Evidence) :
    review check_0246cfbb068a_26 e = .met ↔ fulfilled check_0246cfbb068a_26 e :=
  met_iff check_0246cfbb068a_26 e
example : tests check_0246cfbb068a_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十七条（节选）　报纸、广播、电视、新闻网站等新闻媒体应当通过生动有效的形式，宣传城市文明建设成就，
明示途径核对
-/
def check_bae0ef3174bd_17 : Rule := ⟨"报纸、广播、电视、新闻网站等新闻媒体", .means, "通过", "生动有效的形式", "宣传城市文明建设成就"⟩
theorem rule_bae0ef3174bd_17 (e : Evidence) :
    review check_bae0ef3174bd_17 e = .met ↔ fulfilled check_bae0ef3174bd_17 e :=
  met_iff check_bae0ef3174bd_17 e
example : tests check_bae0ef3174bd_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十五条（节选）　在文物保护单位的建设控制地带内新建、改建、扩建建筑物、构筑物，其高度、体量、色调等应当与该文物保护单位的风貌相协调，
协调关系核对
-/
def check_02008b6a3c1d_15 : Rule := ⟨"在文物保护单位的建设控制地带内新建、改建、扩建建筑物、构筑物，其高度、体量、色调等", .relation, "与", "该文物保护单位的风貌", "相协调"⟩
theorem rule_02008b6a3c1d_15 (e : Evidence) :
    review check_02008b6a3c1d_15 e = .met ↔ fulfilled check_02008b6a3c1d_15 e :=
  met_iff check_02008b6a3c1d_15 e
example : tests check_02008b6a3c1d_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十一条（节选）　市、县（区）人民政府住房城乡建设部门应当按照停车设施专项规划，将公共停车场建设纳入年度城市规划建设管理计划，
遵照依据核对
-/
def check_59751a7ced43_11 : Rule := ⟨"市、县（区）人民政府住房城乡建设部门", .source, "按照", "停车设施专项规划", "将公共停车场建设纳入年度城市规划建设管理计划"⟩
theorem rule_59751a7ced43_11 (e : Evidence) :
    review check_59751a7ced43_11 e = .met ↔ fulfilled check_59751a7ced43_11 e :=
  met_iff check_59751a7ced43_11 e
example : tests check_59751a7ced43_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十八条（节选）　智慧停车管理平台应当根据城市管理的需要，适时接入日照城市大脑。
遵照依据核对
-/
def check_59751a7ced43_28 : Rule := ⟨"智慧停车管理平台", .source, "根据", "城市管理的需要", "适时接入日照城市大脑"⟩
theorem rule_59751a7ced43_28 (e : Evidence) :
    review check_59751a7ced43_28 e = .met ↔ fulfilled check_59751a7ced43_28 e :=
  met_iff check_59751a7ced43_28 e
example : tests check_59751a7ced43_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240f72da6911
原文节选
第二十六条（节选）　临海建筑物、构筑物等应当与自然环境、整体风貌相协调，
协调关系核对
-/
def check_12cac828da32_26 : Rule := ⟨"临海建筑物、构筑物等", .relation, "与", "自然环境、整体风貌", "相协调"⟩
theorem rule_12cac828da32_26 (e : Evidence) :
    review check_12cac828da32_26 e = .met ↔ fulfilled check_12cac828da32_26 e :=
  met_iff check_12cac828da32_26 e
example : tests check_12cac828da32_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第二十条（节选）　海洋牧场平台应当按照规定的用途使用，
遵照依据核对
-/
def check_8be92b1744b7_20 : Rule := ⟨"海洋牧场平台", .source, "按照", "规定的用途", "使用"⟩
theorem rule_8be92b1744b7_20 (e : Evidence) :
    review check_8be92b1744b7_20 e = .met ↔ fulfilled check_8be92b1744b7_20 e :=
  met_iff check_8be92b1744b7_20 e
example : tests check_8be92b1744b7_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第九条（节选）　物业服务区域应当根据建设用地规划许可证确定的红线范围，综合考虑建筑物的规模、物业共用设施设备、社区建设等因素划分。
遵照依据核对
-/
def check_72c390d7a7aa_9 : Rule := ⟨"物业服务区域", .source, "根据", "建设用地规划许可证确定的红线范围", "综合考虑建筑物的规模、物业共用设施设备、社区建设等因素划分"⟩
theorem rule_72c390d7a7aa_9 (e : Evidence) :
    review check_72c390d7a7aa_9 e = .met ↔ fulfilled check_72c390d7a7aa_9 e :=
  met_iff check_72c390d7a7aa_9 e
example : tests check_72c390d7a7aa_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第十八条（节选）　市人民政府和东港区人民政府、山海天管委会应当采取退养还滩、滨海湿地恢复和盐碱化土地复湿等措施，加强阳光海岸范围内的湿地生态修复。
明示途径核对
-/
def check_1fb9812f3fb9_18 : Rule := ⟨"市人民政府和东港区人民政府、山海天管委会", .means, "采取", "退养还滩、滨海湿地恢复和盐碱化土地复湿等措施", "加强阳光海岸范围内的湿地生态修复"⟩
theorem rule_1fb9812f3fb9_18 (e : Evidence) :
    review check_1fb9812f3fb9_18 e = .met ↔ fulfilled check_1fb9812f3fb9_18 e :=
  met_iff check_1fb9812f3fb9_18 e
example : tests check_1fb9812f3fb9_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
