import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第四条（节选）　本市养犬管理实行重点管理区和一般管理区分区管理。
制度运行与推行核对
-/
def check_c6901a439bd2_4 : Rule :=
  ⟨"本市养犬管理", .stated, "", .operate, none, "重点管理区和一般管理区分区管理"⟩
theorem rule_c6901a439bd2_4 (e : Evidence) :
    review check_c6901a439bd2_4 e = .matched ↔ confirmed check_c6901a439bd2_4 e :=
  matched_iff check_c6901a439bd2_4 e
example : tests check_c6901a439bd2_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第七十一条（节选）　本市建立养老服务市场失信惩戒机制，
制度建设动作核对
-/
def check_44df46b30abd_71 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "养老服务市场失信惩戒机制"⟩
theorem rule_44df46b30abd_71 (e : Evidence) :
    review check_44df46b30abd_71 e = .matched ↔ confirmed check_44df46b30abd_71 e :=
  matched_iff check_44df46b30abd_71 e
example : tests check_44df46b30abd_71 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第九条（节选）　市、区人民政府建立公众参与制度，
制度建设动作核对
-/
def check_052e8e0f0cf3_9 : Rule :=
  ⟨"市、区人民政府", .stated, "", .establish, none, "公众参与制度"⟩
theorem rule_052e8e0f0cf3_9 (e : Evidence) :
    review check_052e8e0f0cf3_9 e = .matched ↔ confirmed check_052e8e0f0cf3_9 e :=
  matched_iff check_052e8e0f0cf3_9 e
example : tests check_052e8e0f0cf3_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第六条（节选）　本市建立健全城市更新公众参与机制，
制度建立和完善分项核对
-/
def check_88e8154fb0b1_6 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "城市更新公众参与机制"⟩
theorem rule_88e8154fb0b1_6 (e : Evidence) :
    review check_88e8154fb0b1_6 e = .matched ↔ confirmed check_88e8154fb0b1_6 e :=
  matched_iff check_88e8154fb0b1_6 e
example : tests check_88e8154fb0b1_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十二条（节选）　本市与孝感市、随州市建立健全府澴河流域突发生态环境事件联合预防预警机制、应急处置联动机制。
制度建立和完善分项核对
-/
def check_adeab8e113c9_42 : Rule :=
  ⟨"本市与孝感市、随州市", .stated, "", .establish, (some .strengthen), "府澴河流域突发生态环境事件联合预防预警机制、应急处置联动机制"⟩
theorem rule_adeab8e113c9_42 (e : Evidence) :
    review check_adeab8e113c9_42 e = .matched ↔ confirmed check_adeab8e113c9_42 e :=
  matched_iff check_adeab8e113c9_42 e
example : tests check_adeab8e113c9_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第八条（节选）　本市建立区域科技创新协同机制，
制度建设动作核对
-/
def check_0a33ebb02b22_8 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "区域科技创新协同机制"⟩
theorem rule_0a33ebb02b22_8 (e : Evidence) :
    review check_0a33ebb02b22_8 e = .matched ↔ confirmed check_0a33ebb02b22_8 e :=
  matched_iff check_0a33ebb02b22_8 e
example : tests check_0a33ebb02b22_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十四条（节选）　本市完善高效、协同、开放的创新体系，
制度建设动作核对
-/
def check_0a33ebb02b22_14 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "高效、协同、开放的创新体系"⟩
theorem rule_0a33ebb02b22_14 (e : Evidence) :
    review check_0a33ebb02b22_14 e = .matched ↔ confirmed check_0a33ebb02b22_14 e :=
  matched_iff check_0a33ebb02b22_14 e
example : tests check_0a33ebb02b22_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十三条（节选）　本市建立健全科技安全工作协调、风险监测预警和应对机制，
制度建立和完善分项核对
-/
def check_0a33ebb02b22_53 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "科技安全工作协调、风险监测预警和应对机制"⟩
theorem rule_0a33ebb02b22_53 (e : Evidence) :
    review check_0a33ebb02b22_53 e = .matched ↔ confirmed check_0a33ebb02b22_53 e :=
  matched_iff check_0a33ebb02b22_53 e
example : tests check_0a33ebb02b22_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十三条（节选）　本市文化市场管理实行稽查制度。
制度运行与推行核对
-/
def check_1ec5836c191b_23 : Rule :=
  ⟨"本市文化市场管理", .stated, "", .operate, none, "稽查制度"⟩
theorem rule_1ec5836c191b_23 (e : Evidence) :
    review check_1ec5836c191b_23 e = .matched ↔ confirmed check_1ec5836c191b_23 e :=
  matched_iff check_1ec5836c191b_23 e
example : tests check_1ec5836c191b_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十七条（节选）　本市推行旅游景区（点）专职讲解员制度。
制度运行与推行核对
-/
def check_8ae7d6606ffe_37 : Rule :=
  ⟨"本市", .stated, "", .promote, none, "旅游景区（点）专职讲解员制度"⟩
theorem rule_8ae7d6606ffe_37 (e : Evidence) :
    review check_8ae7d6606ffe_37 e = .matched ↔ confirmed check_8ae7d6606ffe_37 e :=
  matched_iff check_8ae7d6606ffe_37 e
example : tests check_8ae7d6606ffe_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处的档案工作机构对本机关形成的档案实行集中统一管理，
制度运行与推行核对
-/
def check_2b7db9dc2ddb_5 : Rule :=
  ⟨"乡（镇）人民政府和街道办事处的档案工作机构对本机关形成的档案", .stated, "", .operate, none, "集中统一管理"⟩
theorem rule_2b7db9dc2ddb_5 (e : Evidence) :
    review check_2b7db9dc2ddb_5 e = .matched ↔ confirmed check_2b7db9dc2ddb_5 e :=
  matched_iff check_2b7db9dc2ddb_5 e
example : tests check_2b7db9dc2ddb_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六条（节选）　本市建立健全社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务企业等共同参与的物业管理协调联动机制，
制度建立和完善分项核对
-/
def check_e20e554c4e88_6 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "社区（村）党组织领导下的居（村）民委员会、业主委员会、物业服务企业等共同参与的物业管理协调联动机制"⟩
theorem rule_e20e554c4e88_6 (e : Evidence) :
    review check_e20e554c4e88_6 e = .matched ↔ confirmed check_e20e554c4e88_6 e :=
  matched_iff check_e20e554c4e88_6 e
example : tests check_e20e554c4e88_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十六条（节选）　本市建立行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系。
制度建设动作核对
-/
def check_be4e22bd5afe_26 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "行政保护与司法保护、政府监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_be4e22bd5afe_26 (e : Evidence) :
    review check_be4e22bd5afe_26 e = .matched ↔ confirmed check_be4e22bd5afe_26 e :=
  matched_iff check_be4e22bd5afe_26 e
example : tests check_be4e22bd5afe_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十六条（节选）　开发区内国有土地实行有偿使用制度。
制度运行与推行核对
-/
def check_159c8e3f5e67_16 : Rule :=
  ⟨"开发区内国有土地", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_159c8e3f5e67_16 (e : Evidence) :
    review check_159c8e3f5e67_16 e = .matched ↔ confirmed check_159c8e3f5e67_16 e :=
  matched_iff check_159c8e3f5e67_16 e
example : tests check_159c8e3f5e67_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
