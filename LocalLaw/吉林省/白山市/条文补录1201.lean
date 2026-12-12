import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十条（节选）　市、县（市、区）农业农村主管部门应当会同有关部门编制本行政区域内农村人居环境治理规划，
会同办理
-/
def check_1b4b68a579c9_10 : Rule := ⟨.joint, "市、县（市、区）农业农村主管部门", "会同有关部门", "编制本行政区域内农村人居环境治理规划"⟩
theorem rule_1b4b68a579c9_10 (e : Evidence) :
    review check_1b4b68a579c9_10 e = .complete ↔ fulfilled check_1b4b68a579c9_10 e :=
  complete_iff check_1b4b68a579c9_10 e
example : tests check_1b4b68a579c9_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第二十五条（节选）　城市供水设施发生紧急事故，危及公共安全的，城市供水企业应当立即采取紧急措施，
立即办理
-/
def check_7c72b167ed04_25 : Rule := ⟨.time, "城市供水设施发生紧急事故，危及公共安全的，城市供水企业", "立即", "采取紧急措施"⟩
theorem rule_7c72b167ed04_25 (e : Evidence) :
    review check_7c72b167ed04_25 e = .complete ↔ fulfilled check_7c72b167ed04_25 e :=
  complete_iff check_7c72b167ed04_25 e
example : tests check_7c72b167ed04_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第十六条（节选）　遇有大风、暴雨、暴雪预警预报和其他恶劣天气，应当立即启动应急预案。
立即办理
-/
def check_966d6c2c0b57_16 : Rule := ⟨.time, "遇有大风、暴雨、暴雪预警预报和其他恶劣天气，", "立即", "启动应急预案"⟩
theorem rule_966d6c2c0b57_16 (e : Evidence) :
    review check_966d6c2c0b57_16 e = .complete ↔ fulfilled check_966d6c2c0b57_16 e :=
  complete_iff check_966d6c2c0b57_16 e
example : tests check_966d6c2c0b57_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第十七条（节选）　户外广告和招牌中的图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损的，设置人应当及时修复、清洗或者拆除。
及时办理
-/
def check_966d6c2c0b57_17 : Rule := ⟨.time, "户外广告和招牌中的图案、文字、灯光显示不全或者污浊、腐蚀、陈旧、破损的，设置人", "及时", "修复、清洗或者拆除"⟩
theorem rule_966d6c2c0b57_17 (e : Evidence) :
    review check_966d6c2c0b57_17 e = .complete ↔ fulfilled check_966d6c2c0b57_17 e :=
  complete_iff check_966d6c2c0b57_17 e
example : tests check_966d6c2c0b57_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二十三条（节选）　违法行为人接受处理的,城市管理行政主管部门应当及时书面通知有关电信部门予以恢复使用。
及时办理
-/
def check_966d6c2c0b57_23 : Rule := ⟨.time, "违法行为人接受处理的,城市管理行政主管部门", "及时", "书面通知有关电信部门予以恢复使用"⟩
theorem rule_966d6c2c0b57_23 (e : Evidence) :
    review check_966d6c2c0b57_23 e = .complete ↔ fulfilled check_966d6c2c0b57_23 e :=
  complete_iff check_966d6c2c0b57_23 e
example : tests check_966d6c2c0b57_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十三条（节选）　责任人应当及时将本责任区内的冰雪清理到指定位置。
及时办理
-/
def check_042c20f82110_13 : Rule := ⟨.time, "责任人", "及时", "将本责任区内的冰雪清理到指定位置"⟩
theorem rule_042c20f82110_13 (e : Evidence) :
    review check_042c20f82110_13 e = .complete ↔ fulfilled check_042c20f82110_13 e :=
  complete_iff check_042c20f82110_13 e
example : tests check_042c20f82110_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第六条（节选）　城市中的单位和有劳动能力的公民，应当依照国家、省有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_a3f9aa505df8_6 : Rule := ⟨.basis, "城市中的单位和有劳动能力的公民，", "依照国家、省有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_a3f9aa505df8_6 (e : Evidence) :
    review check_a3f9aa505df8_6 e = .complete ↔ fulfilled check_a3f9aa505df8_6 e :=
  complete_iff check_a3f9aa505df8_6 e
example : tests check_a3f9aa505df8_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第八条（节选）　城市绿化主管部门应当向社会公布投诉举报方式，
社会公开
-/
def check_a3f9aa505df8_8 : Rule := ⟨.publicNotice, "城市绿化主管部门", "向社会", "公布投诉举报方式"⟩
theorem rule_a3f9aa505df8_8 (e : Evidence) :
    review check_a3f9aa505df8_8 e = .complete ↔ fulfilled check_a3f9aa505df8_8 e :=
  complete_iff check_a3f9aa505df8_8 e
example : tests check_a3f9aa505df8_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第五条（节选）　接受移送的部门和机构应当及时进行处理，
及时办理
-/
def check_2fd8bc6eea64_5 : Rule := ⟨.time, "接受移送的部门和机构", "及时", "进行处理"⟩
theorem rule_2fd8bc6eea64_5 (e : Evidence) :
    review check_2fd8bc6eea64_5 e = .complete ↔ fulfilled check_2fd8bc6eea64_5 e :=
  complete_iff check_2fd8bc6eea64_5 e
example : tests check_2fd8bc6eea64_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十六条（节选）　挖掘城市道路遇到测量标志、地下管线、文物等，应当立即采取保护措施，
立即办理
-/
def check_d42ab9f75bbe_26 : Rule := ⟨.time, "挖掘城市道路遇到测量标志、地下管线、文物等，", "立即", "采取保护措施"⟩
theorem rule_d42ab9f75bbe_26 (e : Evidence) :
    review check_d42ab9f75bbe_26 e = .complete ↔ fulfilled check_d42ab9f75bbe_26 e :=
  complete_iff check_d42ab9f75bbe_26 e
example : tests check_d42ab9f75bbe_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十二条（节选）　突发水环境事件可能影响公众健康和环境安全的，应当及时发布预警信息，
及时办理
-/
def check_d69535dbb2d1_12 : Rule := ⟨.time, "突发水环境事件可能影响公众健康和环境安全的，", "及时", "发布预警信息"⟩
theorem rule_d69535dbb2d1_12 (e : Evidence) :
    review check_d69535dbb2d1_12 e = .complete ↔ fulfilled check_d69535dbb2d1_12 e :=
  complete_iff check_d69535dbb2d1_12 e
example : tests check_d69535dbb2d1_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当每年向同级人民代表大会或者常务委员会报告生态文明建设规划执行情况。
逐年办理
-/
def check_5aec7c0eed10_37 : Rule := ⟨.period, "市、县（市、区）人民政府", "每年", "向同级人民代表大会或者常务委员会报告生态文明建设规划执行情况"⟩
theorem rule_5aec7c0eed10_37 (e : Evidence) :
    review check_5aec7c0eed10_37 e = .complete ↔ fulfilled check_5aec7c0eed10_37 e :=
  complete_iff check_5aec7c0eed10_37 e
example : tests check_5aec7c0eed10_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十九条（节选）　审计机关应当按照有关规定对领导干部实行自然资源资产离任审计。
依指定依据办理
-/
def check_5aec7c0eed10_39 : Rule := ⟨.basis, "审计机关", "按照有关规定", "对领导干部实行自然资源资产离任审计"⟩
theorem rule_5aec7c0eed10_39 (e : Evidence) :
    review check_5aec7c0eed10_39 e = .complete ↔ fulfilled check_5aec7c0eed10_39 e :=
  complete_iff check_5aec7c0eed10_39 e
example : tests check_5aec7c0eed10_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十三条（节选）　在进行建设工程或者在农业生产中，任何单位或者个人发现其他文化遗存的，应当立即停止作业、保护现场、报告当地文物主管部门。
立即办理
-/
def check_97fb5d52596e_13 : Rule := ⟨.time, "在进行建设工程或者在农业生产中，任何单位或者个人发现其他文化遗存的，", "立即", "停止作业、保护现场、报告当地文物主管部门"⟩
theorem rule_97fb5d52596e_13 (e : Evidence) :
    review check_97fb5d52596e_13 e = .complete ↔ fulfilled check_97fb5d52596e_13 e :=
  complete_iff check_97fb5d52596e_13 e
example : tests check_97fb5d52596e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二十一条（节选）　市、江源区人民政府环境保护、水行政部门和有关单位，对水源保护区及相关流域、区域进行现场检查时，被检查单位或个人应当如实反映情况，
如实提供
-/
def check_4c3cfbd4396d_21 : Rule := ⟨.truthful, "市、江源区人民政府环境保护、水行政部门和有关单位，对水源保护区及相关流域、区域进行现场检查时，被检查单位或个人", "如实", "反映情况"⟩
theorem rule_4c3cfbd4396d_21 (e : Evidence) :
    review check_4c3cfbd4396d_21 e = .complete ↔ fulfilled check_4c3cfbd4396d_21 e :=
  complete_iff check_4c3cfbd4396d_21 e
example : tests check_4c3cfbd4396d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
