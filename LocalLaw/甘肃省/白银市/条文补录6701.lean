import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十九条（节选）　起草单位也可以邀请有关的市人大代表参与法规草案起草工作。
同一记录可选事项核对
-/
def check_e4ca6d605263_19 : Rule :=
  ⟨"起草单位也可以", true, .actInvite, "有关的市人大代表参与法规草案起草工作"⟩
theorem rule_e4ca6d605263_19 (e : Evidence) :
    review check_e4ca6d605263_19 e = .matched ↔ backed check_e4ca6d605263_19 e :=
  matched_iff check_e4ca6d605263_19 e
example : tests check_e4ca6d605263_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十条（节选）　专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_e4ca6d605263_40 : Rule :=
  ⟨"专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_e4ca6d605263_40 (e : Evidence) :
    review check_e4ca6d605263_40 e = .matched ↔ backed check_e4ca6d605263_40 e :=
  matched_iff check_e4ca6d605263_40 e
example : tests check_e4ca6d605263_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
原文节选
第二十一条（节选）　城市管理综合执法部门应当建立健全养犬登记档案，
同一记录办理事项核对
-/
def check_c6cc90aee13c_21 : Rule :=
  ⟨"城市管理综合执法部门应当", false, .actBuildAndImprove, "养犬登记档案"⟩
theorem rule_c6cc90aee13c_21 (e : Evidence) :
    review check_c6cc90aee13c_21 e = .matched ↔ backed check_c6cc90aee13c_21 e :=
  matched_iff check_c6cc90aee13c_21 e
example : tests check_c6cc90aee13c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第三十条（节选）　城市管理综合执法部门与有关行政管理部门应当建立健全信息共享机制，
同一记录办理事项核对
-/
def check_8915c30b0427_30 : Rule :=
  ⟨"城市管理综合执法部门与有关行政管理部门应当", false, .actBuildAndImprove, "信息共享机制"⟩
theorem rule_8915c30b0427_30 (e : Evidence) :
    review check_8915c30b0427_30 e = .matched ↔ backed check_8915c30b0427_30 e :=
  matched_iff check_8915c30b0427_30 e
example : tests check_8915c30b0427_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第四条（节选）　城镇再生水利用应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_fb37517ae2c8_4 : Rule :=
  ⟨"城镇再生水利用应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_fb37517ae2c8_4 (e : Evidence) :
    review check_fb37517ae2c8_4 e = .matched ↔ backed check_fb37517ae2c8_4 e :=
  matched_iff check_fb37517ae2c8_4 e
example : tests check_fb37517ae2c8_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十四条（节选）　经平台督办仍未有效解决的或者承办单位承诺办理但未限时办理的诉求，平台应当提交政府督查机构进行政务督查。
同一记录办理事项核对
-/
def check_6a8630801f77_24 : Rule :=
  ⟨"经平台督办仍未有效解决的或者承办单位承诺办理但未限时办理的诉求，平台应当", false, .actSubmit, "政府督查机构进行政务督查"⟩
theorem rule_6a8630801f77_24 (e : Evidence) :
    review check_6a8630801f77_24 e = .matched ↔ backed check_6a8630801f77_24 e :=
  matched_iff check_6a8630801f77_24 e
example : tests check_6a8630801f77_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十五条（节选）　拍摄单位或者举办者应当制定文物保护预案，
同一记录办理事项核对
-/
def check_375f46d7720c_25 : Rule :=
  ⟨"拍摄单位或者举办者应当", false, .actMake, "文物保护预案"⟩
theorem rule_375f46d7720c_25 (e : Evidence) :
    review check_375f46d7720c_25 e = .matched ↔ backed check_375f46d7720c_25 e :=
  matched_iff check_375f46d7720c_25 e
example : tests check_375f46d7720c_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十七条（节选）　白银市人民政府、景泰县人民政府应当建立城址文物保护项目库，
同一记录办理事项核对
-/
def check_375f46d7720c_27 : Rule :=
  ⟨"白银市人民政府、景泰县人民政府应当", false, .actBuild, "城址文物保护项目库"⟩
theorem rule_375f46d7720c_27 (e : Evidence) :
    review check_375f46d7720c_27 e = .matched ↔ backed check_375f46d7720c_27 e :=
  matched_iff check_375f46d7720c_27 e
example : tests check_375f46d7720c_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
