import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第四条（节选）　文明行为促进工作应当遵循党委领导、政府主导、分工负责、公众参与原则，
同一记录办理事项核对
-/
def check_830dcdfbbb1d_4 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府主导、分工负责、公众参与原则"⟩
theorem rule_830dcdfbbb1d_4 (e : Evidence) :
    review check_830dcdfbbb1d_4 e = .matched ↔ backed check_830dcdfbbb1d_4 e :=
  matched_iff check_830dcdfbbb1d_4 e
example : tests check_830dcdfbbb1d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第三十条（节选）　旅游景区景点经营者或者管理者应当完善旅游设备设施,科学、合理设置游览导向、注意事项等标志，
同一记录办理事项核对
-/
def check_830dcdfbbb1d_30 : Rule :=
  ⟨"旅游景区景点经营者或者管理者应当", false, .actImprove, "旅游设备设施,科学、合理设置游览导向、注意事项等标志"⟩
theorem rule_830dcdfbbb1d_30 (e : Evidence) :
    review check_830dcdfbbb1d_30 e = .matched ↔ backed check_830dcdfbbb1d_30 e :=
  matched_iff check_830dcdfbbb1d_30 e
example : tests check_830dcdfbbb1d_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第三十一条（节选）　广播、电视、报刊、网络等媒体应当开展文明行为的宣传和舆论监督工作,倡导文明理念,弘扬良好社会风尚，
同一记录办理事项核对
-/
def check_830dcdfbbb1d_31 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "文明行为的宣传和舆论监督工作,倡导文明理念,弘扬良好社会风尚"⟩
theorem rule_830dcdfbbb1d_31 (e : Evidence) :
    review check_830dcdfbbb1d_31 e = .matched ↔ backed check_830dcdfbbb1d_31 e :=
  matched_iff check_830dcdfbbb1d_31 e
example : tests check_830dcdfbbb1d_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
