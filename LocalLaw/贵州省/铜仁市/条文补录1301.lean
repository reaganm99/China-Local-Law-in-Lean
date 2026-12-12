import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十二条（节选）　山体周边建设项目用地不得侵占山体保护边界线。
直接禁止行为
-/
def check_aa4f062b9e25_12 : Rule := ⟨.direct, "山体周边建设项目用地", "", "侵占山体保护边界线"⟩
theorem rule_aa4f062b9e25_12 (e : Evidence) :
    review check_aa4f062b9e25_12 e = .conflict ↔ conflictFacts check_aa4f062b9e25_12 e :=
  conflict_iff check_aa4f062b9e25_12 e
example : tests check_aa4f062b9e25_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文节选
第三十三条（节选）　在工作日的12时至14时30分、22时至次日8时之间以及法定休息日，不得在住宅小区内进行产生噪声、振动的装修作业。
直接禁止行为
-/
def check_adebd5adb14a_33 : Rule := ⟨.direct, "在工作日的12时至14时30分、22时至次日8时之间以及法定休息日，", "", "在住宅小区内进行产生噪声、振动的装修作业"⟩
theorem rule_adebd5adb14a_33 (e : Evidence) :
    review check_adebd5adb14a_33 e = .conflict ↔ conflictFacts check_adebd5adb14a_33 e :=
  conflict_iff check_adebd5adb14a_33 e
example : tests check_adebd5adb14a_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第三十二条（节选）　禁止在没有安全保障的区域进行穿越、攀岩等活动。
直接禁止行为
-/
def check_8ecb6571db9f_32 : Rule := ⟨.direct, "", "", "在没有安全保障的区域进行穿越、攀岩等活动"⟩
theorem rule_8ecb6571db9f_32 (e : Evidence) :
    review check_8ecb6571db9f_32 e = .conflict ↔ conflictFacts check_8ecb6571db9f_32 e :=
  conflict_iff check_8ecb6571db9f_32 e
example : tests check_8ecb6571db9f_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第十一条（节选）　期满后不得上道路行驶。
直接禁止行为
-/
def check_a1ac5bac45f4_11 : Rule := ⟨.direct, "期满后", "", "上道路行驶"⟩
theorem rule_a1ac5bac45f4_11 (e : Evidence) :
    review check_a1ac5bac45f4_11 e = .conflict ↔ conflictFacts check_a1ac5bac45f4_11 e :=
  conflict_iff check_a1ac5bac45f4_11 e
example : tests check_a1ac5bac45f4_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第二十三条（节选）　禁止歪曲、丑化、亵渎、否定红色遗址遗迹所承载的历史和革命精神。
直接禁止行为
-/
def check_810167d00c5b_23 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定红色遗址遗迹所承载的历史和革命精神"⟩
theorem rule_810167d00c5b_23 (e : Evidence) :
    review check_810167d00c5b_23 e = .conflict ↔ conflictFacts check_810167d00c5b_23 e :=
  conflict_iff check_810167d00c5b_23 e
example : tests check_810167d00c5b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十五条（节选）　锦江流域城市公共供水管网覆盖范围内，从事餐饮、洗车、洗浴、游泳、水上乐园等行业用水的单位或者个人不得擅自取用地表水和地下水。
擅自行为限制
-/
def check_93fc3bbf704f_15 : Rule := ⟨.unilateral, "锦江流域城市公共供水管网覆盖范围内，从事餐饮、洗车、洗浴、游泳、水上乐园等行业用水的单位或者个人", "擅自", "取用地表水和地下水"⟩
theorem rule_93fc3bbf704f_15 (e : Evidence) :
    review check_93fc3bbf704f_15 e = .conflict ↔ conflictFacts check_93fc3bbf704f_15 e :=
  conflict_iff check_93fc3bbf704f_15 e
example : tests check_93fc3bbf704f_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第十六条（节选）　禁止在锦江流域中心城区范围内抽取河流地表水用于水源热泵系统。
直接禁止行为
-/
def check_93fc3bbf704f_16 : Rule := ⟨.direct, "", "", "在锦江流域中心城区范围内抽取河流地表水用于水源热泵系统"⟩
theorem rule_93fc3bbf704f_16 (e : Evidence) :
    review check_93fc3bbf704f_16 e = .conflict ↔ conflictFacts check_93fc3bbf704f_16 e :=
  conflict_iff check_93fc3bbf704f_16 e
example : tests check_93fc3bbf704f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十一条（节选）　禁止在锦江流域内新建垃圾填埋场。
直接禁止行为
-/
def check_93fc3bbf704f_21 : Rule := ⟨.direct, "", "", "在锦江流域内新建垃圾填埋场"⟩
theorem rule_93fc3bbf704f_21 (e : Evidence) :
    review check_93fc3bbf704f_21 e = .conflict ↔ conflictFacts check_93fc3bbf704f_21 e :=
  conflict_iff check_93fc3bbf704f_21 e
example : tests check_93fc3bbf704f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十四条（节选）　在河岸保护区内，禁止新建、改建、扩建排放污染物的工业建设项目。
直接禁止行为
-/
def check_93fc3bbf704f_24 : Rule := ⟨.direct, "在河岸保护区内，", "", "新建、改建、扩建排放污染物的工业建设项目"⟩
theorem rule_93fc3bbf704f_24 (e : Evidence) :
    review check_93fc3bbf704f_24 e = .conflict ↔ conflictFacts check_93fc3bbf704f_24 e :=
  conflict_iff check_93fc3bbf704f_24 e
example : tests check_93fc3bbf704f_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十五条（节选）　在河岸保护区内，禁止从事畜禽规模养殖。
直接禁止行为
-/
def check_93fc3bbf704f_25 : Rule := ⟨.direct, "在河岸保护区内，", "", "从事畜禽规模养殖"⟩
theorem rule_93fc3bbf704f_25 (e : Evidence) :
    review check_93fc3bbf704f_25 e = .conflict ↔ conflictFacts check_93fc3bbf704f_25 e :=
  conflict_iff check_93fc3bbf704f_25 e
example : tests check_93fc3bbf704f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十七条（节选）　在河岸保护区内，禁止新建、改建、扩建废旧物回收处理场。
直接禁止行为
-/
def check_93fc3bbf704f_27 : Rule := ⟨.direct, "在河岸保护区内，", "", "新建、改建、扩建废旧物回收处理场"⟩
theorem rule_93fc3bbf704f_27 (e : Evidence) :
    review check_93fc3bbf704f_27 e = .conflict ↔ conflictFacts check_93fc3bbf704f_27 e :=
  conflict_iff check_93fc3bbf704f_27 e
example : tests check_93fc3bbf704f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第三十三条（节选）　禁止在锦江流域新建、改建、扩建水电站。
直接禁止行为
-/
def check_93fc3bbf704f_33 : Rule := ⟨.direct, "", "", "在锦江流域新建、改建、扩建水电站"⟩
theorem rule_93fc3bbf704f_33 (e : Evidence) :
    review check_93fc3bbf704f_33 e = .conflict ↔ conflictFacts check_93fc3bbf704f_33 e :=
  conflict_iff check_93fc3bbf704f_33 e
example : tests check_93fc3bbf704f_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
