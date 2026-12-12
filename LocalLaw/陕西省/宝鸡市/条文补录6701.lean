import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_b74a5cc24ea3_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_b74a5cc24ea3_4 (e : Evidence) :
    review check_b74a5cc24ea3_4 e = .matched ↔ backed check_b74a5cc24ea3_4 e :=
  matched_iff check_b74a5cc24ea3_4 e
example : tests check_b74a5cc24ea3_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定。
同一记录办理事项核对
-/
def check_b74a5cc24ea3_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限的规定"⟩
theorem rule_b74a5cc24ea3_10 (e : Evidence) :
    review check_b74a5cc24ea3_10 e = .matched ↔ backed check_b74a5cc24ea3_10 e :=
  matched_iff check_b74a5cc24ea3_10 e
example : tests check_b74a5cc24ea3_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_b74a5cc24ea3_30 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_b74a5cc24ea3_30 (e : Evidence) :
    review check_b74a5cc24ea3_30 e = .matched ↔ backed check_b74a5cc24ea3_30 e :=
  matched_iff check_b74a5cc24ea3_30 e
example : tests check_b74a5cc24ea3_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八十二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_b74a5cc24ea3_82 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_b74a5cc24ea3_82 (e : Evidence) :
    review check_b74a5cc24ea3_82 e = .matched ↔ backed check_b74a5cc24ea3_82 e :=
  matched_iff check_b74a5cc24ea3_82 e
example : tests check_b74a5cc24ea3_82 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第三十四条（节选）　环境卫生作业服务，应当遵守环境卫生作业规范，
同一记录办理事项核对
-/
def check_17caea9dfeb5_34 : Rule :=
  ⟨"环境卫生作业服务，应当", false, .actObserve, "环境卫生作业规范"⟩
theorem rule_17caea9dfeb5_34 (e : Evidence) :
    review check_17caea9dfeb5_34 e = .matched ↔ backed check_17caea9dfeb5_34 e :=
  matched_iff check_17caea9dfeb5_34 e
example : tests check_17caea9dfeb5_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第四条（节选）　饮用水水源地保护应当遵循科学规划、保护优先，
同一记录办理事项核对
-/
def check_5fac70c1f092_4 : Rule :=
  ⟨"饮用水水源地保护应当", false, .actFollow, "科学规划、保护优先"⟩
theorem rule_5fac70c1f092_4 (e : Evidence) :
    review check_5fac70c1f092_4 e = .matched ↔ backed check_5fac70c1f092_4 e :=
  matched_iff check_5fac70c1f092_4 e
example : tests check_5fac70c1f092_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
