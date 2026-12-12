import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十条（节选）　专业性较强的地方性法规草案，提案人可以委托有关专家、教学科研单位、社会团体等起草。
可选委托、授权及邀请
-/
def check_f9df89fcc933_20 : Rule := ⟨"专业性较强的地方性法规草案，提案人", none, none, .entrust, "委托", "有关专家、教学科研单位、社会团体等起草"⟩
theorem rule_f9df89fcc933_20 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_20 e c = .supported ↔ supported check_f9df89fcc933_20 e c :=
  supported_iff check_f9df89fcc933_20 e c
example : tests check_f9df89fcc933_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f9df89fcc933_26 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_f9df89fcc933_26 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_26 e c = .supported ↔ supported check_f9df89fcc933_26 e c :=
  supported_iff check_f9df89fcc933_26 e c
example : tests check_f9df89fcc933_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f9df89fcc933_31 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f9df89fcc933_31 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_31 e c = .supported ↔ supported check_f9df89fcc933_31 e c :=
  supported_iff check_f9df89fcc933_31 e c
example : tests check_f9df89fcc933_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f9df89fcc933_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f9df89fcc933_33 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_33 e c = .supported ↔ supported check_f9df89fcc933_33 e c :=
  supported_iff check_f9df89fcc933_33 e c
example : tests check_f9df89fcc933_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_f9df89fcc933_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_f9df89fcc933_53 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_53 e c = .supported ↔ supported check_f9df89fcc933_53 e c :=
  supported_iff check_f9df89fcc933_53 e c
example : tests check_f9df89fcc933_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f9df89fcc933_54 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f9df89fcc933_54 (e : Evidence) (c : Claim) :
    review check_f9df89fcc933_54 e c = .supported ↔ supported check_f9df89fcc933_54 e c :=
  supported_iff check_f9df89fcc933_54 e c
example : tests check_f9df89fcc933_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文节选
第九条（节选）　市人民代表大会常务委员会主任会议经过讨论，认为所提请的事项属于市人民政府、市中级人民法院和市人民检察院职权范围的，可以建议市人民政府、市中级人民法院和市人民检察院讨论、决定。
可选申请及提议
-/
def check_b0c5f2f61d67_9 : Rule := ⟨"市人民代表大会常务委员会主任会议经过讨论，认为所提请的事项属于市人民政府、市中级人民法院和市人民检察院职权范围的，", none, none, .request, "建议", "市人民政府、市中级人民法院和市人民检察院讨论、决定"⟩
theorem rule_b0c5f2f61d67_9 (e : Evidence) (c : Claim) :
    review check_b0c5f2f61d67_9 e c = .supported ↔ supported check_b0c5f2f61d67_9 e c :=
  supported_iff check_b0c5f2f61d67_9 e c
example : tests check_b0c5f2f61d67_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第三十条（节选）　市管理中心在保证住房公积金提取和贷款需要的前提下，经市管委会批准，按照国家和省有关规定可以通过购买国债的方式实现住房公积金保值、增值。
可选办理方式
-/
def check_ed219cc9e0fa_30 : Rule := ⟨"市管理中心在保证住房公积金提取和贷款需要的前提下，经市管委会批准，按照国家和省有关规定", some "经市管委会批准", none, .method, "通过", "购买国债的方式实现住房公积金保值、增值"⟩
theorem rule_ed219cc9e0fa_30 (e : Evidence) (c : Claim) :
    review check_ed219cc9e0fa_30 e c = .supported ↔ supported check_ed219cc9e0fa_30 e c :=
  supported_iff check_ed219cc9e0fa_30 e c
example : tests check_ed219cc9e0fa_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十五条（节选）　劳动争议的双方当事人可以依法委托一至二人作为代理人进行调解，
可选委托、授权及邀请
-/
def check_64ea01b7d744_15 : Rule := ⟨"劳动争议的双方当事人", none, some "依法", .entrust, "委托", "一至二人作为代理人进行调解"⟩
theorem rule_64ea01b7d744_15 (e : Evidence) (c : Claim) :
    review check_64ea01b7d744_15 e c = .supported ↔ supported check_64ea01b7d744_15 e c :=
  supported_iff check_64ea01b7d744_15 e c
example : tests check_64ea01b7d744_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十一条（节选）　调解员根据调解劳动争议的需要，在征得当事人的同意后，可以邀请当事人的同事、亲属、朋友等参与调解，
可选委托、授权及邀请
-/
def check_64ea01b7d744_21 : Rule := ⟨"调解员根据调解劳动争议的需要，在征得当事人的同意后，", none, none, .entrust, "邀请", "当事人的同事、亲属、朋友等参与调解"⟩
theorem rule_64ea01b7d744_21 (e : Evidence) (c : Claim) :
    review check_64ea01b7d744_21 e c = .supported ↔ supported check_64ea01b7d744_21 e c :=
  supported_iff check_64ea01b7d744_21 e c
example : tests check_64ea01b7d744_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第七条（节选）　对在古树名木保护工作中做出突出贡献的单位和个人，市、县（市）区人民政府可以给予表彰和奖励。
可选办理方式
-/
def check_9f8125b16bc6_7 : Rule := ⟨"对在古树名木保护工作中做出突出贡献的单位和个人，市、县（市）区人民政府", none, none, .method, "给予", "表彰和奖励"⟩
theorem rule_9f8125b16bc6_7 (e : Evidence) (c : Claim) :
    review check_9f8125b16bc6_7 e c = .supported ↔ supported check_9f8125b16bc6_7 e c :=
  supported_iff check_9f8125b16bc6_7 e c
example : tests check_9f8125b16bc6_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十一条（节选）　异产毗连房屋所有人或使用人因房屋使用发生纠纷时，纠纷的任何一方均可以申请房产行政主管部门调解、处理，
可选申请及提议
-/
def check_0b7d940cc60a_11 : Rule := ⟨"异产毗连房屋所有人或使用人因房屋使用发生纠纷时，纠纷的任何一方均", none, none, .request, "申请", "房产行政主管部门调解、处理"⟩
theorem rule_0b7d940cc60a_11 (e : Evidence) (c : Claim) :
    review check_0b7d940cc60a_11 e c = .supported ↔ supported check_0b7d940cc60a_11 e c :=
  supported_iff check_0b7d940cc60a_11 e c
example : tests check_0b7d940cc60a_11 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织，可以依法组织本单位、本系统、本行业、本社区的志愿者开展志愿服务活动。
可选组织及规划
-/
def check_984b0df7da74_10 : Rule := ⟨"国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织，", none, some "依法", .organization, "组织", "本单位、本系统、本行业、本社区的志愿者开展志愿服务活动"⟩
theorem rule_984b0df7da74_10 (e : Evidence) (c : Claim) :
    review check_984b0df7da74_10 e c = .supported ↔ supported check_984b0df7da74_10 e c :=
  supported_iff check_984b0df7da74_10 e c
example : tests check_984b0df7da74_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第十八条（节选）　从事技术转让、技术开发和与之相关的技术咨询、技术服务取得的收入，经认定，可以享受国家规定的有关税收优惠政策。
可选办理方式
-/
def check_2b88db53c693_18 : Rule := ⟨"从事技术转让、技术开发和与之相关的技术咨询、技术服务取得的收入，经认定，", none, none, .method, "享受", "国家规定的有关税收优惠政策"⟩
theorem rule_2b88db53c693_18 (e : Evidence) (c : Claim) :
    review check_2b88db53c693_18 e c = .supported ↔ supported check_2b88db53c693_18 e c :=
  supported_iff check_2b88db53c693_18 e c
example : tests check_2b88db53c693_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十三条（节选）　承担文明行为促进工作职责的有关行政管理部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_b1296230f444_43 : Rule := ⟨"承担文明行为促进工作职责的有关行政管理部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_b1296230f444_43 (e : Evidence) (c : Claim) :
    review check_b1296230f444_43 e c = .supported ↔ supported check_b1296230f444_43 e c :=
  supported_iff check_b1296230f444_43 e c
example : tests check_b1296230f444_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
