import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第十条（节选）　市、区人民政府及有关主管部门应当组织开展水系保护宣传教育，
组织开展活动
-/
def check_27ec65d568d8_10 : Rule := ⟨"市、区人民政府及有关主管部门", .organizeConduct, "水系保护宣传教育"⟩
theorem rule_27ec65d568d8_10 (e : Evidence) :
    review check_27ec65d568d8_10 e = .missing ↔ gap check_27ec65d568d8_10 e :=
  gap_iff check_27ec65d568d8_10 e
example : tests check_27ec65d568d8_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第三十二条（节选）　市、区人民政府应当组织公安交通管理部门、水行政主管部门，
组织活动
-/
def check_27ec65d568d8_32 : Rule := ⟨"市、区人民政府", .organize, "公安交通管理部门、水行政主管部门"⟩
theorem rule_27ec65d568d8_32 (e : Evidence) :
    review check_27ec65d568d8_32 e = .missing ↔ gap check_27ec65d568d8_32 e :=
  gap_iff check_27ec65d568d8_32 e
example : tests check_27ec65d568d8_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第三十一条（节选）　市、县（市）、区人民政府和有关部门应当加强公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施建设，
加强工作
-/
def check_f5baf8e9b95c_31 : Rule := ⟨"市、县（市）、区人民政府和有关部门", .strengthen, "公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施建设"⟩
theorem rule_f5baf8e9b95c_31 (e : Evidence) :
    review check_f5baf8e9b95c_31 e = .missing ↔ gap check_f5baf8e9b95c_31 e :=
  gap_iff check_f5baf8e9b95c_31 e
example : tests check_f5baf8e9b95c_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门应当加强机动车和非道路移动机械排气污染防治法律、法规和有关知识的宣传教育工作。
加强工作
-/
def check_52e7d72d2274_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "机动车和非道路移动机械排气污染防治法律、法规和有关知识的宣传教育工作"⟩
theorem rule_52e7d72d2274_12 (e : Evidence) :
    review check_52e7d72d2274_12 e = .missing ↔ gap check_52e7d72d2274_12 e :=
  gap_iff check_52e7d72d2274_12 e
example : tests check_52e7d72d2274_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强技术交易市场等科技成果转化平台建设，
加强工作
-/
def check_feeca2d03bf8_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "技术交易市场等科技成果转化平台建设"⟩
theorem rule_feeca2d03bf8_16 (e : Evidence) :
    review check_feeca2d03bf8_16 e = .missing ↔ gap check_feeca2d03bf8_16 e :=
  gap_iff check_feeca2d03bf8_16 e
example : tests check_feeca2d03bf8_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c
原文节选
第十六条（节选）　市、贾鲁河流域县级人民政府应当加强对新污染物的管控、治理，
加强工作
-/
def check_603d82e533de_16 : Rule := ⟨"市、贾鲁河流域县级人民政府", .strengthen, "对新污染物的管控、治理"⟩
theorem rule_603d82e533de_16 (e : Evidence) :
    review check_603d82e533de_16 e = .missing ↔ gap check_603d82e533de_16 e :=
  gap_iff check_603d82e533de_16 e
example : tests check_603d82e533de_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十一条（节选）　市文化广电和旅游主管部门应当组织钧瓷文化专家评审。
组织活动
-/
def check_947351cf4aa2_11 : Rule := ⟨"市文化广电和旅游主管部门", .organize, "钧瓷文化专家评审"⟩
theorem rule_947351cf4aa2_11 (e : Evidence) :
    review check_947351cf4aa2_11 e = .missing ↔ gap check_947351cf4aa2_11 e :=
  gap_iff check_947351cf4aa2_11 e
example : tests check_947351cf4aa2_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第十六条（节选）　许昌市、禹州市自然资源和规划部门应当加强钧瓷原料资源的有效保护和合理利用，
加强工作
-/
def check_947351cf4aa2_16 : Rule := ⟨"许昌市、禹州市自然资源和规划部门", .strengthen, "钧瓷原料资源的有效保护和合理利用"⟩
theorem rule_947351cf4aa2_16 (e : Evidence) :
    review check_947351cf4aa2_16 e = .missing ↔ gap check_947351cf4aa2_16 e :=
  gap_iff check_947351cf4aa2_16 e
example : tests check_947351cf4aa2_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对集中供热工作的领导，
加强工作
-/
def check_c1de39ad20a4_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对集中供热工作的领导"⟩
theorem rule_c1de39ad20a4_4 (e : Evidence) :
    review check_c1de39ad20a4_4 e = .missing ↔ gap check_c1de39ad20a4_4 e :=
  gap_iff check_c1de39ad20a4_4 e
example : tests check_c1de39ad20a4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第五条（节选）　市人民政府应当加强对餐厨垃圾管理的统一领导和组织协调，
加强工作
-/
def check_00fb21695229_5 : Rule := ⟨"市人民政府", .strengthen, "对餐厨垃圾管理的统一领导和组织协调"⟩
theorem rule_00fb21695229_5 (e : Evidence) :
    review check_00fb21695229_5 e = .missing ↔ gap check_00fb21695229_5 e :=
  gap_iff check_00fb21695229_5 e
example : tests check_00fb21695229_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文节选
第二十条（节选）　市、区人民政府应当组织城市管理、市场监督管理、生态环境、农业农村、公安等有关部门，
组织活动
-/
def check_00fb21695229_20 : Rule := ⟨"市、区人民政府", .organize, "城市管理、市场监督管理、生态环境、农业农村、公安等有关部门"⟩
theorem rule_00fb21695229_20 (e : Evidence) :
    review check_00fb21695229_20 e = .missing ↔ gap check_00fb21695229_20 e :=
  gap_iff check_00fb21695229_20 e
example : tests check_00fb21695229_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
