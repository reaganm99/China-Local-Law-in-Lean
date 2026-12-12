import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第二条（节选）　本办法所称的代表建议、批评和意见包括：（一）代表在市人民代表大会会议期间向市人民代表大会提出的建议、批评和意见；（二）代表在市人民代表大会会议期间提出的议案，经主席团决定作为代表建议、批评和意见处理的；
列举前两项归类核对
-/
def check_f8b6c7fc22d6_2 : Rule :=
  ⟨"本办法所称的代表建议、批评和意见包括", .member, "代表在市人民代表大会会议期间向市人民代表大会提出的建议、批评和意见", "代表在市人民代表大会会议期间提出的议案，经主席团决定作为代表建议、批评和意见处理的"⟩
theorem rule_f8b6c7fc22d6_2 (e : Evidence) (i : Position) :
    review check_f8b6c7fc22d6_2 e i = .listed ↔
    e.applies check_f8b6c7fc22d6_2 i (words check_f8b6c7fc22d6_2 i) = .yes ∧
    e.fact check_f8b6c7fc22d6_2 i (words check_f8b6c7fc22d6_2 i) = .yes :=
  positive_iff check_f8b6c7fc22d6_2 e i
example : tests check_f8b6c7fc22d6_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第八条（节选）　农村集体财务的审计事项包括：（一）年度财务收支计划及其执行情况；（二）农村集体资产的管理、使用和债权、债务、损益情况；
列举前两项归类核对
-/
def check_3e68379f5f17_8 : Rule :=
  ⟨"农村集体财务的审计事项包括", .member, "年度财务收支计划及其执行情况", "农村集体资产的管理、使用和债权、债务、损益情况"⟩
theorem rule_3e68379f5f17_8 (e : Evidence) (i : Position) :
    review check_3e68379f5f17_8 e i = .listed ↔
    e.applies check_3e68379f5f17_8 i (words check_3e68379f5f17_8 i) = .yes ∧
    e.fact check_3e68379f5f17_8 i (words check_3e68379f5f17_8 i) = .yes :=
  positive_iff check_3e68379f5f17_8 e i
example : tests check_3e68379f5f17_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十六条（节选）　特色风貌的主要保护内容包括：（一）由山体、水体、海岸、沙滩、礁石等自然要素构成的环境风貌；（二）历史城区、历史风貌街（片）区、历史风貌建筑、文物古迹、历史文化遗产、古树名木等历史文化风貌；
列举前两项归类核对
-/
def check_480b70ef33e5_46 : Rule :=
  ⟨"特色风貌的主要保护内容包括", .member, "由山体、水体、海岸、沙滩、礁石等自然要素构成的环境风貌", "历史城区、历史风貌街（片）区、历史风貌建筑、文物古迹、历史文化遗产、古树名木等历史文化风貌"⟩
theorem rule_480b70ef33e5_46 (e : Evidence) (i : Position) :
    review check_480b70ef33e5_46 e i = .listed ↔
    e.applies check_480b70ef33e5_46 i (words check_480b70ef33e5_46 i) = .yes ∧
    e.fact check_480b70ef33e5_46 i (words check_480b70ef33e5_46 i) = .yes :=
  positive_iff check_480b70ef33e5_46 e i
example : tests check_480b70ef33e5_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第五条（节选）　市教育督导机构的主要职责是：（一）对全市贯彻执行教育法律、法规、规章的情况进行督导；（二）制定教育督导评估方案和标准，组织全市教育督导评估活动；
列举前两项归类核对
-/
def check_1a50c49f72fd_5 : Rule :=
  ⟨"市教育督导机构的主要职责是", .member, "对全市贯彻执行教育法律、法规、规章的情况进行督导", "制定教育督导评估方案和标准，组织全市教育督导评估活动"⟩
theorem rule_1a50c49f72fd_5 (e : Evidence) (i : Position) :
    review check_1a50c49f72fd_5 e i = .listed ↔
    e.applies check_1a50c49f72fd_5 i (words check_1a50c49f72fd_5 i) = .yes ∧
    e.fact check_1a50c49f72fd_5 i (words check_1a50c49f72fd_5 i) = .yes :=
  positive_iff check_1a50c49f72fd_5 e i
example : tests check_1a50c49f72fd_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第六条（节选）　区教育督导机构的主要职责是：（一）对全区贯彻执行教育法律、法规、规章的情况进行督导；（二）对镇人民政府、街道办事处履行教育工作职责的情况进行督导；
列举前两项归类核对
-/
def check_1a50c49f72fd_6 : Rule :=
  ⟨"区教育督导机构的主要职责是", .member, "对全区贯彻执行教育法律、法规、规章的情况进行督导", "对镇人民政府、街道办事处履行教育工作职责的情况进行督导"⟩
theorem rule_1a50c49f72fd_6 (e : Evidence) (i : Position) :
    review check_1a50c49f72fd_6 e i = .listed ↔
    e.applies check_1a50c49f72fd_6 i (words check_1a50c49f72fd_6 i) = .yes ∧
    e.fact check_1a50c49f72fd_6 i (words check_1a50c49f72fd_6 i) = .yes :=
  positive_iff check_1a50c49f72fd_6 e i
example : tests check_1a50c49f72fd_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第十四条（节选）　在督导活动中，教育督导机构和督学具有以下职权：（一）要求被督导单位和有关部门提供与督导事项有关的文件、资料，报告工作情况；（二）列席被督导单位有关会议；
列举前两项归类核对
-/
def check_1a50c49f72fd_14 : Rule :=
  ⟨"在督导活动中，教育督导机构和督学具有以下职权", .member, "要求被督导单位和有关部门提供与督导事项有关的文件、资料，报告工作情况", "列席被督导单位有关会议"⟩
theorem rule_1a50c49f72fd_14 (e : Evidence) (i : Position) :
    review check_1a50c49f72fd_14 e i = .listed ↔
    e.applies check_1a50c49f72fd_14 i (words check_1a50c49f72fd_14 i) = .yes ∧
    e.fact check_1a50c49f72fd_14 i (words check_1a50c49f72fd_14 i) = .yes :=
  positive_iff check_1a50c49f72fd_14 e i
example : tests check_1a50c49f72fd_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第九条（节选）　海域使用申请包括以下内容：（一）申请者基本情况；（二）项目名称、总投资额及资金来源；
列举前两项归类核对
-/
def check_f2cb1e6fbf80_9 : Rule :=
  ⟨"海域使用申请包括以下内容", .member, "申请者基本情况", "项目名称、总投资额及资金来源"⟩
theorem rule_f2cb1e6fbf80_9 (e : Evidence) (i : Position) :
    review check_f2cb1e6fbf80_9 e i = .listed ↔
    e.applies check_f2cb1e6fbf80_9 i (words check_f2cb1e6fbf80_9 i) = .yes ∧
    e.fact check_f2cb1e6fbf80_9 i (words check_f2cb1e6fbf80_9 i) = .yes :=
  positive_iff check_f2cb1e6fbf80_9 e i
example : tests check_f2cb1e6fbf80_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
