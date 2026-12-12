import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第十二条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织法规草案起草的有关调研论证活动，
可选组织及规划
-/
def check_344d81a25f43_12 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", none, none, .organization, "组织", "法规草案起草的有关调研论证活动"⟩
theorem rule_344d81a25f43_12 (e : Evidence) (c : Claim) :
    review check_344d81a25f43_12 e c = .supported ↔ supported check_344d81a25f43_12 e c :=
  supported_iff check_344d81a25f43_12 e c
example : tests check_344d81a25f43_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_344d81a25f43_22 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_344d81a25f43_22 (e : Evidence) (c : Claim) :
    review check_344d81a25f43_22 e c = .supported ↔ supported check_344d81a25f43_22 e c :=
  supported_iff check_344d81a25f43_22 e c
example : tests check_344d81a25f43_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_344d81a25f43_24 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_344d81a25f43_24 (e : Evidence) (c : Claim) :
    review check_344d81a25f43_24 e c = .supported ↔ supported check_344d81a25f43_24 e c :=
  supported_iff check_344d81a25f43_24 e c
example : tests check_344d81a25f43_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十七条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_344d81a25f43_47 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_344d81a25f43_47 (e : Evidence) (c : Claim) :
    review check_344d81a25f43_47 e c = .supported ↔ supported check_344d81a25f43_47 e c :=
  supported_iff check_344d81a25f43_47 e c
example : tests check_344d81a25f43_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第二十七条（节选）　民间祭祀日期间，乡（镇）人民政府、街道办事处、物业服务人等可以指定地点并提供焚烧容器，
可选委托、授权及邀请
-/
def check_f6fb202c9c35_27 : Rule := ⟨"民间祭祀日期间，乡（镇）人民政府、街道办事处、物业服务人等", none, none, .entrust, "指定", "地点并提供焚烧容器"⟩
theorem rule_f6fb202c9c35_27 (e : Evidence) (c : Claim) :
    review check_f6fb202c9c35_27 e c = .supported ↔ supported check_f6fb202c9c35_27 e c :=
  supported_iff check_f6fb202c9c35_27 e c
example : tests check_f6fb202c9c35_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二十二条（节选）　专用停车场由所属产权人负责经营管理，产权人可以委托专业停车场管理单位进行经营管理。
可选委托、授权及邀请
-/
def check_0eab1c420efe_22 : Rule := ⟨"专用停车场由所属产权人负责经营管理，产权人", none, none, .entrust, "委托", "专业停车场管理单位进行经营管理"⟩
theorem rule_0eab1c420efe_22 (e : Evidence) (c : Claim) :
    review check_0eab1c420efe_22 e c = .supported ↔ supported check_0eab1c420efe_22 e c :=
  supported_iff check_0eab1c420efe_22 e c
example : tests check_0eab1c420efe_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
