import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第二十九条（节选）　京杭大运河徐州段、近现代工业遗产遗存、农业文化遗产、水利遗产、地名文化遗产等的保护管理按照国家和省有关规定执行；
两类引用要求核对
-/
def check_ce53811ab09c_29 : Rule :=
  ⟨"京杭大运河徐州段、近现代工业遗产遗存、农业文化遗产、水利遗产、地名文化遗产等的保护管理", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_ce53811ab09c_29 (e : Evidence) :
    review check_ce53811ab09c_29 e = .conforms ↔ aligned check_ce53811ab09c_29 e :=
  aligned_iff check_ce53811ab09c_29 e
example : tests check_ce53811ab09c_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
原文节选
第二十二条（节选）　门牌标准地址的编制以及标志设置按照省有关规定执行。
单类引用要求核对
-/
def check_9d4a8e95732d_22 : Rule :=
  ⟨"门牌标准地址的编制以及标志设置", "按照省有关规定", .provincial, none, "执行"⟩
theorem rule_9d4a8e95732d_22 (e : Evidence) :
    review check_9d4a8e95732d_22 e = .conforms ↔ aligned check_9d4a8e95732d_22 e :=
  aligned_iff check_9d4a8e95732d_22 e
example : tests check_9d4a8e95732d_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第二十一条（节选）　续期费用的缴纳或者减免，依照法律、行政法规的规定办理。
两类引用要求核对
-/
def check_54790fd5b64a_21 : Rule :=
  ⟨"续期费用的缴纳或者减免，", "依照法律、行政法规的规定", .laws, (some .administrative), "办理"⟩
theorem rule_54790fd5b64a_21 (e : Evidence) :
    review check_54790fd5b64a_21 e = .conforms ↔ aligned check_54790fd5b64a_21 e :=
  aligned_iff check_54790fd5b64a_21 e
example : tests check_54790fd5b64a_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
原文节选
第四十一条（节选）　城市地下空间建设用地使用权以及地下建（构）筑物的不动产登记，按照法律、法规规定办理。
两类引用要求核对
-/
def check_54790fd5b64a_41 : Rule :=
  ⟨"城市地下空间建设用地使用权以及地下建（构）筑物的不动产登记，", "按照法律、法规规定", .laws, (some .regulations), "办理"⟩
theorem rule_54790fd5b64a_41 (e : Evidence) :
    review check_54790fd5b64a_41 e = .conforms ↔ aligned check_54790fd5b64a_41 e :=
  aligned_iff check_54790fd5b64a_41 e
example : tests check_54790fd5b64a_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十七条（节选）　建筑装饰装修工程按照国家规定实行质量保修制度。
单类引用要求核对
-/
def check_b363c780c26b_17 : Rule :=
  ⟨"建筑装饰装修工程", "按照国家规定", .national, none, "实行质量保修制度"⟩
theorem rule_b363c780c26b_17 (e : Evidence) :
    review check_b363c780c26b_17 e = .conforms ↔ aligned check_b363c780c26b_17 e :=
  aligned_iff check_b363c780c26b_17 e
example : tests check_b363c780c26b_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第五条（节选）　对本行政区域内由流域管理机构直接管理的河湖，流域管理机构按照国家规定履行河湖管理职责。
单类引用要求核对
-/
def check_1e49854159e3_5 : Rule :=
  ⟨"对本行政区域内由流域管理机构直接管理的河湖，流域管理机构", "按照国家规定", .national, none, "履行河湖管理职责"⟩
theorem rule_1e49854159e3_5 (e : Evidence) :
    review check_1e49854159e3_5 e = .conforms ↔ aligned check_1e49854159e3_5 e :=
  aligned_iff check_1e49854159e3_5 e
example : tests check_1e49854159e3_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第十八条（节选）　轨道交通工程验收、不载客试运行、初期运营、正式运营按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9394495c249c_18 : Rule :=
  ⟨"轨道交通工程验收、不载客试运行、初期运营、正式运营", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9394495c249c_18 (e : Evidence) :
    review check_9394495c249c_18 e = .conforms ↔ aligned check_9394495c249c_18 e :=
  aligned_iff check_9394495c249c_18 e
example : tests check_9394495c249c_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
