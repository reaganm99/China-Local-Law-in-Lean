import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十七条（节选）　任何单位和个人对村庄规划建设中的违法行为，有权向各级人民政府或者有关行政主管部门举报。
单位及个人监督权核对
-/
def check_8cf4d2f42fa4_47 : Rule := ⟨.unit, "任何单位和个人对村庄规划建设中的违法行为，", "向各级人民政府或者有关行政主管部门举报",
    .report, [], some "各级人民政府或者有关行政主管部门"⟩
theorem rule_8cf4d2f42fa4_47 (e : Evidence) (h : Holder) (a : Act) :
    review check_8cf4d2f42fa4_47 e h a = .listed ↔ covered check_8cf4d2f42fa4_47 e h a :=
  covered_iff check_8cf4d2f42fa4_47 e h a
example : tests check_8cf4d2f42fa4_47 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第八条（节选）　任何组织和个人对于违反劳动保障法律、法规的行为，有权向劳动保障行政部门投诉和举报。
组织及个人监督权核对
-/
def check_f5b1dab6d0c9_8 : Rule := ⟨.organization, "任何组织和个人对于违反劳动保障法律、法规的行为，", "向劳动保障行政部门投诉和举报",
    .complain, [.report], some "劳动保障行政部门"⟩
theorem rule_f5b1dab6d0c9_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_f5b1dab6d0c9_8 e h a = .listed ↔ covered check_f5b1dab6d0c9_8 e h a :=
  covered_iff check_f5b1dab6d0c9_8 e h a
example : tests check_f5b1dab6d0c9_8 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第七条（节选）　任何单位和个人对违反历史文化名城、名镇、名村相关法律、法规的行为有权进行投诉和举报。
单位及个人监督权核对
-/
def check_d3e0ed22b841_7 : Rule := ⟨.unit, "任何单位和个人对违反历史文化名城、名镇、名村相关法律、法规的行为", "进行投诉和举报",
    .complain, [.report], none⟩
theorem rule_d3e0ed22b841_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_d3e0ed22b841_7 e h a = .listed ↔ covered check_d3e0ed22b841_7 e h a :=
  covered_iff check_d3e0ed22b841_7 e h a
example : tests check_d3e0ed22b841_7 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第九条（节选）　任何单位和个人都有保护、节约地下水的义务，对破坏、浪费、污染和违法开发地下水的行为有权投诉、举报。
单位及个人监督权核对
-/
def check_5cbe3c1717c0_9 : Rule := ⟨.unit, "任何单位和个人都有保护、节约地下水的义务，对破坏、浪费、污染和违法开发地下水的行为", "投诉、举报",
    .complain, [.report], none⟩
theorem rule_5cbe3c1717c0_9 (e : Evidence) (h : Holder) (a : Act) :
    review check_5cbe3c1717c0_9 e h a = .listed ↔ covered check_5cbe3c1717c0_9 e h a :=
  covered_iff check_5cbe3c1717c0_9 e h a
example : tests check_5cbe3c1717c0_9 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第八条（节选）　任何单位和个人都有节约用水的义务，并有权对浪费水资源的行为进行检举。
单位及个人监督权核对
-/
def check_c8ac1cd755d4_8 : Rule := ⟨.unit, "任何单位和个人都有节约用水的义务，并", "对浪费水资源的行为进行检举",
    .denounce, [], none⟩
theorem rule_c8ac1cd755d4_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_c8ac1cd755d4_8 e h a = .listed ↔ covered check_c8ac1cd755d4_8 e h a :=
  covered_iff check_c8ac1cd755d4_8 e h a
example : tests check_c8ac1cd755d4_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十条（节选）　任何组织和个人都有保护石峁遗址的义务，并有权对破坏石峁遗址的行为进行劝阻、举报。
组织及个人监督权核对
-/
def check_e26d9d33de57_10 : Rule := ⟨.organization, "任何组织和个人都有保护石峁遗址的义务，并", "对破坏石峁遗址的行为进行劝阻、举报",
    .dissuade, [.report], none⟩
theorem rule_e26d9d33de57_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_e26d9d33de57_10 e h a = .listed ↔ covered check_e26d9d33de57_10 e h a :=
  covered_iff check_e26d9d33de57_10 e h a
example : tests check_e26d9d33de57_10 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第八条（节选）　任何单位和个人都有保护饮用水水源及相关设施的义务，有权对污染和破坏饮用水水源生态环境的行为进行投诉或者举报。
单位及个人监督权核对
-/
def check_0d6822fc71dd_8 : Rule := ⟨.unit, "任何单位和个人都有保护饮用水水源及相关设施的义务，", "对污染和破坏饮用水水源生态环境的行为进行投诉或者举报",
    .complain, [.report], none⟩
theorem rule_0d6822fc71dd_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_0d6822fc71dd_8 e h a = .listed ↔ covered check_0d6822fc71dd_8 e h a :=
  covered_iff check_0d6822fc71dd_8 e h a
example : tests check_0d6822fc71dd_8 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
