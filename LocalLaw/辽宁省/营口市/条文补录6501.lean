import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十条（节选）　立法规划和年度立法计划由主任会议讨论通过，
明示承办与办理环节
-/
def check_0bcc604ae9f4_20 : Rule :=
  ⟨"立法规划和年度立法计划", false, .meeting, "主任会议", .approval, "讨论通过"⟩
theorem rule_0bcc604ae9f4_20 (e : Evidence) :
    review check_0bcc604ae9f4_20 e = .matched ↔ confirmed check_0bcc604ae9f4_20 e :=
  matched_iff check_0bcc604ae9f4_20 e
example : tests check_0bcc604ae9f4_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第十八条（节选）　地热水取水工程未安装计量设施的，由县级以上地方人民政府水行政主管部门责令限期安装，
明示承办与办理环节
-/
def check_0b88e91d8f22_18 : Rule :=
  ⟨"地热水取水工程未安装计量设施的，", false, .department, "县级以上地方人民政府水行政主管部门", .order, "责令限期安装"⟩
theorem rule_0b88e91d8f22_18 (e : Evidence) :
    review check_0b88e91d8f22_18 e = .matched ↔ confirmed check_0b88e91d8f22_18 e :=
  matched_iff check_0b88e91d8f22_18 e
example : tests check_0b88e91d8f22_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十五条（节选）　工程施工中造成城市公共供水设施损坏的，由城市公共供水单位负责组织抢修，
明示承办与办理环节
-/
def check_32a51c9df1f8_25 : Rule :=
  ⟨"工程施工中造成城市公共供水设施损坏的，", false, .unit, "城市公共供水单位", .operation, "负责组织抢修"⟩
theorem rule_32a51c9df1f8_25 (e : Evidence) :
    review check_32a51c9df1f8_25 e = .matched ↔ confirmed check_32a51c9df1f8_25 e :=
  matched_iff check_32a51c9df1f8_25 e
example : tests check_32a51c9df1f8_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十六条（节选）　因工程建设需要改装、拆除或者迁移城市公共供水设施的，应当报经城市规划行政主管部门和城市供水行政主管部门批准，由城市公共供水单位实施。
明示承办与办理环节
-/
def check_32a51c9df1f8_26 : Rule :=
  ⟨"因工程建设需要改装、拆除或者迁移城市公共供水设施的，应当报经城市规划行政主管部门和城市供水行政主管部门批准，", false, .unit, "城市公共供水单位", .operation, "实施"⟩
theorem rule_32a51c9df1f8_26 (e : Evidence) :
    review check_32a51c9df1f8_26 e = .matched ↔ confirmed check_32a51c9df1f8_26 e :=
  matched_iff check_32a51c9df1f8_26 e
example : tests check_32a51c9df1f8_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十八条（节选）　新建居民住宅的二次供水设施，经验收合格，应当移交供水单位，由供水单位负责运行、维护和管理。
明示承办与办理环节
-/
def check_32a51c9df1f8_28 : Rule :=
  ⟨"新建居民住宅的二次供水设施，经验收合格，应当移交供水单位，", false, .unit, "供水单位", .operation, "负责运行、维护和管理"⟩
theorem rule_32a51c9df1f8_28 (e : Evidence) :
    review check_32a51c9df1f8_28 e = .matched ↔ confirmed check_32a51c9df1f8_28 e :=
  matched_iff check_32a51c9df1f8_28 e
example : tests check_32a51c9df1f8_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第三十一条（节选）　更换水表和加装表锁及锁闭阀，应由城市供水单位实施，
明示承办与办理环节
-/
def check_32a51c9df1f8_31 : Rule :=
  ⟨"更换水表和加装表锁及锁闭阀，应", false, .unit, "城市供水单位", .operation, "实施"⟩
theorem rule_32a51c9df1f8_31 (e : Evidence) :
    review check_32a51c9df1f8_31 e = .matched ↔ confirmed check_32a51c9df1f8_31 e :=
  matched_iff check_32a51c9df1f8_31 e
example : tests check_32a51c9df1f8_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十四条（节选）　供热工程的勘察、设计、施工、监理，应当依法由具有相应资质的单位承担，
明示承办与办理环节
-/
def check_1c75d3640d9e_14 : Rule :=
  ⟨"供热工程的勘察、设计、施工、监理，应当依法", false, .unit, "具有相应资质的单位", .operation, "承担"⟩
theorem rule_1c75d3640d9e_14 (e : Evidence) :
    review check_1c75d3640d9e_14 e = .matched ↔ confirmed check_1c75d3640d9e_14 e :=
  matched_iff check_1c75d3640d9e_14 e
example : tests check_1c75d3640d9e_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
