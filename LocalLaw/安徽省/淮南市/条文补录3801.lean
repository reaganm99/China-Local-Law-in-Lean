import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第二十四条（节选）　提出法规案，应当按照本条例第四章第十二条的规定提交相应文件和资料。
依规办理核对
-/
def check_d12bfe2853d5_24 : Rule := ⟨"提出法规案，", none, .applyRule, "本条例第四章第十二条的规定",
    "本条例第四章第十二条的规定", [], some "提交相应文件和资料"⟩
theorem rule_d12bfe2853d5_24 (e : Evidence) :
    review check_d12bfe2853d5_24 e = .unmet ↔ gap check_d12bfe2853d5_24 e :=
  gap_iff check_d12bfe2853d5_24 e
example : tests check_d12bfe2853d5_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十五条（节选）　利用人防工程设置停车场应当遵守人防工程管理的法律、法规规定。
遵守执行核对
-/
def check_6c355f97f29f_25 : Rule := ⟨"利用人防工程设置停车场", none, .observe, "人防工程管理的法律、法规规定",
    "人防工程管理的法律、法规规定", [], none⟩
theorem rule_6c355f97f29f_25 (e : Evidence) :
    review check_6c355f97f29f_25 e = .unmet ↔ gap check_6c355f97f29f_25 e :=
  gap_iff check_6c355f97f29f_25 e
example : tests check_6c355f97f29f_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文节选
第三条（节选）　公共资源交易应当遵循公开、公平、公正和诚实信用原则。
原则适用核对
-/
def check_ce3e65f7da7d_3 : Rule := ⟨"公共资源交易", none, .principle, "公开、公平、公正和诚实信用原则",
    "公开、公平、公正和诚实信用原则", [], none⟩
theorem rule_ce3e65f7da7d_3 (e : Evidence) :
    review check_ce3e65f7da7d_3 e = .unmet ↔ gap check_ce3e65f7da7d_3 e :=
  gap_iff check_ce3e65f7da7d_3 e
example : tests check_ce3e65f7da7d_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织及其他组织、公民，都应当依照本条例的规定履行拥军优属的职责和义务。
依规办理核对
-/
def check_1733519e77a0_2 : Rule := ⟨"本市行政区域内的国家机关、社会团体、企业事业单位、城乡基层群众性自治组织及其他组织、公民，都", some "本市行政区域内", .applyRule, "本条例的规定",
    "本条例的规定", [], some "履行拥军优属的职责和义务"⟩
theorem rule_1733519e77a0_2 (e : Evidence) :
    review check_1733519e77a0_2 e = .unmet ↔ gap check_1733519e77a0_2 e :=
  gap_iff check_1733519e77a0_2 e
example : tests check_1733519e77a0_2 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_1310f342a142_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_1310f342a142_2 (e : Evidence) :
    review check_1310f342a142_2 e = .unmet ↔ gap check_1310f342a142_2 e :=
  gap_iff check_1310f342a142_2 e
example : tests check_1310f342a142_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
