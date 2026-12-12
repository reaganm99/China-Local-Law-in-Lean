import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第四条（节选）　市、区县人民政府及专利管理等有关部门、单位应当加强专利宣传教育，
加强工作
-/
def check_c70014a067ec_4 : Rule := ⟨"市、区县人民政府及专利管理等有关部门、单位", .strengthen, "专利宣传教育"⟩
theorem rule_c70014a067ec_4 (e : Evidence) :
    review check_c70014a067ec_4 e = .missing ↔ gap check_c70014a067ec_4 e :=
  gap_iff check_c70014a067ec_4 e
example : tests check_c70014a067ec_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十五条（节选）　市、区县人民政府应当组织实施棚户区、城中村、老旧小区、老旧厂矿院落改造和街巷整治，
组织实施事项
-/
def check_4e77e667146b_25 : Rule := ⟨"市、区县人民政府", .organizeImplement, "棚户区、城中村、老旧小区、老旧厂矿院落改造和街巷整治"⟩
theorem rule_4e77e667146b_25 (e : Evidence) :
    review check_4e77e667146b_25 e = .missing ↔ gap check_4e77e667146b_25 e :=
  gap_iff check_4e77e667146b_25 e
example : tests check_4e77e667146b_25 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十八条（节选）　发展改革、生态环境、住房城乡建设、商务等部门应当组织开展绿色生活创建行动，
组织开展活动
-/
def check_4e77e667146b_28 : Rule := ⟨"发展改革、生态环境、住房城乡建设、商务等部门", .organizeConduct, "绿色生活创建行动"⟩
theorem rule_4e77e667146b_28 (e : Evidence) :
    review check_4e77e667146b_28 e = .missing ↔ gap check_4e77e667146b_28 e :=
  gap_iff check_4e77e667146b_28 e
example : tests check_4e77e667146b_28 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第五条（节选）　市、区县人民政府应当加强养犬管理工作的组织领导，
加强工作
-/
def check_6b7c0005acd7_5 : Rule := ⟨"市、区县人民政府", .strengthen, "养犬管理工作的组织领导"⟩
theorem rule_6b7c0005acd7_5 (e : Evidence) :
    review check_6b7c0005acd7_5 e = .missing ↔ gap check_6b7c0005acd7_5 e :=
  gap_iff check_6b7c0005acd7_5 e
example : tests check_6b7c0005acd7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第四条（节选）　市、区县人民政府应当加强对本行政区域地方史志工作的领导，
加强工作
-/
def check_8b1025dee55c_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对本行政区域地方史志工作的领导"⟩
theorem rule_8b1025dee55c_4 (e : Evidence) :
    review check_8b1025dee55c_4 e = .missing ↔ gap check_8b1025dee55c_4 e :=
  gap_iff check_8b1025dee55c_4 e
example : tests check_8b1025dee55c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第五条（节选）　市、区县人民政府应当加强对城乡建设档案管理工作的领导，
加强工作
-/
def check_acc2d22a4989_5 : Rule := ⟨"市、区县人民政府", .strengthen, "对城乡建设档案管理工作的领导"⟩
theorem rule_acc2d22a4989_5 (e : Evidence) :
    review check_acc2d22a4989_5 e = .missing ↔ gap check_acc2d22a4989_5 e :=
  gap_iff check_acc2d22a4989_5 e
example : tests check_acc2d22a4989_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十条（节选）　市、区县城乡建设档案管理机构应当加强信息化建设，
加强工作
-/
def check_acc2d22a4989_30 : Rule := ⟨"市、区县城乡建设档案管理机构", .strengthen, "信息化建设"⟩
theorem rule_acc2d22a4989_30 (e : Evidence) :
    review check_acc2d22a4989_30 e = .missing ↔ gap check_acc2d22a4989_30 e :=
  gap_iff check_acc2d22a4989_30 e
example : tests check_acc2d22a4989_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第四条（节选）　市、区县人民政府应当加强对市政基础设施管理工作的领导，
加强工作
-/
def check_a706f4520460_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对市政基础设施管理工作的领导"⟩
theorem rule_a706f4520460_4 (e : Evidence) :
    review check_a706f4520460_4 e = .missing ↔ gap check_a706f4520460_4 e :=
  gap_iff check_a706f4520460_4 e
example : tests check_a706f4520460_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第四条（节选）　市、区县人民政府应当加强对水土保持工作的统一领导，
加强工作
-/
def check_24f50eb6686a_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对水土保持工作的统一领导"⟩
theorem rule_24f50eb6686a_4 (e : Evidence) :
    review check_24f50eb6686a_4 e = .missing ↔ gap check_24f50eb6686a_4 e :=
  gap_iff check_24f50eb6686a_4 e
example : tests check_24f50eb6686a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第二十八条（节选）　市、区县人民政府应当组织卫生健康、水利、生态环境、城市管理等部门建立信息共享、执法联动工作机制，
组织活动
-/
def check_7b057df54041_28 : Rule := ⟨"市、区县人民政府", .organize, "卫生健康、水利、生态环境、城市管理等部门建立信息共享、执法联动工作机制"⟩
theorem rule_7b057df54041_28 (e : Evidence) :
    review check_7b057df54041_28 e = .missing ↔ gap check_7b057df54041_28 e :=
  gap_iff check_7b057df54041_28 e
example : tests check_7b057df54041_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第四条（节选）　市、区县人民政府应当加强对陶瓷琉璃产业发展工作的领导，
加强工作
-/
def check_d51f1da6bd51_4 : Rule := ⟨"市、区县人民政府", .strengthen, "对陶瓷琉璃产业发展工作的领导"⟩
theorem rule_d51f1da6bd51_4 (e : Evidence) :
    review check_d51f1da6bd51_4 e = .missing ↔ gap check_d51f1da6bd51_4 e :=
  gap_iff check_d51f1da6bd51_4 e
example : tests check_d51f1da6bd51_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十九条（节选）　市、区县人民政府应当加强对陶瓷琉璃品牌的培育、宣传、保护和应用。
加强工作
-/
def check_d51f1da6bd51_19 : Rule := ⟨"市、区县人民政府", .strengthen, "对陶瓷琉璃品牌的培育、宣传、保护和应用"⟩
theorem rule_d51f1da6bd51_19 (e : Evidence) :
    review check_d51f1da6bd51_19 e = .missing ↔ gap check_d51f1da6bd51_19 e :=
  gap_iff check_d51f1da6bd51_19 e
example : tests check_d51f1da6bd51_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十二条（节选）　高耗水工业企业应当实施节水技术改造。
实施事项
-/
def check_1dbdd09f77f2_12 : Rule := ⟨"高耗水工业企业", .implement, "节水技术改造"⟩
theorem rule_1dbdd09f77f2_12 (e : Evidence) :
    review check_1dbdd09f77f2_12 e = .missing ↔ gap check_1dbdd09f77f2_12 e :=
  gap_iff check_1dbdd09f77f2_12 e
example : tests check_1dbdd09f77f2_12 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
