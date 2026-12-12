import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十二条（节选）　政务服务大厅应当按照规定标准建设并实行规范化管理。
并列行为核对
-/
def check_5f37970b3d5d_12 : Rule := ⟨"政务服务大厅", "按照规定标准建设", .none, "实行规范化管理"⟩
theorem rule_5f37970b3d5d_12 (e : Evidence) :
    review check_5f37970b3d5d_12 e = .met ↔ fulfilled check_5f37970b3d5d_12 e :=
  met_iff check_5f37970b3d5d_12 e
example : tests check_5f37970b3d5d_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十三条（节选）　立法规划、立法计划及其调整情况应当向社会公布，并抄送省人民代表大会常务委员会法制工作机构。
并列行为核对
-/
def check_8f14e4ea4198_23 : Rule := ⟨"立法规划、立法计划及其调整情况", "向社会公布", .none, "抄送省人民代表大会常务委员会法制工作机构"⟩
theorem rule_8f14e4ea4198_23 (e : Evidence) :
    review check_8f14e4ea4198_23 e = .met ↔ fulfilled check_8f14e4ea4198_23 e :=
  met_iff check_8f14e4ea4198_23 e
example : tests check_8f14e4ea4198_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第三十二条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8f14e4ea4198_32 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8f14e4ea4198_32 (e : Evidence) :
    review check_8f14e4ea4198_32 e = .met ↔ fulfilled check_8f14e4ea4198_32 e :=
  met_iff check_8f14e4ea4198_32 e
example : tests check_8f14e4ea4198_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十六条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8f14e4ea4198_46 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8f14e4ea4198_46 (e : Evidence) :
    review check_8f14e4ea4198_46 e = .met ↔ fulfilled check_8f14e4ea4198_46 e :=
  met_iff check_8f14e4ea4198_46 e
example : tests check_8f14e4ea4198_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第九条（节选）　旧城区、城中村等没有实施物业管理的建成居住区需要实施物业管理的，乡镇人民政府、街道办事处应当在征求相关业主意见后，结合城市管理和物业管理实际需要确定物业管理区域，并向县（市、区）人民政府住房城乡建设主管部门备案。
并列行为核对
-/
def check_fe565ba2ea69_9 : Rule := ⟨"旧城区、城中村等没有实施物业管理的建成居住区需要实施物业管理的，乡镇人民政府、街道办事处", "在征求相关业主意见后，结合城市管理和物业管理实际需要确定物业管理区域", .none, "向县（市、区）人民政府住房城乡建设主管部门备案"⟩
theorem rule_fe565ba2ea69_9 (e : Evidence) :
    review check_fe565ba2ea69_9 e = .met ↔ fulfilled check_fe565ba2ea69_9 e :=
  met_iff check_fe565ba2ea69_9 e
example : tests check_fe565ba2ea69_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二十六条（节选）　物业管理相关主体应当遵循权责一致、质价相符、公平公开、诚实信用等物业服务市场规则，并依法保护业主和物业使用人的隐私和个人信息。
并列依据核对
-/
def check_fe565ba2ea69_26 : Rule := ⟨"物业管理相关主体", "遵循权责一致、质价相符、公平公开、诚实信用等物业服务市场规则", .legalBasis "依法", "保护业主和物业使用人的隐私和个人信息"⟩
theorem rule_fe565ba2ea69_26 (e : Evidence) :
    review check_fe565ba2ea69_26 e = .met ↔ fulfilled check_fe565ba2ea69_26 e :=
  met_iff check_fe565ba2ea69_26 e
example : tests check_fe565ba2ea69_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四十四条（节选）　实行市场调节价的，物业行业协会应当在市人民政府价格主管部门和住房城乡建设主管部门指导下，监测并定期公布物业服务成本信息和计价规则，
并列时效核对
-/
def check_fe565ba2ea69_44 : Rule := ⟨"实行市场调节价的，物业行业协会", "在市人民政府价格主管部门和住房城乡建设主管部门指导下，监测", .timing "定期", "公布物业服务成本信息和计价规则"⟩
theorem rule_fe565ba2ea69_44 (e : Evidence) :
    review check_fe565ba2ea69_44 e = .met ↔ fulfilled check_fe565ba2ea69_44 e :=
  met_iff check_fe565ba2ea69_44 e
example : tests check_fe565ba2ea69_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第二十五条（节选）　廉江市人民政府、红湖农场应当在鹤地水库饮用水水源保护区的集中居民点建设污水处理设施及配套管网，并保障其正常运行。
并列行为核对
-/
def check_ee0619a55864_25 : Rule := ⟨"廉江市人民政府、红湖农场", "在鹤地水库饮用水水源保护区的集中居民点建设污水处理设施及配套管网", .none, "保障其正常运行"⟩
theorem rule_ee0619a55864_25 (e : Evidence) :
    review check_ee0619a55864_25 e = .met ↔ fulfilled check_ee0619a55864_25 e :=
  met_iff check_ee0619a55864_25 e
example : tests check_ee0619a55864_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
