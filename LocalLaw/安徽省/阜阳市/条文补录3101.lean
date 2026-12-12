import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e41234da860d_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e41234da860d_12 (e : Evidence) (c : Claim) :
    review check_e41234da860d_12 e c = .supported ↔ supported check_e41234da860d_12 e c :=
  supported_iff check_e41234da860d_12 e c
example : tests check_e41234da860d_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第二十七条（节选）　县（市、区）人民政府可以组建农村生活垃圾管理队伍，
可选组织及规划
-/
def check_3e9bab3be2d2_27 : Rule := ⟨"县（市、区）人民政府", none, none, .organization, "组建", "农村生活垃圾管理队伍"⟩
theorem rule_3e9bab3be2d2_27 (e : Evidence) (c : Claim) :
    review check_3e9bab3be2d2_27 e c = .supported ↔ supported check_3e9bab3be2d2_27 e c :=
  supported_iff check_3e9bab3be2d2_27 e c
example : tests check_3e9bab3be2d2_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第十五条（节选）　有条件的县（市、区）可以开展区域联网供水。
可选组织及规划
-/
def check_52420e97313a_15 : Rule := ⟨"有条件的县（市、区）", none, none, .organization, "开展", "区域联网供水"⟩
theorem rule_52420e97313a_15 (e : Evidence) (c : Claim) :
    review check_52420e97313a_15 e c = .supported ↔ supported check_52420e97313a_15 e c :=
  supported_iff check_52420e97313a_15 e c
example : tests check_52420e97313a_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
