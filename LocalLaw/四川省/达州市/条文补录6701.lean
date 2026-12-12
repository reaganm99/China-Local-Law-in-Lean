import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十七条（节选）　专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_3ff67212623f_47 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_3ff67212623f_47 (e : Evidence) :
    review check_3ff67212623f_47 e = .matched ↔ backed check_3ff67212623f_47 e :=
  matched_iff check_3ff67212623f_47 e
example : tests check_3ff67212623f_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第十五条（节选）　县级人民政府文物主管部门应当建立巡查、检查制度，
同一记录办理事项核对
-/
def check_0938bb995836_15 : Rule :=
  ⟨"县级人民政府文物主管部门应当", false, .actBuild, "巡查、检查制度"⟩
theorem rule_0938bb995836_15 (e : Evidence) :
    review check_0938bb995836_15 e = .matched ↔ backed check_0938bb995836_15 e :=
  matched_iff check_0938bb995836_15 e
example : tests check_0938bb995836_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十三条（节选）　业主委员会任期届满，未产生新一届业主委员会的，其所保管的有关凭证、档案、印章及其他属于全体业主共有的财物，应当移交街道办事处（乡镇人民政府）指定单位代为保管。
同一记录办理事项核对
-/
def check_098003c0081d_23 : Rule :=
  ⟨"业主委员会任期届满，未产生新一届业主委员会的，其所保管的有关凭证、档案、印章及其他属于全体业主共有的财物，应当", false, .actTransfer, "街道办事处（乡镇人民政府）指定单位代为保管"⟩
theorem rule_098003c0081d_23 (e : Evidence) :
    review check_098003c0081d_23 e = .matched ↔ backed check_098003c0081d_23 e :=
  matched_iff check_098003c0081d_23 e
example : tests check_098003c0081d_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第十二条（节选）　保护范围内应当实施湿地保护修复工程，
同一记录办理事项核对
-/
def check_720f7a871de1_12 : Rule :=
  ⟨"保护范围内应当", false, .actApply, "湿地保护修复工程"⟩
theorem rule_720f7a871de1_12 (e : Evidence) :
    review check_720f7a871de1_12 e = .matched ↔ backed check_720f7a871de1_12 e :=
  matched_iff check_720f7a871de1_12 e
example : tests check_720f7a871de1_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第十八条（节选）　保护范围内的建设项目，应当采取污染防治和水土保持措施。
同一记录办理事项核对
-/
def check_720f7a871de1_18 : Rule :=
  ⟨"保护范围内的建设项目，应当", false, .actTake, "污染防治和水土保持措施"⟩
theorem rule_720f7a871de1_18 (e : Evidence) :
    review check_720f7a871de1_18 e = .matched ↔ backed check_720f7a871de1_18 e :=
  matched_iff check_720f7a871de1_18 e
example : tests check_720f7a871de1_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第十四条（节选）　房屋所有权人、使用人实施装饰装修活动应当遵守有关法律、法规、规章等规定。
同一记录办理事项核对
-/
def check_6ac9d1651f08_14 : Rule :=
  ⟨"房屋所有权人、使用人实施装饰装修活动应当", false, .actObserve, "有关法律、法规、规章等规定"⟩
theorem rule_6ac9d1651f08_14 (e : Evidence) :
    review check_6ac9d1651f08_14 e = .matched ↔ backed check_6ac9d1651f08_14 e :=
  matched_iff check_6ac9d1651f08_14 e
example : tests check_6ac9d1651f08_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
