import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第十一条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定，
可选决策程序
-/
def check_f499fe853f4c_11 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_f499fe853f4c_11 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_11 e c = .supported ↔ supported check_f499fe853f4c_11 e c :=
  supported_iff check_f499fe853f4c_11 e c
example : tests check_f499fe853f4c_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f499fe853f4c_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_f499fe853f4c_25 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_25 e c = .supported ↔ supported check_f499fe853f4c_25 e c :=
  supported_iff check_f499fe853f4c_25 e c
example : tests check_f499fe853f4c_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十三条（节选）　审议地方性法规案中对重大问题有分歧意见的，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f499fe853f4c_33 : Rule := ⟨"审议地方性法规案中对重大问题有分歧意见的，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f499fe853f4c_33 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_33 e c = .supported ↔ supported check_f499fe853f4c_33 e c :=
  supported_iff check_f499fe853f4c_33 e c
example : tests check_f499fe853f4c_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十四条（节选）　审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f499fe853f4c_34 : Rule := ⟨"审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f499fe853f4c_34 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_34 e c = .supported ↔ supported check_f499fe853f4c_34 e c :=
  supported_iff check_f499fe853f4c_34 e c
example : tests check_f499fe853f4c_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十八条（节选）　有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，可以邀请其他专门委员会或者常务委员会有关工作机构的成员、市人民代表大会代表、专家列席会议，
可选委托、授权及邀请
-/
def check_f499fe853f4c_38 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会有关工作机构的成员、市人民代表大会代表、专家列席会议"⟩
theorem rule_f499fe853f4c_38 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_38 e c = .supported ↔ supported check_f499fe853f4c_38 e c :=
  supported_iff check_f499fe853f4c_38 e c
example : tests check_f499fe853f4c_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第四十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f499fe853f4c_45 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f499fe853f4c_45 (e : Evidence) (c : Claim) :
    review check_f499fe853f4c_45 e c = .supported ↔ supported check_f499fe853f4c_45 e c :=
  supported_iff check_f499fe853f4c_45 e c
example : tests check_f499fe853f4c_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第十八条（节选）　居住区配建的停车场不能满足业主停车需求的，依法经业主同意后，可以利用建筑区划内业主共有部分设置临时停车场。
可选办理方式
-/
def check_1c2267857186_18 : Rule := ⟨"居住区配建的停车场不能满足业主停车需求的，依法经业主同意后，", none, none, .method, "利用", "建筑区划内业主共有部分设置临时停车场"⟩
theorem rule_1c2267857186_18 (e : Evidence) (c : Claim) :
    review check_1c2267857186_18 e c = .supported ↔ supported check_1c2267857186_18 e c :=
  supported_iff check_1c2267857186_18 e c
example : tests check_1c2267857186_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第十七条（节选）　市生态环境主管部门可以通过委托有资质的监测机构定期或者不定期监测餐饮业油烟排放等方式加强对油烟污染源的环境监测监控，
可选办理方式
-/
def check_314e030b4cd6_17 : Rule := ⟨"市生态环境主管部门", none, none, .method, "通过", "委托有资质的监测机构定期或者不定期监测餐饮业油烟排放等方式加强对油烟污染源的环境监测监控"⟩
theorem rule_314e030b4cd6_17 (e : Evidence) (c : Claim) :
    review check_314e030b4cd6_17 e c = .supported ↔ supported check_314e030b4cd6_17 e c :=
  supported_iff check_314e030b4cd6_17 e c
example : tests check_314e030b4cd6_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第七条（节选）　有特殊需要的时候，可以临时召集会议。
可选议事与提交程序
-/
def check_5c7e6830570b_7 : Rule := ⟨"有特殊需要的时候，", none, some "临时", .convene, "召集", "会议"⟩
theorem rule_5c7e6830570b_7 (e : Evidence) (c : Claim) :
    review check_5c7e6830570b_7 e c = .supported ↔ supported check_5c7e6830570b_7 e c :=
  supported_iff check_5c7e6830570b_7 e c
example : tests check_5c7e6830570b_7 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十三条（节选）　必要时，可以邀请有关驻本市的全国人民代表大会代表、省人民代表大会代表和市人民代表大会代表列席会议。
可选委托、授权及邀请
-/
def check_5c7e6830570b_13 : Rule := ⟨"必要时，", some "必要时", none, .entrust, "邀请", "有关驻本市的全国人民代表大会代表、省人民代表大会代表和市人民代表大会代表列席会议"⟩
theorem rule_5c7e6830570b_13 (e : Evidence) (c : Claim) :
    review check_5c7e6830570b_13 e c = .supported ↔ supported check_5c7e6830570b_13 e c :=
  supported_iff check_5c7e6830570b_13 e c
example : tests check_5c7e6830570b_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十条（节选）　常务委员会全体会议听取议案说明后，可以召开全体会议对议案进行审议，
可选议事与提交程序
-/
def check_5c7e6830570b_20 : Rule := ⟨"常务委员会全体会议听取议案说明后，", none, none, .convene, "召开", "全体会议对议案进行审议"⟩
theorem rule_5c7e6830570b_20 (e : Evidence) (c : Claim) :
    review check_5c7e6830570b_20 e c = .supported ↔ supported check_5c7e6830570b_20 e c :=
  supported_iff check_5c7e6830570b_20 e c
example : tests check_5c7e6830570b_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十六条（节选）　常务委员会听取和审议报告前，主任会议可以组织常务委员会组成人员、市人民代表大会代表对有关工作进行视察或者专题调查研究，
可选组织及规划
-/
def check_5c7e6830570b_26 : Rule := ⟨"常务委员会听取和审议报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员、市人民代表大会代表对有关工作进行视察或者专题调查研究"⟩
theorem rule_5c7e6830570b_26 (e : Evidence) (c : Claim) :
    review check_5c7e6830570b_26 e c = .supported ↔ supported check_5c7e6830570b_26 e c :=
  supported_iff check_5c7e6830570b_26 e c
example : tests check_5c7e6830570b_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
