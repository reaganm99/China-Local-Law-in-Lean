import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第三十四条（节选）　温度不达标天数自用户申请测温之日起至供热企业复（回）测供热温度达标之日止，供热企业应当按照下列标准进行退费：（一）用户室内温度高于或者等于十六摄氏度、低于十八摄氏度的，退还不合格天数收费额的30%。（二）用户室内温度高于或者等于十四摄氏度、低于十六摄氏度的，退还不合格天数收费额的50%。（三）用户室内温度低于十四摄氏度的，退还不合格天数收费额的100%。
按项核对办理要求
-/
def check_baf467034e26_34 : Rule :=
  ⟨"温度不达标天数自用户申请测温之日起至供热企业复（回）测供热温度达标之日止，供热企业应当按照下列标准进行退费：", .duty, ["用户室内温度高于或者等于十六摄氏度、低于十八摄氏度的，退还不合格天数收费额的30%", "用户室内温度高于或者等于十四摄氏度、低于十六摄氏度的，退还不合格天数收费额的50%", "用户室内温度低于十四摄氏度的，退还不合格天数收费额的100%"]⟩
theorem rule_baf467034e26_34 (i : Nat) (e : Evidence) :
    review check_baf467034e26_34 i e = positive check_baf467034e26_34.mode ↔
    e.scope check_baf467034e26_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baf467034e26_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_baf467034e26_34 i e
example : tests check_baf467034e26_34 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第九条（节选）　本市的地方性法规可以就下列事项作出规定：（一）为执行法律、行政法规和山东省地方性法规的规定，需要根据本市的实际情况作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对可选方式
-/
def check_deea71102baa_9 : Rule :=
  ⟨"本市的地方性法规可以就下列事项作出规定：", .option, ["为执行法律、行政法规和山东省地方性法规的规定，需要根据本市的实际情况作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_deea71102baa_9 (i : Nat) (e : Evidence) :
    review check_deea71102baa_9 i e = positive check_deea71102baa_9.mode ↔
    e.scope check_deea71102baa_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_deea71102baa_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_deea71102baa_9 i e
example : tests check_deea71102baa_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十四条（节选）　大汶口文化遗址名录中的遗址保护范围和建设控制地带，按照下列规定执行：（一）核定公布为省级以上文物保护单位的遗址，按照省人民政府划定并公布的区域执行；（二）核定公布为市级和县级文物保护单位的遗址，分别按照市和县（市、区）人民政府划定并公布的区域执行。
按项核对办理规定
-/
def check_99aad82d84eb_14 : Rule :=
  ⟨"大汶口文化遗址名录中的遗址保护范围和建设控制地带，按照下列规定执行：", .standard, ["核定公布为省级以上文物保护单位的遗址，按照省人民政府划定并公布的区域执行", "核定公布为市级和县级文物保护单位的遗址，分别按照市和县（市、区）人民政府划定并公布的区域执行"]⟩
theorem rule_99aad82d84eb_14 (i : Nat) (e : Evidence) :
    review check_99aad82d84eb_14 i e = positive check_99aad82d84eb_14.mode ↔
    e.scope check_99aad82d84eb_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99aad82d84eb_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99aad82d84eb_14 i e
example : tests check_99aad82d84eb_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第八条（节选）　单位和个人应当自觉践行下列文明行为：（一）热爱祖国，建设泰安；（二）诚信守法，崇德向善；（三）爱岗敬业，真诚奉献；（四）邻里和睦，平等友善；（五）尊老爱幼，勤劳节俭；（六）移风易俗，新事新办；（七）保护环境，关爱自然；（八）美好家园，共享共建。
按项核对办理要求
-/
def check_b547e52de0d2_8 : Rule :=
  ⟨"单位和个人应当自觉践行下列文明行为：", .duty, ["热爱祖国，建设泰安", "诚信守法，崇德向善", "爱岗敬业，真诚奉献", "邻里和睦，平等友善", "尊老爱幼，勤劳节俭", "移风易俗，新事新办", "保护环境，关爱自然", "美好家园，共享共建"]⟩
theorem rule_b547e52de0d2_8 (i : Nat) (e : Evidence) :
    review check_b547e52de0d2_8 i e = positive check_b547e52de0d2_8.mode ↔
    e.scope check_b547e52de0d2_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b547e52de0d2_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b547e52de0d2_8 i e
example : tests check_b547e52de0d2_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第十三条（节选）　文明旅游，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）不得攀爬、刻划、涂抹景区建（构）筑物、文物古迹、公共设施、树木等，不得损坏旅游设施；（三）服从景区（点）引导、管理，安全有序游览。
按项核对办理规定
-/
def check_b547e52de0d2_13 : Rule :=
  ⟨"文明旅游，自觉遵守下列规定：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰", "不得攀爬、刻划、涂抹景区建（构）筑物、文物古迹、公共设施、树木等，不得损坏旅游设施", "服从景区（点）引导、管理，安全有序游览"]⟩
theorem rule_b547e52de0d2_13 (i : Nat) (e : Evidence) :
    review check_b547e52de0d2_13 i e = positive check_b547e52de0d2_13.mode ↔
    e.scope check_b547e52de0d2_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b547e52de0d2_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b547e52de0d2_13 i e
example : tests check_b547e52de0d2_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
