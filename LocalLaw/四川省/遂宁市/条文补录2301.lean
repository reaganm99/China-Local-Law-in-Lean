import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十二条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_2b25cd94db11_12 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_2b25cd94db11_12 (e : Evidence) :
    review check_2b25cd94db11_12 e = .met ↔ fulfilled check_2b25cd94db11_12 e :=
  met_iff check_2b25cd94db11_12 e
example : tests check_2b25cd94db11_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十九条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_2b25cd94db11_19 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_2b25cd94db11_19 (e : Evidence) :
    review check_2b25cd94db11_19 e = .met ↔ fulfilled check_2b25cd94db11_19 e :=
  met_iff check_2b25cd94db11_19 e
example : tests check_2b25cd94db11_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第二十条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，一并报送论证情况、听证情况、立法风险评估情况、条文依据等材料。
并列行为核对
-/
def check_2b25cd94db11_20 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明，一", .none, "报送论证情况、听证情况、立法风险评估情况、条文依据等材料"⟩
theorem rule_2b25cd94db11_20 (e : Evidence) :
    review check_2b25cd94db11_20 e = .met ↔ fulfilled check_2b25cd94db11_20 e :=
  met_iff check_2b25cd94db11_20 e
example : tests check_2b25cd94db11_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042781a6a0e6c
原文节选
第二十二条（节选）　监督检查结果应当实时归集至公共信用信息平台并依法向社会公示。
并列依据核对
-/
def check_5c7da169b3a0_22 : Rule := ⟨"监督检查结果", "实时归集至公共信用信息平台", .legalBasis "依法", "向社会公示"⟩
theorem rule_5c7da169b3a0_22 (e : Evidence) :
    review check_5c7da169b3a0_22 e = .met ↔ fulfilled check_5c7da169b3a0_22 e :=
  met_iff check_5c7da169b3a0_22 e
example : tests check_5c7da169b3a0_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二十五条（节选）　因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当报经相关行业主管部门审批，并承担包括恢复、改建和采取临时措施在内的全部费用。
并列行为核对
-/
def check_e854c666f069_25 : Rule := ⟨"因工程建设需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位", "报经相关行业主管部门审批", .none, "承担包括恢复、改建和采取临时措施在内的全部费用"⟩
theorem rule_e854c666f069_25 (e : Evidence) :
    review check_e854c666f069_25 e = .met ↔ fulfilled check_e854c666f069_25 e :=
  met_iff check_e854c666f069_25 e
example : tests check_e854c666f069_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十一条（节选）　船山区人民政府、三园区管委会应当统筹建设观音湖保护范围内的排水、排污、垃圾收集等配套设施，并保障其正常运行。
并列行为核对
-/
def check_9e0923b58264_11 : Rule := ⟨"船山区人民政府、三园区管委会", "统筹建设观音湖保护范围内的排水、排污、垃圾收集等配套设施", .none, "保障其正常运行"⟩
theorem rule_9e0923b58264_11 (e : Evidence) :
    review check_9e0923b58264_11 e = .met ↔ fulfilled check_9e0923b58264_11 e :=
  met_iff check_9e0923b58264_11 e
example : tests check_9e0923b58264_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遂宁市观音湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0427d927f0ea2
原文节选
第十六条（节选）　船山区人民政府、三园区管委会应当加强管理区域内的明月河、联盟河、开善河等支流水质的监督和管理，并对支流入湖水质负责。
并列行为核对
-/
def check_9e0923b58264_16 : Rule := ⟨"船山区人民政府、三园区管委会", "加强管理区域内的明月河、联盟河、开善河等支流水质的监督和管理", .none, "对支流入湖水质负责"⟩
theorem rule_9e0923b58264_16 (e : Evidence) :
    review check_9e0923b58264_16 e = .met ↔ fulfilled check_9e0923b58264_16 e :=
  met_iff check_9e0923b58264_16 e
example : tests check_9e0923b58264_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
