import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十七条（节选）　市、县人民代表大会及其常务委员会应当加强对本行政区域优化营商环境工作的监督。
加强工作
-/
def check_0935029951d5_47 : Rule := ⟨"市、县人民代表大会及其常务委员会", .strengthen, "对本行政区域优化营商环境工作的监督"⟩
theorem rule_0935029951d5_47 (e : Evidence) :
    review check_0935029951d5_47 e = .missing ↔ gap check_0935029951d5_47 e :=
  gap_iff check_0935029951d5_47 e
example : tests check_0935029951d5_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十五条（节选）　市、县人民政府及其有关部门应当加强企业家队伍培育，
加强工作
-/
def check_0935029951d5_55 : Rule := ⟨"市、县人民政府及其有关部门", .strengthen, "企业家队伍培育"⟩
theorem rule_0935029951d5_55 (e : Evidence) :
    review check_0935029951d5_55 e = .missing ↔ gap check_0935029951d5_55 e :=
  gap_iff check_0935029951d5_55 e
example : tests check_0935029951d5_55 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十二条（节选）　市、县人民政府及其有关部门应当加强对千山寺庙音乐、千山黄田冻石、海城高跷秧歌、岫岩玉雕、岫岩剪纸等地方特色传统文化、非物质文化遗产、文物资源的保护和宣传,打造特色鲜明的城市文化品牌。
加强工作
-/
def check_0935029951d5_62 : Rule := ⟨"市、县人民政府及其有关部门", .strengthen, "对千山寺庙音乐、千山黄田冻石、海城高跷秧歌、岫岩玉雕、岫岩剪纸等地方特色传统文化、非物质文化遗产、文物资源的保护和宣传,打造特色鲜明的城市文化品牌"⟩
theorem rule_0935029951d5_62 (e : Evidence) :
    review check_0935029951d5_62 e = .missing ↔ gap check_0935029951d5_62 e :=
  gap_iff check_0935029951d5_62 e
example : tests check_0935029951d5_62 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十九条（节选）　市、县（市）区人民政府应当加强信息服务平台建设，
加强工作
-/
def check_0463d0d9bf6c_29 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "信息服务平台建设"⟩
theorem rule_0463d0d9bf6c_29 (e : Evidence) :
    review check_0463d0d9bf6c_29 e = .missing ↔ gap check_0463d0d9bf6c_29 e :=
  gap_iff check_0463d0d9bf6c_29 e
example : tests check_0463d0d9bf6c_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对古树名木保护工作的组织领导，
加强工作
-/
def check_9f8125b16bc6_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对古树名木保护工作的组织领导"⟩
theorem rule_9f8125b16bc6_4 (e : Evidence) :
    review check_9f8125b16bc6_4 e = .missing ↔ gap check_9f8125b16bc6_4 e :=
  gap_iff check_9f8125b16bc6_4 e
example : tests check_9f8125b16bc6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第二十六条（节选）　市政管理部门应当加强城市道路挖掘信用管理，
加强工作
-/
def check_b94fc1686d07_26 : Rule := ⟨"市政管理部门", .strengthen, "城市道路挖掘信用管理"⟩
theorem rule_b94fc1686d07_26 (e : Evidence) :
    review check_b94fc1686d07_26 e = .missing ↔ gap check_b94fc1686d07_26 e :=
  gap_iff check_b94fc1686d07_26 e
example : tests check_b94fc1686d07_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对城镇燃气工作的领导，
加强工作
-/
def check_8474f0cee302_3 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对城镇燃气工作的领导"⟩
theorem rule_8474f0cee302_3 (e : Evidence) :
    review check_8474f0cee302_3 e = .missing ↔ gap check_8474f0cee302_3 e :=
  gap_iff check_8474f0cee302_3 e
example : tests check_8474f0cee302_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当加强燃气相关法律、法规的宣传和安全使用教育，
加强工作
-/
def check_8474f0cee302_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "燃气相关法律、法规的宣传和安全使用教育"⟩
theorem rule_8474f0cee302_7 (e : Evidence) :
    review check_8474f0cee302_7 e = .missing ↔ gap check_8474f0cee302_7 e :=
  gap_iff check_8474f0cee302_7 e
example : tests check_8474f0cee302_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第三十五条（节选）　城镇绿化行政主管部门和镇人民政府应当加强城镇绿化资源调查，
加强工作
-/
def check_b6151985deb4_35 : Rule := ⟨"城镇绿化行政主管部门和镇人民政府", .strengthen, "城镇绿化资源调查"⟩
theorem rule_b6151985deb4_35 (e : Evidence) :
    review check_b6151985deb4_35 e = .missing ↔ gap check_b6151985deb4_35 e :=
  gap_iff check_b6151985deb4_35 e
example : tests check_b6151985deb4_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第七条（节选）　市、县（市）区人民政府应当加强热线工作保障，
加强工作
-/
def check_91d11344c4e4_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "热线工作保障"⟩
theorem rule_91d11344c4e4_7 (e : Evidence) :
    review check_91d11344c4e4_7 e = .missing ↔ gap check_91d11344c4e4_7 e :=
  gap_iff check_91d11344c4e4_7 e
example : tests check_91d11344c4e4_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门应当加强气象灾害防御人才队伍建设，
加强工作
-/
def check_7edc535ebdf6_8 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "气象灾害防御人才队伍建设"⟩
theorem rule_7edc535ebdf6_8 (e : Evidence) :
    review check_7edc535ebdf6_8 e = .missing ↔ gap check_7edc535ebdf6_8 e :=
  gap_iff check_7edc535ebdf6_8 e
example : tests check_7edc535ebdf6_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十条（节选）　市、县（市）区人民政府应当组织气象主管机构和有关部门编制本行政区域的气象灾害专项应急预案，
组织活动
-/
def check_7edc535ebdf6_10 : Rule := ⟨"市、县（市）区人民政府", .organize, "气象主管机构和有关部门编制本行政区域的气象灾害专项应急预案"⟩
theorem rule_7edc535ebdf6_10 (e : Evidence) :
    review check_7edc535ebdf6_10 e = .missing ↔ gap check_7edc535ebdf6_10 e :=
  gap_iff check_7edc535ebdf6_10 e
example : tests check_7edc535ebdf6_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第十七条（节选）　市、县（市）区人民政府应当加强气象灾害监测、预警系统建设，
加强工作
-/
def check_7edc535ebdf6_17 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "气象灾害监测、预警系统建设"⟩
theorem rule_7edc535ebdf6_17 (e : Evidence) :
    review check_7edc535ebdf6_17 e = .missing ↔ gap check_7edc535ebdf6_17 e :=
  gap_iff check_7edc535ebdf6_17 e
example : tests check_7edc535ebdf6_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十五条（节选）　市、县（市）气象主管机构应当组织所属的气象台站对气象灾害进行监测和评估，
组织活动
-/
def check_7edc535ebdf6_25 : Rule := ⟨"市、县（市）气象主管机构", .organize, "所属的气象台站对气象灾害进行监测和评估"⟩
theorem rule_7edc535ebdf6_25 (e : Evidence) :
    review check_7edc535ebdf6_25 e = .missing ↔ gap check_7edc535ebdf6_25 e :=
  gap_iff check_7edc535ebdf6_25 e
example : tests check_7edc535ebdf6_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二十四条（节选）　水行政主管部门应当开展水土保持日常监督检查，
开展活动
-/
def check_bb56fd22be1f_24 : Rule := ⟨"水行政主管部门", .conduct, "水土保持日常监督检查"⟩
theorem rule_bb56fd22be1f_24 (e : Evidence) :
    review check_bb56fd22be1f_24 e = .missing ↔ gap check_bb56fd22be1f_24 e :=
  gap_iff check_bb56fd22be1f_24 e
example : tests check_bb56fd22be1f_24 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十二条（节选）　市、县（市）区农业农村、商务、市场监管等部门应当加强对农产品产地、集贸市场和超市等的管理，
加强工作
-/
def check_6b4fdfd03549_22 : Rule := ⟨"市、县（市）区农业农村、商务、市场监管等部门", .strengthen, "对农产品产地、集贸市场和超市等的管理"⟩
theorem rule_6b4fdfd03549_22 (e : Evidence) :
    review check_6b4fdfd03549_22 e = .missing ↔ gap check_6b4fdfd03549_22 e :=
  gap_iff check_6b4fdfd03549_22 e
example : tests check_6b4fdfd03549_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第九条（节选）　市、县（市）区人民政府应当加强矿山地质环境治理恢复的宣传和教育，
加强工作
-/
def check_cab53316512f_9 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "矿山地质环境治理恢复的宣传和教育"⟩
theorem rule_cab53316512f_9 (e : Evidence) :
    review check_cab53316512f_9 e = .missing ↔ gap check_cab53316512f_9 e :=
  gap_iff check_cab53316512f_9 e
example : tests check_cab53316512f_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十条（节选）　市、县（市）区人民政府及其科技行政部门应当组织科学技术研究开发机构、高等学校、科学技术社会团体和企业事业组织、科学技术人员对本市经济建设和社会发展中的重大共性科学技术问题开展科技攻关，
组织活动
-/
def check_fa3276c16b72_10 : Rule := ⟨"市、县（市）区人民政府及其科技行政部门", .organize, "科学技术研究开发机构、高等学校、科学技术社会团体和企业事业组织、科学技术人员对本市经济建设和社会发展中的重大共性科学技术问题开展科技攻关"⟩
theorem rule_fa3276c16b72_10 (e : Evidence) :
    review check_fa3276c16b72_10 e = .missing ↔ gap check_fa3276c16b72_10 e :=
  gap_iff check_fa3276c16b72_10 e
example : tests check_fa3276c16b72_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
