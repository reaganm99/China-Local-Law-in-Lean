import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对中医药产业发展的组织领导，
加强工作
-/
def check_2c20fe55a4cf_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对中医药产业发展的组织领导"⟩
theorem rule_2c20fe55a4cf_4 (e : Evidence) :
    review check_2c20fe55a4cf_4 e = .missing ↔ gap check_2c20fe55a4cf_4 e :=
  gap_iff check_2c20fe55a4cf_4 e
example : tests check_2c20fe55a4cf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第七条（节选）　中医药学会、协会等社会组织应当加强行业自律，
加强工作
-/
def check_2c20fe55a4cf_7 : Rule := ⟨"中医药学会、协会等社会组织", .strengthen, "行业自律"⟩
theorem rule_2c20fe55a4cf_7 (e : Evidence) :
    review check_2c20fe55a4cf_7 e = .missing ↔ gap check_2c20fe55a4cf_7 e :=
  gap_iff check_2c20fe55a4cf_7 e
example : tests check_2c20fe55a4cf_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第八条（节选）　市、县（市）、区人民政府及其有关部门应当加强南阳艾、山茱萸、辛夷、裕丹参、金银花、唐栀子、唐半夏、桐桔梗、夏枯草、杜仲等具有南阳特色和种质优势的道地药材资源保护，
加强工作
-/
def check_2c20fe55a4cf_8 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .strengthen, "南阳艾、山茱萸、辛夷、裕丹参、金银花、唐栀子、唐半夏、桐桔梗、夏枯草、杜仲等具有南阳特色和种质优势的道地药材资源保护"⟩
theorem rule_2c20fe55a4cf_8 (e : Evidence) :
    review check_2c20fe55a4cf_8 e = .missing ↔ gap check_2c20fe55a4cf_8 e :=
  gap_iff check_2c20fe55a4cf_8 e
example : tests check_2c20fe55a4cf_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9
原文节选
第四十二条（节选）　工业和信息化、司法行政、商务、市场监管等部门应当加强法治宣传教育，
加强工作
-/
def check_17ce3eecf48b_42 : Rule := ⟨"工业和信息化、司法行政、商务、市场监管等部门", .strengthen, "法治宣传教育"⟩
theorem rule_17ce3eecf48b_42 (e : Evidence) :
    review check_17ce3eecf48b_42 e = .missing ↔ gap check_17ce3eecf48b_42 e :=
  gap_iff check_17ce3eecf48b_42 e
example : tests check_17ce3eecf48b_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生管理工作的领导，
加强工作
-/
def check_3e99cd823179_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生管理工作的领导"⟩
theorem rule_3e99cd823179_4 (e : Evidence) :
    review check_3e99cd823179_4 e = .missing ↔ gap check_3e99cd823179_4 e :=
  gap_iff check_3e99cd823179_4 e
example : tests check_3e99cd823179_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生信息化建设，
加强工作
-/
def check_3e99cd823179_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市市容和环境卫生信息化建设"⟩
theorem rule_3e99cd823179_5 (e : Evidence) :
    review check_3e99cd823179_5 e = .missing ↔ gap check_3e99cd823179_5 e :=
  gap_iff check_3e99cd823179_5 e
example : tests check_3e99cd823179_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织建立城市流浪宠物救助体系，
组织活动
-/
def check_3e99cd823179_28 : Rule := ⟨"市、县（市、区）人民政府", .organize, "建立城市流浪宠物救助体系"⟩
theorem rule_3e99cd823179_28 (e : Evidence) :
    review check_3e99cd823179_28 e = .missing ↔ gap check_3e99cd823179_28 e :=
  gap_iff check_3e99cd823179_28 e
example : tests check_3e99cd823179_28 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对城市管理综合执法工作的领导，
加强工作
-/
def check_510eb21a9bfa_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市管理综合执法工作的领导"⟩
theorem rule_510eb21a9bfa_5 (e : Evidence) :
    review check_510eb21a9bfa_5 e = .missing ↔ gap check_510eb21a9bfa_5 e :=
  gap_iff check_510eb21a9bfa_5 e
example : tests check_510eb21a9bfa_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_2aa627e0ad32_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_2aa627e0ad32_3 (e : Evidence) :
    review check_2aa627e0ad32_3 e = .missing ↔ gap check_2aa627e0ad32_3 e :=
  gap_iff check_2aa627e0ad32_3 e
example : tests check_2aa627e0ad32_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第十三条（节选）　各级人民政府应当加强煤炭质量管理，
加强工作
-/
def check_3c1549533e0f_13 : Rule := ⟨"各级人民政府", .strengthen, "煤炭质量管理"⟩
theorem rule_3c1549533e0f_13 (e : Evidence) :
    review check_3c1549533e0f_13 e = .missing ↔ gap check_3c1549533e0f_13 e :=
  gap_iff check_3c1549533e0f_13 e
example : tests check_3c1549533e0f_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第四条（节选）　市、县（市）、区人民政府应当加强对本行政区域内学校食品安全管理工作的组织领导，
加强工作
-/
def check_8770546c87ce_4 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对本行政区域内学校食品安全管理工作的组织领导"⟩
theorem rule_8770546c87ce_4 (e : Evidence) :
    review check_8770546c87ce_4 e = .missing ↔ gap check_8770546c87ce_4 e :=
  gap_iff check_8770546c87ce_4 e
example : tests check_8770546c87ce_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第十九条（节选）　卫生健康、疾控部门应当加强学校供餐单位生活饮用水卫生监督，
加强工作
-/
def check_8770546c87ce_19 : Rule := ⟨"卫生健康、疾控部门", .strengthen, "学校供餐单位生活饮用水卫生监督"⟩
theorem rule_8770546c87ce_19 (e : Evidence) :
    review check_8770546c87ce_19 e = .missing ↔ gap check_8770546c87ce_19 e :=
  gap_iff check_8770546c87ce_19 e
example : tests check_8770546c87ce_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第十条（节选）　市、县（市、区）人民政府应当加强对居民住宅区消防安全工作的领导，
加强工作
-/
def check_70fb1203820c_10 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对居民住宅区消防安全工作的领导"⟩
theorem rule_70fb1203820c_10 (e : Evidence) :
    review check_70fb1203820c_10 e = .missing ↔ gap check_70fb1203820c_10 e :=
  gap_iff check_70fb1203820c_10 e
example : tests check_70fb1203820c_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第二十四条（节选）　居民住宅区的物业服务人应当加强电动车充电场所的管理。
加强工作
-/
def check_70fb1203820c_24 : Rule := ⟨"居民住宅区的物业服务人", .strengthen, "电动车充电场所的管理"⟩
theorem rule_70fb1203820c_24 (e : Evidence) :
    review check_70fb1203820c_24 e = .missing ↔ gap check_70fb1203820c_24 e :=
  gap_iff check_70fb1203820c_24 e
example : tests check_70fb1203820c_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市月季产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
原文节选
第二十八条（节选）　相关部门和单位应当加强对南阳月季文化遗产、文物、民俗实物、诗词典籍、民间传说等的挖掘、征集、整理、保护、研究和展示工作。
加强工作
-/
def check_16e515d3cf45_28 : Rule := ⟨"相关部门和单位", .strengthen, "对南阳月季文化遗产、文物、民俗实物、诗词典籍、民间传说等的挖掘、征集、整理、保护、研究和展示工作"⟩
theorem rule_16e515d3cf45_28 (e : Evidence) :
    review check_16e515d3cf45_28 e = .missing ↔ gap check_16e515d3cf45_28 e :=
  gap_iff check_16e515d3cf45_28 e
example : tests check_16e515d3cf45_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第七条（节选）　市、县（市）、区人民政府及其相关部门应当组织开展河湖保护宣传教育。
组织开展活动
-/
def check_3ecf2e2ebba4_7 : Rule := ⟨"市、县（市）、区人民政府及其相关部门", .organizeConduct, "河湖保护宣传教育"⟩
theorem rule_3ecf2e2ebba4_7 (e : Evidence) :
    review check_3ecf2e2ebba4_7 e = .missing ↔ gap check_3ecf2e2ebba4_7 e :=
  gap_iff check_3ecf2e2ebba4_7 e
example : tests check_3ecf2e2ebba4_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第三十条（节选）　市、县（市）、区人民政府及其有关部门应当加强河湖保护信息化建设，
加强工作
-/
def check_3ecf2e2ebba4_30 : Rule := ⟨"市、县（市）、区人民政府及其有关部门", .strengthen, "河湖保护信息化建设"⟩
theorem rule_3ecf2e2ebba4_30 (e : Evidence) :
    review check_3ecf2e2ebba4_30 e = .missing ↔ gap check_3ecf2e2ebba4_30 e :=
  gap_iff check_3ecf2e2ebba4_30 e
example : tests check_3ecf2e2ebba4_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第六条（节选）　市、县（市）人民政府应当组织编制本行政区域生态文明建设规划，
组织活动
-/
def check_1626f539fee1_6 : Rule := ⟨"市、县（市）人民政府", .organize, "编制本行政区域生态文明建设规划"⟩
theorem rule_1626f539fee1_6 (e : Evidence) :
    review check_1626f539fee1_6 e = .missing ↔ gap check_1626f539fee1_6 e :=
  gap_iff check_1626f539fee1_6 e
example : tests check_1626f539fee1_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十二条（节选）　市、县（市、区）人民政府应当加强永久基本农田的保护和管理，
加强工作
-/
def check_1626f539fee1_12 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "永久基本农田的保护和管理"⟩
theorem rule_1626f539fee1_12 (e : Evidence) :
    review check_1626f539fee1_12 e = .missing ↔ gap check_1626f539fee1_12 e :=
  gap_iff check_1626f539fee1_12 e
example : tests check_1626f539fee1_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强对南水北调中线工程渠首水源地绿色生态屏障和南水北调中线干渠（南阳段）生态走廊的保护，
加强工作
-/
def check_1626f539fee1_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对南水北调中线工程渠首水源地绿色生态屏障和南水北调中线干渠（南阳段）生态走廊的保护"⟩
theorem rule_1626f539fee1_16 (e : Evidence) :
    review check_1626f539fee1_16 e = .missing ↔ gap check_1626f539fee1_16 e :=
  gap_iff check_1626f539fee1_16 e
example : tests check_1626f539fee1_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第五十九条（节选）　市、县（市、区）人民代表大会及其常务委员会应当加强对生态文明建设的监督，
加强工作
-/
def check_1626f539fee1_59 : Rule := ⟨"市、县（市、区）人民代表大会及其常务委员会", .strengthen, "对生态文明建设的监督"⟩
theorem rule_1626f539fee1_59 (e : Evidence) :
    review check_1626f539fee1_59 e = .missing ↔ gap check_1626f539fee1_59 e :=
  gap_iff check_1626f539fee1_59 e
example : tests check_1626f539fee1_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南阳市白河水系水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d
原文节选
第九条（节选）　市、县（市）、区人民政府和有关主管部门应当组织开展白河水系水环境保护的宣传教育，
组织开展活动
-/
def check_041fa2996583_9 : Rule := ⟨"市、县（市）、区人民政府和有关主管部门", .organizeConduct, "白河水系水环境保护的宣传教育"⟩
theorem rule_041fa2996583_9 (e : Evidence) :
    review check_041fa2996583_9 e = .missing ↔ gap check_041fa2996583_9 e :=
  gap_iff check_041fa2996583_9 e
example : tests check_041fa2996583_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
