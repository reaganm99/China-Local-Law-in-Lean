import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第二十条（节选）　划分为一个物业服务区域的分期开发建设项目，先期开发部分符合规定条件的，可以召开首次业主大会会议，
可选议事与提交程序
-/
def check_fce4f4cb8ec2_20 : Rule := ⟨"划分为一个物业服务区域的分期开发建设项目，先期开发部分符合规定条件的，", none, none, .convene, "召开", "首次业主大会会议"⟩
theorem rule_fce4f4cb8ec2_20 (e : Evidence) (c : Claim) :
    review check_fce4f4cb8ec2_20 e c = .supported ↔ supported check_fce4f4cb8ec2_20 e c :=
  supported_iff check_fce4f4cb8ec2_20 e c
example : tests check_fce4f4cb8ec2_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第五十六条（节选）　业主、业主委员会、物业管理委员会、物业服务企业、专业经营单位、建设单位之间在物业管理服务活动中发生争议的，可以要求物业所在地的镇人民政府或者街道办事处调解，
可选申请及提议
-/
def check_fce4f4cb8ec2_56 : Rule := ⟨"业主、业主委员会、物业管理委员会、物业服务企业、专业经营单位、建设单位之间在物业管理服务活动中发生争议的，", none, none, .request, "要求", "物业所在地的镇人民政府或者街道办事处调解"⟩
theorem rule_fce4f4cb8ec2_56 (e : Evidence) (c : Claim) :
    review check_fce4f4cb8ec2_56 e c = .supported ↔ supported check_fce4f4cb8ec2_56 e c :=
  supported_iff check_fce4f4cb8ec2_56 e c
example : tests check_fce4f4cb8ec2_56 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第二十四条（节选）　常务委员会有关的工作委员会对列入常务委员会会议议程的法规案可以进行审查，
可选办理方式
-/
def check_00137d7bc0d4_24 : Rule := ⟨"常务委员会有关的工作委员会对列入常务委员会会议议程的法规案", none, none, .method, "进行", "审查"⟩
theorem rule_00137d7bc0d4_24 (e : Evidence) (c : Claim) :
    review check_00137d7bc0d4_24 e c = .supported ↔ supported check_00137d7bc0d4_24 e c :=
  supported_iff check_00137d7bc0d4_24 e c
example : tests check_00137d7bc0d4_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第四十条（节选）　列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会可以依法要求撤回。
可选申请及提议
-/
def check_00137d7bc0d4_40 : Rule := ⟨"列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会", none, some "依法", .request, "要求", "撤回"⟩
theorem rule_00137d7bc0d4_40 (e : Evidence) (c : Claim) :
    review check_00137d7bc0d4_40 e c = .supported ↔ supported check_00137d7bc0d4_40 e c :=
  supported_iff check_00137d7bc0d4_40 e c
example : tests check_00137d7bc0d4_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第七十条（节选）　市人民代表大会常务委员会法制工作委员会对市地方性法规有关具体问题的询问，可以进行研究予以答复，
可选办理方式
-/
def check_00137d7bc0d4_70 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会对市地方性法规有关具体问题的询问，", none, none, .method, "进行", "研究予以答复"⟩
theorem rule_00137d7bc0d4_70 (e : Evidence) (c : Claim) :
    review check_00137d7bc0d4_70 e c = .supported ↔ supported check_00137d7bc0d4_70 e c :=
  supported_iff check_00137d7bc0d4_70 e c
example : tests check_00137d7bc0d4_70 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第十八条（节选）　对污染大气环境、破坏生态环境等损害社会公共利益的行为，法律规定的机关和社会组织，可以依照法律法规的有关规定提起公益诉讼。
可选申请及提议
-/
def check_b5e6b62656eb_18 : Rule := ⟨"对污染大气环境、破坏生态环境等损害社会公共利益的行为，法律规定的机关和社会组织，", none, some "依照法律法规的有关规定", .request, "提起", "公益诉讼"⟩
theorem rule_b5e6b62656eb_18 (e : Evidence) (c : Claim) :
    review check_b5e6b62656eb_18 e c = .supported ↔ supported check_b5e6b62656eb_18 e c :=
  supported_iff check_b5e6b62656eb_18 e c
example : tests check_b5e6b62656eb_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
