import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十条（节选）　市、县两级人民政府应当组织城市绿化、自然资源、住房和城乡建设等主管部门共同编制城市绿地系统规划，
组织活动
-/
def check_27b322dc3cb1_10 : Rule := ⟨"市、县两级人民政府", .organize, "城市绿化、自然资源、住房和城乡建设等主管部门共同编制城市绿地系统规划"⟩
theorem rule_27b322dc3cb1_10 (e : Evidence) :
    review check_27b322dc3cb1_10 e = .missing ↔ gap check_27b322dc3cb1_10 e :=
  gap_iff check_27b322dc3cb1_10 e
example : tests check_27b322dc3cb1_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第十五条（节选）　市、县两级人民政府应当组织城市绿化主管部门和其他有关部门加强对城市规划区内开辟为公园的重要山体、湿地、植物园等各类公园绿地的管理和保护。
组织活动
-/
def check_27b322dc3cb1_15 : Rule := ⟨"市、县两级人民政府", .organize, "城市绿化主管部门和其他有关部门加强对城市规划区内开辟为公园的重要山体、湿地、植物园等各类公园绿地的管理和保护"⟩
theorem rule_27b322dc3cb1_15 (e : Evidence) :
    review check_27b322dc3cb1_15 e = .missing ↔ gap check_27b322dc3cb1_15 e :=
  gap_iff check_27b322dc3cb1_15 e
example : tests check_27b322dc3cb1_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第五条（节选）　市、县（市、区）财政部门、林业主管部门和审计机关应当加强对林长制工作经费使用的监督。
加强工作
-/
def check_76674ea6bbe2_5 : Rule := ⟨"市、县（市、区）财政部门、林业主管部门和审计机关", .strengthen, "对林长制工作经费使用的监督"⟩
theorem rule_76674ea6bbe2_5 (e : Evidence) :
    review check_76674ea6bbe2_5 e = .missing ↔ gap check_76674ea6bbe2_5 e :=
  gap_iff check_76674ea6bbe2_5 e
example : tests check_76674ea6bbe2_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织负有扬尘污染防治监督管理职责的生态环境、城市管理、住房和城乡建设等部门以及所在地乡镇人民政府、街道办事处，
组织活动
-/
def check_87d2ab12bcb9_32 : Rule := ⟨"市、县（市、区）人民政府", .organize, "负有扬尘污染防治监督管理职责的生态环境、城市管理、住房和城乡建设等部门以及所在地乡镇人民政府、街道办事处"⟩
theorem rule_87d2ab12bcb9_32 (e : Evidence) :
    review check_87d2ab12bcb9_32 e = .missing ↔ gap check_87d2ab12bcb9_32 e :=
  gap_iff check_87d2ab12bcb9_32 e
example : tests check_87d2ab12bcb9_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十三条（节选）　市、县（区）人民政府应当组织对汀江流域已经建成的水电站进行综合论证和分类整改，
组织活动
-/
def check_e2176cbef33e_13 : Rule := ⟨"市、县（区）人民政府", .organize, "对汀江流域已经建成的水电站进行综合论证和分类整改"⟩
theorem rule_e2176cbef33e_13 (e : Evidence) :
    review check_e2176cbef33e_13 e = .missing ↔ gap check_e2176cbef33e_13 e :=
  gap_iff check_e2176cbef33e_13 e
example : tests check_e2176cbef33e_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十五条（节选）　市、县（区）人民政府应当加强矿产资源保护工作，
加强工作
-/
def check_e2176cbef33e_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "矿产资源保护工作"⟩
theorem rule_e2176cbef33e_15 (e : Evidence) :
    review check_e2176cbef33e_15 e = .missing ↔ gap check_e2176cbef33e_15 e :=
  gap_iff check_e2176cbef33e_15 e
example : tests check_e2176cbef33e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第十七条（节选）　市、县（区）人民政府应当加强汀江流域历史文化名城名镇名村、历史文化街区、文物、历史建筑、传统风貌建筑、传统村落和古河道、古堤防、古码头、古桥、古渡、古灌溉工程等水文化遗产以及农耕文化遗产、地名文化遗产等的保护。
加强工作
-/
def check_e2176cbef33e_17 : Rule := ⟨"市、县（区）人民政府", .strengthen, "汀江流域历史文化名城名镇名村、历史文化街区、文物、历史建筑、传统风貌建筑、传统村落和古河道、古堤防、古码头、古桥、古渡、古灌溉工程等水文化遗产以及农耕文化遗产、地名文化遗产等的保护"⟩
theorem rule_e2176cbef33e_17 (e : Evidence) :
    review check_e2176cbef33e_17 e = .missing ↔ gap check_e2176cbef33e_17 e :=
  gap_iff check_e2176cbef33e_17 e
example : tests check_e2176cbef33e_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十一条（节选）　市人民政府应当组织相关部门加强汀江流域排污口的审查和管理，
组织活动
-/
def check_e2176cbef33e_21 : Rule := ⟨"市人民政府", .organize, "相关部门加强汀江流域排污口的审查和管理"⟩
theorem rule_e2176cbef33e_21 (e : Evidence) :
    review check_e2176cbef33e_21 e = .missing ↔ gap check_e2176cbef33e_21 e :=
  gap_iff check_e2176cbef33e_21 e
example : tests check_e2176cbef33e_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十二条（节选）　县（区）人民政府应当组织开展本行政区域内汀江流域水面漂浮物、水生植物清理和清淤疏浚工作；
组织开展活动
-/
def check_e2176cbef33e_32 : Rule := ⟨"县（区）人民政府", .organizeConduct, "本行政区域内汀江流域水面漂浮物、水生植物清理和清淤疏浚工作"⟩
theorem rule_e2176cbef33e_32 (e : Evidence) :
    review check_e2176cbef33e_32 e = .missing ↔ gap check_e2176cbef33e_32 e :=
  gap_iff check_e2176cbef33e_32 e
example : tests check_e2176cbef33e_32 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十五条（节选）　市、县（区）人民政府应当加强汀江流域重要河道湿地建设，
加强工作
-/
def check_e2176cbef33e_35 : Rule := ⟨"市、县（区）人民政府", .strengthen, "汀江流域重要河道湿地建设"⟩
theorem rule_e2176cbef33e_35 (e : Evidence) :
    review check_e2176cbef33e_35 e = .missing ↔ gap check_e2176cbef33e_35 e :=
  gap_iff check_e2176cbef33e_35 e
example : tests check_e2176cbef33e_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十条（节选）　市、县两级人民政府及其有关部门应当加强红色文化遗存保护的宣传教育，
加强工作
-/
def check_099bab24fe28_10 : Rule := ⟨"市、县两级人民政府及其有关部门", .strengthen, "红色文化遗存保护的宣传教育"⟩
theorem rule_099bab24fe28_10 (e : Evidence) :
    review check_099bab24fe28_10 e = .missing ↔ gap check_099bab24fe28_10 e :=
  gap_iff check_099bab24fe28_10 e
example : tests check_099bab24fe28_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十五条（节选）　市、县人民代表大会常务委员会应当加强对水土流失区生态文明建设的监督，
加强工作
-/
def check_02ca895d971c_35 : Rule := ⟨"市、县人民代表大会常务委员会", .strengthen, "对水土流失区生态文明建设的监督"⟩
theorem rule_02ca895d971c_35 (e : Evidence) :
    review check_02ca895d971c_35 e = .missing ↔ gap check_02ca895d971c_35 e :=
  gap_iff check_02ca895d971c_35 e
example : tests check_02ca895d971c_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十六条（节选）　市、县人民政府应当加强对所属部门和下级人民政府开展水土流失区生态文明建设工作的监督检查，
加强工作
-/
def check_02ca895d971c_36 : Rule := ⟨"市、县人民政府", .strengthen, "对所属部门和下级人民政府开展水土流失区生态文明建设工作的监督检查"⟩
theorem rule_02ca895d971c_36 (e : Evidence) :
    review check_02ca895d971c_36 e = .missing ↔ gap check_02ca895d971c_36 e :=
  gap_iff check_02ca895d971c_36 e
example : tests check_02ca895d971c_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十七条（节选）　住房和城乡建设、农业农村、生态环境等主管部门应当加强饮用水水源地城乡环境综合整治，
加强工作
-/
def check_c2062644816b_27 : Rule := ⟨"住房和城乡建设、农业农村、生态环境等主管部门", .strengthen, "饮用水水源地城乡环境综合整治"⟩
theorem rule_c2062644816b_27 (e : Evidence) :
    review check_c2062644816b_27 e = .missing ↔ gap check_c2062644816b_27 e :=
  gap_iff check_c2062644816b_27 e
example : tests check_c2062644816b_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十条（节选）　市、县（市、区）人民政府应当组织生态环境、水行政、自然资源、林业、农业农村、住房和城乡建设、卫生健康等部门以及所在地乡镇人民政府、水源保护管理机构和供水单位，
组织活动
-/
def check_c2062644816b_30 : Rule := ⟨"市、县（市、区）人民政府", .organize, "生态环境、水行政、自然资源、林业、农业农村、住房和城乡建设、卫生健康等部门以及所在地乡镇人民政府、水源保护管理机构和供水单位"⟩
theorem rule_c2062644816b_30 (e : Evidence) :
    review check_c2062644816b_30 e = .missing ↔ gap check_c2062644816b_30 e :=
  gap_iff check_c2062644816b_30 e
example : tests check_c2062644816b_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十二条（节选）　市人民政府应当加强监督检查。
加强工作
-/
def check_c2062644816b_32 : Rule := ⟨"市人民政府", .strengthen, "监督检查"⟩
theorem rule_c2062644816b_32 (e : Evidence) :
    review check_c2062644816b_32 e = .missing ↔ gap check_c2062644816b_32 e :=
  gap_iff check_c2062644816b_32 e
example : tests check_c2062644816b_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
