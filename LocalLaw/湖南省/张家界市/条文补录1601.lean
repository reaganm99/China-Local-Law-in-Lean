import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第三十九条（节选）　市人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_97552dd6ac9a_39 : Rule := ⟨.compile, "市人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_97552dd6ac9a_39 (e : Evidence) :
    review check_97552dd6ac9a_39 e = .missing ↔ gap check_97552dd6ac9a_39 e :=
  gap_iff check_97552dd6ac9a_39 e
example : tests check_97552dd6ac9a_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第四十条（节选）　市、区县人民政府应当建立统一的旅游市场监管联动机制和信息反馈机制，
建立或设立事项
-/
def check_3511dabcf897_40 : Rule := ⟨.establish, "市、区县人民政府", "统一的旅游市场监管联动机制和信息反馈机制"⟩
theorem rule_3511dabcf897_40 (e : Evidence) :
    review check_3511dabcf897_40 e = .missing ↔ gap check_3511dabcf897_40 e :=
  gap_iff check_3511dabcf897_40 e
example : tests check_3511dabcf897_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第十五条（节选）　市、县（区）人民政府应当建立定期巡树制度，
建立或设立事项
-/
def check_2a9fef91f002_15 : Rule := ⟨.establish, "市、县（区）人民政府", "定期巡树制度"⟩
theorem rule_2a9fef91f002_15 (e : Evidence) :
    review check_2a9fef91f002_15 e = .missing ↔ gap check_2a9fef91f002_15 e :=
  gap_iff check_2a9fef91f002_15 e
example : tests check_2a9fef91f002_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十条（节选）　县（区）人民政府城市管理部门应当建立健全城市主次干道临街建筑物和公共设施定期清洗制度，
建立与健全事项
-/
def check_bad13381ab3a_20 : Rule := ⟨.both, "县（区）人民政府城市管理部门", "城市主次干道临街建筑物和公共设施定期清洗制度"⟩
theorem rule_bad13381ab3a_20 (e : Evidence) :
    review check_bad13381ab3a_20 e = .missing ↔ gap check_bad13381ab3a_20 e :=
  gap_iff check_bad13381ab3a_20 e
example : tests check_bad13381ab3a_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文节选
第九条（节选）　监理单位应当将扬尘污染防治纳入监理内容，
纳入或列入事项
-/
def check_9cc4ad6b4b80_9 : Rule := ⟨.includeIn "监理内容", "监理单位", "扬尘污染防治"⟩
theorem rule_9cc4ad6b4b80_9 (e : Evidence) :
    review check_9cc4ad6b4b80_9 e = .missing ↔ gap check_9cc4ad6b4b80_9 e :=
  gap_iff check_9cc4ad6b4b80_9 e
example : tests check_9cc4ad6b4b80_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第四十三条（节选）　窗口服务行业和单位应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_6ec67b33b8f9_43 : Rule := ⟨.formulate, "窗口服务行业和单位", "职业道德规范和优质服务标准"⟩
theorem rule_6ec67b33b8f9_43 (e : Evidence) :
    review check_6ec67b33b8f9_43 e = .missing ↔ gap check_6ec67b33b8f9_43 e :=
  gap_iff check_6ec67b33b8f9_43 e
example : tests check_6ec67b33b8f9_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第四条（节选）　价格主管部门应当建立文化演艺、景区交通、景区景点等旅游项目成本监管制度；
建立或设立事项
-/
def check_a99f6600d799_4 : Rule := ⟨.establish, "价格主管部门", "文化演艺、景区交通、景区景点等旅游项目成本监管制度"⟩
theorem rule_a99f6600d799_4 (e : Evidence) :
    review check_a99f6600d799_4 e = .missing ↔ gap check_a99f6600d799_4 e :=
  gap_iff check_a99f6600d799_4 e
example : tests check_a99f6600d799_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第三十四条（节选）　市、县（区）、乡镇人民政府应当建立和完善爱国卫生工作经费保障机制，
建立与健全事项
-/
def check_ee65727510aa_34 : Rule := ⟨.both, "市、县（区）、乡镇人民政府", "爱国卫生工作经费保障机制"⟩
theorem rule_ee65727510aa_34 (e : Evidence) :
    review check_ee65727510aa_34 e = .missing ↔ gap check_ee65727510aa_34 e :=
  gap_iff check_ee65727510aa_34 e
example : tests check_ee65727510aa_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
