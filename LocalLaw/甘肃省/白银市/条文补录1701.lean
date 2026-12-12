import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第五条（节选）　市、县（区）人民政府应当加强对城市管理综合执法工作的领导。
加强工作
-/
def check_8915c30b0427_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市管理综合执法工作的领导"⟩
theorem rule_8915c30b0427_5 (e : Evidence) :
    review check_8915c30b0427_5 e = .missing ↔ gap check_8915c30b0427_5 e :=
  gap_iff check_8915c30b0427_5 e
example : tests check_8915c30b0427_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第三十四条（节选）　市、县（区）人民政府应当加强对城市管理综合执法工作的监督，
加强工作
-/
def check_8915c30b0427_34 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市管理综合执法工作的监督"⟩
theorem rule_8915c30b0427_34 (e : Evidence) :
    review check_8915c30b0427_34 e = .missing ↔ gap check_8915c30b0427_34 e :=
  gap_iff check_8915c30b0427_34 e
example : tests check_8915c30b0427_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市绿地规划、建设和管理工作的领导，
加强工作
-/
def check_096385870b5a_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿地规划、建设和管理工作的领导"⟩
theorem rule_096385870b5a_4 (e : Evidence) :
    review check_096385870b5a_4 e = .missing ↔ gap check_096385870b5a_4 e :=
  gap_iff check_096385870b5a_4 e
example : tests check_096385870b5a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第七条（节选）　市、县（区）人民政府应当加强城市绿化知识普及和城市绿地管理宣传，
加强工作
-/
def check_096385870b5a_7 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市绿化知识普及和城市绿地管理宣传"⟩
theorem rule_096385870b5a_7 (e : Evidence) :
    review check_096385870b5a_7 e = .missing ↔ gap check_096385870b5a_7 e :=
  gap_iff check_096385870b5a_7 e
example : tests check_096385870b5a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第十九条（节选）　市、县（区）人民政府应当加强对城市绿地系统专项规划实施情况和城市绿线管理情况的监督检查，
加强工作
-/
def check_096385870b5a_19 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿地系统专项规划实施情况和城市绿线管理情况的监督检查"⟩
theorem rule_096385870b5a_19 (e : Evidence) :
    review check_096385870b5a_19 e = .missing ↔ gap check_096385870b5a_19 e :=
  gap_iff check_096385870b5a_19 e
example : tests check_096385870b5a_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第二十二条（节选）　市、县（区）卫生健康主管部门应当组织开展控烟宣传教育和无烟单位创建工作。
组织开展活动
-/
def check_e01d2490cd33_22 : Rule := ⟨"市、县（区）卫生健康主管部门", .organizeConduct, "控烟宣传教育和无烟单位创建工作"⟩
theorem rule_e01d2490cd33_22 (e : Evidence) :
    review check_e01d2490cd33_22 e = .missing ↔ gap check_e01d2490cd33_22 e :=
  gap_iff check_e01d2490cd33_22 e
example : tests check_e01d2490cd33_22 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护，
加强工作
-/
def check_4f6fbe856662_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护"⟩
theorem rule_4f6fbe856662_14 (e : Evidence) :
    review check_4f6fbe856662_14 e = .missing ↔ gap check_4f6fbe856662_14 e :=
  gap_iff check_4f6fbe856662_14 e
example : tests check_4f6fbe856662_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当加强对农耕文化遗产的整体保护，
加强工作
-/
def check_4f6fbe856662_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对农耕文化遗产的整体保护"⟩
theorem rule_4f6fbe856662_15 (e : Evidence) :
    review check_4f6fbe856662_15 e = .missing ↔ gap check_4f6fbe856662_15 e :=
  gap_iff check_4f6fbe856662_15 e
example : tests check_4f6fbe856662_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当加强对辖区工业遗产的挖掘、研究和阐释，
加强工作
-/
def check_4f6fbe856662_16 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "对辖区工业遗产的挖掘、研究和阐释"⟩
theorem rule_4f6fbe856662_16 (e : Evidence) :
    review check_4f6fbe856662_16 e = .missing ↔ gap check_4f6fbe856662_16 e :=
  gap_iff check_4f6fbe856662_16 e
example : tests check_4f6fbe856662_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
