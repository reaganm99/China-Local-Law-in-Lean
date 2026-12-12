import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_abaac634bcf3_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_abaac634bcf3_12 (e : Evidence) (c : Claim) :
    review check_abaac634bcf3_12 e c = .supported ↔ supported check_abaac634bcf3_12 e c :=
  supported_iff check_abaac634bcf3_12 e c
example : tests check_abaac634bcf3_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_abaac634bcf3_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_abaac634bcf3_14 (e : Evidence) (c : Claim) :
    review check_abaac634bcf3_14 e c = .supported ↔ supported check_abaac634bcf3_14 e c :=
  supported_iff check_abaac634bcf3_14 e c
example : tests check_abaac634bcf3_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十九条（节选）　危险房屋为房屋所有人或者使用人唯一住房的，房屋所有人或者使用人可以申请保障性住房作为临时过渡住房。
可选申请及提议
-/
def check_c2db54eb4bf2_19 : Rule := ⟨"危险房屋为房屋所有人或者使用人唯一住房的，房屋所有人或者使用人", none, none, .request, "申请", "保障性住房作为临时过渡住房"⟩
theorem rule_c2db54eb4bf2_19 (e : Evidence) (c : Claim) :
    review check_c2db54eb4bf2_19 e c = .supported ↔ supported check_c2db54eb4bf2_19 e c :=
  supported_iff check_c2db54eb4bf2_19 e c
example : tests check_c2db54eb4bf2_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十七条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门可以开展电梯安全网格化监管。
可选组织及规划
-/
def check_6ff06faa899d_27 : Rule := ⟨"市、县（区）人民政府负责特种设备安全监督管理的部门", none, none, .organization, "开展", "电梯安全网格化监管"⟩
theorem rule_6ff06faa899d_27 (e : Evidence) (c : Claim) :
    review check_6ff06faa899d_27 e c = .supported ↔ supported check_6ff06faa899d_27 e c :=
  supported_iff check_6ff06faa899d_27 e c
example : tests check_6ff06faa899d_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
