import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十六条（节选）　专门委员会和法制工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ceb1fe453721_26 : Rule := ⟨"专门委员会和法制工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ceb1fe453721_26 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_26 e c = .supported ↔ supported check_ceb1fe453721_26 e c :=
  supported_iff check_ceb1fe453721_26 e c
example : tests check_ceb1fe453721_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，由主席团提出，经市人民代表大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_ceb1fe453721_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，由主席团提出，经市人民代表大会全体会议决定，", some "经市人民代表大会全体会议决定", none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_ceb1fe453721_33 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_33 e c = .supported ↔ supported check_ceb1fe453721_33 e c :=
  supported_iff check_ceb1fe453721_33 e c
example : tests check_ceb1fe453721_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_ceb1fe453721_40 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_ceb1fe453721_40 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_40 e c = .supported ↔ supported check_ceb1fe453721_40 e c :=
  supported_iff check_ceb1fe453721_40 e c
example : tests check_ceb1fe453721_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第五十六条（节选）　地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_ceb1fe453721_56 : Rule := ⟨"地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_ceb1fe453721_56 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_56 e c = .supported ↔ supported check_ceb1fe453721_56 e c :=
  supported_iff check_ceb1fe453721_56 e c
example : tests check_ceb1fe453721_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第五十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题方面存在较大意见分歧而搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ceb1fe453721_57 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题方面存在较大意见分歧而搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ceb1fe453721_57 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_57 e c = .supported ↔ supported check_ceb1fe453721_57 e c :=
  supported_iff check_ceb1fe453721_57 e c
example : tests check_ceb1fe453721_57 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第五十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ceb1fe453721_58 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ceb1fe453721_58 (e : Evidence) (c : Claim) :
    review check_ceb1fe453721_58 e c = .supported ↔ supported check_ceb1fe453721_58 e c :=
  supported_iff check_ceb1fe453721_58 e c
example : tests check_ceb1fe453721_58 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十一条（节选）　其他有关机关、团体负责人，经市人民代表大会常务委员会决定，可以列席市人民代表大会会议。
可选议事与提交程序
-/
def check_62d3c5eccecc_21 : Rule := ⟨"其他有关机关、团体负责人，经市人民代表大会常务委员会决定，", some "经市人民代表大会常务委员会决定", none, .convene, "列席", "市人民代表大会会议"⟩
theorem rule_62d3c5eccecc_21 (e : Evidence) (c : Claim) :
    review check_62d3c5eccecc_21 e c = .supported ↔ supported check_62d3c5eccecc_21 e c :=
  supported_iff check_62d3c5eccecc_21 e c
example : tests check_62d3c5eccecc_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十七条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_62d3c5eccecc_27 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_62d3c5eccecc_27 (e : Evidence) (c : Claim) :
    review check_62d3c5eccecc_27 e c = .supported ↔ supported check_62d3c5eccecc_27 e c :=
  supported_iff check_62d3c5eccecc_27 e c
example : tests check_62d3c5eccecc_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第三十六条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议可以作出相应的决议。
可选决策程序
-/
def check_62d3c5eccecc_36 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，会议", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_62d3c5eccecc_36 (e : Evidence) (c : Claim) :
    review check_62d3c5eccecc_36 e c = .supported ↔ supported check_62d3c5eccecc_36 e c :=
  supported_iff check_62d3c5eccecc_36 e c
example : tests check_62d3c5eccecc_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十六条（节选）　市人民代表大会的预选，可以举行大会全体会议进行，
可选议事与提交程序
-/
def check_62d3c5eccecc_46 : Rule := ⟨"市人民代表大会的预选，", none, none, .convene, "举行", "大会全体会议进行"⟩
theorem rule_62d3c5eccecc_46 (e : Evidence) (c : Claim) :
    review check_62d3c5eccecc_46 e c = .supported ↔ supported check_62d3c5eccecc_46 e c :=
  supported_iff check_62d3c5eccecc_46 e c
example : tests check_62d3c5eccecc_46 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第十一条（节选）　农村垃圾的清扫、收集、运输和处置，可以通过公开招标等方式确定具备条件的单位或者个人具体实施。
可选办理方式
-/
def check_78f27b9850b9_11 : Rule := ⟨"农村垃圾的清扫、收集、运输和处置，", none, none, .method, "通过", "公开招标等方式确定具备条件的单位或者个人具体实施"⟩
theorem rule_78f27b9850b9_11 (e : Evidence) (c : Claim) :
    review check_78f27b9850b9_11 e c = .supported ↔ supported check_78f27b9850b9_11 e c :=
  supported_iff check_78f27b9850b9_11 e c
example : tests check_78f27b9850b9_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十九条（节选）　对不文明行为采用拍照、录音、录像等形式所做的合法记录，可以提交行政执法部门作为执法的参考。
可选议事与提交程序
-/
def check_2de90f02b8fc_39 : Rule := ⟨"对不文明行为采用拍照、录音、录像等形式所做的合法记录，", none, none, .convene, "提交", "行政执法部门作为执法的参考"⟩
theorem rule_2de90f02b8fc_39 (e : Evidence) (c : Claim) :
    review check_2de90f02b8fc_39 e c = .supported ↔ supported check_2de90f02b8fc_39 e c :=
  supported_iff check_2de90f02b8fc_39 e c
example : tests check_2de90f02b8fc_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第十九条（节选）　因受灾害性天气影响，遇有危及公共安全的突发事件，道路交通和水路客运车船等公共交通工具驾驶人、车站行车人员、地下空间及码头和港口管理人员可以先行采取停止运行、疏散人员等紧急安全防护措施，
可选办理方式
-/
def check_a57559c58517_19 : Rule := ⟨"因受灾害性天气影响，遇有危及公共安全的突发事件，道路交通和水路客运车船等公共交通工具驾驶人、车站行车人员、地下空间及码头和港口管理人员", none, some "先行", .method, "采取", "停止运行、疏散人员等紧急安全防护措施"⟩
theorem rule_a57559c58517_19 (e : Evidence) (c : Claim) :
    review check_a57559c58517_19 e c = .supported ↔ supported check_a57559c58517_19 e c :=
  supported_iff check_a57559c58517_19 e c
example : tests check_a57559c58517_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
