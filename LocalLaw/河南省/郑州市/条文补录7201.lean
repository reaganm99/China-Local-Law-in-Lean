import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十八条（节选）　市人民代表大会常务委员会与市人民政府建立立法沟通协调机制。
制度建设动作核对
-/
def check_c00845561029_58 : Rule :=
  ⟨"市人民代表大会常务委员会与市人民政府", .stated, "", .establish, none, "立法沟通协调机制"⟩
theorem rule_c00845561029_58 (e : Evidence) :
    review check_c00845561029_58 e = .matched ↔ confirmed check_c00845561029_58 e :=
  matched_iff check_c00845561029_58 e
example : tests check_c00845561029_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第六条（节选）　公有房屋实行房产管理部门直管和产权单位自管相结合的管理制度。
制度运行与推行核对
-/
def check_412aa4014a8c_6 : Rule :=
  ⟨"公有房屋", .stated, "", .operate, none, "房产管理部门直管和产权单位自管相结合的管理制度"⟩
theorem rule_412aa4014a8c_6 (e : Evidence) :
    review check_412aa4014a8c_6 e = .matched ↔ confirmed check_412aa4014a8c_6 e :=
  matched_iff check_412aa4014a8c_6 e
example : tests check_412aa4014a8c_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十六条（节选）　大气污染物排放实行浓度控制和重点大气污染物排放总量控制相结合的管理制度。
制度运行与推行核对
-/
def check_9879d3c21ec6_16 : Rule :=
  ⟨"大气污染物排放", .stated, "", .operate, none, "浓度控制和重点大气污染物排放总量控制相结合的管理制度"⟩
theorem rule_9879d3c21ec6_16 (e : Evidence) :
    review check_9879d3c21ec6_16 e = .matched ↔ confirmed check_9879d3c21ec6_16 e :=
  matched_iff check_9879d3c21ec6_16 e
example : tests check_9879d3c21ec6_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第十八条（节选）　对排污单位依法实行排污许可制度。
制度运行与推行核对
-/
def check_9879d3c21ec6_18 : Rule :=
  ⟨"对排污单位", .stated, "依法", .operate, none, "排污许可制度"⟩
theorem rule_9879d3c21ec6_18 (e : Evidence) :
    review check_9879d3c21ec6_18 e = .matched ↔ confirmed check_9879d3c21ec6_18 e :=
  matched_iff check_9879d3c21ec6_18 e
example : tests check_9879d3c21ec6_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第二十五条（节选）　市、县（市）、区人民政府与同级地方工会建立联席会议制度，
制度建设动作核对
-/
def check_f4fa7755f77a_25 : Rule :=
  ⟨"市、县（市）、区人民政府与同级地方工会", .stated, "", .establish, none, "联席会议制度"⟩
theorem rule_f4fa7755f77a_25 (e : Evidence) :
    review check_f4fa7755f77a_25 e = .matched ↔ confirmed check_f4fa7755f77a_25 e :=
  matched_iff check_f4fa7755f77a_25 e
example : tests check_f4fa7755f77a_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第十八条（节选）　建设工程应当实行施工现场标准化管理，
制度运行与推行核对
-/
def check_3cff60a6dfe5_18 : Rule :=
  ⟨"建设工程", .duty, "", .operate, none, "施工现场标准化管理"⟩
theorem rule_3cff60a6dfe5_18 (e : Evidence) :
    review check_3cff60a6dfe5_18 e = .matched ↔ confirmed check_3cff60a6dfe5_18 e :=
  matched_iff check_3cff60a6dfe5_18 e
example : tests check_3cff60a6dfe5_18 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第七条（节选）　涉案物品价格鉴证工作实行市、县（市、区）分级管理。
制度运行与推行核对
-/
def check_0db41c3d6b38_7 : Rule :=
  ⟨"涉案物品价格鉴证工作", .stated, "", .operate, none, "市、县（市、区）分级管理"⟩
theorem rule_0db41c3d6b38_7 (e : Evidence) :
    review check_0db41c3d6b38_7 e = .matched ↔ confirmed check_0db41c3d6b38_7 e :=
  matched_iff check_0db41c3d6b38_7 e
example : tests check_0db41c3d6b38_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十八条（节选）　市住房保障和房地产管理部门建立物业服务信用管理制度，
制度建设动作核对
-/
def check_b41c2e8766ba_58 : Rule :=
  ⟨"市住房保障和房地产管理部门", .stated, "", .establish, none, "物业服务信用管理制度"⟩
theorem rule_b41c2e8766ba_58 (e : Evidence) :
    review check_b41c2e8766ba_58 e = .matched ↔ confirmed check_b41c2e8766ba_58 e :=
  matched_iff check_b41c2e8766ba_58 e
example : tests check_b41c2e8766ba_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第五条（节选）　预防职务犯罪工作实行领导责任制。
制度运行与推行核对
-/
def check_16219c7d61df_5 : Rule :=
  ⟨"预防职务犯罪工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_16219c7d61df_5 (e : Evidence) :
    review check_16219c7d61df_5 e = .matched ↔ confirmed check_16219c7d61df_5 e :=
  matched_iff check_16219c7d61df_5 e
example : tests check_16219c7d61df_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
