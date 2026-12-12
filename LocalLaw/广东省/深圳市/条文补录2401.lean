import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十三条（节选）　市政府在办理代表议案过程中，如遇特殊情况需对办理方案的时间、措施等作较大调整的，应当向常务委员会提出调整方案报告。
报告报送要求
-/
def check_058c7ceaaf3c_13 : Rule := ⟨"市政府在办理代表议案过程中，如遇特殊情况需对办理方案的时间、措施等作较大调整的，", none, "向常务委员会提出调整方案", none, .report, "报告", ""⟩
theorem rule_058c7ceaaf3c_13 (e : Evidence) :
    review check_058c7ceaaf3c_13 e = .missing ↔ gap check_058c7ceaaf3c_13 e :=
  gap_iff check_058c7ceaaf3c_13 e
example : tests check_058c7ceaaf3c_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会关于代表议案办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f38a853387
原文节选
第十四条（节选）　代表议案办理完毕，市政府应当向常务委员会提交办结报告。
报告报送要求
-/
def check_058c7ceaaf3c_14 : Rule := ⟨"代表议案办理完毕，市政府", none, "向常务委员会", none, .report, "提交", "办结报告"⟩
theorem rule_058c7ceaaf3c_14 (e : Evidence) :
    review check_058c7ceaaf3c_14 e = .missing ↔ gap check_058c7ceaaf3c_14 e :=
  gap_iff check_058c7ceaaf3c_14 e
example : tests check_058c7ceaaf3c_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十五条（节选）　经营者应当将五年及年度经营计划、年度经营报告以及企业名称、地址和董事会以及经营班子主要成员的变更情况等信息及时报监管部门备案。
登记备案要求
-/
def check_0549520b35d8_25 : Rule := ⟨"经营者", none, "将五年及年度经营计划、年度经营报告以及企业名称、地址和董事会以及经营班子主要成员的变更情况等信息及时报监管部门", none, .register, "备案", ""⟩
theorem rule_0549520b35d8_25 (e : Evidence) :
    review check_0549520b35d8_25 e = .missing ↔ gap check_0549520b35d8_25 e :=
  gap_iff check_0549520b35d8_25 e
example : tests check_0549520b35d8_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十六条（节选）　经营者应当于每年五月底以前将其经过审计的上年度财务报表向社会公布。
公示公开要求
-/
def check_0549520b35d8_26 : Rule := ⟨"经营者", none, "于每年五月底以前将其经过审计的上年度财务报表", some "向社会", .publish, "公布", ""⟩
theorem rule_0549520b35d8_26 (e : Evidence) :
    review check_0549520b35d8_26 e = .missing ↔ gap check_0549520b35d8_26 e :=
  gap_iff check_0549520b35d8_26 e
example : tests check_0549520b35d8_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十三条（节选）　经营者应当对各项公用设施的图纸等资料进行收集、整理和归档，
登记备案要求
-/
def check_0549520b35d8_33 : Rule := ⟨"经营者", none, "对各项公用设施的图纸等资料进行收集、整理和", none, .register, "归档", ""⟩
theorem rule_0549520b35d8_33 (e : Evidence) :
    review check_0549520b35d8_33 e = .missing ↔ gap check_0549520b35d8_33 e :=
  gap_iff check_0549520b35d8_33 e
example : tests check_0549520b35d8_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十九条（节选）　举办犬只展览活动的，组织者应当在活动开始七日前向活动所在地的区主管部门备案。
登记备案要求
-/
def check_34e6d804f432_29 : Rule := ⟨"举办犬只展览活动的，组织者", none, "在活动开始七日前向活动所在地的区主管部门", none, .register, "备案", ""⟩
theorem rule_34e6d804f432_29 (e : Evidence) :
    review check_34e6d804f432_29 e = .missing ↔ gap check_34e6d804f432_29 e :=
  gap_iff check_34e6d804f432_29 e
example : tests check_34e6d804f432_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第五十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_eed50226ea34_50 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_eed50226ea34_50 (e : Evidence) :
    review check_eed50226ea34_50 e = .missing ↔ gap check_eed50226ea34_50 e :=
  gap_iff check_eed50226ea34_50 e
example : tests check_eed50226ea34_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十九条（节选）　公布法规的公告应当载明该法规的制定机关以及通过、批准和实施日期。
登记备案要求
-/
def check_eed50226ea34_69 : Rule := ⟨"公布法规的公告", none, "", none, .register, "载明", "该法规的制定机关以及通过、批准和实施日期"⟩
theorem rule_eed50226ea34_69 (e : Evidence) :
    review check_eed50226ea34_69 e = .missing ↔ gap check_eed50226ea34_69 e :=
  gap_iff check_eed50226ea34_69 e
example : tests check_eed50226ea34_69 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第七十八条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_eed50226ea34_78 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_eed50226ea34_78 (e : Evidence) :
    review check_eed50226ea34_78 e = .missing ↔ gap check_eed50226ea34_78 e :=
  gap_iff check_eed50226ea34_78 e
example : tests check_eed50226ea34_78 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第四十九条（节选）　有关部门制定的专业安全事故应急救援预案应当报本级安全管理委员会备案。
登记备案要求
-/
def check_622b7411ad0a_49 : Rule := ⟨"有关部门制定的专业安全事故应急救援预案", none, "报本级安全管理委员会", none, .register, "备案", ""⟩
theorem rule_622b7411ad0a_49 (e : Evidence) :
    review check_622b7411ad0a_49 e = .missing ↔ gap check_622b7411ad0a_49 e :=
  gap_iff check_622b7411ad0a_49 e
example : tests check_622b7411ad0a_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第八条（节选）　深圳大运会组委会应当发布深圳大运会知识产权使用计划，
公示公开要求
-/
def check_dfaa6934c8e3_8 : Rule := ⟨"深圳大运会组委会", none, "", none, .publish, "发布", "深圳大运会知识产权使用计划"⟩
theorem rule_dfaa6934c8e3_8 (e : Evidence) :
    review check_dfaa6934c8e3_8 e = .missing ↔ gap check_dfaa6934c8e3_8 e :=
  gap_iff check_dfaa6934c8e3_8 e
example : tests check_dfaa6934c8e3_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十四条（节选）　年设计用水量在三万立方米以上的新建、扩建、改建建设项目应当在可行性研究阶段编制用水节水评估报告，
报告报送要求
-/
def check_cbe905faf8ac_24 : Rule := ⟨"年设计用水量在三万立方米以上的新建、扩建、改建建设项目", none, "在可行性研究阶段编制用水节水评估", none, .report, "报告", ""⟩
theorem rule_cbe905faf8ac_24 (e : Evidence) :
    review check_cbe905faf8ac_24 e = .missing ↔ gap check_cbe905faf8ac_24 e :=
  gap_iff check_cbe905faf8ac_24 e
example : tests check_cbe905faf8ac_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第十一条（节选）　企业标准应当报市、区主管部门及市市场监管部门备案。
登记备案要求
-/
def check_b8df6aa54308_11 : Rule := ⟨"企业标准", none, "报市、区主管部门及市市场监管部门", none, .register, "备案", ""⟩
theorem rule_b8df6aa54308_11 (e : Evidence) :
    review check_b8df6aa54308_11 e = .missing ↔ gap check_b8df6aa54308_11 e :=
  gap_iff check_b8df6aa54308_11 e
example : tests check_b8df6aa54308_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
