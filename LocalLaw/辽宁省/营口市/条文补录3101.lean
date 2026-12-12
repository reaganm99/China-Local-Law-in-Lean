import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第十六条（节选）　本市国家机关、组织和个人可以提出制定、修改或者废止地方性法规的书面建议，
可选申请及提议
-/
def check_0bcc604ae9f4_16 : Rule := ⟨"本市国家机关、组织和个人", none, none, .request, "提出", "制定、修改或者废止地方性法规的书面建议"⟩
theorem rule_0bcc604ae9f4_16 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_16 e c = .supported ↔ supported check_0bcc604ae9f4_16 e c :=
  supported_iff check_0bcc604ae9f4_16 e c
example : tests check_0bcc604ae9f4_16 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十九条（节选）　专门委员会和法制工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0bcc604ae9f4_29 : Rule := ⟨"专门委员会和法制工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_0bcc604ae9f4_29 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_29 e c = .supported ↔ supported check_0bcc604ae9f4_29 e c :=
  supported_iff check_0bcc604ae9f4_29 e c
example : tests check_0bcc604ae9f4_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，由主席团提出，经市人民代表大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_0bcc604ae9f4_36 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，由主席团提出，经市人民代表大会全体会议决定，", some "经市人民代表大会全体会议决定", none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_0bcc604ae9f4_36 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_36 e c = .supported ↔ supported check_0bcc604ae9f4_36 e c :=
  supported_iff check_0bcc604ae9f4_36 e c
example : tests check_0bcc604ae9f4_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十三条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_0bcc604ae9f4_43 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_0bcc604ae9f4_43 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_43 e c = .supported ↔ supported check_0bcc604ae9f4_43 e c :=
  supported_iff check_0bcc604ae9f4_43 e c
example : tests check_0bcc604ae9f4_43 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十九条（节选）　地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_0bcc604ae9f4_59 : Rule := ⟨"地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_0bcc604ae9f4_59 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_59 e c = .supported ↔ supported check_0bcc604ae9f4_59 e c :=
  supported_iff check_0bcc604ae9f4_59 e c
example : tests check_0bcc604ae9f4_59 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六十条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0bcc604ae9f4_60 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0bcc604ae9f4_60 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_60 e c = .supported ↔ supported check_0bcc604ae9f4_60 e c :=
  supported_iff check_0bcc604ae9f4_60 e c
example : tests check_0bcc604ae9f4_60 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第六十一条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_0bcc604ae9f4_61 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_0bcc604ae9f4_61 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_61 e c = .supported ↔ supported check_0bcc604ae9f4_61 e c :=
  supported_iff check_0bcc604ae9f4_61 e c
example : tests check_0bcc604ae9f4_61 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十三条（节选）　公益性养老服务设施用地，可以依法使用国有划拨土地或者农民集体所有的土地。
可选办理方式
-/
def check_55da72512b7b_13 : Rule := ⟨"公益性养老服务设施用地，", none, some "依法", .method, "使用", "国有划拨土地或者农民集体所有的土地"⟩
theorem rule_55da72512b7b_13 (e : Evidence) (c : Claim) :
    review check_55da72512b7b_13 e c = .supported ↔ supported check_55da72512b7b_13 e c :=
  supported_iff check_55da72512b7b_13 e c
example : tests check_55da72512b7b_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十九条（节选）　产权人负责维护的城市供水设施损坏，产权人不具备维修能力的，可以委托城市供水单位维修，
可选委托、授权及邀请
-/
def check_32a51c9df1f8_29 : Rule := ⟨"产权人负责维护的城市供水设施损坏，产权人不具备维修能力的，", none, none, .entrust, "委托", "城市供水单位维修"⟩
theorem rule_32a51c9df1f8_29 (e : Evidence) (c : Claim) :
    review check_32a51c9df1f8_29 e c = .supported ↔ supported check_32a51c9df1f8_29 e c :=
  supported_iff check_32a51c9df1f8_29 e c
example : tests check_32a51c9df1f8_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第九条（节选）　国家和省未规定大气污染物排放标准和技术规范的，报经省人民政府同意，可以依法执行适用于本市的大气污染物排放标准和技术规范。
可选办理方式
-/
def check_326ad5b7b7fa_9 : Rule := ⟨"国家和省未规定大气污染物排放标准和技术规范的，报经省人民政府同意，", none, some "依法", .method, "执行", "适用于本市的大气污染物排放标准和技术规范"⟩
theorem rule_326ad5b7b7fa_9 (e : Evidence) (c : Claim) :
    review check_326ad5b7b7fa_9 e c = .supported ↔ supported check_326ad5b7b7fa_9 e c :=
  supported_iff check_326ad5b7b7fa_9 e c
example : tests check_326ad5b7b7fa_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第十四条（节选）　家政服务人员的休息时间或者休息补偿方式和报酬数额可以依法协商确定，
可选办理方式
-/
def check_fe5edb0236a4_14 : Rule := ⟨"家政服务人员的休息时间或者休息补偿方式和报酬数额", none, some "依法", .method, "协商", "确定"⟩
theorem rule_fe5edb0236a4_14 (e : Evidence) (c : Claim) :
    review check_fe5edb0236a4_14 e c = .supported ↔ supported check_fe5edb0236a4_14 e c :=
  supported_iff check_fe5edb0236a4_14 e c
example : tests check_fe5edb0236a4_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十一条（节选）　建立家政服务质量和公共信用评价认证制度，商务主管部门可以聘请第三方信用机构对家政服务机构的服务质量和公共信用开展评价认证。
可选委托、授权及邀请
-/
def check_fe5edb0236a4_21 : Rule := ⟨"建立家政服务质量和公共信用评价认证制度，商务主管部门", none, none, .entrust, "聘请", "第三方信用机构对家政服务机构的服务质量和公共信用开展评价认证"⟩
theorem rule_fe5edb0236a4_21 (e : Evidence) (c : Claim) :
    review check_fe5edb0236a4_21 e c = .supported ↔ supported check_fe5edb0236a4_21 e c :=
  supported_iff check_fe5edb0236a4_21 e c
example : tests check_fe5edb0236a4_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十一条（节选）　建设规划将分期开发的建设项目划分在同一个物业管理区域的，先期开发部分符合法定条件的，可以成立业主大会，
可选组织及规划
-/
def check_c3e7ee6c0924_11 : Rule := ⟨"建设规划将分期开发的建设项目划分在同一个物业管理区域的，先期开发部分符合法定条件的，", none, none, .organization, "成立", "业主大会"⟩
theorem rule_c3e7ee6c0924_11 (e : Evidence) (c : Claim) :
    review check_c3e7ee6c0924_11 e c = .supported ↔ supported check_c3e7ee6c0924_11 e c :=
  supported_iff check_c3e7ee6c0924_11 e c
example : tests check_c3e7ee6c0924_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十二条（节选）　未交或者拒不续交住宅专项维修资金的业主，业主大会、业主委员会或者物业行政主管部门可以要求其限期交纳，
可选申请及提议
-/
def check_c3e7ee6c0924_42 : Rule := ⟨"未交或者拒不续交住宅专项维修资金的业主，业主大会、业主委员会或者物业行政主管部门", none, none, .request, "要求", "其限期交纳"⟩
theorem rule_c3e7ee6c0924_42 (e : Evidence) (c : Claim) :
    review check_c3e7ee6c0924_42 e c = .supported ↔ supported check_c3e7ee6c0924_42 e c :=
  supported_iff check_c3e7ee6c0924_42 e c
example : tests check_c3e7ee6c0924_42 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十九条（节选）　老旧住宅区改造时，经业主共同决定，并经法定程序批准可以建设物业服务用房和经营性用房。
可选组织及规划
-/
def check_c3e7ee6c0924_49 : Rule := ⟨"老旧住宅区改造时，经业主共同决定，并经法定程序批准", some "经业主共同决定", none, .organization, "建设", "物业服务用房和经营性用房"⟩
theorem rule_c3e7ee6c0924_49 (e : Evidence) (c : Claim) :
    review check_c3e7ee6c0924_49 e c = .supported ↔ supported check_c3e7ee6c0924_49 e c :=
  supported_iff check_c3e7ee6c0924_49 e c
example : tests check_c3e7ee6c0924_49 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
