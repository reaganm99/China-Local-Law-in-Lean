import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第四条（节选）　市、县（区）人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_6504949c0f4e_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_6504949c0f4e_4 (e : Evidence) :
    review check_6504949c0f4e_4 e = .missing ↔ gap check_6504949c0f4e_4 e :=
  gap_iff check_6504949c0f4e_4 e
example : tests check_6504949c0f4e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文节选
第六条（节选）　市、埇桥区人民政府及其有关部门应当加强夹沟香稻米种子提纯工作，
加强工作
-/
def check_5457261f9b26_6 : Rule := ⟨"市、埇桥区人民政府及其有关部门", .strengthen, "夹沟香稻米种子提纯工作"⟩
theorem rule_5457261f9b26_6 (e : Evidence) :
    review check_5457261f9b26_6 e = .missing ↔ gap check_5457261f9b26_6 e :=
  gap_iff check_5457261f9b26_6 e
example : tests check_5457261f9b26_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当开展城市文明教育，
开展活动
-/
def check_14f988fc7124_7 : Rule := ⟨"市、县（区）人民政府及有关部门", .conduct, "城市文明教育"⟩
theorem rule_14f988fc7124_7 (e : Evidence) :
    review check_14f988fc7124_7 e = .missing ↔ gap check_14f988fc7124_7 e :=
  gap_iff check_14f988fc7124_7 e
example : tests check_14f988fc7124_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十四条（节选）　市、县（区）人民政府及有关部门应当加强爱国主义、国家安全、国防、科普等教育基地和图书馆、文化馆、博物馆、纪念馆、青少年活动中心、全民健身设施等公共文化体育设施的建设、保护，
加强工作
-/
def check_144c768c5c3d_24 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "爱国主义、国家安全、国防、科普等教育基地和图书馆、文化馆、博物馆、纪念馆、青少年活动中心、全民健身设施等公共文化体育设施的建设、保护"⟩
theorem rule_144c768c5c3d_24 (e : Evidence) :
    review check_144c768c5c3d_24 e = .missing ↔ gap check_144c768c5c3d_24 e :=
  gap_iff check_144c768c5c3d_24 e
example : tests check_144c768c5c3d_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十五条（节选）　市、县（区）人民政府及有关部门应当加强优秀传统文化传承体系建设，
加强工作
-/
def check_144c768c5c3d_25 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "优秀传统文化传承体系建设"⟩
theorem rule_144c768c5c3d_25 (e : Evidence) :
    review check_144c768c5c3d_25 e = .missing ↔ gap check_144c768c5c3d_25 e :=
  gap_iff check_144c768c5c3d_25 e
example : tests check_144c768c5c3d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十条（节选）　市、县（区）宣传、党史研究、档案、文化和旅游、退役军人事务等部门应当组织开展淮海战役红色资源专项调查和征集、抢救工作，
组织开展活动
-/
def check_194f2de6a466_10 : Rule := ⟨"市、县（区）宣传、党史研究、档案、文化和旅游、退役军人事务等部门", .organizeConduct, "淮海战役红色资源专项调查和征集、抢救工作"⟩
theorem rule_194f2de6a466_10 (e : Evidence) :
    review check_194f2de6a466_10 e = .missing ↔ gap check_194f2de6a466_10 e :=
  gap_iff check_194f2de6a466_10 e
example : tests check_194f2de6a466_10 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十三条（节选）　市、县（区）人民政府应当组织收集、整理淮海战役烈士史料，
组织活动
-/
def check_194f2de6a466_13 : Rule := ⟨"市、县（区）人民政府", .organize, "收集、整理淮海战役烈士史料"⟩
theorem rule_194f2de6a466_13 (e : Evidence) :
    review check_194f2de6a466_13 e = .missing ↔ gap check_194f2de6a466_13 e :=
  gap_iff check_194f2de6a466_13 e
example : tests check_194f2de6a466_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第三条（节选）　市、埇桥区人民政府应当加强对符离集烧鸡保护与发展工作的领导，
加强工作
-/
def check_0f1cb2e3f6ed_3 : Rule := ⟨"市、埇桥区人民政府", .strengthen, "对符离集烧鸡保护与发展工作的领导"⟩
theorem rule_0f1cb2e3f6ed_3 (e : Evidence) :
    review check_0f1cb2e3f6ed_3 e = .missing ↔ gap check_0f1cb2e3f6ed_3 e :=
  gap_iff check_0f1cb2e3f6ed_3 e
example : tests check_0f1cb2e3f6ed_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十一条（节选）　市、埇桥区人民政府市场监管等相关部门应当加强检验检测、质量控制、管理体系认证等公共服务平台建设，
加强工作
-/
def check_0f1cb2e3f6ed_11 : Rule := ⟨"市、埇桥区人民政府市场监管等相关部门", .strengthen, "检验检测、质量控制、管理体系认证等公共服务平台建设"⟩
theorem rule_0f1cb2e3f6ed_11 (e : Evidence) :
    review check_0f1cb2e3f6ed_11 e = .missing ↔ gap check_0f1cb2e3f6ed_11 e :=
  gap_iff check_0f1cb2e3f6ed_11 e
example : tests check_0f1cb2e3f6ed_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三条（节选）　市、县（区）人民政府应当加强利用地表水，
加强工作
-/
def check_3287b0b949c7_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "利用地表水"⟩
theorem rule_3287b0b949c7_3 (e : Evidence) :
    review check_3287b0b949c7_3 e = .missing ↔ gap check_3287b0b949c7_3 e :=
  gap_iff check_3287b0b949c7_3 e
example : tests check_3287b0b949c7_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第九条（节选）　各级人民政府、街道办事处、村（居）民委员会应当开展饮用水水源地保护宣传活动。
开展活动
-/
def check_3287b0b949c7_9 : Rule := ⟨"各级人民政府、街道办事处、村（居）民委员会", .conduct, "饮用水水源地保护宣传活动"⟩
theorem rule_3287b0b949c7_9 (e : Evidence) :
    review check_3287b0b949c7_9 e = .missing ↔ gap check_3287b0b949c7_9 e :=
  gap_iff check_3287b0b949c7_9 e
example : tests check_3287b0b949c7_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
