import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十七条（节选）　立法规划和年度立法计划由主任会议讨论通过，
明示承办与办理环节
-/
def check_ceb1fe453721_17 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "讨论通过"⟩
theorem rule_ceb1fe453721_17 (e : Evidence) :
    review check_ceb1fe453721_17 e = .matched ↔ confirmed check_ceb1fe453721_17 e :=
  matched_iff check_ceb1fe453721_17 e
example : tests check_ceb1fe453721_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第七条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_62d3c5eccecc_7 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_62d3c5eccecc_7 (e : Evidence) :
    review check_62d3c5eccecc_7 e = .matched ↔ confirmed check_62d3c5eccecc_7 e :=
  matched_iff check_62d3c5eccecc_7 e
example : tests check_62d3c5eccecc_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十二条（节选）　预备会议由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_62d3c5eccecc_12 : Rule :=
  ⟨"预备会议", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_62d3c5eccecc_12 (e : Evidence) :
    review check_62d3c5eccecc_12 e = .matched ↔ confirmed check_62d3c5eccecc_12 e :=
  matched_iff check_62d3c5eccecc_12 e
example : tests check_62d3c5eccecc_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十三条（节选）　市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_62d3c5eccecc_53 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会组成人员，辞去市人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_62d3c5eccecc_53 (e : Evidence) :
    review check_62d3c5eccecc_53 e = .matched ↔ confirmed check_62d3c5eccecc_53 e :=
  matched_iff check_62d3c5eccecc_53 e
example : tests check_62d3c5eccecc_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十五条（节选）　会议表决议案采用无记名按表决器、举手等方式，由主席团决定。
明示承办与办理环节
-/
def check_62d3c5eccecc_65 : Rule :=
  ⟨"会议表决议案采用无记名按表决器、举手等方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_62d3c5eccecc_65 (e : Evidence) :
    review check_62d3c5eccecc_65 e = .matched ↔ confirmed check_62d3c5eccecc_65 e :=
  matched_iff check_62d3c5eccecc_65 e
example : tests check_62d3c5eccecc_65 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五条（节选）　城乡规划委员会的组成形式、议事规则、议事范围等由设立城乡规划委员会的同级人民政府另行规定。
明示承办与办理环节
-/
def check_afed4ad3c930_5 : Rule :=
  ⟨"城乡规划委员会的组成形式、议事规则、议事范围等", false, .government, "设立城乡规划委员会的同级人民政府", .decision, "另行规定"⟩
theorem rule_afed4ad3c930_5 (e : Evidence) :
    review check_afed4ad3c930_5 e = .matched ↔ confirmed check_afed4ad3c930_5 e :=
  matched_iff check_afed4ad3c930_5 e
example : tests check_afed4ad3c930_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第六十条（节选）　本条例的具体应用问题由市人民政府负责解释。
明示承办与办理环节
-/
def check_afed4ad3c930_60 : Rule :=
  ⟨"本条例的具体应用问题", false, .government, "市人民政府", .response, "负责解释"⟩
theorem rule_afed4ad3c930_60 (e : Evidence) :
    review check_afed4ad3c930_60 e = .matched ↔ confirmed check_afed4ad3c930_60 e :=
  matched_iff check_afed4ad3c930_60 e
example : tests check_afed4ad3c930_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第四十四条（节选）　违反本条例第二十七条第一款规定，建设项目经批准后，建设单位未及时将施工方案报送水行政主管部门的，由水行政主管部门责令改正。
明示承办与办理环节
-/
def check_094012389146_44 : Rule :=
  ⟨"违反本条例第二十七条第一款规定，建设项目经批准后，建设单位未及时将施工方案报送水行政主管部门的，", false, .department, "水行政主管部门", .order, "责令改正"⟩
theorem rule_094012389146_44 (e : Evidence) :
    review check_094012389146_44 e = .matched ↔ confirmed check_094012389146_44 e :=
  matched_iff check_094012389146_44 e
example : tests check_094012389146_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
