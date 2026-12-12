import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第八条（节选）　农村生活垃圾治理应当按照因地制宜的原则，实行户分类、村收集、乡镇转运、县级集中处理。
依明示要求办理
-/
def check_5d5472d2cef0_8 : Rule := ⟨"农村生活垃圾治理", .instruction, "按照因地制宜的原则", "实行户分类、村收集、乡镇转运、县级集中处理"⟩
theorem rule_5d5472d2cef0_8 (e : Evidence) :
    review check_5d5472d2cef0_8 e = .missing ↔ gap check_5d5472d2cef0_8 e :=
  gap_iff check_5d5472d2cef0_8 e
example : tests check_5d5472d2cef0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十九条（节选）　市、县（市）、镇人民政府应当根据城市、镇总体规划、土地利用总体规划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_134f0ac6503e_19 : Rule := ⟨"市、县（市）、镇人民政府", .instruction, "根据城市、镇总体规划、土地利用总体规划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_134f0ac6503e_19 (e : Evidence) :
    review check_134f0ac6503e_19 e = .missing ↔ gap check_134f0ac6503e_19 e :=
  gap_iff check_134f0ac6503e_19 e
example : tests check_134f0ac6503e_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第四条（节选）　自然资源和规划、公安、财政、市场监管等主管部门，应当根据职责，做好城市公共客运管理工作。
依明示要求办理
-/
def check_77ce5fab741e_4 : Rule := ⟨"自然资源和规划、公安、财政、市场监管等主管部门，", .instruction, "根据职责", "做好城市公共客运管理工作"⟩
theorem rule_77ce5fab741e_4 (e : Evidence) :
    review check_77ce5fab741e_4 e = .missing ↔ gap check_77ce5fab741e_4 e :=
  gap_iff check_77ce5fab741e_4 e
example : tests check_77ce5fab741e_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第二十二条（节选）　城市新区建设、旧城改造，必须按照城市市容环境卫生标准和专业规划，配套设置环境卫生设施，
依明示要求办理
-/
def check_6b2af3438952_22 : Rule := ⟨"城市新区建设、旧城改造，", .instruction, "按照城市市容环境卫生标准和专业规划", "配套设置环境卫生设施"⟩
theorem rule_6b2af3438952_22 (e : Evidence) :
    review check_6b2af3438952_22 e = .missing ↔ gap check_6b2af3438952_22 e :=
  gap_iff check_6b2af3438952_22 e
example : tests check_6b2af3438952_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第七条（节选）　市人民政府应当按照多产生多付费、少产生少付费、混合垃圾多付费、分类垃圾少付费的原则，制定分类计价、计量收费、易于收缴的生活垃圾处理收费办法。
依明示要求办理
-/
def check_2e9920133357_7 : Rule := ⟨"市人民政府", .instruction, "按照多产生多付费、少产生少付费、混合垃圾多付费、分类垃圾少付费的原则", "制定分类计价、计量收费、易于收缴的生活垃圾处理收费办法"⟩
theorem rule_2e9920133357_7 (e : Evidence) :
    review check_2e9920133357_7 e = .missing ↔ gap check_2e9920133357_7 e :=
  gap_iff check_2e9920133357_7 e
example : tests check_2e9920133357_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第二十六条（节选）　县级以上人民政府应当根据国家和省的规定，落实大数据安全应急工作机制，
依明示要求办理
-/
def check_ff4c707c008f_26 : Rule := ⟨"县级以上人民政府", .instruction, "根据国家和省的规定", "落实大数据安全应急工作机制"⟩
theorem rule_ff4c707c008f_26 (e : Evidence) :
    review check_ff4c707c008f_26 e = .missing ↔ gap check_ff4c707c008f_26 e :=
  gap_iff check_ff4c707c008f_26 e
example : tests check_ff4c707c008f_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第十四条（节选）　向大气排放污染物的企业事业单位和其他生产经营者应当按照大气环境监测管理规定和技术规范，设置大气污染物排放口、标识牌、监测点位和采样监测平台。
依明示要求办理
-/
def check_660c78b131a2_14 : Rule := ⟨"向大气排放污染物的企业事业单位和其他生产经营者", .instruction, "按照大气环境监测管理规定和技术规范", "设置大气污染物排放口、标识牌、监测点位和采样监测平台"⟩
theorem rule_660c78b131a2_14 (e : Evidence) :
    review check_660c78b131a2_14 e = .missing ↔ gap check_660c78b131a2_14 e :=
  gap_iff check_660c78b131a2_14 e
example : tests check_660c78b131a2_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第十四条（节选）　新闻媒体应当根据文明城市建设工作需要，制定宣传工作计划，
根据实际情况办理
-/
def check_25bb6aea62f4_14 : Rule := ⟨"新闻媒体", .circumstance, "根据文明城市建设工作需要", "制定宣传工作计划"⟩
theorem rule_25bb6aea62f4_14 (e : Evidence) :
    review check_25bb6aea62f4_14 e = .missing ↔ gap check_25bb6aea62f4_14 e :=
  gap_iff check_25bb6aea62f4_14 e
example : tests check_25bb6aea62f4_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十条（节选）　国家机关、社会团体、企业事业单位、村（居）民委员会以及其他社会组织应当结合工作、生产和社会生活实际，开展经常性科普工作。
结合特定情况办理
-/
def check_c61c8de13d92_10 : Rule := ⟨"国家机关、社会团体、企业事业单位、村（居）民委员会以及其他社会组织", .consider, "结合工作、生产和社会生活实际", "开展经常性科普工作"⟩
theorem rule_c61c8de13d92_10 (e : Evidence) :
    review check_c61c8de13d92_10 e = .missing ↔ gap check_c61c8de13d92_10 e :=
  gap_iff check_c61c8de13d92_10 e
example : tests check_c61c8de13d92_10 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十七条（节选）　工会、共青团、妇联、社科联等社会团体应当结合各自工作对象的特点，组织开展多种形式的科普活动。
结合特定情况办理
-/
def check_c61c8de13d92_17 : Rule := ⟨"工会、共青团、妇联、社科联等社会团体", .consider, "结合各自工作对象的特点", "组织开展多种形式的科普活动"⟩
theorem rule_c61c8de13d92_17 (e : Evidence) :
    review check_c61c8de13d92_17 e = .missing ↔ gap check_c61c8de13d92_17 e :=
  gap_iff check_c61c8de13d92_17 e
example : tests check_c61c8de13d92_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第八条（节选）　非公有制经济组织应当按照不低于本单位中层管理人员的标准，支付专职工会主席、副主席的工资；
依明示要求办理
-/
def check_ff41234132fb_8 : Rule := ⟨"非公有制经济组织", .instruction, "按照不低于本单位中层管理人员的标准", "支付专职工会主席、副主席的工资"⟩
theorem rule_ff41234132fb_8 (e : Evidence) :
    review check_ff41234132fb_8 e = .missing ↔ gap check_ff41234132fb_8 e :=
  gap_iff check_ff41234132fb_8 e
example : tests check_ff41234132fb_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
