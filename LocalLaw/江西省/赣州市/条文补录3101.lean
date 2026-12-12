import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第九条（节选）　市、县级人民政府对在赣南客家围屋保护工作中做出突出贡献的单位和个人，可以按照有关规定给予表彰、奖励。
可选办理方式
-/
def check_c6344acd3aa4_9 : Rule := ⟨"市、县级人民政府对在赣南客家围屋保护工作中做出突出贡献的单位和个人，", none, some "按照有关规定", .method, "给予", "表彰、奖励"⟩
theorem rule_c6344acd3aa4_9 (e : Evidence) (c : Claim) :
    review check_c6344acd3aa4_9 e c = .supported ↔ supported check_c6344acd3aa4_9 e c :=
  supported_iff check_c6344acd3aa4_9 e c
example : tests check_c6344acd3aa4_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十九条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的，可以邀请有关方面的代表和专家到会，
可选委托、授权及邀请
-/
def check_f0f6c9e5c15a_29 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的，", none, none, .entrust, "邀请", "有关方面的代表和专家到会"⟩
theorem rule_f0f6c9e5c15a_29 (e : Evidence) (c : Claim) :
    review check_f0f6c9e5c15a_29 e c = .supported ↔ supported check_f0f6c9e5c15a_29 e c :=
  supported_iff check_f0f6c9e5c15a_29 e c
example : tests check_f0f6c9e5c15a_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十四条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_f0f6c9e5c15a_34 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_f0f6c9e5c15a_34 (e : Evidence) (c : Claim) :
    review check_f0f6c9e5c15a_34 e c = .supported ↔ supported check_f0f6c9e5c15a_34 e c :=
  supported_iff check_f0f6c9e5c15a_34 e c
example : tests check_f0f6c9e5c15a_34 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第三条（节选）　符合健康检查要求的个人主动要求献血的，献血年龄可以延长至六十五周岁。
可选决策程序
-/
def check_393ad164f86e_3 : Rule := ⟨"符合健康检查要求的个人主动要求献血的，献血年龄", none, none, .decision, "延长", "至六十五周岁"⟩
theorem rule_393ad164f86e_3 (e : Evidence) (c : Claim) :
    review check_393ad164f86e_3 e c = .supported ↔ supported check_393ad164f86e_3 e c :=
  supported_iff check_393ad164f86e_3 e c
example : tests check_393ad164f86e_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十三条（节选）　经所属人民调解委员会同意，人民调解员可以设立个人调解工作室，
可选组织及规划
-/
def check_12aaa2da370d_23 : Rule := ⟨"经所属人民调解委员会同意，人民调解员", some "经所属人民调解委员会同意", none, .organization, "设立", "个人调解工作室"⟩
theorem rule_12aaa2da370d_23 (e : Evidence) (c : Claim) :
    review check_12aaa2da370d_23 e c = .supported ↔ supported check_12aaa2da370d_23 e c :=
  supported_iff check_12aaa2da370d_23 e c
example : tests check_12aaa2da370d_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十条（节选）　当事人起诉到人民法院的民商事纠纷，人民法院在登记立案后，当事人同意调解的，可以委托人民调解委员会、商事调解组织等依法设立的调解组织开展调解。
可选委托、授权及邀请
-/
def check_12aaa2da370d_30 : Rule := ⟨"当事人起诉到人民法院的民商事纠纷，人民法院在登记立案后，当事人同意调解的，", none, none, .entrust, "委托", "人民调解委员会、商事调解组织等依法设立的调解组织开展调解"⟩
theorem rule_12aaa2da370d_30 (e : Evidence) (c : Claim) :
    review check_12aaa2da370d_30 e c = .supported ↔ supported check_12aaa2da370d_30 e c :=
  supported_iff check_12aaa2da370d_30 e c
example : tests check_12aaa2da370d_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十条（节选）　有关的专门委员会和常务委员会有关工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b2672f70f034_20 : Rule := ⟨"有关的专门委员会和常务委员会有关工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b2672f70f034_20 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_20 e c = .supported ↔ supported check_b2672f70f034_20 e c :=
  supported_iff check_b2672f70f034_20 e c
example : tests check_b2672f70f034_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b2672f70f034_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b2672f70f034_26 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_26 e c = .supported ↔ supported check_b2672f70f034_26 e c :=
  supported_iff check_b2672f70f034_26 e c
example : tests check_b2672f70f034_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b2672f70f034_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b2672f70f034_28 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_28 e c = .supported ↔ supported check_b2672f70f034_28 e c :=
  supported_iff check_b2672f70f034_28 e c
example : tests check_b2672f70f034_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b2672f70f034_34 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b2672f70f034_34 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_34 e c = .supported ↔ supported check_b2672f70f034_34 e c :=
  supported_iff check_b2672f70f034_34 e c
example : tests check_b2672f70f034_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十六条（节选）　法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b2672f70f034_46 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b2672f70f034_46 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_46 e c = .supported ↔ supported check_b2672f70f034_46 e c :=
  supported_iff check_b2672f70f034_46 e c
example : tests check_b2672f70f034_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_b2672f70f034_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b2672f70f034_49 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_49 e c = .supported ↔ supported check_b2672f70f034_49 e c :=
  supported_iff check_b2672f70f034_49 e c
example : tests check_b2672f70f034_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
