import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十二条（节选）　自治区人民代表大会举行会议时，代表团或者代表十人以上联名可以书面提出对自治区人民政府及其所属各工作部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案。
可选申请及提议
-/
def check_86c365e18969_52 : Rule := ⟨"自治区人民代表大会举行会议时，代表团或者代表十人以上联名", none, some "书面", .request, "提出", "对自治区人民政府及其所属各工作部门、自治区监察委员会、自治区高级人民法院、自治区人民检察院的质询案"⟩
theorem rule_86c365e18969_52 (e : Evidence) (c : Claim) :
    review check_86c365e18969_52 e c = .supported ↔ supported check_86c365e18969_52 e c :=
  supported_iff check_86c365e18969_52 e c
example : tests check_86c365e18969_52 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十五条（节选）　提出质询案的代表团或者代表对受质询机关的答复不满意的，可以提出重新答复的要求，
可选申请及提议
-/
def check_86c365e18969_55 : Rule := ⟨"提出质询案的代表团或者代表对受质询机关的答复不满意的，", none, none, .request, "提出", "重新答复的要求"⟩
theorem rule_86c365e18969_55 (e : Evidence) (c : Claim) :
    review check_86c365e18969_55 e c = .supported ↔ supported check_86c365e18969_55 e c :=
  supported_iff check_86c365e18969_55 e c
example : tests check_86c365e18969_55 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第五十八条（节选）　调查委员会根据工作需要可以聘请有关专家和人员参加调查工作。
可选委托、授权及邀请
-/
def check_86c365e18969_58 : Rule := ⟨"调查委员会根据工作需要", none, none, .entrust, "聘请", "有关专家和人员参加调查工作"⟩
theorem rule_86c365e18969_58 (e : Evidence) (c : Claim) :
    review check_86c365e18969_58 e c = .supported ↔ supported check_86c365e18969_58 e c :=
  supported_iff check_86c365e18969_58 e c
example : tests check_86c365e18969_58 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十三条（节选）　设区的市人民政府在自治区人民政府的指导下可以确定本行政区域最低生活保障标准。
可选决策程序
-/
def check_719fa6e5c2d3_13 : Rule := ⟨"设区的市人民政府在自治区人民政府的指导下", none, none, .decision, "确定", "本行政区域最低生活保障标准"⟩
theorem rule_719fa6e5c2d3_13 (e : Evidence) (c : Claim) :
    review check_719fa6e5c2d3_13 e c = .supported ↔ supported check_719fa6e5c2d3_13 e c :=
  supported_iff check_719fa6e5c2d3_13 e c
example : tests check_719fa6e5c2d3_13 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十条（节选）　设区的市人民政府在自治区人民政府的指导下可以确定本行政区域特困人员供养标准。
可选决策程序
-/
def check_719fa6e5c2d3_20 : Rule := ⟨"设区的市人民政府在自治区人民政府的指导下", none, none, .decision, "确定", "本行政区域特困人员供养标准"⟩
theorem rule_719fa6e5c2d3_20 (e : Evidence) (c : Claim) :
    review check_719fa6e5c2d3_20 e c = .supported ↔ supported check_719fa6e5c2d3_20 e c :=
  supported_iff check_719fa6e5c2d3_20 e c
example : tests check_719fa6e5c2d3_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
