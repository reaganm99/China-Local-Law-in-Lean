import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二十九条（节选）　犬只收容场所应当建立犬只领养制度。
建立或设立事项
-/
def check_95e45d76a4ab_29 : Rule := ⟨.establish, "犬只收容场所", "犬只领养制度"⟩
theorem rule_95e45d76a4ab_29 (e : Evidence) :
    review check_95e45d76a4ab_29 e = .missing ↔ gap check_95e45d76a4ab_29 e :=
  gap_iff check_95e45d76a4ab_29 e
example : tests check_95e45d76a4ab_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第八条（节选）　市、县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处应当建立监督举报制度，
建立或设立事项
-/
def check_1b4b68a579c9_8 : Rule := ⟨.establish, "市、县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处", "监督举报制度"⟩
theorem rule_1b4b68a579c9_8 (e : Evidence) :
    review check_1b4b68a579c9_8 e = .missing ↔ gap check_1b4b68a579c9_8 e :=
  gap_iff check_1b4b68a579c9_8 e
example : tests check_1b4b68a579c9_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十八条（节选）　县（市、区）人民政府应当建立健全符合当地实际、方式多样的生活垃圾收运处理体系。
建立与健全事项
-/
def check_1b4b68a579c9_28 : Rule := ⟨.both, "县（市、区）人民政府", "符合当地实际、方式多样的生活垃圾收运处理体系"⟩
theorem rule_1b4b68a579c9_28 (e : Evidence) :
    review check_1b4b68a579c9_28 e = .missing ↔ gap check_1b4b68a579c9_28 e :=
  gap_iff check_1b4b68a579c9_28 e
example : tests check_1b4b68a579c9_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十八条（节选）　市、区人民政府应当建立环境卫生工作联系沟通机制，
建立或设立事项
-/
def check_042c20f82110_18 : Rule := ⟨.establish, "市、区人民政府", "环境卫生工作联系沟通机制"⟩
theorem rule_042c20f82110_18 (e : Evidence) :
    review check_042c20f82110_18 e = .missing ↔ gap check_042c20f82110_18 e :=
  gap_iff check_042c20f82110_18 e
example : tests check_042c20f82110_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当将城市管理行政执法工作经费列入同级财政预算，
纳入或列入事项
-/
def check_081176c8c6fd_23 : Rule := ⟨.includeIn "同级财政预算", "市、县（市、区）人民政府", "城市管理行政执法工作经费"⟩
theorem rule_081176c8c6fd_23 (e : Evidence) :
    review check_081176c8c6fd_23 e = .missing ↔ gap check_081176c8c6fd_23 e :=
  gap_iff check_081176c8c6fd_23 e
example : tests check_081176c8c6fd_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第五条（节选）　市、县（市、区）人民政府应当将城市绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_a3f9aa505df8_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市绿化建设"⟩
theorem rule_a3f9aa505df8_5 (e : Evidence) :
    review check_a3f9aa505df8_5 e = .missing ↔ gap check_a3f9aa505df8_5 e :=
  gap_iff check_a3f9aa505df8_5 e
example : tests check_a3f9aa505df8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当建立健全消防安全组织，
建立与健全事项
-/
def check_2fd8bc6eea64_3 : Rule := ⟨.both, "乡镇人民政府、街道办事处", "消防安全组织"⟩
theorem rule_2fd8bc6eea64_3 (e : Evidence) :
    review check_2fd8bc6eea64_3 e = .missing ↔ gap check_2fd8bc6eea64_3 e :=
  gap_iff check_2fd8bc6eea64_3 e
example : tests check_2fd8bc6eea64_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第七条（节选）　市、区人民政府应当将市政设施的建设纳入城市规划、国民经济和社会发展计划，
纳入或列入事项
-/
def check_d42ab9f75bbe_7 : Rule := ⟨.includeIn "城市规划、国民经济和社会发展计划", "市、区人民政府", "市政设施的建设"⟩
theorem rule_d42ab9f75bbe_7 (e : Evidence) :
    review check_d42ab9f75bbe_7 e = .missing ↔ gap check_d42ab9f75bbe_7 e :=
  gap_iff check_d42ab9f75bbe_7 e
example : tests check_d42ab9f75bbe_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十八条（节选）　市政设施维护管理责任人应当建立城市道路设施日常巡查制度，
建立或设立事项
-/
def check_d42ab9f75bbe_18 : Rule := ⟨.establish, "市政设施维护管理责任人", "城市道路设施日常巡查制度"⟩
theorem rule_d42ab9f75bbe_18 (e : Evidence) :
    review check_d42ab9f75bbe_18 e = .missing ↔ gap check_d42ab9f75bbe_18 e :=
  gap_iff check_d42ab9f75bbe_18 e
example : tests check_d42ab9f75bbe_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第三十一条（节选）　市、区人民政府应当编制浑江流域湿地保护与修复规划，
编制文件
-/
def check_d69535dbb2d1_31 : Rule := ⟨.compile, "市、区人民政府", "浑江流域湿地保护与修复规划"⟩
theorem rule_d69535dbb2d1_31 (e : Evidence) :
    review check_d69535dbb2d1_31 e = .missing ↔ gap check_d69535dbb2d1_31 e :=
  gap_iff check_d69535dbb2d1_31 e
example : tests check_d69535dbb2d1_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第七条（节选）　市、县（市、区）人民政府应当编制本行政区域生态文明建设规划，
编制文件
-/
def check_5aec7c0eed10_7 : Rule := ⟨.compile, "市、县（市、区）人民政府", "本行政区域生态文明建设规划"⟩
theorem rule_5aec7c0eed10_7 (e : Evidence) :
    review check_5aec7c0eed10_7 e = .missing ↔ gap check_5aec7c0eed10_7 e :=
  gap_iff check_5aec7c0eed10_7 e
example : tests check_5aec7c0eed10_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立生态文明建设信息平台，
建立或设立事项
-/
def check_5aec7c0eed10_31 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生态文明建设信息平台"⟩
theorem rule_5aec7c0eed10_31 (e : Evidence) :
    review check_5aec7c0eed10_31 e = .missing ↔ gap check_5aec7c0eed10_31 e :=
  gap_iff check_5aec7c0eed10_31 e
example : tests check_5aec7c0eed10_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第十九条（节选）　市、江源区人民政府环境保护、水行政部门及其所属的饮用水水源管理机构，应当建立水源保护区及相关流域、区域内的巡查制度，
建立或设立事项
-/
def check_4c3cfbd4396d_19 : Rule := ⟨.establish, "市、江源区人民政府环境保护、水行政部门及其所属的饮用水水源管理机构，", "水源保护区及相关流域、区域内的巡查制度"⟩
theorem rule_4c3cfbd4396d_19 (e : Evidence) :
    review check_4c3cfbd4396d_19 e = .missing ↔ gap check_4c3cfbd4396d_19 e :=
  gap_iff check_4c3cfbd4396d_19 e
example : tests check_4c3cfbd4396d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
