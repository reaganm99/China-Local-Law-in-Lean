import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十五条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_72594047bd5b_15 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_72594047bd5b_15 (e : Evidence) :
    review check_72594047bd5b_15 e = .missing ↔ gap check_72594047bd5b_15 e :=
  gap_iff check_72594047bd5b_15 e
example : tests check_72594047bd5b_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十一条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_72594047bd5b_21 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_72594047bd5b_21 (e : Evidence) :
    review check_72594047bd5b_21 e = .missing ↔ gap check_72594047bd5b_21 e :=
  gap_iff check_72594047bd5b_21 e
example : tests check_72594047bd5b_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第四十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_72594047bd5b_45 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_72594047bd5b_45 (e : Evidence) :
    review check_72594047bd5b_45 e = .missing ↔ gap check_72594047bd5b_45 e :=
  gap_iff check_72594047bd5b_45 e
example : tests check_72594047bd5b_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第八条（节选）　住房和城乡建设主管部门应当公布举报方式，
公示公开要求
-/
def check_08d775fd3901_8 : Rule := ⟨"住房和城乡建设主管部门", none, "", none, .publish, "公布", "举报方式"⟩
theorem rule_08d775fd3901_8 (e : Evidence) :
    review check_08d775fd3901_8 e = .missing ↔ gap check_08d775fd3901_8 e :=
  gap_iff check_08d775fd3901_8 e
example : tests check_08d775fd3901_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十三条（节选）　保护名录应当载明保护对象的名称、产权属性、保护类别、区位、建成时间、历史价值等内容。
登记备案要求
-/
def check_08d775fd3901_13 : Rule := ⟨"保护名录", none, "", none, .register, "载明", "保护对象的名称、产权属性、保护类别、区位、建成时间、历史价值等内容"⟩
theorem rule_08d775fd3901_13 (e : Evidence) :
    review check_08d775fd3901_13 e = .missing ↔ gap check_08d775fd3901_13 e :=
  gap_iff check_08d775fd3901_13 e
example : tests check_08d775fd3901_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第八条（节选）　市、县（市、区）人民政府文物主管部门应当公布相关违法行为的投诉、举报方式，
公示公开要求
-/
def check_c2bddb678f07_8 : Rule := ⟨"市、县（市、区）人民政府文物主管部门", none, "", none, .publish, "公布", "相关违法行为的投诉、举报方式"⟩
theorem rule_c2bddb678f07_8 (e : Evidence) :
    review check_c2bddb678f07_8 e = .missing ↔ gap check_c2bddb678f07_8 e :=
  gap_iff check_c2bddb678f07_8 e
example : tests check_c2bddb678f07_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十三条（节选）　保护名录应当载明保护对象的名称、权利属性、保护类别、地理位置、所属时代、保护价值等内容。
登记备案要求
-/
def check_c2bddb678f07_13 : Rule := ⟨"保护名录", none, "", none, .register, "载明", "保护对象的名称、权利属性、保护类别、地理位置、所属时代、保护价值等内容"⟩
theorem rule_c2bddb678f07_13 (e : Evidence) :
    review check_c2bddb678f07_13 e = .missing ↔ gap check_c2bddb678f07_13 e :=
  gap_iff check_c2bddb678f07_13 e
example : tests check_c2bddb678f07_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第三十六条（节选）　业主委员会、县（市、区）住房城乡建设主管部门应当于每年第一季度对上一年度增值收益和分配情况进行公示。
公示公开要求
-/
def check_f64256987074_36 : Rule := ⟨"业主委员会、县（市、区）住房城乡建设主管部门", none, "于每年第一季度对上一年度增值收益和分配情况", some "进行", .publish, "公示", ""⟩
theorem rule_f64256987074_36 (e : Evidence) :
    review check_f64256987074_36 e = .missing ↔ gap check_f64256987074_36 e :=
  gap_iff check_f64256987074_36 e
example : tests check_f64256987074_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
