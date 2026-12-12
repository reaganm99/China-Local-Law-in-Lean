import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十七条（节选）　修建取水工程及其渠系设施，应当采取防渗漏和节水措施，
同一记录办理事项核对
-/
def check_0c97cf09bbbb_17 : Rule :=
  ⟨"修建取水工程及其渠系设施，应当", false, .actTake, "防渗漏和节水措施"⟩
theorem rule_0c97cf09bbbb_17 (e : Evidence) :
    review check_0c97cf09bbbb_17 e = .matched ↔ backed check_0c97cf09bbbb_17 e :=
  matched_iff check_0c97cf09bbbb_17 e
example : tests check_0c97cf09bbbb_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第二十三条（节选）　拦河蓄水、引水、水力发电等水利水电工程应当设置永久性生态基流泄放设施，
同一记录办理事项核对
-/
def check_0c97cf09bbbb_23 : Rule :=
  ⟨"拦河蓄水、引水、水力发电等水利水电工程应当", false, .actSetUp, "永久性生态基流泄放设施"⟩
theorem rule_0c97cf09bbbb_23 (e : Evidence) :
    review check_0c97cf09bbbb_23 e = .matched ↔ backed check_0c97cf09bbbb_23 e :=
  matched_iff check_0c97cf09bbbb_23 e
example : tests check_0c97cf09bbbb_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第九条（节选）　旅游者进入旅游目的地，应当遵守安全、环保、卫生等有关法律法规和文明旅游公约，
同一记录办理事项核对
-/
def check_4c63a627c2ee_9 : Rule :=
  ⟨"旅游者进入旅游目的地，应当", false, .actObserve, "安全、环保、卫生等有关法律法规和文明旅游公约"⟩
theorem rule_4c63a627c2ee_9 (e : Evidence) :
    review check_4c63a627c2ee_9 e = .matched ↔ backed check_4c63a627c2ee_9 e :=
  matched_iff check_4c63a627c2ee_9 e
example : tests check_4c63a627c2ee_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十八条（节选）　州、县（市）人民政府、大柴旦行委应当完善公共文化服务设施建设，
同一记录办理事项核对
-/
def check_4c63a627c2ee_18 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委应当", false, .actImprove, "公共文化服务设施建设"⟩
theorem rule_4c63a627c2ee_18 (e : Evidence) :
    review check_4c63a627c2ee_18 e = .matched ↔ backed check_4c63a627c2ee_18 e :=
  matched_iff check_4c63a627c2ee_18 e
example : tests check_4c63a627c2ee_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第二十九条（节选）　州、县（市）人民政府、大柴旦行委应当组织文化和旅游、发展和改革、住房和城乡建设、农业农村等部门，
同一记录办理事项核对
-/
def check_4c63a627c2ee_29 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委应当", false, .actOrganize, "文化和旅游、发展和改革、住房和城乡建设、农业农村等部门"⟩
theorem rule_4c63a627c2ee_29 (e : Evidence) :
    review check_4c63a627c2ee_29 e = .matched ↔ backed check_4c63a627c2ee_29 e :=
  matched_iff check_4c63a627c2ee_29 e
example : tests check_4c63a627c2ee_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四十一条（节选）　州、县（市）人民政府、大柴旦行委应当建立文化和旅游行政部门与金融等部门信用信息互联互通、信用评价结果互认机制，
同一记录办理事项核对
-/
def check_4c63a627c2ee_41 : Rule :=
  ⟨"州、县（市）人民政府、大柴旦行委应当", false, .actBuild, "文化和旅游行政部门与金融等部门信用信息互联互通、信用评价结果互认机制"⟩
theorem rule_4c63a627c2ee_41 (e : Evidence) :
    review check_4c63a627c2ee_41 e = .matched ↔ backed check_4c63a627c2ee_41 e :=
  matched_iff check_4c63a627c2ee_41 e
example : tests check_4c63a627c2ee_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
