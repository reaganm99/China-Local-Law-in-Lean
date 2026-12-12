import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第四条（节选）　古香榧群所在地的村民委员会、香榧行业协会和专业合作社等组织，可以通过制定村规民约、协会章程、采摘规范等方式做好古香榧群保护工作。
可选办理方式
-/
def check_f2245953167f_4 : Rule := ⟨"古香榧群所在地的村民委员会、香榧行业协会和专业合作社等组织，", none, none, .method, "通过", "制定村规民约、协会章程、采摘规范等方式做好古香榧群保护工作"⟩
theorem rule_f2245953167f_4 (e : Evidence) (c : Claim) :
    review check_f2245953167f_4 e c = .supported ↔ supported check_f2245953167f_4 e c :=
  supported_iff check_f2245953167f_4 e c
example : tests check_f2245953167f_4 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1d643f0b43b8_17 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1d643f0b43b8_17 (e : Evidence) (c : Claim) :
    review check_1d643f0b43b8_17 e c = .supported ↔ supported check_1d643f0b43b8_17 e c :=
  supported_iff check_1d643f0b43b8_17 e c
example : tests check_1d643f0b43b8_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1d643f0b43b8_19 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1d643f0b43b8_19 (e : Evidence) (c : Claim) :
    review check_1d643f0b43b8_19 e c = .supported ↔ supported check_1d643f0b43b8_19 e c :=
  supported_iff check_1d643f0b43b8_19 e c
example : tests check_1d643f0b43b8_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_1d643f0b43b8_30 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_1d643f0b43b8_30 (e : Evidence) (c : Claim) :
    review check_1d643f0b43b8_30 e c = .supported ↔ supported check_1d643f0b43b8_30 e c :=
  supported_iff check_1d643f0b43b8_30 e c
example : tests check_1d643f0b43b8_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第四十一条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_1d643f0b43b8_41 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1d643f0b43b8_41 (e : Evidence) (c : Claim) :
    review check_1d643f0b43b8_41 e c = .supported ↔ supported check_1d643f0b43b8_41 e c :=
  supported_iff check_1d643f0b43b8_41 e c
example : tests check_1d643f0b43b8_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三十二条（节选）　对历史建筑、文保单位（点）等保护性建筑或者可能严重影响相邻建筑安全而不能拆除的地上建筑物，村民委员会或者农村集体经济组织可以通过依法收购、调剂等方式予以处置。
可选办理方式
-/
def check_bdb1d17e94fa_32 : Rule := ⟨"对历史建筑、文保单位（点）等保护性建筑或者可能严重影响相邻建筑安全而不能拆除的地上建筑物，村民委员会或者农村集体经济组织", none, none, .method, "通过", "依法收购、调剂等方式予以处置"⟩
theorem rule_bdb1d17e94fa_32 (e : Evidence) (c : Claim) :
    review check_bdb1d17e94fa_32 e c = .supported ↔ supported check_bdb1d17e94fa_32 e c :=
  supported_iff check_bdb1d17e94fa_32 e c
example : tests check_bdb1d17e94fa_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第十九条（节选）　业主大会可以决定给予业主委员会成员适当补贴、聘请业主委员会工作人员。
可选决策程序
-/
def check_c234ef54cf3c_19 : Rule := ⟨"业主大会", none, none, .decision, "决定", "给予业主委员会成员适当补贴、聘请业主委员会工作人员"⟩
theorem rule_c234ef54cf3c_19 (e : Evidence) (c : Claim) :
    review check_c234ef54cf3c_19 e c = .supported ↔ supported check_c234ef54cf3c_19 e c :=
  supported_iff check_c234ef54cf3c_19 e c
example : tests check_c234ef54cf3c_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
