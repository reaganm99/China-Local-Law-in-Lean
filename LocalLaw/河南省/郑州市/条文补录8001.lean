import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第九条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_c00845561029_9 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_c00845561029_9 (e : Evidence) :
    review check_c00845561029_9 e = branch check_c00845561029_9 ↔ matched check_c00845561029_9 e :=
  branch_iff check_c00845561029_9 e
example : tests check_c00845561029_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十九条（节选）　全民所有制单位之间的房产实行有偿转让，国家另有规定的除外。
另有规定例外核对
-/
def check_412aa4014a8c_29 : Rule :=
  ⟨"全民所有制单位之间的房产实行有偿转让，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_412aa4014a8c_29 (e : Evidence) :
    review check_412aa4014a8c_29 e = branch check_412aa4014a8c_29 ↔ matched check_412aa4014a8c_29 e :=
  branch_iff check_412aa4014a8c_29 e
example : tests check_412aa4014a8c_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第二十二条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_b447e5185fd3_22 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、法规已有法律责任规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_b447e5185fd3_22 (e : Evidence) :
    review check_b447e5185fd3_22 e = branch check_b447e5185fd3_22 ↔ matched check_b447e5185fd3_22 e :=
  branch_iff check_b447e5185fd3_22 e
example : tests check_b447e5185fd3_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十四条（节选）　租赁土地承包经营权营造的生态林，其林木所有权归承租人所有，合同另有约定的除外。
另有约定例外核对
-/
def check_ffd240a1b87f_14 : Rule :=
  ⟨"租赁土地承包经营权营造的生态林，其林木所有权归承租人所有，", "合同另有约定", "的除外", .agreement, [], false⟩
theorem rule_ffd240a1b87f_14 (e : Evidence) :
    review check_ffd240a1b87f_14 e = branch check_ffd240a1b87f_14 ↔ matched check_ffd240a1b87f_14 e :=
  branch_iff check_ffd240a1b87f_14 e
example : tests check_ffd240a1b87f_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三十八条（节选）　但本条例另有规定的除外。
另有规定例外核对
-/
def check_3a24525bf72e_38 : Rule :=
  ⟨"但", "本条例另有规定", "的除外", .current, [], false⟩
theorem rule_3a24525bf72e_38 (e : Evidence) :
    review check_3a24525bf72e_38 e = branch check_3a24525bf72e_38 ↔ matched check_3a24525bf72e_38 e :=
  branch_iff check_3a24525bf72e_38 e
example : tests check_3a24525bf72e_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

end LocalLaw.Supplement
