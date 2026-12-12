import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第四十三条（节选）　市人民代表大会有关的专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_ad4a4313dbf9_43 : Rule :=
  ⟨"市人民代表大会有关的专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_ad4a4313dbf9_43 (e : Evidence) :
    review check_ad4a4313dbf9_43 e = .matched ↔ backed check_ad4a4313dbf9_43 e :=
  matched_iff check_ad4a4313dbf9_43 e
example : tests check_ad4a4313dbf9_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十四条（节选）　市容和环境卫生责任区的责任人应当履行清扫保洁义务，
同一记录办理事项核对
-/
def check_758078a36296_14 : Rule :=
  ⟨"市容和环境卫生责任区的责任人应当", false, .actFulfill, "清扫保洁义务"⟩
theorem rule_758078a36296_14 (e : Evidence) :
    review check_758078a36296_14 e = .matched ↔ backed check_758078a36296_14 e :=
  matched_iff check_758078a36296_14 e
example : tests check_758078a36296_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十四条（节选）　市、县（区）精神文明建设工作机构会同市、县（区）人民政府及其有关部门，可以设立不文明行为曝光平台，
同一记录可选事项核对
-/
def check_ab5c970de08e_24 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构会同市、县（区）人民政府及其有关部门，可以", true, .actCreate, "不文明行为曝光平台"⟩
theorem rule_ab5c970de08e_24 (e : Evidence) :
    review check_ab5c970de08e_24 e = .matched ↔ backed check_ab5c970de08e_24 e :=
  matched_iff check_ab5c970de08e_24 e
example : tests check_ab5c970de08e_24 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十五条（节选）　饮用水水源保护范围边界应当设立警示标志，
同一记录办理事项核对
-/
def check_fad54f77c27e_15 : Rule :=
  ⟨"饮用水水源保护范围边界应当", false, .actCreate, "警示标志"⟩
theorem rule_fad54f77c27e_15 (e : Evidence) :
    review check_fad54f77c27e_15 e = .matched ↔ backed check_fad54f77c27e_15 e :=
  matched_iff check_fad54f77c27e_15 e
example : tests check_fad54f77c27e_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
