import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十一条（节选）　县（市、区）人民政府应当及时制定辖区内的古码头保护实施方案。
及时办理
-/
def check_1956de628438_11 : Rule := ⟨.time, "县（市、区）人民政府", "及时", "制定辖区内的古码头保护实施方案"⟩
theorem rule_1956de628438_11 (e : Evidence) :
    review check_1956de628438_11 e = .complete ↔ fulfilled check_1956de628438_11 e :=
  complete_iff check_1956de628438_11 e
example : tests check_1956de628438_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十三条（节选）　县（市、区）文化旅游行政主管部门应当定期开展古码头普查，
周期办理
-/
def check_1956de628438_13 : Rule := ⟨.period, "县（市、区）文化旅游行政主管部门", "定期", "开展古码头普查"⟩
theorem rule_1956de628438_13 (e : Evidence) :
    review check_1956de628438_13 e = .complete ↔ fulfilled check_1956de628438_13 e :=
  complete_iff check_1956de628438_13 e
example : tests check_1956de628438_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十八条（节选）　市、县（市、区）文化旅游行政主管部门应当定期对古码头保护利用工作进行检查评估，
周期办理
-/
def check_1956de628438_18 : Rule := ⟨.period, "市、县（市、区）文化旅游行政主管部门", "定期", "对古码头保护利用工作进行检查评估"⟩
theorem rule_1956de628438_18 (e : Evidence) :
    review check_1956de628438_18 e = .complete ↔ fulfilled check_1956de628438_18 e :=
  complete_iff check_1956de628438_18 e
example : tests check_1956de628438_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第二十三条（节选）　出现污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，经营者或者管理者应当及时清洁、维修或者更换。
及时办理
-/
def check_cb7414ef6d48_23 : Rule := ⟨.time, "出现污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，经营者或者管理者", "及时", "清洁、维修或者更换"⟩
theorem rule_cb7414ef6d48_23 (e : Evidence) :
    review check_cb7414ef6d48_23 e = .complete ↔ fulfilled check_cb7414ef6d48_23 e :=
  complete_iff check_cb7414ef6d48_23 e
example : tests check_cb7414ef6d48_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第三十二条（节选）　流动回收废旧物品经营者，收购废旧物品后应当及时运至收储场所，
及时办理
-/
def check_cb7414ef6d48_32 : Rule := ⟨.time, "流动回收废旧物品经营者，收购废旧物品后", "及时", "运至收储场所"⟩
theorem rule_cb7414ef6d48_32 (e : Evidence) :
    review check_cb7414ef6d48_32 e = .complete ↔ fulfilled check_cb7414ef6d48_32 e :=
  complete_iff check_cb7414ef6d48_32 e
example : tests check_cb7414ef6d48_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第二十二条（节选）　发现有破损、缺失以及与路面高差超出规范要求等安全隐患时，应当立即设置警示标志，
立即办理
-/
def check_64044345efd6_22 : Rule := ⟨.time, "发现有破损、缺失以及与路面高差超出规范要求等安全隐患时，", "立即", "设置警示标志"⟩
theorem rule_64044345efd6_22 (e : Evidence) :
    review check_64044345efd6_22 e = .complete ↔ fulfilled check_64044345efd6_22 e :=
  complete_iff check_64044345efd6_22 e
example : tests check_64044345efd6_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十一条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_75bb43cd6416_11 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_75bb43cd6416_11 (e : Evidence) :
    review check_75bb43cd6416_11 e = .complete ↔ fulfilled check_75bb43cd6416_11 e :=
  complete_iff check_75bb43cd6416_11 e
example : tests check_75bb43cd6416_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第七条（节选）　市、县（市）城市市容和环境卫生行政主管部门应当会同城市规划行政主管部门编制户外广告设置专项规划，
会同办理
-/
def check_25818a237a10_7 : Rule := ⟨.joint, "市、县（市）城市市容和环境卫生行政主管部门", "会同城市规划行政主管部门", "编制户外广告设置专项规划"⟩
theorem rule_25818a237a10_7 (e : Evidence) :
    review check_25818a237a10_7 e = .complete ↔ fulfilled check_25818a237a10_7 e :=
  complete_iff check_25818a237a10_7 e
example : tests check_25818a237a10_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二十二条（节选）　户外广告出现画面污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，广告设置人应当及时更新维护。
及时办理
-/
def check_25818a237a10_22 : Rule := ⟨.time, "户外广告出现画面污损、褪色、残缺、内容显示不完整或者其他严重影响市容情形的，广告设置人", "及时", "更新维护"⟩
theorem rule_25818a237a10_22 (e : Evidence) :
    review check_25818a237a10_22 e = .complete ↔ fulfilled check_25818a237a10_22 e :=
  complete_iff check_25818a237a10_22 e
example : tests check_25818a237a10_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第二十五条（节选）　招牌残缺破损、污渍明显、用字不规范的，设置人应当及时更换、修复。
及时办理
-/
def check_25818a237a10_25 : Rule := ⟨.time, "招牌残缺破损、污渍明显、用字不规范的，设置人", "及时", "更换、修复"⟩
theorem rule_25818a237a10_25 (e : Evidence) :
    review check_25818a237a10_25 e = .complete ↔ fulfilled check_25818a237a10_25 e :=
  complete_iff check_25818a237a10_25 e
example : tests check_25818a237a10_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
