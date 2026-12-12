import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_5618bb46c001_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治州人民代表大会代表参加"⟩
theorem rule_5618bb46c001_15 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_15 e c = .supported ↔ supported check_5618bb46c001_15 e c :=
  supported_iff check_5618bb46c001_15 e c
example : tests check_5618bb46c001_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第二十一条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_5618bb46c001_21 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_5618bb46c001_21 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_21 e c = .supported ↔ supported check_5618bb46c001_21 e c :=
  supported_iff check_5618bb46c001_21 e c
example : tests check_5618bb46c001_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_5618bb46c001_34 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_5618bb46c001_34 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_34 e c = .supported ↔ supported check_5618bb46c001_34 e c :=
  supported_iff check_5618bb46c001_34 e c
example : tests check_5618bb46c001_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四十二条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_5618bb46c001_42 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_5618bb46c001_42 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_42 e c = .supported ↔ supported check_5618bb46c001_42 e c :=
  supported_iff check_5618bb46c001_42 e c
example : tests check_5618bb46c001_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_5618bb46c001_43 : Rule := ⟨"列入常务委员会会议审议的法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_5618bb46c001_43 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_43 e c = .supported ↔ supported check_5618bb46c001_43 e c :=
  supported_iff check_5618bb46c001_43 e c
example : tests check_5618bb46c001_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四十四条（节选）　对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_5618bb46c001_44 : Rule := ⟨"对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_5618bb46c001_44 (e : Evidence) (c : Claim) :
    review check_5618bb46c001_44 e c = .supported ↔ supported check_5618bb46c001_44 e c :=
  supported_iff check_5618bb46c001_44 e c
example : tests check_5618bb46c001_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第十四条（节选）　县（市）人民政府城乡规划主管部门，可以依据控制性详细规划，组织编制中心区、重要景观地带、大型公共服务设施、公园绿地及广场周边、城市主干道两侧等重要地块的修建性详细规划，
可选组织及规划
-/
def check_da8b8b846083_14 : Rule := ⟨"县（市）人民政府城乡规划主管部门，", none, some "依据控制性详细规划", .organization, "组织编制", "中心区、重要景观地带、大型公共服务设施、公园绿地及广场周边、城市主干道两侧等重要地块的修建性详细规划"⟩
theorem rule_da8b8b846083_14 (e : Evidence) (c : Claim) :
    review check_da8b8b846083_14 e c = .supported ↔ supported check_da8b8b846083_14 e c :=
  supported_iff check_da8b8b846083_14 e c
example : tests check_da8b8b846083_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
