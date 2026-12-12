import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十六条（节选）　市人民政府年度立法计划应当与市人民代表大会常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_d463517bf8b4_16 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "市人民代表大会常务委员会的立法规划", "相衔接"⟩
theorem rule_d463517bf8b4_16 (e : Evidence) :
    review check_d463517bf8b4_16 e = .met ↔ fulfilled check_d463517bf8b4_16 e :=
  met_iff check_d463517bf8b4_16 e
example : tests check_d463517bf8b4_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第六十七条（节选）　市人民代表大会有关的专门委员会和常务委员会法制工作机构应当按照规定要求，将审查情况向提出审查建议的国家机关、社会组织、企业事业单位以及公民反馈，
遵照依据核对
-/
def check_d463517bf8b4_67 : Rule := ⟨"市人民代表大会有关的专门委员会和常务委员会法制工作机构", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会组织、企业事业单位以及公民反馈"⟩
theorem rule_d463517bf8b4_67 (e : Evidence) :
    review check_d463517bf8b4_67 e = .met ↔ fulfilled check_d463517bf8b4_67 e :=
  met_iff check_d463517bf8b4_67 e
example : tests check_d463517bf8b4_67 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十九条（节选）　对本市地方性法规、地方政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_d463517bf8b4_79 : Rule := ⟨"对本市地方性法规、地方政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_d463517bf8b4_79 (e : Evidence) :
    review check_d463517bf8b4_79 e = .met ↔ fulfilled check_d463517bf8b4_79 e :=
  met_iff check_d463517bf8b4_79 e
example : tests check_d463517bf8b4_79 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十二条（节选）　城市绿地建设应当按照规划实施，
遵照依据核对
-/
def check_76e0923632b9_12 : Rule := ⟨"城市绿地建设", .source, "按照", "规划", "实施"⟩
theorem rule_76e0923632b9_12 (e : Evidence) :
    review check_76e0923632b9_12 e = .met ↔ fulfilled check_76e0923632b9_12 e :=
  met_iff check_76e0923632b9_12 e
example : tests check_76e0923632b9_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第十四条（节选）　城市地标、门户节点、轴线廊道、重要街道等重点区域的建筑，应当根据城市设计及详细规划的要求，严格控制建筑高度、体量和屋顶形式，
遵照依据核对
-/
def check_cff42ec3936d_14 : Rule := ⟨"城市地标、门户节点、轴线廊道、重要街道等重点区域的建筑，", .source, "根据", "城市设计及详细规划的要求", "严格控制建筑高度、体量和屋顶形式"⟩
theorem rule_cff42ec3936d_14 (e : Evidence) :
    review check_cff42ec3936d_14 e = .met ↔ fulfilled check_cff42ec3936d_14 e :=
  met_iff check_cff42ec3936d_14 e
example : tests check_cff42ec3936d_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十六条（节选）　山体周边建筑的选址、布局、造型、风格、色调，应当与山体景观风貌和生态环境相协调，
协调关系核对
-/
def check_cff42ec3936d_26 : Rule := ⟨"山体周边建筑的选址、布局、造型、风格、色调，", .relation, "与", "山体景观风貌和生态环境", "相协调"⟩
theorem rule_cff42ec3936d_26 (e : Evidence) :
    review check_cff42ec3936d_26 e = .met ↔ fulfilled check_cff42ec3936d_26 e :=
  met_iff check_cff42ec3936d_26 e
example : tests check_cff42ec3936d_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十三条（节选）　沿岸建筑风貌应当与周边环境相协调，
协调关系核对
-/
def check_cff42ec3936d_33 : Rule := ⟨"沿岸建筑风貌", .relation, "与", "周边环境", "相协调"⟩
theorem rule_cff42ec3936d_33 (e : Evidence) :
    review check_cff42ec3936d_33 e = .met ↔ fulfilled check_cff42ec3936d_33 e :=
  met_iff check_cff42ec3936d_33 e
example : tests check_cff42ec3936d_33 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十六条（节选）　临时饮食摊点应当采取有效措施防止油污、污水和垃圾污染环境。
明示途径核对
-/
def check_421bb1e539e8_16 : Rule := ⟨"临时饮食摊点", .means, "采取", "有效措施", "防止油污、污水和垃圾污染环境"⟩
theorem rule_421bb1e539e8_16 (e : Evidence) :
    review check_421bb1e539e8_16 e = .met ↔ fulfilled check_421bb1e539e8_16 e :=
  met_iff check_421bb1e539e8_16 e
example : tests check_421bb1e539e8_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十八条（节选）　从事车辆清洗和修理、废品收购以及水产品经营等易对城镇环境卫生产生影响的活动，应当采取措施防止污水外流和垃圾向外散落，
明示途径核对
-/
def check_421bb1e539e8_18 : Rule := ⟨"从事车辆清洗和修理、废品收购以及水产品经营等易对城镇环境卫生产生影响的活动，", .means, "采取", "措施", "防止污水外流和垃圾向外散落"⟩
theorem rule_421bb1e539e8_18 (e : Evidence) :
    review check_421bb1e539e8_18 e = .met ↔ fulfilled check_421bb1e539e8_18 e :=
  met_iff check_421bb1e539e8_18 e
example : tests check_421bb1e539e8_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据海绵城市建设专项规划制定年度实施方案，系统化持续推进海绵城市建设。
遵照依据核对
-/
def check_5e3af66f11c0_12 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "海绵城市建设专项规划制定年度实施方案", "系统化持续推进海绵城市建设"⟩
theorem rule_5e3af66f11c0_12 (e : Evidence) :
    review check_5e3af66f11c0_12 e = .met ↔ fulfilled check_5e3af66f11c0_12 e :=
  met_iff check_5e3af66f11c0_12 e
example : tests check_5e3af66f11c0_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十二条（节选）　物业服务人应当按照法律法规规定和合同约定，履行电梯使用单位安全管理责任，
遵照依据核对
-/
def check_9f4dbcbcf9e2_32 : Rule := ⟨"物业服务人", .source, "按照", "法律法规规定和合同约定", "履行电梯使用单位安全管理责任"⟩
theorem rule_9f4dbcbcf9e2_32 (e : Evidence) :
    review check_9f4dbcbcf9e2_32 e = .met ↔ fulfilled check_9f4dbcbcf9e2_32 e :=
  met_iff check_9f4dbcbcf9e2_32 e
example : tests check_9f4dbcbcf9e2_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门、工会、共青团、妇联等组织应当通过多种方式，广泛开展社会动员，
明示途径核对
-/
def check_5c8363c90964_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、工会、共青团、妇联等组织", .means, "通过", "多种方式", "广泛开展社会动员"⟩
theorem rule_5c8363c90964_9 (e : Evidence) :
    review check_5c8363c90964_9 e = .met ↔ fulfilled check_5c8363c90964_9 e :=
  met_iff check_5c8363c90964_9 e
example : tests check_5c8363c90964_9 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
