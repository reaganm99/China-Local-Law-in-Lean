import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第二十一条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_22728c35aecf_21 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_22728c35aecf_21 (e : Evidence) :
    review check_22728c35aecf_21 e = .matched ↔ confirmed check_22728c35aecf_21 e :=
  matched_iff check_22728c35aecf_21 e
example : tests check_22728c35aecf_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第十七条（节选）　黄山传统名茶的鲜叶开采日根据当年群体种茶叶生产状况和天气情况确定，由市人民政府统一发布。
明示承办与办理环节
-/
def check_804c3d8efeb6_17 : Rule :=
  ⟨"黄山传统名茶的鲜叶开采日根据当年群体种茶叶生产状况和天气情况确定，", false, .government, "市人民政府", .publication, "统一发布"⟩
theorem rule_804c3d8efeb6_17 (e : Evidence) :
    review check_804c3d8efeb6_17 e = .matched ↔ confirmed check_804c3d8efeb6_17 e :=
  matched_iff check_804c3d8efeb6_17 e
example : tests check_804c3d8efeb6_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第十二条（节选）　其具体使用管理办法由区人民政府另行制定，
明示承办与办理环节
-/
def check_11481a4da9fc_12 : Rule :=
  ⟨"其具体使用管理办法", false, .government, "区人民政府", .drafting, "另行制定"⟩
theorem rule_11481a4da9fc_12 (e : Evidence) :
    review check_11481a4da9fc_12 e = .matched ↔ confirmed check_11481a4da9fc_12 e :=
  matched_iff check_11481a4da9fc_12 e
example : tests check_11481a4da9fc_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十六条（节选）　公民、法人或者其他组织在申报代表性项目过程中弄虚作假的，由认定机关撤销已认定的代表性项目，
明示承办与办理环节
-/
def check_d51081f77de1_26 : Rule :=
  ⟨"公民、法人或者其他组织在申报代表性项目过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销已认定的代表性项目"⟩
theorem rule_d51081f77de1_26 (e : Evidence) :
    review check_d51081f77de1_26 e = .matched ↔ confirmed check_d51081f77de1_26 e :=
  matched_iff check_d51081f77de1_26 e
example : tests check_d51081f77de1_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第三十二条（节选）　有关单位及其工作人员在文明行为促进工作中不依法履行职责或者滥用职权、徇私舞弊、玩忽职守的，由有关机关依法予以处理。
明示承办与办理环节
-/
def check_96bf4bd3dc1d_32 : Rule :=
  ⟨"有关单位及其工作人员在文明行为促进工作中不依法履行职责或者滥用职权、徇私舞弊、玩忽职守的，", false, .body, "有关机关", .response, "依法予以处理"⟩
theorem rule_96bf4bd3dc1d_32 (e : Evidence) :
    review check_96bf4bd3dc1d_32 e = .matched ↔ confirmed check_96bf4bd3dc1d_32 e :=
  matched_iff check_96bf4bd3dc1d_32 e
example : tests check_96bf4bd3dc1d_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第十九条（节选）　违反本条例第十二条第三款规定，擅自捡拾、挖掘、采伐病死松树及其剩余物，由县级以上林业行政主管部门责令改正，
明示承办与办理环节
-/
def check_664bf67f0ee1_19 : Rule :=
  ⟨"违反本条例第十二条第三款规定，擅自捡拾、挖掘、采伐病死松树及其剩余物，", false, .department, "县级以上林业行政主管部门", .order, "责令改正"⟩
theorem rule_664bf67f0ee1_19 (e : Evidence) :
    review check_664bf67f0ee1_19 e = .matched ↔ confirmed check_664bf67f0ee1_19 e :=
  matched_iff check_664bf67f0ee1_19 e
example : tests check_664bf67f0ee1_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
