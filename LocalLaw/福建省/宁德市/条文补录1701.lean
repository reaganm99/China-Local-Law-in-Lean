import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十九条（节选）　公路养护管理单位、城市道路维修管理单位应当加强对公路、城市道路、桥梁的维护和保养，
加强工作
-/
def check_b1ed619d3fc4_19 : Rule := ⟨"公路养护管理单位、城市道路维修管理单位", .strengthen, "对公路、城市道路、桥梁的维护和保养"⟩
theorem rule_b1ed619d3fc4_19 (e : Evidence) :
    review check_b1ed619d3fc4_19 e = .missing ↔ gap check_b1ed619d3fc4_19 e :=
  gap_iff check_b1ed619d3fc4_19 e
example : tests check_b1ed619d3fc4_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_1afae8ff2aa6_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_1afae8ff2aa6_4 (e : Evidence) :
    review check_1afae8ff2aa6_4 e = .missing ↔ gap check_1afae8ff2aa6_4 e :=
  gap_iff check_1afae8ff2aa6_4 e
example : tests check_1afae8ff2aa6_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强木拱廊桥保护管理工作，
加强工作
-/
def check_1f7454a102f4_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "木拱廊桥保护管理工作"⟩
theorem rule_1f7454a102f4_5 (e : Evidence) :
    review check_1f7454a102f4_5 e = .missing ↔ gap check_1f7454a102f4_5 e :=
  gap_iff check_1f7454a102f4_5 e
example : tests check_1f7454a102f4_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十八条（节选）　县（市、区）人民政府应当组织文化和旅游、住房和城乡建设、消防救援等有关部门对列入保护名录的木拱廊桥逐一制定保护方案、消防安全整治方案和突发事件应急预案；
组织活动
-/
def check_1f7454a102f4_18 : Rule := ⟨"县（市、区）人民政府", .organize, "文化和旅游、住房和城乡建设、消防救援等有关部门对列入保护名录的木拱廊桥逐一制定保护方案、消防安全整治方案和突发事件应急预案"⟩
theorem rule_1f7454a102f4_18 (e : Evidence) :
    review check_1f7454a102f4_18 e = .missing ↔ gap check_1f7454a102f4_18 e :=
  gap_iff check_1f7454a102f4_18 e
example : tests check_1f7454a102f4_18 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十二条（节选）　快递、物流、外卖等服务企业和互联网租赁电动自行车企业应当加强安全生产教育和管理，
加强工作
-/
def check_1663955cf742_12 : Rule := ⟨"快递、物流、外卖等服务企业和互联网租赁电动自行车企业", .strengthen, "安全生产教育和管理"⟩
theorem rule_1663955cf742_12 (e : Evidence) :
    review check_1663955cf742_12 e = .missing ↔ gap check_1663955cf742_12 e :=
  gap_iff check_1663955cf742_12 e
example : tests check_1663955cf742_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十八条（节选）　海洋渔业、海事等有关部门应当加强涉海领域矛盾纠纷化解工作，
加强工作
-/
def check_cc412dd96e5b_18 : Rule := ⟨"海洋渔业、海事等有关部门", .strengthen, "涉海领域矛盾纠纷化解工作"⟩
theorem rule_cc412dd96e5b_18 (e : Evidence) :
    review check_cc412dd96e5b_18 e = .missing ↔ gap check_cc412dd96e5b_18 e :=
  gap_iff check_cc412dd96e5b_18 e
example : tests check_cc412dd96e5b_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其有关部门应当加强红色文化遗存保护的宣传教育，
加强工作
-/
def check_1ba834c66766_23 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "红色文化遗存保护的宣传教育"⟩
theorem rule_1ba834c66766_23 (e : Evidence) :
    review check_1ba834c66766_23 e = .missing ↔ gap check_1ba834c66766_23 e :=
  gap_iff check_1ba834c66766_23 e
example : tests check_1ba834c66766_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十九条（节选）　市、相关县（区）人民政府应当组织自然资源、生态环境、农业农村、林业、渔业等主管部门制定农业面源污染综合防治方案，
组织活动
-/
def check_7d4f54d272e5_29 : Rule := ⟨"市、相关县（区）人民政府", .organize, "自然资源、生态环境、农业农村、林业、渔业等主管部门制定农业面源污染综合防治方案"⟩
theorem rule_7d4f54d272e5_29 (e : Evidence) :
    review check_7d4f54d272e5_29 e = .missing ↔ gap check_7d4f54d272e5_29 e :=
  gap_iff check_7d4f54d272e5_29 e
example : tests check_7d4f54d272e5_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强饮用水水源地保护工作，
加强工作
-/
def check_d7fa16089cf9_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "饮用水水源地保护工作"⟩
theorem rule_d7fa16089cf9_5 (e : Evidence) :
    review check_d7fa16089cf9_5 e = .missing ↔ gap check_d7fa16089cf9_5 e :=
  gap_iff check_d7fa16089cf9_5 e
example : tests check_d7fa16089cf9_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
