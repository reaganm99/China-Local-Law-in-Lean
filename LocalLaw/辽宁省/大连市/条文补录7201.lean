import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十六条（节选）　公共供水依法实行特许经营制度。
制度运行与推行核对
-/
def check_eebe28fada6e_16 : Rule :=
  ⟨"公共供水", .stated, "依法", .operate, none, "特许经营制度"⟩
theorem rule_eebe28fada6e_16 (e : Evidence) :
    review check_eebe28fada6e_16 e = .matched ↔ confirmed check_eebe28fada6e_16 e :=
  matched_iff check_eebe28fada6e_16 e
example : tests check_eebe28fada6e_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十四条（节选）　供热经营依法实行许可制度。
制度运行与推行核对
-/
def check_374104cb7bb5_14 : Rule :=
  ⟨"供热经营", .stated, "依法", .operate, none, "许可制度"⟩
theorem rule_374104cb7bb5_14 (e : Evidence) :
    review check_374104cb7bb5_14 e = .matched ↔ confirmed check_374104cb7bb5_14 e :=
  matched_iff check_374104cb7bb5_14 e
example : tests check_374104cb7bb5_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十四条（节选）　供热用热主管部门或者供热用热管理机构应当建立、健全供热用热服务和投诉、举报处理制度，
制度建立和完善分项核对
-/
def check_374104cb7bb5_34 : Rule :=
  ⟨"供热用热主管部门或者供热用热管理机构", .duty, "", .establish, (some .strengthen), "供热用热服务和投诉、举报处理制度"⟩
theorem rule_374104cb7bb5_34 (e : Evidence) :
    review check_374104cb7bb5_34 e = .matched ↔ confirmed check_374104cb7bb5_34 e :=
  matched_iff check_374104cb7bb5_34 e
example : tests check_374104cb7bb5_34 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第十九条（节选）　科技中介服务实行行业自律管理。
制度运行与推行核对
-/
def check_48f4f5e7cbf3_19 : Rule :=
  ⟨"科技中介服务", .stated, "", .operate, none, "行业自律管理"⟩
theorem rule_48f4f5e7cbf3_19 (e : Evidence) :
    review check_48f4f5e7cbf3_19 e = .matched ↔ confirmed check_48f4f5e7cbf3_19 e :=
  matched_iff check_48f4f5e7cbf3_19 e
example : tests check_48f4f5e7cbf3_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第十九条（节选）　城市市政设施养护、维修实行工程质量保修制度，
制度运行与推行核对
-/
def check_ab2ca66d99b5_19 : Rule :=
  ⟨"城市市政设施养护、维修", .stated, "", .operate, none, "工程质量保修制度"⟩
theorem rule_ab2ca66d99b5_19 (e : Evidence) :
    review check_ab2ca66d99b5_19 e = .matched ↔ confirmed check_ab2ca66d99b5_19 e :=
  matched_iff check_ab2ca66d99b5_19 e
example : tests check_ab2ca66d99b5_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十九条（节选）　道路挖掘修复工程实行质量保修制度，
制度运行与推行核对
-/
def check_ab2ca66d99b5_29 : Rule :=
  ⟨"道路挖掘修复工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_ab2ca66d99b5_29 (e : Evidence) :
    review check_ab2ca66d99b5_29 e = .matched ↔ confirmed check_ab2ca66d99b5_29 e :=
  matched_iff check_ab2ca66d99b5_29 e
example : tests check_ab2ca66d99b5_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十一条（节选）　城市生活垃圾逐步实行分类投放、收集、运输和处置制度。
制度运行与推行核对
-/
def check_48e1b85af5a7_21 : Rule :=
  ⟨"城市生活垃圾", .stated, "逐步", .operate, none, "分类投放、收集、运输和处置制度"⟩
theorem rule_48e1b85af5a7_21 (e : Evidence) :
    review check_48e1b85af5a7_21 e = .matched ↔ confirmed check_48e1b85af5a7_21 e :=
  matched_iff check_48e1b85af5a7_21 e
example : tests check_48e1b85af5a7_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十六条（节选）　燃气经营实行许可证制度，
制度运行与推行核对
-/
def check_5f04f24adbbb_16 : Rule :=
  ⟨"燃气经营", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_5f04f24adbbb_16 (e : Evidence) :
    review check_5f04f24adbbb_16 e = .matched ↔ confirmed check_5f04f24adbbb_16 e :=
  matched_iff check_5f04f24adbbb_16 e
example : tests check_5f04f24adbbb_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第四十四条（节选）　本市建立健全基层社会治理考核评价机制，
制度建立和完善分项核对
-/
def check_39094a5725f9_44 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "基层社会治理考核评价机制"⟩
theorem rule_39094a5725f9_44 (e : Evidence) :
    review check_39094a5725f9_44 e = .matched ↔ confirmed check_39094a5725f9_44 e :=
  matched_iff check_39094a5725f9_44 e
example : tests check_39094a5725f9_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第十条（节选）　本市实行生活垃圾处理收费制度。
制度运行与推行核对
-/
def check_4f9a76a581cd_10 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生活垃圾处理收费制度"⟩
theorem rule_4f9a76a581cd_10 (e : Evidence) :
    review check_4f9a76a581cd_10 e = .matched ↔ confirmed check_4f9a76a581cd_10 e :=
  matched_iff check_4f9a76a581cd_10 e
example : tests check_4f9a76a581cd_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第八条（节选）　公共信用信息实行目录管理。
制度运行与推行核对
-/
def check_d15e3820234d_8 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录管理"⟩
theorem rule_d15e3820234d_8 (e : Evidence) :
    review check_d15e3820234d_8 e = .matched ↔ confirmed check_d15e3820234d_8 e :=
  matched_iff check_d15e3820234d_8 e
example : tests check_d15e3820234d_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第十三条（节选）　种子经营实行许可制度。
制度运行与推行核对
-/
def check_11720c215635_13 : Rule :=
  ⟨"种子经营", .stated, "", .operate, none, "许可制度"⟩
theorem rule_11720c215635_13 (e : Evidence) :
    review check_11720c215635_13 e = .matched ↔ confirmed check_11720c215635_13 e :=
  matched_iff check_11720c215635_13 e
example : tests check_11720c215635_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
