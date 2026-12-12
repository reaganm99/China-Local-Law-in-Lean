import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二十七条（节选）　扬州古城内的基础设施的建设以及文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑的修缮、迁移和重建，应当依照有关法律规定执行。
依规办理核对
-/
def check_234192e19514_27 : Rule := ⟨"扬州古城内的基础设施的建设以及文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑的修缮、迁移和重建，", none, .applyRule, "有关法律",
    "有关法律", [], some "规定执行"⟩
theorem rule_234192e19514_27 (e : Evidence) :
    review check_234192e19514_27 e = .unmet ↔ gap check_234192e19514_27 e :=
  gap_iff check_234192e19514_27 e
example : tests check_234192e19514_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第四十一条（节选）　公园内的活动应当遵守噪声污染防治的有关规定。
遵守执行核对
-/
def check_8f2a63b7cb35_41 : Rule := ⟨"公园内的活动", none, .observe, "噪声污染防治的有关规定",
    "噪声污染防治的有关规定", [], none⟩
theorem rule_8f2a63b7cb35_41 (e : Evidence) :
    review check_8f2a63b7cb35_41 e = .unmet ↔ gap check_8f2a63b7cb35_41 e :=
  gap_iff check_8f2a63b7cb35_41 e
example : tests check_8f2a63b7cb35_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十六条（节选）　扬州古城内文物保护单位应当按照消防技术规范设置室内消火栓系统；
依规办理核对
-/
def check_7479e7864e22_26 : Rule := ⟨"扬州古城内文物保护单位", none, .applyRule, "消防技术规范",
    "消防技术规范", [], some "设置室内消火栓系统"⟩
theorem rule_7479e7864e22_26 (e : Evidence) :
    review check_7479e7864e22_26 e = .unmet ↔ gap check_7479e7864e22_26 e :=
  gap_iff check_7479e7864e22_26 e
example : tests check_7479e7864e22_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十九条（节选）　向环境排放经过处理的畜禽养殖废弃物，应当符合国家和地方规定的污染物排放标准和总量控制指标。
符合要求核对
-/
def check_71acaa7a4db3_19 : Rule := ⟨"向环境排放经过处理的畜禽养殖废弃物，", none, .matchRule, "国家和地方规定的污染物排放标准和总量控制指标",
    "国家和地方规定的污染物排放标准和总量控制指标", [], none⟩
theorem rule_71acaa7a4db3_19 (e : Evidence) :
    review check_71acaa7a4db3_19 e = .unmet ↔ gap check_71acaa7a4db3_19 e :=
  gap_iff check_71acaa7a4db3_19 e
example : tests check_71acaa7a4db3_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
