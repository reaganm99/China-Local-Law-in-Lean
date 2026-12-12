import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十条（节选）　供热主管部门在采暖期内应当公布二十四小时监督举报电话，
公示公开要求
-/
def check_9320edbd03ef_30 : Rule := ⟨"供热主管部门在采暖期内", none, "", none, .publish, "公布", "二十四小时监督举报电话"⟩
theorem rule_9320edbd03ef_30 (e : Evidence) :
    review check_9320edbd03ef_30 e = .missing ↔ gap check_9320edbd03ef_30 e :=
  gap_iff check_9320edbd03ef_30 e
example : tests check_9320edbd03ef_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第四十四条（节选）　供热单位维修和服务收费项目内容应当向社会公布，
公示公开要求
-/
def check_9320edbd03ef_44 : Rule := ⟨"供热单位维修和服务收费项目内容", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_9320edbd03ef_44 (e : Evidence) :
    review check_9320edbd03ef_44 e = .missing ↔ gap check_9320edbd03ef_44 e :=
  gap_iff check_9320edbd03ef_44 e
example : tests check_9320edbd03ef_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第二十五条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_9c707c404940_25 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_9c707c404940_25 (e : Evidence) :
    review check_9c707c404940_25 e = .missing ↔ gap check_9c707c404940_25 e :=
  gap_iff check_9c707c404940_25 e
example : tests check_9c707c404940_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第五十五条（节选）　市、县（市）人民政府应当向本级人民代表大会常务委员会报告城乡规划的实施情况，
报告报送要求
-/
def check_c9f8eb2faa87_55 : Rule := ⟨"市、县（市）人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "城乡规划的实施情况"⟩
theorem rule_c9f8eb2faa87_55 (e : Evidence) :
    review check_c9f8eb2faa87_55 e = .missing ↔ gap check_c9f8eb2faa87_55 e :=
  gap_iff check_c9f8eb2faa87_55 e
example : tests check_c9f8eb2faa87_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十九条（节选）　石油、化工、印刷、汽车维修喷涂等排放挥发性有机物的企业应当记录原辅材料的挥发性有机物含量、使用量、废弃量，
登记备案要求
-/
def check_685506ab50f3_49 : Rule := ⟨"石油、化工、印刷、汽车维修喷涂等排放挥发性有机物的企业", none, "", none, .register, "记录", "原辅材料的挥发性有机物含量、使用量、废弃量"⟩
theorem rule_685506ab50f3_49 (e : Evidence) :
    review check_685506ab50f3_49 e = .missing ↔ gap check_685506ab50f3_49 e :=
  gap_iff check_685506ab50f3_49 e
example : tests check_685506ab50f3_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三十三条（节选）　对肉品生产经营者进行监督检查，应当记录监督检查的情况和处理结果。
登记备案要求
-/
def check_05399d7e0318_33 : Rule := ⟨"对肉品生产经营者进行监督检查，", none, "", none, .register, "记录", "监督检查的情况和处理结果"⟩
theorem rule_05399d7e0318_33 (e : Evidence) :
    review check_05399d7e0318_33 e = .missing ↔ gap check_05399d7e0318_33 e :=
  gap_iff check_05399d7e0318_33 e
example : tests check_05399d7e0318_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
