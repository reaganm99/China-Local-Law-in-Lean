import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十八条（节选）　市、县（市、区）人民政府可以通过政府购买服务、给予经费补助等方式支持经营性健身机构加入百姓健身房服务网络，
可选办理方式
-/
def check_3a8e44e9d056_28 : Rule := ⟨"市、县（市、区）人民政府", none, none, .method, "通过", "政府购买服务、给予经费补助等方式支持经营性健身机构加入百姓健身房服务网络"⟩
theorem rule_3a8e44e9d056_28 (e : Evidence) (c : Claim) :
    review check_3a8e44e9d056_28 e c = .supported ↔ supported check_3a8e44e9d056_28 e c :=
  supported_iff check_3a8e44e9d056_28 e c
example : tests check_3a8e44e9d056_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e2036c93dbaf_19 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e2036c93dbaf_19 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_19 e c = .supported ↔ supported check_e2036c93dbaf_19 e c :=
  supported_iff check_e2036c93dbaf_19 e c
example : tests check_e2036c93dbaf_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e2036c93dbaf_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e2036c93dbaf_21 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_21 e c = .supported ↔ supported check_e2036c93dbaf_21 e c :=
  supported_iff check_e2036c93dbaf_21 e c
example : tests check_e2036c93dbaf_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_e2036c93dbaf_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_e2036c93dbaf_31 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_31 e c = .supported ↔ supported check_e2036c93dbaf_31 e c :=
  supported_iff check_e2036c93dbaf_31 e c
example : tests check_e2036c93dbaf_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_e2036c93dbaf_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e2036c93dbaf_42 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_42 e c = .supported ↔ supported check_e2036c93dbaf_42 e c :=
  supported_iff check_e2036c93dbaf_42 e c
example : tests check_e2036c93dbaf_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文节选
第五十四条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，可以提出地方性法规解释要求。
可选申请及提议
-/
def check_e2036c93dbaf_54 : Rule := ⟨"市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会，", none, none, .request, "提出", "地方性法规解释要求"⟩
theorem rule_e2036c93dbaf_54 (e : Evidence) (c : Claim) :
    review check_e2036c93dbaf_54 e c = .supported ↔ supported check_e2036c93dbaf_54 e c :=
  supported_iff check_e2036c93dbaf_54 e c
example : tests check_e2036c93dbaf_54 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第十六条（节选）　公共建筑、工业建筑、居住建筑以及其他建筑物、构筑物可以根据适宜性原则，实施屋顶绿化、垂直绿化等多种形式的立体绿化。
可选办理方式
-/
def check_ef31bf28e3d3_16 : Rule := ⟨"公共建筑、工业建筑、居住建筑以及其他建筑物、构筑物", none, some "根据适宜性原则", .method, "实施", "屋顶绿化、垂直绿化等多种形式的立体绿化"⟩
theorem rule_ef31bf28e3d3_16 (e : Evidence) (c : Claim) :
    review check_ef31bf28e3d3_16 e c = .supported ↔ supported check_ef31bf28e3d3_16 e c :=
  supported_iff check_ef31bf28e3d3_16 e c
example : tests check_ef31bf28e3d3_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第三十一条（节选）　民营企业承担利用财政性资金设立的科技计划项目，原始记录等材料能够证明其已履行勤勉尽责义务仍不能完成项目的，经项目主管部门论证同意，可以给予项目结题且不影响其再次申请。
可选办理方式
-/
def check_d245458ab8c0_31 : Rule := ⟨"民营企业承担利用财政性资金设立的科技计划项目，原始记录等材料能够证明其已履行勤勉尽责义务仍不能完成项目的，经项目主管部门论证同意，", some "经项目主管部门论证同意", none, .method, "给予", "项目结题且不影响其再次申请"⟩
theorem rule_d245458ab8c0_31 (e : Evidence) (c : Claim) :
    review check_d245458ab8c0_31 e c = .supported ↔ supported check_d245458ab8c0_31 e c :=
  supported_iff check_d245458ab8c0_31 e c
example : tests check_d245458ab8c0_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第二十条（节选）　对获得国家、省艺术基金资助的永嘉昆曲项目和获得国家级奖项、国际性奖项的永嘉昆曲剧目，市、县（市、区）人民政府可以给予补助、奖励等配套支持。
可选办理方式
-/
def check_322ca1b35b72_20 : Rule := ⟨"对获得国家、省艺术基金资助的永嘉昆曲项目和获得国家级奖项、国际性奖项的永嘉昆曲剧目，市、县（市、区）人民政府", none, none, .method, "给予", "补助、奖励等配套支持"⟩
theorem rule_322ca1b35b72_20 (e : Evidence) (c : Claim) :
    review check_322ca1b35b72_20 e c = .supported ↔ supported check_322ca1b35b72_20 e c :=
  supported_iff check_322ca1b35b72_20 e c
example : tests check_322ca1b35b72_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第十三条（节选）　业主共同决定事项可以采取纸质投票、电子投票等方式进行表决。
可选办理方式
-/
def check_a02c5e47175c_13 : Rule := ⟨"业主共同决定事项", none, none, .method, "采取", "纸质投票、电子投票等方式进行表决"⟩
theorem rule_a02c5e47175c_13 (e : Evidence) (c : Claim) :
    review check_a02c5e47175c_13 e c = .supported ↔ supported check_a02c5e47175c_13 e c :=
  supported_iff check_a02c5e47175c_13 e c
example : tests check_a02c5e47175c_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第三十五条（节选）　有条件的物业管理区域，业主大会可以决定给予业主委员会成员一定的津贴，
可选决策程序
-/
def check_a02c5e47175c_35 : Rule := ⟨"有条件的物业管理区域，业主大会", none, none, .decision, "决定", "给予业主委员会成员一定的津贴"⟩
theorem rule_a02c5e47175c_35 (e : Evidence) (c : Claim) :
    review check_a02c5e47175c_35 e c = .supported ↔ supported check_a02c5e47175c_35 e c :=
  supported_iff check_a02c5e47175c_35 e c
example : tests check_a02c5e47175c_35 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
