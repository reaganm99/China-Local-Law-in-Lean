import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_995ca5643240_20 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治州人民代表大会代表参加"⟩
theorem rule_995ca5643240_20 (e : Evidence) (c : Claim) :
    review check_995ca5643240_20 e c = .supported ↔ supported check_995ca5643240_20 e c :=
  supported_iff check_995ca5643240_20 e c
example : tests check_995ca5643240_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十五条（节选）　列入自治州人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_995ca5643240_25 : Rule := ⟨"列入自治州人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_995ca5643240_25 (e : Evidence) (c : Claim) :
    review check_995ca5643240_25 e c = .supported ↔ supported check_995ca5643240_25 e c :=
  supported_iff check_995ca5643240_25 e c
example : tests check_995ca5643240_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_995ca5643240_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_995ca5643240_27 (e : Evidence) (c : Claim) :
    review check_995ca5643240_27 e c = .supported ↔ supported check_995ca5643240_27 e c :=
  supported_iff check_995ca5643240_27 e c
example : tests check_995ca5643240_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十六条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_995ca5643240_46 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_995ca5643240_46 (e : Evidence) (c : Claim) :
    review check_995ca5643240_46 e c = .supported ↔ supported check_995ca5643240_46 e c :=
  supported_iff check_995ca5643240_46 e c
example : tests check_995ca5643240_46 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五十二条（节选）　对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_995ca5643240_52 : Rule := ⟨"对多件地方性法规中的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_995ca5643240_52 (e : Evidence) (c : Claim) :
    review check_995ca5643240_52 e c = .supported ↔ supported check_995ca5643240_52 e c :=
  supported_iff check_995ca5643240_52 e c
example : tests check_995ca5643240_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六十七条（节选）　有关的专门委员会、常务委员会工作机构可以根据地方性法规、自治条例、单行条例实施情况，
可选办理方式
-/
def check_995ca5643240_67 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", none, some "根据地方性法规、自治条例、单行条例", .method, "实施", "情况"⟩
theorem rule_995ca5643240_67 (e : Evidence) (c : Claim) :
    review check_995ca5643240_67 e c = .supported ↔ supported check_995ca5643240_67 e c :=
  supported_iff check_995ca5643240_67 e c
example : tests check_995ca5643240_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十九条（节选）　自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_ff1f610a09ca_29 : Rule := ⟨"自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_ff1f610a09ca_29 (e : Evidence) (c : Claim) :
    review check_ff1f610a09ca_29 e c = .supported ↔ supported check_ff1f610a09ca_29 e c :=
  supported_iff check_ff1f610a09ca_29 e c
example : tests check_ff1f610a09ca_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十三条（节选）　保护区内实施林木抚育、补植苗木、植被恢复等非盈利性管护措施，可以优先安排生态用水。
可选组织及规划
-/
def check_587681fe5ce2_13 : Rule := ⟨"保护区内实施林木抚育、补植苗木、植被恢复等非盈利性管护措施，", none, some "优先", .organization, "安排", "生态用水"⟩
theorem rule_587681fe5ce2_13 (e : Evidence) (c : Claim) :
    review check_587681fe5ce2_13 e c = .supported ↔ supported check_587681fe5ce2_13 e c :=
  supported_iff check_587681fe5ce2_13 e c
example : tests check_587681fe5ce2_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
