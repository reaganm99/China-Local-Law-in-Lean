import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十七条（节选）　医务人员应当加强职业道德修养，
加强工作
-/
def check_f20c5e627f87_17 : Rule := ⟨"医务人员", .strengthen, "职业道德修养"⟩
theorem rule_f20c5e627f87_17 (e : Evidence) :
    review check_f20c5e627f87_17 e = .missing ↔ gap check_f20c5e627f87_17 e :=
  gap_iff check_f20c5e627f87_17 e
example : tests check_f20c5e627f87_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十七条（节选）　商务、市场监督管理主管部门应当加强对餐饮行业反食品浪费的管理，
加强工作
-/
def check_b3e9e3a88205_27 : Rule := ⟨"商务、市场监督管理主管部门", .strengthen, "对餐饮行业反食品浪费的管理"⟩
theorem rule_b3e9e3a88205_27 (e : Evidence) :
    review check_b3e9e3a88205_27 e = .missing ↔ gap check_b3e9e3a88205_27 e :=
  gap_iff check_b3e9e3a88205_27 e
example : tests check_b3e9e3a88205_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十八条（节选）　市、县（区）人民政府应当组织建立生活垃圾分类宣传教育基地，
组织活动
-/
def check_b3e9e3a88205_28 : Rule := ⟨"市、县（区）人民政府", .organize, "建立生活垃圾分类宣传教育基地"⟩
theorem rule_b3e9e3a88205_28 (e : Evidence) :
    review check_b3e9e3a88205_28 e = .missing ↔ gap check_b3e9e3a88205_28 e :=
  gap_iff check_b3e9e3a88205_28 e
example : tests check_b3e9e3a88205_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第四十五条（节选）　农业农村、生态环境等主管部门应当加强技术指导和支持。
加强工作
-/
def check_b3e9e3a88205_45 : Rule := ⟨"农业农村、生态环境等主管部门", .strengthen, "技术指导和支持"⟩
theorem rule_b3e9e3a88205_45 (e : Evidence) :
    review check_b3e9e3a88205_45 e = .missing ↔ gap check_b3e9e3a88205_45 e :=
  gap_iff check_b3e9e3a88205_45 e
example : tests check_b3e9e3a88205_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第四条（节选）　市、县（区）人民政府应当加强对耀州窑陶瓷发展促进工作的组织领导，
加强工作
-/
def check_5f837c21fe33_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对耀州窑陶瓷发展促进工作的组织领导"⟩
theorem rule_5f837c21fe33_4 (e : Evidence) :
    review check_5f837c21fe33_4 e = .missing ↔ gap check_5f837c21fe33_4 e :=
  gap_iff check_5f837c21fe33_4 e
example : tests check_5f837c21fe33_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第十一条（节选）　市、县（区）人民政府应当加强对本行政区域内陶瓷矿产资源的勘查和保护，
加强工作
-/
def check_5f837c21fe33_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内陶瓷矿产资源的勘查和保护"⟩
theorem rule_5f837c21fe33_11 (e : Evidence) :
    review check_5f837c21fe33_11 e = .missing ↔ gap check_5f837c21fe33_11 e :=
  gap_iff check_5f837c21fe33_11 e
example : tests check_5f837c21fe33_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第二十条（节选）　相关行业组织应当加强行业自律和诚信建设，
加强工作
-/
def check_5f837c21fe33_20 : Rule := ⟨"相关行业组织", .strengthen, "行业自律和诚信建设"⟩
theorem rule_5f837c21fe33_20 (e : Evidence) :
    review check_5f837c21fe33_20 e = .missing ↔ gap check_5f837c21fe33_20 e :=
  gap_iff check_5f837c21fe33_20 e
example : tests check_5f837c21fe33_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第七条（节选）　市、县（区）人民政府应当加强饮用水水源地环境综合整治。
加强工作
-/
def check_7cbd50ff406f_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "饮用水水源地环境综合整治"⟩
theorem rule_7cbd50ff406f_7 (e : Evidence) :
    review check_7cbd50ff406f_7 e = .missing ↔ gap check_7cbd50ff406f_7 e :=
  gap_iff check_7cbd50ff406f_7 e
example : tests check_7cbd50ff406f_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第十八条（节选）　市、宜君县人民政府及其文物主管部门应当组织开展魏长城历史文化研究和学术交流，
组织开展活动
-/
def check_81a53972a5c9_18 : Rule := ⟨"市、宜君县人民政府及其文物主管部门", .organizeConduct, "魏长城历史文化研究和学术交流"⟩
theorem rule_81a53972a5c9_18 (e : Evidence) :
    review check_81a53972a5c9_18 e = .missing ↔ gap check_81a53972a5c9_18 e :=
  gap_iff check_81a53972a5c9_18 e
example : tests check_81a53972a5c9_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
