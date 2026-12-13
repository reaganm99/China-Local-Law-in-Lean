import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《陕西省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345966427e1e
原文节选
第七条（节选）　向省人民代表大会常务委员会报告、备案重大事项的报告，由实施该事项的省人民政府、省高级人民法院、省人民检察院等国家机关提出。
办理事项与权限核对
-/
def check_27f331869016_7 : Rule :=
  ⟨"向省人民代表大会常务委员会报告、备案重大事项的报告，", "实施该事项的省人民政府、省高级人民法院、省人民检察院等国家机关", none, "提出", false⟩
theorem rule_27f331869016_7 (e : Evidence) :
    review check_27f331869016_7 e = seen check_27f331869016_7 ↔
    e.scope check_27f331869016_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_27f331869016_7.principal = .yes ∧ e.competent check_27f331869016_7.principal check_27f331869016_7.act = .yes ∧
    partnerStatus check_27f331869016_7 e = .yes ∧ e.recorded check_27f331869016_7.act = .yes :=
  seen_iff check_27f331869016_7 e
example : tests check_27f331869016_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十五条（节选）　常务委员会推进会议文件资料电子化，常务委员会会议文件由常务委员会办公厅统一归档管理。
办理事项与权限核对
-/
def check_52d9ef2a5f71_55 : Rule :=
  ⟨"常务委员会推进会议文件资料电子化，常务委员会会议文件", "常务委员会办公厅", none, "统一归档管理", false⟩
theorem rule_52d9ef2a5f71_55 (e : Evidence) :
    review check_52d9ef2a5f71_55 e = seen check_52d9ef2a5f71_55 ↔
    e.scope check_52d9ef2a5f71_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_52d9ef2a5f71_55.principal = .yes ∧ e.competent check_52d9ef2a5f71_55.principal check_52d9ef2a5f71_55.act = .yes ∧
    partnerStatus check_52d9ef2a5f71_55 e = .yes ∧ e.recorded check_52d9ef2a5f71_55.act = .yes :=
  seen_iff check_52d9ef2a5f71_55 e
example : tests check_52d9ef2a5f71_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第四十条（节选）　出租汽车专用发票由设区的市税务机关统一监制。
办理事项与权限核对
-/
def check_10a1aa0ae19d_40 : Rule :=
  ⟨"出租汽车专用发票", "设区的市税务机关", none, "统一监制", false⟩
theorem rule_10a1aa0ae19d_40 (e : Evidence) :
    review check_10a1aa0ae19d_40 e = seen check_10a1aa0ae19d_40 ↔
    e.scope check_10a1aa0ae19d_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_10a1aa0ae19d_40.principal = .yes ∧ e.competent check_10a1aa0ae19d_40.principal check_10a1aa0ae19d_40.act = .yes ∧
    partnerStatus check_10a1aa0ae19d_40 e = .yes ∧ e.recorded check_10a1aa0ae19d_40.act = .yes :=
  seen_iff check_10a1aa0ae19d_40 e
example : tests check_10a1aa0ae19d_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第五条（节选）　土地使用权出让、转让、出租、抵押、终止及有关的地上建筑物、其他附着物的登记，由市、县土地管理、房产管理部门按照职责分工和本办法规定分别办理。
办理事项与权限核对
-/
def check_550fe6edd2e0_5 : Rule :=
  ⟨"土地使用权出让、转让、出租、抵押、终止及有关的地上建筑物、其他附着物的登记，", "市、县土地管理、房产管理部门", none, "按照职责分工和本办法规定分别办理", false⟩
theorem rule_550fe6edd2e0_5 (e : Evidence) :
    review check_550fe6edd2e0_5 e = seen check_550fe6edd2e0_5 ↔
    e.scope check_550fe6edd2e0_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_550fe6edd2e0_5.principal = .yes ∧ e.competent check_550fe6edd2e0_5.principal check_550fe6edd2e0_5.act = .yes ∧
    partnerStatus check_550fe6edd2e0_5 e = .yes ∧ e.recorded check_550fe6edd2e0_5.act = .yes :=
  seen_iff check_550fe6edd2e0_5 e
example : tests check_550fe6edd2e0_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第十五条（节选）　市政公用设施建设工程，实行质量保修制度，保修期内出现的工程质量缺陷，按规定由责任方承担。
办理事项与权限核对
-/
def check_791e915abcf8_15 : Rule :=
  ⟨"市政公用设施建设工程，实行质量保修制度，保修期内出现的工程质量缺陷，按规定", "责任方", none, "承担", false⟩
theorem rule_791e915abcf8_15 (e : Evidence) :
    review check_791e915abcf8_15 e = seen check_791e915abcf8_15 ↔
    e.scope check_791e915abcf8_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_791e915abcf8_15.principal = .yes ∧ e.competent check_791e915abcf8_15.principal check_791e915abcf8_15.act = .yes ∧
    partnerStatus check_791e915abcf8_15 e = .yes ∧ e.recorded check_791e915abcf8_15.act = .yes :=
  seen_iff check_791e915abcf8_15 e
example : tests check_791e915abcf8_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十八条（节选）　市政公用设施主管部门组织建设的市公用设施，由市政公用设施管理机构负责养护、维修。
办理事项与权限核对
-/
def check_791e915abcf8_38 : Rule :=
  ⟨"市政公用设施主管部门组织建设的市公用设施，", "市政公用设施管理机构", none, "负责养护、维修", false⟩
theorem rule_791e915abcf8_38 (e : Evidence) :
    review check_791e915abcf8_38 e = seen check_791e915abcf8_38 ↔
    e.scope check_791e915abcf8_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_791e915abcf8_38.principal = .yes ∧ e.competent check_791e915abcf8_38.principal check_791e915abcf8_38.act = .yes ∧
    partnerStatus check_791e915abcf8_38 e = .yes ∧ e.recorded check_791e915abcf8_38.act = .yes :=
  seen_iff check_791e915abcf8_38 e
example : tests check_791e915abcf8_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十条（节选）　过渡性养老金和调节金的计算办法和标准，由省人民政府制定。
办理事项与权限核对
-/
def check_2445d4f8a228_30 : Rule :=
  ⟨"过渡性养老金和调节金的计算办法和标准，", "省人民政府", none, "制定", false⟩
theorem rule_2445d4f8a228_30 (e : Evidence) :
    review check_2445d4f8a228_30 e = seen check_2445d4f8a228_30 ↔
    e.scope check_2445d4f8a228_30.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2445d4f8a228_30.principal = .yes ∧ e.competent check_2445d4f8a228_30.principal check_2445d4f8a228_30.act = .yes ∧
    partnerStatus check_2445d4f8a228_30 e = .yes ∧ e.recorded check_2445d4f8a228_30.act = .yes :=
  seen_iff check_2445d4f8a228_30 e
example : tests check_2445d4f8a228_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十八条（节选）　宗教院校由其所属的全省性宗教团体负责管理，并接受省宗教事务行政管理部门和相关部门的监督、指导。
办理事项与权限核对
-/
def check_c35710361adb_28 : Rule :=
  ⟨"宗教院校", "其所属的全省性宗教团体", none, "负责管理，并接受省宗教事务行政管理部门和相关部门的监督、指导", false⟩
theorem rule_c35710361adb_28 (e : Evidence) :
    review check_c35710361adb_28 e = seen check_c35710361adb_28 ↔
    e.scope check_c35710361adb_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c35710361adb_28.principal = .yes ∧ e.competent check_c35710361adb_28.principal check_c35710361adb_28.act = .yes ∧
    partnerStatus check_c35710361adb_28 e = .yes ∧ e.recorded check_c35710361adb_28.act = .yes :=
  seen_iff check_c35710361adb_28 e
example : tests check_c35710361adb_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第三十二条（节选）　水产品质量监督管理、渔业船舶管理的具体办法，由省人民政府根据《中华人民共和国渔业法》和有关法律、法规制定。
办理事项与权限核对
-/
def check_94e5dbdee1f6_32 : Rule :=
  ⟨"水产品质量监督管理、渔业船舶管理的具体办法，", "省人民政府", none, "根据《中华人民共和国渔业法》和有关法律、法规制定", false⟩
theorem rule_94e5dbdee1f6_32 (e : Evidence) :
    review check_94e5dbdee1f6_32 e = seen check_94e5dbdee1f6_32 ↔
    e.scope check_94e5dbdee1f6_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_94e5dbdee1f6_32.principal = .yes ∧ e.competent check_94e5dbdee1f6_32.principal check_94e5dbdee1f6_32.act = .yes ∧
    partnerStatus check_94e5dbdee1f6_32 e = .yes ∧ e.recorded check_94e5dbdee1f6_32.act = .yes :=
  seen_iff check_94e5dbdee1f6_32 e
example : tests check_94e5dbdee1f6_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十六条（节选）　跨设区的市河道的管理，由所在设区的市水行政主管部门、省三门峡库区管理机构按照省人民政府划定的管理权限依法实施管理。
办理事项与权限核对
-/
def check_0fe6b905fee2_16 : Rule :=
  ⟨"跨设区的市河道的管理，", "所在设区的市水行政主管部门、省三门峡库区管理机构", none, "按照省人民政府划定的管理权限依法实施管理", false⟩
theorem rule_0fe6b905fee2_16 (e : Evidence) :
    review check_0fe6b905fee2_16 e = seen check_0fe6b905fee2_16 ↔
    e.scope check_0fe6b905fee2_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0fe6b905fee2_16.principal = .yes ∧ e.competent check_0fe6b905fee2_16.principal check_0fe6b905fee2_16.act = .yes ∧
    partnerStatus check_0fe6b905fee2_16 e = .yes ∧ e.recorded check_0fe6b905fee2_16.act = .yes :=
  seen_iff check_0fe6b905fee2_16 e
example : tests check_0fe6b905fee2_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第四条（节选）　宣誓仪式由本级人民代表大会常务委员会组织。
办理事项与权限核对
-/
def check_53526cf54b87_4 : Rule :=
  ⟨"宣誓仪式", "本级人民代表大会常务委员会", none, "组织", false⟩
theorem rule_53526cf54b87_4 (e : Evidence) :
    review check_53526cf54b87_4 e = seen check_53526cf54b87_4 ↔
    e.scope check_53526cf54b87_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_53526cf54b87_4.principal = .yes ∧ e.competent check_53526cf54b87_4.principal check_53526cf54b87_4.act = .yes ∧
    partnerStatus check_53526cf54b87_4 e = .yes ∧ e.recorded check_53526cf54b87_4.act = .yes :=
  seen_iff check_53526cf54b87_4 e
example : tests check_53526cf54b87_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第七条（节选）　宣誓仪式由本级人民法院、人民检察院分别组织。
办理事项与权限核对
-/
def check_53526cf54b87_7 : Rule :=
  ⟨"宣誓仪式", "本级人民法院、人民检察院", none, "分别组织", false⟩
theorem rule_53526cf54b87_7 (e : Evidence) :
    review check_53526cf54b87_7 e = seen check_53526cf54b87_7 ↔
    e.scope check_53526cf54b87_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_53526cf54b87_7.principal = .yes ∧ e.competent check_53526cf54b87_7.principal check_53526cf54b87_7.act = .yes ∧
    partnerStatus check_53526cf54b87_7 e = .yes ∧ e.recorded check_53526cf54b87_7.act = .yes :=
  seen_iff check_53526cf54b87_7 e
example : tests check_53526cf54b87_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第五十五条（节选）　建设工程保修期满后，在使用过程中因未进行正常维护、检修及使用不当影响建设工程质量的，由责任人承担维修费用。
办理事项与权限核对
-/
def check_942a65b11222_55 : Rule :=
  ⟨"建设工程保修期满后，在使用过程中因未进行正常维护、检修及使用不当影响建设工程质量的，", "责任人", none, "承担维修费用", false⟩
theorem rule_942a65b11222_55 (e : Evidence) :
    review check_942a65b11222_55 e = seen check_942a65b11222_55 ↔
    e.scope check_942a65b11222_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_942a65b11222_55.principal = .yes ∧ e.competent check_942a65b11222_55.principal check_942a65b11222_55.act = .yes ∧
    partnerStatus check_942a65b11222_55 e = .yes ∧ e.recorded check_942a65b11222_55.act = .yes :=
  seen_iff check_942a65b11222_55 e
example : tests check_942a65b11222_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第六条（节选）　村民委员会的选举经费在村集体经济收益中列支，确有困难的，由乡级以上人民政府给予补助。
办理事项与权限核对
-/
def check_9aa1d2537adf_6 : Rule :=
  ⟨"村民委员会的选举经费在村集体经济收益中列支，确有困难的，", "乡级以上人民政府", none, "给予补助", false⟩
theorem rule_9aa1d2537adf_6 (e : Evidence) :
    review check_9aa1d2537adf_6 e = seen check_9aa1d2537adf_6 ↔
    e.scope check_9aa1d2537adf_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9aa1d2537adf_6.principal = .yes ∧ e.competent check_9aa1d2537adf_6.principal check_9aa1d2537adf_6.act = .yes ∧
    partnerStatus check_9aa1d2537adf_6 e = .yes ∧ e.recorded check_9aa1d2537adf_6.act = .yes :=
  seen_iff check_9aa1d2537adf_6 e
example : tests check_9aa1d2537adf_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十三条（节选）　具体投票方式，由村民选举委员会在本村选举办法中确定。
办理事项与权限核对
-/
def check_9aa1d2537adf_23 : Rule :=
  ⟨"具体投票方式，", "村民", none, "选举委员会在本村选举办法中确定", false⟩
theorem rule_9aa1d2537adf_23 (e : Evidence) :
    review check_9aa1d2537adf_23 e = seen check_9aa1d2537adf_23 ↔
    e.scope check_9aa1d2537adf_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9aa1d2537adf_23.principal = .yes ∧ e.competent check_9aa1d2537adf_23.principal check_9aa1d2537adf_23.act = .yes ∧
    partnerStatus check_9aa1d2537adf_23 e = .yes ∧ e.recorded check_9aa1d2537adf_23.act = .yes :=
  seen_iff check_9aa1d2537adf_23 e
example : tests check_9aa1d2537adf_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十三条（节选）　因实施森林公园总体规划，需要对原有单位、居民住宅和设施改造、搬迁或者拆除的，由县级以上人民政府统一组织，并给予补偿。
办理事项与权限核对
-/
def check_47c4715ba7f8_23 : Rule :=
  ⟨"因实施森林公园总体规划，需要对原有单位、居民住宅和设施改造、搬迁或者拆除的，", "县级以上人民政府", none, "统一组织，并给予补偿", false⟩
theorem rule_47c4715ba7f8_23 (e : Evidence) :
    review check_47c4715ba7f8_23 e = seen check_47c4715ba7f8_23 ↔
    e.scope check_47c4715ba7f8_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_47c4715ba7f8_23.principal = .yes ∧ e.competent check_47c4715ba7f8_23.principal check_47c4715ba7f8_23.act = .yes ∧
    partnerStatus check_47c4715ba7f8_23 e = .yes ∧ e.recorded check_47c4715ba7f8_23.act = .yes :=
  seen_iff check_47c4715ba7f8_23 e
example : tests check_47c4715ba7f8_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十三条（节选）　森林公园门票价格和有关交通服务费用，由发展和改革部门根据森林公园等级、所提供的服务、社会公众意见等情况核定。
办理事项与权限核对
-/
def check_47c4715ba7f8_33 : Rule :=
  ⟨"森林公园门票价格和有关交通服务费用，", "发展和改革部门", none, "根据森林公园等级、所提供的服务、社会公众意见等情况核定", false⟩
theorem rule_47c4715ba7f8_33 (e : Evidence) :
    review check_47c4715ba7f8_33 e = seen check_47c4715ba7f8_33 ↔
    e.scope check_47c4715ba7f8_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_47c4715ba7f8_33.principal = .yes ∧ e.competent check_47c4715ba7f8_33.principal check_47c4715ba7f8_33.act = .yes ∧
    partnerStatus check_47c4715ba7f8_33 e = .yes ∧ e.recorded check_47c4715ba7f8_33.act = .yes :=
  seen_iff check_47c4715ba7f8_33 e
example : tests check_47c4715ba7f8_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第三十八条（节选）　湖泊、水库以及公园、风景区水域中的游览船舶安全，由船舶经营者负责，并接受交通运输主管部门的监督检查和业务指导。
办理事项与权限核对
-/
def check_6a6d80b280cc_38 : Rule :=
  ⟨"湖泊、水库以及公园、风景区水域中的游览船舶安全，", "船舶经营者", none, "负责，并接受交通运输主管部门的监督检查和业务指导", false⟩
theorem rule_6a6d80b280cc_38 (e : Evidence) :
    review check_6a6d80b280cc_38 e = seen check_6a6d80b280cc_38 ↔
    e.scope check_6a6d80b280cc_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6a6d80b280cc_38.principal = .yes ∧ e.competent check_6a6d80b280cc_38.principal check_6a6d80b280cc_38.act = .yes ∧
    partnerStatus check_6a6d80b280cc_38 e = .yes ∧ e.recorded check_6a6d80b280cc_38.act = .yes :=
  seen_iff check_6a6d80b280cc_38 e
example : tests check_6a6d80b280cc_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第十条（节选）　财政资金投资完成的测绘项目，由承担测绘项目的单位向测绘地理信息主管部门汇交测绘成果资料。
办理事项与权限核对
-/
def check_089c427b2d2f_10 : Rule :=
  ⟨"财政资金投资完成的测绘项目，", "承担测绘项目的单位", none, "向测绘地理信息主管部门汇交测绘成果资料", false⟩
theorem rule_089c427b2d2f_10 (e : Evidence) :
    review check_089c427b2d2f_10 e = seen check_089c427b2d2f_10 ↔
    e.scope check_089c427b2d2f_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_089c427b2d2f_10.principal = .yes ∧ e.competent check_089c427b2d2f_10.principal check_089c427b2d2f_10.act = .yes ∧
    partnerStatus check_089c427b2d2f_10 e = .yes ∧ e.recorded check_089c427b2d2f_10.act = .yes :=
  seen_iff check_089c427b2d2f_10 e
example : tests check_089c427b2d2f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第二十条（节选）　基础测绘成果和财政投资完成的其他测绘成果有偿使用的收费标准，由省发展改革行政主管部门会同测绘地理信息主管部门制定。
会同办理事项与权限核对
-/
def check_089c427b2d2f_20 : Rule :=
  ⟨"基础测绘成果和财政投资完成的其他测绘成果有偿使用的收费标准，", "省发展改革行政主管部门", some "测绘地理信息主管部门", "制定", false⟩
theorem rule_089c427b2d2f_20 (e : Evidence) :
    review check_089c427b2d2f_20 e = seen check_089c427b2d2f_20 ↔
    e.scope check_089c427b2d2f_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_089c427b2d2f_20.principal = .yes ∧ e.competent check_089c427b2d2f_20.principal check_089c427b2d2f_20.act = .yes ∧
    partnerStatus check_089c427b2d2f_20 e = .yes ∧ e.recorded check_089c427b2d2f_20.act = .yes :=
  seen_iff check_089c427b2d2f_20 e
example : tests check_089c427b2d2f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十六条（节选）　一个物业服务区域由一个物业服务人实施物业服务。
办理事项与权限核对
-/
def check_8fbd45f5ed53_66 : Rule :=
  ⟨"一个物业服务区域", "一个物业服务人", none, "实施物业服务", false⟩
theorem rule_8fbd45f5ed53_66 (e : Evidence) :
    review check_8fbd45f5ed53_66 e = seen check_8fbd45f5ed53_66 ↔
    e.scope check_8fbd45f5ed53_66.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8fbd45f5ed53_66.principal = .yes ∧ e.competent check_8fbd45f5ed53_66.principal check_8fbd45f5ed53_66.act = .yes ∧
    partnerStatus check_8fbd45f5ed53_66 e = .yes ∧ e.recorded check_8fbd45f5ed53_66.act = .yes :=
  seen_iff check_8fbd45f5ed53_66 e
example : tests check_8fbd45f5ed53_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十五条（节选）　具体办法由省人民政府制定。
办理事项与权限核对
-/
def check_0d63188a0bfd_25 : Rule :=
  ⟨"具体办法", "省人民政府", none, "制定", false⟩
theorem rule_0d63188a0bfd_25 (e : Evidence) :
    review check_0d63188a0bfd_25 e = seen check_0d63188a0bfd_25 ↔
    e.scope check_0d63188a0bfd_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0d63188a0bfd_25.principal = .yes ∧ e.competent check_0d63188a0bfd_25.principal check_0d63188a0bfd_25.act = .yes ∧
    partnerStatus check_0d63188a0bfd_25 e = .yes ∧ e.recorded check_0d63188a0bfd_25.act = .yes :=
  seen_iff check_0d63188a0bfd_25 e
example : tests check_0d63188a0bfd_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第九条（节选）　节水规划的修改，由本级人民政府按照原编制程序组织修改。
办理事项与权限核对
-/
def check_d0ebfe740a93_9 : Rule :=
  ⟨"节水规划的修改，", "本级人民政府", none, "按照原编制程序组织修改", false⟩
theorem rule_d0ebfe740a93_9 (e : Evidence) :
    review check_d0ebfe740a93_9 e = seen check_d0ebfe740a93_9 ↔
    e.scope check_d0ebfe740a93_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d0ebfe740a93_9.principal = .yes ∧ e.competent check_d0ebfe740a93_9.principal check_d0ebfe740a93_9.act = .yes ∧
    partnerStatus check_d0ebfe740a93_9 e = .yes ∧ e.recorded check_d0ebfe740a93_9.act = .yes :=
  seen_iff check_d0ebfe740a93_9 e
example : tests check_d0ebfe740a93_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第十六条（节选）　开展水平衡测试的具体办法由水行政主管部门制定。
办理事项与权限核对
-/
def check_d0ebfe740a93_16 : Rule :=
  ⟨"开展水平衡测试的具体办法", "水行政主管部门", none, "制定", false⟩
theorem rule_d0ebfe740a93_16 (e : Evidence) :
    review check_d0ebfe740a93_16 e = seen check_d0ebfe740a93_16 ↔
    e.scope check_d0ebfe740a93_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d0ebfe740a93_16.principal = .yes ∧ e.competent check_d0ebfe740a93_16.principal check_d0ebfe740a93_16.act = .yes ∧
    partnerStatus check_d0ebfe740a93_16 e = .yes ∧ e.recorded check_d0ebfe740a93_16.act = .yes :=
  seen_iff check_d0ebfe740a93_16 e
example : tests check_d0ebfe740a93_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
