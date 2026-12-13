import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十七条（节选）　法制委员会应当根据常务委员会组成人员、有关专门委员会的意见，向全体会议作审议情况的说明和提出批准的决议草案。
义务履行逐份记录核对
-/
def check_52bf21deac90_57 : Rule :=
  ⟨"法制委员会", .duty, "根据常务委员会组成人员、有关专门委员会的意见，向全体会议作审议情况的说明和提出批准的决议草案"⟩
theorem rule_52bf21deac90_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_52bf21deac90_57 s allSeen xs = positive check_52bf21deac90_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52bf21deac90_57 x) ∧
    (review check_52bf21deac90_57 s allSeen xs = negative check_52bf21deac90_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52bf21deac90_57 xs = .no) :=
  ⟨positive_iff check_52bf21deac90_57 s allSeen xs, negative_iff check_52bf21deac90_57 s allSeen xs⟩
example : tests check_52bf21deac90_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十八条（节选）　民族宗教侨务外事委员会应当根据常务委员会组成人员、法制委员会、有关专门委员会和常务委员会工作机构的意见，向全体会议作审议情况的说明和提出批准的决议草案。
义务履行逐份记录核对
-/
def check_52bf21deac90_58 : Rule :=
  ⟨"民族宗教侨务外事委员会", .duty, "根据常务委员会组成人员、法制委员会、有关专门委员会和常务委员会工作机构的意见，向全体会议作审议情况的说明和提出批准的决议草案"⟩
theorem rule_52bf21deac90_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_52bf21deac90_58 s allSeen xs = positive check_52bf21deac90_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52bf21deac90_58 x) ∧
    (review check_52bf21deac90_58 s allSeen xs = negative check_52bf21deac90_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52bf21deac90_58 xs = .no) :=
  ⟨positive_iff check_52bf21deac90_58 s allSeen xs, negative_iff check_52bf21deac90_58 s allSeen xs⟩
example : tests check_52bf21deac90_58 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八十条（节选）　常务委员会工作机构可以对省人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_52bf21deac90_80 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对省人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_52bf21deac90_80 (s allSeen : Fact) (xs : List Entry) :
    (review check_52bf21deac90_80 s allSeen xs = positive check_52bf21deac90_80.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52bf21deac90_80 x) ∧
    (review check_52bf21deac90_80 s allSeen xs = negative check_52bf21deac90_80.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52bf21deac90_80 xs = .no) :=
  ⟨positive_iff check_52bf21deac90_80 s allSeen xs, negative_iff check_52bf21deac90_80 s allSeen xs⟩
example : tests check_52bf21deac90_80 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十四条（节选）　有关机关应当就执行情况向常委会提出报告。
义务履行逐份记录核对
-/
def check_38997af1f283_34 : Rule :=
  ⟨"有关机关", .duty, "就执行情况向常委会提出报告"⟩
theorem rule_38997af1f283_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_38997af1f283_34 s allSeen xs = positive check_38997af1f283_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_38997af1f283_34 x) ∧
    (review check_38997af1f283_34 s allSeen xs = negative check_38997af1f283_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_38997af1f283_34 xs = .no) :=
  ⟨positive_iff check_38997af1f283_34 s allSeen xs, negative_iff check_38997af1f283_34 s allSeen xs⟩
example : tests check_38997af1f283_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第五条（节选）　县级以上人民政府的财政、物价、监察、审计等部门应当加强与企业负担监督主管部门的配合，并按照各自的职责，依法做好企业负担监督查处工作。
义务履行逐份记录核对
-/
def check_26ab622a738a_5 : Rule :=
  ⟨"县级以上人民政府的财政、物价、监察、审计等部门", .duty, "加强与企业负担监督主管部门的配合，并按照各自的职责，依法做好企业负担监督查处工作"⟩
theorem rule_26ab622a738a_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_26ab622a738a_5 s allSeen xs = positive check_26ab622a738a_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_26ab622a738a_5 x) ∧
    (review check_26ab622a738a_5 s allSeen xs = negative check_26ab622a738a_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_26ab622a738a_5 xs = .no) :=
  ⟨positive_iff check_26ab622a738a_5 s allSeen xs, negative_iff check_26ab622a738a_5 s allSeen xs⟩
example : tests check_26ab622a738a_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第十六条（节选）　省人民政府文化主管部门、县级以上人民政府及其文化主管部门应当在其网站上及时公布本行政区域内公共图书馆的名称、馆址、联系方式、馆藏文献信息概况、主要服务内容和方式等信息。
义务履行逐份记录核对
-/
def check_50741d75a530_16 : Rule :=
  ⟨"省人民政府文化主管部门、县级以上人民政府及其文化主管部门", .duty, "在其网站上及时公布本行政区域内公共图书馆的名称、馆址、联系方式、馆藏文献信息概况、主要服务内容和方式等信息"⟩
theorem rule_50741d75a530_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_50741d75a530_16 s allSeen xs = positive check_50741d75a530_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_50741d75a530_16 x) ∧
    (review check_50741d75a530_16 s allSeen xs = negative check_50741d75a530_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_50741d75a530_16 xs = .no) :=
  ⟨positive_iff check_50741d75a530_16 s allSeen xs, negative_iff check_50741d75a530_16 s allSeen xs⟩
example : tests check_50741d75a530_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第十六条（节选）　县级以上人民政府有关部门以及乡镇人民政府、街道办事处应当整合闲置资源，建设养老服务设施；
义务履行逐份记录核对
-/
def check_1fe3565e0c3c_16 : Rule :=
  ⟨"县级以上人民政府有关部门以及乡镇人民政府、街道办事处", .duty, "整合闲置资源，建设养老服务设施"⟩
theorem rule_1fe3565e0c3c_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_1fe3565e0c3c_16 s allSeen xs = positive check_1fe3565e0c3c_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1fe3565e0c3c_16 x) ∧
    (review check_1fe3565e0c3c_16 s allSeen xs = negative check_1fe3565e0c3c_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1fe3565e0c3c_16 xs = .no) :=
  ⟨positive_iff check_1fe3565e0c3c_16 s allSeen xs, negative_iff check_1fe3565e0c3c_16 s allSeen xs⟩
example : tests check_1fe3565e0c3c_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十九条（节选）　内部审计机构应当在实施审计三日前，向被审计对象送达审计通知书。
义务履行逐份记录核对
-/
def check_2db6416b9e89_19 : Rule :=
  ⟨"内部审计机构", .duty, "在实施审计三日前，向被审计对象送达审计通知书"⟩
theorem rule_2db6416b9e89_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_2db6416b9e89_19 s allSeen xs = positive check_2db6416b9e89_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2db6416b9e89_19 x) ∧
    (review check_2db6416b9e89_19 s allSeen xs = negative check_2db6416b9e89_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2db6416b9e89_19 xs = .no) :=
  ⟨positive_iff check_2db6416b9e89_19 s allSeen xs, negative_iff check_2db6416b9e89_19 s allSeen xs⟩
example : tests check_2db6416b9e89_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十五条（节选）　贫困村村民会议、村民代表会议和村民有权对本村扶贫资金使用情况及资金使用效益进行监督，行使知情权、选择权、民主决策权、参与实施权。
权利行使逐份记录核对
-/
def check_26c40f5c1c83_45 : Rule :=
  ⟨"贫困村村民会议、村民代表会议和村民", .right, "对本村扶贫资金使用情况及资金使用效益进行监督，行使知情权、选择权、民主决策权、参与实施权"⟩
theorem rule_26c40f5c1c83_45 (s allSeen : Fact) (xs : List Entry) :
    (review check_26c40f5c1c83_45 s allSeen xs = positive check_26c40f5c1c83_45.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_26c40f5c1c83_45 x) ∧
    (review check_26c40f5c1c83_45 s allSeen xs = negative check_26c40f5c1c83_45.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_26c40f5c1c83_45 xs = .no) :=
  ⟨positive_iff check_26c40f5c1c83_45 s allSeen xs, negative_iff check_26c40f5c1c83_45 s allSeen xs⟩
example : tests check_26c40f5c1c83_45 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第六条（节选）　村民委员会必须按照农民负担监督卡收费和安排出劳。
义务履行逐份记录核对
-/
def check_b9f8042eab38_6 : Rule :=
  ⟨"村民委员会", .duty, "按照农民负担监督卡收费和安排出劳"⟩
theorem rule_b9f8042eab38_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9f8042eab38_6 s allSeen xs = positive check_b9f8042eab38_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9f8042eab38_6 x) ∧
    (review check_b9f8042eab38_6 s allSeen xs = negative check_b9f8042eab38_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9f8042eab38_6 xs = .no) :=
  ⟨positive_iff check_b9f8042eab38_6 s allSeen xs, negative_iff check_b9f8042eab38_6 s allSeen xs⟩
example : tests check_b9f8042eab38_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第二十五条（节选）　县级以上农民负担主管部门和发展改革、财政、价格、监察、工商、审计、信访等部门，应当建立和完善受理农民负担举报、投诉制度，公布农民负担监督举报、投诉电话或者网站等，并加强相互之间的协调、配合。
义务履行逐份记录核对
-/
def check_b9f8042eab38_25 : Rule :=
  ⟨"县级以上农民负担主管部门和发展改革、财政、价格、监察、工商、审计、信访等部门", .duty, "建立和完善受理农民负担举报、投诉制度，公布农民负担监督举报、投诉电话或者网站等，并加强相互之间的协调、配合"⟩
theorem rule_b9f8042eab38_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9f8042eab38_25 s allSeen xs = positive check_b9f8042eab38_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9f8042eab38_25 x) ∧
    (review check_b9f8042eab38_25 s allSeen xs = negative check_b9f8042eab38_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9f8042eab38_25 xs = .no) :=
  ⟨positive_iff check_b9f8042eab38_25 s allSeen xs, negative_iff check_b9f8042eab38_25 s allSeen xs⟩
example : tests check_b9f8042eab38_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十八条（节选）　生态环境主管部门应当暂停审批该地区新增重点大气污染物排放总量的建设项目生态环境影响报告书、生态环境影响报告表。
义务履行逐份记录核对
-/
def check_5be3f7717b57_18 : Rule :=
  ⟨"生态环境主管部门", .duty, "暂停审批该地区新增重点大气污染物排放总量的建设项目生态环境影响报告书、生态环境影响报告表"⟩
theorem rule_5be3f7717b57_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_5be3f7717b57_18 s allSeen xs = positive check_5be3f7717b57_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5be3f7717b57_18 x) ∧
    (review check_5be3f7717b57_18 s allSeen xs = negative check_5be3f7717b57_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5be3f7717b57_18 xs = .no) :=
  ⟨positive_iff check_5be3f7717b57_18 s allSeen xs, negative_iff check_5be3f7717b57_18 s allSeen xs⟩
example : tests check_5be3f7717b57_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十四条（节选）　宗教院校应当按照审批核定的招生对象、范围、学制和规模进行招生。
义务履行逐份记录核对
-/
def check_eb60720ae008_14 : Rule :=
  ⟨"宗教院校", .duty, "按照审批核定的招生对象、范围、学制和规模进行招生"⟩
theorem rule_eb60720ae008_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_eb60720ae008_14 s allSeen xs = positive check_eb60720ae008_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_eb60720ae008_14 x) ∧
    (review check_eb60720ae008_14 s allSeen xs = negative check_eb60720ae008_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_eb60720ae008_14 xs = .no) :=
  ⟨positive_iff check_eb60720ae008_14 s allSeen xs, negative_iff check_eb60720ae008_14 s allSeen xs⟩
example : tests check_eb60720ae008_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_8ce4bcdbcd26_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_8ce4bcdbcd26_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ce4bcdbcd26_4 s allSeen xs = positive check_8ce4bcdbcd26_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ce4bcdbcd26_4 x) ∧
    (review check_8ce4bcdbcd26_4 s allSeen xs = negative check_8ce4bcdbcd26_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ce4bcdbcd26_4 xs = .no) :=
  ⟨positive_iff check_8ce4bcdbcd26_4 s allSeen xs, negative_iff check_8ce4bcdbcd26_4 s allSeen xs⟩
example : tests check_8ce4bcdbcd26_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十四条（节选）　本省行政区域内接收外国留学生进修汉语文及相关专业的学校、科研院所及其他机构，应当以普通话和规范汉字为基本的教学用语用字。
义务履行逐份记录核对
-/
def check_bedfb3cb109e_14 : Rule :=
  ⟨"本省行政区域内接收外国留学生进修汉语文及相关专业的学校、科研院所及其他机构", .duty, "以普通话和规范汉字为基本的教学用语用字"⟩
theorem rule_bedfb3cb109e_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_bedfb3cb109e_14 s allSeen xs = positive check_bedfb3cb109e_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bedfb3cb109e_14 x) ∧
    (review check_bedfb3cb109e_14 s allSeen xs = negative check_bedfb3cb109e_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bedfb3cb109e_14 xs = .no) :=
  ⟨positive_iff check_bedfb3cb109e_14 s allSeen xs, negative_iff check_bedfb3cb109e_14 s allSeen xs⟩
example : tests check_bedfb3cb109e_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第十九条（节选）　居民委员会应建立健全财务管理制度，收支情况应定期向居民会议报告，接受居民监督和有关部门的检查审计。
义务履行逐份记录核对
-/
def check_8fce6ce59e44_19 : Rule :=
  ⟨"居民委员会", .duty, "建立健全财务管理制度，收支情况应定期向居民会议报告，接受居民监督和有关部门的检查审计"⟩
theorem rule_8fce6ce59e44_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_8fce6ce59e44_19 s allSeen xs = positive check_8fce6ce59e44_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8fce6ce59e44_19 x) ∧
    (review check_8fce6ce59e44_19 s allSeen xs = negative check_8fce6ce59e44_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8fce6ce59e44_19 xs = .no) :=
  ⟨positive_iff check_8fce6ce59e44_19 s allSeen xs, negative_iff check_8fce6ce59e44_19 s allSeen xs⟩
example : tests check_8fce6ce59e44_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第三十条（节选）　工会应当发挥参与劳动争议多元化解的职能作用，建立健全基层劳动争议调解组织，做好调解与仲裁、诉讼衔接。
义务履行逐份记录核对
-/
def check_6d2ca807370c_30 : Rule :=
  ⟨"工会", .duty, "发挥参与劳动争议多元化解的职能作用，建立健全基层劳动争议调解组织，做好调解与仲裁、诉讼衔接"⟩
theorem rule_6d2ca807370c_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_6d2ca807370c_30 s allSeen xs = positive check_6d2ca807370c_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6d2ca807370c_30 x) ∧
    (review check_6d2ca807370c_30 s allSeen xs = negative check_6d2ca807370c_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6d2ca807370c_30 xs = .no) :=
  ⟨positive_iff check_6d2ca807370c_30 s allSeen xs, negative_iff check_6d2ca807370c_30 s allSeen xs⟩
example : tests check_6d2ca807370c_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第五条（节选）　县级以上市场监督管理部门应会同有关部门制定公益广告规划；
义务履行逐份记录核对
-/
def check_926344260f0c_5 : Rule :=
  ⟨"县级以上市场监督管理部门", .duty, "会同有关部门制定公益广告规划"⟩
theorem rule_926344260f0c_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_926344260f0c_5 s allSeen xs = positive check_926344260f0c_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_926344260f0c_5 x) ∧
    (review check_926344260f0c_5 s allSeen xs = negative check_926344260f0c_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_926344260f0c_5 xs = .no) :=
  ⟨positive_iff check_926344260f0c_5 s allSeen xs, negative_iff check_926344260f0c_5 s allSeen xs⟩
example : tests check_926344260f0c_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第五条（节选）　学校应建立、健全教职工代表大会制度，保证教师参与民主管理和监督。
义务履行逐份记录核对
-/
def check_db3efb96d407_5 : Rule :=
  ⟨"学校", .duty, "建立、健全教职工代表大会制度，保证教师参与民主管理和监督"⟩
theorem rule_db3efb96d407_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_db3efb96d407_5 s allSeen xs = positive check_db3efb96d407_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db3efb96d407_5 x) ∧
    (review check_db3efb96d407_5 s allSeen xs = negative check_db3efb96d407_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db3efb96d407_5 xs = .no) :=
  ⟨positive_iff check_db3efb96d407_5 s allSeen xs, negative_iff check_db3efb96d407_5 s allSeen xs⟩
example : tests check_db3efb96d407_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第十四条（节选）　各级人民政府和教育行政部门及其他有关部门，应当重视和加强对各级师范院校及教师进修院校的建设，保证各级师范院校和教师进修院校的教育经费投入，不断改善办学条件。
义务履行逐份记录核对
-/
def check_db3efb96d407_14 : Rule :=
  ⟨"各级人民政府和教育行政部门及其他有关部门", .duty, "重视和加强对各级师范院校及教师进修院校的建设，保证各级师范院校和教师进修院校的教育经费投入，不断改善办学条件"⟩
theorem rule_db3efb96d407_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_db3efb96d407_14 s allSeen xs = positive check_db3efb96d407_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db3efb96d407_14 x) ∧
    (review check_db3efb96d407_14 s allSeen xs = negative check_db3efb96d407_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db3efb96d407_14 xs = .no) :=
  ⟨positive_iff check_db3efb96d407_14 s allSeen xs, negative_iff check_db3efb96d407_14 s allSeen xs⟩
example : tests check_db3efb96d407_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十五条（节选）　学校、未成年学生父母或者其他监护人应当互相配合，合理安排课业，保证未成年人的睡眠、娱乐和体育锻炼时间。
义务履行逐份记录核对
-/
def check_e363feb4d1f9_15 : Rule :=
  ⟨"学校、未成年学生父母或者其他监护人", .duty, "互相配合，合理安排课业，保证未成年人的睡眠、娱乐和体育锻炼时间"⟩
theorem rule_e363feb4d1f9_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_e363feb4d1f9_15 s allSeen xs = positive check_e363feb4d1f9_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e363feb4d1f9_15 x) ∧
    (review check_e363feb4d1f9_15 s allSeen xs = negative check_e363feb4d1f9_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e363feb4d1f9_15 xs = .no) :=
  ⟨positive_iff check_e363feb4d1f9_15 s allSeen xs, negative_iff check_e363feb4d1f9_15 s allSeen xs⟩
example : tests check_e363feb4d1f9_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第七条（节选）　社区、村（居）民委员会和残疾人较多的企业事业单位应当确定相应人员负责残疾人工作。
义务履行逐份记录核对
-/
def check_b335d74bc9ca_7 : Rule :=
  ⟨"社区、村（居）民委员会和残疾人较多的企业事业单位", .duty, "确定相应人员负责残疾人工作"⟩
theorem rule_b335d74bc9ca_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_b335d74bc9ca_7 s allSeen xs = positive check_b335d74bc9ca_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b335d74bc9ca_7 x) ∧
    (review check_b335d74bc9ca_7 s allSeen xs = negative check_b335d74bc9ca_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b335d74bc9ca_7 xs = .no) :=
  ⟨positive_iff check_b335d74bc9ca_7 s allSeen xs, negative_iff check_b335d74bc9ca_7 s allSeen xs⟩
example : tests check_b335d74bc9ca_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第四十二条（节选）　文化、广播电影电视、新闻出版等部门和单位，应当通过广播、影视、网络、报刊、图书等多种载体，宣传残疾人事业，刊播助残公益广告。
义务履行逐份记录核对
-/
def check_b335d74bc9ca_42 : Rule :=
  ⟨"文化、广播电影电视、新闻出版等部门和单位", .duty, "通过广播、影视、网络、报刊、图书等多种载体，宣传残疾人事业，刊播助残公益广告"⟩
theorem rule_b335d74bc9ca_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_b335d74bc9ca_42 s allSeen xs = positive check_b335d74bc9ca_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b335d74bc9ca_42 x) ∧
    (review check_b335d74bc9ca_42 s allSeen xs = negative check_b335d74bc9ca_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b335d74bc9ca_42 xs = .no) :=
  ⟨positive_iff check_b335d74bc9ca_42 s allSeen xs, negative_iff check_b335d74bc9ca_42 s allSeen xs⟩
example : tests check_b335d74bc9ca_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第九条（节选）　上级国家机关应从资金、技术和设备等方面，扶持民族自治地方建设草山、草场、畜禽商品基地，提高畜禽产品的商品率。
义务履行逐份记录核对
-/
def check_b8a9cbb76102_9 : Rule :=
  ⟨"上级国家机关", .duty, "从资金、技术和设备等方面，扶持民族自治地方建设草山、草场、畜禽商品基地，提高畜禽产品的商品率"⟩
theorem rule_b8a9cbb76102_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_b8a9cbb76102_9 s allSeen xs = positive check_b8a9cbb76102_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b8a9cbb76102_9 x) ∧
    (review check_b8a9cbb76102_9 s allSeen xs = negative check_b8a9cbb76102_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b8a9cbb76102_9 xs = .no) :=
  ⟨positive_iff check_b8a9cbb76102_9 s allSeen xs, negative_iff check_b8a9cbb76102_9 s allSeen xs⟩
example : tests check_b8a9cbb76102_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第四条（节选）　各单位应组织本单位适龄公民按计划参加献血；
义务履行逐份记录核对
-/
def check_464f23542bda_4 : Rule :=
  ⟨"各单位", .duty, "组织本单位适龄公民按计划参加献血"⟩
theorem rule_464f23542bda_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_464f23542bda_4 s allSeen xs = positive check_464f23542bda_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_464f23542bda_4 x) ∧
    (review check_464f23542bda_4 s allSeen xs = negative check_464f23542bda_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_464f23542bda_4 xs = .no) :=
  ⟨positive_iff check_464f23542bda_4 s allSeen xs, negative_iff check_464f23542bda_4 s allSeen xs⟩
example : tests check_464f23542bda_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第二十九条（节选）　受洪水威胁地区的企业、事业单位，应当自筹资金，兴建必要的防洪自保工程。
义务履行逐份记录核对
-/
def check_b04108c9d107_29 : Rule :=
  ⟨"受洪水威胁地区的企业、事业单位", .duty, "自筹资金，兴建必要的防洪自保工程"⟩
theorem rule_b04108c9d107_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_b04108c9d107_29 s allSeen xs = positive check_b04108c9d107_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b04108c9d107_29 x) ∧
    (review check_b04108c9d107_29 s allSeen xs = negative check_b04108c9d107_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b04108c9d107_29 xs = .no) :=
  ⟨positive_iff check_b04108c9d107_29 s allSeen xs, negative_iff check_b04108c9d107_29 s allSeen xs⟩
example : tests check_b04108c9d107_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第八条（节选）　广播电视从业人员应当遵守法律法规，恪守职业道德。
义务履行逐份记录核对
-/
def check_361ff688f952_8 : Rule :=
  ⟨"广播电视从业人员", .duty, "遵守法律法规，恪守职业道德"⟩
theorem rule_361ff688f952_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_361ff688f952_8 s allSeen xs = positive check_361ff688f952_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_361ff688f952_8 x) ∧
    (review check_361ff688f952_8 s allSeen xs = negative check_361ff688f952_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_361ff688f952_8 xs = .no) :=
  ⟨positive_iff check_361ff688f952_8 s allSeen xs, negative_iff check_361ff688f952_8 s allSeen xs⟩
example : tests check_361ff688f952_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第二十一条（节选）　征用、占用林地的单位和个人，应按规定支付林地、林木补偿费、安置补助费和缴纳森林植被恢复费。
义务履行逐份记录核对
-/
def check_c5379a1fe1a7_21 : Rule :=
  ⟨"征用、占用林地的单位和个人", .duty, "按规定支付林地、林木补偿费、安置补助费和缴纳森林植被恢复费"⟩
theorem rule_c5379a1fe1a7_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_c5379a1fe1a7_21 s allSeen xs = positive check_c5379a1fe1a7_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c5379a1fe1a7_21 x) ∧
    (review check_c5379a1fe1a7_21 s allSeen xs = negative check_c5379a1fe1a7_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c5379a1fe1a7_21 xs = .no) :=
  ⟨positive_iff check_c5379a1fe1a7_21 s allSeen xs, negative_iff check_c5379a1fe1a7_21 s allSeen xs⟩
example : tests check_c5379a1fe1a7_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第十四条（节选）　建设单位应当按照规定及时办理档案移交。
义务履行逐份记录核对
-/
def check_8fea2cc63fca_14 : Rule :=
  ⟨"建设单位", .duty, "按照规定及时办理档案移交"⟩
theorem rule_8fea2cc63fca_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_8fea2cc63fca_14 s allSeen xs = positive check_8fea2cc63fca_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8fea2cc63fca_14 x) ∧
    (review check_8fea2cc63fca_14 s allSeen xs = negative check_8fea2cc63fca_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8fea2cc63fca_14 xs = .no) :=
  ⟨positive_iff check_8fea2cc63fca_14 s allSeen xs, negative_iff check_8fea2cc63fca_14 s allSeen xs⟩
example : tests check_8fea2cc63fca_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cee3f04568
原文节选
第八条（节选）　社区、居（村）民委员会和其他单位应当确定人员负责爱国卫生工作。
义务履行逐份记录核对
-/
def check_9b9720f8ac2b_8 : Rule :=
  ⟨"社区、居（村）民委员会和其他单位", .duty, "确定人员负责爱国卫生工作"⟩
theorem rule_9b9720f8ac2b_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b9720f8ac2b_8 s allSeen xs = positive check_9b9720f8ac2b_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b9720f8ac2b_8 x) ∧
    (review check_9b9720f8ac2b_8 s allSeen xs = negative check_9b9720f8ac2b_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b9720f8ac2b_8 xs = .no) :=
  ⟨positive_iff check_9b9720f8ac2b_8 s allSeen xs, negative_iff check_9b9720f8ac2b_8 s allSeen xs⟩
example : tests check_9b9720f8ac2b_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十三条（节选）　业主委员会、物业服务企业应当每半年公布一次经营所得收益和支出情况，接受业主监督。
义务履行逐份记录核对
-/
def check_298c3d502484_53 : Rule :=
  ⟨"业主委员会、物业服务企业", .duty, "每半年公布一次经营所得收益和支出情况，接受业主监督"⟩
theorem rule_298c3d502484_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_298c3d502484_53 s allSeen xs = positive check_298c3d502484_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_298c3d502484_53 x) ∧
    (review check_298c3d502484_53 s allSeen xs = negative check_298c3d502484_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_298c3d502484_53 xs = .no) :=
  ⟨positive_iff check_298c3d502484_53 s allSeen xs, negative_iff check_298c3d502484_53 s allSeen xs⟩
example : tests check_298c3d502484_53 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十三条（节选）　信用服务机构、行业协会、其他企业事业单位和组织应当按照真实、客观、全面的原则,依法采集市场信用信息。
义务履行逐份记录核对
-/
def check_6b9207781be9_13 : Rule :=
  ⟨"信用服务机构、行业协会、其他企业事业单位和组织", .duty, "按照真实、客观、全面的原则,依法采集市场信用信息"⟩
theorem rule_6b9207781be9_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_6b9207781be9_13 s allSeen xs = positive check_6b9207781be9_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6b9207781be9_13 x) ∧
    (review check_6b9207781be9_13 s allSeen xs = negative check_6b9207781be9_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6b9207781be9_13 xs = .no) :=
  ⟨positive_iff check_6b9207781be9_13 s allSeen xs, negative_iff check_6b9207781be9_13 s allSeen xs⟩
example : tests check_6b9207781be9_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第十五条（节选）　邮政企业应当在邮筒（箱）上标明开筒（箱）的频次和时间，按时开取。
义务履行逐份记录核对
-/
def check_2c9507505cfe_15 : Rule :=
  ⟨"邮政企业", .duty, "在邮筒（箱）上标明开筒（箱）的频次和时间，按时开取"⟩
theorem rule_2c9507505cfe_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_2c9507505cfe_15 s allSeen xs = positive check_2c9507505cfe_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2c9507505cfe_15 x) ∧
    (review check_2c9507505cfe_15 s allSeen xs = negative check_2c9507505cfe_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2c9507505cfe_15 xs = .no) :=
  ⟨positive_iff check_2c9507505cfe_15 s allSeen xs, negative_iff check_2c9507505cfe_15 s allSeen xs⟩
example : tests check_2c9507505cfe_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三十六条（节选）　教育、人力资源和社会保障等部门可以采取助学、奖学或者职业培训补贴等方式，资助代表性传承人的学徒学习技艺。
可选行为逐份记录核对
-/
def check_2bdfbe7f95fd_36 : Rule :=
  ⟨"教育、人力资源和社会保障等部门", .permission, "采取助学、奖学或者职业培训补贴等方式，资助代表性传承人的学徒学习技艺"⟩
theorem rule_2bdfbe7f95fd_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_2bdfbe7f95fd_36 s allSeen xs = positive check_2bdfbe7f95fd_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2bdfbe7f95fd_36 x) ∧
    (review check_2bdfbe7f95fd_36 s allSeen xs = negative check_2bdfbe7f95fd_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2bdfbe7f95fd_36 xs = .no) :=
  ⟨positive_iff check_2bdfbe7f95fd_36 s allSeen xs, negative_iff check_2bdfbe7f95fd_36 s allSeen xs⟩
example : tests check_2bdfbe7f95fd_36 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第七条（节选）　电力企业应当定期或者不定期地进行用电安全与业务检查；
义务履行逐份记录核对
-/
def check_a86c08691218_7 : Rule :=
  ⟨"电力企业", .duty, "定期或者不定期地进行用电安全与业务检查"⟩
theorem rule_a86c08691218_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_a86c08691218_7 s allSeen xs = positive check_a86c08691218_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a86c08691218_7 x) ∧
    (review check_a86c08691218_7 s allSeen xs = negative check_a86c08691218_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a86c08691218_7 xs = .no) :=
  ⟨positive_iff check_a86c08691218_7 s allSeen xs, negative_iff check_a86c08691218_7 s allSeen xs⟩
example : tests check_a86c08691218_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十七条（节选）　高速公路经营管理者应当在高速公路入口、相关跨越高速公路的设施，设置车辆限载、限高、限宽、限长标志。
义务履行逐份记录核对
-/
def check_b3ba3e7c2f82_37 : Rule :=
  ⟨"高速公路经营管理者", .duty, "在高速公路入口、相关跨越高速公路的设施，设置车辆限载、限高、限宽、限长标志"⟩
theorem rule_b3ba3e7c2f82_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_b3ba3e7c2f82_37 s allSeen xs = positive check_b3ba3e7c2f82_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b3ba3e7c2f82_37 x) ∧
    (review check_b3ba3e7c2f82_37 s allSeen xs = negative check_b3ba3e7c2f82_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b3ba3e7c2f82_37 xs = .no) :=
  ⟨positive_iff check_b3ba3e7c2f82_37 s allSeen xs, negative_iff check_b3ba3e7c2f82_37 s allSeen xs⟩
example : tests check_b3ba3e7c2f82_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
