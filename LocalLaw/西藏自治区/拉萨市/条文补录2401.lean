import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十二条（节选）　市人民代表大会举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当向会议提出工作报告；
报告报送要求
-/
def check_ebd26707a46a_32 : Rule := ⟨"市人民代表大会举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_ebd26707a46a_32 (e : Evidence) :
    review check_ebd26707a46a_32 e = .missing ↔ gap check_ebd26707a46a_32 e :=
  gap_iff check_ebd26707a46a_32 e
example : tests check_ebd26707a46a_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十九条（节选）　选举结果，由会议主持人当场宣布，并应当公布候选人得票数。
公示公开要求
-/
def check_ebd26707a46a_39 : Rule := ⟨"选举结果，由会议主持人当场宣布，并", none, "", none, .publish, "公布", "候选人得票数"⟩
theorem rule_ebd26707a46a_39 (e : Evidence) :
    review check_ebd26707a46a_39 e = .missing ↔ gap check_ebd26707a46a_39 e :=
  gap_iff check_ebd26707a46a_39 e
example : tests check_ebd26707a46a_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十四条（节选）　听证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_44fe35306cd6_44 : Rule := ⟨"听证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_44fe35306cd6_44 (e : Evidence) :
    review check_44fe35306cd6_44 e = .missing ↔ gap check_44fe35306cd6_44 e :=
  gap_iff check_44fe35306cd6_44 e
example : tests check_44fe35306cd6_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十四条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_44fe35306cd6_64 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_44fe35306cd6_64 (e : Evidence) :
    review check_44fe35306cd6_64 e = .missing ↔ gap check_44fe35306cd6_64 e :=
  gap_iff check_44fe35306cd6_64 e
example : tests check_44fe35306cd6_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第七十条（节选）　地方性法规清理情况以及处理意见，应当向市人民代表大会常务委员会主任会议报告。
报告报送要求
-/
def check_44fe35306cd6_70 : Rule := ⟨"地方性法规清理情况以及处理意见，", none, "向市人民代表大会常务委员会主任会议", none, .report, "报告", ""⟩
theorem rule_44fe35306cd6_70 (e : Evidence) :
    review check_44fe35306cd6_70 e = .missing ↔ gap check_44fe35306cd6_70 e :=
  gap_iff check_44fe35306cd6_70 e
example : tests check_44fe35306cd6_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十六条（节选）　法律、法规对建设项目在环境保护、地质灾害、消防、抗震、防雷、防洪等有明确要求的，建设单位在申请办理建设用地规划许可证时，应当向自然资源行政主管部门提交政府有关行政主管部门的书面审查意见；
报告报送要求
-/
def check_e7117aa80d4e_26 : Rule := ⟨"法律、法规对建设项目在环境保护、地质灾害、消防、抗震、防雷、防洪等有明确要求的，建设单位在申请办理建设用地规划许可证时，", none, "向自然资源行政主管部门", none, .report, "提交", "政府有关行政主管部门的书面审查意见"⟩
theorem rule_e7117aa80d4e_26 (e : Evidence) :
    review check_e7117aa80d4e_26 e = .missing ↔ gap check_e7117aa80d4e_26 e :=
  gap_iff check_e7117aa80d4e_26 e
example : tests check_e7117aa80d4e_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第十三条（节选）　经批准在保护区内从事科学研究、教学实习、采集标本、拍摄影片等活动的单位和个人，应当向保护区管理机构提交研究成果副本。
报告报送要求
-/
def check_49b6eea29375_13 : Rule := ⟨"经批准在保护区内从事科学研究、教学实习、采集标本、拍摄影片等活动的单位和个人，", none, "向保护区管理机构", none, .report, "提交", "研究成果副本"⟩
theorem rule_49b6eea29375_13 (e : Evidence) :
    review check_49b6eea29375_13 e = .missing ↔ gap check_49b6eea29375_13 e :=
  gap_iff check_49b6eea29375_13 e
example : tests check_49b6eea29375_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十条（节选）　建设项目竣工验收报告中应当载明海绵城市设施建设情况。
登记备案要求
-/
def check_f4b7430b8971_20 : Rule := ⟨"建设项目竣工验收报告中", none, "", none, .register, "载明", "海绵城市设施建设情况"⟩
theorem rule_f4b7430b8971_20 (e : Evidence) :
    review check_f4b7430b8971_20 e = .missing ↔ gap check_f4b7430b8971_20 e :=
  gap_iff check_f4b7430b8971_20 e
example : tests check_f4b7430b8971_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
