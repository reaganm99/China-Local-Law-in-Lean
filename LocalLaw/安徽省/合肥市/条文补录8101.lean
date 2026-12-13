import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第七条（节选）　一个代表团或者十名以上的代表联名，可以向市人民代表大会提出法规案，
向字限定与同案行为核对
-/
def check_85032ca7f8cb_7 : Rule :=
  ⟨"一个代表团或者十名以上的代表联名，", true, .toward, "市人民代表大会", "提出", "法规案"⟩
theorem rule_85032ca7f8cb_7 (e : Evidence) :
    review check_85032ca7f8cb_7 e = .matched ↔ confirmed check_85032ca7f8cb_7 e :=
  matched_iff check_85032ca7f8cb_7 e
example : tests check_85032ca7f8cb_7 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第四十二条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_85032ca7f8cb_42 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_85032ca7f8cb_42 (e : Evidence) :
    review check_85032ca7f8cb_42 e = .matched ↔ confirmed check_85032ca7f8cb_42 e :=
  matched_iff check_85032ca7f8cb_42 e
example : tests check_85032ca7f8cb_42 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十九条（节选）　市、县（市）区人民政府应当与人民法院建立企业破产处置联动机制，
与字限定与同案行为核对
-/
def check_b99e924cb398_59 : Rule :=
  ⟨"市、县（市）区人民政府", false, .withParty, "人民法院", "建立", "企业破产处置联动机制"⟩
theorem rule_b99e924cb398_59 (e : Evidence) :
    review check_b99e924cb398_59 e = .matched ↔ confirmed check_b99e924cb398_59 e :=
  matched_iff check_b99e924cb398_59 e
example : tests check_b99e924cb398_59 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《合肥市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b847d11b2529c
原文节选
第十六条（节选）　地下综合管廊建设单位、运营管理单位应当与入廊管线单位签订协议，
与字限定与同案行为核对
-/
def check_b6de4ce093af_16 : Rule :=
  ⟨"地下综合管廊建设单位、运营管理单位", false, .withParty, "入廊管线单位", "签订", "协议"⟩
theorem rule_b6de4ce093af_16 (e : Evidence) :
    review check_b6de4ce093af_16 e = .matched ↔ confirmed check_b6de4ce093af_16 e :=
  matched_iff check_b6de4ce093af_16 e
example : tests check_b6de4ce093af_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第三十三条（节选）　绿化行政主管部门应当对古树名木建立档案和标志，
对字限定与同案行为核对
-/
def check_b01603cd0151_33 : Rule :=
  ⟨"绿化行政主管部门", false, .regarding, "古树名木", "建立", "档案和标志"⟩
theorem rule_b01603cd0151_33 (e : Evidence) :
    review check_b01603cd0151_33 e = .matched ↔ confirmed check_b01603cd0151_33 e :=
  matched_iff check_b01603cd0151_33 e
example : tests check_b01603cd0151_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第十六条（节选）　集中供热既有管线改造计划应当与老旧小区改造计划对接，
与字限定与同案行为核对
-/
def check_ee7cbd50941c_16 : Rule :=
  ⟨"集中供热既有管线改造计划", false, .withParty, "老旧小区改造计划", "对接", ""⟩
theorem rule_ee7cbd50941c_16 (e : Evidence) :
    review check_ee7cbd50941c_16 e = .matched ↔ confirmed check_ee7cbd50941c_16 e :=
  matched_iff check_ee7cbd50941c_16 e
example : tests check_ee7cbd50941c_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第四十七条（节选）　市政管理部门在对占用或损坏市政设施的行为进行调查时，在证据可能灭失或者以后难以取得的情况下，可以对占用或损坏市政设施的物品进行先行登记保存。
对字限定与同案行为核对
-/
def check_bf2c6b460b4e_47 : Rule :=
  ⟨"市政管理部门在对占用或损坏市政设施的行为进行调查时，在证据可能灭失或者以后难以取得的情况下，", true, .regarding, "占用或损坏市政设施的物品", "进行", "先行登记保存"⟩
theorem rule_bf2c6b460b4e_47 (e : Evidence) :
    review check_bf2c6b460b4e_47 e = .matched ↔ confirmed check_bf2c6b460b4e_47 e :=
  matched_iff check_bf2c6b460b4e_47 e
example : tests check_bf2c6b460b4e_47 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第十五条（节选）　市、县（市）区劳动保障行政部门应当对用人单位进行监督检查，
对字限定与同案行为核对
-/
def check_0ae5cfdd4786_15 : Rule :=
  ⟨"市、县（市）区劳动保障行政部门", false, .regarding, "用人单位", "进行", "监督检查"⟩
theorem rule_0ae5cfdd4786_15 (e : Evidence) :
    review check_0ae5cfdd4786_15 e = .matched ↔ confirmed check_0ae5cfdd4786_15 e :=
  matched_iff check_0ae5cfdd4786_15 e
example : tests check_0ae5cfdd4786_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十八条（节选）　有关部门应当在规定时间内答复投诉人。
在字限定与同案行为核对
-/
def check_4025f028eb97_28 : Rule :=
  ⟨"有关部门", false, .setting, "规定时间内", "答复", "投诉人"⟩
theorem rule_4025f028eb97_28 (e : Evidence) :
    review check_4025f028eb97_28 e = .matched ↔ confirmed check_4025f028eb97_28 e :=
  matched_iff check_4025f028eb97_28 e
example : tests check_4025f028eb97_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十八条（节选）　环城公园建设项目控制区内的灯饰应当与环城公园灯饰景观相协调，
与字限定与同案行为核对
-/
def check_f0ff3d26269a_18 : Rule :=
  ⟨"环城公园建设项目控制区内的灯饰", false, .withParty, "环城公园灯饰景观", "相协调", ""⟩
theorem rule_f0ff3d26269a_18 (e : Evidence) :
    review check_f0ff3d26269a_18 e = .matched ↔ confirmed check_f0ff3d26269a_18 e :=
  matched_iff check_f0ff3d26269a_18 e
example : tests check_f0ff3d26269a_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第四条（节选）　县（区）人大常委会财经工委承担人大常委会预算草案初审和预算执行监督的具体工作，根据人大常委会主任会议决定，可以对预算执行情况、预算调整方案、决算草案进行初审。
对字限定与同案行为核对
-/
def check_b0a200cd1d0b_4 : Rule :=
  ⟨"县（区）人大常委会财经工委承担人大常委会预算草案初审和预算执行监督的具体工作，根据人大常委会主任会议决定，", true, .regarding, "预算执行情况、预算调整方案、决算草案", "进行", "初审"⟩
theorem rule_b0a200cd1d0b_4 (e : Evidence) :
    review check_b0a200cd1d0b_4 e = .matched ↔ confirmed check_b0a200cd1d0b_4 e :=
  matched_iff check_b0a200cd1d0b_4 e
example : tests check_b0a200cd1d0b_4 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
