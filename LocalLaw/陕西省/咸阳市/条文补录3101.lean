import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十五条（节选）　市、库区周边县（市）人民政府有关行政主管部门可以建立库区周边跨区域、跨部门联合执法机制，
可选组织及规划
-/
def check_02bd70752234_25 : Rule := ⟨"市、库区周边县（市）人民政府有关行政主管部门", none, none, .organization, "建立", "库区周边跨区域、跨部门联合执法机制"⟩
theorem rule_02bd70752234_25 (e : Evidence) (c : Claim) :
    review check_02bd70752234_25 e c = .supported ↔ supported check_02bd70752234_25 e c :=
  supported_iff check_02bd70752234_25 e c
example : tests check_02bd70752234_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十七条（节选）　利用财政资金设立的研究开发机构、高等院校及其所属具有独立法人资格单位的法定代表人或者主要负责人，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，可以依法获得现金奖励。
可选办理方式
-/
def check_736701d5a470_47 : Rule := ⟨"利用财政资金设立的研究开发机构、高等院校及其所属具有独立法人资格单位的法定代表人或者主要负责人，是科技成果的主要完成人或者对科技成果转化做出重要贡献的，", none, some "依法", .method, "获得", "现金奖励"⟩
theorem rule_736701d5a470_47 (e : Evidence) (c : Claim) :
    review check_736701d5a470_47 e c = .supported ↔ supported check_736701d5a470_47 e c :=
  supported_iff check_736701d5a470_47 e c
example : tests check_736701d5a470_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定。
可选决策程序
-/
def check_6cb0dcf265d9_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定"⟩
theorem rule_6cb0dcf265d9_9 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_9 e c = .supported ↔ supported check_6cb0dcf265d9_9 e c :=
  supported_iff check_6cb0dcf265d9_9 e c
example : tests check_6cb0dcf265d9_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第十三条（节选）　专门委员会和工作委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_6cb0dcf265d9_13 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_6cb0dcf265d9_13 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_13 e c = .supported ↔ supported check_6cb0dcf265d9_13 e c :=
  supported_iff check_6cb0dcf265d9_13 e c
example : tests check_6cb0dcf265d9_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_6cb0dcf265d9_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_6cb0dcf265d9_18 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_18 e c = .supported ↔ supported check_6cb0dcf265d9_18 e c :=
  supported_iff check_6cb0dcf265d9_18 e c
example : tests check_6cb0dcf265d9_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6cb0dcf265d9_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6cb0dcf265d9_20 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_20 e c = .supported ↔ supported check_6cb0dcf265d9_20 e c :=
  supported_iff check_6cb0dcf265d9_20 e c
example : tests check_6cb0dcf265d9_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十五条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_6cb0dcf265d9_25 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_6cb0dcf265d9_25 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_25 e c = .supported ↔ supported check_6cb0dcf265d9_25 e c :=
  supported_iff check_6cb0dcf265d9_25 e c
example : tests check_6cb0dcf265d9_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_6cb0dcf265d9_39 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6cb0dcf265d9_39 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_39 e c = .supported ↔ supported check_6cb0dcf265d9_39 e c :=
  supported_iff check_6cb0dcf265d9_39 e c
example : tests check_6cb0dcf265d9_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第四十一条（节选）　列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会常务委员会可以依法要求撤回。
可选申请及提议
-/
def check_6cb0dcf265d9_41 : Rule := ⟨"列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会常务委员会", none, some "依法", .request, "要求", "撤回"⟩
theorem rule_6cb0dcf265d9_41 (e : Evidence) (c : Claim) :
    review check_6cb0dcf265d9_41 e c = .supported ↔ supported check_6cb0dcf265d9_41 e c :=
  supported_iff check_6cb0dcf265d9_41 e c
example : tests check_6cb0dcf265d9_41 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
