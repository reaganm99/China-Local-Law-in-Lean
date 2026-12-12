import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_6afa2c987780_13 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_6afa2c987780_13 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_13 e c = .supported ↔ supported check_6afa2c987780_13 e c :=
  supported_iff check_6afa2c987780_13 e c
example : tests check_6afa2c987780_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十九条（节选）　起草地方性法规草案，可以根据需要征求基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_6afa2c987780_29 : Rule := ⟨"起草地方性法规草案，", none, some "根据需要", .method, "征求", "基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_6afa2c987780_29 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_29 e c = .supported ↔ supported check_6afa2c987780_29 e c :=
  supported_iff check_6afa2c987780_29 e c
example : tests check_6afa2c987780_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十四条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关人大代表参加。
可选委托、授权及邀请
-/
def check_6afa2c987780_34 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关人大代表参加"⟩
theorem rule_6afa2c987780_34 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_34 e c = .supported ↔ supported check_6afa2c987780_34 e c :=
  supported_iff check_6afa2c987780_34 e c
example : tests check_6afa2c987780_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十九条（节选）　市人民代表大会会议审议地方性法规案时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_6afa2c987780_39 : Rule := ⟨"市人民代表大会会议审议地方性法规案时，主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_6afa2c987780_39 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_39 e c = .supported ↔ supported check_6afa2c987780_39 e c :=
  supported_iff check_6afa2c987780_39 e c
example : tests check_6afa2c987780_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_6afa2c987780_41 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_6afa2c987780_41 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_41 e c = .supported ↔ supported check_6afa2c987780_41 e c :=
  supported_iff check_6afa2c987780_41 e c
example : tests check_6afa2c987780_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十二条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_6afa2c987780_62 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_6afa2c987780_62 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_62 e c = .supported ↔ supported check_6afa2c987780_62 e c :=
  supported_iff check_6afa2c987780_62 e c
example : tests check_6afa2c987780_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第六十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_6afa2c987780_63 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_6afa2c987780_63 (e : Evidence) (c : Claim) :
    review check_6afa2c987780_63 e c = .supported ↔ supported check_6afa2c987780_63 e c :=
  supported_iff check_6afa2c987780_63 e c
example : tests check_6afa2c987780_63 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十四条（节选）　市、县（市、区）人民政府可以根据当地社会需要和客观条件，利用城市道路设置各类露天市场或者临时经营场所，
可选办理方式
-/
def check_210b5451dcb0_14 : Rule := ⟨"市、县（市、区）人民政府", none, some "根据当地社会需要和客观条件", .method, "利用", "城市道路设置各类露天市场或者临时经营场所"⟩
theorem rule_210b5451dcb0_14 (e : Evidence) (c : Claim) :
    review check_210b5451dcb0_14 e c = .supported ↔ supported check_210b5451dcb0_14 e c :=
  supported_iff check_210b5451dcb0_14 e c
example : tests check_210b5451dcb0_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第三十四条（节选）　法律规定的机关和组织对流域内污染环境、破坏生态等损害社会公共利益的行为可以依法提起公益诉讼。
可选申请及提议
-/
def check_3807ba8aef1f_34 : Rule := ⟨"法律规定的机关和组织对流域内污染环境、破坏生态等损害社会公共利益的行为", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_3807ba8aef1f_34 (e : Evidence) (c : Claim) :
    review check_3807ba8aef1f_34 e c = .supported ↔ supported check_3807ba8aef1f_34 e c :=
  supported_iff check_3807ba8aef1f_34 e c
example : tests check_3807ba8aef1f_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文节选
第十一条（节选）　产权清晰的小型农田水利设施可以通过承包、租赁、转让等形式进行流转。
可选办理方式
-/
def check_eb61a839c594_11 : Rule := ⟨"产权清晰的小型农田水利设施", none, none, .method, "通过", "承包、租赁、转让等形式进行流转"⟩
theorem rule_eb61a839c594_11 (e : Evidence) (c : Claim) :
    review check_eb61a839c594_11 e c = .supported ↔ supported check_eb61a839c594_11 e c :=
  supported_iff check_eb61a839c594_11 e c
example : tests check_eb61a839c594_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
