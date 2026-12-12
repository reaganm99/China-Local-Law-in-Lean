import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十一条（节选）　市人大常委会审议重大事项前，市人大常委会主任会议可以组织市人民代表大会有关专门委员会或者市人大常委会有关工作机构就该重大事项进行调查研究，
可选组织及规划
-/
def check_c70c2068c099_11 : Rule := ⟨"市人大常委会审议重大事项前，市人大常委会主任会议", none, none, .organization, "组织", "市人民代表大会有关专门委员会或者市人大常委会有关工作机构就该重大事项进行调查研究"⟩
theorem rule_c70c2068c099_11 (e : Evidence) (c : Claim) :
    review check_c70c2068c099_11 e c = .supported ↔ supported check_c70c2068c099_11 e c :=
  supported_iff check_c70c2068c099_11 e c
example : tests check_c70c2068c099_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第十四条（节选）　对市人大常委会有关重大事项的决议、决定的执行情况或者审议意见研究处理的情况，市人大常委会可以组织跟踪检查，
可选组织及规划
-/
def check_c70c2068c099_14 : Rule := ⟨"对市人大常委会有关重大事项的决议、决定的执行情况或者审议意见研究处理的情况，市人大常委会", none, none, .organization, "组织", "跟踪检查"⟩
theorem rule_c70c2068c099_14 (e : Evidence) (c : Claim) :
    review check_c70c2068c099_14 e c = .supported ↔ supported check_c70c2068c099_14 e c :=
  supported_iff check_c70c2068c099_14 e c
example : tests check_c70c2068c099_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第四条（节选）　遇有特殊情况，常务委员会可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_7088bbed4a44_4 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_7088bbed4a44_4 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_4 e c = .supported ↔ supported check_7088bbed4a44_4 e c :=
  supported_iff check_7088bbed4a44_4 e c
example : tests check_7088bbed4a44_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十条（节选）　市人民代表大会在必要的时候，由主席团决定，可以举行秘密会议。
可选议事与提交程序
-/
def check_7088bbed4a44_20 : Rule := ⟨"市人民代表大会在必要的时候，由主席团决定，", none, none, .convene, "举行", "秘密会议"⟩
theorem rule_7088bbed4a44_20 (e : Evidence) (c : Claim) :
    review check_7088bbed4a44_20 e c = .supported ↔ supported check_7088bbed4a44_20 e c :=
  supported_iff check_7088bbed4a44_20 e c
example : tests check_7088bbed4a44_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十八条（节选）　市人民代表大会专门委员会和市人大常委会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_8857ef91bd5b_18 : Rule := ⟨"市人民代表大会专门委员会和市人大常委会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_8857ef91bd5b_18 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_18 e c = .supported ↔ supported check_8857ef91bd5b_18 e c :=
  supported_iff check_8857ef91bd5b_18 e c
example : tests check_8857ef91bd5b_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8857ef91bd5b_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8857ef91bd5b_26 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_26 e c = .supported ↔ supported check_8857ef91bd5b_26 e c :=
  supported_iff check_8857ef91bd5b_26 e c
example : tests check_8857ef91bd5b_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人大常委会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8857ef91bd5b_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人大常委会根据代表的意见进一步审议"⟩
theorem rule_8857ef91bd5b_30 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_30 e c = .supported ↔ supported check_8857ef91bd5b_30 e c :=
  supported_iff check_8857ef91bd5b_30 e c
example : tests check_8857ef91bd5b_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8857ef91bd5b_37 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8857ef91bd5b_37 (e : Evidence) (c : Claim) :
    review check_8857ef91bd5b_37 e c = .supported ↔ supported check_8857ef91bd5b_37 e c :=
  supported_iff check_8857ef91bd5b_37 e c
example : tests check_8857ef91bd5b_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第六十条（节选）　市人民政府可以根据本条例的规定制定相应的实施细则。
可选组织及规划
-/
def check_606fdc3be4c2_60 : Rule := ⟨"市人民政府", none, some "根据本条例的规定", .organization, "制定", "相应的实施细则"⟩
theorem rule_606fdc3be4c2_60 (e : Evidence) (c : Claim) :
    review check_606fdc3be4c2_60 e c = .supported ↔ supported check_606fdc3be4c2_60 e c :=
  supported_iff check_606fdc3be4c2_60 e c
example : tests check_606fdc3be4c2_60 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第二十八条（节选）　志愿者在从事志愿服务活动中所支出的交通、误餐等费用，志愿服务组织可以给予适当补贴。
可选办理方式
-/
def check_fd2b0c6a2d57_28 : Rule := ⟨"志愿者在从事志愿服务活动中所支出的交通、误餐等费用，志愿服务组织", none, none, .method, "给予", "适当补贴"⟩
theorem rule_fd2b0c6a2d57_28 (e : Evidence) (c : Claim) :
    review check_fd2b0c6a2d57_28 e c = .supported ↔ supported check_fd2b0c6a2d57_28 e c :=
  supported_iff check_fd2b0c6a2d57_28 e c
example : tests check_fd2b0c6a2d57_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三十一条（节选）　市、区人民政府及其有关部门可以依法通过购买服务等方式支持志愿服务运营管理，
可选办理方式
-/
def check_fd2b0c6a2d57_31 : Rule := ⟨"市、区人民政府及其有关部门", none, some "依法", .method, "通过", "购买服务等方式支持志愿服务运营管理"⟩
theorem rule_fd2b0c6a2d57_31 (e : Evidence) (c : Claim) :
    review check_fd2b0c6a2d57_31 e c = .supported ↔ supported check_fd2b0c6a2d57_31 e c :=
  supported_iff check_fd2b0c6a2d57_31 e c
example : tests check_fd2b0c6a2d57_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第二十四条（节选）　经举办者提出，学校理事会、董事会或者其他形式的决策机构同意，审批机关核准，可以变更举办者或者对举办者投入学校的资产在举办者内部调整出资比例。
可选决策程序
-/
def check_039f9bb9df6c_24 : Rule := ⟨"经举办者提出，学校理事会、董事会或者其他形式的决策机构同意，审批机关核准，", none, none, .decision, "变更", "举办者或者对举办者投入学校的资产在举办者内部调整出资比例"⟩
theorem rule_039f9bb9df6c_24 (e : Evidence) (c : Claim) :
    review check_039f9bb9df6c_24 e c = .supported ↔ supported check_039f9bb9df6c_24 e c :=
  supported_iff check_039f9bb9df6c_24 e c
example : tests check_039f9bb9df6c_24 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十一条（节选）　民办学校出资人可以依法取得合理回报，
可选办理方式
-/
def check_039f9bb9df6c_31 : Rule := ⟨"民办学校出资人", none, some "依法", .method, "取得", "合理回报"⟩
theorem rule_039f9bb9df6c_31 (e : Evidence) (c : Claim) :
    review check_039f9bb9df6c_31 e c = .supported ↔ supported check_039f9bb9df6c_31 e c :=
  supported_iff check_039f9bb9df6c_31 e c
example : tests check_039f9bb9df6c_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十二条（节选）　在冼夫人文化、东坡文化、丘濬文化、海瑞文化等历史文化以及琼崖革命文化、海洋文化、华侨文化、火山文化资源丰富，非物质文化遗产代表性项目集中的特定区域，市、区人民政府可以设立文化生态保护区，
可选组织及规划
-/
def check_52658ddc8f99_22 : Rule := ⟨"在冼夫人文化、东坡文化、丘濬文化、海瑞文化等历史文化以及琼崖革命文化、海洋文化、华侨文化、火山文化资源丰富，非物质文化遗产代表性项目集中的特定区域，市、区人民政府", none, none, .organization, "设立", "文化生态保护区"⟩
theorem rule_52658ddc8f99_22 (e : Evidence) (c : Claim) :
    review check_52658ddc8f99_22 e c = .supported ↔ supported check_52658ddc8f99_22 e c :=
  supported_iff check_52658ddc8f99_22 e c
example : tests check_52658ddc8f99_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
