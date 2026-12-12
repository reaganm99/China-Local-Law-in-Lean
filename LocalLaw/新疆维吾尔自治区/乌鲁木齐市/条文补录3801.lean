import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十一条（节选）　新建道路应当按照管廊专项规划同步建设以干线、支线管廊为主的管廊；
依规办理核对
-/
def check_34e5a026d9a4_11 : Rule := ⟨"新建道路", none, .applyRule, "管廊专项规划",
    "管廊专项规划", [], some "同步建设以干线、支线管廊为主的管廊"⟩
theorem rule_34e5a026d9a4_11 (e : Evidence) :
    review check_34e5a026d9a4_11 e = .unmet ↔ gap check_34e5a026d9a4_11 e :=
  gap_iff check_34e5a026d9a4_11 e
example : tests check_34e5a026d9a4_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三条（节选）　本市行政机关、司法机关及其工作人员，应当遵守本条例。
遵守执行核对
-/
def check_55bb1cc815a9_3 : Rule := ⟨"本市行政机关、司法机关及其工作人员，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_55bb1cc815a9_3 (e : Evidence) :
    review check_55bb1cc815a9_3 e = .unmet ↔ gap check_55bb1cc815a9_3 e :=
  gap_iff check_55bb1cc815a9_3 e
example : tests check_55bb1cc815a9_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十七条（节选）　住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，应当按照国家有关规定交纳专项维修资金。
依规办理核对
-/
def check_5a700e25ed78_47 : Rule := ⟨"住宅物业、住宅小区内的非住宅物业或者与单幢住宅楼结构相连的非住宅物业的业主，", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "交纳专项维修资金"⟩
theorem rule_5a700e25ed78_47 (e : Evidence) :
    review check_5a700e25ed78_47 e = .unmet ↔ gap check_5a700e25ed78_47 e :=
  gap_iff check_5a700e25ed78_47 e
example : tests check_5a700e25ed78_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第二条（节选）　在本市行政区域内从事防雷减灾活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_4dbf274a3075_2 : Rule := ⟨"在本市行政区域内从事防雷减灾活动的组织和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4dbf274a3075_2 (e : Evidence) :
    review check_4dbf274a3075_2 e = .unmet ↔ gap check_4dbf274a3075_2 e :=
  gap_iff check_4dbf274a3075_2 e
example : tests check_4dbf274a3075_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
